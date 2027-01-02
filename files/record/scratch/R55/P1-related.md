## L-0151 [非形式検証済み/未着手] deps=['L-0002', 'L-0054', 'L-0143', 'L-0146'] 証明: ledger/proofs/L-0151.md
仮定: ['`(X, τ)` は `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）であり、(1) では全点が CP 開近傍基を持ち（対偶では非 `M₁`）、(2) では第一可算（`Y ⊆ X` は任意部分集合）、(3) では高々可算閉集合 `E ⊆ X` に対し `X ∖ E` の全点が CP 開近傍基かつ `E` の各点が `σ`-CP 開近傍基を持つ。']
1. （全点 CP 開近傍基を持つ `M₃` 空間の `M₁` 性および非 `M₁` 空間における点障害の存在）：位相空間 `(X, τ)` において、点 `p ∈ X` の CP 開近傍基とは、開集合からなる閉包保存（CP）族 `𝒰(p) ⊆ τ` であって、(i) すべての `U ∈ 𝒰(p)` に対し `p ∈ U`、および (ii) 任意の開集合 `O ∈ τ`（`p ∈ O`）に対しある `U ∈ 𝒰(p)` が存在して `U ⊆ O` を満たすものをいう。もし `(X, τ)` が `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）であり、すべての点 `p ∈ X` が CP 開近傍基 `𝒰(p) ⊆ τ` を持つならば、`(X, τ)` は `M₁` 空間（`SPEC.md` §2.4 / `Proj.IsM1`）であり、かつ正則閉集合（`W = cl_X(int_X(W))`）からなる `σ`-CP 準基を持つ。対偶として、もし `M₃` 空間 `(X, τ)` が `M₁` 空間でないならば、`(X, τ)` は `M₂` 空間（`SPEC.md` §2.5）であって、しかも CP 開近傍基を持たない点 `p ∈ X` を少なくとも 1 つ含む。
2. （第一可算 `M₃ ⇒ M₁` 定理：`SPEC.md` §5 副目標 3）：すべての第一可算 `M₃` 空間 `(X, τ)` は `M₁` 空間（`Proj.IsM1`）である。さらに `(X, τ)` は正則閉集合からなる `σ`-CP 準基を持ち、任意の部分集合 `Y ⊆ X` に部分空間位相 `τ_Y := {U ∩ Y : U ∈ τ}` を入れた空間 `(Y, τ_Y)` も第一可算 `M₂` 空間かつ `M₁` 空間である。
3. （高々可算閉特異点を持つ `M₃` 空間の `M₁` 性）：点 `p ∈ X` の `σ`-CP 開近傍基とは、各 `𝒰_k(p) ⊆ τ`（`k ∈ ℕ`）が開集合の CP 族であるような列の和 `𝒰(p) = ⋃_{k ∈ ℕ} 𝒰_k(p)` であって、(i) すべての `U ∈ 𝒰(p)` に対し `p ∈ U`、および (ii) 任意の開集合 `O ∈ τ`（`p ∈ O`）に対しある `U ∈ 𝒰(p)` が存在して `U ⊆ O` を満たすものをいう。`(X, τ)` を `M₃` 空間、`E ⊆ X` を高々可算（空、有限、または可算無限）な閉集合とする。もし `X ∖ E` のすべての点 `x ∈ X ∖ E` が `X` において CP 開近傍基を持ち（とくに `X ∖ E` の全点で第一可算である場合を含む）、かつ各 `p ∈ E` が `X` において `σ`-CP 開近傍基を持つならば、`(X, τ)` は `M₁` 空間（`Proj.IsM1`）である。

## L-0294 [非形式検証済み/未着手] deps=['L-0005', 'L-0179', 'L-0184', 'L-0188', 'L-0265', 'L-0281', 'L-0293'] 証明: ledger/proofs/L-0294.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間', '$O$ は開集合で $p\\in\\overline O\\setminus O$', '$(O,p)$ で (P) が成り立たない']
$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）、$O\subseteq X$ を開集合、$M:=\partial O=\overline O\setminus O$（部分空間位相）、$p\in M$ とする。(P) at $(O,p)$ を次で定める：閉集合からなる閉包保存（CP）族 $\mathcal B$ で、$p$ の任意の開近傍 $U$ に対し $p\in B\subseteq U$ となる $B\in\mathcal B$ があり、全ての $B\in\mathcal B$ で $B=\overline{B\cap O}$ となるものが存在する。$(O,p)$ で (P) が成り立たないならば、次が全て成り立つ。(a) $M$ は $M_1$ でない $M_3$ 空間である。(b) $p$ は $M$ で CP 開近傍基を持たない。(c) $p\in R_M(M)$（残余核、[L-0179]）。(d) $p$ の $M$ での任意の開近傍 $W$ に対し、部分空間 $W\cap\mathrm{cl}_MK_H(M)$ は $F_\sigma$-距離化可能（部分空間として距離化可能な閉集合の可算和、[L-0265]）でない。ここで $K_H(M)=M\setminus A_H(M)$ は [L-0188] の定義による。特に、性質 (P) を持たない $M_3$ 空間があれば、$M_1$ でない $M_3$ 空間がある。（そのような空間の存在は主張しない。）

## L-0296 [非形式検証済み/未着手] deps=['L-0188', 'L-0254', 'L-0281', 'L-0295'] 証明: ledger/proofs/L-0296.md
仮定: ['$X$ は $M_3$ 空間（$X=\\emptyset$ を許す）。', '(1) では $K_H(X)$ が疎、(2) では $E$ が疎。', 'それぞれの開集合 $O$ と、対応する閉包の全ての点 $p$ で (P) が成り立つ。']
【定義】部分集合族が CP とは、任意の部分族 $\mathcal S$ で $\operatorname{cl}\bigcup\mathcal S=\bigcup_{S\in\mathcal S}\operatorname{cl}S$ となることをいう。$A_H(X)$ は `[L-0188]` の定義、$K_H(X):=X\setminus A_H(X)$ とする。開集合 $O$ と点 $p\in\operatorname{cl}O\setminus O$ について「$(O,p)$ で (P) が成り立つ」とは、閉集合からなる CP 族 $\mathcal B$ で、$p$ の任意の開近傍 $U$ に対し $p\in B\subseteq U$ となる $B\in\mathcal B$ があり、全ての $B\in\mathcal B$ が $B=\operatorname{cl}(B\cap O)$ を満たすものが存在することをいう。【主張】$X$ を $M_3$ 空間（`SPEC.md` §2.6）とする。(1) $K_H(X)$ が疎（$\operatorname{int}\operatorname{cl}K_H(X)=\emptyset$）で、$O:=X\setminus\operatorname{cl}K_H(X)$ と全ての $p\in\operatorname{cl}K_H(X)$ について $(O,p)$ で (P) が成り立つならば、$X$ は $M_1$ 空間である。(2) $E$ を CP 開近傍基（開集合の CP 族で、全元が点を含み、点の任意の開近傍がその元を含むもの）を持たない点の全体とする。$E$ が疎で、$O:=X\setminus\operatorname{cl}E$ と全ての $p\in\operatorname{cl}E$ について $(O,p)$ で (P) が成り立つならば、$X$ は $M_1$ 空間である。

## L-0297 [非形式検証済み/形式検証済み] deps=[] 証明: ledger/proofs/L-0297.md
仮定: ['$X$ は性質 (P) を持つ正則空間。', '$Y$ は $X$ の開集合、または $X$ の正則閉集合。']
【定義】部分集合族が CP とは、任意の部分族 $\mathcal S$ で $\operatorname{cl}\bigcup\mathcal S=\bigcup_{S\in\mathcal S}\operatorname{cl}S$ となることをいう。位相空間 $X$ が性質 (P) を持つとは、全ての開集合 $O$ と全ての点 $p\in\operatorname{cl}O\setminus O$ に対し、閉集合からなる CP 族 $\mathcal B$ で、$p$ の任意の開近傍 $U$ に対し $p\in B\subseteq U$ となる $B\in\mathcal B$ があり、全ての $B\in\mathcal B$ が $B=\operatorname{cl}(B\cap O)$ を満たすものが存在することをいう。【主張】$X$ を (P) を持つ正則空間とする。$Y\subseteq X$ が開部分空間、または正則閉部分空間（ある開集合 $W$ で $Y=\operatorname{cl}W$）ならば、部分空間 $Y$ も (P) を持つ。

## L-0298 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0188', 'L-0281', 'L-0295', 'L-0297'] 証明: ledger/proofs/L-0298.md
仮定: ['仮定のない同値である。']
【定義】部分集合族が CP とは、任意の部分族 $\mathcal S$ で $\operatorname{cl}\bigcup\mathcal S=\bigcup_{S\in\mathcal S}\operatorname{cl}S$ となることをいう。$A_H(X)$ は `[L-0188]` の定義、$K_H(X):=X\setminus A_H(X)$ とする。位相空間 $X$ が性質 (P) を持つとは、全ての開集合 $O$ と全ての点 $p\in\operatorname{cl}O\setminus O$ に対し、閉集合からなる CP 族 $\mathcal B$ で、$p$ の任意の開近傍 $U$ に対し $p\in B\subseteq U$ となる $B\in\mathcal B$ があり、全ての $B\in\mathcal B$ が $B=\operatorname{cl}(B\cap O)$ を満たすものが存在することをいう。位相空間は `Type 0` のものとする。【主張】次の (a)、(b) は同値である。(a) (P) を持つ全ての $M_3$ 空間は $M_1$ 空間である。(b) (P) を持つ空でない全ての $M_3$ 空間 $Y$ で $\operatorname{int}A_H(Y)\neq\emptyset$。さらに、(a) の反例が存在するならば、(P) を持ち $K_H(Y)$ が $Y$ で稠密な空でない $M_3$ 空間 $Y$ が存在する。（(a)、(b) のどちらが成り立つかは主張しない。）

## L-0370 [非形式検証済み/未着手] deps=['L-0320'] 証明: ledger/proofs/L-0370.md
仮定: ['位相空間は `Type 0`。', '(1) と (2) は仮定のない同値である。', '(3) だけで (H15)「(P) を持つ $M_3$ 空間は全て $M_1$ 空間である」を仮定する。(H15) は台帳の補題ではない。出典：[文献: Mizokami–Shimane 2000, Topology Appl. 105, Thm 15][要確認]。原論文は未読（literature/requests/Q-0027.md、Q-0029.md の二次資料による）。']
位相空間は `Type 0` のものとする。CP とは閉包保存（任意の部分族の和の閉包が各元の閉包の和に等しい）をいう。開集合 $O$ と点 $p\in\operatorname{cl}O\setminus O$ について「$(O,p)$ で (P) が成り立つ」とは、閉集合からなる CP 族 $\mathcal B$ で、$p$ の任意の開近傍 $U$ に対し $p\in B\subseteq U$ となる $B\in\mathcal B$ があり、全ての $B\in\mathcal B$ が $B=\operatorname{cl}(B\cap O)$ を満たすものが存在することをいう。空間 $X$ が (P) を持つとは、全ての開集合 $O\subseteq X$ と全ての $p\in\operatorname{cl}O\setminus O$ で $(O,p)$ の (P) が成り立つことをいう。次の 4 命題を考える。
($\Phi$) 全ての $M_3$ 空間は $M_1$ 空間である（`SPEC.md` §1 の肯定命題）。
($\Psi$) 孤立点の全体が稠密な $M_3$ 空間は全て $M_1$ 空間である。
($\Pi$) 全ての $M_3$ 空間は (P) を持つ。
(H15) (P) を持つ $M_3$ 空間は全て $M_1$ 空間である。
このとき次が成り立つ。
(1) $\Psi\iff\Pi$（(H15) は使わない）。
(2) $\Phi\iff(\Psi\text{ かつ (H15)})$。
(3) (H15) を仮定すれば、$\Phi\iff\Psi$。
（4 命題の真偽は主張しない。）

## L-0390 [非形式検証済み/形式検証済み] deps=['L-0007'] 証明: ledger/proofs/L-0390.md
仮定: ['X は M_3 空間、G は L-0007 の写像', 'H_i は閉で H_i ⊆ U_i ∩ G(F_i,n_i)', '各 n で添字付き族 {U_i : n_i = n} は局所有限']
$X$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）とし、$G$ を [L-0007] の写像（閉集合 $F$ と $n\in\mathbb N$ に開集合 $G(F,n)$ を対応させる）とする。添字集合 $I$（空を許す）の各 $i$ に、$n_i\in\mathbb N$、閉集合 $F_i$、開集合 $U_i$、閉集合 $H_i\subseteq U_i\cap G(F_i,n_i)$ があり、各 $n\in\mathbb N$ で添字付き族 $\{U_i:n_i=n\}$ は局所有限とする。このとき、任意の閉集合 $K\subseteq X$ と任意の $J\subseteq\{i\in I:F_i\subseteq K\}$ に対し、$K\cup\bigcup_{i\in J}H_i$ は閉集合である。

## L-0391 [非形式検証済み/形式検証済み] deps=['L-0013'] 証明: ledger/proofs/L-0391.md
仮定: ['X は M_3 空間', 'M は閉集合（空、X を許す）']
$X$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、開集合系 $\tau$）、$M\subseteq X$ を閉集合とする。写像 $T:\tau\to\tau$ で、全ての $O,O'\in\tau$ に対して次を満たすものがある。(a) $T(O)\subseteq O$。(b) $T(O)\cap M=O\cap M$。(c) $\operatorname{cl}T(O)\setminus M\subseteq O$。(d) $O\subseteq O'$ なら $T(O)\subseteq T(O')$。

## L-0392 [非形式検証済み/形式検証済み] deps=['L-0007', 'L-0013', 'L-0024', 'L-0050', 'L-0270', 'L-0390'] 証明: ledger/proofs/L-0392.md
仮定: ['X は M_3 空間', 'M は閉集合（空、X を許す）', 'B は閉集合の CP 族']
CP 族とは、任意の部分族の和の閉包が各元の閉包の和に等しい族をいう。$X$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）、$M\subseteq X$ を閉集合、$\mathcal B$ を $X$ の閉集合からなる CP 族（空族を許す）とする。このとき各 $B\in\mathcal B$ に閉集合の族 $\mathcal W(B)$ が対応して、次が成り立つ。(i) $\bigcup_{B\in\mathcal B}\mathcal W(B)$ は CP。(ii) 全ての $W\in\mathcal W(B)$ で $B\subseteq W$、$W\cap M=B\cap M$、$B\setminus M\subseteq\operatorname{int}W$。(iii) 開集合 $U\subseteq X\setminus M$ が $B\setminus M$ を含むならば、$W\setminus M\subseteq U$ となる $W\in\mathcal W(B)$ がある。(iv) 各 $B\in\mathcal B$ で $\mathcal W(B)\ne\emptyset$、$\{W\setminus M:W\in\mathcal W(B)\}$ は部分空間 $X\setminus M$ における $B\setminus M$ の閉近傍基であり、$\{W\cap M:W\in\mathcal W(B)\}=\{B\cap M\}$。

## L-0393 [非形式検証済み/形式検証済み] deps=['L-0007', 'L-0013', 'L-0024', 'L-0186', 'L-0390', 'L-0392'] 証明: ledger/proofs/L-0393.md
仮定: ['X は (P) を持つ M_3 空間', 'M は閉集合で X∖M は X で稠密', 'B は M の閉部分集合の CP 族']
CP 族とは、任意の部分族の和の閉包が各元の閉包の和に等しい族をいう。空間が性質 (P) を持つとは、全ての開集合 $O$ と全ての $p\in\operatorname{cl}O\setminus O$ に対し、閉集合からなる CP 族 $\mathcal B_0$ で、$p$ の任意の開近傍 $U$ に対し $p\in B\subseteq U$ となる $B\in\mathcal B_0$ があり、全ての $B\in\mathcal B_0$ が $B=\operatorname{cl}(B\cap O)$ を満たすものがあることをいう。$X$ を (P) を持つ $M_3$ 空間（`SPEC.md` §2.6）、$M\subseteq X$ を閉集合で $X\setminus M$ が稠密なもの、$\mathcal B$ を $M$ の閉部分集合からなる CP 族とする。このとき各 $B\in\mathcal B$ に $X$ の閉集合の族 $\mathcal W(B)$ が対応して、次が成り立つ。(i) $\bigcup_{B}\mathcal W(B)$ は CP。(ii) 全ての $W\in\mathcal W(B)$ で $B\subseteq W$ かつ $\operatorname{cl}(\operatorname{int}W)\cap M=W\cap M$。(iii) $B$ を含む任意の開集合 $U$ に対し、$W\subseteq U$ となる $W\in\mathcal W(B)$ がある。

## L-0394 [非形式検証済み/形式検証済み] deps=['L-0393'] 証明: ledger/proofs/L-0394.md
仮定: ['X は (P) を持つ M_3 空間', 'M は閉集合で X∖M は稠密', 'B は X の閉集合の CP 族']
CP 族とは、任意の部分族の和の閉包が各元の閉包の和に等しい族をいう。性質 (P) は [L-0370] の定義（全ての開集合 $O$ と $p\in\operatorname{cl}O\setminus O$ に対し、閉集合の CP 族 $\mathcal B_0$ で、$p$ の任意の開近傍 $U$ に $p\in B\subseteq U$ となる元があり、全ての元が $B=\operatorname{cl}(B\cap O)$ を満たすものがある）とする。$X$ を (P) を持つ $M_3$ 空間、$M\subseteq X$ を閉集合で $X\setminus M$ が稠密なもの、$\mathcal B$ を $X$ の閉集合の CP 族とする。このとき各 $B\in\mathcal B$ に閉集合の族 $\mathcal W(B)$ が対応して、(i) $\bigcup_B\mathcal W(B)$ は CP、(ii) 全ての $W\in\mathcal W(B)$ で $B\subseteq W$ かつ $\operatorname{cl}(\operatorname{int}W)\cap M=W\cap M$、(iii) $B$ を含む任意の開集合 $U$ に対し $W\subseteq U$ となる $W\in\mathcal W(B)$ がある。

## L-0395 [非形式検証済み/形式検証済み] deps=['L-0002', 'L-0005', 'L-0297', 'L-0391', 'L-0394'] 証明: ledger/proofs/L-0395.md
仮定: ['X は (P) を持つ M_3 空間', 'X_1 ⊆ M はともに閉', 'M∖X_1 ⊆ cl(X∖M)', 'B は閉集合の CP 族']
CP 族とは、任意の部分族の和の閉包が各元の閉包の和に等しい族をいう。性質 (P) は [L-0370] の定義（全ての開集合 $O$ と $p\in\operatorname{cl}O\setminus O$ に対し、閉集合の CP 族 $\mathcal B_0$ で、$p$ の任意の開近傍 $U$ に $p\in B\subseteq U$ となる元があり、全ての元が $B=\operatorname{cl}(B\cap O)$ を満たすものがある）とする。$X$ を (P) を持つ $M_3$ 空間、$X_1\subseteq M$ をともに閉集合（$X_1=\emptyset$ を許す）で $M\setminus X_1\subseteq\operatorname{cl}(X\setminus M)$ なるもの、$\mathcal B$ を閉集合の CP 族とする。このとき各 $B\in\mathcal B$ に閉集合の族 $\mathcal W(B)$ が対応して、(i) $\bigcup_B\mathcal W(B)$ は CP、(ii) 全ての $W\in\mathcal W(B)$ で $B\subseteq W$、$W\cap X_1=B\cap X_1$、$\operatorname{cl}(\operatorname{int}W)\cap(M\setminus X_1)=W\cap(M\setminus X_1)$、(iii) $B\setminus X_1$ を含む任意の開集合 $O$ に対し $W\setminus X_1\subseteq O$ となる $W\in\mathcal W(B)$ がある。

## L-0396 [非形式検証済み/形式検証済み] deps=['L-0391', 'L-0392', 'L-0395'] 証明: ledger/proofs/L-0396.md
仮定: ['X は (P) を持つ M_3 空間', '{X(n)} は分割で、各 X_{≤n} は閉、X(n) ⊆ cl(X∖X_{≤n})', 'B は閉集合の CP 族']
CP 族とは、任意の部分族の和の閉包が各元の閉包の和に等しい族をいう。性質 (P) は [L-0370] の定義（全ての開集合 $O$ と $p\in\operatorname{cl}O\setminus O$ に対し、閉集合の CP 族 $\mathcal B_0$ で、$p$ の任意の開近傍 $U$ に $p\in B\subseteq U$ となる元があり、全ての元が $B=\operatorname{cl}(B\cap O)$ を満たすものがある）とする。$X$ を (P) を持つ $M_3$ 空間、$\{X(n)\}_{n\ge1}$ を $X$ の分割（空の項を許す）で、各 $n\ge1$ で $X_{\le n}:=\bigcup_{t\le n}X(t)$ は閉、$X(n)\subseteq\operatorname{cl}(X\setminus X_{\le n})$ なるものとする。$\mathcal B$ を閉集合の CP 族とする。このとき各 $B\in\mathcal B$ に族 $\mathcal W(B)$ が対応して、次が成り立つ。(i) $\bigcup_B\mathcal W(B)$ の元は全て正則閉集合（$W=\operatorname{cl}\operatorname{int}W$）で、この族は CP。(ii) 全ての $W\in\mathcal W(B)$ で $B\subseteq\operatorname{int}W$。(iii) $B$ を含む任意の開集合 $U$ に対し $W\subseteq U$ となる $W\in\mathcal W(B)$ がある。

## L-0397 [非形式検証済み/形式検証済み] deps=['L-0005', 'L-0007', 'L-0009', 'L-0013', 'L-0024', 'L-0033', 'L-0035', 'L-0050', 'L-0186', 'L-0270', 'L-0297', 'L-0390', 'L-0391', 'L-0393', 'L-0396'] 証明: ledger/proofs/L-0397.md
仮定: ['X は (P) を持つ M_3 空間']
CP 族とは、任意の部分族の和の閉包が各元の閉包の和に等しい族をいう。性質 (P) は [L-0370] の定義（全ての開集合 $O$ と $p\in\operatorname{cl}O\setminus O$ に対し、閉集合の CP 族 $\mathcal B_0$ で、$p$ の任意の開近傍 $U$ に $p\in B\subseteq U$ となる元があり、全ての元が $B=\operatorname{cl}(B\cap O)$ を満たすものがある）とする。$X$ を (P) を持つ $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）とする。このとき次が成り立つ。(a) 全ての閉集合 $M\subseteq X$ は、正則閉集合からなる CP 族 $\mathcal Q$ で、全ての $Q\in\mathcal Q$ が $M\subseteq\operatorname{int}Q$ を満たし、$M$ を含む任意の開集合がある $Q\in\mathcal Q$ を含むものを持つ。(b) 全ての閉集合 $M$ は CP 外開基（開集合の CP 族で、全ての元が $M$ を含み、$M$ を含む任意の開集合がある元を含むもの）を持つ。(c) $X$ は $M_1$ 空間（`Proj.IsM1`）である。

## L-0427 [非形式検証済み/形式検証済み] deps=['L-0002', 'L-0005', 'L-0025', 'L-0026', 'L-0035', 'L-0188'] 証明: ledger/proofs/L-0427.md
仮定: ['$(X, \\tau)$ は `Type 0` の $M_3$ 空間である（$X = \\emptyset$ を許す）。', '(1) では $(X, \\tau)$ は (W) 型の開いた magnetic 基 $\\{\\mathcal{B}_x\\}_{x \\in X}$ を持つ。', '(2) では $(X, \\tau)$ は (S) 型の開いた magnetic 基 $\\{\\mathcal{B}_x\\}_{x \\in X}$ を持つ。']
位相空間 $(X, \tau)$ が (W) 型の開いた magnetic 基 $\{\mathcal{B}_x\}_{x \in X}$ を持つとは、各 $x \in X$ に対し $\mathcal{B}_x \subseteq \tau$ が存在して、(B1) $\forall x \in X,\ \forall B \in \mathcal{B}_x,\ x \in B \land B \in \tau$、(B2) $\forall x \in X,\ \forall V \in \tau,\ (x \in V \implies \exists B \in \mathcal{B}_x,\ x \in B \subseteq V)$、および (W) $\forall x, y \in X,\ \forall B_x \in \mathcal{B}_x,\ \forall B_y \in \mathcal{B}_y,\ (B_x \cap B_y \neq \emptyset \implies x \in \operatorname{cl}_X(B_y) \lor y \in \operatorname{cl}_X(B_x))$ を満たすことをいい、(S) 型は (W) の帰結を $x \in B_y \lor y \in B_x$ に強めた条件とする。$C_{\mathrm{CP}}(X)$ は `[L-0188]` の定義（単一 CP 開近傍基を持つ点の全体）とする。このとき次が成り立つ。(1) $(X, \tau)$ が `Type 0` の $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`；$X = \emptyset$ を許す）であり (W) 型の開いた magnetic 基 $\{\mathcal{B}_x\}_{x \in X}$ を持つならば、各 $\mathcal{B}_x$ 自体が $x$ の単一 CP 開近傍基であり（したがって $C_{\mathrm{CP}}(X) = X$）、かつ $(X, \tau)$ は $M_1$ 空間（`SPEC.md` §2.4 / `Proj.IsM1`）である。(2) $(X, \tau)$ が `Type 0` の $M_3$ 空間であり (S) 型の開いた magnetic 基 $\{\mathcal{B}_x\}_{x \in X}$ を持つならば、$C_{\mathrm{CP}}(X) = X$ かつ `Proj.IsM1(X)` であり、さらに任意の部分空間 $(Y, \tau_Y)$ について `Proj.IsM1(Y)` が成り立つ。

