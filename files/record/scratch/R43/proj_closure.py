import pathlib, re, sys

def mod_to_path(mod):
    parts = mod.split('.')
    return pathlib.Path('lean').joinpath(*parts[:-1], parts[-1] + '.lean')

def imports_of(mod):
    p = mod_to_path(mod)
    if not p.exists():
        return []
    out = []
    for line in p.read_text(encoding='utf-8').splitlines():
        m = re.match(r'^\s*import\s+(Proj\.[A-Za-z0-9_.]+)', line)
        if m:
            out.append(m.group(1))
    return out

def closure(root):
    seen, stack = set(), [root]
    while stack:
        cur = stack.pop()
        for nxt in imports_of(cur):
            if nxt not in seen:
                seen.add(nxt)
                stack.append(nxt)
    return sorted(seen)

target = sys.argv[1] if len(sys.argv) > 1 else 'Proj.Lemmas.L0281'
cl = closure(target)
print(f'Transitive Proj.* closure of {target}: {len(cl)} modules')
for m in cl:
    print('  -', m)
