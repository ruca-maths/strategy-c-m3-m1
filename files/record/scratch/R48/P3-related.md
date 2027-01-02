## L-0002 [非形式検証済み/形式検証済み] deps=[] 証明: ledger/proofs/L-0002.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。']
任意の位相空間 $(X, \tau)$ が $M_3$ 空間（すなわち $T_1$ 空間であり、かつ各開集合 $U \in \tau$ に開集合列 $\{S(U, n)\}_{n \in \mathbb{N}} \in \tau^{\mathbb{N}}$ を対応させる写像 $S$ で、(i) $U = \bigcup_{n \in \mathbb{N}} S(U, n) = \bigcup_{n \in \mathbb{N}} \overline{S(U, n)}$、(ii) $U \subseteq V \implies \forall n \in \mathbb{N},\ S(U, n) \subseteq S(V, n)$ を満たすものが存在する）であるならば、$(X, \tau)$ は $T_3$ 空間（すなわち $T_1$ 空間かつ正則空間）である。

## L-0005 [非形式検証済み/形式検証済み] deps=[] 証明: ledger/proofs/L-0005.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。', '$Y \\subseteq X$ は部分空間位相 $\\tau_Y = \\{U \\cap Y : U \\in \\tau\\}$ を備える任意の部分集合である。']
任意の位相空間 $(X, \tau)$ が $M_3$ 空間であり、$Y \subseteq X$ が任意の部分集合であるとき、部分空間 $(Y, \tau_Y)$（ここで $\tau_Y := \{U \cap Y : U \in \tau\}$）も $M_3$ 空間である。

## L-0006 [非形式検証済み/形式検証済み] deps=[] 証明: ledger/proofs/L-0006.md
仮定: ['$(X, \\tau)$ は $M_1$ 空間である（SPEC.md §2.4 / Proj.IsM1）。']
任意の位相空間 $(X, \tau)$ が $M_1$ 空間（すなわち $T_3$ 空間（$T_1$ かつ正則）であり、かつ $\sigma$-閉包保存な開基 $\mathcal{B}$ を持つ空間）であるならば、$(X, \tau)$ は $M_3$ 空間である。

## L-0021 [非形式検証済み/形式検証済み] deps=['L-0002', 'L-0007', 'L-0013'] 証明: ledger/proofs/L-0021.md
仮定: ['$(X, \\tau)$ は台集合 $X$ が可算（単射 $f : X \\to \\mathbb{N}$ が存在）な $M_3$ 空間（SPEC.md §2.6 / Proj.IsM3）である。']
台集合 $X$ が可算（有限または可算無限、すなわち単射 $f : X \to \mathbb{N}$ が存在）である任意の $M_3$ 空間 $(X, \tau)$ は、各元が clopen（開かつ閉）集合である $\sigma$-閉包保存開基 $\mathcal{B} = \bigcup_{n \in \mathbb{N}} \mathcal{B}_n$ を持ち、したがって $M_1$ 空間である。

## L-0039 [非形式検証済み/形式検証済み] deps=[] 証明: ledger/proofs/L-0039.md
仮定: ['$\\mathbb{P} = \\mathbb{N}^{\\mathbb{N}}$ は離散空間 $\\mathbb{N}$ の可算積位相空間である。']
$\mathbb{P} := \mathbb{N}^{\mathbb{N}}$ を離散位相を持つ $\mathbb{N} = \{0, 1, 2, \dots\}$ の可算直積空間とし、有限列集合 $\mathbb{N}^{<\mathbb{N}} := \bigcup_{n \in \mathbb{N}} \mathbb{N}^n$（長さ $0$ の空列を $\langle\rangle$ と記す）の各元 $s \in \mathbb{N}^{<\mathbb{N}}$（長さ $|s| \in \mathbb{N}$）に対し基本円筒集合を $[s] := \{x \in \mathbb{P} : \forall i < |s|,\ x(i) = s(i)\}$（とくに $[\langle\rangle] = \mathbb{P}$）とおく。各 $x \in \mathbb{P}$ と $m \in \mathbb{N}$ に対し $x|_m := (x(0), \dots, x(m-1)) \in \mathbb{N}^m$（$x|_0 := \langle\rangle$）とおく。このとき以下が成り立つ：(1) 各 $[s]$（$s \in \mathbb{N}^{<\mathbb{N}}$）は $\mathbb{P}$ の clopen（開かつ閉）集合であり、$\{[s] : s \in \mathbb{N}^{<\mathbb{N}}\}$ は $\mathbb{P}$ の可算開基をなす。また任意の $s, t \in \mathbb{N}^{<\mathbb{N}}$ に対し $[s] \cap [t] \neq \emptyset$ ならば $|s| \le |t| \implies [t] \subseteq [s]$ かつ $|t| \le |s| \implies [s] \subseteq [t]$ が成り立つ；(2)（clopen 分離定理）$\mathbb{P}$ の任意の閉集合 $F$ と開集合 $W$ が $F \subseteq W$ を満たすならば、clopen 集合 $V \subseteq \mathbb{P}$ が存在して $F \subseteq V \subseteq W$ が成り立つ；(3)（コンパクト性特徴付け）部分集合 $K \subseteq \mathbb{P}$ がコンパクトであることと、$K$ が $\mathbb{P}$ の閉集合かつある $b \in \mathbb{N}^{\mathbb{N}}$ が存在して $K \subseteq K_b := \prod_{i \in \mathbb{N}} \{0, \dots, b(i)\}$ となることは同値である。

