import json
d = json.load(open('rounds/R38/audit.json', encoding='utf-8'))
for c in d['lemma_candidates']:
    pid = c['provisional_id']
    hyps = '\n'.join(f'- {h}' for h in c['hypotheses'])
    txt = (
        f"# {pid}\n\n"
        f"- **出典**: {c['source']}\n"
        f"- **依存**: {c['depends_on']}\n"
        f"- **未検証前提**: {c['unverified_premises']}\n\n"
        f"## 主張\n{c['statement']}\n\n"
        f"## 仮定\n{hyps}\n\n"
        f"## 証明\n{c['proof']}\n"
    )
    open(f'record/scratch/R38/cands/{pid}.md', 'w', encoding='utf-8', newline='\n').write(txt)
print('wrote', len(d['lemma_candidates']), 'cands')
