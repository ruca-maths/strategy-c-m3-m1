## L-0002 [非形式検証済み/形式検証済み] 証明: ledger/proofs/L-0002.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。']
任意の位相空間 $(X, \tau)$ が $M_3$ 空間（すなわち $T_1$ 空間であり、かつ各開集合 $U \in \tau$ に開集合列 $\{S(U, n)\}_{n \in \mathbb{N}} \in \tau^{\mathbb{N}}$ を対応させる写像 $S$ で、(i) $U = \bigcup_{n \in \mathbb{N}} S(U, n) = \bigcup_{n \in \mathbb{N}} \overline{S(U, n)}$、(ii) $U \subseteq V \implies \forall n \in \mathbb{N},\ S(U, n) \subseteq S(V, n)$ を満たすものが存在する）であるならば、$(X, \tau)$ は $T_3$ 空間（すなわち $T_1$ 空間かつ正則空間）である。

## L-0005 [非形式検証済み/形式検証済み] 証明: ledger/proofs/L-0005.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。', '$Y \\subseteq X$ は部分空間位相 $\\tau_Y = \\{U \\cap Y : U \\in \\tau\\}$ を備える任意の部分集合である。']
任意の位相空間 $(X, \tau)$ が $M_3$ 空間であり、$Y \subseteq X$ が任意の部分集合であるとき、部分空間 $(Y, \tau_Y)$（ここで $\tau_Y := \{U \cap Y : U \in \tau\}$）も $M_3$ 空間である。

## L-0146 [非形式検証済み/形式検証済み] 証明: ledger/proofs/L-0146.md
仮定: ['`(X, τ)` は任意の `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）である。']
任意の `M₃` 空間 `(X, τ)`（`SPEC.md` §2.6 / `Proj.IsM3`）は `M₂` 空間（`SPEC.md` §2.5：`T₃` 空間（`T₁` かつ正則）であり、`σ`-閉包保存（`σ`-CP）準基を持つ位相空間）である。したがって `(X, τ)` は、`[L-0129]`(1) の条件 (i)(ii) を満たす減少推移的開近傍割当列 `{V_n}_{n ∈ ℕ}`、および `[L-0107]`(1) による閉集合からなる `σ`-CP 準基 `𝒬 = ⋃_{n ∈ ℕ} 𝒬_n` を持つ。

