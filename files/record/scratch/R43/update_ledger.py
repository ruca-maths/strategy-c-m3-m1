import json, pathlib, re

R = 'R43'
audit43 = json.load(open(f'rounds/{R}/audit.json', encoding='utf-8'))
audit42 = json.load(open('rounds/R42/audit.json', encoding='utf-8'))
plan = json.load(open(f'rounds/{R}/plan.json', encoding='utf-8'))
rd = lambda f: [json.loads(l) for l in open(f, encoding='utf-8') if l.strip()]

L = rd('ledger/ledger.jsonl')
X = rd('ledger/dead_ends.jsonl')
A = rd('record/attempts.jsonl')
assert len(L) == 495 and len(X) == 184 and len(A) == 161, f'Unexpected counts: L={len(L)}, X={len(X)}, A={len(A)}'

ORDER = [
    # Carryover R42-P3 chain (5)
    'C-R43-01', 'C-R43-02', 'C-R43-03', 'C-R43-04r', 'C-R43-05r',
    # R43-P1 chain (6)
    'C-R43-06', 'C-R43-07', 'C-R43-08', 'C-R43-09', 'C-R43-10', 'C-R43-11',
    # R43-P2 chain (8)
    'C-R43-12', 'C-R43-13', 'C-R43-14', 'C-R43-15', 'C-R43-16', 'C-R43-17', 'C-R43-18', 'C-R43-19',
]
assert 'C-R43-99' not in ORDER and 'CAL-R43-01' not in ORDER

M = {k: f'L-{496 + n:04d}' for n, k in enumerate(ORDER)}
M_ALIAS = dict(M)
M_ALIAS['C-R43-04'] = M['C-R43-04r']
M_ALIAS['C-R43-05'] = M['C-R43-05r']
# R42 carryover aliases
M_ALIAS['C-R42-19'] = M['C-R43-01']
M_ALIAS['C-R42-11'] = M['C-R43-01']
M_ALIAS['C-R42-13'] = M['C-R43-02']
M_ALIAS['C-R42-14'] = M['C-R43-03']
M_ALIAS['C-R42-15'] = M['C-R43-04r']
M_ALIAS['C-R42-16'] = M['C-R43-05r']

DRAFT_MAP = {
    'C-R42-10': '草稿留保 R42-P1/D-L3',
    'C-R42-12': '草稿留保 R42-P3/D-L2',
}

print('Mapping:')
for k in ORDER:
    print(f'  {k} -> {M[k]}')

def rep(t):
    if not isinstance(t, str):
        return t
    for a, b in sorted(M_ALIAS.items(), key=lambda kv: -len(kv[0])):
        t = t.replace(a, b)
    for a, b in sorted(DRAFT_MAP.items(), key=lambda kv: -len(kv[0])):
        t = t.replace(a, b)
    return t

def parse_cand_md(path):
    txt = pathlib.Path(path).read_text(encoding='utf-8')
    body = txt.split('\n---\n', 1)[0]
    m_st = re.search(r'## 主張\n([\s\S]*?)\n+## 仮定\n', body)
    m_hy = re.search(r'## 仮定\n([\s\S]*?)## 依存\n', body)
    m_dp = re.search(r'## 依存\n([\s\S]*?)\n+## 証明\n', body)
    m_pr = re.search(r'## 証明\n([\s\S]*?)$', body)
    assert m_st and m_hy and m_dp and m_pr, f'Failed to parse {path}'
    st = m_st.group(1).strip()
    hy = [ln[2:].strip() for ln in m_hy.group(1).strip().splitlines() if ln.strip().startswith('- ')]
    dp = [x.strip() for x in m_dp.group(1).strip().split(',') if x.strip() and x.strip() != 'なし']
    pr = m_pr.group(1).strip()
    return st, hy, dp, pr

def clean_deps_and_text(pid, st, hy, dp, pr):
    if pid == 'C-R43-16':
        dp = [d for d in dp if d != 'C-R43-14']
    if pid == 'C-R43-01':
        # Apply minor hygiene if needed (none structural)
        pass
    return st, hy, dp, pr

audit43_by_id = {c['provisional_id']: c for c in audit43['lemma_candidates']}
audit42_by_id = {c['provisional_id']: c for c in audit42['lemma_candidates']}