## L-0061 [非形式検証済み/形式検証済み] deps=['L-0006'] 証明: ledger/proofs/L-0061.md
仮定: ['$(X, \\tau)$ は $M_0$ 空間（clopen 集合からなる $\\sigma$-閉包保存開基を持つ $T_3$ 空間）であり、$F \\subseteq X$ は部分空間位相 $\\tau_F$ を備える任意の部分集合である。']
位相空間 $(X, \tau)$ が $M_0$ 空間（すなわち $T_3$ 空間（$T_1$ かつ正則）であり、かつ各元が clopen（開かつ閉）集合である $\sigma$-閉包保存開基 $\mathcal{B} = \bigcup_{n \in \mathbb{N}} \mathcal{B}_n$ を持つ空間）であり、$F \subseteq X$ を任意の部分集合（部分空間位相 $\tau_F := \{U \cap F : U \in \tau\}$ を備える）とする。このとき部分空間 $(F, \tau_F)$ も $M_0$ 空間であり、特に `Proj.IsM1(F)` および `Proj.IsM3(F)` を満たす。

## L-0068 [非形式検証済み/未着手] deps=['L-0006', 'L-0067'] 証明: ledger/proofs/L-0068.md
仮定: ['$I$ は高々可算集合（空・有限・可算無限を含む）であり、各 $k \\in I$ に対し $(X_k, \\tau_k)$ は $M_0$ 空間である。']
$I$ を任意の高々可算集合（空集合および有限集合を含む）とし、各 $k \in I$ に対して $(X_k, \tau_k)$ が $M_0$ 空間（すなわち $T_3$ 空間であり、かつすべての元が clopen（開かつ閉）集合である $\sigma$-閉包保存開基を持つ空間）であるとする。積位相を備えた積空間 $X := \prod_{k \in I} X_k$ は $M_0$ 空間であり、したがって `Proj.IsM1(X)` かつ `Proj.IsM3(X)` である。

## L-0158 [非形式検証済み/未着手] deps=['L-0002', 'L-0013', 'L-0025', 'L-0035'] 証明: ledger/proofs/L-0158.md
仮定: ['`f : (Z, τ_Z) → (Y, τ_Y)` は閉連続全射である（(2) は一般の `T₁`・単調正規・`σ`-CP 閉ネットワーク空間 `(Y, τ_Y)` についての主張、(3) では `Proj.IsM3(Z)` を仮定する）。']
`(Z, τ_Z), (Y, τ_Y)` を位相空間、`f : Z → Y` を閉連続全射とする（とくに非空閉集合 `M ⊆ Z` に対する閉商空間への商写像 `q : Z → Z / M` を含む）。このとき次が成り立つ：
1. （閉連続全射の閉包公式と飽和核）：任意の `A ⊆ Z` に対し `cl_Y(f(A)) = f(cl_Z(A))`、任意の `B ⊆ Y` に対し `cl_Y(B) = f(cl_Z(f^{-1}(B)))`。また任意の `U ∈ τ_Z` に対し飽和核 `f^#(U) := Y ∖ f(Z ∖ U) = {y ∈ Y : f^{-1}({y}) ⊆ U}` は `τ_Y` に属し、`U₁ ⊆ U₂ ⇒ f^#(U₁) ⊆ f^#(U₂)` および `f^{-1}(f^#(U)) ⊆ U` を満たす。
2. （単調正規＋`σ`-CP 閉ネットワーク `⇒ M₃`）：`(Y, τ_Y)` が `T₁` 空間・単調正規（`[L-0013]` と同様の分離写像 `H_Y` を持つ）・`σ`-CP 閉ネットワーク `ℳ = ⋃_{n ∈ ℕ} ℳ_n` を持つならば、`(Y, τ_Y)` は `M₃` 空間（`Proj.IsM3(Y)`）である。
3. （`M₃` 空間の一般閉連続像の `M₃` 保存）：`Proj.IsM3(Z)` ならば `(Y, τ_Y)` は `Proj.IsM3(Y)`（とくに `[L-0002]` より `T₃` かつ `[L-0025]` よりパラコンパクト）である。

