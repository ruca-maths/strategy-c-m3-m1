import collections, json, pathlib, re

R = 'R40'
START_CALL = 1462
lines = [f'# {R} の判定（issue ごとの重さ・型は判定 JSON の severity と kind をそのまま機械的に数えた）']
counts = collections.Counter()
in_lemma = collections.Counter()
out_lemma = collections.Counter()
other_draft = collections.Counter()

for p in sorted(pathlib.Path(f'rounds/{R}/verdicts').glob('*.json')):
    if p.name == 'cross.json':
        continue
    d = json.loads(p.read_text(encoding='utf-8'))
    iss = d.get('issues', [])
    is_draft = d.get('mode') == 'draft' or bool(re.match(r'^P\d+\.json$', p.name))
    tags = [f"{x.get('severity')}/{x.get('kind')}" for x in iss]
    for x, t in zip(iss, tags):
        counts[t] += 1
        if is_draft:
            loc = x.get('location', '')
            if '[補題内]' in loc:
                in_lemma[t] += 1
            elif '[補題外]' in loc:
                out_lemma[t] += 1
            else:
                other_draft[t] += 1
    lines.append(f"{p.name}: {d.get('verdict')} {d.get('confidence')} issues={len(iss)} " + ', '.join(tags))

lines.append('型ごとの件数（較正なし）: ' + ', '.join(f'{k}={v}' for k, v in counts.most_common()))
lines.append(
    f"補題内／補題外 issue 内訳（草稿判定のみ）: "
    f"補題内={sum(in_lemma.values())} ({', '.join(f'{k}={v}' for k, v in in_lemma.most_common()) or 'なし'}), "
    f"補題外={sum(out_lemma.values())} ({', '.join(f'{k}={v}' for k, v in out_lemma.most_common()) or 'なし'}), "
    f"接頭辞なし={sum(other_draft.values())}"
)
lines.append('採択・不採用: 候補 7 件（C-R40-01..07）。C-R40-05 は軽微な欠陥 0.86（引用の根拠が 1 行不足）で不採用、差し替え文を当てた C-R40-09 が別の検証者で合格 0.97。残り 6 件は初回で合格・前提つき合格。L-0464..L-0470 に採択（7 件）。')
lines.append('見送り件数（依存元不採用により未検証）: 0 件。')
lines.append('行き止まり: 5 件登録（X-0162..X-0166。X-0166 は横断検証と監査の手計算だけで、単独の検証は受けていない）。')
lines.append('較正 CAL（C-R40-08、call 1483。判定の集計には含めない）: 発見あり・重さあり（重大な欠陥 0.96）。')
lines.append('枠: 計画 3 枠のうち P2 は証明者の起動前に中止（中間の主張が台帳から短く出るため。10 を 1 回追加で呼んだ）。')

cross = json.loads(pathlib.Path(f'rounds/{R}/verdicts/cross.json').read_text(encoding='utf-8'))
lines.append(f"横断検証: contradictions={len(cross.get('contradictions', []))}, suspected_ledger_errors={len(cross.get('suspected_ledger_errors', []))}。")
for dv in cross.get('draft_verdicts', []):
    lines.append(f"  cross {dv.get('slot')}: {dv.get('verdict')} {dv.get('note', '')[:120]}")

# Advisor #5 integrity checks: (a) call sequence continuity, (b) role=12 vs drafts/P*.md
role_counts = collections.Counter()
nums = []
for f in list(pathlib.Path('record/calls').iterdir())+list(pathlib.Path('record/calls/discarded').iterdir()):
    m = re.match(r'^(\d+)-(\d+)-', f.name)
    if m and int(m.group(1)) >= START_CALL:
        nums.append(int(m.group(1)))
        role_counts[m.group(2)] += 1

nums_sorted = sorted(nums)
expected = list(range(START_CALL, max(nums_sorted) + 1))
missing = sorted(set(expected) - set(nums_sorted))
dup_nums = [n for n, c in collections.Counter(nums_sorted).items() if c > 1]
draft_files = sorted(p.name for p in pathlib.Path(f'rounds/{R}/drafts').glob('P*.md') if not p.name.endswith('_stripped.md'))
r12_count = role_counts.get('12', 0)

lines.append(
    f"呼び出し（{min(nums_sorted)}〜{max(nums_sorted)}、計 {len(nums_sorted)} 件、欠番={missing}、重複={dup_nums}）: "
    + ', '.join(f'{k}={v}' for k, v in sorted(role_counts.items()))
)
lines.append(
    f"整合性検査（助言 5）: 連番連続={'OK' if not missing and not dup_nums else 'NG'}, "
    f"role=12 件数 vs drafts/P*.md 件数 = {r12_count} vs {len(draft_files)} ({'OK' if r12_count == len(draft_files) else 'NG'})。"
)
lines.append('形式トラック: L-0394（FT-0051）= verified（c04 一致 0.97、c21 2 反復・sorry 0・標準 3 公理のみ）。進行役の不手際が 1 件: 逆翻訳を空のまま保存し、c04 の 1 回目（1466）が逆翻訳なしで判定したので破棄し、1467 で呼び直した。')

assert not missing and not dup_nums, f'Call sequence gap/dup: missing={missing}, dup={dup_nums}'
assert r12_count == len(draft_files), f'role=12 mismatch: {r12_count} vs {draft_files}'

out = pathlib.Path(f'record/scratch/{R}/verdict_stats.md')
out.write_text('\n'.join(lines) + '\n', encoding='utf-8', newline='\n')
print(out.read_text(encoding='utf-8'))
