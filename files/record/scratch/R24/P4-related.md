## L-0029 [非形式検証済み/形式検証済み] deps=[] 証明: ledger/proofs/L-0029.md
仮定: ['$(X, \\tau)$ は $T_1$ 位相空間であり、条件 (i)(ii)(iii) を満たす対族列 $\\{\\mathcal{P}_n\\}_{n \\in \\mathbb{N}}$（各 $\\mathcal{P}_n \\subseteq \\tau \\times \\mathcal{P}(X)$）を持つ。']
$(X, \tau)$ を $T_1$ 位相空間とする。$(X, \tau)$ が $\sigma$-クッション対開基（$\sigma$-cushioned pair-base）、すなわち列 $\{\mathcal{P}_n\}_{n \in \mathbb{N}}$（各 $\mathcal{P}_n \subseteq \tau \times \mathcal{P}(X)$）であって次の3条件を満たすものを持つならば、$(X, \tau)$ は $M_3$ 空間（SPEC.md §2.6 / Proj.IsM3）である：(i) すべての $n \in \mathbb{N}$ と $(P_1, P_2) \in \mathcal{P}_n$ に対して $P_1 \in \tau$ かつ $P_1 \subseteq P_2$；(ii) 任意の $x \in X$ と任意の $U \in \tau$（$x \in U$）に対して、ある $n \in \mathbb{N}$ と $(P_1, P_2) \in \mathcal{P}_n$ が存在して $x \in P_1 \subseteq P_2 \subseteq U$；(iii) すべての $n \in \mathbb{N}$ と任意の部分族 $\mathcal{P}' \subseteq \mathcal{P}_n$ に対して、$\overline{\bigcup_{(P_1, P_2) \in \mathcal{P}'} P_1} \subseteq \bigcup_{(P_1, P_2) \in \mathcal{P}'} P_2$。

## L-0127 [非形式検証済み/形式検証済み] deps=['L-0029', 'L-0053', 'L-0107'] 証明: ledger/proofs/L-0127.md
仮定: ['(1) では $(X, \\tau)$ は任意の $M_2$ 空間、(2) では任意の $T_3$ 空間である。']
(1) 任意の $M_2$ 空間 $(X, \tau)$（`SPEC.md` §2.5：$T_3$ 空間かつ $\sigma$-閉包保存準基を持つ位相空間）は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3(X)`）である。(2) 任意の $T_3$ 空間 $(X, \tau)$（`SPEC.md` §2.1：$T_1$ かつ正則）について、次の 2 条件は同値である：(a) $(X, \tau)$ は $M_1$ 空間（`SPEC.md` §2.4 / `Proj.IsM1(X)`）である；(b) $(X, \tau)$ は、すべての元 $W \in \mathcal{W}$ が正則閉集合（すなわち $W = \overline{\operatorname{int}(W)}$）であるような $\sigma$-閉包保存（$\sigma$-CP）準基 $\mathcal{W} = \bigcup_{n \in \mathbb{N}} \mathcal{W}_n$ を持つ。(3) したがって ZFC において、正則閉集合からなる $\sigma$-CP 準基を持たない $M_2$ 空間が存在することと、$\exists (X, \tau),\ \mathrm{Proj.IsM2}(X) \land \neg\,\mathrm{Proj.IsM1}(X)$ が成り立つことは同値であり（そのような空間は (1) より特に $\mathrm{Proj.IsM3}(X) \land \neg\,\mathrm{Proj.IsM1}(X)$ を満たす）。

## L-0151 [非形式検証済み/未着手] deps=['L-0002', 'L-0054', 'L-0143', 'L-0146'] 証明: ledger/proofs/L-0151.md
仮定: ['`(X, τ)` は `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）であり、(1) では全点が CP 開近傍基を持ち（対偶では非 `M₁`）、(2) では第一可算（`Y ⊆ X` は任意部分集合）、(3) では高々可算閉集合 `E ⊆ X` に対し `X ∖ E` の全点が CP 開近傍基かつ `E` の各点が `σ`-CP 開近傍基を持つ。']
1. （全点 CP 開近傍基を持つ `M₃` 空間の `M₁` 性および非 `M₁` 空間における点障害の存在）：位相空間 `(X, τ)` において、点 `p ∈ X` の CP 開近傍基とは、開集合からなる閉包保存（CP）族 `𝒰(p) ⊆ τ` であって、(i) すべての `U ∈ 𝒰(p)` に対し `p ∈ U`、および (ii) 任意の開集合 `O ∈ τ`（`p ∈ O`）に対しある `U ∈ 𝒰(p)` が存在して `U ⊆ O` を満たすものをいう。もし `(X, τ)` が `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）であり、すべての点 `p ∈ X` が CP 開近傍基 `𝒰(p) ⊆ τ` を持つならば、`(X, τ)` は `M₁` 空間（`SPEC.md` §2.4 / `Proj.IsM1`）であり、かつ正則閉集合（`W = cl_X(int_X(W))`）からなる `σ`-CP 準基を持つ。対偶として、もし `M₃` 空間 `(X, τ)` が `M₁` 空間でないならば、`(X, τ)` は `M₂` 空間（`SPEC.md` §2.5）であって、しかも CP 開近傍基を持たない点 `p ∈ X` を少なくとも 1 つ含む。
2. （第一可算 `M₃ ⇒ M₁` 定理：`SPEC.md` §5 副目標 3）：すべての第一可算 `M₃` 空間 `(X, τ)` は `M₁` 空間（`Proj.IsM1`）である。さらに `(X, τ)` は正則閉集合からなる `σ`-CP 準基を持ち、任意の部分集合 `Y ⊆ X` に部分空間位相 `τ_Y := {U ∩ Y : U ∈ τ}` を入れた空間 `(Y, τ_Y)` も第一可算 `M₂` 空間かつ `M₁` 空間である。
3. （高々可算閉特異点を持つ `M₃` 空間の `M₁` 性）：点 `p ∈ X` の `σ`-CP 開近傍基とは、各 `𝒰_k(p) ⊆ τ`（`k ∈ ℕ`）が開集合の CP 族であるような列の和 `𝒰(p) = ⋃_{k ∈ ℕ} 𝒰_k(p)` であって、(i) すべての `U ∈ 𝒰(p)` に対し `p ∈ U`、および (ii) 任意の開集合 `O ∈ τ`（`p ∈ O`）に対しある `U ∈ 𝒰(p)` が存在して `U ⊆ O` を満たすものをいう。`(X, τ)` を `M₃` 空間、`E ⊆ X` を高々可算（空、有限、または可算無限）な閉集合とする。もし `X ∖ E` のすべての点 `x ∈ X ∖ E` が `X` において CP 開近傍基を持ち（とくに `X ∖ E` の全点で第一可算である場合を含む）、かつ各 `p ∈ E` が `X` において `σ`-CP 開近傍基を持つならば、`(X, τ)` は `M₁` 空間（`Proj.IsM1`）である。

## L-0265 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0179', 'L-0181', 'L-0184', 'L-0188', 'L-0189', 'L-0243', 'L-0246', 'L-0252', 'L-0263', 'L-0264'] 証明: ledger/proofs/L-0265.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\\emptyset$ を許す）である。', '(1) では $W\\in\\tau$、$W\\cap K_{\\mathrm{cl}}\\neq\\emptyset$。(2) では $A_H(X)=\\emptyset$。(3) では `¬Proj.IsM1(X)`。(4) では $K_{\\mathrm{cl}}\\neq\\emptyset$。']
位相空間が **$F_\sigma$-距離化可能**とは、その空間の閉集合の可算和 $\bigcup_{k\in\mathbb N}Y_k$ として表され、各 $Y_k$ が部分空間位相で距離化可能であることをいう（$Y_k=\emptyset$ を許す）。空間 $Z$ に対し、$A_H(Z)$、$K_H(Z)=Z\setminus A_H(Z)$、$C_{\mathrm{CP}}(Z)$ は `[L-0188]` の定義、残余核 $R_Z(Z)$ は `[L-0179]`（`[L-0189]`）の定義による。$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とし、$K_{\mathrm{cl}}:=\operatorname{cl}_X(K_H(X))$ とおく。
(1) $W\in\tau$ が $W\cap K_{\mathrm{cl}}\neq\emptyset$ を満たすならば、部分空間 $W\cap K_{\mathrm{cl}}$ は $F_\sigma$-距離化可能でない。
(2) $A_H(X)=\emptyset$ ならば、$X$ の空でない開部分空間はどれも $F_\sigma$-距離化可能でない。
(3) $X$ が $M_1$ 空間でないならば、$R_X(X)\neq\emptyset$ であり、$R_X(X)$ の任意の点の任意の開近傍 $W$ に対し、$W\cap K_{\mathrm{cl}}$ は $F_\sigma$-距離化可能でない。
(4) $K_{\mathrm{cl}}\neq\emptyset$ ならば、$F:=K_{\mathrm{cl}}$ に対して `[L-0243]` の条件 (1)–(3) を満たす族 $\{K_{k,\alpha}:k\in\mathbb N,\ \alpha\in I_k\}$ は存在しない。したがって、`[L-0246]`(1) の仮定と `[L-0252]`(2) の仮定を満たす空間は存在しない。

## L-0266 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0007', 'L-0024', 'L-0151', 'L-0182', 'L-0184', 'L-0188', 'L-0212', 'L-0226', 'L-0254', 'L-0257'] 証明: ledger/proofs/L-0266.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\\emptyset$ を許す）である。', '(1) では $O\\in\\tau$ で $K_H(X)\\cap O$ が $\\sigma$-離散である。(2) では $S$ が $\\sigma$-離散で $X\\setminus S\\subseteq A_H(X)$ である。(3) では $X$ が $M_1$ でなく、$A_H(X)$ が稠密で、$\\operatorname{int}_X(\\operatorname{cl}_X(K_H(X)))\\neq\\emptyset$ である。']
$\mathbb N=\{0,1,2,\dots\}$ とする。空間 $Z$ に対し、$A_H(Z)$、$K_H(Z)=Z\setminus A_H(Z)$、$C_{\mathrm{CP}}(Z)$ は `[L-0184]`・`[L-0188]` の定義による。部分集合 $S\subseteq Z$ が **$\sigma$-離散**とは、$S$ が高々可算個の集合 $L_n$ の和で、各 $L_n$ が部分空間位相で離散であることをいう（高々可算集合は $\sigma$-離散である）。$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とする。
(1) $O\in\tau$ で $K_H(X)\cap O$ が $\sigma$-離散ならば、$K_H(X)\cap O=\emptyset$、$O\subseteq C_{\mathrm{CP}}(X)$、かつ部分空間 $(O,\tau_O)$ は $M_1$ 空間である。
(2) $S\subseteq X$ が $\sigma$-離散で、$X\setminus S$ の全点が $A_H(X)$ に属する（たとえば $X\setminus S$ の全点で $X$ が第一可算である）ならば、`Proj.IsM1(X)` が成り立つ。$S$ が閉であることも、$S$ の点についての条件も仮定しない。
(3) $X$ が `¬Proj.IsM1(X)`、$\operatorname{cl}_X(A_H(X))=X$、$U:=\operatorname{int}_X(\operatorname{cl}_X(K_H(X)))\neq\emptyset$ を満たす（`[L-0212]`・`[L-0257]` の仮定）ならば、すべての空でない開集合 $O\subseteq U$ で $K_H(X)\cap O$ は $\sigma$-離散でなく、とくに非可算である。したがって、`[L-0257]` の分岐 (1)(2) の $W$ と分岐 (3) の $U$ のどれについても、その空でない開部分空間 $O$ で $K_H(O)$ が $\sigma$-離散になることはない。

## L-0276 [非形式検証済み/未着手] deps=['L-0188'] 証明: ledger/proofs/L-0276.md
仮定: ['$X$ は任意の位相空間、$p\\in X$ である。', '(ii) の族 $\\mathcal L$ の元は、全て空でない開集合である（この条件は外せない。空集合だけの族 $\\{\\emptyset\\}$ は (ii-1)(ii-2) を満たす）。']
位相空間 $X$ の部分集合族 $\mathcal W$ が単一 CP 族とは、任意の部分族 $\mathcal S\subseteq\mathcal W$ で $\operatorname{cl}\bigcup\mathcal S=\bigcup_{W\in\mathcal S}\operatorname{cl}W$ となることをいう。$X$ を任意の位相空間（分離公理は仮定しない）、$p\in X$ とし、$A_H(X)$ は `[L-0188]` の定義による（すなわち $p\in A_H(X)$ は、開集合の単一 CP 族 $\mathcal W$ で、全ての $W\in\mathcal W$ が $p\in\operatorname{cl}W$ を満たし、$p$ の任意の開近傍がある $W\in\mathcal W$ を含むものが存在することをいう）。このとき次の 2 条件は同値である。
(i) $p\in A_H(X)$。
(ii) $X$ の空でない開集合からなる族 $\mathcal L$ で、次の 2 条件を満たすものが存在する。(ii-1) $p$ の任意の開近傍 $O$ に対し、$L\subseteq O$ となる $L\in\mathcal L$ がある。(ii-2) 任意の $\mathcal L'\subseteq\mathcal L$ と、$x\neq p$ を満たす任意の $x\in\operatorname{cl}\bigcup\mathcal L'$ に対し、$x\in\operatorname{cl}L$ となる $L\in\mathcal L'$ がある。
（(ii) では、$p\in\operatorname{cl}L$ も、点 $p$ における閉包保存性も仮定していない。）

## L-0281 [非形式検証済み/未着手] deps=['L-0006', 'L-0151', 'L-0178', 'L-0179', 'L-0184', 'L-0188', 'L-0192', 'L-0280'] 証明: ledger/proofs/L-0281.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\\emptyset$ を許す）である。']
$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とし、$A_H(X)$、$K_H(X)=X\setminus A_H(X)$、$C_{\mathrm{CP}}(X)$ は `[L-0188]`、述語 $I_X(\cdot)$ は `[L-0178]`、残余核 $R_X(X)=X\setminus\bigcup\{W\in\tau:I_X(W)\}$ は `[L-0179]` の定義による。このとき次が成り立つ。
(1) この $X$ について、次の 3 条件は互いに同値である：`Proj.IsM1(X)`（`SPEC.md` §2.4）；$C_{\mathrm{CP}}(X)=X$；$K_H(X)=\emptyset$。
(2) $R_X(X)=\operatorname{cl}_X(K_H(X))$。
（(1) は、与えられた $M_3$ 空間について 3 条件の真偽が一致することを述べるだけで、全ての $M_3$ 空間でこれらが成り立つかどうかは主張しない。$M_1$ 空間は `[L-0006]` より $M_3$ 空間なので、(1) から、$M_1$ 空間の全ての点は単一 CP 開近傍基を持つ。）

## L-0285 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0188', 'L-0271', 'L-0277', 'L-0281'] 証明: ledger/proofs/L-0285.md
仮定: ['(1)(2) では $(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\\emptyset$ を許す）である。', '(1) では $s\\in K_H(X)$ である。', '(3) は仮定のない同値である。']
空間 $Z$ に対し、$A_H(Z)$ と $K_H(Z)=Z\setminus A_H(Z)$ は `[L-0188]` の定義による。部分集合には部分空間位相を入れる。$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とする。
(1) 各 $s\in K_H(X)$ に対し、$X$ の閉集合 $C$ で、$s\in C\subseteq K_H(X)$ かつ $A_H(C)=\emptyset$ となるものが存在する（$A_H(C)$ は部分空間 $C$ についてとる。$C$ は `[L-0005]` より空でない $M_3$ 空間である）。
(2) この $X$ について、次の 2 条件は同値である。(a) $X$ の全ての閉部分空間が $M_1$ 空間（`Proj.IsM1`）である。(b) $X$ の空でない全ての閉部分空間 $C$ で $A_H(C)\neq\emptyset$。
(3) 次の 2 命題は同値である（位相空間は `SPEC.md` §10 の通り `Type 0` に固定する）。(a) 全ての $M_3$ 空間は $M_1$ 空間である（`SPEC.md` §1 の肯定命題）。(b) 空でない全ての $M_3$ 空間 $Y$ で $A_H(Y)\neq\emptyset$。
（(2) と (3) は同値を述べるだけで、(a)、(b) のどれが成り立つかは主張しない。$K_H(X)\neq\emptyset$ となる $M_3$ 空間や、$A_H(Y)=\emptyset$ となる空でない $M_3$ 空間 $Y$ が存在するかどうかも主張しない。）

## L-0293 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0290', 'L-0291', 'L-0292'] 証明: ledger/proofs/L-0293.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間', '$O$ は開集合で $p\\in\\overline O\\setminus O$', '$p$ は部分空間 $\\partial O$ で CP 開近傍基を持つ']
$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）、$O\subseteq X$ を開集合、$\partial O:=\overline O\setminus O$、$p\in\partial O$ とする。性質 (P) at $(O,p)$ を次で定める：閉集合からなる閉包保存（CP）族 $\mathcal B$ で、$p$ の任意の開近傍 $U$ に対し $p\in B\subseteq U$ となる $B\in\mathcal B$ があり、全ての $B\in\mathcal B$ で $B=\overline{B\cap O}$ となるものが存在する。（$M_3$ 空間が性質 (P) を持つとは、全ての開集合 $O$ と全ての $p\in\overline O\setminus O$ で (P) at $(O,p)$ が成り立つことをいう。）このとき、部分空間 $\partial O$ において $p$ が CP 開近傍基（開集合の CP 族で、全ての元が $p$ を含み、$p$ の任意の開近傍がある元を含むもの）を持てば、(P) at $(O,p)$ が成り立つ。

## L-0294 [非形式検証済み/未着手] deps=['L-0005', 'L-0179', 'L-0184', 'L-0188', 'L-0265', 'L-0281', 'L-0293'] 証明: ledger/proofs/L-0294.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間', '$O$ は開集合で $p\\in\\overline O\\setminus O$', '$(O,p)$ で (P) が成り立たない']
$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）、$O\subseteq X$ を開集合、$M:=\partial O=\overline O\setminus O$（部分空間位相）、$p\in M$ とする。(P) at $(O,p)$ を次で定める：閉集合からなる閉包保存（CP）族 $\mathcal B$ で、$p$ の任意の開近傍 $U$ に対し $p\in B\subseteq U$ となる $B\in\mathcal B$ があり、全ての $B\in\mathcal B$ で $B=\overline{B\cap O}$ となるものが存在する。$(O,p)$ で (P) が成り立たないならば、次が全て成り立つ。(a) $M$ は $M_1$ でない $M_3$ 空間である。(b) $p$ は $M$ で CP 開近傍基を持たない。(c) $p\in R_M(M)$（残余核、[L-0179]）。(d) $p$ の $M$ での任意の開近傍 $W$ に対し、部分空間 $W\cap\mathrm{cl}_MK_H(M)$ は $F_\sigma$-距離化可能（部分空間として距離化可能な閉集合の可算和、[L-0265]）でない。ここで $K_H(M)=M\setminus A_H(M)$ は [L-0188] の定義による。特に、性質 (P) を持たない $M_3$ 空間があれば、$M_1$ でない $M_3$ 空間がある。（そのような空間の存在は主張しない。）

## L-0299 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0188', 'L-0254'] 証明: ledger/proofs/L-0299.md
仮定: ['$O$ は $X$ の開集合、$p\\in\\operatorname{cl}O\\setminus O$。', '(1) では $X$ は正則空間で $p\\in A_H(\\operatorname{cl}O)$。', '(2) では $X$ は $M_3$ 空間で $O\\subseteq A_H(X)$。']
【定義】部分集合族が CP とは、任意の部分族 $\mathcal S$ で $\operatorname{cl}\bigcup\mathcal S=\bigcup_{S\in\mathcal S}\operatorname{cl}S$ となることをいう。$A_H(\cdot)$ は `[L-0188]` の定義とする。開集合 $O$ と点 $p\in\operatorname{cl}O\setminus O$ について「$(O,p)$ で (P) が成り立つ」とは、閉集合からなる CP 族 $\mathcal B$ で、$p$ の任意の開近傍 $U$ に対し $p\in B\subseteq U$ となる $B\in\mathcal B$ があり、全ての $B\in\mathcal B$ が $B=\operatorname{cl}(B\cap O)$ を満たすものが存在することをいう。$Z:=\operatorname{cl}O$（部分空間）とする。【主張】(1) $X$ が正則空間で $p\in A_H(Z)$ ならば、$(O,p)$ で (P) が成り立つ。(2) $X$ が $M_3$ 空間（`SPEC.md` §2.6）で $O\subseteq A_H(X)$ ならば、$(O,p)$ で (P) が成り立つことと $p\in A_H(Z)$ は同値である。また、このとき $(O,p)$ の (P) から $p\in A_H(X)$ が従う。

## X-0044 行き止まり
任意の距離空間を閉接着して得られる可算反復接着空間の帰納的極限 $X = \varinjlim_{k \in \mathbb{N}} X_k$（$M_1$ 空間 $X_0$ を起点とし非可分・非 $0$ 次元・非局所コンパクト距離空間の接着を含む）、閉埋め込みで結ばれた距離空間列の可算帰納的極限 $\varinjlim Y_k$（$\mathbb{R}^\infty, \mathbb{P}^\infty, \ell_2^\infty, \ell_2(\kappa)^\infty$ 等）、または任意の濃度のセルを持つ CW 複体 $K = \varinjlim K^{(k)}$ の中に、`Proj.IsM3(X) ∧ ¬Proj.IsM1(X)` を満たす反例空間が存在する。
反例/理由: 反例は存在しない（これらの空間はいずれも ZFC において常に `Proj.IsM3` かつ `Proj.IsM1` を満たす）。

## X-0057 行き止まり
全点 CP 開近傍基を持つ `M₂` 空間（とくに第一可算 `M₂` 空間）、第一可算 `M₁` 空間の部分空間、またはコンパクト `M₃` 空間の中に、`Proj.IsM3(X) ∧ ¬ Proj.IsM1(X)` を満たす反例空間が存在する。
反例/理由: 反例は存在しない（全点 CP 開近傍基を持つすべての `M₂` 空間・第一可算 `M₂` 空間・第一可算 `M₁` 空間の任意部分空間はすべて `Proj.IsM1 ∧ Proj.IsM3` であり、任意のコンパクト `M₃` 空間は可算閉ネットワークと正規性から第一可算となり `[L-0129]` の確認なしには直ちには `M₂` でないが、とくにコンパクト `M₂` 空間は第一可算かつ `M₁` となるため、`M₂ ∧ ¬ M₁` 反例は必ず非コンパクトかつ非第一可算である）。

## X-0070 行き止まり
局所コンパクト `M₃` 空間（およびその完全像）や `k_ω` な `M₃` 空間（およびその閉連続全射像）のクラスの中に、`Proj.IsM3 ∧ ¬Proj.IsM1` を満たす反例が存在する。
反例/理由: 反例は存在しない（局所コンパクト `M₃` 空間およびその完全像は距離化可能かつ `Proj.IsM1` であり、`k_ω` な `M₃` 空間およびその閉連続全射像は `[L-0135]` 型帰納的極限と同相となり常に `Proj.IsM1` を満たす）。