## L-0434 [非形式検証済み/形式検証済み] deps=['L-0007', 'L-0013', 'L-0024', 'L-0050'] 証明: ledger/proofs/L-0434.md
仮定: ['Z は Type 0 の M_3 空間', 'Z の全ての閉集合は Z で CP 外開基を持つ（性質 (E)）', 'B は Z の閉集合の CP 族で、各 α に B_α ∈ B と開集合 H_α ⊇ B_α がある']
位相空間は `Type 0` とする。CP（閉包保存）：添字付き族 $\{A_i\}_{i\in I}$ が全ての $J\subseteq I$ で $\operatorname{cl}\bigcup_JA_i=\bigcup_J\operatorname{cl}A_i$ を満たすこと（集合族では、任意の部分族で同じ等式）。空間 $Z$ の閉集合 $H$ の CP 外開基とは、開集合の CP 族で、全ての元が $H$ を含み、$H$ を含む任意の開集合がある元を含むもの。$Z$ が (E) を持つとは、$Z$ の全ての閉集合が $Z$ で CP 外開基を持つことをいう。
主張：$Z$ を (E) を持つ $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）、$\mathcal B$ を $Z$ の閉集合の CP 族、$A$ を任意の添字集合とし、各 $\alpha\in A$ に $B_\alpha\in\mathcal B$（重複を許す）と開集合 $H_\alpha\supseteq B_\alpha$ が与えられたとする。このとき、正則閉集合の添字付き CP 族 $\{W_\alpha\}_{\alpha\in A}$ で、全ての $\alpha$ で $B_\alpha\subseteq\operatorname{int}W_\alpha$ かつ $W_\alpha\subseteq H_\alpha$ となるものがある。