carry_meta = {
    'C-R43-01': ('C-R42-11', 'C-R42-19', 'R42-P3/D-L1', 'M'),
    'C-R43-02': ('C-R42-13', None, 'R42-P3/D-L3', 'M'),
    'C-R43-03': ('C-R42-14', None, 'R42-P3/D-L4', 'M'),
    'C-R43-04r': ('C-R42-15', 'C-R43-04', 'R42-P3/D-L5', 'M'),
    'C-R43-05r': ('C-R42-16', 'C-R43-05', 'R42-P3/D-L6', 'S'),
}

extra_note = {
    'C-R43-01': ' R42 繰越（C-R42-19 最小修復版）。L-0397 非依存の境界保存 CP 閉族構成。',
    'C-R43-02': ' R42 繰越（C-R42-13）。',
    'C-R43-03': ' R42 繰越（C-R42-14）。',
    'C-R43-04r': ' R42 繰越（C-R42-15 / C-R43-04 最小修復版）。',
    'C-R43-05r': ' R42 繰越（C-R42-16 / C-R43-05 最小修復版）。',
    'C-R43-06': ' P1 鎖の根。任意の位相空間での 2 層バッファ V_{n,U} 構成（AC 不要）。',
    'C-R43-07': ' P1 鎖の根。M_0 空間の各点での単一 CP clopen 開近傍基（AC 不要）。',
    'C-R43-08': ' P1 鎖。第一可算 T_3 × M_0 の任意部分空間 F での境界保存単一 CP 開近傍基性と性質 (P)。',
    'C-R43-09': ' P1 鎖。Y_0 := ℝ × C_k(ℙ, {0,1}) は非第一可算・非零次元な M_1/M_3 空間。',
    'C-R43-10': ' P1 鎖。商空間 Z_0 := Y_0/({0}×K_0) は M_1 だが点 ∗ で [L-0501] 仮定が破綻。',
    'C-R43-11': ' P1 鎖の最終段。(P1-M) を肯定解決し、距離空間・可算積を含む全部分空間へ拡張。',
    'C-R43-12': ' P2 鎖の根。Z_ℙ := C_{I_ctbl}(ℙ, ℝ) の基礎構造・L_s^k/N_s^k・κ_f/κ̄_f。',
    'C-R43-13': ' P2 鎖。W_K の包含・開性。',
    'C-R43-14': ' P2 鎖。Bad(f) に対する K 非依存の排除開集合 V_s。',
    'C-R43-15': ' P2 鎖。(D1)(D2)、全 f で Bad(f) が (∗) を満たすこと、および生の T_K・{W_K} の反例 (3a)(3b)。',
    'C-R43-16': ' P2 鎖。T_K ∩ Bad(f) = ∅ ⇒ f ∈ cl(W_K)（検証指摘により未使用の C-R43-14 を依存から削除）。',
    'C-R43-17': ' P2 鎖の核心。可算コンパクト包 φ(K) ∈ I_ctbl(ℙ) の構成と条件 (∗) 下での有限抽出。',
    'C-R43-18': ' P2 鎖。0 ∈ Z_ℙ の単一 CP 開近傍基 𝒰 と 𝒰_n の構成。',
    'C-R43-19': ' P2 鎖の最終段：**Proj.IsM1(Z_ℙ) を ZFC 無条件に証明**。Z_ℙ := C_{I_ctbl}(ℙ, ℝ) は反例候補から完全に除外。',
}

def app(p, objs):
    data = open(p, 'rb').read()
    pre = b'' if not data or data.endswith(b'\r\n') else b'\r\n'
    open(p, 'ab').write(pre + ''.join(json.dumps(o, ensure_ascii=False) + '\r\n' for o in objs).encode('utf-8'))

existing_ids = {o['id'] for o in L}
new_ids = set(M.values())
all_valid_ids = existing_ids | new_ids

