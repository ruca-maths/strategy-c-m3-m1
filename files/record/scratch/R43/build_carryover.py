"""Build R43 carryover candidate packs C-R43-01..05 from R42 carryover candidates.
C-R43-01 := C-R42-19 with minimal suggested_fix applied from rounds/R42/verdicts/C-R42-19.json.
C-R43-02 := C-R42-13 (replacing C-R42-11 -> C-R43-01)
C-R43-03 := C-R42-14 (replacing C-R42-11 -> C-R43-01, C-R42-13 -> C-R43-02)
C-R43-04 := C-R42-15 (replacing C-R42-14 -> C-R43-03)
C-R43-05 := C-R42-16 (replacing C-R42-14 -> C-R43-03, C-R42-15 -> C-R43-04)
"""
import json, pathlib, re

rd = lambda f: {o['id']: o for o in (json.loads(l) for l in open(f, encoding='utf-8') if l.strip())}
L = rd('ledger/ledger.jsonl')
audit = json.load(open('rounds/R42/audit.json', encoding='utf-8'))
cs = {c['provisional_id']: c for c in audit['lemma_candidates']}

def append_refs(body, self_id, extra_cands=None):
    extra_cands = extra_cands or {}
    ids = set(re.findall(r'\bL-\d{4}\b|C-R43-\d\d', body)) - {self_id}
    t = body.rstrip() + '\n\n---\n# 引用された台帳の補題と、同じラウンドの候補（主張だけ）\n\n'
    for j in sorted(ids):
        if j in L:
            t += f"## {j} [{L[j]['status']}/{L[j]['formal_status']}]\n仮定: {L[j].get('hypotheses')}\n{L[j]['statement']}\n\n"
        elif j in extra_cands:
            c = extra_cands[j]
            t += f"## {j} [同じラウンドの候補。別に検証中。成り立つと仮定してよい]\n仮定: {c['hypotheses']}\n{c['statement']}\n\n"
        else:
            t += f"## {j} [台帳に未登録／注意]\n\n"
    return t