## L-0188 [非形式検証済み/形式検証済み] deps=['L-0004'] 証明: ledger/proofs/L-0188.md
仮定: ['$(X, \\tau)$ は $T_3$ 空間（`SPEC.md` §2.1、$X = \\emptyset$ を許す）である。', '$Y \\subseteq X$ は任意の部分集合であり、(1)(2) では $p \\in \\operatorname{int}_X(Y)$、(3) では $U \\in \\tau$ である。']
任意の位相空間 $(Z, \tau_Z)$ に対し、$A_H(Z) := \{a \in Z : \text{単一 CP 開族 } \mathcal{W}(a) \subseteq \tau_Z \text{ が存在し、} \forall W \in \mathcal{W}(a),\ a \in \operatorname{cl}_Z(W) \land \forall O \in \tau_Z,\ (a \in O \implies \exists W \in \mathcal{W}(a),\ W \subseteq O)\}$、$K_H(Z) := Z \setminus A_H(Z)$、$C_{\mathrm{CP}}(Z) := \{a \in Z : a \text{ は } Z \text{ で単一 CP 開近傍基を持つ}\}$、$E_{\neg\mathrm{CP}}(Z) := Z \setminus C_{\mathrm{CP}}(Z)$ と定める。いま $(X, \tau)$ を $T_3$ 空間（`SPEC.md` §2.1：$T_1$ かつ正則；$X = \emptyset$ を許す）、$Y \subseteq X$ を部分空間位相 $\tau_Y := \{O \cap Y : O \in \tau\}$ を備える任意の部分集合とし、点 $p \in \operatorname{int}_X(Y)$ とする。このとき次が成り立つ：
(1) $p \in A_H(X) \iff p \in A_H(Y)$（同値に $p \in K_H(X) \iff p \in K_H(Y)$）。
(2) $p \in C_{\mathrm{CP}}(X) \iff p \in C_{\mathrm{CP}}(Y)$（同値に $p \in E_{\neg\mathrm{CP}}(X) \iff p \in E_{\neg\mathrm{CP}}(Y)$）。
(3) とくに任意の開集合 $U \in \tau$（部分空間位相 $\tau_U$）に対して、$A_H(U) = A_H(X) \cap U$、$K_H(U) = K_H(X) \cap U$、$C_{\mathrm{CP}}(U) = C_{\mathrm{CP}}(X) \cap U$、および $E_{\neg\mathrm{CP}}(U) = E_{\neg\mathrm{CP}}(X) \cap U$ が成り立つ。

## L-0269 [非形式検証済み/未着手] deps=['L-0039', 'L-0047', 'L-0151', 'L-0184', 'L-0268'] 証明: ledger/proofs/L-0269.md
仮定: ['$X=C_k(\\mathbb P,\\mathbb R)$ はコンパクト開位相を持つ。ほかの仮定はない（ZFC）。']
$\mathbb N=\{0,1,2,\dots\}$、$\mathbb P=\mathbb N^{\mathbb N}$、$X=C_k(\mathbb P,\mathbb R)$（コンパクト開位相、`[L-0047]`）とし、$A_H(X)$、$C_{\mathrm{CP}}(X)$ は `[L-0184]` の定義による。このとき次が成り立つ。
(1) 定数関数 $\mathbf 0$ は $X$ で単一 CP 開近傍基を持つ。すなわち、開集合からなる単一の閉包保存族 $\mathcal U$ で、全ての $U\in\mathcal U$ が $\mathbf 0$ を含み、$\mathbf 0$ の任意の開近傍がある $U\in\mathcal U$ を含むものが存在する。
(2) $C_{\mathrm{CP}}(X)=A_H(X)=X$ であり、`Proj.IsM1(X)` が成り立つ。

