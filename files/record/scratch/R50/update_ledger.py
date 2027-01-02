import json, pathlib, re

R = 'R50'
audit = json.load(open(f'rounds/{R}/audit.json', encoding='utf-8'))
plan = json.load(open(f'rounds/{R}/plan.json', encoding='utf-8'))
rd = lambda f: [json.loads(l) for l in open(f, encoding='utf-8') if l.strip()]

L = rd('ledger/ledger.jsonl')
X = rd('ledger/dead_ends.jsonl')
A = rd('record/attempts.jsonl')
assert len(L) == 591 and len(X) == 227 and len(A) == 182, f'Unexpected counts: L={len(L)}, X={len(X)}, A={len(A)}'

ORDER = [f'C-R50-{k:02d}' for k in range(1, 12)]
M = {k: f'L-{592 + n:04d}' for n, k in enumerate(ORDER)}

# Use repaired file/verdict for C-R50-04 and C-R50-05
REPAIRED = {'C-R50-04': 'C-R50-04r', 'C-R50-05': 'C-R50-05r'}

print('Mapping:')
for k in ORDER:
    print(f'  {k} -> {M[k]}' + (f' (via {REPAIRED[k]})' if k in REPAIRED else ''))

def rep(t):
    if not isinstance(t, str):
        return t
    for a, b in sorted(M.items(), key=lambda kv: -len(kv[0])):
        t = t.replace(a + 'r', b)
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

audit_by_id = {c['provisional_id']: c for c in audit['lemma_candidates']}

extra_note = {
    'C-R50-01': ' P1 鎖。M_3 空間における局所クラス ℰ の局所閉部分空間（開・閉を含む）への遺伝（Nagata–Smirnov 非依存）。',
    'C-R50-02': ' P1 鎖（C-R50-01 依存）。A_H(L)=∅ 上の L-局所有限 Baire 族閉包和の疎性と、混在 [L-0584](2a)(2b)＋可算閉 M_1 和＋疎集合の統一除外。注：[L-0571] の台帳ヘッダ未検証前提 Nagata–Smirnov は (2b)(3a) のみで、本補題が使う (1b)(2c) は非依存。',
    'C-R50-03': ' P1 鎖（C-R50-01・C-R50-02 依存、R50 最強統合除外定理）。非閉 S ⊇ K_H(Y) ∩ U（≠∅）に対する [L-0584](2a)(2b) と [L-0591](a) の統合除外（Δ=∅ で局所化非閉 (I-P1a) を包含）。注：[L-0571](1a)(1b) および [L-0559] 定義は Nagata–Smirnov 非依存。',
    'C-R50-04': ' P2 鎖の根（最小差分修復版 C-R50-04r で 0^ω 定義・∀f∈C_cw 量化範囲・引用範囲整理を反映し合格 0.93）。点評価連続性、2 片凸折れ線 φ̃_η の不等式 (i)–(vi)、m_c 自己同相性。',
    'C-R50-05': ' P2 鎖（最小差分修復版 C-R50-05r で N_s^k の i<n→i≤n 誤記を修正し前提つき合格 0.93）。条件 (M0)(M2)(M3) 下の任意部分空間 C\' ⊆ C_cw における単一 CP 開族 W_b^{C\'} の完全構成（[L-0267] 適用）。',
    'C-R50-06': ' P2 鎖（R50 最重要成果）。(M0)–(M3) 統一除外定理、および C_cw 自身で 0 ∈ C_CP(C_cw) ⊆ A_H(C_cw)（さらに全定数関数 c·1 ∈ C_CP ⊆ A_H）となり [L-0575](1) の (E) 反例候補から完全除外。',
    'C-R50-07': ' P2 鎖。C_cw^{gap} における {O_b : b ∈ 𝔹} による極めて短い単一 CP clopen 近傍基構成（Lean 形式化の好適候補）。',
    'C-R50-08': ' P2 鎖（C-R50-04/05/06/07 依存）。C_cw^0, C_cw^{sup}, C_cw^{gap} の 3 候補すべての性質検証（C_cw^0, C_cw^{gap} は (EB)・(3a)・(3c)・(3d) 保持と Z_1 埋込付き）と 0 ∈ C_CP ⊆ A_H による一括除外。依存欄に C-R50-05 を追記（単独検証 issue #1）。',
    'C-R50-09': ' P3 鎖の根。D の全点孤立性（[L-0540] 非依存）、P_fan 閉包特徴付け、収束点列閉包公式、U_b 単調性。',
    'C-R50-10': ' P3 鎖（C-R50-09 依存）。S(p) 上 k-有界接近下の収束点列抽出（S(p)=∅ 無条件処理を含む）。',
    'C-R50-11': ' P3 鎖の主定理（C-R50-09・C-R50-10 依存）。高々 1 座標を除く k-有界制限（系：|S(p)| ≤ 1）で A_{(f_n)} 外域を含む WAP(Z_1) 証人の存在を ZFC 証明。',
}

