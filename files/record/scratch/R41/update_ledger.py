import json, pathlib, re

R = 'R41'
audit = json.load(open(f'rounds/{R}/audit.json', encoding='utf-8'))
plan = json.load(open(f'rounds/{R}/plan.json', encoding='utf-8'))
rd = lambda f: [json.loads(l) for l in open(f, encoding='utf-8') if l.strip()]

L = rd('ledger/ledger.jsonl')
X = rd('ledger/dead_ends.jsonl')
assert len(L) == 471 and len(X) == 166, f'Unexpected counts: L={len(L)}, X={len(X)}'

# Topological order of passing standalone candidates
ORDER = [
    'C-R41-01', 'C-R41-02', 'C-R41-03', 'C-R41-04', 'C-R41-05', 'C-R41-06', 'C-R41-07',
    'C-R41-08', 'C-R41-09', 'C-R41-18', 'C-R41-11', 'C-R41-19', 'C-R41-20',
    'C-R41-15', 'C-R41-16',
]
M = {k: f'L-{472 + n:04d}' for n, k in enumerate(ORDER)}
# Map superseded/repaired IDs to their adopted lemma IDs
M_ALIAS = dict(M)
M_ALIAS['C-R41-10'] = M['C-R41-18']
M_ALIAS['C-R41-12'] = M['C-R41-19']
M_ALIAS['C-R41-13'] = M['C-R41-20']
# Map unverified draft-only illustrative examples to clear text labels
DRAFT_MAP = {
    'C-R41-14': '草稿留保 R41-P1/D-L5',
    'C-R41-17': '草稿留保 R41-P2/D-L5',
}
print('Mapping:', M)

def rep(t):
    if not isinstance(t, str):
        return t
    # Replace longest keys first to avoid prefix collisions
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
    if pid == 'C-R41-19':
        # Remove leftover editing wrapper text noted in C-R41-19 issue 6
        st = st.replace(
            ' の通りとする。」（必要に応じて依存欄に `L-0219` を追加する。）',
            ' の通りとする。',
        )
        st = st.replace(
            '主張 (3) の冒頭を次に差し替える：「3. 次はいずれも互いに素な $D$ の非空有限集合列・非零重みで、無限個の $n$ で $|S_n| = 3$ かつ $\\operatorname{int}\\operatorname{cl}(\\bigcup_n S_n) \\neq \\emptyset$ を満たし、$L$ は線形独立な 2 元を持ち（とくに $L \\neq \\{\\mathbf{0}\\}$）かつ `Proj.IsM1(L)`・$\\mathbf{0} \\in C_{\\mathrm{CP}}(L)$ である。」',
            '3. 次はいずれも互いに素な $D$ の非空有限集合列・非零重みで、無限個の $n$ で $|S_n| = 3$ かつ $\\operatorname{int}\\operatorname{cl}(\\bigcup_n S_n) \\neq \\emptyset$ を満たし、$L$ は線形独立な 2 元を持ち（とくに $L \\neq \\{\\mathbf{0}\\}$）かつ `Proj.IsM1(L)`・$\\mathbf{0} \\in C_{\\mathrm{CP}}(L)$ である。',
        )
        pr = pr.replace(
            '「$f \\in L \\subseteq E$ の連続性より $|f|^{-1}([\\varepsilon/3, \\infty))$ は閉なので $C\' := \\{c \\in C : |f(c)| \\ge \\varepsilon/3\\}$ はコンパクト集合 $C$ の閉部分集合としてコンパクト（空を許す）、$K\' := C\' \\cup K_0$ はコンパクト集合 2 個の和としてコンパクト。」に差し替える。',
            '$f \\in L \\subseteq E$ の連続性より $|f|^{-1}([\\varepsilon/3, \\infty))$ は閉なので $C\' := \\{c \\in C : |f(c)| \\ge \\varepsilon/3\\}$ はコンパクト集合 $C$ の閉部分集合としてコンパクト（空を許す）、$K\' := C\' \\cup K_0$ はコンパクト集合 2 個の和としてコンパクト。',
        )
    if pid == 'C-R41-15':
        # Apply C-R41-15 issue 0 & issue 1 directly
        pr = pr.replace(
            '`[C-R41-18]`(1) または (2) から $p \\in A_H(Y)$。',
            '`[C-R41-18]`(1) または本補題の (2) から $p \\in A_H(Y)$。',
        )
        dp = [d for d in dp if d != 'L-0184']
    if pid == 'C-R41-04':
        # Apply C-R41-04 issue 0 variable-binding clarification (first sentence)
        st = st.replace(
            '$(Y_2, \\tau_2) \\in \\mathrm{Type\\ 0}$ を Lašnev 空間（ある距離化可能空間 $(M, \\tau_M) \\in \\mathrm{Type\\ 0}$ と連続な閉全射 $f : M \\to Y_2$ が存在する空間）とし、$D\' := \\{y \\in Y_2 : f^{-1}(\\{y\\}) \\text{ は } M \\text{ でコンパクトでない}\\}$',
            '$Y_2 : \\mathrm{Type\\ 0}$ 上の位相空間 $(Y_2, \\tau_2)$ が Lašnev 空間であるとし、これを証する $M : \\mathrm{Type\\ 0}$ 上の距離化可能空間 $(M, \\tau_M)$ と連続な閉全射 $f : M \\to Y_2$ を 1 つ固定して、$D\' := \\{y \\in Y_2 : f^{-1}(\\{y\\}) \\text{ は } M \\text{ でコンパクトでない}\\}$',
        )
    return st, hy, dp, pr

