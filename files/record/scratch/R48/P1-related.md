## L-0002 [非形式検証済み/形式検証済み] deps=[] 証明: ledger/proofs/L-0002.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。']
任意の位相空間 $(X, \tau)$ が $M_3$ 空間（すなわち $T_1$ 空間であり、かつ各開集合 $U \in \tau$ に開集合列 $\{S(U, n)\}_{n \in \mathbb{N}} \in \tau^{\mathbb{N}}$ を対応させる写像 $S$ で、(i) $U = \bigcup_{n \in \mathbb{N}} S(U, n) = \bigcup_{n \in \mathbb{N}} \overline{S(U, n)}$、(ii) $U \subseteq V \implies \forall n \in \mathbb{N},\ S(U, n) \subseteq S(V, n)$ を満たすものが存在する）であるならば、$(X, \tau)$ は $T_3$ 空間（すなわち $T_1$ 空間かつ正則空間）である。

## L-0005 [非形式検証済み/形式検証済み] deps=[] 証明: ledger/proofs/L-0005.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。', '$Y \\subseteq X$ は部分空間位相 $\\tau_Y = \\{U \\cap Y : U \\in \\tau\\}$ を備える任意の部分集合である。']
任意の位相空間 $(X, \tau)$ が $M_3$ 空間であり、$Y \subseteq X$ が任意の部分集合であるとき、部分空間 $(Y, \tau_Y)$（ここで $\tau_Y := \{U \cap Y : U \in \tau\}$）も $M_3$ 空間である。

## L-0007 [非形式検証済み/形式検証済み] deps=[] 証明: ledger/proofs/L-0007.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。']
$(X, \tau)$ を $M_3$ 空間とする。このとき、各閉集合 $F \subseteq X$ と $n \in \mathbb{N}$ に開集合 $G(F, n) \in \tau$ を対応させる写像 $G$ が存在して、次をすべて満たす：(1) 各 $G(F, n)$ は開集合であり、$F \subseteq G(F, n+1) \subseteq G(F, n)$；(2) 閉集合 $F_1 \subseteq F_2$ に対し、任意の $n \in \mathbb{N}$ で $G(F_1, n) \subseteq G(F_2, n)$；(3) 任意の閉集合 $F$ に対し $F = \bigcap_{n \in \mathbb{N}} G(F, n) = \bigcap_{n \in \mathbb{N}} \overline{G(F, n)}$；(4) 任意の閉集合 $F \subseteq X$ と任意の $x \in X \setminus F$ に対し、ある $n \in \mathbb{N}$ が存在して $x \notin \overline{\bigcup_{y \in F} G(\{y\}, n)}$ が成り立つ（ここで $T_1$ 性より $\{y\}$ は閉集合である）。