def app(p, objs):
    data = open(p, 'rb').read()
    pre = b'' if not data or data.endswith(b'\r\n') else b'\r\n'
    open(p, 'ab').write(pre + ''.join(json.dumps(o, ensure_ascii=False) + '\r\n' for o in objs).encode('utf-8'))

existing_ids = {o['id'] for o in L}
all_valid_ids = existing_ids | set(M.values())

lg = []
q = []
for p in ORDER:
    i = M[p]
    vp = REPAIRED.get(p, p)
    v = json.load(open(f'rounds/{R}/verdicts/{vp}.json', encoding='utf-8'))
    assert v['mode'] == 'lemma' and v['target_match'] is None, (vp, v.get('mode'), v.get('target_match'))
    assert v['verdict'] in ('合格', '前提つき合格') and v['confidence'] >= 0.7, (vp, v['verdict'], v['confidence'])
    assert all(iss.get('severity') not in ('重大', '致命的') for iss in v.get('issues', [])), vp
    ext_unv = []
    for prm in v.get('unverified_premises', []):
        prm_id = prm.split('（', 1)[0].strip()
        if prm_id.startswith('C-R50-'):
            assert prm_id in M, f'Unverified premise {prm} in {vp} not adopted!'
        else:
            ext_unv.append(rep(prm))

    ac = audit_by_id[p]
    source = ac['source']
    fz = ac.get('formalization') or {}
    diff = fz.get('difficulty', 'M') if isinstance(fz, dict) else 'M'

    st, hy, dp, pr = parse_cand_md(f'record/scratch/{R}/cands/{vp}.md')

    # Apply verifier issue #1 for C-R50-08: ensure C-R50-05 in depends_on
    if p == 'C-R50-08' and 'C-R50-05' not in dp:
        dp.append('C-R50-05')

    st = rep(st)
    hy = [rep(h) for h in hy]
    pr = rep(pr)
    deps = sorted({rep(d) for d in dp if d != 'Classical.choice'})
    for d in deps:
        assert d in all_valid_ids, f'Invalid dep {d} in {p} ({i})'

    iss_lines = []
    for x in v.get('issues', []):
        fix = x.get('suggested_fix')
        fix_txt = f" ／ 差し替え・1 行修正案: {rep(str(fix))}" if fix else ''
        iss_lines.append(f"- [{x['location']}] ({x['kind']}): {rep(x['description'])}{fix_txt}\n")
    iss_md = ''.join(iss_lines) or 'なし\n'

    for field_name, val in [('statement', st), ('proof', pr), ('hypotheses', '\n'.join(hy))]:
        assert 'C-R50-' not in val, f'Stray C-R50- in {p} {field_name}: {val[:200]}'

    rep_tag = f"（最小修復版 {vp} で再検証）" if p in REPAIRED else ""
    note = (
        f"{R} 単独検証{rep_tag}: {v['verdict']}（confidence: {v['confidence']}）。"
        f"規則 3 軽微注記・1 行修正案 {len(v['issues'])} 件を ledger/proofs/{i}.md に記録（rounds/{R}/verdicts/{vp}.json）。"
        + rep(extra_note.get(p, ''))
    )
    note_chk = note.replace(f'rounds/{R}/verdicts/{vp}.json', '').replace(f'最小修復版 {vp}', '')
    assert 'C-R50-' not in note_chk, f'Stray C-R50- in {p} note: {note}'

    lg.append(dict(
        id=i, provisional_id=p, statement=st, hypotheses=hy, depends_on=deps,
        unverified_premises=ext_unv, status='非形式検証済み', formal_status='未着手',
        source=source, round=R, confidence=v['confidence'], difficulty=diff,
        proof_file=f'ledger/proofs/{i}.md', notes=note,
    ))
    q.append(dict(
        id=i, provisional_id=p, priority=int(i[2:]), difficulty=diff,
        source=source, round=R, status='queued', split_note='', statement=st,
    ))

    unv_md = ''.join(f'- {u}\n' for u in ext_unv) if ext_unv else 'なし（同ラウンド前提はすべて検証合格済み）\n'
    pathlib.Path(f'ledger/proofs/{i}.md').write_text(
        f"# {i}\n\n"
        f"- **仮ID**: {p}" + (f"（修復版 {vp}）" if p in REPAIRED else "") + "\n"
        f"- **出典**: {source}（ラウンド {R}）\n"
        f"- **状態**: 非形式検証済み（形式状態: 未着手）\n"
        f"- **検証判定**: {v['verdict']}（confidence: {v['confidence']}）\n"
        f"- **難易度見積もり**: {diff}\n\n"
        f"## 主張\n{st}\n\n"
        f"## 仮定\n" + (''.join(f'- {h}\n' for h in hy) if hy else '- なし\n') +
        f"\n## 依存補題\n" + (''.join(f'- [{d}]\n' for d in deps) if deps else '- なし\n') +
        f"\n## 未検証の前提\n{unv_md}"
        f"\n## 証明\n{pr}\n\n"
        f"## 検証注記（軽微・規則 3 補足／1 行修正案）\n{iss_md}",
        encoding='utf-8',
        newline='\n',
    )

