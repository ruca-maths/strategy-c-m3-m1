import json, pathlib
L = {o['id']: o for o in (json.loads(l) for l in open('ledger/ledger.jsonl', encoding='utf-8') if l.strip())}
print('=== H15 CHAIN ===')
for lid in ['L-0392','L-0393','L-0394','L-0395','L-0396','L-0397']:
    o = L[lid]
    deps = [(d, L[d]['formal_status']) for d in o['depends_on']]
    all_v = all(s == '形式検証済み' for _, s in deps)
    print(f"{lid}: {o['formal_status']} | all_deps_verified={all_v} | deps={deps}")
print('=== R38 CALLS ===')
fs = sorted(f.name for f in pathlib.Path('record/calls').iterdir() if f.name[:4].isdigit() and int(f.name[:4]) >= 1400)
print(len(fs), fs)
print('=== CROSS ===')
cross = json.loads(pathlib.Path('rounds/R38/verdicts/cross.json').read_text(encoding='utf-8'))
print('keys:', list(cross.keys()))
for k, v in cross.items():
    print(f'  {k}: {str(v)[:300]}')
