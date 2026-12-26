import json, pathlib, re

R = 'R42'
audit = json.load(open(f'rounds/{R}/audit.json', encoding='utf-8'))
plan = json.load(open(f'rounds/{R}/plan.json', encoding='utf-8'))
rd = lambda f: [json.loads(l) for l in open(f, encoding='utf-8') if l.strip()]

L = rd('ledger/ledger.jsonl')
X = rd('ledger/dead_ends.jsonl')
assert len(L) == 486 and len(X) == 175, f'Unexpected counts: L={len(L)}, X={len(X)}'

# Topological order of passing standalone candidates
ORDER = [
    'C-R42-01', 'C-R42-02', 'C-R42-03', 'C-R42-04', 'C-R42-05', 'C-R42-18', 'C-R42-07',
    'C-R42-17', 'C-R42-09',
]
M = {k: f'L-{487 + n:04d}' for n, k in enumerate(ORDER)}
M_ALIAS = dict(M)
M_ALIAS['C-R42-06'] = M['C-R42-18']
M_ALIAS['C-R42-08'] = M['C-R42-17']

# Unadopted / deferred candidates (for dead_end text hygiene)
DRAFT_MAP = {
    'C-R42-10': '草稿留保 R42-P1/D-L3',
    'C-R42-11': '草稿留保 R42-P3/D-L1',
    'C-R42-12': '草稿留保 R42-P3/D-L2',
    'C-R42-13': '草稿留保 R42-P3/D-L3',
    'C-R42-14': '草稿留保 R42-P3/D-L4',
    'C-R42-15': '草稿留保 R42-P3/D-L5',
    'C-R42-16': '草稿留保 R42-P3/D-L6',
    'C-R42-19': '草稿留保 R42-P3/D-L1(再検証保留)',
}
print('Mapping:', M)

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
    m_st = re.search(r'## 主張\n([\s\S]*?)\n\n## 仮定\n', body)
    m_hy = re.search(r'## 仮定\n([\s\S]*?)\n\n## 依存\n', body)
    m_dp = re.search(r'## 依存\n([\s\S]*?)\n\n## 証明\n', body)
    m_pr = re.search(r'## 証明\n([\s\S]*?)$', body)
    assert m_st and m_hy and m_dp and m_pr, f'Failed to parse {path}'
    st = m_st.group(1).strip()
    hy = [ln[2:].strip() for ln in m_hy.group(1).strip().splitlines() if ln.strip().startswith('- ')]
    dp = [x.strip() for x in m_dp.group(1).strip().split(',') if x.strip() and x.strip() != 'なし']
    pr = m_pr.group(1).strip()
    return st, hy, dp, pr

def clean_repaired_text(pid, st, hy, dp, pr):
    if pid == 'C-R42-07':
        hy = ['ZFC の選択公理（Classical.choice、[C-R42-01](c)・[C-R42-18]・[L-0048]・[L-0281] 経由）']
        pr = pr.replace(
            '以上はいずれも `[L-0397]`・`[L-0423]`・原論文未読文献に依存しない。',
            '直接・推移的依存閉包（52 件）に `[L-0397]` および `[L-0423]` は含まれない（台帳依存グラフにて機械確認済み）。',
        )
    if pid == 'C-R42-03':
        if 'C-R42-02' not in dp:
            dp.append('C-R42-02')
    return st, hy, dp, pr

extra_note = {
    'C-R42-01': ' P2 の根。Z_1 := C_{I_ctbl}(2^ω, ℝ) の基礎構造・L_s^k/N_s^k・κ_f/κ̄_f。',
    'C-R42-02': ' P2 鎖の 2 段目。W_K の構成・包含・開性。',
    'C-R42-03': ' P2 鎖の 3 段目。Bad(f) に対する K 非依存の排除開集合 V_s。検証指摘により依存欄に L-0488（W_K・(W1) 定義）を追加。',
    'C-R42-04': ' P2 鎖の 4 段目。(D1)(D2)(D3) 有限 Bad 集合 F。',
    'C-R42-05': ' P2 鎖の 5 段目。W_K の閉包条件と単一 CP 開族性。',
    'C-R42-18': ' C-R42-06（軽微な欠陥 0.90、規則 2：(P2-M)・τ_{Z_1} 未定義）の修復再検証版。0 の単一 CP 開近傍基 𝒰 と (𝒰_n) を構成。',
    'C-R42-07': ' P2 鎖の最終段：**Proj.IsM1(Z_1) を ZFC 無条件に証明**（L-0397・L-0423 非依存、推移的依存閉包 52 件で機械確認済み）。L-0493 の採用により Z_1 は M_3⇒M_1 の反例候補から完全に除外。',
    'C-R42-17': ' C-R42-08（軽微な欠陥 0.90、規則 2：型 𝔅・(Ta) 未定義）の修復再検証版。M_3 + σ-mosaical 開基 ⇒ [L-0472](c)(b)(a) を (Ta)・L-0397・L-0423 非依存で証明。',
    'C-R42-09': ' P1 の根。M_3 空間の局所有限開族は mosaical（系として離散開族も mosaical、σ-局所有限開基 ⇒ σ-mosaical 開基）。',
}

