"""Permanent shared preflight check for standalone candidates before launching c13-verifier.
Implements R42 Advisor 1 + R44 Advisor 2 + R46 Advisor 1 + R48 Advisor 2:
- Control character & LaTeX escape corruption check (ERROR[ctrl-char])
- Internal glob resolution via pathlib so PowerShell never needs shell glob expansion
- Standalone undefined label check (ERROR)
- Dependency check includes both L-xxxx and C-R\\d\\d-\\d\\d
- Range notation check [ID1]〜[ID2] (〜 / ~ / –): expands ranges and checks every expanded ID against depends_on
- Compression check: warns iff (a) numbered step count decreased vs source D-Lx, OR (b) LaTeX-stripped char ratio < 60%
- Exclude negative context from missing-dep warnings
- Exact match check for reference section vs depends_on
Usage: python record/scratch/preflight.py <cand.md|glob> [...] [--repair] [--src-map map.json] [--src-steps steps.json]
"""
import json, pathlib, re, sys

FORBIDDEN_LABELS = ['(P2-M)', '(P1-M1)', '(P1-M2)', '(P3-M)', '(Ta)', '型 𝔅', 'τ_{Z_1}']
UNDEF_LABEL_RE = re.compile(r'(?:弱形|強形|補題|条件)\s*([𝒲𝒮𝔅𝒞ℒ𝒦ℐ𝒥𝒜𝒟ℰℱ𝒢ℋℳ𝒩𝒪𝒫𝒬ℛ𝒯𝒰𝒱𝒳𝒴𝒵])')
NEG_CTX_WORDS = ('非依存', '依存しない', '不使用', '使わない', '含まれない', '含まない', '使っていない')
ID_PAT = r'(?:L-\d{4}|C-R\d\d-\d\d)'
ID_RE = re.compile(r'(?<!\w)(' + ID_PAT + r')(?!\w)')
RANGE_RE = re.compile(r'\[?(' + ID_PAT + r')\]?\s*[〜~–-]\s*\[?(' + ID_PAT + r')\]?')
STEP_RE = re.compile(r'^\s*\d+\.', re.M)
CTRL_RE = re.compile(r'[\x00-\x08\x09\x0b\x0c\x0e-\x1f\x7f]')
CORRUPT_PATTERNS = [
    (re.compile(r'\tau|\to\b'), 'possible \\tau or \\to corruption (TAB+au / TAB+o)'),
    (re.compile(r'\x09(?:au|o\b|ext|imes|riangle|heta)'), 'TAB control char before LaTeX suffix'),
    (re.compile(r'\x08(?:eta|ar|egin|ig|inom|ullet)'), 'BS control char before LaTeX suffix'),
    (re.compile(r'\x0c(?:orall|rac)'), 'FF control char before LaTeX suffix'),
    (re.compile(r'\r(?!\n)'), 'lone CR inside line (possible \\rho / \\rightarrow corruption)'),
]
LEDGER = {o['id']: o for o in (json.loads(l) for l in open('ledger/ledger.jsonl', encoding='utf-8') if l.strip())}

def is_defined(sym, text):
    return (f'{sym} :=' in text or f'{sym}:=' in text or f'{sym} とおく' in text
            or f'を {sym}' in text or f'を{sym}' in text or (f'{sym} を' in text and 'とおく' in text)
            or re.search(re.escape(sym) + r'\s*[:：=]', text) is not None)

def expand_range(a, b):
    ma = re.match(r'^(L-)(\d{4})$', a)
    mb = re.match(r'^(L-)(\d{4})$', b)
    if ma and mb:
        n1, n2 = int(ma.group(2)), int(mb.group(2))
        if n1 <= n2 and n2 - n1 <= 200:
            return [f'L-{k:04d}' for k in range(n1, n2 + 1)]
    ma = re.match(r'^(C-R\d\d-)(\d\d)$', a)
    mb = re.match(r'^(C-R\d\d-)(\d\d)$', b)
    if ma and mb and ma.group(1) == mb.group(1):
        n1, n2 = int(ma.group(2)), int(mb.group(2))
        if n1 <= n2 and n2 - n1 <= 50:
            return [f'{ma.group(1)}{k:02d}' for k in range(n1, n2 + 1)]
    return [a, b]

def normalize_for_len(text):
    t = re.sub(r'\\[A-Za-z]+', '', text)
    t = re.sub(r'[\s{}$`]+', '', t)
    return t

