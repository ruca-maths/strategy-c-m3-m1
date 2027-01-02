import json, pathlib, re

R = 'R49'
audit = json.load(open(f'rounds/{R}/audit.json', encoding='utf-8'))
plan = json.load(open(f'rounds/{R}/plan.json', encoding='utf-8'))
rd = lambda f: [json.loads(l) for l in open(f, encoding='utf-8') if l.strip()]

L = rd('ledger/ledger.jsonl')
X = rd('ledger/dead_ends.jsonl')
A = rd('record/attempts.jsonl')
assert len(L) == 580 and len(X) == 224 and len(A) == 179, f'Unexpected counts: L={len(L)}, X={len(X)}, A={len(A)}'

ORDER = [f'C-R49-{k:02d}' for k in range(1, 12)]
M = {k: f'L-{581 + n:04d}' for n, k in enumerate(ORDER)}

# Use repaired file/verdict for C-R49-09
REPAIRED = {'C-R49-09': 'C-R49-09rr'}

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
    'C-R49-01': ' R47 保留キュー回収。M_0 空間の互いに素非空 clopen 族縮約閉商による開閉連続全射・M_0 保存（L-0397 非依存）。',
    'C-R49-02': ' R48 保留キュー回収。強形 𝒮 witness (q, 𝒮_q) からの非入れ子列 (B_n, a_n) 抽出（集積点は q のみ／部分列非収束）と各 W_B 内の非退化 A_H=∅ 核 H_q ∩ W_B。',
    'C-R49-03': ' R48 保留キュー回収。Z_1 := P_fan^ℕ の Baire 性・閉自己埋め込み、σ-閉 WAP ⇔ WAP 同値還元（¬WAP(Z_1) なら Z_2, Z_3 も非 σ-閉 WAP）、Z_1/Z_2/Z_3 の (e2)〜(e7) σ-閉被覆除外。依存欄に L-0232 を追記（単独検証 issue #5）。',
    'C-R49-04': ' P1 鎖（R49 最重要上位除外定理）。Hausdorff 内の局所コンパクト部分空間の自動局所閉性、K_H(C)≠∅ での σ-局所有限 F_σ-局所 ℰ 被覆および無仮定 σ-局所有限局所コンパクト被覆除外（Nagata–Smirnov 非依存・閉 M_1 遺伝不使用；R49-P3/D-L4 を完全包含）。',
    'C-R49-05': ' P1 鎖。A_H(L)=∅ な M_3 空間における完備距離化可能部分空間の G_δ 性・疎性と任意部分空間 M ⊆ L の Banach カテゴリ分解（存在のみ）。',
    'C-R49-06': ' P2 鎖の根。escaping bump 条件 (EB) ⇒ 第一類空間・非空開集合に稠密 Baire 部分空間なし。とくに E := C_k(ℙ, ℝ) と C_gap(M) が (EB) を満たす（L-0559(3d) の逆不成立）。',
    'C-R49-07': ' P2 鎖。非空開集合内に稠密な完備距離化可能可算積を含めば A_H(C) ≠ ∅（L-0571(1b), L-0559(3d)）、および非線形・非凸・閉な具体例 C_supp の除外。',
    'C-R49-08': ' P2 鎖（C-R49-06 依存）。座標順序単調連続関数錐 C_cw ⊆ E の非退化・非線形・非対称・非 (P)・(EB) 性・全点非第一可算性・任意非空開集合への Z_1 = P_fan^ℕ 閉埋め込み（L-0559(3a)(3c)(3d) および (e2)〜(e7) 通過；(e1) WAP 未確認）。',
    'C-R49-09': ' P3 鎖（最小修復版 C-R49-09r で二重否定誤記を修正して通過）。任意関数列 (f_n) の一般化成長族 A_{(f_n)} ⊆ D^ℕ の任意部分集合が WAP(Z_1) の反例にならないことを可算証人 F^* で証明。',
    'C-R49-10': ' P3 鎖。閉連続全射における O_open(f) 開性・N_open(f) 閉性・H_f\' 閉性・S_f := N_open(f) ∩ H_f\' の閉性と cl_Y(K_H(Y)) ⊆ S_f。',
    'C-R49-11': ' P3 鎖（C-R49-10 依存）。K_H(Y) ⊆ S ⊆ Y（S_f の非閉一般化）での局所有限 Čech 完備/LCH/完備距離化可能被覆および Y-閉 M_1 局所有限被覆の除外定理。',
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
        if prm_id.startswith('C-R49-'):
            assert prm_id in M, f'Unverified premise {prm} in {vp} not adopted!'
        else:
            ext_unv.append(rep(prm))

    ac = audit_by_id[p]
    source = ac['source']
    fz = ac.get('formalization') or {}
    diff = fz.get('difficulty', 'M') if isinstance(fz, dict) else 'M'

    st, hy, dp, pr = parse_cand_md(f'record/scratch/{R}/cands/{vp}.md')

    # Apply verifier issue #5 for C-R49-03: ensure L-0232 in depends_on
    if p == 'C-R49-03' and 'L-0232' not in dp:
        dp.append('L-0232')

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
        assert 'C-R49-' not in val, f'Stray C-R49- in {p} {field_name}: {val[:200]}'

    rep_tag = f"（最小修復版 {vp} で再検証）" if p in REPAIRED else ""
    note = (
        f"{R} 単独検証{rep_tag}: {v['verdict']}（confidence: {v['confidence']}）。"
        f"規則 3 軽微注記・1 行修正案 {len(v['issues'])} 件を ledger/proofs/{i}.md に記録（rounds/{R}/verdicts/{vp}.json）。"
        + rep(extra_note.get(p, ''))
    )
    note_chk = note.replace(f'rounds/{R}/verdicts/{vp}.json', '').replace(f'最小修復版 {vp}', '')
    assert 'C-R49-' not in note_chk, f'Stray C-R49- in {p} note: {note}'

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

# Dead ends X-0225 .. X-0227 (3 items)
assert len(audit['dead_ends']) == 3, len(audit['dead_ends'])
de = []
for k, x in enumerate(audit['dead_ends']):
    obj_x = dict(
        id=f'X-{225 + k:04d}', round=R, source=x['source'],
        statement=rep(x['statement']),
        counterexample=rep(x.get('counterexample', '')),
        how_verified=rep(x.get('how_verified', '')),
    )
    txt_x = json.dumps(obj_x, ensure_ascii=False)
    assert 'C-R49-' not in txt_x, f'Stray C-R49- in X-{225+k:04d}: {txt_x}'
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
assert len(L2) == 580 + len(ORDER), len(L2)
assert len(X2) == 224 + 3, len(X2)
assert len(A2) == 179 + 3, len(A2)
ids2 = {o['id'] for o in L2}
for o in L2[-len(ORDER):]:
    for d in o['depends_on']:
        assert d in ids2, (o['id'], d)
    assert 'C-R49-' not in o['statement'], o['id']
print(f"SUCCESS: ledger={len(L2)} (+{len(ORDER)}: L-0581..L-{580+len(ORDER):04d}), dead_ends={len(X2)} (+3: X-0225..X-0227), attempts={len(A2)} (+3)")
print('Counts by source:', src_cnt)
