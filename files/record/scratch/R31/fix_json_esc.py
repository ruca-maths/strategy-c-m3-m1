import json, sys

for path in sys.argv[1:]:
    s = open(path, encoding="utf-8").read()
    # Replace single unescaped \sigma and \operatorname etc.
    out = []
    i = 0
    while i < len(s):
        if s[i] == "\\":
            if i + 1 < len(s) and s[i + 1] in ('"', "\\", "/", "b", "f", "n", "r", "t", "u"):
                out.append(s[i : i + 2])
                i += 2
            else:
                out.append("\\\\")
                i += 1
        else:
            out.append(s[i])
            i += 1
    s2 = "".join(out)
    json.loads(s2)
    open(path, "w", encoding="utf-8", newline="\n").write(s2)
    print("OK:", path)