def expand_arg(arg):
    if any(ch in arg for ch in ('*', '?', '[')):
        p = pathlib.Path(arg)
        parent = p.parent if str(p.parent) else pathlib.Path('.')
        matches = sorted(str(m) for m in parent.glob(p.name))
        if not matches:
            raise AssertionError(f'GLOB MATCHED NOTHING: {arg}')
        return matches
    return [arg]

def scan_ctrl_chars(raw_bytes, txt):
    errs = []
    # Check raw bytes for lone CR (not followed by LF)
    for m in re.finditer(rb'\r(?!\n)', raw_bytes):
        pos = m.start()
        line_no = raw_bytes.count(b'\n', 0, pos) + 1
        line_start = raw_bytes.rfind(b'\n', 0, pos) + 1
        col_no = pos - line_start + 1
        snippet = raw_bytes[max(0, pos - 12):min(len(raw_bytes), pos + 16)].decode('utf-8', errors='replace')
        errs.append(f'ERROR[ctrl-char]: lone CR at line {line_no} col {col_no}: {snippet!r}')
    # Check decoded text for forbidden control characters
    for ln_idx, line in enumerate(txt.splitlines(), 1):
        for m in CTRL_RE.finditer(line):
            ch = m.group(0)
            col = m.start() + 1
            snippet = line[max(0, m.start() - 10):min(len(line), m.end() + 14)]
            errs.append(f'ERROR[ctrl-char]: U+{ord(ch):04X} at line {ln_idx} col {col}: {snippet!r}')
    # Extra corruption pattern check on raw text (skip \tau and \to false positive when backslash exists)
    for pat, label in CORRUPT_PATTERNS[1:]:
        for m in pat.finditer(txt):
            line_no = txt.count('\n', 0, m.start()) + 1
            snippet = txt[max(0, m.start() - 8):min(len(txt), m.end() + 12)]
            errs.append(f'ERROR[ctrl-char]: {label} at line {line_no}: {snippet!r}')
    return errs