## L-0050 [非形式検証済み/形式検証済み] deps=['L-0007', 'L-0013', 'L-0024', 'L-0035'] 証明: ledger/proofs/L-0050.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）である。', '$\\mathcal{B} \\subseteq \\mathcal{P}(X)$ は閉集合からなる閉包保存（CP）族である。']
$(X, \tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）とし、$\mathcal{B} \subseteq \mathcal{P}(X)$ を閉集合からなる閉包保存（CP）族とする（各 $B \in \mathcal{B}$ は閉集合であり、任意の $\mathcal{B}' \subseteq \mathcal{B}$ に対し $\overline{\bigcup \mathcal{B}'} = \bigcup_{B \in \mathcal{B}'} \overline{B} = \bigcup \mathcal{B}'$ が成り立つ）。このとき、閉集合族 $\mathcal{F}^* \subseteq \mathcal{P}(X)$ と写像 $V : \mathcal{F}^* \to \tau$ が存在して、次をすべて満たす：1. $\mathcal{F}^*$ は $X$ の $\sigma$-離散閉被覆である（すなわち $\mathcal{F}^* = \bigcup_{k \in \mathbb{N}} \mathcal{F}_k^*$ であり、各 $\mathcal{F}_k^*$ は離散閉族（各元が閉集合かつ任意の $z \in X$ に対し高々 1 個の元としか交わらない開近傍が存在）かつ $\bigcup \mathcal{F}^* = X$）。2. $\mathcal{V} := \{V(F) : F \in \mathcal{F}^*\}$ は $X$ の点有限かつ $\sigma$-離散な開被覆であり、すべての $F \in \mathcal{F}^*$ に対して $F \subseteq V(F)$（より強く、任意の $x \in X$ に対し $\{F \in \mathcal{F}^* : x \in V(F)\}$ は有限集合である）。3. すべての $F \in \mathcal{F}^*$ とすべての $B \in \mathcal{B}$ に対して、$F \cap B \neq \emptyset \implies F \subseteq B$ かつ $F \cap B = \emptyset \implies V(F) \cap B = \emptyset$。

## L-0182 [非形式検証済み/形式検証済み] deps=['L-0007', 'L-0146'] 証明: ledger/proofs/L-0182.md
仮定: ['`(X, τ)` は `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）である（`X = ∅` のときは空に真）。']
`(X, τ)` を `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）とする。このとき任意の点 `p ∈ X` は `X` において単一の閉包保存（CP）閉近傍基 `ℬ ⊆ 𝒫(X)`（すなわち、閉集合からなる単一の CP 族 `ℬ` であって、(i) すべての `B ∈ ℬ` で `p ∈ int_X(B)`、かつ (ii) 任意の開集合 `O ∈ τ`（`p ∈ O`）に対しある `B ∈ ℬ` で `B ⊆ O` を満たす族）を持つ。

## L-0184 [非形式検証済み/形式検証済み] deps=['L-0002', 'L-0183'] 証明: ledger/proofs/L-0184.md
仮定: ['`(X, τ)` は `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）である（`X = ∅` を許す）。']
`(X, τ)` を `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）とし、`A_H := {a ∈ X : 単一 CP 開族 𝒲(a) ⊆ τ が存在し、∀ W ∈ 𝒲(a), a ∈ cl_X(W) かつ ∀ O ∈ τ, (a ∈ O ⇒ ∃ W ∈ 𝒲(a), W ⊆ O)}`、`K_H := X ∖ A_H`、`C_{CP} := {a ∈ X : a は X において単一 CP 開近傍基を持つ}`、`E_{¬CP} := X ∖ C_{CP}` とおく。このとき次が成り立つ：(1) `int_X(A_H) ⊆ C_{CP} ⊆ A_H` および同値に `K_H ⊆ E_{¬CP} ⊆ cl_X(K_H)` が成り立つ（したがって `cl_X(E_{¬CP}) = cl_X(K_H)` かつ `int_X(A_H) = int_X(C_{CP}) = X ∖ cl_X(K_H)`）。(2) 任意の閉集合 `F ⊆ X` と任意の点 `p ∈ K_H ∩ F` に対し、`p` が部分空間 `F` で非孤立点（すなわち `p ∈ cl_X(F ∖ {p})`）ならば、`p ∈ cl_X((K_H ∩ F) ∖ {p})` が成り立つ。(3) とくに `K_H` は孤立点を持たない（任意の `p ∈ K_H` で `p ∈ cl_X(K_H ∖ {p})`）。(4) `A_H` は `X` において列閉（sequentially closed）である（すなわち `A_H` 内の点列 `(a_n)_{n ∈ ℕ}` が `p ∈ X` に収束すれば `p ∈ A_H` であり、同値に `K_H` の点に収束する `X` の点列は最終的に `K_H` に属する）。

## L-0188 [非形式検証済み/形式検証済み] deps=['L-0004'] 証明: ledger/proofs/L-0188.md
仮定: ['$(X, \\tau)$ は $T_3$ 空間（`SPEC.md` §2.1、$X = \\emptyset$ を許す）である。', '$Y \\subseteq X$ は任意の部分集合であり、(1)(2) では $p \\in \\operatorname{int}_X(Y)$、(3) では $U \\in \\tau$ である。']
任意の位相空間 $(Z, \tau_Z)$ に対し、$A_H(Z) := \{a \in Z : \text{単一 CP 開族 } \mathcal{W}(a) \subseteq \tau_Z \text{ が存在し、} \forall W \in \mathcal{W}(a),\ a \in \operatorname{cl}_Z(W) \land \forall O \in \tau_Z,\ (a \in O \implies \exists W \in \mathcal{W}(a),\ W \subseteq O)\}$、$K_H(Z) := Z \setminus A_H(Z)$、$C_{\mathrm{CP}}(Z) := \{a \in Z : a \text{ は } Z \text{ で単一 CP 開近傍基を持つ}\}$、$E_{\neg\mathrm{CP}}(Z) := Z \setminus C_{\mathrm{CP}}(Z)$ と定める。いま $(X, \tau)$ を $T_3$ 空間（`SPEC.md` §2.1：$T_1$ かつ正則；$X = \emptyset$ を許す）、$Y \subseteq X$ を部分空間位相 $\tau_Y := \{O \cap Y : O \in \tau\}$ を備える任意の部分集合とし、点 $p \in \operatorname{int}_X(Y)$ とする。このとき次が成り立つ：
(1) $p \in A_H(X) \iff p \in A_H(Y)$（同値に $p \in K_H(X) \iff p \in K_H(Y)$）。
(2) $p \in C_{\mathrm{CP}}(X) \iff p \in C_{\mathrm{CP}}(Y)$（同値に $p \in E_{\neg\mathrm{CP}}(X) \iff p \in E_{\neg\mathrm{CP}}(Y)$）。
(3) とくに任意の開集合 $U \in \tau$（部分空間位相 $\tau_U$）に対して、$A_H(U) = A_H(X) \cap U$、$K_H(U) = K_H(X) \cap U$、$C_{\mathrm{CP}}(U) = C_{\mathrm{CP}}(X) \cap U$、および $E_{\neg\mathrm{CP}}(U) = E_{\neg\mathrm{CP}}(X) \cap U$ が成り立つ。

## L-0194 [非形式検証済み/未着手] deps=['L-0188', 'L-0002', 'L-0004', 'L-0005', 'L-0151', 'L-0184'] 証明: ledger/proofs/L-0194.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X = \\emptyset$ を許す）である。']
$(X, \tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X = \emptyset$ を許す）とする。任意の位相空間 $Z$ に対し、$A_H(Z) := \{a \in Z : \text{単一 CP 開族 } \mathcal{W}(a) \subseteq \tau_Z \text{ が存在し、} \forall W \in \mathcal{W}(a),\ a \in \operatorname{cl}_Z(W) \land \forall O \in \tau_Z,\ (a \in O \implies \exists W \in \mathcal{W}(a),\ W \subseteq O)\}$、$K_H(Z) := Z \setminus A_H(Z)$、$C_{\mathrm{CP}}(Z) := \{a \in Z : a \text{ は } Z \text{ で単一 CP 開近傍基を持つ}\}$ と定める。いま $Y := \operatorname{cl}_X(K_H(X))$、$U := \operatorname{int}_X(Y)$、$V := X \setminus Y$ とおく。このとき次が成り立つ：
(1) $V = \operatorname{int}_X(A_H(X)) = \operatorname{int}_X(C_{\mathrm{CP}}(X))$ は $X$ の開集合であり、部分空間 $(V, \tau_V)$ は $M_1$ 空間（`SPEC.md` §2.4 / `Proj.IsM1`）であって $C_{\mathrm{CP}}(V) = V$ かつ $K_H(V) = \emptyset$ を満たす。
(2) $(U, \tau_U)$ は $X$ の開 $M_3$ 部分空間であり、$K_H(U) = K_H(X) \cap U = K_H(Y) \cap U$、$\operatorname{cl}_U(K_H(U)) = U$、$\operatorname{int}_U(A_H(U)) = \operatorname{int}_U(C_{\mathrm{CP}}(U)) = \emptyset$ を満たす。さらに $U \neq \emptyset$ ならば、$(U, \tau_U)$ は孤立点を持たず、任意の空でない開集合 $W \in \tau_U$（$W \neq \emptyset$）に対し $K_H(W) = K_H(U) \cap W$ は空でなく $W$ で稠密である。
(3)（障害核による二分法帰着）任意の $M_3$ 空間 $(X, \tau)$ に対して、次の (0), (I), (II) のうち少なくとも 1 つが成り立つ：
  - (0) $K_H(X) = \emptyset$ であり、したがって $(X, \tau)$ は $M_1$ 空間である；
  - (I) $U = \operatorname{int}_X(\operatorname{cl}_X(K_H(X)))$ は空でない $M_3$ 空間であって $\operatorname{cl}_U(K_H(U)) = U$（稠密障害核）を満たす；
  - (II) $K_H(X)$ は空でなく $X$ で疎（$\operatorname{int}_X(\operatorname{cl}_X(K_H(X))) = \emptyset$）であり、$V = X \setminus \operatorname{cl}_X(K_H(X))$ は $X$ の稠密な開 $M_1$ 部分空間である。
  したがって、クラス (I) の空間もクラス (II) の空間も存在しないならば、すべての $M_3$ 空間は $M_1$ 空間である。

## L-0254 [非形式検証済み/未着手] deps=['L-0002', 'L-0007', 'L-0024', 'L-0035', 'L-0050', 'L-0182', 'L-0184'] 証明: ledger/proofs/L-0254.md
仮定: ['$(X, \\tau)$ は任意の $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X = \\emptyset$ を許す）である。', '$D \\subseteq A_H(X)$ は任意の部分集合（(2) ではさらに $X$ で稠密）である。']
以下 $\mathbb{N} := \{0, 1, 2, \dots\}$ とし、単一 CP 族・$A_H(X), K_H(X), C_{\mathrm{CP}}(X), E_{\neg\mathrm{CP}}(X)$ は `[L-0184]` の通りに定める。$(X, \tau)$ を任意の $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X = \emptyset$ を許す）、$D \subseteq A_H(X)$ を任意の部分集合（$D = \emptyset$ 許容）、$p \in X$ を任意の点とする。このとき次が成り立つ：(1)（$D$-痕跡 CP 復元定理）閉集合からなる単一 CP 族 $\mathcal{T} \subseteq \mathcal{P}(X)$ が存在して、(i) 全 $T \in \mathcal{T}$ で $T = \operatorname{cl}_X(T \cap D)$、(ii) 全 $T \in \mathcal{T}$ で $p \in T$、(iii) 任意の $O \in \tau$（$p \in O$）に対しある $T \in \mathcal{T}$ で $T \subseteq O$ を満たすならば、$p \in A_H(X)$ である。さらに (ii') 全 $T \in \mathcal{T}$ で $p \in \operatorname{int}_X(T)$ を満たすならば、$p \in C_{\mathrm{CP}}(X)$ である。(2)（稠密 $D \subseteq A_H(X)$ 下の完全特徴付け）さらに $D \subseteq A_H(X)$ が $X$ で稠密（$\operatorname{cl}_X(D) = X$）ならば、任意の $p \in X$ に対し：(2a) $p \in A_H(X) \iff$ 部分集合族 $\mathcal{A} \subseteq \mathcal{P}(X)$ が存在して (a1) 全 $A \in \mathcal{A}$ で $p \in \operatorname{cl}_X(A \cap D)$、(a2) 任意 $O \in \tau$（$p \in O$）に対しある $A \in \mathcal{A}$ で $A \subseteq O$、(a3) $\{\operatorname{cl}_X(A \cap D) : A \in \mathcal{A}\}$ が $X$ の単一 CP 閉族である；(2b) $p \in C_{\mathrm{CP}}(X) \iff$ (a2)(a3) および (a1') 全 $A \in \mathcal{A}$ で $p \in \operatorname{int}_X(\operatorname{cl}_X(A \cap D))$ を満たす部分集合族 $\mathcal{A} \subseteq \mathcal{P}(X)$ が存在する；(2c) 任意の $p \in E_{\neg\mathrm{CP}}(X)$ に対し、$X$ における $p$ のいかなる閉近傍基 $\mathcal{B}_p$（単一 CP 不問）をとっても、閉集合族 $\{\operatorname{cl}_X(B \cap D) : B \in \mathcal{B}_p\}$ は $X$ の単一 CP 族ではない（とくに $p$ は正則閉単一 CP 閉近傍基を持たない）。(3)（`[L-0183]` の回収）閉集合 $K \subseteq X$ と点 $p \in X$ が $K \setminus \{p\} \subseteq A_H(X)$ かつ $p \in \operatorname{cl}_X(K \setminus \{p\})$ を満たすならば $p \in A_H(X)$ であり、さらに $p \in \operatorname{int}_X(K)$ ならば $p \in C_{\mathrm{CP}}(X)$ である。

## L-0272 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0178', 'L-0179', 'L-0184', 'L-0188', 'L-0189', 'L-0192', 'L-0271'] 証明: ledger/proofs/L-0272.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\\emptyset$ を許す）である。']
空間 $Z$ に対し、$A_H(Z)$、$K_H(Z)=Z\setminus A_H(Z)$、$C_{\mathrm{CP}}(Z)$ は `[L-0188]` の定義、$R_Z(Z)$ は `[L-0189]` の定義による。$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とし、$K:=\operatorname{cl}_X(K_H(X))$ に部分空間位相 $\tau_K$ を入れる。このとき次が成り立つ。
(1) $K_H(X)\subseteq K_H(K)$ であり、$\operatorname{cl}_K(K_H(K))=K$、$\operatorname{int}_K(A_H(K))=\operatorname{int}_K(C_{\mathrm{CP}}(K))=\emptyset$。
(2) `¬Proj.IsM1(X)` ならば、$K\neq\emptyset$ かつ `¬Proj.IsM1(K)`。
(3) $R_X(X)\subseteq R_K(K)$。
(4) 次の (a) と (b) は同値である。(a) すべての $M_3$ 空間は $M_1$ 空間である。(b) $\operatorname{cl}_Y(K_H(Y))=Y$ を満たすすべての空でない $M_3$ 空間 $Y$ は $M_1$ 空間である。
(5) 次の (a′) と (b′) は同値である。(a′) すべての $M_3$ 空間 $X$ で $K_H(X)=\emptyset$。(b′) $\operatorname{cl}_Y(K_H(Y))=Y$ を満たす空でない $M_3$ 空間 $Y$ は存在しない。
(4)(5) は同値を述べるだけで、(a)、(b)、(a′)、(b′) のどれが成り立つかは主張しない。

## L-0277 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0050', 'L-0182', 'L-0188', 'L-0254'] 証明: ledger/proofs/L-0277.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）である。', '(1) では $A\\subseteq X$、$s\\in\\operatorname{cl}A\\setminus A$（したがって $A\\neq\\emptyset$）である。', '(2) では $s\\in K_H(X)\\cap\\operatorname{cl}A_H(X)$ である。']
空間 $Z$ に対し、$A_H(Z)$ と $K_H(Z)=Z\setminus A_H(Z)$ は `[L-0188]` の定義による。$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）とし、部分集合には部分空間位相を入れる。$\operatorname{cl}$ は $X$ でとる。
(1)（間引き）$A\subseteq X$、$s\in\operatorname{cl}A\setminus A$ とする。このとき、集合 $D\subseteq A$ と開集合 $G\in\tau$ で $A\subseteq G$ となるものが存在し、$H:=\operatorname{cl}D$ とおくと次が成り立つ。(a) $s\in H$。(b) $H\cap G=D$。(c) 部分空間 $H$ の孤立点の集合はちょうど $D$ で、$D$ は $H$ で稠密である。(d) $H\setminus D=H\setminus G$ は $X$ の閉集合で、$s$ を含み、$A$ と交わらない。
(2)（条件 (D) の閉部分空間）$s\in K_H(X)\cap\operatorname{cl}A_H(X)$ とする。このとき $X$ の閉集合 $H$ で $s\in H$ となるものが存在し、部分空間 $H$ は空でない $M_3$ 空間（`Proj.IsM3(H)`）で、$H$ の孤立点の集合を $I$ とすると、$I=H\cap A_H(X)$ は $H$ で稠密であり、$A_H(H)=I$、$K_H(H)=H\setminus I=H\cap K_H(X)\ni s$ が成り立つ。$H\setminus I$ は $X$ の閉集合である。
（(2) の仮定を満たす $X$ と $s$ が存在するかどうかは主張しない。）

## L-0281 [非形式検証済み/形式検証済み] deps=['L-0006', 'L-0151', 'L-0178', 'L-0179', 'L-0184', 'L-0188', 'L-0192', 'L-0280'] 証明: ledger/proofs/L-0281.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\\emptyset$ を許す）である。']
$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とし、$A_H(X)$、$K_H(X)=X\setminus A_H(X)$、$C_{\mathrm{CP}}(X)$ は `[L-0188]`、述語 $I_X(\cdot)$ は `[L-0178]`、残余核 $R_X(X)=X\setminus\bigcup\{W\in\tau:I_X(W)\}$ は `[L-0179]` の定義による。このとき次が成り立つ。
(1) この $X$ について、次の 3 条件は互いに同値である：`Proj.IsM1(X)`（`SPEC.md` §2.4）；$C_{\mathrm{CP}}(X)=X$；$K_H(X)=\emptyset$。
(2) $R_X(X)=\operatorname{cl}_X(K_H(X))$。
（(1) は、与えられた $M_3$ 空間について 3 条件の真偽が一致することを述べるだけで、全ての $M_3$ 空間でこれらが成り立つかどうかは主張しない。$M_1$ 空間は `[L-0006]` より $M_3$ 空間なので、(1) から、$M_1$ 空間の全ての点は単一 CP 開近傍基を持つ。）

## L-0375 [非形式検証済み/未着手] deps=['L-0005', 'L-0188', 'L-0291', 'L-0321'] 証明: ledger/proofs/L-0375.md
仮定: ['$Y$ は $M_3$ 空間。', '$E$ は $Y$ の孤立点からなる任意の集合。']
$A_H(Z)$ は [L-0188] の定義（開集合の閉包保存（CP）族 $\mathcal W$ で、全ての $W\in\mathcal W$ が $a\in\operatorname{cl}W$ を満たし、$a$ の任意の開近傍がある元を含むものがある点 $a\in Z$ の全体）とし、$K_H(Z):=Z\setminus A_H(Z)$ とする。$Y$ を $M_3$ 空間（`SPEC.md` §2.6）、$I$ を孤立点の全体、$E\subseteq I$ を任意の部分集合（空を許す）とし、$Z:=\operatorname{cl}E$、$F:=Z\setminus E$ に部分空間位相を入れる。このとき次が成り立つ。
(1) $F$ は $Y$ の閉集合で、$F\subseteq Y\setminus I$。
(2) $A_H(Z)\subseteq A_H(Y)$。
(3) $A_H(F)\subseteq A_H(Y)$。
(4) $p\in K_H(Y)\cap\operatorname{cl}E$ ならば、$p\in F$ かつ $p\in K_H(F)$。

## L-0400 [非形式検証済み/未着手] deps=['L-0370', 'L-0397'] 証明: ledger/proofs/L-0400.md
仮定: ['位相空間は Type 0']
位相空間は `Type 0` のものとする。CP とは閉包保存（任意の部分族の和の閉包が各元の閉包の和に等しい）をいう。性質 (P) は [L-0370] の定義（全ての開集合 $O$ と $p\in\operatorname{cl}O\setminus O$ に対し、閉集合の CP 族 $\mathcal B_0$ で、$p$ の任意の開近傍 $U$ に $p\in B\subseteq U$ となる元があり、全ての元が $B=\operatorname{cl}(B\cap O)$ を満たすものがある）とする。次が成り立つ。(1)（(H15)）(P) を持つ $M_3$ 空間は全て $M_1$ 空間である。(2) 「全ての $M_3$ 空間は $M_1$ 空間である」（`SPEC.md` §1 の肯定命題）と「孤立点の全体が稠密な $M_3$ 空間は全て $M_1$ 空間である」は同値である。(2) は (H15) を仮定しない同値であり、どちらの命題の真偽も主張しない。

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

## L-0529 [非形式検証済み/未着手] deps=['L-0002', 'L-0184', 'L-0188', 'L-0254', 'L-0281', 'L-0376', 'L-0397', 'L-0400', 'L-0432', 'L-0433', 'L-0446'] 証明: ledger/proofs/L-0529.md
仮定: ['Classical.choice（(3) の第一可算性否定における点列選択）。']
Type 0 の位相空間 (Y, τ_Y) について A_H(Y), K_H(Y) は [L-0188]（[L-0184] の定義と字義どおり一致）、Iso(Y) := {y ∈ Y : {y} ∈ τ_Y}、δ(A) := A ∪ {p ∈ Y : ∃ E ⊆ A, p ∈ cl_Y(E) ⊆ E ∪ {p}}（[L-0376]）、WAP は [L-0432]、逐次・Fréchet–Urysohn・k-空間は [L-0433]、Φ（全 Type 0 M_3 空間が M_1）・Ψ（Iso(Y) が稠密な全 Type 0 M_3 空間が M_1）は [L-0400](2)（[L-0446] と同じ）に従う。強形 𝒮 := (∃ (Y, τ_Y) : Type 0, Proj.IsM3(Y) ∧ cl_Y(Iso(Y)) = Y ∧ A_H(Y) ⊊ Y ∧ ∀ p ∈ K_H(Y), ∀ E ⊆ A_H(Y), ¬(p ∈ cl_Y(E) ⊆ E ∪ {p})) とおく。このとき次が成り立つ。(1) 任意の Type 0 の M_3 空間 (Y, τ_Y) において δ(A_H(Y)) = A_H(Y)、すなわち ∀ p ∈ K_H(Y), ∀ E ⊆ A_H(Y), ¬(p ∈ cl_Y(E) ⊆ E ∪ {p})（Y = ∅ を許す）。(2) 𝒮 ⇔ ¬Ψ。とくに [L-0400](2)（または [L-0397] を仮定した [L-0446](2)）の下では 𝒮 ⇔ ¬Φ。(3) Type 0 の M_3 空間 (Y, τ_Y) が cl_Y(Iso(Y)) = Y、Iso(Y) ⊊ Y、および ∀ p ∈ Y ∖ Iso(Y), ∀ E ⊆ Iso(Y), ¬(p ∈ cl_Y(E) ⊆ E ∪ {p}) を満たすならば、Y は WAP でなく、逐次空間・Fréchet–Urysohn 空間・k-空間・第一可算空間のいずれでもない。

## L-0557 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0184', 'L-0188', 'L-0254', 'L-0277', 'L-0281', 'L-0375'] 証明: ledger/proofs/L-0557.md
仮定: ['$(Y, \\tau_Y)$ は Type 0 の $M_3$ 空間（`Proj.IsM3(Y)`、$Y = \\emptyset$ を許す）。', '(1) では $E \\subseteq A_H(Y)$ かつ $H := \\operatorname{cl}_Y(E) \\setminus E \\subseteq K_H(Y)$（$H = \\emptyset$ を許す）。', '(2) では $p \\in K_H(Y)$ および $U \\in \\tau_Y$（$p \\in U$）。', '`Classical.choice`（`[L-0254]`・`[L-0277]` 等を経由）。']
位相空間は Type 0 とし、部分空間位相は $\tau_S := \{O \cap S : O \in \tau_Y\}$、$M_3$ 空間（`Proj.IsM3`）と $M_1$ 空間（`Proj.IsM1`）は `SPEC.md` §2.6・§2.4、$A_H(Z)$ および $K_H(Z) := Z \setminus A_H(Z)$ は `[L-0188]`（`[L-0184]` と字義どおり一致）の定義とする。$(Y, \tau_Y)$ を Type 0 の $M_3$ 空間（$Y = \emptyset$ を許す）とする。
1. $E \subseteq A_H(Y)$ とし、$H := \operatorname{cl}_Y(E) \setminus E \subseteq K_H(Y)$ とおく。このとき、任意の $s \in H$ に対し、部分集合 $F \subseteq H$ が存在して、$F$ は $Y$ の閉集合、$s \in F$、部分空間 $(F, \tau_F)$ は空でない $M_3$ 空間、かつ $A_H(F) = \emptyset$（同値に $K_H(F) = F$）を満たす（$Y = \emptyset$ や $H = \emptyset$ のときは空に真）。
2. $p \in K_H(Y)$ および $U \in \tau_Y$（$p \in U$）とする。このとき次が成り立つ：
- (2a) 部分集合 $C \subseteq K_H(Y) \cap U$ が存在して、$C$ は $Y$ の閉集合（したがって $K_H(Y) \cap U$ および $\operatorname{cl}_Y(K_H(Y)) \cap U$ の閉集合）、$p \in C$、$(C, \tau_C)$ は空でない $M_3$ 空間、かつ $p \in K_H(C)$（とくに $K_H(C) \neq \emptyset$ かつ $\neg\mathrm{Proj.IsM1}(C)$）を満たす。
- (2b) 部分空間 $L \subseteq K_H(Y) \cap U$ が存在して、$p \in L$、$(L, \tau_L)$ は空でない $M_3$ 空間、かつ $A_H(L) = \emptyset$（同値に $K_H(L) = L$）を満たす。さらに $p \in \operatorname{cl}_Y(A_H(Y))$ のときは $L$ を $K_H(Y) \cap U$ の閉集合にとることができ、$p \notin \operatorname{cl}_Y(A_H(Y))$ のときは $L$ を $Y$ の開集合（したがって $K_H(Y) \cap U$ の開集合）にとることができる。

## L-0558 [非形式検証済み/未着手] deps=['L-0002', 'L-0013', 'L-0035', 'L-0433'] 証明: ledger/proofs/L-0558.md
仮定: ['(1) では $Z$ は Čech 完備空間（定義は主張文通り）。', '(2) では $Z$ は局所コンパクト Hausdorff 空間（定義は主張文通り）。', '(3) では $(Z, \\tau_Z)$ は Type 0 の $M_3$ 空間（$Z = \\emptyset$ を許す）。', '`Classical.choice`、`[標準: Tietze の拡張定理]`、`[標準: 可算個の有限集合の和は高々可算]`。']
位相空間の用語を次の通り定める：$Z$ が **Čech 完備**とは、あるコンパクト Hausdorff 空間 $K$ とその開集合列 $\{G_n\}_{n \in \mathbb{N}}$ が存在して $Z$ が部分空間 $\bigcap_{n \in \mathbb{N}} G_n$ に同相であることをいう；$Z$ が **局所コンパクト**とは、各 $x \in Z$ に対し $V \in \tau_Z$ とコンパクト部分集合 $K \subseteq Z$ で $x \in V \subseteq K$ となるものが存在することをいう；$Z$ が **可算コンパクト**とは、$Z$ の任意の可算開被覆が有限部分被覆を持つことをいう；$Z$ が **擬コンパクト**とは、任意の連続関数 $f : Z \to \mathbb{R}$ が有界（$\exists M \in \mathbb{R},\ \forall x \in Z,\ |f(x)| \le M$）であることをいう；**$k$-空間**は `[L-0433]`(c) の定義（任意の部分集合 $A \subseteq Z$ は、すべてのコンパクト部分集合 $C \subseteq Z$ で $A \cap C$ が $C$ で閉ならば $Z$ で閉）による。このとき次が成り立つ：
1. $Z$ が Čech 完備（とくにコンパクト Hausdorff 空間）ならば、$Z$ は $k$-空間であり、$Z$ の任意の閉部分空間もまた Čech 完備（したがって $k$-空間）である。
2. $Z$ が局所コンパクト Hausdorff 空間ならば、$Z$ は $k$-空間であり、$Z$ の任意の閉部分空間もまた局所コンパクト Hausdorff 空間（したがって $k$-空間）である。
3. $(Z, \tau_Z)$ が Type 0 の $M_3$ 空間（`Proj.IsM3(Z)`、$Z = \emptyset$ を許す）ならば、(i) $Z$ はコンパクト、(ii) $Z$ は可算コンパクト、(iii) $Z$ は擬コンパクト、の 3 条件は互いに同値である。

## L-0559 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0184', 'L-0188', 'L-0232', 'L-0236', 'L-0265', 'L-0266', 'L-0281', 'L-0432', 'L-0433', 'L-0436', 'L-0558'] 証明: ledger/proofs/L-0559.md
仮定: ['クラス $\\mathcal{E}$ は主張文 (e1)〜(e7) の定義の通り（WAP は `[L-0432]`、逐次・Fréchet–Urysohn・$k$-空間は `[L-0433]`、可算コンパクト・擬コンパクトは `[L-0558]`）。', '(2) では $(C, \\tau_C)$ は Type 0 の $M_3$ 空間で $K_H(C) \\neq \\emptyset$。', '(3) では $(L, \\tau_L)$ は空でない Type 0 の $M_3$ 空間で $A_H(L) = \\emptyset$。', '`Classical.choice` および `[標準: 距離空間の開球族は可算開近傍基]`。なお `(3c)` の `[L-0265]`(2) は台帳上で推移的に Nagata–Smirnov の距離化定理および A. H. Stone の定理に依存する（前提つき合格）。また `(2a)` の `[L-0436]`(2) は台帳上で `[L-0397]`（形式検証済み）および `[L-0435]` に依存する。']
位相空間 $(Z, \tau_Z)$ がクラス **$\mathcal{E}$** に属するとは、次の (e1)〜(e7) のうち少なくとも 1 つを満たすことをいう：
- (e1) WAP（`[L-0432]` の定義）；
- (e2) 逐次空間（`[L-0433]`(a) の定義）；
- (e3) Fréchet–Urysohn 空間（`[L-0433]`(b) の定義）；
- (e4) $k$-空間（`[L-0433]`(c) の定義；`[L-0558]`(1)(2) よりコンパクト Hausdorff・局所コンパクト Hausdorff・Čech 完備空間をすべて含む）；
- (e5) 第一可算；
- (e6) 距離化可能；
- (e7) 可算コンパクト、または擬コンパクト（定義は `[L-0558]` の通り）。
また $K_H(Z), A_H(Z), C_{\mathrm{CP}}(Z)$ は `[L-0188]` の定義（`[L-0184]` と一致）、`Proj.IsM3`・`Proj.IsM1` は `SPEC.md` §2.6・§2.4 とする。このとき次が成り立つ：
1. （閉部分空間への遺伝）(e1), (e2), (e3), (e4), (e5), (e6), および (e7) の可算コンパクト性は任意の位相空間の閉部分空間に遺伝する。さらに周囲空間 $(Z, \tau_Z)$ が Type 0 の $M_3$ 空間であれば、(e7) の擬コンパクト性も閉部分空間に遺伝する（すなわち $Z$ が $M_3$ 空間かつクラス $\mathcal{E}$ ならば、$Z$ の任意の閉部分空間もクラス $\mathcal{E}$ である）。
2. （$K_H(C) \neq \emptyset$ な $M_3$ 空間からの除外）$(C, \tau_C)$ を Type 0 の $M_3$ 空間とし、$K_H(C) \neq \emptyset$（とくに $C \neq \emptyset$）とする。このとき：
- (2a) $C = \bigcup_{n \in \mathbb{N}} M_n$ であって各 $M_n$ が $C$ の閉集合かつクラス $\mathcal{E}$ に属する（$M_n = \emptyset$ を許し、(e1)〜(e7) のどれを満たすかは $n$ ごとに異なってよい）という表示は存在しない。
- (2b) $C$ は $\sigma$-コンパクト、$\sigma$-可算コンパクト、$\sigma$-擬コンパクトのいずれでもない（各片が $C$ で閉であることも仮定しない）。
- (2c) $C$ は $\sigma$-離散（`[L-0266]` の定義：高々可算個の離散部分空間の和；とくに有限集合・高々可算集合・離散空間）ではない。
3. （$A_H(L) = \emptyset$ な空でない $M_3$ 空間からの強除外）$(L, \tau_L)$ を空でない Type 0 の $M_3$ 空間とし、$A_H(L) = \emptyset$（すなわち $K_H(L) = L$）とする。このとき (2a), (2b), (2c) が $C := L$ で成立することに加えて：
- (3a) いかなる点 $x \in L$ においても $L$ は第一可算でない（とくに $L$ は第一可算・距離化可能・局所距離化可能のいずれでもない）。
- (3b) いかなる点 $x \in L$ も、クラス $\mathcal{E}$ に属する $L$ での近傍（閉近傍である必要はない）を持たない（とくに $L$ はいかなる点でも局所コンパクト・局所 Čech 完備・局所 $k$-空間・局所逐次・局所 Fréchet–Urysohn・局所 WAP でない）。
- (3c) $L$ のいかなる空でない開部分空間 $W \subseteq L$ も $F_\sigma$-距離化可能（`[L-0265]` の定義：相対閉な距離化可能部分空間の可算和）ではない（とくに $L$ 自身も $F_\sigma$-距離化可能でない）。
- (3d) $L$ は $L$ において第一類（痩）空間であり、$L$ のいかなる空でない開部分空間 $W \subseteq L$ も、$W$ で稠密かつ Baire な部分空間 $M \subseteq W$ を含まない（第一類・Baire の定義は `[L-0232]`・`[L-0236]` に従う）。

## X-0214 行き止まり
決定的（方向全体を閉じる）：Type 0 の M_3 空間 Y において、E ⊆ A_H(Y) の空でない高次 δ 境界 H := cl_Y(E) ∖ E ⊆ K_H(Y)（または空でない H ∩ U、U ∈ τ_Y）、および任意の p ∈ K_H(Y) と U ∈ τ_Y（p ∈ U）に対する局所領域 K_H(Y) ∩ U のいずれも、クラス ℰ（WAP・逐次・Fréchet–Urysohn・k-空間［コンパクト Hausdorff・局所コンパクト Hausdorff・Čech 完備を含む］・第一可算・距離化可能・可算コンパクト・擬コンパクト）の相対閉部分空間の可算和・σ-コンパクト・σ-可算コンパクト・σ-擬コンパクト・σ-離散（有限・高々可算・閉離散を含む）・相対閉 F_σ-距離化可能・1 点でも第一可算・1 点でも ℰ 近傍を持つ空間のいずれにもなり得ない。
反例/理由: 非存在定理：S := H ∩ U または S := K_H(Y) ∩ U から [L-0557] により A_H(F) = ∅ の閉核 F または K_H(C) ≠ ∅ の閉核 C を抽出し、[L-0558], [L-0559] により上記全クラスと矛盾する（なお非相対閉な距離化可能可算和や一般の非クラス ℰ な閉 M_1 2 個の和は本結果の範囲外）。

## X-0215 行き止まり
方法の限界：強形 𝒮 の下に追加仮定として「K_cl := cl_Y(K_H(Y)) が疎閉集合（int_Y(K_cl) = ∅）である」ことを課すだけでは元の問題 Ψ から狭まらない。
反例/理由: 任意の Type 0 の M_3 空間 Y で cl_Y(Iso(Y)) = Y ならば Iso(Y) ⊆ C_CP(Y) ⊆ A_H(Y) かつ Iso(Y) は開集合ゆえ K_cl ⊆ Y ∖ Iso(Y)、よって int_Y(K_cl) ⊆ int_Y(Y ∖ Iso(Y)) = Y ∖ cl_Y(Iso(Y)) = ∅ が自動的に成立するため、疎 K_cl 版命題 Ψ_nd は Ψ と無条件同値である。

## X-0216 行き止まり
方法の限界：強形 𝒮 空間の CP 痕跡破綻 witness 構成（R47-P1/D-L6(2)）において、[L-0254](2c) の稠密集合 D として A_H(Y) ではなく Iso(Y) を選ぶ方法では、破綻点 q が K_H(Y) に属すること（q ∈ K_H(Y)）を導けない。
反例/理由: D := Iso(Y) を選ぶと q ∈ cl_Y(E_q) ∖ E_q ⊆ Y ∖ Iso(Y) までしか従わず、q ∈ A_H(Y) ∖ Iso(Y) に落ちる可能性を排除できない（R47-P1 では D := A_H(Y) に切り替えることで q ∈ K_H(Y) を得ている）。

