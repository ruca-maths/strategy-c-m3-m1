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

msg, txt, used_path = extract_last_message("9aeb8101-be1f-4e3b-88d8-3734e8fdd000")
raw = msg if msg else txt
assert raw, "No message found!"
print(f"Read {used_path}: raw={len(raw)} chars")

with open("record/calls/1578-15-R43.md", "w", encoding="utf-8", newline="\n") as f:
    f.write(raw)

s = raw.strip()
if s.startswith("```"):
    m = re.match(r"^```(?:json)?\s*\n(.*)\n```\s*$", s, re.S)
    if m:
        s = m.group(1)

try:
    obj = json.loads(s)
except json.JSONDecodeError as e:
    print(f"Direct parse failed: {e}; using fix_json.py")
    import subprocess
    with open("record/scratch/R43/tmp_audit_raw.txt", "w", encoding="utf-8") as f:
        f.write(s)
    subprocess.check_call(["python", "record/scratch/R43/fix_json.py", "record/scratch/R43/tmp_audit_raw.txt"])
    with open("record/scratch/R43/tmp_audit_raw.txt", "r", encoding="utf-8") as f:
        obj = json.load(f)

with open("rounds/R43/audit.json", "w", encoding="utf-8", newline="\n") as f:
    json.dump(obj, f, ensure_ascii=False, indent=2)
    f.write("\n")

with open(".agents/skills/solve/references/schemas/15.json", "r", encoding="utf-8") as f:
    schema = json.load(f)
for k in schema.get("required", []):
    assert k in obj, f"Missing required key: {k}"

print(f"\nVALIDATED audit.json: candidates={len(obj['lemma_candidates'])}, dead_ends={len(obj['dead_ends'])}")
print("\n=== CANDIDATES ===")
for c in obj["lemma_candidates"]:
    fz = c.get("formalization") or {}
    diff = fz.get("difficulty") if isinstance(fz, dict) else "?"
    ov = c.get("overlap")
    print(f"  {c['provisional_id']} | {c['source']} | diff={diff} | deps={c['depends_on']} | overlap={ov}")
print("\n=== DEAD ENDS ===")
for i, d in enumerate(obj["dead_ends"]):
    print(f"  DE#{i+1} | {d.get('source')} | {d['statement'][:90]}... | hv_tail={d.get('how_verified','')[-40:]}")
