import json, pathlib

audit = json.load(open('rounds/R44/audit.json', encoding='utf-8'))
ledger = {o['id']: o for o in (json.loads(l) for l in open('ledger/ledger.jsonl', encoding='utf-8') if l.strip())}
outdir = pathlib.Path('record/scratch/R44/cands')
outdir.mkdir(parents=True, exist_ok=True)

print(f"CANDIDATES: {len(audit['lemma_candidates'])}")
cand_by_id = {c['provisional_id']: c for c in audit['lemma_candidates']}

for c in audit['lemma_candidates']:
    pid = c['provisional_id']
    deps = c.get('depends_on') or []
    hyps = c.get('hypotheses') or []
    same = [d for d in deps if d.startswith('C-R44-')]
    print(f"  {pid} ({c['source']}) diff={(c.get('formalization') or {}).get('difficulty')} same_deps={same}")

    # Build reference section with full ledger statements & same-round candidate statements
    refs = []
    for d in deps:
        if d in ledger:
            o = ledger[d]
            refs.append(f"### [{d}]（{o['status']} / {o['formal_status']}）\n{o['statement']}\n")
        elif d in cand_by_id:
            co = cand_by_id[d]
            refs.append(f"### [{d}]（同一ラウンド前提候補：{co['source']}）\n{co['statement']}\n")
        elif d in ('Classical.choice',):
            refs.append(f"### {d}\nZFC 標準の選択公理（Lean 標準公理）。\n")
        else:
            refs.append(f"### [{d}]\n（警告：台帳にも同ラウンド候補にも未検出）\n")

    md = (
        f"# 候補 {pid}（出典: {c['source']}）\n\n"
        f"## 主張\n{c['statement']}\n\n"
        f"## 仮定\n" + ('\n'.join(f'- {h}' for h in hyps) if hyps else '- なし') + "\n\n"
        f"## 依存\n" + (', '.join(deps) if deps else 'なし') + "\n\n"
        f"## 証明\n{c['proof']}\n\n"
        f"---\n\n## 参照される主張の全文（検証用）\n\n" + '\n'.join(refs)
    )
    (outdir / f'{pid}.md').write_text(md, encoding='utf-8', newline='\n')

print(f"\nDEAD ENDS: {len(audit['dead_ends'])}")
for i, x in enumerate(audit['dead_ends'], 1):
    print(f"  DE-{i} ({x.get('source')}): {x['statement'][:100]}")
