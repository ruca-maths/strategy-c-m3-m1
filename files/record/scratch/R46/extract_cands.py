import json, pathlib, re

audit = json.load(open('rounds/R46/audit.json', encoding='utf-8'))
ledger = {o['id']: o for o in (json.loads(l) for l in open('ledger/ledger.jsonl', encoding='utf-8') if l.strip())}
outdir = pathlib.Path('record/scratch/R46/cands')
outdir.mkdir(parents=True, exist_ok=True)

# Build source D-Lx proof lengths from stripped drafts for compression check
draft_lens = {}
for p in ('P1', 'P2', 'P3'):
    txt = pathlib.Path(f'rounds/R46/drafts/{p}_stripped.md').read_text(encoding='utf-8')
    parts = re.split(r'^###\s+(D-L\d+)', txt, flags=re.M)
    for i in range(1, len(parts), 2):
        dl = parts[i]
        body = parts[i+1].split('\n## ', 1)[0]
        m = re.search(r'-\s*(?:\*\*)?証明(?:\*\*)?:\s*([\s\S]*)$', body)
        if m:
            draft_lens[f'R46-{p}/{dl}'] = len(m.group(1).strip())

print(f"CANDIDATES: {len(audit['lemma_candidates'])}")
cand_by_id = {c['provisional_id']: c for c in audit['lemma_candidates']}
src_map = {}

for c in audit['lemma_candidates']:
    pid = c['provisional_id']
    deps = c.get('depends_on') or []
    hyps = c.get('hypotheses') or []
    same = [d for d in deps if d.startswith('C-R46-')]
    src = c['source']
    if src in draft_lens:
        src_map[pid] = draft_lens[src]
    print(f"  {pid} ({src}) diff={(c.get('formalization') or {}).get('difficulty')} proof={len(c['proof'].strip())} src={draft_lens.get(src)} same_deps={same}")

    # Reference section strictly matches depends_on (R44 Advisor 2)
    refs = []
    for d in deps:
        if d in ledger:
            o = ledger[d]
            ft = ''
            if o.get('formal_status') == '形式検証済み' and o.get('notes'):
                m_ft = re.search(r'FT-\d{4}', o['notes'])
                if m_ft:
                    ft = f' ({m_ft.group(0)})'
            refs.append(f"### {d}（{o['status']} / {o['formal_status']}{ft}）\n{o['statement']}\n")
        elif d in cand_by_id:
            co = cand_by_id[d]
            refs.append(f"### {d}（同一ラウンド前提候補：{co['source']}）\n{co['statement']}\n")
        elif d == 'Classical.choice':
            refs.append(f"### Classical.choice\nZFC 標準の選択公理（Lean 標準公理）。\n")
        else:
            refs.append(f"### {d}\n（警告：台帳にも同ラウンド候補にも未検出）\n")

    md = (
        f"# 候補 {pid}（出典: {src}）\n\n"
        f"## 主張\n{c['statement']}\n\n"
        f"## 仮定\n" + ('\n'.join(f'- {h}' for h in hyps) if hyps else '- なし') + "\n\n"
        f"## 依存\n" + (', '.join(deps) if deps else 'なし') + "\n\n"
        f"## 証明\n{c['proof']}\n\n"
        f"---\n\n## 参照される主張の全文（検証用）\n\n" + '\n'.join(refs)
    )
    (outdir / f'{pid}.md').write_text(md, encoding='utf-8', newline='\n')

pathlib.Path('record/scratch/R46/src_map.json').write_text(json.dumps(src_map, ensure_ascii=False, indent=2), encoding='utf-8')

print(f"\nDEAD ENDS: {len(audit['dead_ends'])}")
for i, x in enumerate(audit['dead_ends'], 1):
    print(f"  DE-{i} ({x.get('source')}): {x['statement'][:110]}")