extra_deps = {
    'C-R41-06': ['L-0314'],
    'C-R41-07': ['L-0219'],
    'C-R41-19': ['L-0219'],
    'C-R41-20': ['L-0468'],
    'C-R41-16': ['L-0468'],
}

extra_note = {
    'C-R41-01': ' P3 の根。',
    'C-R41-02': ' P3 の根。L-0459 経由で L-0397 に推移依存（非形式検証のみ）。',
    'C-R41-03': ' P3 の根。L-0397 非依存。',
    'C-R41-04': ' P3 の根。Lašnev 空間の基本性質。変数束縛を明確化。',
    'C-R41-05': ' P2 の根。L-0397・L-0423 非依存。',
    'C-R41-06': ' P2 の根。高さ高々 2 の原子半順序による決定的な行き止まり X-0170 の裏付け。依存欄に L-0314 を追記。',
    'C-R41-07': ' P1 の根。依存欄に L-0219（定義参照）を追記。',
    'C-R41-08': ' 前提 C-R41-02 は合格済み。L-0459 経由で L-0397 に推移依存（非形式検証のみ）。',
    'C-R41-09': ' 前提 C-R41-03・C-R41-04 は合格済み。(1) 本体と (2) は L-0397 非依存、(1) 括弧書き・(3)・(4) のみ L-0397 依存（非形式検証のみ）。',
    'C-R41-18': ' C-R41-10（軽微な欠陥 0.85、規則 2：主張 (2) の未定義記号）の修復再検証版。前提 C-R41-05 は合格済み。',
    'C-R41-11': ' 前提 C-R41-07 は合格済み。',
    'C-R41-19': ' C-R41-12（軽微な欠陥 0.9、規則 2：「非退化」未定義）の修復再検証版。前提 C-R41-07 は合格済み。編集用ラッパー文言を整形除去、依存欄に L-0219 を追記。',
    'C-R41-20': ' C-R41-13（軽微な欠陥 0.9、規則 2：↑_R 未定義・L-0468 漏れ）の修復再検証版。前提 C-R41-07 は合格済み。(S_L) が必要条件でない反例（X-0167 の裏付け）。',
    'C-R41-15': ' 前提 C-R41-05・C-R41-18 は合格済み。ステップ 9 の引用番号を本補題の (2) に修正し、未使用の L-0184 を依存欄から除去。',
    'C-R41-16': ' 前提 C-R41-07・C-R41-11・C-R41-19 は合格済み。依存欄に L-0468 を追記。',
}

