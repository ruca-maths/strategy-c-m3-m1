import json, pathlib
rd = lambda f: {o['id']: o for o in (json.loads(l) for l in open(f, encoding='utf-8') if l.strip())}
L = rd('ledger/ledger.jsonl')
o = L['L-0495']
txt = pathlib.Path('ledger/proofs/L-0495.md').read_text(encoding='utf-8')
pr = txt.split('## 証明\n', 1)[1].split('\n\n## 検証注記', 1)[0].strip()
pr = pr.replace('番号付けし直せば', '再配列すれば')
refs = ['L-0013', 'L-0023', 'L-0378']
ref_md = '\n\n---\n# 引用された台帳の補題と、同じラウンドの候補（主張だけ）\n\n'
for j in refs:
    ref_md += f"## {j} [{L[j]['status']}/{L[j]['formal_status']}]\n仮定: {L[j].get('hypotheses')}\n{L[j]['statement']}\n\n"
out = (
    '# CAL-R43-01\n\n'
    f"## 主張\n{o['statement']}\n\n"
    '## 仮定\n- （選択公理は不要；ZF のみで成立）\n\n'
    '## 依存\nL-0013, L-0023, L-0378\n\n'
    f'## 証明\n{pr}\n'
    + ref_md
)
pathlib.Path('record/scratch/R43/cands/CAL-R43-01.md').write_text(out, encoding='utf-8', newline='\n')
print('Wrote CAL-R43-01.md', len(out))
