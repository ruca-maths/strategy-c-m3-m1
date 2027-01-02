import json, os, re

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
            for tc in rec.get("tool_calls", []):
                if tc.get("name") == "send_message":
                    args = tc.get("args", {})
                    if "Message" in args:
                        last_msg = args["Message"]
            if rec.get("type") == "PLANNER_RESPONSE" and rec.get("content"):
                last_text = rec["content"]
    return last_msg, last_text, p

msg, txt, used_path = extract_last_message("dcd79eae-4d12-45d4-8e60-d93512891a04")
raw = msg if msg else txt
assert raw, "No message found!"

with open("record/calls/1577-14-R43.md", "w", encoding="utf-8", newline="\n") as f:
    f.write(raw)

s = raw.strip()
if s.startswith("```"):
    m = re.match(r"^```(?:json)?\s*\n(.*)\n```\s*$", s, re.S)
    if m:
        s = m.group(1)

obj = json.loads(s)
with open("rounds/R43/verdicts/cross.json", "w", encoding="utf-8", newline="\n") as f:
    json.dump(obj, f, ensure_ascii=False, indent=2)
    f.write("\n")

with open(".agents/skills/solve/references/schemas/14.json", "r", encoding="utf-8") as f:
    schema = json.load(f)
for k in schema.get("required", []):
    assert k in obj, f"Missing required key: {k}"

print(f"VALIDATED cross.json: shared={len(obj['shared_assumptions'])}, contra={len(obj['contradictions'])}, ledger_err={len(obj['suspected_ledger_errors'])}, flags={[(d['draft'], d['flag']) for d in obj['draft_flags']]}, combos={len(obj['combination_opportunities'])}")