audit_by_id = {c['provisional_id']: c for c in audit['lemma_candidates']}
orig_map = {'C-R41-18': 'C-R41-10', 'C-R41-19': 'C-R41-12', 'C-R41-20': 'C-R41-13'}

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
        assert prm in M, f'Unverified premise {prm} in {p} not adopted!'

    orig_pid = orig_map.get(p, p)
    ac = audit_by_id[orig_pid]
    source = ac['source']
    fz = ac.get('formalization') or {}
    diff = fz.get('difficulty', 'M') if isinstance(fz, dict) else 'M'

    st, hy, dp, pr = parse_cand_md(f'record/scratch/{R}/cands/{p}.md')
    st, hy, dp, pr = clean_repaired_text(p, st, hy, dp, pr)
    dp = dp + extra_deps.get(p, [])

    st = rep(st)
    hy = [rep(h) for h in hy]
    pr = rep(pr)
    deps = sorted({rep(d) for d in dp})
    for d in deps:
        assert d in all_valid_ids, f'Invalid dep {d} in {p} ({i})'

    # Collect Rule-3 minor fixes for documentation & notes (R40 advisor #2)
    iss_lines = []
    for idx, x in enumerate(v.get('issues', []), 1):
        fix = x.get('suggested_fix')
        fix_txt = f" ／ 差し替え・1 行修正案: {rep(str(fix))}" if fix else ''
        iss_lines.append(f"- [{x['location']}] ({x['kind']}): {rep(x['description'])}{fix_txt}\n")
    iss_md = ''.join(iss_lines) or 'なし\n'

    # Ensure zero stray C-R41- anywhere in adopted fields
    for field_name, val in [('statement', st), ('proof', pr), ('hypotheses', '\n'.join(hy))]:
        assert 'C-R41-' not in val, f'Stray C-R41- in {p} {field_name}: {val[:200]}'

    note = (
        f"{R} 単独検証: {v['verdict']}（confidence: {v['confidence']}）。"
        f"規則 3 軽微注記・1 行修正案 {len(v['issues'])} 件を ledger/proofs/{i}.md に反映記録（rounds/{R}/verdicts/{p}.json）。"
        + rep(extra_note.get(p, ''))
    )
    note_chk = note.replace(f'rounds/{R}/verdicts/{p}.json', '')
    assert 'C-R41-' not in note_chk, f'Stray C-R41- in {p} note: {note}'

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

    prem_md = 'なし（同ラウンド前提はすべて検証合格済み）\n'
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

# Dead ends X-0167 .. X-0175
assert len(audit['dead_ends']) == 9
de_suffix = [
    f' R41 の単独検証で {M_ALIAS["C-R41-13"]}（修復再検証版）が前提つき合格（0.93、前提 {M["C-R41-07"]} 合格）となり裏付け済み。',
    f' （方針 6 および R40 助言 1 による方向休止。{M_ALIAS["C-R41-13"]} と {M["C-R41-16"]} は単独検証済みだが、非 M_1 反例の有無自体は未決着。）',
    ' （R41 の単独補題検証は対象外＝草稿留保 R41-P1/D-L5。）',
    f' R41 の単独検証で {M["C-R41-06"]} が合格（0.90）となり裏付け済み。',
    ' （R41 の単独補題検証は対象外＝草稿留保 R41-P2/D-L5。）',
    f' （{M["C-R41-15"]} は単独検証で前提つき合格 0.90。本項目は方法の限界の記録で単独検証対象外。）',
    ' （草稿検証・監査による方法の限界の記録で単独検証対象外。）',
    f' （{M["C-R41-03"]} は単独検証で合格 0.95。本項目は方法の限界の記録。）',
    f' （{M["C-R41-08"]} は単独検証で前提つき合格 0.94。R41 の P3 草稿検証 P3.json #14 による補完確認を含む。）',
]
de = []
for k, x in enumerate(audit['dead_ends']):
    hv = rep(x['how_verified']) + de_suffix[k]
    obj_x = dict(
        id=f'X-{167 + k:04d}', round=R, source=x['source'],
        statement=rep(x['statement']),
        counterexample=rep(x['counterexample']),
        how_verified=hv,
    )
    assert 'C-R41-' not in json.dumps(obj_x, ensure_ascii=False), f'Stray C-R41- in X-{167+k:04d}'
    de.append(obj_x)
app('ledger/dead_ends.jsonl', de)

# Record attempts for R41 P1, P2, P3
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

# Final assertions
L2 = rd('ledger/ledger.jsonl')
X2 = rd('ledger/dead_ends.jsonl')
assert len(L2) == 486, len(L2)
assert len(X2) == 175, len(X2)
ids2 = {o['id'] for o in L2}
for o in L2[-15:]:
    for d in o['depends_on']:
        assert d in ids2, (o['id'], d)
    assert 'C-R41-' not in o['statement'], o['id']
print(f'SUCCESS: ledger={len(L2)} (+15: L-0472..L-0486), dead_ends={len(X2)} (+9: X-0167..X-0175), attempts+3')
print('Counts by slot:', src_cnt)
