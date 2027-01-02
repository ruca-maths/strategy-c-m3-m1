import pathlib

reps = [
    ('`C_{\\mathcal{K}^{(<\\omega)}}(\\mathbb{P}, \\mathbb{R})` の `C_CP = X` は `[L-0520]`(1) と `[L-0281]` 等の一般同値からも従うが、`[L-0520]`(1) の主張文自体は `Proj.IsM3 ∧ Proj.IsM1` までなので、ここでは `C_{\\mathcal{K}^{(<\\omega)}}(\\mathbb{P}, \\mathbb{R})` については `Proj.IsM3 ∧ Proj.IsM1` を `[L-0520]`(1) から引用する',
     'なお `[L-0520]`(1) の主張文自体は `Proj.IsM3 ∧ Proj.IsM1` までを述べているので、`C_{\\mathcal{K}^{(<\\omega)}}(\\mathbb{P}, \\mathbb{R})` については `Proj.IsM3 ∧ Proj.IsM1` のみを `[L-0520]`(1) から引用する'),
    ('とくに $M_0$ 空間は `[D-L1]`(3) の証明にある通り完全不連結（相異なる 2 点を clopen 集合で分離できる）ゆえ後半も従う。',
     'とくに任意の $M_0$ 空間は完全不連結である（相異なる 2 点 $u, v$ を含む部分集合 $C$ に対し、$T_1$ 性と clopen 開基から $u \\in H, v \\notin H$ なる clopen 集合 $H$ をとれば $C \\cap H$ と $C \\setminus H$ が $C$ を分離する）ゆえ後半も従う。'),
    ('ブリーフィングと `record/scratch/ledger_view_R45.txt` の一覧の範囲では同一主張は見つからない（調べた語：`B_ball`, `不可算和`, `σ-mosaical`, `mosaical`, `L-0418`, `L-0389`, `L-0382`, `P_fan`, `Baire`, `第一可算点`）。',
     'ブリーフィング（`rounds/R45/briefings/P2.md`）および本草稿で全文照合した台帳補題の範囲では同一主張は見つからない（なお本草稿では `record/scratch/ledger_view_R45.txt` 自体は直接読んでいない；照合した語・補題：`B_ball`, `不可算和`, `σ-mosaical`, `L-0378`〜`L-0383`, `L-0389`, `L-0418`, `L-0472`, `L-0494`, `L-0495`, `L-0514`, `L-0519`, `L-0520`, `L-0525`〜`L-0528`）。'),
]

for fp in ['rounds/R45/drafts/P2.md', 'record/calls/1643-12-R45-P2.md']:
    t = pathlib.Path(fp).read_text(encoding='utf-8')
    for old, new in reps:
        assert old in t, (fp, old[:40])
        t = t.replace(old, new, 1)
    pathlib.Path(fp).write_text(t, encoding='utf-8', newline='\n')
    print('PATCHED', fp, len(t.encode('utf-8')), 'bytes')