## L-0438 [非形式検証済み/未着手] deps=['L-0006', 'L-0155', 'L-0270', 'L-0280'] 証明: ledger/proofs/L-0438.md
仮定: ['X は M_1 空間（T_1 かつ正則で σ-CP 開基を持つ）', 'M は X の閉集合']
位相空間の部分集合族 $\mathcal A$ が CP（閉包保存）とは、任意の部分族 $\mathcal S\subseteq\mathcal A$ で $\operatorname{cl}\bigcup\mathcal S=\bigcup_{S\in\mathcal S}\operatorname{cl}S$ となることをいう。部分集合 $M\subseteq X$ の CP 外開基とは、開集合からなる CP 族 $\mathcal O$ で、全ての $O\in\mathcal O$ が $M\subseteq O$ を満たし、$M\subseteq W$ となる任意の開集合 $W$ に対し $O\subseteq W$ となる $O\in\mathcal O$ があるものをいう。主張：$X$ を $M_1$ 空間（`SPEC.md` §2.4 / `Proj.IsM1`：$T_1$ かつ正則で、$\sigma$-CP 開基を持つ空間。$X=\emptyset$ を許す）とし、$M\subseteq X$ を任意の閉集合（$M=\emptyset$、$M=X$ を許す）とする。このとき $M$ は $X$ において CP 外開基を持つ。

