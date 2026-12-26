import json, sys

cid = sys.argv[1]
outs = sys.argv[2:]
p = rf"C:\Users\nakan\.gemini\antigravity\brain\{cid}\.system_generated\logs\transcript_full.jsonl"
best = ""
with open(p, encoding="utf-8") as f:
    for line in f:
        if not line.strip():
            continue
        obj = json.loads(line)
        for tc in obj.get("tool_calls") or []:
            if tc.get("name") == "send_message":
                msg = str(tc.get("args", {}).get("Message", ""))
                if len(msg) > len(best):
                    best = msg
if not best:
    raise RuntimeError(f"No send_message found for {cid}")
for out in outs:
    with open(out, "w", encoding="utf-8", newline="\n") as wf:
        wf.write(best + ("\n" if not best.endswith("\n") else ""))
print(f"Extracted {len(best)} chars -> {outs}")
print("HEAD:", repr(best[:80]))
print("TAIL:", repr(best[-80:]))