## L-0281 [非形式検証済み/形式検証済み] deps=['L-0006', 'L-0151', 'L-0178', 'L-0179', 'L-0184', 'L-0188', 'L-0192', 'L-0280'] 証明: ledger/proofs/L-0281.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\\emptyset$ を許す）である。']
$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とし、$A_H(X)$、$K_H(X)=X\setminus A_H(X)$、$C_{\mathrm{CP}}(X)$ は `[L-0188]`、述語 $I_X(\cdot)$ は `[L-0178]`、残余核 $R_X(X)=X\setminus\bigcup\{W\in\tau:I_X(W)\}$ は `[L-0179]` の定義による。このとき次が成り立つ。
(1) この $X$ について、次の 3 条件は互いに同値である：`Proj.IsM1(X)`（`SPEC.md` §2.4）；$C_{\mathrm{CP}}(X)=X$；$K_H(X)=\emptyset$。
(2) $R_X(X)=\operatorname{cl}_X(K_H(X))$。
（(1) は、与えられた $M_3$ 空間について 3 条件の真偽が一致することを述べるだけで、全ての $M_3$ 空間でこれらが成り立つかどうかは主張しない。$M_1$ 空間は `[L-0006]` より $M_3$ 空間なので、(1) から、$M_1$ 空間の全ての点は単一 CP 開近傍基を持つ。）

## L-0440 [非形式検証済み/未着手] deps=['L-0006', 'L-0142', 'L-0184', 'L-0271', 'L-0280'] 証明: ledger/proofs/L-0440.md
仮定: ['X, Y は M_1 空間', 'A は X の閉集合', 'f : A → Y は連続']
$X,Y$ を $M_1$ 空間（`SPEC.md` §2.4 / `Proj.IsM1`：$T_1$ かつ正則で、$\sigma$-閉包保存開基を持つ空間。空でもよい）、$A\subseteq X$ を閉集合、$f:A\to Y$ を連続写像とする。接着空間 $Z=X\cup_fY$ を、非交和 $X\sqcup Y$ を $a\sim f(a)$（$a\in A$）が生成する同値関係で割った商集合に商位相を入れた空間とする。このとき $Z$ は $M_1$ 空間である。

