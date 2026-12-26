import collections, json, pathlib, re

R = 'R38'
lines = [f'# {R} の判定（issue ごとの重さ・型は判定 JSON の severity と kind をそのまま機械的に数えた）']
counts = collections.Counter()

for p in sorted(pathlib.Path(f'rounds/{R}/verdicts').glob('*.json')):
    if p.name == 'cross.json':
        continue
    d = json.loads(p.read_text(encoding='utf-8'))
    iss = d.get('issues', [])
    tags = [f"{x.get('severity')}/{x.get('kind')}" for x in iss]
    for t in tags:
        counts[t] += 1
    lines.append(f"{p.name}: {d.get('verdict')} {d.get('confidence')} issues={len(iss)} " + ', '.join(tags))

lines.append('型ごとの件数（較正なし）: ' + ', '.join(f'{k}={v}' for k, v in counts.most_common()))
lines.append('採択・不採用: 候補 15 件中 9 件採択（C-R38-01..08, 12 → L-0445..L-0453）。不採用: C-R38-09（重大な欠陥 0.90、`単射番号づけ` の全射性欠如＋段 1 非自己完結＋L-0047 依存漏れ）、C-R38-13（軽微な欠陥 0.90、`T_1+(V1)` だけからの (V2) 等）。見送り（依存元不採用のため未検証）: C-R38-10, C-R38-11, C-R38-14, C-R38-15。')
lines.append('較正: R38 は定期なし（次は R40）。条件付き発動も草稿の最終目標到達主張なしのため未発動。')

cross = json.loads(pathlib.Path(f'rounds/{R}/verdicts/cross.json').read_text(encoding='utf-8'))
lines.append(f"横断検証: contradictions={len(cross.get('contradictions', []))}, suspected_ledger_errors={len(cross.get('suspected_ledger_errors', []))}。")
for dv in cross.get('draft_verdicts', []):
    lines.append(f"  cross {dv.get('slot')}: {dv.get('verdict')} {dv.get('note', '')[:120]}")

# Call counts for R38 (1400..1430+)
role_counts = collections.Counter()
nums = []
for f in pathlib.Path('record/calls').iterdir():
    m = re.match(r'^(\d+)-(\d+)-', f.name)
    if m and int(m.group(1)) >= 1400:
        nums.append(int(m.group(1)))
        role_counts[m.group(2)] += 1
lines.append(f"呼び出し（{min(nums)}〜{max(nums)}、助言除く計 {sum(role_counts.values())}）: " + ', '.join(f'{k}={v}' for k, v in sorted(role_counts.items())))
lines.append('形式トラック: L-0392（FT-0049）= verified（c04 一致 0.98、c21 4 反復・sorry 0・標準 3 公理のみ）。忠実度不一致 0 件、検査失敗 0 件。')

out = pathlib.Path(f'record/scratch/{R}/verdict_stats.md')
out.write_text('\n'.join(lines) + '\n', encoding='utf-8')
print(out.read_text(encoding='utf-8'))
