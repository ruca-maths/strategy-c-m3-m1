# Strategy C Scratch CLI Usage Templates (PowerShell 5.1)

- Views (`R` prefix required): `python record/scratch/make_views.py R51`
- Packs (`R` prefix required; requires `rounds/R51/plan.json`): `python record/scratch/make_packs.py R51`
- Strip self-check: `python record/scratch/strip_self.py R51 P1`
- Extract subagent message: `python record/scratch/save_sub_msg.py <conv_id> record/calls/<seq>-<role>-R51-<tag>.md [extra_out]`
- Schema check only: `python record/scratch/chk.py <out.json> <schema_num>`
- Raw JSON fence-log + schema check: `python record/scratch/chk_wrap.py <raw_call.md> <out.json> <schema_num> R51`
- Preflight (glob resolved internally): `python record/scratch/preflight.py "record/scratch/R51/cands/C-R51-*.md" --src-map record/scratch/R51/src_map.json [--repair]`
- Mark formal lemma verified: `python record/scratch/mark_verified.py L-xxxx FT-xxxx R51 "<4-item notes>" record/scratch/R51/Lxxxx-fid.json`
- Freeze lemma stmt: `powershell -NoProfile -ExecutionPolicy Bypass -File .agents/skills/solve/scripts/check-ws.ps1 -Mode freeze -Ns Proj -Add lean/Proj/Statements/Lxxxx.lean -ReadOnly`
- Check lemma: `powershell -NoProfile -ExecutionPolicy Bypass -File .agents/skills/solve/scripts/check-ws.ps1 -Mode lemma -Ns Proj -Id Lxxxx`
- Lake build: `powershell -NoProfile -ExecutionPolicy Bypass -File .agents/skills/solve/scripts/lake.ps1 build Proj.Lemmas.Lxxxx`
- Guard (conv_id): NEVER hand-type `conv_id`; copy/assign directly from the preceding `invoke_subagent` output (`save_sub_msg.py` enforces UUID format, transcript existence, completion check, and min-length ≥ 20 chars).
- Guard (wait before save): Call `save_sub_msg.py` ONLY AFTER receiving the subagent's completion message (idle state). Never invoke it early.
- Guard (serial c12-prover): Strictly run `c12-prover` **1 at a time**. Do NOT launch a new `c12-prover` while another `c12-prover` is still running (prevents HTTP 429).
- Guard (.py syntax): After creating or editing any `.py` helper, run `python -m py_compile <script.py>` before executing it.
- Rule: Do NOT pass complex LaTeX/JSON in inline `python -c "..."`. Use UTF-8 `.py` files or single-quoted PowerShell here-strings (`@' ... '@ | python -`).

## Claude Code で動かすとき（R54 から）
- サブエージェントは Agent ツールで呼び、出力は各役が `record/calls/<番号>-….md` に自分で書く。`save_sub_msg.py` は Antigravity 専用。
- 盲目逆翻訳（03）だけは返事で受け取る。タスクの `.output` は完了後に空になるので、`~/.claude/projects/C--strategy-c-m3-m1/<セッション>/subagents/agent-<id>.jsonl` に `save_handback.py` を使い、空でないことを確かめてから 04 を呼ぶ。
- M_1 判定の一般補題の全文一覧：`python -X utf8 record/scratch/make_criteria.py R55`（大きいので、R55 からは分割と索引を付ける。`rounds/R54/advisor.json` の提案 1）