## L-0540 [非形式検証済み/未着手] deps=['L-0039', 'L-0040', 'L-0049', 'L-0520', 'L-0537'] 証明: ledger/proofs/L-0540.md
仮定: ['$\\mathcal{K} \\subseteq \\mathcal{K}(\\mathbb{P})$ は `[L-0040]` の (a)(b)(c) および条件 $(\\dagger)$ を満たすコンパクトイデアル。', '(1) では $P \\subseteq \\mathbb{P} \\setminus Q_0$ は空でない完全コンパクト集合。', '同ラウンド前提 `[L-0537]`、`Classical.choice`、および `[標準: Baire の範疇定理]`。']
$\mathbb{N} := \{0, 1, 2, \dots\}$、$\mathbb{P} := \mathbb{N}^{\mathbb{N}}$、$Q_0 := \{s^\frown 0^\omega : s \in \mathbb{N}^{<\mathbb{N}}\}$、Cantor–Bendixson 導集合列 $A^{(0)} := A$、$A^{(m+1)} := \{x \in A^{(m)} : x \in \operatorname{cl}_{\mathbb{P}}(A^{(m)} \setminus \{x\})\}$ を `[L-0520]` の定義によるものとする。`[L-0040]` の (a)(b)(c) を満たすコンパクトイデアル $\mathcal{K} \subseteq \mathcal{K}(\mathbb{P})$ が条件
$$(\dagger)\quad \forall L \in \mathcal{K}(\mathbb{P}),\ \bigl(L^{(2)} = \emptyset \implies L \in \mathcal{K}\bigr)$$
を満たすとし、$X := C_{\mathcal{K}}(\mathbb{P}, \mathbb{R})$（基本開近傍 $B(f; K, \varepsilon) := \{g \in C(\mathbb{P}, \mathbb{R}) : \forall x \in K,\ |g(x) - f(x)| < \varepsilon\}$）とおく。さらに $C_{k, j} := [0^k \frown (j+1)]$（$k, j \in \mathbb{N}$）、$P_{\mathrm{fan}} := \{\mathbf{0}\} \cup \{\mathbf{1}_{C_{k, j}} : k, j \in \mathbb{N}\} \subseteq C(\mathbb{P}, \mathbb{R})$（部分空間位相 $\tau_{\mathrm{fan}}$ を $X$ から誘導）とおく。このとき次が成り立つ。
1. $P \subseteq \mathbb{P} \setminus Q_0$ を空でない完全コンパクト集合とし、$\mathcal{I}_{\mathrm{ctbl}}(\mathbb{P}) := \{K \in \mathcal{K}(\mathbb{P}) : K\text{ は高々可算}\}$、$\mathcal{K}_P := \{K \in \mathcal{K}(\mathbb{P}) : K \cap P\text{ は高々可算}\}$、$\mathcal{K}^{(<\omega)} := \{K \in \mathcal{K}(\mathbb{P}) : \exists n \in \mathbb{N},\ K^{(n)} = \emptyset\}$ とおく。$\mathcal{S}_{\mathrm{fn}} = \{C_k(\mathbb{P}, \mathbb{R}),\ C_{\mathcal{I}_{\mathrm{ctbl}}}(\mathbb{P}, \mathbb{R}),\ C_{\mathcal{K}_P}(\mathbb{P}, \mathbb{R}),\ C_{\mathcal{K}^{(<\omega)}}(\mathbb{P}, \mathbb{R})\}$ の全 4 空間のイデアル $\mathcal{K}$ は条件 $(\dagger)$ を満たす。
2. $P_{\mathrm{fan}}$ は $\mathbf{0}$ 以外の全点が孤立点であり、$\mathbf{0}$ において孤立点でなく非第一可算（とくに非距離化可能）であり、$D := P_{\mathrm{fan}} \setminus \{\mathbf{0}\}$ は離散かつ $P_{\mathrm{fan}}$ で稠密である。また $X$ は $P_{\mathrm{fan}}^{\mathbb{N}}$ と同相な閉部分空間 $Y$ を含み、$Y$ は空でない Baire 空間で、$Y$ のいかなる空でない開集合も距離化可能でない。
3. $X$ は $F_\sigma$-距離化可能（部分空間として距離化可能な閉集合の可算和）でない。
4. 完全不連結空間（空でない連結部分集合がすべて 1 点）の任意の族 $\{A_i\}_{i \in S}$（$S$ は空を許す任意集合）と任意の第一可算空間 $B$ に対し、$X$ は $(\prod_{i \in S} A_i) \times B$ に位相埋め込みできない。とくに各 $A_i$ が $M_0$ 空間（`[L-0537]`(3)）である場合も埋め込みできない。

## L-0564 [非形式検証済み/未着手] deps=[] 証明: ledger/proofs/L-0564.md
仮定: ['$(Z, \\tau_Z), (Y, \\tau_Y)$ は Type 0 の任意の位相空間（空空間を許す）。', '$f : Z \\to Y$ は閉連続全射。', '$(Z, \\tau_Z)$ は WAP（主張文の定義）。']
位相空間 $(X, \tau)$ が **WAP** であるとは、$X$ で閉でない任意の部分集合 $A \subseteq X$ に対し、点 $p \in \operatorname{cl}_X(A) \setminus A$ と部分集合 $F \subseteq A$ が存在して $\operatorname{cl}_X(F) = F \cup \{p\}$ を満たすことをいう。いま $(Z, \tau_Z), (Y, \tau_Y) : \mathrm{Type\ 0}$（空空間を許す）を位相空間、$f : Z \to Y$ を閉連続全射とする。もし $(Z, \tau_Z)$ が WAP であるならば、$(Y, \tau_Y)$ も WAP である。（$T_1$ 性・`Proj.IsM3`・繊維のコンパクト性／既約性／離散性・選択公理はいずれも不要。）