def build_c01():
    raw = pathlib.Path('record/scratch/R42/cands/C-R42-19.md').read_text(encoding='utf-8')
    body = raw.split('\n---\n', 1)[0]
    body = body.replace('# C-R42-19', '# C-R43-01', 1)
    # Minimal suggested_fix replacements from rounds/R42/verdicts/C-R42-19.json
    repls = [
        (
            '任意の部分族 $\\mathcal{A}\'$ に対し',
            '任意の部分族 $\\mathcal{A}\' \\subseteq \\mathcal{A}$ に対し',
        ),
        (
            '閉集合からなる CP 族であって全 $B \\in \\mathcal{B}$ が $p \\in B = \\operatorname{cl}_Y(B \\cap O)$ を満たす。さらに $(Y, \\tau_Y)$ が正則空間で $\\mathcal{V}$ が $p$ の開近傍基ならば、任意の $U \\in \\tau_Y$（$p \\in U$）に対し $B \\subseteq U$ なる $B \\in \\mathcal{B}$ が存在する。',
            '$Y$ の閉集合からなる CP 族であって全 $B \\in \\mathcal{B}$ が $p \\in B = \\operatorname{cl}_Y(B \\cap O)$ を満たす。さらに $(Y, \\tau_Y)$ が正則空間で $\\mathcal{V}$ が $p$ の開近傍基ならば、任意の $U \\in \\tau_Y$（$p \\in U$）に対し $p \\in B \\subseteq U$ なる $B \\in \\mathcal{B}$ が存在する。',
        ),
        (
            '- （選択公理は本質的には不要；逆像族を用いることで ZF のみで成立）',
            '- 主張 1 および主張 2 の $(\\text{P3-M}) \\implies (\\text{M1-P})$ までは逆像族を用いることで選択公理不要（ZF のみ）で成立する。`[L-0446]`(1) を経由する $(\\Psi)$・$(\\Pi)$ の導出は背景理論 ZFC（`SPEC.md` §3 A8；`[L-0146]` が可算選択公理等を使用）に従う。',
        ),
        (
            '（閉集合の CP 族、全 $B \\in \\mathcal{B}$ で $p \\in B = \\operatorname{cl}_Y(B \\cap O)$、任意の開近傍 $U \\ni p$ に $p \\in B \\subseteq U$ なる $B \\in \\mathcal{B}$ が存在；なお $M = \\emptyset$ のときは全称条件として空に真）',
            '（閉集合の CP 族、全 $B \\in \\mathcal{B}$ で $B = \\operatorname{cl}_Y(B \\cap O)$、任意の開近傍 $U \\ni p$ に $p \\in B \\subseteq U$ なる $B \\in \\mathcal{B}$ が存在；なお本構成の $\\mathcal{B}$ はさらに全 $B \\in \\mathcal{B}$ で $p \\in B$ も満たす。$M = \\emptyset$ のときは全称条件として空に真）',
        ),
        (
            '$R = \\operatorname{cl}_Y(O)$ は閉集合なので $V \\cap O \\subseteq V \\cap R \\subseteq R$ より',
            '$R = \\operatorname{cl}_Y(O)$ は閉集合であり $O \\subseteq \\operatorname{cl}_Y(O) = R$ より $V \\cap O \\subseteq V \\cap R \\subseteq R$ なので',
        ),
        (
            '$H \\cap V$ は $x \\in \\operatorname{cl}_Y(O)$ の開近傍ゆえ',
            '$H, V \\in \\tau_Y$ より $H \\cap V \\in \\tau_Y$ は $x \\in \\operatorname{cl}_Y(O)$ の開近傍ゆえ',
        ),
        (
            '$H \\cap O$ は $x \\in \\operatorname{cl}_Y(V)$ の開近傍ゆえ $(H \\cap O) \\cap V \\neq \\emptyset$',
            '$O \\in \\tau_Y$ より $H \\cap O \\in \\tau_Y$ は $x \\in \\operatorname{cl}_Y(V)$ の開近傍ゆえ $H \\cap (V \\cap O) = (H \\cap O) \\cap V \\neq \\emptyset$',
        ),
        (
            '$\\mathcal{S} := \\{V \\in \\mathcal{V} : V \\cap O \\in \\mathcal{T}\\} \\subseteq \\mathcal{V}$ とおくと $\\bigcup \\mathcal{T} \\subseteq \\bigcup \\mathcal{S}$ かつ $\\bigcup \\mathcal{T} \\subseteq O$ である。',
            '$\\mathcal{S} := \\{V \\in \\mathcal{V} : V \\cap O \\in \\mathcal{T}\\} \\subseteq \\mathcal{V}$ とおくと、各 $W \\in \\mathcal{T} \\subseteq \\mathcal{W}$ に対し $W = V \\cap O$ なる $V \\in \\mathcal{V}$ が存在して $V \\in \\mathcal{S}$ かつ $W \\subseteq V$・$W \\subseteq O$ となるため、$\\bigcup \\mathcal{T} \\subseteq \\bigcup \\mathcal{S}$ かつ $\\bigcup \\mathcal{T} \\subseteq O$ である。',
        ),
        (
            '各 $B \\in \\mathcal{B}\'$ に $B = \\operatorname{cl}_Y(W)$ なる $W \\in \\mathcal{T}$ が存在し、各 $W \\in \\mathcal{T}$ で $W \\subseteq \\operatorname{cl}_Y(W) \\subseteq \\bigcup \\mathcal{B}\'$ ゆえ',
            '各 $B \\in \\mathcal{B}\'$ に $B = \\operatorname{cl}_Y(W)$ なる $W \\in \\mathcal{T}$ が存在し（ゆえに $\\bigcup_{W \\in \\mathcal{T}} \\operatorname{cl}_Y(W) = \\bigcup_{B \\in \\mathcal{B}\'} B$ であり、$W \\subseteq \\bigcup \\mathcal{T}$ と閉包の単調性より $B = \\operatorname{cl}_Y(W) \\subseteq \\operatorname{cl}_Y(\\bigcup \\mathcal{T})$）、各 $W \\in \\mathcal{T}$ で $W \\subseteq \\operatorname{cl}_Y(W) \\subseteq \\bigcup \\mathcal{B}\'$ ゆえ',
        ),
        (
            '(ii) $B = \\operatorname{cl}_Y(V \\cap O) \\subseteq \\operatorname{cl}_Y(B \\cap O) \\subseteq \\operatorname{cl}_Y(B) = B$ より $B = \\operatorname{cl}_Y(B \\cap O)$。',
            '(ii) $V \\cap O \\subseteq \\operatorname{cl}_Y(V \\cap O) = B$ より $V \\cap O \\subseteq B \\cap O \\subseteq B$ であるから、閉包の単調性と $B$ の閉性より $B = \\operatorname{cl}_Y(V \\cap O) \\subseteq \\operatorname{cl}_Y(B \\cap O) \\subseteq \\operatorname{cl}_Y(B) = B$ を得る。',
        ),
    ]
    for old, new in repls:
        assert old in body, f'Replacement target not found: {old[:60]}'
        body = body.replace(old, new, 1)
    assert 'C-R42-' not in body
    out = append_refs(body, 'C-R43-01')
    pathlib.Path('record/scratch/R43/cands/C-R43-01.md').write_text(out, encoding='utf-8', newline='\n')
    # Return parsed dict for downstream refs
    m_st = re.search(r'## 主張\n([\s\S]*?)\n\n## 仮定\n', body)
    m_hy = re.search(r'## 仮定\n([\s\S]*?)\n\n## 依存\n', body)
    return {'statement': m_st.group(1).strip(), 'hypotheses': [ln[2:].strip() for ln in m_hy.group(1).strip().splitlines() if ln.startswith('- ')]}