## L-0151 [非形式検証済み/未着手] 証明: ledger/proofs/L-0151.md
仮定: ['`(X, τ)` は `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）であり、(1) では全点が CP 開近傍基を持ち（対偶では非 `M₁`）、(2) では第一可算（`Y ⊆ X` は任意部分集合）、(3) では高々可算閉集合 `E ⊆ X` に対し `X ∖ E` の全点が CP 開近傍基かつ `E` の各点が `σ`-CP 開近傍基を持つ。']
1. （全点 CP 開近傍基を持つ `M₃` 空間の `M₁` 性および非 `M₁` 空間における点障害の存在）：位相空間 `(X, τ)` において、点 `p ∈ X` の CP 開近傍基とは、開集合からなる閉包保存（CP）族 `𝒰(p) ⊆ τ` であって、(i) すべての `U ∈ 𝒰(p)` に対し `p ∈ U`、および (ii) 任意の開集合 `O ∈ τ`（`p ∈ O`）に対しある `U ∈ 𝒰(p)` が存在して `U ⊆ O` を満たすものをいう。もし `(X, τ)` が `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）であり、すべての点 `p ∈ X` が CP 開近傍基 `𝒰(p) ⊆ τ` を持つならば、`(X, τ)` は `M₁` 空間（`SPEC.md` §2.4 / `Proj.IsM1`）であり、かつ正則閉集合（`W = cl_X(int_X(W))`）からなる `σ`-CP 準基を持つ。対偶として、もし `M₃` 空間 `(X, τ)` が `M₁` 空間でないならば、`(X, τ)` は `M₂` 空間（`SPEC.md` §2.5）であって、しかも CP 開近傍基を持たない点 `p ∈ X` を少なくとも 1 つ含む。
2. （第一可算 `M₃ ⇒ M₁` 定理：`SPEC.md` §5 副目標 3）：すべての第一可算 `M₃` 空間 `(X, τ)` は `M₁` 空間（`Proj.IsM1`）である。さらに `(X, τ)` は正則閉集合からなる `σ`-CP 準基を持ち、任意の部分集合 `Y ⊆ X` に部分空間位相 `τ_Y := {U ∩ Y : U ∈ τ}` を入れた空間 `(Y, τ_Y)` も第一可算 `M₂` 空間かつ `M₁` 空間である。
3. （高々可算閉特異点を持つ `M₃` 空間の `M₁` 性）：点 `p ∈ X` の `σ`-CP 開近傍基とは、各 `𝒰_k(p) ⊆ τ`（`k ∈ ℕ`）が開集合の CP 族であるような列の和 `𝒰(p) = ⋃_{k ∈ ℕ} 𝒰_k(p)` であって、(i) すべての `U ∈ 𝒰(p)` に対し `p ∈ U`、および (ii) 任意の開集合 `O ∈ τ`（`p ∈ O`）に対しある `U ∈ 𝒰(p)` が存在して `U ⊆ O` を満たすものをいう。`(X, τ)` を `M₃` 空間、`E ⊆ X` を高々可算（空、有限、または可算無限）な閉集合とする。もし `X ∖ E` のすべての点 `x ∈ X ∖ E` が `X` において CP 開近傍基を持ち（とくに `X ∖ E` の全点で第一可算である場合を含む）、かつ各 `p ∈ E` が `X` において `σ`-CP 開近傍基を持つならば、`(X, τ)` は `M₁` 空間（`Proj.IsM1`）である。

## L-0182 [非形式検証済み/未着手] 証明: ledger/proofs/L-0182.md
仮定: ['`(X, τ)` は `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）である（`X = ∅` のときは空に真）。']
`(X, τ)` を `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）とする。このとき任意の点 `p ∈ X` は `X` において単一の閉包保存（CP）閉近傍基 `ℬ ⊆ 𝒫(X)`（すなわち、閉集合からなる単一の CP 族 `ℬ` であって、(i) すべての `B ∈ ℬ` で `p ∈ int_X(B)`、かつ (ii) 任意の開集合 `O ∈ τ`（`p ∈ O`）に対しある `B ∈ ℬ` で `B ⊆ O` を満たす族）を持つ。

## L-0184 [非形式検証済み/未着手] 証明: ledger/proofs/L-0184.md
仮定: ['`(X, τ)` は `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）である（`X = ∅` を許す）。']
`(X, τ)` を `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）とし、`A_H := {a ∈ X : 単一 CP 開族 𝒲(a) ⊆ τ が存在し、∀ W ∈ 𝒲(a), a ∈ cl_X(W) かつ ∀ O ∈ τ, (a ∈ O ⇒ ∃ W ∈ 𝒲(a), W ⊆ O)}`、`K_H := X ∖ A_H`、`C_{CP} := {a ∈ X : a は X において単一 CP 開近傍基を持つ}`、`E_{¬CP} := X ∖ C_{CP}` とおく。このとき次が成り立つ：(1) `int_X(A_H) ⊆ C_{CP} ⊆ A_H` および同値に `K_H ⊆ E_{¬CP} ⊆ cl_X(K_H)` が成り立つ（したがって `cl_X(E_{¬CP}) = cl_X(K_H)` かつ `int_X(A_H) = int_X(C_{CP}) = X ∖ cl_X(K_H)`）。(2) 任意の閉集合 `F ⊆ X` と任意の点 `p ∈ K_H ∩ F` に対し、`p` が部分空間 `F` で非孤立点（すなわち `p ∈ cl_X(F ∖ {p})`）ならば、`p ∈ cl_X((K_H ∩ F) ∖ {p})` が成り立つ。(3) とくに `K_H` は孤立点を持たない（任意の `p ∈ K_H` で `p ∈ cl_X(K_H ∖ {p})`）。(4) `A_H` は `X` において列閉（sequentially closed）である（すなわち `A_H` 内の点列 `(a_n)_{n ∈ ℕ}` が `p ∈ X` に収束すれば `p ∈ A_H` であり、同値に `K_H` の点に収束する `X` の点列は最終的に `K_H` に属する）。

## L-0188 [非形式検証済み/形式検証済み] 証明: ledger/proofs/L-0188.md
仮定: ['$(X, \\tau)$ は $T_3$ 空間（`SPEC.md` §2.1、$X = \\emptyset$ を許す）である。', '$Y \\subseteq X$ は任意の部分集合であり、(1)(2) では $p \\in \\operatorname{int}_X(Y)$、(3) では $U \\in \\tau$ である。']
任意の位相空間 $(Z, \tau_Z)$ に対し、$A_H(Z) := \{a \in Z : \text{単一 CP 開族 } \mathcal{W}(a) \subseteq \tau_Z \text{ が存在し、} \forall W \in \mathcal{W}(a),\ a \in \operatorname{cl}_Z(W) \land \forall O \in \tau_Z,\ (a \in O \implies \exists W \in \mathcal{W}(a),\ W \subseteq O)\}$、$K_H(Z) := Z \setminus A_H(Z)$、$C_{\mathrm{CP}}(Z) := \{a \in Z : a \text{ は } Z \text{ で単一 CP 開近傍基を持つ}\}$、$E_{\neg\mathrm{CP}}(Z) := Z \setminus C_{\mathrm{CP}}(Z)$ と定める。いま $(X, \tau)$ を $T_3$ 空間（`SPEC.md` §2.1：$T_1$ かつ正則；$X = \emptyset$ を許す）、$Y \subseteq X$ を部分空間位相 $\tau_Y := \{O \cap Y : O \in \tau\}$ を備える任意の部分集合とし、点 $p \in \operatorname{int}_X(Y)$ とする。このとき次が成り立つ：
(1) $p \in A_H(X) \iff p \in A_H(Y)$（同値に $p \in K_H(X) \iff p \in K_H(Y)$）。
(2) $p \in C_{\mathrm{CP}}(X) \iff p \in C_{\mathrm{CP}}(Y)$（同値に $p \in E_{\neg\mathrm{CP}}(X) \iff p \in E_{\neg\mathrm{CP}}(Y)$）。
(3) とくに任意の開集合 $U \in \tau$（部分空間位相 $\tau_U$）に対して、$A_H(U) = A_H(X) \cap U$、$K_H(U) = K_H(X) \cap U$、$C_{\mathrm{CP}}(U) = C_{\mathrm{CP}}(X) \cap U$、および $E_{\neg\mathrm{CP}}(U) = E_{\neg\mathrm{CP}}(X) \cap U$ が成り立つ。

## L-0205 [非形式検証済み/未着手] 証明: ledger/proofs/L-0205.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X = \\emptyset$ を許す）である。', '$\\mathcal{C} \\subseteq \\mathcal{P}(X)$ は閉集合からなる単一の CP 族であり、全 $Q \\in \\mathcal{C}$ で $Q = \\operatorname{cl}_X(\\operatorname{int}_X(Q)) \\cup \\operatorname{cl}_X(Q \\cap A_H(X))$ を満たす。']
$(X, \tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X = \emptyset$ を許す、$\mathbb{N} = \{0, 1, 2, \dots\}$）とし、$A_H(X) := \{a \in X : \exists\,\text{単一 CP 開族 } \mathcal{W}(a) \subseteq \tau,\ (\forall W \in \mathcal{W}(a),\, a \in \operatorname{cl}_X(W)) \land (\forall O \in \tau,\, (a \in O \implies \exists W \in \mathcal{W}(a),\, W \subseteq O))\}$、$K_H(X) := X \setminus A_H(X)$ と定める（単一 CP 族とは任意部分族 $\mathcal{S}$ で $\operatorname{cl}_X(\bigcup \mathcal{S}) = \bigcup_{A \in \mathcal{S}} \operatorname{cl}_X(A)$ を満たす族）。$\mathcal{C} \subseteq \mathcal{P}(X)$ を閉集合からなる単一の CP 族（$\mathcal{C} = \emptyset$ および $X = \emptyset \land \mathcal{C} = \{\emptyset\}$ を許す）であって、すべての $Q \in \mathcal{C}$ に対して $$Q = \operatorname{cl}_X(\operatorname{int}_X(Q)) \cup \operatorname{cl}_X(Q \cap A_H(X))$$（同値に $Q \cap K_H(X) \subseteq \operatorname{cl}_X(\operatorname{int}_X(Q)) \cup \operatorname{cl}_X(Q \cap A_H(X))$）を満たすものとする。$\Lambda := \{(Q, U) \in \mathcal{C} \times \tau : Q \subseteq U\}$ とおく。このとき次が成り立つ：(1) 写像 $(Q, U) \mapsto W(Q, U) \in \tau$（$(Q, U) \in \Lambda$）が存在して、すべての $(Q, U) \in \Lambda$ に対し $W(Q, U) \in \tau$、$\operatorname{int}_X(Q) \subseteq W(Q, U) \subseteq \operatorname{cl}_X(W(Q, U)) \subseteq U$、および $Q \subseteq \operatorname{cl}_X(W(Q, U))$ を満たし、かつ族 $\mathcal{W} := \{W(Q, U) : (Q, U) \in \Lambda\}$ は $X$ の開集合からなる単一の CP 族である。(2) $\mathcal{V} := \{\operatorname{int}_X(\operatorname{cl}_X(W)) : W \in \mathcal{W}\}$ は $X$ の正則開集合（$V = \operatorname{int}_X(\operatorname{cl}_X(V))$）からなる単一の CP 族であり、$\mathcal{R} := \{\operatorname{cl}_X(W) : W \in \mathcal{W}\}$ は $X$ の正則閉集合（$R = \operatorname{cl}_X(\operatorname{int}_X(R))$）からなる単一の CP 族である。さらにすべての $(Q, U) \in \Lambda$ に対し $V := \operatorname{int}_X(\operatorname{cl}_X(W(Q, U))) \in \mathcal{V}$ と $R := \operatorname{cl}_X(V) = \operatorname{cl}_X(W(Q, U)) \in \mathcal{R}$ は $\operatorname{int}_X(Q) \subseteq V \subseteq R \subseteq U$ および $Q \subseteq R \subseteq U$ を満たす。(3)（系）$(X, \tau)$ が閉集合からなる $\sigma$-CP 準基 $\mathcal{Q} = \bigcup_{n \in \mathbb{N}} \mathcal{Q}_n$（各 $\mathcal{Q}_n$ は閉集合の単一 CP 族であり、任意の $x \in U \in \tau$ に対しある $Q \in \mathcal{Q}$ で $x \in \operatorname{int}_X(Q) \subseteq Q \subseteq U$）であって、すべての $Q \in \mathcal{Q}$ が $Q = \operatorname{cl}_X(\operatorname{int}_X(Q)) \cup \operatorname{cl}_X(Q \cap A_H(X))$ を満たすものを持つならば、$(X, \tau)$ は $M_1$ 空間（`SPEC.md` §2.4 / `Proj.IsM1`）である。

## L-0263 [非形式検証済み/未着手] 証明: ledger/proofs/L-0263.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）である。', '(2) では $Z\\subseteq X$ は閉集合で、$(Z,\\tau_Z)$ は距離化可能である（$Z=\\emptyset$ を許す）。']
$\mathbb N=\{0,1,2,\dots\}$ とする。位相空間 $X$ の添字付き部分集合族 $\{A_i\}_{i\in I}$ が CP（単一の閉包保存族）とは、すべての $J\subseteq I$ で $\operatorname{cl}\bigcup_{i\in J}A_i=\bigcup_{i\in J}\operatorname{cl}A_i$ となることをいう。$\operatorname{cl},\operatorname{int}$ は $X$ でとる。$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）とする。このとき次が成り立つ。
(1)（点型単調正規作用素）$x\in U\in\tau$ であるすべての対 $(x,U)$ に開集合 $\mu(x,U)$ を対応させる写像 $\mu$ が存在して、(i) $x\in\mu(x,U)\subseteq U$、(ii) $\mu(x,U)\cap\mu(y,V)\neq\emptyset$ ならば $x\in V$ または $y\in U$、を満たす。
(2)（閉距離化可能集合に沿う CP 膨張作用素）$Z\subseteq X$ を閉集合で、部分空間 $(Z,\tau_Z)$ が距離化可能なもの（$Z=\emptyset$ を許す）とする。$X$ の閉集合の対 $(D,F)$ すべてに集合 $M(D,F)\subseteq X$ を対応させる写像 $M$ が存在して、次を満たす。
(a) $M(D,F)\cap F=\emptyset$。
(b) $(D\cap Z)\setminus F\subseteq\operatorname{int}M(D,F)$。
(c) $\{(D_i,F_i)\}_{i\in I}$ が閉集合の対の任意の添字付き族で、$\{D_i\}_{i\in I}$ が CP ならば、$\{D_i\cup M(D_i,F_i)\}_{i\in I}$ は閉集合からなる CP 族である（$\{F_i\}$ には何も仮定しない）。
(d) $M(D,F)\cap Z\subseteq\operatorname{cl}\operatorname{int}M(D,F)$。

## L-0264 [非形式検証済み/未着手] 証明: ledger/proofs/L-0264.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\\emptyset$ を許す）である。', '(1) では $X$ は閉集合列 $\\{Y_k\\}$ の和で、各 $Y_k$ に対して (a)–(d) を満たす写像 $M^{(k)}$ が存在する（$Y_k$ の距離化可能性は仮定しない）。', '(2) では $X$ は、部分空間として距離化可能な閉集合の可算和である。']
$\mathbb N=\{0,1,2,\dots\}$ とする。位相空間 $X$ の添字付き部分集合族 $\{A_i\}_{i\in I}$ が CP とは、すべての $J\subseteq I$ で $\operatorname{cl}\bigcup_{i\in J}A_i=\bigcup_{i\in J}\operatorname{cl}A_i$ となることをいう。$C_{\mathrm{CP}}(X)$ は、CP である開近傍基（開集合の CP 族で、全元が $p$ を含み、$p$ の任意の開近傍がその元を含むもの）を持つ点 $p\in X$ の全体とする。$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とする。
(1)（貼り合わせ）$\{Y_k\}_{k\in\mathbb N}$ を $X$ の閉集合の列で $X=\bigcup_kY_k$ とする。各 $k$ について、$X$ の閉集合の対 $(D,F)$ に $X$ の部分集合を対応させる写像 $M^{(k)}$ が存在して、$Z:=Y_k$、$M:=M^{(k)}$ として次の (a)–(d) を満たすと仮定する。(a) $M(D,F)\cap F=\emptyset$。(b) $(D\cap Z)\setminus F\subseteq\operatorname{int}M(D,F)$。(c) 閉集合の対の族 $\{(D_i,F_i)\}_{i\in I}$ で $\{D_i\}_{i\in I}$ が CP なら、$\{D_i\cup M(D_i,F_i)\}_{i\in I}$ は閉集合からなる CP 族である。(d) $M(D,F)\cap Z\subseteq\operatorname{cl}\operatorname{int}M(D,F)$。このとき $C_{\mathrm{CP}}(X)=X$ である。
(2)（$F_\sigma$-距離化可能な $M_3$ 空間）$X=\bigcup_{k\in\mathbb N}Y_k$ で、各 $Y_k$ が $X$ の閉集合かつ部分空間として距離化可能（$Y_k=\emptyset$ を許す）ならば、$C_{\mathrm{CP}}(X)=X$ であり、`Proj.IsM1(X)` が成り立つ。

## L-0265 [非形式検証済み/未着手] 証明: ledger/proofs/L-0265.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\\emptyset$ を許す）である。', '(1) では $W\\in\\tau$、$W\\cap K_{\\mathrm{cl}}\\neq\\emptyset$。(2) では $A_H(X)=\\emptyset$。(3) では `¬Proj.IsM1(X)`。(4) では $K_{\\mathrm{cl}}\\neq\\emptyset$。']
位相空間が **$F_\sigma$-距離化可能**とは、その空間の閉集合の可算和 $\bigcup_{k\in\mathbb N}Y_k$ として表され、各 $Y_k$ が部分空間位相で距離化可能であることをいう（$Y_k=\emptyset$ を許す）。空間 $Z$ に対し、$A_H(Z)$、$K_H(Z)=Z\setminus A_H(Z)$、$C_{\mathrm{CP}}(Z)$ は `[L-0188]` の定義、残余核 $R_Z(Z)$ は `[L-0179]`（`[L-0189]`）の定義による。$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とし、$K_{\mathrm{cl}}:=\operatorname{cl}_X(K_H(X))$ とおく。
(1) $W\in\tau$ が $W\cap K_{\mathrm{cl}}\neq\emptyset$ を満たすならば、部分空間 $W\cap K_{\mathrm{cl}}$ は $F_\sigma$-距離化可能でない。
(2) $A_H(X)=\emptyset$ ならば、$X$ の空でない開部分空間はどれも $F_\sigma$-距離化可能でない。
(3) $X$ が $M_1$ 空間でないならば、$R_X(X)\neq\emptyset$ であり、$R_X(X)$ の任意の点の任意の開近傍 $W$ に対し、$W\cap K_{\mathrm{cl}}$ は $F_\sigma$-距離化可能でない。
(4) $K_{\mathrm{cl}}\neq\emptyset$ ならば、$F:=K_{\mathrm{cl}}$ に対して `[L-0243]` の条件 (1)–(3) を満たす族 $\{K_{k,\alpha}:k\in\mathbb N,\ \alpha\in I_k\}$ は存在しない。したがって、`[L-0246]`(1) の仮定と `[L-0252]`(2) の仮定を満たす空間は存在しない。

## L-0266 [非形式検証済み/未着手] 証明: ledger/proofs/L-0266.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\\emptyset$ を許す）である。', '(1) では $O\\in\\tau$ で $K_H(X)\\cap O$ が $\\sigma$-離散である。(2) では $S$ が $\\sigma$-離散で $X\\setminus S\\subseteq A_H(X)$ である。(3) では $X$ が $M_1$ でなく、$A_H(X)$ が稠密で、$\\operatorname{int}_X(\\operatorname{cl}_X(K_H(X)))\\neq\\emptyset$ である。']
$\mathbb N=\{0,1,2,\dots\}$ とする。空間 $Z$ に対し、$A_H(Z)$、$K_H(Z)=Z\setminus A_H(Z)$、$C_{\mathrm{CP}}(Z)$ は `[L-0184]`・`[L-0188]` の定義による。部分集合 $S\subseteq Z$ が **$\sigma$-離散**とは、$S$ が高々可算個の集合 $L_n$ の和で、各 $L_n$ が部分空間位相で離散であることをいう（高々可算集合は $\sigma$-離散である）。$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とする。
(1) $O\in\tau$ で $K_H(X)\cap O$ が $\sigma$-離散ならば、$K_H(X)\cap O=\emptyset$、$O\subseteq C_{\mathrm{CP}}(X)$、かつ部分空間 $(O,\tau_O)$ は $M_1$ 空間である。
(2) $S\subseteq X$ が $\sigma$-離散で、$X\setminus S$ の全点が $A_H(X)$ に属する（たとえば $X\setminus S$ の全点で $X$ が第一可算である）ならば、`Proj.IsM1(X)` が成り立つ。$S$ が閉であることも、$S$ の点についての条件も仮定しない。
(3) $X$ が `¬Proj.IsM1(X)`、$\operatorname{cl}_X(A_H(X))=X$、$U:=\operatorname{int}_X(\operatorname{cl}_X(K_H(X)))\neq\emptyset$ を満たす（`[L-0212]`・`[L-0257]` の仮定）ならば、すべての空でない開集合 $O\subseteq U$ で $K_H(X)\cap O$ は $\sigma$-離散でなく、とくに非可算である。したがって、`[L-0257]` の分岐 (1)(2) の $W$ と分岐 (3) の $U$ のどれについても、その空でない開部分空間 $O$ で $K_H(O)$ が $\sigma$-離散になることはない。

## L-0272 [非形式検証済み/未着手] 証明: ledger/proofs/L-0272.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\\emptyset$ を許す）である。']
空間 $Z$ に対し、$A_H(Z)$、$K_H(Z)=Z\setminus A_H(Z)$、$C_{\mathrm{CP}}(Z)$ は `[L-0188]` の定義、$R_Z(Z)$ は `[L-0189]` の定義による。$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とし、$K:=\operatorname{cl}_X(K_H(X))$ に部分空間位相 $\tau_K$ を入れる。このとき次が成り立つ。
(1) $K_H(X)\subseteq K_H(K)$ であり、$\operatorname{cl}_K(K_H(K))=K$、$\operatorname{int}_K(A_H(K))=\operatorname{int}_K(C_{\mathrm{CP}}(K))=\emptyset$。
(2) `¬Proj.IsM1(X)` ならば、$K\neq\emptyset$ かつ `¬Proj.IsM1(K)`。
(3) $R_X(X)\subseteq R_K(K)$。
(4) 次の (a) と (b) は同値である。(a) すべての $M_3$ 空間は $M_1$ 空間である。(b) $\operatorname{cl}_Y(K_H(Y))=Y$ を満たすすべての空でない $M_3$ 空間 $Y$ は $M_1$ 空間である。
(5) 次の (a′) と (b′) は同値である。(a′) すべての $M_3$ 空間 $X$ で $K_H(X)=\emptyset$。(b′) $\operatorname{cl}_Y(K_H(Y))=Y$ を満たす空でない $M_3$ 空間 $Y$ は存在しない。
(4)(5) は同値を述べるだけで、(a)、(b)、(a′)、(b′) のどれが成り立つかは主張しない。

## L-0273 [非形式検証済み/未着手] 証明: ledger/proofs/L-0273.md
仮定: ['(1) では $(X,\\tau)$ は $M_1$ でない $M_3$ 空間である。(2) は仮定のない同値である。(3) では、$M_1$ でない $M_3$ 空間が存在すると仮定する。']
空間 $Z$ に対し、$A_H(Z)$、$K_H(Z)=Z\setminus A_H(Z)$ は `[L-0188]` の定義、$R_Z(Z)$ は `[L-0189]` の定義による。$F_\sigma$-距離化可能（部分空間として距離化可能な閉集合の可算和であること）は L-0265、$\sigma$-離散（高々可算個の離散部分空間の和であること）は L-0266 の定義による。空でない $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）$Y$ について、次の条件 (N) を考える。
(N) `¬Proj.IsM1(Y)`、$\operatorname{cl}_Y(K_H(Y))=Y$、かつ $Y$ の全ての空でない開集合 $O$ について、部分空間 $O$ は $F_\sigma$-距離化可能でなく、$K_H(Y)\cap O$ は $\sigma$-離散でない（とくに非可算である）。
このとき次が成り立つ。
(1) $(X,\tau)$ が $M_1$ でない $M_3$ 空間ならば、部分空間 $Y:=\operatorname{cl}_X(K_H(X))$ は空でない $M_3$ 空間で (N) を満たす。
(2) $M_1$ でない $M_3$ 空間が存在することと、(N) を満たす空でない $M_3$ 空間が存在することは同値である。
(3) $M_1$ でない $M_3$ 空間が存在するならば、(N) を満たす空でない $M_3$ 空間 $Y$ で、次の (i) または (ii) を満たすものが存在する。(i) $A_H(Y)=\emptyset$。(ii) $\emptyset\neq R_Y(Y)\subseteq\operatorname{cl}_Y(A_H(Y))$。
(N) を満たす空間が存在するかどうかは主張しない。

## X-0027 行き止まり
M_3 空間 (X, \tau) の `[L-0007]` の閉層化写像 G と稠密部分集合 D に対し、任意の閉集合や点は各層 n で \bigcup_{p \in D} G(\{p\}, n) により覆われる。