## L-0565 [非形式検証済み/未着手] deps=['L-0564'] 証明: ledger/proofs/L-0565.md
仮定: ['$(Z, \\tau_Z), (Y, \\tau_Y)$ は Type 0 の任意の位相空間（空空間を許す）。', '$f : Z \\to Y$ は閉連続全射。', '$(F_n)_{n \\in \\mathbb{N}}$ は $Z$ の閉部分集合列（空集合を許す）で $f(\\bigcup_{n \\in \\mathbb{N}} F_n) = Y$ かつ各 $(F_n, \\tau_{F_n})$ は WAP。']
$(Z, \tau_Z), (Y, \tau_Y) : \mathrm{Type\ 0}$（空空間を許す）を位相空間、$f : Z \to Y$ を閉連続全射とする。$Z$ の閉部分集合の列 $(F_n)_{n \in \mathbb{N}}$（空集合を許す）であって、(i) $f(\bigcup_{n \in \mathbb{N}} F_n) = Y$（特に $Z = \bigcup_{n \in \mathbb{N}} F_n$ の場合を含む）、かつ (ii) 各 $n \in \mathbb{N}$ について部分空間 $(F_n, \tau_{F_n})$ が WAP（`[L-0564]` の定義）であるものが存在するとする。このとき、各 $n \in \mathbb{N}$ について像 $E_n := f(F_n)$ は $Y$ の閉集合であり、部分空間 $(E_n, \tau_{E_n})$ は WAP であり、かつ $Y = \bigcup_{n \in \mathbb{N}} E_n$ が成り立つ。

## L-0566 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0006', 'L-0025', 'L-0158', 'L-0188', 'L-0281', 'L-0397', 'L-0432', 'L-0433', 'L-0435', 'L-0436', 'L-0565'] 証明: ledger/proofs/L-0566.md
仮定: ['$(Z, \\tau_Z), (Y, \\tau_Y)$ は Type 0 の位相空間（空空間を許す）。', '$f : Z \\to Y$ は閉連続全射、`Proj.IsM3(Z)`（`[L-0006]` より `Proj.IsM1(Z)` の場合を含む）。', '$(F_n)_{n \\in \\mathbb{N}}$ は $Z$ の閉部分集合列（空集合を許す）で $f(\\bigcup_{n \\in \\mathbb{N}} F_n) = Y$ かつ各 $F_n$ は WAP・逐次・Fréchet–Urysohn・$k$-空間・第一可算のいずれか。', '`Classical.choice`（補足 (a) および `[L-0158]`(3) 等を経由）。', '項 (1) は `[L-0436]`・`[L-0397]` に非依存。項 (2) で用いる `[L-0436]`(2) は証明手順 2 の `[L-0397]`(b) および手順 4 の `[L-0432]`（さらに `[L-0397]`(c)）を通じて `[L-0397]`（形式検証済み）に依存し、手順 3 で `[L-0435]` も使用する。']
$(Z, \tau_Z), (Y, \tau_Y) : \mathrm{Type\ 0}$（空空間を許す）を位相空間、$f : Z \to Y$ を閉連続全射、`Proj.IsM3(Z)`（特に `[L-0006]` より `Proj.IsM1(Z)` の場合を含む）とする。$Z$ の閉部分集合の列 $(F_n)_{n \in \mathbb{N}}$（空集合を許す）であって、(i) $f(\bigcup_{n \in \mathbb{N}} F_n) = Y$（特に $Z = \bigcup_{n \in \mathbb{N}} F_n$ の場合を含む）、かつ (ii) 各 $n \in \mathbb{N}$ について部分空間 $(F_n, \tau_{F_n})$ が（$n$ ごとに違ってよい）次の 5 条件のいずれか 1 つを満たすものが存在するとする：
- WAP（閉でない任意の $A$ に対し $p \in \operatorname{cl}(A) \setminus A$ と $F \subseteq A$ で $\operatorname{cl}(F) = F \cup \{p\}$ となるものがある）
- 逐次（列閉な部分集合はすべて閉、`[L-0433]` の定義）
- Fréchet–Urysohn（$x \in \operatorname{cl}(B)$ ならば $B$ の点列で $x$ に収束するものがある、`[L-0433]` の定義）
- $k$-空間（すべてのコンパクト部分集合 $C$ で $A \cap C$ が $C$ で閉ならば $A$ は閉、`[L-0433]` の定義）
- 第一可算（各点が可算開近傍基を持つ）
このとき次が成り立つ：
1. `Proj.IsM3(Y)`（`[L-0002]` より $T_3$ かつ `[L-0025]` よりパラコンパクト）であり、$Y = \bigcup_{n \in \mathbb{N}} f(F_n)$ の各 $f(F_n)$ は $Y$ の閉集合かつ WAP である（`[L-0397]` 非依存）。
2. `Proj.IsM1(Y)`、$K_H(Y) = \emptyset$（`[L-0188]` の定義）、かつ $Y$ のすべての閉集合は $Y$ において CP 開外開基を持つ（`[L-0436]`(2) 経由で `[L-0397]` 依存）。
補足として、(a) 第一可算空間は逐次空間であり（空空間を許す）、(b) 逐次空間の任意の商空間は逐次空間である。

