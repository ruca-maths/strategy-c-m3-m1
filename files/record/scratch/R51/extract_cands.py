import json, pathlib, re

audit = json.load(open('rounds/R51/audit.json', encoding='utf-8'))
ledger = {o['id']: o for o in (json.loads(l) for l in open('ledger/ledger.jsonl', encoding='utf-8') if l.strip())}
outdir = pathlib.Path('record/scratch/R51/cands')
outdir.mkdir(parents=True, exist_ok=True)

# Sanity-check R50-P3 mapping for carryover C-R51-12 (R50-P3/D-L4)
assert ledger['L-0600']['source'].startswith('R50-P3/D-L1'), ledger['L-0600']['source']
assert ledger['L-0601']['source'].startswith('R50-P3/D-L2'), ledger['L-0601']['source']
assert ledger['L-0576']['formal_status'] in ('未着手', '形式検証済み'), ledger['L-0576']['formal_status']

STEP_RE = re.compile(r'^\s*\d+\.', re.M)
def normalize_for_len(text):
    t = re.sub(r'\\[A-Za-z]+', '', text)
    t = re.sub(r'[\s{}$`]+', '', t)
    return t

def fix_nl(s):
    if not isinstance(s, str):
        return s
    return re.sub(r'\\n(?![A-Za-z])', '\n', s)

# Build draft_stats from R51 stripped drafts and R50 P3
draft_stats = {}
sources = [
    ('R51', 'P1', 'rounds/R51/drafts/P1_stripped.md'),
    ('R51', 'P2', 'rounds/R51/drafts/P2_stripped.md'),
    ('R51', 'P3', 'rounds/R51/drafts/P3_stripped.md'),
    ('R50', 'P3', 'rounds/R50/drafts/P3_stripped.md'),
]
r50_p3_dl4_text = None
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
            if rr == 'R50' and pp == 'P3' and dl == 'D-L4':
                r50_p3_dl4_text = body

assert r50_p3_dl4_text is not None, "Could not find R50-P3/D-L4"

# Parse R50-P3/D-L4 and rewrite [D-L1] -> [L-0600], [D-L2] -> [L-0601], 0^ω -> explicit def
m_st = re.search(r'-\s*(?:\*\*)?主張(?:\*\*)?:\s*([\s\S]*?)\n-\s*(?:\*\*)?依存(?:\*\*)?:', r50_p3_dl4_text)
m_pr = re.search(r'-\s*(?:\*\*)?証明(?:\*\*)?:\s*([\s\S]*)$', r50_p3_dl4_text)
assert m_st and m_pr, "Failed to parse R50-P3/D-L4"
dl4_st = m_st.group(1).strip()
dl4_pr = m_pr.group(1).strip()
dl4_pr = dl4_pr.replace('[D-L1]', '[L-0600]').replace('[D-L2]', '[L-0601]')
dl4_pr = dl4_pr.replace('$S(p) = \\emptyset$', '$S(p) := \\{n \\in \\mathbb{N} : p(n) = \\mathbf{0}\\} = \\emptyset$')
dl4_pr = dl4_pr.replace('b := 0^\\omega', '\\forall r \\in \\mathbb{N},\\ b(r) := 0')
dl4_pr = dl4_pr.replace('b := 0^ω', '∀ r ∈ ℕ, b(r) := 0')
assert '0^' not in dl4_pr, "Unexpected 0^ notation left in R50-P3/D-L4 proof"
dl4_st = dl4_st.replace('\\tau_{Z_1}', '\\tau_Z').replace('τ_{Z_1}', 'τ_Z')
dl4_pr = dl4_pr.replace('\\tau_{Z_1}', '\\tau_Z').replace('τ_{Z_1}', 'τ_Z')
dl4_st_full = (
    "ℕ := {0, 1, 2, …}、P_fan, τ_fan, 𝟎, p_{a, c}, D, Z_1, π_n, U_b は [L-0576] の定義（すべて Type 0；τ_Z は Z_1 の積位相）、"
    "全単射 (a, c) ↦ p_{a, c} の逆写像成分 k, j : D → ℕ（各 d ∈ D が d = p_{k(d), j(d)} と一意表示）は [L-0600] の定義に従う。"
    + dl4_st
)
c12 = {
    'provisional_id': 'C-R51-12',
    'source': 'R50-P3/D-L4',
    'statement': dl4_st_full,
    'hypotheses': [
        'ℕ := {0, 1, 2, …}、P_fan, τ_fan, 𝟎, p_{a, c}, D, Z_1, π_n, U_b は [L-0576] の通り（Type 0）。',
        '逆写像成分 k, j : D → ℕ は [L-0600] の通り。',
        'A ⊆ D^ℕ、p ∈ cl_{Z_1}(A) ∖ A、かつ cl_{Z_1}(A) ⊆ D^ℕ ∪ {p}。',
        'ZFC の選択公理（Classical.choice）を仮定する。',
        '参照補題ヘッダ確認: [L-0576], [L-0600], [L-0601] はいずれも非形式検証済み・形式未着手（台帳ヘッダ上の未検証の前提: なし）。'
    ],
    'depends_on': ['L-0576', 'L-0600', 'L-0601', 'Classical.choice'],
    'proof': dl4_pr,
    'unverified_premises': [],
    'overlap': None,
    'formalization': {'mathlib_concepts': ['Countable', 'Classical.choice', 'TopologicalSpace'], 'difficulty': 'M', 'split': ''},
}

all_cands = list(audit['lemma_candidates']) + [c12]
EXTRA_DEPS = {
    'C-R51-05': ['L-0387'],
    'C-R51-06': ['L-0387'],
    'C-R51-07': ['L-0047', 'L-0387'],
    'C-R51-09': ['L-0047', 'L-0385', 'L-0387'],
}
for c in all_cands:
    c['statement'] = fix_nl(c['statement'])
    c['proof'] = fix_nl(c['proof'])
    c['hypotheses'] = [fix_nl(h) for h in (c.get('hypotheses') or [])]
    if c['provisional_id'] in EXTRA_DEPS:
        for ed in EXTRA_DEPS[c['provisional_id']]:
            if ed not in c['depends_on']:
                c['depends_on'].append(ed)
    if c['provisional_id'] == 'C-R51-10':
        c['statement'] = c['statement'].replace(', τ_{Z_1}', '').replace('τ_{Z_1}', 'Z_1 の積位相')
        c['hypotheses'][0] = c['hypotheses'][0].replace(', τ_{Z_1}', '').replace('τ_{Z_1}', 'Z_1 の積位相')

# Sanity check C-R51-01..11 didn't lose anything and print stats
print(f"CANDIDATES (incl carryover C-R51-12): {len(all_cands)}")
cand_by_id = {c['provisional_id']: c for c in all_cands}
src_map = {}

for c in all_cands:
    pid = c['provisional_id']
    deps = c.get('depends_on') or []
    hyps = c.get('hypotheses') or []
    same = [d for d in deps if d.startswith('C-R51-')]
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

pathlib.Path('record/scratch/R51/src_map.json').write_text(json.dumps(src_map, ensure_ascii=False, indent=2), encoding='utf-8')
print("WROTE 12 candidate files + src_map.json")
