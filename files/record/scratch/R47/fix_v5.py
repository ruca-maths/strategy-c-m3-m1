import json, pathlib, re

raw = pathlib.Path('record/calls/1714-13-R47-C-R47-05.md').read_text(encoding='utf-8')
# Replace exact single-backslash LaTeX escape mistakes inside JSON text without touching raw file
print('Around 4826:', repr(raw[4815:4840]))
# Find any lone backslash before 't' followed by 'au' (or any invalid JSON escape)
valid_esc = set('"\\/bfnrtu')
out = []
i = 0
fixed_cnt = 0
while i < len(raw):
    ch = raw[i]
    if ch == '\\' and i + 1 < len(raw):
        nxt = raw[i + 1]
        if nxt == '\\':
            out.append('\\\\')
            i += 2
            continue
        elif nxt == 't' and raw[i:i+4] == '\\tau':
            out.append('\\\\t')
            fixed_cnt += 1
            i += 2
            continue
        elif nxt not in valid_esc:
            out.append('\\\\')
            fixed_cnt += 1
            i += 1
            continue
        else:
            out.append(ch + nxt)
            i += 2
            continue
    out.append(ch)
    i += 1

fixed = ''.join(out)
d = json.loads(fixed)
pathlib.Path('rounds/R47/verdicts/C-R47-05.json').write_text(
    json.dumps(d, ensure_ascii=False, indent=2) + '\n',
    encoding='utf-8',
    newline='\n',
)
print(f'FIXED_CNT={fixed_cnt}, WRITTEN C-R47-05.json')