## L-0567 [非形式検証済み/未着手] deps=['L-0002', 'L-0006', 'L-0158', 'L-0188', 'L-0281'] 証明: ledger/proofs/L-0567.md
仮定: ['$(Z, \\tau_Z), (Y, \\tau_Y)$ は Type 0 の位相空間（空空間を許す）。', '`Proj.IsM1(Z)` かつ $f : Z \\to Y$ は閉連続全射。', '(1) ではさらに $f$ は開写像。', "`Classical.choice`（任意部分族 $\\mathcal{O}' \\subseteq \\mathcal{O}_n$ の代表 $B_O$ 選択および `[L-0158]` 経由）。"]
$(Z, \tau_Z), (Y, \tau_Y) : \mathrm{Type\ 0}$（空空間を許す）を位相空間、`Proj.IsM1(Z)`、$f : Z \to Y$ を閉連続全射とする。
1. （大域版）もし $f$ がさらに**開写像**（任意の $U \in \tau_Z$ に対し $f(U) \in \tau_Y$）であるならば、`Proj.IsM3(Y)`、`Proj.IsM1(Y)`、および $K_H(Y) = \emptyset$（`[L-0188]`）が成り立つ。
2. （局所版）$O_{\mathrm{open}}(f) := \{y \in Y : \exists W \in \tau_Y,\ y \in W \land f|_{f^{-1}(W)} : (f^{-1}(W), \tau_{f^{-1}(W)}) \to (W, \tau_W)\text{ は開写像}\}$ と定めると、$O_{\mathrm{open}}(f) \subseteq C_{\mathrm{CP}}(Y) \subseteq A_H(Y)$（`[L-0188]` の定義）であり、したがって $K_H(Y) \subseteq Y \setminus O_{\mathrm{open}}(f)$ が成り立つ。
（`[L-0397]` に依存しない。また繊維のコンパクト性・既約性・離散性を一切仮定しない。）

## L-0568 [非形式検証済み/未着手] deps=['L-0002', 'L-0006', 'L-0015', 'L-0019', 'L-0100', 'L-0104', 'L-0108', 'L-0146', 'L-0150', 'L-0157', 'L-0188', 'L-0453', 'L-0530', 'L-0531', 'L-0566'] 証明: ledger/proofs/L-0568.md
仮定: ['$(Z, \\tau_Z)$ は主張文 1〜6 のいずれかの Type 0 空間。', '$(Y, \\tau_Y)$ は Type 0 の任意の位相空間、$f : Z \\to Y$ は任意の閉連続全射。', '`Classical.choice`（および `[L-0566]`(2) 経由の `[L-0436]`(2)・`[L-0397]` 依存）。']
次のいずれかの空間 $(Z, \tau_Z) : \mathrm{Type\ 0}$ と、任意の位相空間 $(Y, \tau_Y) : \mathrm{Type\ 0}$ および任意の閉連続全射 $f : Z \to Y$（繊維のコンパクト性・既約性・離散性を一切仮定しない）に対して、`Proj.IsM3(Y)`、`Proj.IsM1(Y)`、$K_H(Y) = \emptyset$（`[L-0188]`）、および $Y$ の全閉集合の CP 開外開基保有が成り立つ：
1. 任意の第一可算 $M_3$ 空間 $Z$（とくに $B \times \mathbb{N}$；ここで $B$ は `[L-0015]` の蝶ネクタイ空間、$\mathbb{N}$ は離散空間）。
2. 任意の無限集合 $I : \mathrm{Type\ 0}$ に対する CW ハリネズミ $W_I$（`[L-0019]`）。
3. 任意の無限集合 $I : \mathrm{Type\ 0}$ と任意のコンパクト $M_3$ 空間 $K : \mathrm{Type\ 0}$ の直積 $W_I \times K$、ならびに $W_I \times \mathbb{R}$ および $W_\omega \times W_\omega$（$\omega := \mathbb{N}$）。
4. 接着空間 $Z_{\mathrm{adj}}$（`[L-0104]`）。
5. 非 WAP・非逐次・非 Fréchet–Urysohn・非 $k$-空間・非第一可算な `M_1` 空間 $Y_0 := Y(\mathbb{R}, \mathbb{Q}, \mathcal{N}_{\mathbb{Q}})$（`[L-0531]`）。
6. `[L-0108]` の構成 $Z_0(X) := (X \times \{\infty\}) \cup (X \times \mathbb{N})$。ただし $X : \mathrm{Type\ 0}$ は任意の $M_2$ 空間であって、閉部分空間の列 $(E_m)_{m \in \mathbb{N}}$（空を許す）により $X = \bigcup_{m \in \mathbb{N}} E_m$ かつ各 $(E_m, \tau_{E_m})$ が WAP・逐次・Fréchet–Urysohn・$k$-空間・第一可算のいずれかであるもの（とくに $X \in \{\mathbb{R}, B, W_I, Z_{\mathrm{adj}}, Y_0\}$ を含む）。

