"""4-point preflight check for R43 standalone candidates before launching c13-verifier.
Usage: python record/scratch/R43/preflight.py record/scratch/R43/cands/C-R43-01.md [--repair]
"""
import json, pathlib, re, sys

FORBIDDEN_LABELS = ['(P2-M)', '(P1-M1)', '(P1-M2)', '(Ta)', '型 𝔅', 'τ_{Z_1}']
# Note: only flag if used in 主張 or 仮定 without definition nearby.
LEDGER = {o['id']: o for o in (json.loads(l) for l in open('ledger/ledger.jsonl', encoding='utf-8') if l.strip())}

def check(path, is_repair=False):
    p = pathlib.Path(path)
    assert p.exists(), f'MISSING: {path}'
    txt = p.read_text(encoding='utf-8')
    assert len(txt.strip()) > 100, f'EMPTY/TOO SHORT: {path}'
    body = txt.split('\n---\n', 1)[0]
    m_st = re.search(r'## 主張\n([\s\S]*?)\n+## 仮定\n', body)
    m_hy = re.search(r'## 仮定\n([\s\S]*?)## 依存\n', body)
    m_dp = re.search(r'## 依存\n([\s\S]*?)\n+## 証明\n', body)
    m_pr = re.search(r'## 証明\n([\s\S]*?)$', body)
    assert m_st and m_hy and m_dp and m_pr, f'MISSING SECTIONS in {path}'
    st, hy, dp_raw, pr = m_st.group(1), m_hy.group(1), m_dp.group(1).strip(), m_pr.group(1)

    issues = []
    # 1. Standalone check on statement + hypotheses
    for lbl in FORBIDDEN_LABELS:
        if lbl in st or lbl in hy:
            issues.append(f'WARN[standalone]: label {lbl!r} appears in statement/hypotheses')
    if '単一 CP' in st and '閉包保存' not in st and 'L-0370' not in st:
        issues.append('WARN[standalone]: 単一 CP used without definition')

    # 2. Repair minimal-diff meta-claim check
    if is_repair:
        for meta in ['ZF のみで成立', '推移的にも非依存', '推移的に非依存']:
            if meta in hy or meta in st:
                issues.append(f'WARN[repair-meta]: meta-claim {meta!r} found in statement/hypotheses')

    # 3. File saved check (size + mtime)
    stat = p.stat()

    # 4. Dependency check (all cited [L-xxxx] in proof/statement present in depends_on)
    dp_ids = set(re.findall(r'\bL-\d{4}\b|C-R\d\d-\d\d', dp_raw))
    cited_ids = set(re.findall(r'\[?(L-\d{4})\]?', st + '\n' + pr))
    # Ignore L-0397/L-0423 only if explicitly marked non-dependent
    missing_deps = []
    for cid in sorted(cited_ids):
        if cid not in dp_ids:
            # Check if it only appears in a "非依存" context
            ctx = re.findall(r'.{0,15}' + re.escape(cid) + r'.{0,15}', st + '\n' + pr)
            if any('非依存' not in c and '依存しない' not in c for c in ctx):
                missing_deps.append(cid)
    if missing_deps:
        issues.append(f'WARN[deps]: cited in body but absent from depends_on: {missing_deps}')
    for did in sorted(dp_ids):
        if did.startswith('L-') and did not in LEDGER:
            issues.append(f'ERROR[deps]: {did} not in ledger!')
        elif did.startswith('L-') and LEDGER[did]['status'] not in ('非形式検証済み',):
            issues.append(f'ERROR[deps]: {did} status={LEDGER[did]["status"]}')

    # Verify reference section exists
    if '\n---\n' not in txt:
        issues.append('WARN[refs]: missing --- reference section')

    print(f'PREFLIGHT {p.name}: {stat.st_size} bytes, deps={sorted(dp_ids)}, issues={len(issues)}')
    for x in issues:
        print('  -', x)
    assert not any(x.startswith('ERROR') for x in issues), f'Preflight ERRORS in {path}'

if __name__ == '__main__':
    args = sys.argv[1:]
    is_rep = '--repair' in args
    for a in args:
        if a != '--repair':
            check(a, is_rep)