lg = []
q = []
for p in ORDER:
    i = M[p]
    v = json.load(open(f'rounds/{R}/verdicts/{p}.json', encoding='utf-8'))
    assert v['verdict'] in ('合格', '前提つき合格') and v['confidence'] >= 0.7, (p, v['verdict'], v['confidence'])
    assert all(iss.get('severity') not in ('重大', '致命的') for iss in v.get('issues', [])), p
    for prm in v.get('unverified_premises', []):
        prm_id = prm.split('（', 1)[0].strip()
        assert prm_id in M_ALIAS, f'Unverified premise {prm} in {p} not adopted!'

    if p in carry_meta:
        orig42, prev43, source, diff_fb = carry_meta[p]
        ac = audit42_by_id.get(orig42) or {}
        fz = ac.get('formalization') or {}
        diff = fz.get('difficulty', diff_fb) if isinstance(fz, dict) else diff_fb
        orig_note = f'（元仮ID: {orig42}' + (f' / {prev43}' if prev43 else '') + '）'
        rnd_tag = 'R42繰越/R43'
    else:
        ac = audit43_by_id[p]
        source = ac['source']
        fz = ac.get('formalization') or {}
        diff = fz.get('difficulty', 'M') if isinstance(fz, dict) else 'M'
        orig_note = ''
        rnd_tag = R

    st, hy, dp, pr = parse_cand_md(f'record/scratch/{R}/cands/{p}.md')
    st, hy, dp, pr = clean_deps_and_text(p, st, hy, dp, pr)

    st = rep(st)
    hy = [rep(h) for h in hy]
    pr = rep(pr)
    deps = sorted({rep(d) for d in dp})
    for d in deps:
        assert d in all_valid_ids, f'Invalid dep {d} in {p} ({i})'

    iss_lines = []
    for x in v.get('issues', []):
        fix = x.get('suggested_fix')
        fix_txt = f" ／ 差し替え・1 行修正案: {rep(str(fix))}" if fix else ''
        iss_lines.append(f"- [{x['location']}] ({x['kind']}): {rep(x['description'])}{fix_txt}\n")
    iss_md = ''.join(iss_lines) or 'なし\n'

    for field_name, val in [('statement', st), ('proof', pr), ('hypotheses', '\n'.join(hy))]:
        assert 'C-R42-' not in val and 'C-R43-' not in val, f'Stray C-R4x- in {p} {field_name}: {val[:200]}'

    note = (
        f"{R} 単独検証: {v['verdict']}（confidence: {v['confidence']}）。"
        f"規則 3 軽微注記・1 行修正案 {len(v['issues'])} 件を ledger/proofs/{i}.md に反映記録（rounds/{R}/verdicts/{p}.json）。"
        + rep(extra_note.get(p, ''))
    )
    note_chk = note.replace(f'rounds/{R}/verdicts/{p}.json', '')
    for a_old in ['C-R42-19', 'C-R42-11', 'C-R42-13', 'C-R42-14', 'C-R42-15', 'C-R42-16', 'C-R43-04', 'C-R43-05', 'C-R43-14']:
        note_chk = note_chk.replace(a_old, '')
    assert 'C-R42-' not in note_chk and 'C-R43-' not in note_chk, f'Stray C-R4x- in {p} note: {note}'

    lg.append(dict(
        id=i, provisional_id=p, statement=st, hypotheses=hy, depends_on=deps,
        unverified_premises=[], status='非形式検証済み', formal_status='未着手',
        source=source, round=R, confidence=v['confidence'], difficulty=diff,
        proof_file=f'ledger/proofs/{i}.md', notes=note,
    ))
    q.append(dict(
        id=i, provisional_id=p, priority=int(i[2:]), difficulty=diff,
        source=source, round=R, status='queued', split_note='', statement=st,
    ))

    pathlib.Path(f'ledger/proofs/{i}.md').write_text(
        f"# {i}\n\n"
        f"- **仮ID**: {p}{orig_note}\n"
        f"- **出典**: {source}（ラウンド {rnd_tag}）\n"
        f"- **状態**: 非形式検証済み（形式状態: 未着手）\n"
        f"- **検証判定**: {v['verdict']}（confidence: {v['confidence']}）\n"
        f"- **難易度見積もり**: {diff}\n\n"
        f"## 主張\n{st}\n\n"
        f"## 仮定\n" + (''.join(f'- {h}\n' for h in hy) if hy else '- なし\n') +
        f"\n## 依存補題\n" + (''.join(f'- [{d}]\n' for d in deps) if deps else '- なし\n') +
        f"\n## 未検証の前提\nなし（同ラウンド前提はすべて検証合格済み）\n"
        f"\n## 証明\n{pr}\n\n"
        f"## 検証注記（軽微・規則 3 補足／1 行修正案）\n{iss_md}",
        encoding='utf-8',
        newline='\n',
    )

