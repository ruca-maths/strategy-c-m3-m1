"""Extract the last send_message Message (or final model text) from a subagent's transcript_full.jsonl."""
import json, pathlib, sys

conv_id, out1, out2 = sys.argv[1:4]
sub = pathlib.Path(rf"C:\Users\nakan\.gemini\antigravity\brain\{conv_id}\.system_generated\logs\transcript_full.jsonl")
objs = [json.loads(l) for l in sub.read_text(encoding="utf-8").splitlines() if l.strip()]
tcs = [tc for o in objs for tc in (o.get("tool_calls") or []) if tc.get("name") == "send_message"]
if tcs:
    msg = tcs[-1]["args"]["Message"]
else:
    cands = [o["content"] for o in objs if str(o.get("source", "")).lower() == "model" and o.get("content")]
    assert cands, f"No model content in {conv_id}"
    msg = cands[-1]
assert msg and len(msg.strip()) > 0, "Empty message!"
for out in (out1, out2):
    pathlib.Path(out).write_text(msg, encoding="utf-8", newline="\n")
print(f"SAVED {conv_id} -> {out1}, {out2} ({len(msg)} chars, {len(msg.encode('utf-8'))} bytes)")
print("HEAD:", repr(msg[:80]))
print("TAIL:", repr(msg[-80:]))