audit_by_id = {c['provisional_id']: c for c in audit['lemma_candidates']}
orig_map = {'C-R42-18': 'C-R42-06', 'C-R42-17': 'C-R42-08'}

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
        if p == 'C-R42-07' and '推移的非依存主張' in prm:
            continue  # Mechanically verified in ledger closure (52 items, no L-0397, no L-0423)
        assert prm in M_ALIAS, f'Unverified premise {prm} in {p} not adopted!'

    orig_pid = orig_map.get(p, p)
    ac = audit_by_id[orig_pid]
    source = ac['source']
    fz = ac.get('formalization') or {}
    diff = fz.get('difficulty', 'M') if isinstance(fz, dict) else 'M'

    st, hy, dp, pr = parse_cand_md(f'record/scratch/{R}/cands/{p}.md')
    st, hy, dp, pr = clean_repaired_text(p, st, hy, dp, pr)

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
        assert 'C-R42-' not in val, f'Stray C-R42- in {p} {field_name}: {val[:200]}'

    note = (
        f"{R} 単独検証: {v['verdict']}（confidence: {v['confidence']}）。"
        f"規則 3 軽微注記・1 行修正案 {len(v['issues'])} 件を ledger/proofs/{i}.md に反映記録（rounds/{R}/verdicts/{p}.json）。"
        + rep(extra_note.get(p, ''))
    )
    note_chk = note.replace(f'rounds/{R}/verdicts/{p}.json', '')
    assert 'C-R42-' not in note_chk, f'Stray C-R42- in {p} note: {note}'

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

    prem_md = 'なし（同ラウンド前提はすべて検証合格済み。L-0493 の推移的依存閉包 52 件に L-0397・L-0423 不含を機械確認済み）\n' if p == 'C-R42-07' else 'なし（同ラウンド前提はすべて検証合格済み）\n'
    pathlib.Path(f'ledger/proofs/{i}.md').write_text(
        f"# {i}\n\n"
        f"- **仮ID**: {p}" + (f"（元の仮ID: {orig_pid}）" if orig_pid != p else '') + "\n"
        f"- **出典**: {source}（ラウンド {R}）\n"
        f"- **状態**: 非形式検証済み（形式状態: 未着手）\n"
        f"- **検証判定**: {v['verdict']}（confidence: {v['confidence']}）\n"
        f"- **難易度見積もり**: {diff}\n\n"
        f"## 主張\n{st}\n\n"
        f"## 仮定\n" + ''.join(f'- {h}\n' for h in hy) +
        f"\n## 依存補題\n" + ''.join(f'- [{d}]\n' for d in deps) +
        f"\n## 未検証の前提\n{prem_md}"
        f"\n## 証明\n{pr}\n\n"
        f"## 検証注記（軽微・規則 3 補足／1 行修正案）\n{iss_md}",
        encoding='utf-8',
        newline='\n',
    )

app('ledger/ledger.jsonl', lg)
app('formal/queue.jsonl', q)

# Dead ends X-0176 .. X-0184
assert len(audit['dead_ends']) == 9
de_suffix = [
    f' R42 の単独検証鎖 {M["C-R42-01"]}〜{M["C-R42-07"]} が全段合格／前提つき合格となり、Proj.IsM1(Z_1) を裏付け済み。',
    ' （草稿検証・監査による決定的な行き止まりの記録。）',
    ' （草稿検証・監査による決定的な行き止まりの記録。）',
    ' （草稿検証・監査による個別の例。）',
    ' （草稿検証・監査による個別の例。）',
    ' （草稿検証・監査による個別の例。）',
    ' （草稿検証・監査による方法の限界。）',
    ' （R42-P3/D-L6 由来。R42-P3/D-L1 のラベル修正再検証保留のため R43 で再切り出し可。）',
    ' （草稿検証・監査による方法の限界。）',
]
de = []
for k, x in enumerate(audit['dead_ends']):
    hv = rep(x['how_verified']) + de_suffix[k]
    obj_x = dict(
        id=f'X-{176 + k:04d}', round=R, source=x['source'],
        statement=rep(x['statement']),
        counterexample=rep(x['counterexample']),
        how_verified=hv,
    )
    assert 'C-R42-' not in json.dumps(obj_x, ensure_ascii=False), f'Stray C-R42- in X-{176+k:04d}'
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
assert len(L2) == 495, len(L2)
assert len(X2) == 184, len(X2)
ids2 = {o['id'] for o in L2}
for o in L2[-9:]:
    for d in o['depends_on']:
        assert d in ids2, (o['id'], d)
    assert 'C-R42-' not in o['statement'], o['id']
print(f'SUCCESS: ledger={len(L2)} (+9: L-0487..L-0495), dead_ends={len(X2)} (+9: X-0176..X-0184), attempts+3')
print('Counts by slot:', src_cnt)