# Compute transitive closure of L-0514 (C-R43-19) and L-0506 (C-R43-11)
by_id = {o['id']: o for o in L + lg}
def closure(root):
    seen, stack = set(), [root]
    while stack:
        cur = stack.pop()
        for d in by_id[cur].get('depends_on', []):
            if d not in seen and d in by_id:
                seen.add(d)
                stack.append(d)
    return seen

cl_p2 = closure(M['C-R43-19'])
cl_p1 = closure(M['C-R43-11'])
print(f"Closure {M['C-R43-19']} (Proj.IsM1(Z_P)): {len(cl_p2)} deps | L-0397={'L-0397' in cl_p2} | L-0423={'L-0423' in cl_p2}")
print(f"Closure {M['C-R43-11']} (P1 Thm 1):        {len(cl_p1)} deps | L-0397={'L-0397' in cl_p1} | L-0423={'L-0423' in cl_p1}")

app('ledger/ledger.jsonl', lg)
app('formal/queue.jsonl', q)

# Dead ends X-0185 .. X-0188
assert len(audit43['dead_ends']) == 4, len(audit43['dead_ends'])
de = []
for k, x in enumerate(audit43['dead_ends']):
    obj_x = dict(
        id=f'X-{185 + k:04d}', round=R, source=x['source'],
        statement=rep(x['statement']),
        counterexample=rep(x.get('counterexample', '')),
        how_verified=rep(x.get('how_verified', '')),
    )
    txt_x = json.dumps(obj_x, ensure_ascii=False)
    assert 'C-R42-' not in txt_x and 'C-R43-' not in txt_x, f'Stray C-R4x- in X-{185+k:04d}: {txt_x}'
    de.append(obj_x)
app('ledger/dead_ends.jsonl', de)

src_cnt = {}
for item in lg:
    key = item['source'][:6]
    src_cnt[key] = src_cnt.get(key, 0) + 1

att = []
for s in plan['slots']:
    n = s['slot']
    v = json.load(open(f'rounds/{R}/verdicts/{n}.json', encoding='utf-8'))
    att.append(dict(
        round=R, slot=n, direction=f"{s['type']}: {s['target'][:70]}",
        goal=s['target'][:200], verdict=v['verdict'], confidence=v['confidence'],
        target_match=v['target_match'], lemma_count=src_cnt.get(f'{R}-{n}', 0),
        unverified_premises=v.get('unverified_premises', []),
        draft_file=f'rounds/{R}/drafts/{n}.md',
        verdict_file=f'rounds/{R}/verdicts/{n}.json',
    ))
app('record/attempts.jsonl', att)

# Final assertions & CRLF checks
for jf in ['ledger/ledger.jsonl', 'formal/queue.jsonl', 'ledger/dead_ends.jsonl', 'record/attempts.jsonl']:
    raw = open(jf, 'rb').read()
    assert b'\n' not in raw.replace(b'\r\n', b''), f'Bare LF found in {jf}!'
    for line in raw.decode('utf-8').splitlines():
        if line.strip():
            json.loads(line)

L2 = rd('ledger/ledger.jsonl')
X2 = rd('ledger/dead_ends.jsonl')
A2 = rd('record/attempts.jsonl')
assert len(L2) == 495 + len(ORDER), len(L2)
assert len(X2) == 184 + 4, len(X2)
assert len(A2) == 161 + 2, len(A2)
ids2 = {o['id'] for o in L2}
for o in L2[-len(ORDER):]:
    for d in o['depends_on']:
        assert d in ids2, (o['id'], d)
    assert 'C-R42-' not in o['statement'] and 'C-R43-' not in o['statement'], o['id']
assert 'C-R43-99' not in {o.get('provisional_id') for o in L2}
assert 'CAL-R43-01' not in {o.get('provisional_id') for o in L2}
print(f"SUCCESS: ledger={len(L2)} (+{len(ORDER)}: L-0496..L-{495+len(ORDER):04d}), dead_ends={len(X2)} (+4: X-0185..X-0188), attempts={len(A2)} (+2)")
print('Counts by source:', src_cnt)
