import pathlib
t = pathlib.Path('record/scratch/R43/cands/C-R43-05.md').read_text(encoding='utf-8')
t = t.replace('# C-R43-05', '# C-R43-05r', 1)
old_p = '（一方 `[C-R43-04]` により非矩形な単一 CP（閉包保存）開近傍基は存在する。）'
new_p = '（一方 `[C-R43-04]`(2) により $(Y, O, p)$ は `[C-R43-03]` の意味で $(\\text{P3-M})$ を満たす。）'
assert old_p in t
t = t.replace(old_p, new_p, 1)
old_h = '## 仮定\n\n## 依存'
new_h = '## 仮定\n- 選択公理（Classical.choice：`[C-R43-04]` 経由。証明 2 の非第一可算性における $(\\varepsilon_k, f_k)$ の選択でも使用しており、その段自体は最小値構成で選択公理なしに書き換え可能）\n\n## 依存'
assert old_h in t
t = t.replace(old_h, new_h, 1)
pathlib.Path('record/scratch/R43/cands/C-R43-05r.md').write_text(t, encoding='utf-8', newline='\n')
print('Wrote C-R43-05r.md', len(t))