def build_from_audit(src_id, dst_id, id_map, extra_cands, st_patch=None):
    c = cs[src_id]
    def rep(s):
        for a, b in sorted(id_map.items(), key=lambda kv: -len(kv[0])):
            s = s.replace(a, b)
        return s
    st = rep(c['statement'])
    if st_patch:
        for old, new in st_patch:
            assert old in st, f'st_patch not found in {dst_id}: {old[:60]}'
            st = st.replace(old, new, 1)
    hy = [rep(h) for h in c['hypotheses']]
    dp = [rep(d) for d in c['depends_on']]
    pr = rep(c['proof'])
    body = (
        f"# {dst_id}\n\n"
        f"## 主張\n{st}\n\n"
        f"## 仮定\n" + ''.join(f'- {h}\n' for h in hy) +
        f"\n## 依存\n{', '.join(dp) or 'なし'}\n\n"
        f"## 証明\n{pr}\n"
    )
    assert 'C-R42-' not in body, f'Stray C-R42- in {dst_id}'
    out = append_refs(body, dst_id, extra_cands)
    pathlib.Path(f'record/scratch/R43/cands/{dst_id}.md').write_text(out, encoding='utf-8', newline='\n')
    extra_cands[dst_id] = {'statement': st, 'hypotheses': hy}
    print(f'Wrote {dst_id}.md ({len(out)} chars)')

if __name__ == '__main__':
    extra = {}
    extra['C-R43-01'] = build_c01()
    print('Wrote C-R43-01.md')
    id_map = {'C-R42-11': 'C-R43-01', 'C-R42-13': 'C-R43-02', 'C-R42-14': 'C-R43-03', 'C-R42-15': 'C-R43-04', 'C-R42-16': 'C-R43-05'}
    # Minimal standalone definition note for 単一 CP 族 / CP 族 on C-R43-02..04
    cp_def = '（ここで単一 CP 族（CP 族）とは `SPEC.md` §2.2 の閉包保存族をいい、単一 CP 開族とは開集合からなる CP 族をいう。）'
    build_from_audit('C-R42-13', 'C-R43-02', id_map, extra, [
        ('$p \\in M$ とする。このとき次の 2 条件は同値である：', f'$p \\in M$ とする{cp_def}。このとき次の 2 条件は同値である：'),
    ])
    build_from_audit('C-R42-14', 'C-R43-03', id_map, extra)
    build_from_audit('C-R42-15', 'C-R43-04', id_map, extra)
    build_from_audit('C-R42-16', 'C-R43-05', id_map, extra)
