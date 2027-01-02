import pathlib

src = pathlib.Path('record/scratch/R46/cands/C-R46-06.md').read_text(encoding='utf-8')
old = 'および任意の r > 0 で B_{d_{n, k}}(a, min(1, r)) ⊆ B_{d̃_{n, k}}(a, r)、逆包含は r ≤ 1 で等号、r > 1 で全体集合 C_{n, k}'
new = 'および任意の a ∈ C_{n, k}, r > 0 で B_{d_{n, k}}(a, min(1, r)) ⊆ B_{d̃_{n, k}}(a, r)（よって τ_{d̃_{n, k}} ⊆ τ_{d_{n, k}}）であり、かつ B_{d_{n, k}}(a, r) は r ≤ 1 で B_{d̃_{n, k}}(a, r) に等しく r > 1 で全体集合 C_{n, k}（いずれも d̃_{n, k}-開、よって τ_{d_{n, k}} ⊆ τ_{d̃_{n, k}}）'
assert old in src, 'target string not found!'
dst = src.replace('# 候補 C-R46-06（', '# 候補 C-R46-06r（最小修復版；元: C-R46-06；', 1).replace(old, new, 1)
pathlib.Path('record/scratch/R46/cands/C-R46-06r.md').write_text(dst, encoding='utf-8', newline='\n')
print('Created C-R46-06r.md')
