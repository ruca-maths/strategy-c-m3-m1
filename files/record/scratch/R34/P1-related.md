## L-0426 [非形式検証済み/未着手] deps=['L-0146', 'L-0419', 'L-0423'] 証明: ledger/proofs/L-0426.md
仮定: ['X は M_3 空間', '(1) X は、型 𝔅 の閉集合有限個と距離化可能な閉集合の可算個の和', '(2) X は型 𝔅 の閉集合 F_n の可算和で、有限個を除く F_n は距離化可能な閉部分空間の可算和']
位相空間は `Type 0` のものとする。「空間 $Z$ が型 $\mathfrak B$」とは、高々可算個の空間 $W_j$ があり、各 $W_j$ が部分空間として距離化可能な閉集合の可算和（空集合を許す。$W_j$ に分離公理は課さない）で、$Z$ が $\prod_jW_j$ に位相埋め込みできることをいう。$X$ を $M_3$ 空間（`SPEC.md` §2.6、空を許す）とする。(1) $k\ge0$、$Z_1,\dots,Z_k$ は $X$ の閉集合で部分空間として型 $\mathfrak B$、$M_n$（$n\in\mathbb N$）は $X$ の閉集合で部分空間として距離化可能（空を許す）とし、$X=\bigcup_{i\le k}Z_i\cup\bigcup_nM_n$ とする。$Z_i$ の交わり方に条件はない。このとき $X$ は型 $\mathfrak B$ であり、$M_1$ 空間である。(2) $X=\bigcup_{n\in\mathbb N}F_n$ で、各 $F_n$ は閉かつ型 $\mathfrak B$、有限個を除く $F_n$ は距離化可能な閉部分空間の可算和であるとする。このとき $X$ は型 $\mathfrak B$ であり、$M_1$ 空間である。

## L-0423 [非形式検証済み/未着手] deps=['L-0421', 'L-0422', 'L-0002', 'L-0005', 'L-0025', 'L-0377'] 証明: ledger/proofs/L-0423.md
仮定: ['X は M_3 空間', 'X は、距離化可能な閉部分空間の可算和である空間の高々可算積に埋め込める']
位相空間は `Type 0` のものとする。(1) $X$ を $M_3$ 空間（`SPEC.md` §2.6、空を許す）とする。高々可算集合 $J$ と位相空間の族 $\{W_j\}_{j\in J}$ があり、各 $W_j$ は部分空間として距離化可能な閉集合の可算和（空集合を許す）で、$X$ は $\prod_{j\in J}W_j$ に位相埋め込みできるとする（パラコンパクト性も分離公理も $W_j$ に仮定しない）。このとき $X$ は $M_1$ 空間（`Proj.IsM1`）である。(2) [L-0069] の $\mu$-空間の定義の「$F_\sigma$-距離化可能」を「距離化可能な閉部分空間の可算和」と読むと、$M_3$ である $\mu$-空間は $M_1$ 空間で、$M_3$ である $\mu$-空間の任意の部分空間も $M_1$ 空間である。(3) 同じ読みの下で、命題 (T)「全ての $M_1$ 空間は $\mu$-空間である」を仮定すれば、全ての $M_3$ 空間は $M_1$ 空間である。（(T) の真偽は主張しない。）

## L-0425 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0188', 'L-0272', 'L-0281', 'L-0423'] 証明: ledger/proofs/L-0425.md
仮定: ['Y は M_3 空間（空を許す）', '(2) では部分空間 cl_Y K_H(Y) が型 𝔅']
位相空間は `Type 0` のものとする。$K_H(Z)$ は [L-0188] の定義による。「空間 $Z$ が型 $\mathfrak B$」とは、高々可算個の空間 $W_j$ があり、各 $W_j$ が部分空間として距離化可能な閉集合の可算和（空集合を許す。$W_j$ に分離公理は課さない）で、$Z$ が $\prod_jW_j$ に位相埋め込みできることをいう。$Y$ を $M_3$ 空間（`SPEC.md` §2.6、空を許す）とし、$K:=\operatorname{cl}_YK_H(Y)$ に部分空間位相を入れる。このとき次が成り立つ。(1) 部分空間 $K$ の空でない開集合 $V$ は、どれも $M_1$ 空間でなく、型 $\mathfrak B$ でもない。(2) $K$ が型 $\mathfrak B$ ならば、$K_H(Y)=\emptyset$ であり、$Y$ は $M_1$ 空間である。

