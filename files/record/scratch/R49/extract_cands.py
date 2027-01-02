import json, pathlib, re

audit = json.load(open('rounds/R49/audit.json', encoding='utf-8'))
ledger = {o['id']: o for o in (json.loads(l) for l in open('ledger/ledger.jsonl', encoding='utf-8') if l.strip())}
outdir = pathlib.Path('record/scratch/R49/cands')
outdir.mkdir(parents=True, exist_ok=True)

STEP_RE = re.compile(r'^\s*\d+\.', re.M)
def normalize_for_len(text):
    t = re.sub(r'\\[A-Za-z]+', '', text)
    t = re.sub(r'[\s{}$`]+', '', t)
    return t

def fix_nl(s):
    if not isinstance(s, str):
        return s
    return re.sub(r'\\n(?![A-Za-z])', '\n', s)

for c in audit['lemma_candidates']:
    c['statement'] = fix_nl(c['statement'])
    c['proof'] = fix_nl(c['proof'])
    c['hypotheses'] = [fix_nl(h) for h in (c.get('hypotheses') or [])]

# Build source D-Lx normalized proof lengths and step counts from R47, R48, R49
draft_stats = {}
sources = [
    ('R47', 'P3', 'rounds/R47/drafts/P3_stripped.md'),
    ('R48', 'P1', 'rounds/R48/drafts/P1_stripped.md'),
    ('R48', 'P3', 'rounds/R48/drafts/P3_stripped.md'),
    ('R49', 'P1', 'rounds/R49/drafts/P1_stripped.md'),
    ('R49', 'P2', 'rounds/R49/drafts/P2_stripped.md'),
    ('R49', 'P3', 'rounds/R49/drafts/P3_stripped.md'),
]
for rr, pp, path in sources:
    fp = pathlib.Path(path)
    if not fp.exists():
        continue
    txt = fp.read_text(encoding='utf-8')
    parts = re.split(r'^###\s+(D-L\d+)', txt, flags=re.M)
    for i in range(1, len(parts), 2):
        dl = parts[i]
        body = parts[i+1].split('\n## ', 1)[0]
        m = re.search(r'-\s*(?:\*\*)?証明(?:\*\*)?:\s*([\s\S]*)$', body)
        if m:
            pr = m.group(1).strip()
            draft_stats[f'{rr}-{pp}/{dl}'] = {
                'raw_len': len(pr),
                'norm_len': len(normalize_for_len(pr)),
                'steps': len(STEP_RE.findall(pr)),
            }

print(f"CANDIDATES: {len(audit['lemma_candidates'])}")
cand_by_id = {c['provisional_id']: c for c in audit['lemma_candidates']}
src_map = {}

for c in audit['lemma_candidates']:
    pid = c['provisional_id']
    deps = c.get('depends_on') or []
    hyps = c.get('hypotheses') or []
    same = [d for d in deps if d.startswith('C-R49-')]
    src = c['source']
    if src in draft_stats:
        src_map[pid] = draft_stats[src]
    ds = draft_stats.get(src, {})
    print(f"  {pid} ({src}) diff={(c.get('formalization') or {}).get('difficulty')} steps={len(STEP_RE.findall(c['proof']))}/{ds.get('steps')} norm={len(normalize_for_len(c['proof']))}/{ds.get('norm_len')} same_deps={same}")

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

pathlib.Path('record/scratch/R49/src_map.json').write_text(json.dumps(src_map, ensure_ascii=False, indent=2), encoding='utf-8')

print(f"\nDEAD ENDS: {len(audit['dead_ends'])}")
for i, x in enumerate(audit['dead_ends'], 1):
    print(f"  DE-{i} ({x.get('source')}): {x['statement'][:110]}")