## X-0217 行き止まり
決定的（方向全体を閉じる）：Type 0 の M_3 空間 Z からの閉連続全射 f : Z → Y において、f(⋃_{n ∈ ℕ} F_n) = Y を満たす閉部分空間列 (F_n)_{n ∈ ℕ}（各 F_n は WAP・逐次・Fréchet–Urysohn・k-空間・第一可算のいずれか）が存在する場合、繊維の非離散性・非コンパクト性を問わず Proj.IsM3(Y) ∧ Proj.IsM1(Y) ∧ K_H(Y) = ∅ となるため、非 M_1 閉連続全射像（K_H(Y) ≠ ∅）の反例源にはならない。とくに B × ℕ（および全第一可算 M_3 空間）、CW ハリネズミ W_I（任意無限 I）、W_I × K（任意コンパクト M_3 空間 K）、W_I × ℝ、W_ω × W_ω、接着空間 Z_adj、Y_0 := Y(ℝ, ℚ, 𝒩_ℚ)、および任意 σ-閉 WAP/逐次/Fréchet–Urysohn/k/第一可算 M_2 空間 X 上の Z_0(X)（[L-0108]）はすべて除外される。
反例/理由: 非存在定理：閉連続全射による WAP 保存（[L-0564], [L-0565]）と [L-0433], [L-0436](2), [L-0281](1) により常に Proj.IsM1(Y) ∧ K_H(Y) = ∅ が従う（[L-0566], [L-0568]）。

## X-0218 行き止まり
決定的（方向全体を閉じる）：Proj.IsM1(Z) からの開閉連続全射 f : Z → Y（繊維任意）、および M_0 空間 Z の互いに素な非空 clopen 集合族 {U_α} を各 1 点に潰す閉商 q : Z → Y（補集合上は単元繊維）からは、Proj.IsM3(Y) ∧ K_H(Y) ≠ ∅ なる空間は決して得られない（後者は q が自動的に開写像となり Y は再び M_0 空間となる）。
反例/理由: 非存在定理：開閉連続全射は σ-CP 開基を直接保存し Proj.IsM1(Y) ∧ K_H(Y) = ∅（[L-0567]）；互いに素な clopen 族縮約閉商は q^{-1}(q(V)) = V ∪ ⋃{U_α : U_α ∩ V ≠ ∅} ∈ τ_Z より開写像となり、q^#(B) の clopen CP 族と [L-0035] の孤立点族により M_0 を保存する（R47-P3/D-L7）。

## X-0219 行き止まり
決定的（方向全体を閉じる）：連結な位相空間 Z（とくに連続道 t ↦ t g により弧状連結な C_k(ℙ, ℝ)）から、|Y| ≥ 2・T_1・Iso(Y) 稠密を満たす空間 Y への連続全射 f : Z → Y は存在しない。
反例/理由: |Y| ≥ 2 かつ Iso(Y) 稠密より y ∈ Iso(Y) をとると、{y} は Y で開かつ T_1 性より閉（clopen）。連続全射 f による原像 f^{-1}({y}) は Z の空でない clopen 集合ゆえ、Z の連結性より f^{-1}({y}) = Z となり f(Z) = {y}、すなわち |Y| = 1 に退化して |Y| ≥ 2 に矛盾する。

