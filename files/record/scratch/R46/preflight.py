"""Preflight check for R45 standalone candidates before launching c13-verifier.
Implements R42 Advisor 1 + R44 Advisor 2:
- Standalone undefined label check (ERROR on undefined labels like 弱形 𝒲, 強形 𝒮, (P2-M), etc.)
- Proof compression warning (<60% of source D-Lx proof length when --source-len given)
- Whitelist SPEC-defined standard terms (単一 CP)
- Exclude negative context ([L-xxxx] with 非依存 / 不使用 / 含まれない) from missing-dep warnings
- Exact match check for reference section vs depends_on
Usage: python record/scratch/R45/preflight.py <cand.md> [...] [--repair] [--src-map map.json]
"""
import json, pathlib, re, sys

FORBIDDEN_LABELS = ['(P2-M)', '(P1-M1)', '(P1-M2)', '(P3-M)', '(Ta)', '型 𝔅', 'τ_{Z_1}']
# Patterns like 弱形 𝒲, 強形 𝒮, 条件 𝒞, 補題 ℒ, etc.
UNDEF_LABEL_RE = re.compile(r'(?:弱形|強形|補題|条件)\s*([𝒲𝒮𝔅𝒞ℒ𝒦ℐ𝒥𝒜𝒟ℰℱ𝒢ℋℳ𝒩𝒪𝒫𝒬ℛ𝒯𝒰𝒱𝒳𝒴𝒵])')
NEG_CTX_WORDS = ('非依存', '依存しない', '不使用', '使わない', '含まれない', '含まない', '使っていない')
LEDGER = {o['id']: o for o in (json.loads(l) for l in open('ledger/ledger.jsonl', encoding='utf-8') if l.strip())}

def is_defined(sym, text):
    return (f'{sym} :=' in text or f'{sym}:=' in text or f'{sym} とおく' in text
            or f'を {sym}' in text or f'を{sym}' in text or f'{sym} を' in text and 'とおく' in text
            or re.search(re.escape(sym) + r'\s*[:：=]', text) is not None)

def check(path, is_repair=False, src_map=None):
    p = pathlib.Path(path)
    assert p.exists(), f'MISSING: {path}'
    txt = p.read_text(encoding='utf-8')
    assert len(txt.strip()) > 100, f'EMPTY/TOO SHORT: {path}'
    parts = txt.split('\n---\n', 1)
    body = parts[0]
    refs = parts[1] if len(parts) > 1 else ''
    m_st = re.search(r'## 主張\n([\s\S]*?)\n+## 仮定\n', body)
    m_hy = re.search(r'## 仮定\n([\s\S]*?)## 依存\n', body)
    m_dp = re.search(r'## 依存\n([\s\S]*?)\n+## 証明\n', body)
    m_pr = re.search(r'## 証明\n([\s\S]*?)$', body)
    assert m_st and m_hy and m_dp and m_pr, f'MISSING SECTIONS in {path}'
    st, hy, dp_raw, pr = m_st.group(1), m_hy.group(1), m_dp.group(1).strip(), m_pr.group(1)

    issues = []
    dp_ids = set(re.findall(r'\bL-\d{4}\b|C-R\d\d-\d\d', dp_raw))

    # Build combined definition context (own statement/hypotheses/proof + depends_on statements)
    dep_stmts = '\n'.join(LEDGER[d]['statement'] for d in dp_ids if d in LEDGER)
    def_ctx = st + '\n' + hy + '\n' + dep_stmts

    # 1. Standalone undefined label check (ERROR per R44 Advisor 2)
    for lbl in FORBIDDEN_LABELS:
        if lbl in st or lbl in hy:
            # Allow if explicitly defined in statement/hypotheses
            if lbl in ('型 𝔅',) and ('型 𝔅 :=' in def_ctx or '型 𝔅（' in st or '型 𝔅:' in def_ctx):
                continue
            issues.append(f'ERROR[standalone]: undefined label {lbl!r} appears in statement/hypotheses')
    for m in UNDEF_LABEL_RE.finditer(st + '\n' + hy):
        sym = m.group(1)
        if not is_defined(sym, def_ctx):
            issues.append(f'ERROR[undef-label]: label {m.group(0)!r} (symbol {sym}) used in statement/hypotheses without definition in candidate or depends_on')

    # Note: '単一 CP' is whitelisted per R44 Advisor 2 (SPEC-defined standard term)

    # 2. Repair minimal-diff meta-claim check
    if is_repair:
        for meta in ['ZF のみで成立', '推移的にも非依存', '推移的に非依存']:
            if meta in hy or meta in st:
                issues.append(f'WARN[repair-meta]: meta-claim {meta!r} found in statement/hypotheses')

    # 3. Proof compression check (<60% of source D-Lx length)
    if src_map and p.stem in src_map:
        src_len = src_map[p.stem]
        cur_len = len(pr.strip())
        if src_len > 0 and cur_len < 0.6 * src_len:
            issues.append(f'WARN[compression]: proof length {cur_len} < 60% of source D-Lx length {src_len} ({cur_len/src_len:.1%})')

    # 4. Dependency check (exclude negative context)
    cited_ids = set(re.findall(r'\[?(L-\d{4})\]?', st + '\n' + pr))
    missing_deps = []
    for cid in sorted(cited_ids):
        if cid not in dp_ids:
            ctx = re.findall(r'.{0,20}' + re.escape(cid) + r'.{0,20}', st + '\n' + pr)
            if any(not any(nw in c for nw in NEG_CTX_WORDS) for c in ctx):
                missing_deps.append(cid)
    if missing_deps:
        issues.append(f'WARN[deps]: cited in body but absent from depends_on: {missing_deps}')
    for did in sorted(dp_ids):
        if did.startswith('L-') and did not in LEDGER:
            issues.append(f'ERROR[deps]: {did} not in ledger!')
        elif did.startswith('L-') and LEDGER[did]['status'] not in ('非形式検証済み',):
            issues.append(f'ERROR[deps]: {did} status={LEDGER[did]["status"]}')

    # 5. Reference section consistency check (no stray L-xxxx headings outside depends_on)
    if '\n---\n' not in txt:
        issues.append('WARN[refs]: missing --- reference section')
    else:
        ref_heads = set(re.findall(r'^###\s+(L-\d{4}|C-R\d\d-\d\d)\b', refs, re.M))
        stray_refs = sorted(ref_heads - dp_ids)
        if stray_refs:
            issues.append(f'WARN[refs]: stray reference headings not in depends_on: {stray_refs}')

    stat = p.stat()
    print(f'PREFLIGHT {p.name}: {stat.st_size} bytes, proof={len(pr.strip())} chars, deps={sorted(dp_ids)}, issues={len(issues)}')
    for x in issues:
        print('  -', x)
    errs = [x for x in issues if x.startswith('ERROR')]
    if errs:
        raise AssertionError(f'Preflight ERRORS in {path}: {errs}')

if __name__ == '__main__':
    args = sys.argv[1:]
    is_rep = '--repair' in args
    src_map = None
    files = []
    i = 0
    while i < len(args):
        if args[i] == '--repair':
            i += 1
        elif args[i] == '--src-map':
            src_map = json.loads(pathlib.Path(args[i+1]).read_text(encoding='utf-8'))
            i += 2
        else:
            files.append(args[i])
            i += 1
    for a in files:
        check(a, is_rep, src_map)
