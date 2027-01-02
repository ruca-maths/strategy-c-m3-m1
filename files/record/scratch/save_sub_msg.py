"""Permanent extractor: save the last send_message Message (or final model text,
excluding tool-response entries starting with 'Created At:') from a subagent's
transcript_full.jsonl to one or more output paths.
Usage: python record/scratch/save_sub_msg.py <conv_id> <out1> [out2 ...]
"""
import json, pathlib, re, sys

conv_id = sys.argv[1]
outs = sys.argv[2:]
assert outs, "Usage: python record/scratch/save_sub_msg.py <conv_id> <out1> [out2 ...]"
assert re.fullmatch(r"[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}", conv_id), f"ERROR: invalid UUID conv_id={conv_id!r} (copy directly from invoke_subagent output; do not hand-type)."
sub = pathlib.Path(rf"C:\Users\nakan\.gemini\antigravity\brain\{conv_id}\.system_generated\logs\transcript_full.jsonl")
assert sub.exists(), f"ERROR: transcript not found: {sub} (check conv_id copied from invoke_subagent output)."
objs = [json.loads(l) for l in sub.read_text(encoding="utf-8").splitlines() if l.strip()]
tcs = [tc for o in objs for tc in (o.get("tool_calls") or []) if tc.get("name") == "send_message"]
if tcs:
    msg = tcs[-1]["args"]["Message"]
else:
    last_obj = objs[-1]
    assert not last_obj.get("tool_calls"), f"ERROR: subagent {conv_id} appears unfinished (last entry has pending tool_calls)!"
    cands = [
        o["content"] for o in objs
        if str(o.get("source", "")).lower() == "model"
        and o.get("content")
        and not o.get("tool_calls")
        and not str(o["content"]).startswith("Created At:")
    ]
    assert cands, f"No final model content (not yet finished?) in {conv_id}"
    msg = cands[-1]
assert msg and len(msg.strip()) >= 20, f"ERROR: message empty or too short ({len(msg.strip()) if msg else 0} chars) in {conv_id} (called before completion?)"
for out in outs:
    p = pathlib.Path(out)
    p.parent.mkdir(parents=True, exist_ok=True)
    p.write_text(msg, encoding="utf-8", newline="\n")
print(f"SAVED {conv_id} -> {', '.join(outs)} ({len(msg)} chars, {len(msg.encode('utf-8'))} bytes)")
print("HEAD:", repr(msg[:80]))
print("TAIL:", repr(msg[-80:]))
