import json, pathlib, re

R = 'R41'
rd = lambda f: {o['id']: o for o in (json.loads(l) for l in open(f, encoding='utf-8') if l.strip())}
L = rd('ledger/ledger.jsonl')
d = json.load(open(f'rounds/{R}/audit.json', encoding='utf-8'))
cs = {c['provisional_id']: c for c in d['lemma_candidates']}

def out(c, pid):
    blob = json.dumps([c['statement'], c['proof'], c['hypotheses'], c['depends_on']], ensure_ascii=False)
    ids = set(re.findall(r'\bL-\d{4}\b|C-R41-\d\d', blob)) - {c['provisional_id'], pid}
    t = (
        f"# {pid}\n\n"
        f"## 主張\n{c['statement']}\n\n"
        f"## 仮定\n" + ''.join(f'- {h}\n' for h in c['hypotheses']) +
        f"\n## 依存\n{', '.join(c['depends_on']) or 'なし'}\n\n"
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
    print(f'{pid}: {len(t)} chars, refs={sorted(ids)}')

for k, c in cs.items():
    out(c, k)
