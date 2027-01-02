import json, pathlib, re

R = 'R55'
audit = json.load(open(f'rounds/{R}/audit.json', encoding='utf-8'))
ledger = {o['id']: o for o in (json.loads(l) for l in open('ledger/ledger.jsonl', encoding='utf-8') if l.strip())}
cand_map = {c['provisional_id']: c for c in audit['lemma_candidates']}

def read_direct_unverified(lid):
    p = pathlib.Path(f'ledger/proofs/{lid}.md')
    if not p.exists():
        return 'なし'
    txt = p.read_text(encoding='utf-8')
    m = re.search(r'## 未検証の前提\n([\s\S]*?)(?:\n## |\Z)', txt)
    if not m:
        return 'なし'
    val = re.sub(r'\s+', ' ', m.group(1)).strip()
    return val if val else 'なし'

def extract_draft_proof(source):
    m = re.match(r'^R55-(P[123])/(D-L\d+)$', source)
    if not m:
        return None
    slot, dl = m.group(1), m.group(2)
    txt = pathlib.Path(f'rounds/{R}/drafts/{slot}.md').read_text(encoding='utf-8')
    pat = rf'### {re.escape(dl)}\b[\s\S]*?(?=\n### |\n## |\Z)'
    mm = re.search(pat, txt)
    if not mm:
        return None
    blk = mm.group(0)
    mp = re.search(r'-\s*(?:\*\*)?証明(?:\*\*)?:\s*([\s\S]*)$', blk)
    return mp.group(1).strip() if mp else blk

def norm_len(text):
    t = re.sub(r'\\[A-Za-z]+', '', text)
    t = re.sub(r'[\s{}$`]+', '', t)
    return len(t)

out_dir = pathlib.Path(f'record/scratch/{R}/cands')
out_dir.mkdir(parents=True, exist_ok=True)
src_map = {}

for c in audit['lemma_candidates']:
    pid = c['provisional_id']
    deps = c['depends_on']
    st = c['statement'].strip()
    hy = [h.strip() for h in c.get('hypotheses', []) if h.strip()]
    pr = c['proof'].strip()

    ref_lines = []
    for did in deps:
        if did.startswith('L-'):
            o = ledger[did]
            unv = read_direct_unverified(did)
            ref_lines.append(
                f"### {did} [{o['status']}/{o['formal_status']}]（直接未検証前提: {unv}）\n"
                f"{o['statement'].strip()}\n"
            )
        elif did in cand_map:
            ref_lines.append(
                f"### {did} [同ラウンド候補（未検証・前提仮定として参照）]\n"
                f"{cand_map[did]['statement'].strip()}\n"
            )
        else:
            raise AssertionError(f"Unknown dep {did} in {pid}")

    body = (
        f"# 候補 {pid}（出典: {c['source']}）\n\n"
        f"## 主張\n{st}\n\n"
        f"## 仮定\n" + ''.join(f'- {h}\n' for h in hy) +
        f"\n## 依存\n" + (', '.join(deps) if deps else 'なし') + "\n\n"
        f"## 証明\n{pr}\n\n"
        f"---\n"
        f"## 参照補題（depends_on 全文・台帳ヘッダ機械転記）\n\n"
        + '\n'.join(ref_lines)
    )
    out_p = out_dir / f'{pid}.md'
    out_p.write_text(body, encoding='utf-8', newline='\n')

    dp = extract_draft_proof(c['source'])
    src_map[pid] = {'norm_len': norm_len(dp) if dp else 0, 'steps': 0}
    print(f"EXTRACTED {pid} ({c['source']}): {len(body)} chars, deps={len(deps)}")

pathlib.Path(f'record/scratch/{R}/src_map.json').write_text(
    json.dumps(src_map, ensure_ascii=False, indent=2) + '\n',
    encoding='utf-8', newline='\n'
)
print('WROTE src_map.json')
print('DEAD_ENDS:', len(audit['dead_ends']))
for i, de in enumerate(audit['dead_ends']):
    print(f"  DE-{i+1}: {de['statement'][:80]}")
print('SUBMITTED:', [(x['provisional_id'], x['reason'][:60]) for x in audit['summary']['submitted_for_lemma_mode']])
