import io
p='record/calls/918-12-P2.md'
s=io.open(p,encoding='utf-8').read()
a=s.index('### D-C2（'); b=s.index('### 調べた具体空間の一覧')
new='''### D-C2（$M_1$ 空間への孤立点の追加）と具体例
- 主張: $Y$ が $M_3$、$M$ が閉、$Y\\setminus M$ の点が全て孤立点で、$M$ が $M_1$ ならば、$Y$ は $M_1$。特に $Z(C_k(\\mathbb P,\\mathbb R))$（$\\mathbb P=\\mathbb N^{\\mathbb N}$）は $M_1$。
- 依存: [D-L2], [D-L3], [D-L4], [L-0006], [L-0151], [L-0269], [L-0281]
- 証明:
  1. $M=\\emptyset$ なら $Y$ は離散で、$M_1$。以下 $M\\ne\\emptyset$。
  2. $Y\\setminus M$ の点 $d$ は CP 開近傍基 $\\{\\{d\\}\\}$ を持つ。$x\\in M$ は、$M$ で CP 開近傍基を持つ（[L-0281](1)）ので、[D-L2] と [D-L3] より $Y$ でも持つ。
  3. [L-0151](1) より $Y$ は $M_1$。
  4. $C_k(\\mathbb P,\\mathbb R)$ は $M_1$ [L-0269] なので $M_3$ [L-0006]。[D-L4] と 1–3 より $Z(C_k(\\mathbb P,\\mathbb R))$ は $M_1$。∎

（[L-0126] は周囲が $M_2$ の場合の同値を与えている。D-C2 は周囲が $M_3$ の場合で、(P) については何も述べない。）

'''
s=s[:a]+new+s[b:]
a=s.index('| $Z(M)$、$M$ は $M_1$ |'); b=s.index('| $Z(M)$、$M$ は任意の $M_3$')
s=s[:a]+'| $Z(M)$、$M$ は $M_1$（例 $M=C_k(\\mathbb P,\\mathbb R)$） | $M_1$ 空間。(P) は、$p$ が $\\partial O$ で CP 開近傍基を持つ場合に D-T から従う。全ての $(O,p)$ で成り立つかは示せていない | D-C2、D-T |\n'+s[b:]
s=s.replace('- D-C2 のステップ 5 は失敗の記録であり、主張ではない。\n','')
s=s.replace('境界上の点で CP 性が示せなかった（D-C2 ステップ 5 と同じ箇所。[X-0079] の型）。','境界上の点 $x$ で、$x\\in\\overline{U_j}$ から $x\\in\\overline{U_j\\cap O}$ が出ず、CP 性が示せなかった（[X-0079] の型）。$Z(M)$（$M$ は $M_1$）で全ての $(O,p)$ の (P) を示す試みも同じ箇所で止まった。')
io.open(p,'w',encoding='utf-8',newline='\n').write(s)