# Check transitive closures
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

for k in ORDER:
    cl = closure(M[k])
    print(f"Closure {M[k]} ({k}): {len(cl)} deps | L-0397={'L-0397' in cl} | L-0423={'L-0423' in cl}")

app('ledger/ledger.jsonl', lg)
app('formal/queue.jsonl', q)

# Dead ends X-0228 .. X-0236 (9 items)
assert len(audit['dead_ends']) == 9, len(audit['dead_ends'])
de = []
for k, x in enumerate(audit['dead_ends']):
    obj_x = dict(
        id=f'X-{228 + k:04d}', round=R, source=x['source'],
        statement=rep(x['statement']),
        counterexample=rep(x.get('counterexample', '')),
        how_verified=rep(x.get('how_verified', '')),
    )
    txt_x = json.dumps(obj_x, ensure_ascii=False)
    assert 'C-R50-' not in txt_x, f'Stray C-R50- in X-{228+k:04d}: {txt_x}'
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
assert len(L2) == 591 + len(ORDER), len(L2)
assert len(X2) == 227 + 9, len(X2)
assert len(A2) == 182 + 3, len(A2)
ids2 = {o['id'] for o in L2}
for o in L2[-len(ORDER):]:
    for d in o['depends_on']:
        assert d in ids2, (o['id'], d)
    assert 'C-R50-' not in o['statement'], o['id']
print(f"SUCCESS: ledger={len(L2)} (+{len(ORDER)}: L-0592..L-{591+len(ORDER):04d}), dead_ends={len(X2)} (+9: X-0228..X-0236), attempts={len(A2)} (+3)")
print('Counts by source:', src_cnt)
