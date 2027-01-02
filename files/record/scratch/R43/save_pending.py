import json, os, shutil, re

# 1. Copy C-R43-05.json -> record/calls/1572-13-C-R43-05.md if missing
src_05 = "rounds/R43/verdicts/C-R43-05.json"
dst_05 = "record/calls/1572-13-C-R43-05.md"
if not os.path.exists(dst_05):
    shutil.copyfile(src_05, dst_05)
    print(f"Copied {src_05} -> {dst_05} ({os.path.getsize(dst_05)} bytes)")
else:
    print(f"{dst_05} already exists ({os.path.getsize(dst_05)} bytes)")

# 2. Extract 1575 from Draft Verifier R43-P1 transcript_full.jsonl
def extract_last_message(conv_id):
    p = rf"C:\Users\nakan\.gemini\antigravity\brain\{conv_id}\.system_generated\logs\transcript_full.jsonl"
    if not os.path.exists(p):
        p = rf"C:\Users\nakan\.gemini\antigravity\brain\{conv_id}\.system_generated\logs\transcript.jsonl"
    last_msg = None
    last_text = None
    with open(p, "r", encoding="utf-8") as f:
        for line in f:
            line = line.strip()
            if not line:
                continue
            rec = json.loads(line)
            if rec.get("type") == "PLANNER_RESPONSE":
                for tc in rec.get("tool_calls", []):
                    if tc.get("name") == "send_message":
                        args = tc.get("args", {})
                        if "Message" in args:
                            last_msg = args["Message"]
                if rec.get("content"):
                    last_text = rec["content"]
            elif "tool_calls" in rec:
                for tc in rec.get("tool_calls", []):
                    if tc.get("name") == "send_message":
                        args = tc.get("args", {})
                        if "Message" in args:
                            last_msg = args["Message"]
    return last_msg, last_text, p

msg, txt, used_path = extract_last_message("5dacc352-cd14-47ca-9bd6-9c978b213169")
print(f"Read {used_path}: msg={len(msg) if msg else None}, txt={len(txt) if txt else None}")
raw = msg if msg else txt
if not raw:
    raise SystemExit("No message found in transcript!")

with open("record/calls/1575-13-R43-P1.md", "w", encoding="utf-8", newline="\n") as f:
    f.write(raw)
print(f"Wrote record/calls/1575-13-R43-P1.md ({len(raw)} chars)")

# Strip markdown fence if any and validate JSON
s = raw.strip()
if s.startswith("```"):
    m = re.match(r"^```(?:json)?\s*\n(.*)\n```\s*$", s, re.S)
    if m:
        s = m.group(1)

try:
    obj = json.loads(s)
except json.JSONDecodeError as e:
    print(f"Direct json.loads failed: {e}")
    # Try fix_json helper
    import subprocess
    with open("record/scratch/R43/tmp_p1_raw.txt", "w", encoding="utf-8") as f:
        f.write(s)
    subprocess.check_call(["python", "record/scratch/R43/fix_json.py", "record/scratch/R43/tmp_p1_raw.txt", "rounds/R43/verdicts/P1.json"])
    with open("rounds/R43/verdicts/P1.json", "r", encoding="utf-8") as f:
        obj = json.load(f)
else:
    with open("rounds/R43/verdicts/P1.json", "w", encoding="utf-8", newline="\n") as f:
        json.dump(obj, f, ensure_ascii=False, indent=2)
        f.write("\n")

with open(".agents/skills/solve/references/schemas/13.json", "r", encoding="utf-8") as f:
    schema = json.load(f)
for k in schema.get("required", []):
    assert k in obj, f"Missing required key: {k}"
print(f"VALIDATED (required keys) rounds/R43/verdicts/P1.json: verdict={obj.get('verdict')}, conf={obj.get('confidence')}, target_match={obj.get('target_match')}, issues={len(obj.get('issues', []))}, lemmas={len(obj.get('lemma_verdicts', []))}")
for lv in obj.get("lemma_verdicts", []):
    print("  -", lv.get("id"), lv.get("verdict"), lv.get("confidence"))
