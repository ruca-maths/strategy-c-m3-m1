import pathlib, re

c02 = pathlib.Path('record/scratch/R43/cands/C-R43-02.md').read_text(encoding='utf-8').split('\n---\n', 1)[0]
c02_st = re.search(r'## 主張\n([\s\S]*?)\n\n## 仮定\n', c02).group(1).strip()
c02_hy = re.search(r'## 仮定\n([\s\S]*?)## 依存\n', c02).group(1).strip()

t = pathlib.Path('record/scratch/R43/cands/C-R43-04.md').read_text(encoding='utf-8')
t = t.replace('# C-R43-04', '# C-R43-04r', 1)
old_cl = '`[C-R43-03]` の意味で $(\\text{P3-M})$ を満たす。'
new_cl = '`[C-R43-03]`・`[C-R43-02]`(1) の意味で $(\\text{P3-M})$（すなわち $p$ の開近傍基をなす単一閉包保存開族 $\\mathcal{V} \\subseteq \\tau_Y$ が存在し、全 $V \\in \\mathcal{V}$ で $\\operatorname{cl}_Y(V) \\cap M \\subseteq \\operatorname{cl}_Y(V \\cap O)$）を満たす。'
assert old_cl in t, 'old_cl not found'
t = t.replace(old_cl, new_cl, 1)

old_dp = 'L-0005, L-0006, C-R43-03'
assert old_dp in t, 'old_dp not found'
t = t.replace(old_dp, 'L-0005, L-0006, C-R43-02, C-R43-03', 1)

old_end = 'O$ と交わり、$(x, \\infty) \\in \\operatorname{cl}_Y(V_{j, f} \\cap O)$。'
assert old_end in t, 'old_end not found'
t = t.replace(old_end, old_end + 'よって 6–8 より $\\mathcal{V}$ は `[C-R43-02]`(1) を満たすため、$(Y, O, p)$ は $(\\text{P3-M})$ を満たす。', 1)

t += f'\n## C-R43-02 [同じラウンドの候補。検証・前提つき合格済み]\n{c02_hy}\n{c02_st}\n'
pathlib.Path('record/scratch/R43/cands/C-R43-04r.md').write_text(t, encoding='utf-8', newline='\n')
print('Wrote C-R43-04r.md', len(t))
