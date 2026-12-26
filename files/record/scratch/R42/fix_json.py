import json, pathlib, re, sys

def fix_file(path):
    p = pathlib.Path(path)
    txt = p.read_text(encoding='utf-8').strip()
    if txt.startswith('```'):
        txt = re.sub(r'^```(?:json)?\s*', '', txt)
    if txt.endswith('```'):
        txt = re.sub(r'\s*```$', '', txt)
    # Try strict parse first
    try:
        obj = json.loads(txt)
    except json.JSONDecodeError:
        # Replace invalid \X where X is not a valid JSON escape start.
        # Valid JSON escapes: \" \\ \/ \b \f \n \r \t \uXXXX
        # Be careful: we want to preserve real \n, \\, \" inside JSON strings.
        out = []
        i = 0
        n = len(txt)
        while i < n:
            if txt[i] == '\\' and i + 1 < n:
                nxt = txt[i + 1]
                if nxt == '\\':
                    out.append('\\\\')
                    i += 2
                elif nxt in '"\/bfnrt':
                    out.append('\\' + nxt)
                    i += 2
                elif nxt == 'u' and i + 5 < n and all(c in '0123456789abcdefABCDEF' for c in txt[i+2:i+6]):
                    out.append(txt[i:i+6])
                    i += 6
                else:
                    out.append('\\\\')
                    i += 1
            else:
                out.append(txt[i])
                i += 1
        obj = json.loads(''.join(out))
    p.write_text(json.dumps(obj, ensure_ascii=False, indent=2) + '\n', encoding='utf-8', newline='\n')
    print(f'OK: {path}')

if __name__ == '__main__':
    for arg in sys.argv[1:]:
        fix_file(arg)
