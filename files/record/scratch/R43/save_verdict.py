import json, os, re, sys, subprocess

conv_id, call_num, cand_id = sys.argv[1], sys.argv[2], sys.argv[3]
role_code = sys.argv[4] if len(sys.argv) > 4 else '13'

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

raw = last_msg if last_msg else last_text
assert raw, f"No message found for {conv_id}!"

call_path = f"record/calls/{call_num}-{role_code}-{cand_id}.md"
with open(call_path, "w", encoding="utf-8", newline="\n") as f:
    f.write(raw)

s = raw.strip()
if s.startswith("```"):
    m = re.match(r"^```(?:json)?\s*\n(.*)\n```\s*$", s, re.S)
    if m:
        s = m.group(1)

if role_code in ('13', '14', '15', '04', '20', '21', '22'):
    try:
        obj = json.loads(s)
    except json.JSONDecodeError as e:
        print(f"Direct JSON parse failed ({e}), running fix_json.py...")
        tmp = f"record/scratch/R43/tmp_{call_num}.txt"
        with open(tmp, "w", encoding="utf-8") as f:
            f.write(s)
        subprocess.check_call(["python", "record/scratch/R43/fix_json.py", tmp])
        with open(tmp, "r", encoding="utf-8") as f:
            obj = json.load(f)

    if role_code == '13':
        out_path = f"rounds/R43/verdicts/{cand_id}.json"
        with open(out_path, "w", encoding="utf-8", newline="\n") as f:
            json.dump(obj, f, ensure_ascii=False, indent=2)
            f.write("\n")
        schema = json.load(open(".agents/skills/solve/references/schemas/13.json", encoding="utf-8"))
        for k in schema.get("required", []):
            assert k in obj, f"Missing key {k}"
        print(f"SAVED {call_path} & {out_path}: verdict={obj.get('verdict')} conf={obj.get('confidence')} issues={len(obj.get('issues',[]))} unv={obj.get('unverified_premises',[])}")
    else:
        print(f"SAVED {call_path} (JSON valid, len={len(raw)})")
else:
    print(f"SAVED {call_path} (len={len(raw)})")
