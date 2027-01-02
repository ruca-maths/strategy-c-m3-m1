import json, pathlib, re

R = 'R43'
rd = lambda f: {o['id']: o for o in (json.loads(l) for l in open(f, encoding='utf-8') if l.strip())}
L = rd('ledger/ledger.jsonl')
d = json.load(open(f'rounds/{R}/audit.json', encoding='utf-8'))
cs = {c['provisional_id']: c for c in d['lemma_candidates']}

# Sanity check for suspicious control chars from bad JSON unescaping (e.g. \tau -> TAB+au)
raw_dump = json.dumps(d, ensure_ascii=False)
for ch, name in [('\t', 'TAB'), ('\b', 'BS'), ('\f', 'FF'), ('\r', 'CR')]:
    if ch in raw_dump:
        print(f'WARN: control char {name} found in audit.json!')
        # find occurrences
        for m in re.finditer(re.escape(ch) + r'.{0,15}', raw_dump):
            print('  ctx:', repr(m.group(0)))

def out(c, pid):
    blob = json.dumps([c['statement'], c['proof'], c['hypotheses'], c['depends_on']], ensure_ascii=False)
    ids = set(re.findall(r'\bL-\d{4}\b|C-R43-\d\d', blob)) - {c['provisional_id'], pid}
    hy_block = ''.join(f'- {h}\n' for h in c['hypotheses']) if c['hypotheses'] else ''
    t = (
        f"# {pid}\n\n"
        f"## 主張\n{c['statement']}\n\n"
        f"## 仮定\n{hy_block}\n"
        f"## 依存\n{', '.join(c['depends_on']) or 'なし'}\n\n"
        f"## 証明\n{c['proof']}\n\n"
        f"---\n# 引用された台帳の補題と、同じラウンドの候補（主張だけ）\n\n"
    )
    for j in sorted(ids):
        if j in L:
            t += f"## {j} [{L[j]['status']}/{L[j]['formal_status']}]\n仮定: {L[j].get('hypotheses')}\n{L[j]['statement']}\n\n"
        elif j in cs:
            t += f"## {j} [同じラウンドの候補。別に検証中。成り立つと仮定してよい]\n仮定: {cs[j]['hypotheses']}\n{cs[j]['statement']}\n\n"
        else:
            t += f"## {j} [台帳に未登録／注意]\n\n"
    pathlib.Path(f'record/scratch/{R}/cands/{pid}.md').write_text(t, encoding='utf-8', newline='\n')
    print(f'{pid}: {len(t)} chars, deps={c["depends_on"]}, refs={sorted(ids)}')

for k, c in cs.items():
    out(c, k)