def check(path, is_repair=False, src_map=None, src_steps=None):
    p = pathlib.Path(path)
    assert p.exists(), f'MISSING: {path}'
    raw_bytes = p.read_bytes()
    txt = raw_bytes.decode('utf-8')
    assert len(txt.strip()) > 100, f'EMPTY/TOO SHORT: {path}'

    issues = []
    # 0. Control character & escape corruption check (R48 Advisor 2)
    issues.extend(scan_ctrl_chars(raw_bytes, txt))

    parts = txt.split('\n---\n', 1)
    body = parts[0]
    refs = parts[1] if len(parts) > 1 else ''
    m_st = re.search(r'## 主張\n([\s\S]*?)\n+## 仮定\n', body)
    m_hy = re.search(r'## 仮定\n([\s\S]*?)## 依存\n', body)
    m_dp = re.search(r'## 依存\n([\s\S]*?)\n+## 証明\n', body)
    m_pr = re.search(r'## 証明\n([\s\S]*?)$', body)
    assert m_st and m_hy and m_dp and m_pr, f'MISSING SECTIONS in {path}'
    st, hy, dp_raw, pr = m_st.group(1), m_hy.group(1), m_dp.group(1).strip(), m_pr.group(1)

    dp_ids = set(ID_RE.findall(dp_raw))

    # Build combined definition context
    dep_stmts = '\n'.join(LEDGER[d]['statement'] for d in dp_ids if d in LEDGER)
    def_ctx = st + '\n' + hy + '\n' + dep_stmts

    # 1. Standalone undefined label check (ERROR)
    for lbl in FORBIDDEN_LABELS:
        if lbl in st or lbl in hy:
            if lbl in ('型 𝔅',) and ('型 𝔅 :=' in def_ctx or '型 𝔅（' in st or '型 𝔅:' in def_ctx):
                continue
            issues.append(f'ERROR[standalone]: undefined label {lbl!r} appears in statement/hypotheses')
    for m in UNDEF_LABEL_RE.finditer(st + '\n' + hy):
        sym = m.group(1)
        if not is_defined(sym, def_ctx):
            issues.append(f'ERROR[undef-label]: label {m.group(0)!r} (symbol {sym}) used in statement/hypotheses without definition in candidate or depends_on')

    # 2. Repair minimal-diff meta-claim check
    if is_repair:
        for meta in ['ZF のみで成立', '推移的にも非依存', '推移的に非依存']:
            if meta in hy or meta in st:
                issues.append(f'WARN[repair-meta]: meta-claim {meta!r} found in statement/hypotheses')

    # 3. Proof compression check (R46 Advisor 1: step count OR LaTeX-stripped char ratio < 60%)
    if src_map and p.stem in src_map:
        src_val = src_map[p.stem]
        if isinstance(src_val, dict):
            src_norm_len = src_val.get('norm_len', 0)
            src_step_cnt = src_val.get('steps', 0)
        else:
            src_norm_len = int(src_val)
            src_step_cnt = (src_steps or {}).get(p.stem, 0)
        cur_norm_len = len(normalize_for_len(pr.strip()))
        cur_step_cnt = len(STEP_RE.findall(pr))
        if src_step_cnt > 0 and cur_step_cnt < src_step_cnt:
            issues.append(f'WARN[compression-steps]: numbered steps {cur_step_cnt} < source D-Lx steps {src_step_cnt}')
        if src_norm_len > 0 and cur_norm_len < 0.6 * src_norm_len:
            issues.append(f'WARN[compression]: normalized proof len {cur_norm_len} < 60% of source {src_norm_len} ({cur_norm_len/src_norm_len:.1%})')

    # 4. ID range notation expansion & check (R46 Advisor 1)
    scan_text = st + '\n' + hy + '\n' + pr
    range_extra_undeclared = set()
    for m in RANGE_RE.finditer(scan_text):
        a, b = m.group(1), m.group(2)
        expanded = expand_range(a, b)
        outside = [eid for eid in expanded if eid not in dp_ids]
        ctx = scan_text[max(0, m.start() - 20):min(len(scan_text), m.end() + 20)]
        is_neg = any(nw in ctx for nw in NEG_CTX_WORDS)
        issues.append(f'WARN[range-notation]: avoid ID range notation {m.group(0)!r}; list IDs individually')
        if outside and not is_neg:
            range_extra_undeclared.update(outside)
            issues.append(f'ERROR[range-dep]: range {m.group(0)!r} expands to undeclared IDs outside depends_on: {outside}')

    # 5. Dependency check (L-xxxx and C-Rxx-xx; exclude negative context)
    cited_ids = set(ID_RE.findall(st + '\n' + pr))
    missing_deps = []
    for cid in sorted(cited_ids):
        if cid not in dp_ids and cid not in range_extra_undeclared:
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

    # 6. Same-round candidate mislabeled as 非形式検証済み in hypotheses (R52 Advisor 3)
    for m_sr in re.finditer(r'C-R\d\d-\d\d', hy):
        ln_ctx = hy[max(0, m_sr.start() - 30):min(len(hy), m_sr.end() + 40)]
        if '非形式検証済み' in ln_ctx and not any(nw in ln_ctx for nw in ('未検証', 'ではなく', 'でない', 'ではない')):
            issues.append(f'ERROR[hyp-status]: same-round candidate {m_sr.group(0)} labeled as 非形式検証済み in hypotheses: {ln_ctx!r}')

    # 7. Reference section consistency check
    if '\n---\n' not in txt:
        issues.append('WARN[refs]: missing --- reference section')
    else:
        ref_heads = set(re.findall(r'^###\s+(L-\d{4}|C-R\d\d-\d\d)\b', refs, re.M))
        stray_refs = sorted(ref_heads - dp_ids)
        if stray_refs:
            issues.append(f'WARN[refs]: stray reference headings not in depends_on: {stray_refs}')

    stat = p.stat()
    print(f'PREFLIGHT {p.name}: {stat.st_size} bytes, steps={len(STEP_RE.findall(pr))}, norm={len(normalize_for_len(pr.strip()))}, deps={sorted(dp_ids)}, issues={len(issues)}')
    for x in issues:
        print('  -', x)
    errs = [x for x in issues if x.startswith('ERROR')]
    if errs:
        raise AssertionError(f'Preflight ERRORS in {path}: {errs}')

if __name__ == '__main__':
    args = sys.argv[1:]
    is_rep = '--repair' in args
    src_map = None
    src_steps = None
    raw_files = []
    i = 0
    while i < len(args):
        if args[i] == '--repair':
            i += 1
        elif args[i] == '--src-map':
            src_map = json.loads(pathlib.Path(args[i+1]).read_text(encoding='utf-8'))
            i += 2
        elif args[i] == '--src-steps':
            src_steps = json.loads(pathlib.Path(args[i+1]).read_text(encoding='utf-8'))
            i += 2
        else:
            raw_files.append(args[i])
            i += 1
    files = []
    for rf in raw_files:
        files.extend(expand_arg(rf))
    assert files, 'Usage: python record/scratch/preflight.py <cand.md|glob> [...] [--repair] [--src-map map.json]'
    for a in files:
        check(a, is_rep, src_map, src_steps)
