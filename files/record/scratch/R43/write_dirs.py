import json, pathlib
p = json.load(open('rounds/R43/plan.json', encoding='utf-8'))
for s in p['slots']:
    n = s['slot']
    txt = (
        f"slot: {n}\ntype: {s['type']}\nlens: {s['lens']}\n\n"
        f"## target\n{s['target']}\n\n"
        f"## rationale\n{s['rationale']}\n\n"
        f"## related\n{', '.join(s['related'])}\n"
    )
    pathlib.Path(f'record/scratch/R43/{n}-direction.md').write_text(txt, encoding='utf-8', newline='\n')
    print(f'Wrote {n}-direction.md ({len(txt)} chars)')