## L-0441 [非形式検証済み/未着手] deps=['L-0005', 'L-0006', 'L-0007', 'L-0009', 'L-0013', 'L-0027', 'L-0129', 'L-0146', 'L-0188', 'L-0263', 'L-0270', 'L-0281', 'L-0434', 'L-0438'] 証明: ledger/proofs/L-0441.md
仮定: ['(i)-(iii): X は M_3、X は可算個の局所閉部分空間 S_k の和、各 S_k は部分空間として (E) を持つ', '(iv): X は M_3、局所閉な M_1 部分空間の可算被覆を持つ', '(v): X は M_3、F は閉、F と X∖F は M_1', '(vi): Y は M_1、V は開、cl V ∖ V は M_1']
位相空間は `Type 0` とする。添字付き族 $\{A_i\}_{i\in I}$ が CP とは、全ての $J\subseteq I$ で $\operatorname{cl}\bigcup_JA_i=\bigcup_J\operatorname{cl}A_i$ となること（集合族では任意の部分族で同じ等式）。空間 $Z$ が (E) を持つとは、$Z$ の全ての閉集合 $H$ が CP 外開基（開集合の CP 族で、全ての元が $H$ を含み、$H$ を含む任意の開集合がある元を含むもの）を持つことをいう。局所閉とは閉集合と開集合の共通部分のこと。$X$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、空を許す）とする。
$X=\bigcup_{k\in\mathbb N}S_k$ で、各 $S_k$ は $X$ の局所閉集合（空を許す）、部分空間として (E) を持つとする。このとき (i) $X$ の閉集合の任意の添字付き CP 族 $\{D_i\}_{i\in I}$ と開集合 $W_i\supseteq D_i$ に対し、正則閉集合の添字付き CP 族 $\{C_i\}_{i\in I}$ で $D_i\subseteq\operatorname{int}C_i$、$C_i\subseteq W_i$ となるものがある。(ii) $X$ は (E) を持つ。(iii) $X$ は $M_1$ 空間（`Proj.IsM1`）である。
さらに次が成り立つ。(iv) $X$ が高々可算個の局所閉な $M_1$ 部分空間で覆われるならば、$X$ は $M_1$ である。(v) $F\subseteq X$ が閉集合で、部分空間 $F$ と $X\setminus F$ がともに $M_1$ ならば、$X$ は $M_1$ である。(vi) $Y$ を $M_1$ 空間、$V\subseteq Y$ を開集合、$Z:=\operatorname{cl}_YV$ とする。部分空間 $Z\setminus V$ が $M_1$ ならば、部分空間 $Z$ は $M_1$ である。