## L-0419 [非形式検証済み/未着手] deps=['L-0013', 'L-0025', 'L-0050'] 証明: ledger/proofs/L-0419.md
仮定: ['(X,τ) は M_3 空間', '各 C_i は閉集合の CP 族で、∪C_i は準基', 'T_m は閉集合の列']
$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とする。CP 族とは、任意の部分族の和の閉包が各元の閉包の和に等しい族をいう。$C_i$（$i\in\mathbb N=\{0,1,2,\dots\}$）を閉集合からなる CP 族で、$\bigcup_iC_i$ が次の意味の準基であるものとする：$x\in O\in\tau$ ならば、ある $i$ と $D\in C_i$ で $x\in\operatorname{int}D\subseteq D\subseteq O$。$T_m$（$m\in\mathbb N$）を閉集合とする。このとき $X$ 上の距離 $e$ で、$\tau\times\tau$ について連続で、次を満たすものがある。(i) 各 $i$ と各 $\mathcal D\subseteq C_i$ に対し $\bigcup\mathcal D$ は $e$ の位相で閉である。(ii) 各 $T_m$ は $e$ の位相で閉である。

## L-0422 [非形式検証済み/未着手] deps=['L-0419', 'L-0420', 'L-0025', 'L-0035', 'L-0100', 'L-0146'] 証明: ledger/proofs/L-0422.md
仮定: ['X は M_3 空間', 'pr_j (j≤N) は連続', '各 W_j は距離化可能な閉部分空間の可算和（閉であることを使う）']
$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6）、$N\ge 1$ とし、$pr_j:X\to W_j$（$1\le j\le N$）を連続写像とする。各 $W_j$ は、部分空間として距離化可能な閉集合 $Z_{j,k}$（$k\in\mathbb N$、空を許す）の和であるとする。このとき $X$ の位相 $\sigma\subseteq\tau$ と次のデータがある。(a) 全ての $pr_j$ は $\sigma$ について連続。(b) $\sigma$-閉集合からなる $\tau$-離散な族 $\mathfrak F_k$（$k\in\mathbb N$）で、$p\in O\in\sigma$ ならば、ある $F\in\bigcup_k\mathfrak F_k$ で $p\in F\subseteq O$。(c) $\tau$-離散な $\tau$-閉集合族の可算和 $\mathcal H$ と、全ての $\sigma$-閉集合 $F$ と $\sigma$-開集合 $V\supseteq F$ に対する $\tau$-開集合 $P(F,V)$ で、$F\subseteq P(F,V)\subseteq V$ を満たし、さらに全ての $\sigma$-閉集合 $F$、全ての $p\in X\setminus F$、$F$ を含む $\sigma$-開集合の全ての族 $\mathcal V'$ について次が成り立つもの：(α) $p\notin\bigcup_{V\in\mathcal V'}P(F,V)$ ならば、ある $H\in\mathcal H$ で $p\in H$ かつ $H\cap\bigcup_{V\in\mathcal V'}P(F,V)=\emptyset$。(β) 全ての $V\in\mathcal V'$ で $p\in P(F,V)$ ならば、ある $H\in\mathcal H$ で $p\in H$ かつ全ての $V\in\mathcal V'$ で $H\subseteq P(F,V)$。

## L-0421 [非形式検証済み/未着手] deps=['L-0013', 'L-0025'] 証明: ledger/proofs/L-0421.md
仮定: ['X は M_3 空間', 'F は閉集合、P は F を含む開集合の族', 'H_t は離散閉族', '(α)(β) が X∖F の全ての点と全ての部分族で成り立つ']
$X$ を $M_3$ 空間（`SPEC.md` §2.6）、$F\subseteq X$ を閉集合、$\mathcal P$ を $F$ を含む開集合の族、$\mathcal H_t$（$t\in\mathbb N=\{0,1,2,\dots\}$）を離散な閉集合族とし、$\mathcal H:=\bigcup_t\mathcal H_t$ とする。全ての $p\in X\setminus F$ と全ての $\mathcal P'\subseteq\mathcal P$ で次の (α)(β) が成り立つとする（空の $\mathcal P'$ では和は $\emptyset$、共通部分は $X$）。(α) $p\notin\bigcup\mathcal P'$ ならば、ある $H\in\mathcal H$ で $p\in H$、$H\cap\bigcup\mathcal P'=\emptyset$。(β) $p\in\bigcap\mathcal P'$ ならば、ある $H\in\mathcal H$ で $p\in H\subseteq\bigcap\mathcal P'$。このとき各 $P\in\mathcal P$ に開集合 $V_P$（$F\subseteq V_P\subseteq P$）を対応させて、全ての開集合 $G\supseteq F$ に対し族 $\{V_P\cap G\}_{P\in\mathcal P}$ が CP（任意の部分族の和の閉包が各元の閉包の和に等しい）になるようにできる。

## L-0356 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0188', 'L-0271', 'L-0281'] 証明: ledger/proofs/L-0356.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\\emptyset$ を許す）である。', '$F$ は $X$ の閉集合で、部分空間 $F$ は $M_1$ 空間である。']
空間 $Z$ に対し、$A_H(Z)$ と $K_H(Z)=Z\setminus A_H(Z)$ は [L-0188] の定義による。$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）、$F\subseteq X$ を閉集合で、部分空間 $F$ が $M_1$ 空間（`Proj.IsM1`）であるもの（$F=\emptyset$ を許す）とする。$K:=K_H(X)$、$\bar K:=\operatorname{cl}_XK$ とおき、部分空間位相を入れる。このとき次が成り立つ。
(0) $W\in\tau$ が $K\cap W\subseteq F$ を満たすならば、$K\cap W=\emptyset$。
(1) $K\cap F$ は空間 $K$ の閉集合で、$K$ での内部は空である。
(2) $\bar K\cap F$ は空間 $\bar K$ の閉集合で、$\bar K$ での内部は空である。
(3) とくに $A_H(X)=\emptyset$ ならば、$F$ の $X$ での内部は空である。
（$K_H(X)\neq\emptyset$ となる $M_3$ 空間が存在するかどうかは主張しない。）

## L-0357 [非形式検証済み/未着手] deps=['L-0188', 'L-0281', 'L-0356'] 証明: ledger/proofs/L-0357.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\\emptyset$ を許す）である。', '$\\mathcal F$ は $X$ の閉集合の局所有限族で、各元は部分空間として $M_1$、$K_H(X)\\subseteq\\bigcup\\mathcal F$ である。']
$K_H(X)=X\setminus A_H(X)$ は [L-0188] の定義による。$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とし、$X$ の閉集合の族 $\mathcal F$（濃度は任意、空族を許す）が次の 3 条件を満たすとする。(i) 各 $F\in\mathcal F$ について、部分空間 $F$ は $M_1$ 空間（`Proj.IsM1`）である。(ii) $\mathcal F$ は $X$ で局所有限である（各点に、$\mathcal F$ の有限個の元としか交わらない開近傍がある）。(iii) $K_H(X)\subseteq\bigcup\mathcal F$。このとき $X$ は $M_1$ 空間である。とくに、$M_3$ 空間 $X$ が有限個の閉集合の和 $X=F_0\cup\dots\cup F_m$ で、各部分空間 $F_i$ が $M_1$ ならば、$X$ は $M_1$ である。（可算個の閉 $M_1$ 部分空間の和の場合は主張しない。）

## L-0358 [非形式検証済み/未着手] deps=['L-0188', 'L-0281', 'L-0356'] 証明: ledger/proofs/L-0358.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\\emptyset$ を許す）である。', '各 $F_n$ は $X$ の閉集合で、部分空間として $M_1$ である（$F_n=\\emptyset$ を許す）。', '(1) では $K_H(X)\\subseteq\\bigcup_nF_n$、(2)(3) では $\\operatorname{cl}_XK_H(X)\\subseteq\\bigcup_nF_n$ である。(3) ではさらに $\\operatorname{cl}_XK_H(X)$ が Baire 空間である。']
$K_H(X)=X\setminus A_H(X)$ は [L-0188] の定義による。空間が第一類とは、それ自身の中で内部が空な閉集合の可算和であることをいい、Baire 空間とは、可算個の稠密開集合の共通部分が常に稠密であることをいう（空空間は Baire である）。$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）、$(F_n)_{n\in\mathbb N}$ を $X$ の閉集合の列で、各部分空間 $F_n$ が $M_1$ 空間（`Proj.IsM1`）であるものとする。$K:=K_H(X)$、$\bar K:=\operatorname{cl}_XK$ に部分空間位相を入れる。
(1) $K\subseteq\bigcup_nF_n$ ならば、$K$ は第一類空間である。さらに $X$ が $M_1$ でなければ $K\neq\emptyset$ である。
(2) $\bar K\subseteq\bigcup_nF_n$ ならば、$\bar K$ は第一類空間で、$\bar K$ の空でない開部分空間はどれも Baire 空間でない。
(3) $\bar K\subseteq\bigcup_nF_n$ で（たとえば $X=\bigcup_nF_n$ で）、$\bar K$ が Baire 空間ならば、$X$ は $M_1$ である。
（$X=\bigcup_nF_n$ だけから $X$ が $M_1$ であるとは主張しない。）

## L-0146 [非形式検証済み/形式検証済み] deps=['L-0002', 'L-0007', 'L-0025', 'L-0034', 'L-0107', 'L-0129'] 証明: ledger/proofs/L-0146.md
仮定: ['`(X, τ)` は任意の `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）である。']
任意の `M₃` 空間 `(X, τ)`（`SPEC.md` §2.6 / `Proj.IsM3`）は `M₂` 空間（`SPEC.md` §2.5：`T₃` 空間（`T₁` かつ正則）であり、`σ`-閉包保存（`σ`-CP）準基を持つ位相空間）である。したがって `(X, τ)` は、`[L-0129]`(1) の条件 (i)(ii) を満たす減少推移的開近傍割当列 `{V_n}_{n ∈ ℕ}`、および `[L-0107]`(1) による閉集合からなる `σ`-CP 準基 `𝒬 = ⋃_{n ∈ ℕ} 𝒬_n` を持つ。

## L-0005 [非形式検証済み/形式検証済み] deps=[] 証明: ledger/proofs/L-0005.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。', '$Y \\subseteq X$ は部分空間位相 $\\tau_Y = \\{U \\cap Y : U \\in \\tau\\}$ を備える任意の部分集合である。']
任意の位相空間 $(X, \tau)$ が $M_3$ 空間であり、$Y \subseteq X$ が任意の部分集合であるとき、部分空間 $(Y, \tau_Y)$（ここで $\tau_Y := \{U \cap Y : U \in \tau\}$）も $M_3$ 空間である。

## X-0122 行き止まり
空でない $M_3$ 空間は、内部が空で、部分空間として $M_1$ である閉集合の可算和にはならない。（これが真なら、閉 $M_1$ 部分空間の可算和である $M_3$ 空間が $M_1$ であることを、「各片と $K_H(X)$ の共通部分は $K_H(X)$ で内部が空」という情報と可算被覆だけから導けることになる。）
反例/理由: $X=\mathbb Q$（通常の位相）、$F_n=\{q_n\}$（$\mathbb Q$ の番号付け）。$X$ は空でない $M_3$ 空間で、各 $F_n$ は閉、部分空間として $M_1$（1 点空間）、内部が空であり、$X=\bigcup_nF_n$。したがって、局所有限族で使えた議論（内部が空な閉集合の有限和は内部が空。候補 L-0357）は、可算族にはそのまま広がらない。$\mathbb Q$ は $M_1$ なので、「閉 $M_1$ 部分空間の可算和である $M_3$ 空間は $M_1$」の反例ではない。この主張の真偽は未確認である。