## L-0446 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0006', 'L-0109', 'L-0146', 'L-0188', 'L-0281', 'L-0297', 'L-0299', 'L-0370', 'L-0397', 'L-0400', 'L-0445'] 証明: ledger/proofs/L-0446.md
仮定: ['位相空間はいずれも `Type 0` のもの（空空間を許す）', '(2) においてのみ `[L-0397]` / `[L-0400]`(2)（LLM 検証のみ・形式未着手・文献書き起こし）を仮定する']
`Type 0` の位相空間について、`Proj.IsM1`・`Proj.IsM3` は `SPEC.md` §2.4, §2.6、$A_H$ は `[L-0188]` の定義、性質 (P) は `[L-0370]` の定義とし、次の 8 命題を定める：
- ($\Phi$) すべての $M_3$ 空間は $M_1$ 空間である（`SPEC.md` §1 の肯定命題）。
- ($\mathrm{CL}$) すべての $M_1$ 空間のすべての閉部分空間は $M_1$ 空間である。
- ($\mathrm{RC}$) すべての $M_1$ 空間 $Y$ とすべての $V \in \tau_Y$ について、正則閉部分空間 $\operatorname{cl}_Y(V)$ は $M_1$ 空間である。
- ($\text{P1-M}$) すべての $M_1$ 空間 $Y$、すべての $V \in \tau_Y$、すべての $p \in \operatorname{cl}_Y(V) \setminus V$ について、$(V, p)$ で性質 (P) が成り立つ。
- ($\text{P1-M'}$) すべての $M_1$ 空間 $Y$ とすべての $V \in \tau_Y$ について、$A_H(\operatorname{cl}_Y(V)) = \operatorname{cl}_Y(V)$。
- ($\text{M1-P}$) すべての $M_1$ 空間は性質 (P) を持つ。
- ($\Psi$) 孤立点の全体が稠密である $M_3$ 空間はすべて $M_1$ 空間である。
- ($\Pi$) すべての $M_3$ 空間は性質 (P) を持つ。

このとき次が成り立つ。
1. （`[L-0397]` を仮定しない）$(\Phi) \iff (\mathrm{CL}) \implies (\mathrm{RC}) \implies (\text{P1-M'}) \iff (\text{P1-M}) \iff (\text{M1-P}) \implies (\Psi) \iff (\Pi)$。
2. （`[L-0397]` を仮定する：`[L-0397]` は非形式検証済み［LLM 検証のみ・形式未着手・文献書き起こし］）上記 8 命題すべては互いに同値である。
（8 命題の真偽は主張しない。）

## L-0447 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0006', 'L-0179', 'L-0188', 'L-0281', 'L-0370', 'L-0432', 'L-0433', 'L-0436', 'L-0438', 'L-0441'] 証明: ledger/proofs/L-0447.md
仮定: ['$(Y, \\tau_Y)$ は `Type 0` の $M_1$ 空間、$V \\in \\tau_Y$、$Z := \\operatorname{cl}_Y(V)$、$M := Z \\setminus V$、$F := R_M(M)$', '主主張：$F$ が $F$ の局所閉 (E) 部分空間の高々可算和（(a)・(b) はそれぞれ上記の代替仮定）']
$(Y, \tau_Y)$ を `Type 0` の $M_1$ 空間（`SPEC.md` §2.4 / `Proj.IsM1`、$Y = \emptyset$ を許す）、$V \in \tau_Y$、$Z := \operatorname{cl}_Y(V)$、$M := Z \setminus V$（部分空間位相）、$F := R_M(M)$（`[L-0179]` の残余核）とする。もし部分空間 $F$ が、$F$ の高々可算個の局所閉部分空間であって各々が部分空間として (E)（全閉集合が CP 外開基を持つこと、`[L-0441]`）を持つものの和で表されるならば、$M$ は $M_1$ 空間であり、したがって $Z$ は $M_1$ 空間である。また、$F$ が次のいずれかを満たすときも $M$ と $Z$ は $M_1$ 空間である：
- (a) $F$ は $M_1$ 空間である（$F = \emptyset$ を含む）。
- (b) $F$ は閉部分空間の列 $(F_k)_{k \in \mathbb{N}}$ の和（$F_k = \emptyset$ を許す）であり、各部分空間 $F_k$ が性質 (P)（`[L-0370]`）、WAP（閉でない任意の $A \subseteq F_k$ に対し $p \in \operatorname{cl}_{F_k}(A) \setminus A$ と $E \subseteq A$ で $\operatorname{cl}_{F_k}(E) = E \cup \{p\}$ となるものがある）、逐次（列閉集合が全て閉）、Fréchet–Urysohn（$x \in \operatorname{cl}_{F_k}(B)$ なら $B$ の点列が $x$ に収束）、$k$-空間（全てのコンパクト $C \subseteq F_k$ で $A \cap C$ が $C$ で閉なら $A$ は $F_k$ で閉）、第一可算のいずれか（$k$ ごとに違ってよい）を満たす。

## L-0496 [非形式検証済み/未着手] deps=['L-0002', 'L-0004', 'L-0006', 'L-0370', 'L-0446'] 証明: ledger/proofs/L-0496.md
仮定: ['主張 1 および主張 2 の $(\\text{P3-M}) \\implies (\\text{M1-P})$ までは逆像族を用いることで選択公理不要（ZF のみ）で成立する。`[L-0446]`(1) を経由する $(\\Psi)$・$(\\Pi)$ の導出は背景理論 ZFC（`SPEC.md` §3 A8；`[L-0146]` が可算選択公理等を使用）に従う。']
$(Y, \tau_Y)$ を `Type 0` の位相空間、$O \in \tau_Y$、$R := \operatorname{cl}_Y(O)$（部分空間位相 $\tau_R$）、$M := R \setminus O$ とする。ここで CP 族（単一 CP 族）とは閉包保存族（任意の部分族 $\mathcal{A}' \subseteq \mathcal{A}$ に対し $\operatorname{cl}_Y(\bigcup \mathcal{A}') = \bigcup_{A \in \mathcal{A}'} \operatorname{cl}_Y(A)$ を満たす族；`SPEC.md` §2.2 / `[L-0370]`）をいい、CP 開族（単一 CP 開族）とは開集合からなる CP 族をいう。
1. 任意の $V \in \tau_Y$ について、次の 3 条件は同値である：(a) $\operatorname{cl}_Y(V) \cap M \subseteq \operatorname{cl}_Y(V \cap O)$；(b) $\operatorname{cl}_Y(V) \cap R = \operatorname{cl}_Y(V \cap O)$；(c) $\operatorname{cl}_Y(V) \cap R = \operatorname{cl}_R(V \cap R)$。
2. $p \in M$ とし、$\mathcal{V} \subseteq \tau_Y$ が $p$ を含む開集合からなる CP 族であって全 $V \in \mathcal{V}$ が (a) を満たすならば、$\mathcal{W} := \{V \cap O : V \in \mathcal{V}\} \subseteq \tau_Y$ は $Y$ の CP 開族であり、$\mathcal{B} := \{\operatorname{cl}_Y(V \cap O) : V \in \mathcal{V}\}$ は$Y$ の閉集合からなる CP 族であって全 $B \in \mathcal{B}$ が $p \in B = \operatorname{cl}_Y(B \cap O)$ を満たす。さらに $(Y, \tau_Y)$ が正則空間で $\mathcal{V}$ が $p$ の開近傍基ならば、任意の $U \in \tau_Y$（$p \in U$）に対し $p \in B \subseteq U$ なる $B \in \mathcal{B}$ が存在する。したがって、全ての `Type 0` の $M_1$ 空間 $(Y, \tau_Y)$、全ての $O \in \tau_Y$、全ての $p \in M := \operatorname{cl}_Y(O) \setminus O$ に対し、$p$ を含む開集合からなる CP 族であって全 $V \in \mathcal{V}$ が (a) を満たす $p$ の開近傍基 $\mathcal{V} \subseteq \tau_Y$ が存在すれば（命題 $(\text{P3-M})$）、`[L-0446]` の命題 $(\text{M1-P})$ が成り立ち、`[L-0446]`(1)（`[L-0397]` 非依存）より $(\Psi)$ および $(\Pi)$ が従う（なお $(\Psi) \iff (\Pi)$ 自体も `[L-0446]`(1) により無条件に成り立つ）。

## L-0497 [非形式検証済み/未着手] deps=['L-0002', 'L-0007', 'L-0279', 'L-0496'] 証明: ledger/proofs/L-0497.md
仮定: ['選択公理（Classical.choice：各 n の E_n の選択および [L-0496] 経由）']
$(Y, \tau_Y)$ を `Type 0` の $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$Y = \emptyset$ を許す）、$O \in \tau_Y$、$M := \operatorname{cl}_Y(O) \setminus O$、$p \in M$ とする（ここで単一 CP 族（CP 族）とは `SPEC.md` §2.2 の閉包保存族をいい、単一 CP 開族とは開集合からなる CP 族をいう。）。このとき次の 2 条件は同値である：
(1) $p$ の開近傍基 $\mathcal{V} \subseteq \tau_Y$ が存在して、(i) $\mathcal{V}$ は $Y$ の単一 CP 族であり、(ii) $\forall V \in \mathcal{V},\ \operatorname{cl}_Y(V) \cap M \subseteq \operatorname{cl}_Y(V \cap O)$ を満たす。
(2) 開集合の $\sigma$-CP 族 $\mathcal{V} = \bigcup_{n \in \mathbb{N}} \mathcal{V}_n \subseteq \tau_Y$（各 $\mathcal{V}_n$ は $Y$ の単一 CP 開族、空族を許す）が存在して、(b') $\forall G \in \tau_Y,\ (p \in G \implies \exists V \in \mathcal{V},\ p \in V \subseteq G)$ および (ii) $\forall V \in \mathcal{V},\ \operatorname{cl}_Y(V) \cap M \subseteq \operatorname{cl}_Y(V \cap O)$ を満たす（$\mathcal{V}$ の全元が $p$ を含むことは仮定しない）。

## L-0498 [非形式検証済み/未着手] deps=['L-0002', 'L-0004', 'L-0005', 'L-0006', 'L-0021', 'L-0061', 'L-0100', 'L-0188', 'L-0279', 'L-0281', 'L-0344', 'L-0496', 'L-0497'] 証明: ledger/proofs/L-0498.md
仮定: ['選択公理（Classical.choice：可算選択公理を含む）']
$(Y, \tau_Y)$ を `Type 0` の $M_3$ 空間（`Proj.IsM3`、$Y = \emptyset$ を許す）、$O \in \tau_Y$、$M := \operatorname{cl}_Y(O) \setminus O$、$p \in M$ とし、$C_{\mathrm{CP}}(Y)$ は `[L-0188]` の定義とする。「$(Y, O, p)$ が $(\text{P3-M})$ を満たす」とは `[L-0497]`(1) が成り立つことをいう。このとき次が成り立つ：
(a) $p$ が $Y$ で可算な開近傍基を持つならば $(Y, O, p)$ は $(\text{P3-M})$ を満たす（第一可算な $M_3$ 空間および全ての距離空間の全 $(O, p)$ で成立）。
(b) clopen 集合からなる $\sigma$-CP 族 $\mathcal{B} = \bigcup_{n \in \mathbb{N}} \mathcal{B}_n$ で $\forall G \in \tau_Y,\ (p \in G \implies \exists B \in \mathcal{B},\ p \in B \subseteq G)$ を満たすものが存在するならば $(Y, O, p)$ は $(\text{P3-M})$ を満たす（全ての $M_0$ 空間（`[L-0061]` の定義：clopen $\sigma$-CP 開基を持つ $T_3$ 空間）および全ての可算 $M_3$ 空間の全 $(O, p)$ で成立）。
(c) $p \in C_{\mathrm{CP}}(Y)$ かつ $p \in \operatorname{int}_Y(\operatorname{cl}_Y(O))$ ならば $(Y, O, p)$ は $(\text{P3-M})$ を満たす（$Y$ が $M_1$ 空間なら全点で $p \in C_{\mathrm{CP}}(Y)$ であり、`[L-0344]` の空間 $Z$ と $O = I$ でも全 $p \in F$ で成立）。
(d) $p \in C_{\mathrm{CP}}(Y)$ かつ $p \notin \operatorname{cl}_Y(M \setminus \{p\})$ ならば $(Y, O, p)$ は $(\text{P3-M})$ を満たす。
(e) 任意の開集合 $W \in \tau_Y$（$p \in W$）について、$M_W := \operatorname{cl}_W(O \cap W) \setminus (O \cap W) = M \cap W$ であり、$(Y, O, p)$ が $(\text{P3-M})$ を満たすことと $(W, O \cap W, p)$ が $(\text{P3-M})$ を満たすことは同値である。

## L-0528 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0290', 'L-0317', 'L-0378', 'L-0423', 'L-0472', 'L-0494', 'L-0495', 'L-0525', 'L-0526'] 証明: ledger/proofs/L-0528.md
仮定: ['(X, τ) は Type 0 の M_3 空間、O ∈ τ、p ∈ ∂O = cl_X(O) ∖ O、(∂O, τ_{∂O}) は [L-0378] の意味で σ-mosaical 開基を持つ。', '(2)（および (3) の (2) 適用部）では [L-0423](1)（非形式検証済み・LLM 検証のみ・文献で既知の定理の書き起こし、形式未着手）を仮定する。']
(X, τ) を Type 0 の M_3 空間、O ∈ τ（O = ∅ を許す）、∂O := cl_X(O) ∖ O、p ∈ ∂O とし、部分空間 (∂O, τ_{∂O}) が [L-0378] の意味で σ-mosaical 開基を持つと仮定する。(1) 無条件に（直接引用した主張には [L-0397]・[L-0423] は含まれない）、[L-0290] による D ⊆ O（O で閉離散、cl_X(D) = D ∪ ∂O、各 d ∈ D は D ∪ ∂O の孤立点、D は D ∪ ∂O で稠密）に対し Y := D ∪ ∂O = cl_X(D)（部分空間位相 τ_Y）は Type 0 の M_3 空間で Iso(Y) = D が稠密かつ Y ∖ Iso(Y) = ∂O であり、[L-0378] の意味で σ-mosaical 開基を持ち、[L-0472](c)(b)(a) を満たす。(2) [L-0423](1)（非形式検証済み・文献既知定理の書き起こし）を仮定すれば、(Y, τ_Y) は M_1 空間であり、(O, p) で性質 (P)（[L-0317] の定義）が成り立つ。(3) とくに (∂O, τ_{∂O}) が (i) σ-局所有限開基を持つ（とくに距離化可能な場合を含む）、(ii) 閉離散部分空間の可算和である（とくに ∂O が高々可算な場合を含む）、(iii) 可算ネットワークを持つ M_0 空間である、のいずれかを満たすとき、(1) および（[L-0423](1) 下で）(2) が成り立つ。

## L-0529 [非形式検証済み/未着手] deps=['L-0002', 'L-0184', 'L-0188', 'L-0254', 'L-0281', 'L-0376', 'L-0397', 'L-0400', 'L-0432', 'L-0433', 'L-0446'] 証明: ledger/proofs/L-0529.md
仮定: ['Classical.choice（(3) の第一可算性否定における点列選択）。']
Type 0 の位相空間 (Y, τ_Y) について A_H(Y), K_H(Y) は [L-0188]（[L-0184] の定義と字義どおり一致）、Iso(Y) := {y ∈ Y : {y} ∈ τ_Y}、δ(A) := A ∪ {p ∈ Y : ∃ E ⊆ A, p ∈ cl_Y(E) ⊆ E ∪ {p}}（[L-0376]）、WAP は [L-0432]、逐次・Fréchet–Urysohn・k-空間は [L-0433]、Φ（全 Type 0 M_3 空間が M_1）・Ψ（Iso(Y) が稠密な全 Type 0 M_3 空間が M_1）は [L-0400](2)（[L-0446] と同じ）に従う。強形 𝒮 := (∃ (Y, τ_Y) : Type 0, Proj.IsM3(Y) ∧ cl_Y(Iso(Y)) = Y ∧ A_H(Y) ⊊ Y ∧ ∀ p ∈ K_H(Y), ∀ E ⊆ A_H(Y), ¬(p ∈ cl_Y(E) ⊆ E ∪ {p})) とおく。このとき次が成り立つ。(1) 任意の Type 0 の M_3 空間 (Y, τ_Y) において δ(A_H(Y)) = A_H(Y)、すなわち ∀ p ∈ K_H(Y), ∀ E ⊆ A_H(Y), ¬(p ∈ cl_Y(E) ⊆ E ∪ {p})（Y = ∅ を許す）。(2) 𝒮 ⇔ ¬Ψ。とくに [L-0400](2)（または [L-0397] を仮定した [L-0446](2)）の下では 𝒮 ⇔ ¬Φ。(3) Type 0 の M_3 空間 (Y, τ_Y) が cl_Y(Iso(Y)) = Y、Iso(Y) ⊊ Y、および ∀ p ∈ Y ∖ Iso(Y), ∀ E ⊆ Iso(Y), ¬(p ∈ cl_Y(E) ⊆ E ∪ {p}) を満たすならば、Y は WAP でなく、逐次空間・Fréchet–Urysohn 空間・k-空間・第一可算空間のいずれでもない。

## L-0550 [非形式検証済み/未着手] deps=['L-0232', 'L-0378', 'L-0472', 'L-0494'] 証明: ledger/proofs/L-0550.md
仮定: ['(X, τ) は Type 0 で [L-0472](c) を満たす（または (4) では Type 0 の M_3 空間）。', '(Y, τ_Y) は [L-0232] の意味で Baire 空間（(4) では Y ≠ ∅ かつ Y ⊆ X）。', 'e : Y ↪ X は位相埋め込み。', 'Classical.choice（可算被覆・距離・ネットワーク代表元の選択）。']
(X, τ) ∈ Type 0 を [L-0472](c) を満たす位相空間とする。すなわち、X 上の位相列 (σ_n)_{n ∈ ℕ} が存在して、(i) 全 n ∈ ℕ で σ_n ⊆ τ、(ii) 全 n ∈ ℕ で (X, σ_n) は部分空間として距離化可能な σ_n-閉集合の可算和（空集合を許す）、(iii') ⋃_{n ∈ ℕ} σ_n は τ の開基である。（とくに [L-0494] により、[L-0378] の意味で σ-mosaical 開基を持つ任意の Type 0 の M_3 空間はこれらを満たす。）(Y, τ_Y) を Baire 空間（[L-0232] の定義：任意の可算個の稠密開集合列の共通部分が稠密；空空間を許す）、e : Y ↪ X を位相埋め込みとする。このとき、稠密 G_δ 部分集合 G ⊆ Y が存在して次が成り立つ。(1) すべての y ∈ G において (Y, τ_Y) は第一可算である。(2) 部分空間 (G, τ_Y|_G) は距離化可能である。(3) さらに (X, τ) が可算ネットワークを持つならば、(G, τ_Y|_G) は可分距離化可能（したがって第二可算）である。(4) したがって、Type 0 の M_3 空間 X が、次のいずれかを満たす空でない Baire 部分空間 Y ⊆ X を含むならば、X は [L-0472](c) を満たさず、[L-0378] の意味の σ-mosaical 開基を持たない：(α) Y の非第一可算点の集合が Y で第一類（[L-0232]）でない；(β) Y は距離化可能な稠密 G_δ 部分空間を持たない。

## L-0569 [非形式検証済み/未着手] deps=['L-0005', 'L-0182', 'L-0184', 'L-0188', 'L-0194', 'L-0254', 'L-0272', 'L-0277', 'L-0281', 'L-0375', 'L-0397', 'L-0400', 'L-0446', 'L-0529', 'L-0559'] 証明: ledger/proofs/L-0569.md
仮定: ['すべての位相空間は Type 0 とする。', '(1) では (Y, τ_Y) は Proj.IsM3(Y) かつ cl_Y(Iso(Y)) = Y（後半の Φ ⇔ Ψ への接続でのみ [L-0400](2) または [L-0397] 仮定の [L-0446](2) を用いる）。', '(2)(3) では (Y, τ_Y) は Proj.IsM3(Y) ∧ cl_Y(A_H(Y)) = Y ∧ K_H(Y) ≠ ∅。', 'Classical.choice（(2i) での点 q の選択および [L-0182]・[L-0254]・[L-0277] 等の内部）。']
位相空間はすべて Type 0 とし、$\mathbb{N} := \{0, 1, 2, \dots\}$、部分空間位相は $\tau_S := \{O \cap S : O \in \tau_Y\}$、$\operatorname{Iso}(Y) := \{y \in Y : \{y\} \in \tau_Y\}$ とする。$A_H(Y), K_H(Y) := Y \setminus A_H(Y), C_{\mathrm{CP}}(Y), E_{\neg\mathrm{CP}}(Y) := Y \setminus C_{\mathrm{CP}}(Y)$ は `[L-0188]` の定義（`[L-0184]` と字義どおり一致）、`Proj.IsM3`・`Proj.IsM1` は `SPEC.md` §2.6・§2.4、強形 $\mathcal{S} := (\exists (Y, \tau_Y) : \mathrm{Type\ 0},\ \mathrm{Proj.IsM3}(Y) \land \operatorname{cl}_Y(\operatorname{Iso}(Y)) = Y \land A_H(Y) \subsetneq Y \land \forall p \in K_H(Y),\ \forall E \subseteq A_H(Y),\ \neg(p \in \operatorname{cl}_Y(E) \subseteq E \cup \{p\}))$ は `[L-0529]` の定義に従う（`[L-0529]` のうち `[L-0397]` 依存部分は不使用）。
1. **(疎 $K_{\mathrm{cl}}$ の自動成立と命題同値性)**：$(Y, \tau_Y)$ を Type 0 の $M_3$ 空間（`Proj.IsM3(Y)`）とし、$I := \operatorname{Iso}(Y)$、$K_{\mathrm{cl}} := \operatorname{cl}_Y(K_H(Y))$ とおく。もし $\operatorname{cl}_Y(I) = Y$ ならば、$I \subseteq C_{\mathrm{CP}}(Y) \subseteq A_H(Y)$、$\operatorname{cl}_Y(A_H(Y)) = Y$、$K_{\mathrm{cl}} \subseteq Y \setminus I$、および $\operatorname{int}_Y(K_{\mathrm{cl}}) = \emptyset$ が成り立つ。とくに $K_H(Y) \neq \emptyset$（なお仮定 $\operatorname{cl}_Y(I) = Y$ の下で強形 $\mathcal{S}$ の witness 空間であることは `[L-0529]`(1) および $A_H(Y) \subsetneq Y \iff K_H(Y) \neq \emptyset$ により $K_H(Y) \neq \emptyset$ と同値である）ならば、$Y$ は `[L-0194]`(3) のクラス (II) に属し、`[L-0272]`(1)(2) より $\operatorname{cl}_{K_{\mathrm{cl}}}(K_H(K_{\mathrm{cl}})) = K_{\mathrm{cl}} \neq \emptyset$ かつ $\neg\mathrm{Proj.IsM1}(K_{\mathrm{cl}})$ である。したがって命題
$$\Psi_{\mathrm{nd}} := \bigl(\forall (Y, \tau_Y) : \mathrm{Type\ 0},\ \mathrm{Proj.IsM3}(Y) \land \operatorname{cl}_Y(\operatorname{Iso}(Y)) = Y \land \operatorname{int}_Y(\operatorname{cl}_Y(K_H(Y))) = \emptyset \implies K_H(Y) = \emptyset\bigr)$$
は $\Psi := \bigl(\forall (Y, \tau_Y) : \mathrm{Type\ 0},\ \mathrm{Proj.IsM3}(Y) \land \operatorname{cl}_Y(\operatorname{Iso}(Y)) = Y \implies \mathrm{Proj.IsM1}(Y)\bigr)$ と無条件同値である（`[L-0529]`(2) より $\neg\mathcal{S}$ とも同値；さらに `[L-0400]`(2) または `[L-0397]` を仮定した `[L-0446]`(2) の下では主定理 $\Phi := (\forall (X, \tau) : \mathrm{Type\ 0},\ \mathrm{Proj.IsM3}(X) \implies \mathrm{Proj.IsM1}(X))$ と同値である）。
2. **(CP 痕跡破綻の明示的 witness と無限共通家族)**：$(Y, \tau_Y)$ を Type 0 の位相空間とし、$\mathrm{Proj.IsM3}(Y) \land \operatorname{cl}_Y(A_H(Y)) = Y \land K_H(Y) \neq \emptyset$ を満たすとする（(1) より強形 $\mathcal{S}$ を満たすすべての空間がこれを満たす）。このとき、任意の $p \in K_H(Y)$、$Y$ における $p$ の任意の単一 CP 閉近傍基 $\mathcal{B}_p$（`[L-0182]` より存在；閉集合の単一 CP 族で全 $B \in \mathcal{B}_p$ で $p \in \operatorname{int}_Y(B)$ かつ任意 $U \in \tau_Y$（$p \in U$）に対しある $B \in \mathcal{B}_p$ で $B \subseteq U$）、および任意の開近傍 $O \in \tau_Y$（$p \in O$）に対し、点 $q \in (K_H(Y) \cap O) \setminus \{p\}$ と無限部分族 $\mathcal{S}_q \subseteq \{B \in \mathcal{B}_p : B \subseteq O\}$ が存在し、$F_q := \bigcup \mathcal{S}_q$、$E_q := F_q \cap A_H(Y)$、$\mathcal{T}_q := \{\operatorname{cl}_Y(B \cap A_H(Y)) : B \in \mathcal{S}_q\}$ とおくと次が成り立つ：
- (2i) $F_q$ は $Y$ の閉集合で $F_q \subseteq O$、$E_q \subseteq A_H(Y) \cap O$、$\mathcal{T}_q$ は無限族、かつ $q \in \operatorname{cl}_Y(E_q) \setminus \bigcup \mathcal{T}_q \subseteq \operatorname{cl}_Y(E_q) \setminus E_q \subseteq K_H(Y) \cap O$。
- (2ii) すべての $B \in \mathcal{S}_q$ に対し、$p \in \operatorname{int}_Y(B) \subseteq \operatorname{cl}_Y(\operatorname{int}_Y(B)) \subseteq \operatorname{cl}_Y(B \cap A_H(Y)) \subseteq B \subseteq O$ および $q \in (B \setminus \operatorname{cl}_Y(B \cap A_H(Y))) \cap K_H(Y) \cap O$ が成り立つ。とくに $W_B := Y \setminus \operatorname{cl}_Y(B \cap A_H(Y)) \in \tau_Y$ は $q$ の開近傍であり、$W_B \cap B$ は $B$ の空でない相対開集合であって $W_B \cap B \subseteq K_H(Y) \cap O$（$A_H(Y)$ および $\operatorname{cl}_Y(\operatorname{int}_Y(B))$ と互いに素）を満たす。
- (2iii) とくに、任意の $p \in K_H(Y)$ とその任意の単一 CP 閉近傍基 $\mathcal{B}_p$ に対し、
$$p \in \operatorname{cl}_Y\Bigl((K_H(Y) \setminus \{p\}) \cap \bigcup_{B \in \mathcal{B}_p} \bigl(B \setminus \operatorname{cl}_Y(B \cap A_H(Y))\bigr)\Bigr) \subseteq \operatorname{cl}_Y\Bigl((K_H(Y) \setminus \{p\}) \cap \bigcup_{B \in \mathcal{B}_p} \bigl(B \setminus \operatorname{cl}_Y(\operatorname{int}_Y(B))\bigr)\Bigr).$$
3. **($K_{\mathrm{cl}}$ 内の $A_H = \emptyset$ 閉核被覆構造)**：(2) と同じ仮定の下で、任意の $p \in K_H(Y)$ に対し、$Y$ の閉集合 $F_p$ が存在して $p \in F_p \subseteq K_H(Y) \subseteq K_{\mathrm{cl}}$、$(F_p, \tau_{F_p})$ は空でない $M_3$ 空間、かつ $A_H(F_p) = \emptyset$（同値に $K_H(F_p) = F_p$）を満たす（とくに $K_H(Y) = \bigcup_{p \in K_H(Y)} F_p$）。各 $F_p$ は孤立点を持たず、`[L-0559]`(2)(3) のすべての除外条件（(2a), (2b), (2c), (3a), (3b), (3c), (3d)）を満たす。

## L-0579 [非形式検証済み/未着手] deps=['L-0002', 'L-0006', 'L-0158', 'L-0188', 'L-0266', 'L-0281', 'L-0440', 'L-0567', 'L-0578'] 証明: ledger/proofs/L-0579.md
仮定: ['(Z, τ_Z), (Y, τ_Y) は Type 0 の位相空間（空空間を許す）、Proj.IsM1(Z)、f : Z → Y は閉連続全射。']
$(Z, \tau_Z), (Y, \tau_Y)$ を Type 0 の位相空間（空空間を許す）、`Proj.IsM1(Z)`、$f : Z \to Y$ を閉連続全射とする。$A_H, K_H, C_{\mathrm{CP}}$ は `[L-0188]` の定義、`Proj.IsM3`・`Proj.IsM1` は `SPEC.md` §2.6・§2.4、$\sigma$-離散（高々可算個の離散部分空間の和）は `[L-0266]` の定義に従い、部分集合 $S \subseteq Y$ が **散在**であるとは任意の空でない部分集合 $T \subseteq S$ が $T$ の部分空間位相における孤立点を持つことをいう。
$$E_f := \{y \in Y : |f^{-1}(\{y\})| \ge 2\},\quad H_f := \operatorname{cl}_Y(E_f),\quad H_f' := \{y \in H_f : y \in \operatorname{cl}_Y(H_f \setminus \{y\})\},$$
および $N_{\mathrm{open}}(f) := Y \setminus O_{\mathrm{open}}(f)$（ここで $O_{\mathrm{open}}(f)$ は `[L-0567]`(2) の局所開域）と定める。このとき次が成り立つ（直接引用した主張には `[L-0397]` は含まれない）：
1. `Proj.IsM3(Y)` であり、とくに $(Y, \tau_Y)$ は $T_3$ 空間である。
2. $H_f \setminus H_f' \subseteq C_{\mathrm{CP}}(Y) \subseteq A_H(Y)$ であり、したがって $K_H(Y) \subseteq N_{\mathrm{open}}(f) \cap H_f'$ が成り立つ。
3. もし $K_H(Y) \neq \emptyset$ ならば、$K_H(Y)$ は部分空間として孤立点を持たず、さらに $K_H(Y) \cap O \neq \emptyset$ を満たす任意の開集合 $O \in \tau_Y$ に対して $K_H(Y) \cap O$ は $\sigma$-離散でない（とくに非可算である）。
4. もし $N_{\mathrm{open}}(f) \cap H_f'$ が $\sigma$-離散であるか、または散在であるならば、`Proj.IsM1(Y)` かつ $K_H(Y) = \emptyset$ が成り立つ。

## X-0173 行き止まり
方法の限界：主張 (★)「任意の `Type 0` の $M_3$ 空間 $Z$ に対し、閉集合列 $(F_n)_{n \in \mathbb{N}}$（各 $F_n$ は `Proj.IsM1(F_n)`）で $K_H(Z) \subseteq \bigcup_{n \in \mathbb{N}} F_n$ ならば `Proj.IsM1(Z)`」を、`[L-0435]` の手順 8〜17 の再帰をそのまま $Z_k := F_{\varepsilon(k)}$ で走らせて証明する方法は、$A := Z \setminus \bigcup_{n \in \mathbb{N}} F_n \subseteq A_H(Z)$ 上に $Z_k$ の覆いがなく手順 14・17 で $i$ に依存しない開近傍 $\mu(x, N_k(x))$ が得られない（かつ $E_{k+1}$ に追加すると手順 12 が破綻する）ため止まる（なお有限和の場合は `[L-0439]` と `[L-0271]`(3) で従う）。
反例/理由: 反例はなく証明法の限界。 【追記（R54）：K_H(Z) と ⋃_n F_n の間に G_δ 集合がある場合（⋃_n F_n が G_δ、K_H(Z) が G_δ、cl K_H(Z) ⊆ ⋃_n F_n の各場合を含む）は、R54-P1/D-L3（L-0638）により Proj.IsM1(Z) が出る。(★) の残りは次の (★′) だけである：Z は M_3 空間、F_n は Z の閉 M_1 部分空間、K_H(Z) ⊆ ⋃_n F_n で、K_H(Z) ⊆ G ⊆ ⋃_n F_n となる G_δ 集合 G がないとき、Z は M_1 か。止まる段は前と同じで、A := Z ∖ ⋃_n F_n の点を含む使える片がなく、閉性の段と CP 性の段が動かない。独立した新しい障害ではなく、X-0173 の範囲を絞ったものである。】

## X-0249 行き止まり
方法の限界：𝔖 に属する Arens 空間 S_2（[L-0018]）の標準単一 CP 閉近傍基 ℬ_∞ および閉 σ-CP 準基 𝒬 に対し、∞ に収束する点列 (y_j) で cl_{S_2}(∂(ℬ_∞))（または各 E_n^{(∞)}）を無限回脱出するものが存在するという主張（すなわち固定境界版 [L-0620](a),(b) を S_2 上の (ℬ_∞, 𝒬) に適用できるという方向）。
反例/理由: 任意の収束列 y_j → ∞ は {∞} ∪ {x_i : i ∈ ℕ} = cl_{S_2}(∂(ℬ_∞)) ⊆ E_n^{(∞)} を無限回脱出できない（p_{i_r, l_r} の無限部分列がとれると {i_r} 有界／非有界のいずれでも ∞ の開近傍で回避され収束に矛盾）。

