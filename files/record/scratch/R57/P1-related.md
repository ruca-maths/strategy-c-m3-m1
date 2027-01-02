# R57-P1 の関係する補題と行き止まり（台帳の全文を機械で転記）

## L-0188 [非形式検証済み/形式検証済み]
任意の位相空間 $(Z, \tau_Z)$ に対し、$A_H(Z) := \{a \in Z : \text{単一 CP 開族 } \mathcal{W}(a) \subseteq \tau_Z \text{ が存在し、} \forall W \in \mathcal{W}(a),\ a \in \operatorname{cl}_Z(W) \land \forall O \in \tau_Z,\ (a \in O \implies \exists W \in \mathcal{W}(a),\ W \subseteq O)\}$、$K_H(Z) := Z \setminus A_H(Z)$、$C_{\mathrm{CP}}(Z) := \{a \in Z : a \text{ は } Z \text{ で単一 CP 開近傍基を持つ}\}$、$E_{\neg\mathrm{CP}}(Z) := Z \setminus C_{\mathrm{CP}}(Z)$ と定める。いま $(X, \tau)$ を $T_3$ 空間（`SPEC.md` §2.1：$T_1$ かつ正則；$X = \emptyset$ を許す）、$Y \subseteq X$ を部分空間位相 $\tau_Y := \{O \cap Y : O \in \tau\}$ を備える任意の部分集合とし、点 $p \in \operatorname{int}_X(Y)$ とする。このとき次が成り立つ：
(1) $p \in A_H(X) \iff p \in A_H(Y)$（同値に $p \in K_H(X) \iff p \in K_H(Y)$）。
(2) $p \in C_{\mathrm{CP}}(X) \iff p \in C_{\mathrm{CP}}(Y)$（同値に $p \in E_{\neg\mathrm{CP}}(X) \iff p \in E_{\neg\mathrm{CP}}(Y)$）。
(3) とくに任意の開集合 $U \in \tau$（部分空間位相 $\tau_U$）に対して、$A_H(U) = A_H(X) \cap U$、$K_H(U) = K_H(X) \cap U$、$C_{\mathrm{CP}}(U) = C_{\mathrm{CP}}(X) \cap U$、および $E_{\neg\mathrm{CP}}(U) = E_{\neg\mathrm{CP}}(X) \cap U$ が成り立つ。

## L-0254 [非形式検証済み/形式検証済み]
以下 $\mathbb{N} := \{0, 1, 2, \dots\}$ とし、単一 CP 族・$A_H(X), K_H(X), C_{\mathrm{CP}}(X), E_{\neg\mathrm{CP}}(X)$ は `[L-0184]` の通りに定める。$(X, \tau)$ を任意の $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X = \emptyset$ を許す）、$D \subseteq A_H(X)$ を任意の部分集合（$D = \emptyset$ 許容）、$p \in X$ を任意の点とする。このとき次が成り立つ：(1)（$D$-痕跡 CP 復元定理）閉集合からなる単一 CP 族 $\mathcal{T} \subseteq \mathcal{P}(X)$ が存在して、(i) 全 $T \in \mathcal{T}$ で $T = \operatorname{cl}_X(T \cap D)$、(ii) 全 $T \in \mathcal{T}$ で $p \in T$、(iii) 任意の $O \in \tau$（$p \in O$）に対しある $T \in \mathcal{T}$ で $T \subseteq O$ を満たすならば、$p \in A_H(X)$ である。さらに (ii') 全 $T \in \mathcal{T}$ で $p \in \operatorname{int}_X(T)$ を満たすならば、$p \in C_{\mathrm{CP}}(X)$ である。(2)（稠密 $D \subseteq A_H(X)$ 下の完全特徴付け）さらに $D \subseteq A_H(X)$ が $X$ で稠密（$\operatorname{cl}_X(D) = X$）ならば、任意の $p \in X$ に対し：(2a) $p \in A_H(X) \iff$ 部分集合族 $\mathcal{A} \subseteq \mathcal{P}(X)$ が存在して (a1) 全 $A \in \mathcal{A}$ で $p \in \operatorname{cl}_X(A \cap D)$、(a2) 任意 $O \in \tau$（$p \in O$）に対しある $A \in \mathcal{A}$ で $A \subseteq O$、(a3) $\{\operatorname{cl}_X(A \cap D) : A \in \mathcal{A}\}$ が $X$ の単一 CP 閉族である；(2b) $p \in C_{\mathrm{CP}}(X) \iff$ (a2)(a3) および (a1') 全 $A \in \mathcal{A}$ で $p \in \operatorname{int}_X(\operatorname{cl}_X(A \cap D))$ を満たす部分集合族 $\mathcal{A} \subseteq \mathcal{P}(X)$ が存在する；(2c) 任意の $p \in E_{\neg\mathrm{CP}}(X)$ に対し、$X$ における $p$ のいかなる閉近傍基 $\mathcal{B}_p$（単一 CP 不問）をとっても、閉集合族 $\{\operatorname{cl}_X(B \cap D) : B \in \mathcal{B}_p\}$ は $X$ の単一 CP 族ではない（とくに $p$ は正則閉単一 CP 閉近傍基を持たない）。(3)（`[L-0183]` の回収）閉集合 $K \subseteq X$ と点 $p \in X$ が $K \setminus \{p\} \subseteq A_H(X)$ かつ $p \in \operatorname{cl}_X(K \setminus \{p\})$ を満たすならば $p \in A_H(X)$ であり、さらに $p \in \operatorname{int}_X(K)$ ならば $p \in C_{\mathrm{CP}}(X)$ である。

## L-0281 [非形式検証済み/形式検証済み]
$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とし、$A_H(X)$、$K_H(X)=X\setminus A_H(X)$、$C_{\mathrm{CP}}(X)$ は `[L-0188]`、述語 $I_X(\cdot)$ は `[L-0178]`、残余核 $R_X(X)=X\setminus\bigcup\{W\in\tau:I_X(W)\}$ は `[L-0179]` の定義による。このとき次が成り立つ。
(1) この $X$ について、次の 3 条件は互いに同値である：`Proj.IsM1(X)`（`SPEC.md` §2.4）；$C_{\mathrm{CP}}(X)=X$；$K_H(X)=\emptyset$。
(2) $R_X(X)=\operatorname{cl}_X(K_H(X))$。
（(1) は、与えられた $M_3$ 空間について 3 条件の真偽が一致することを述べるだけで、全ての $M_3$ 空間でこれらが成り立つかどうかは主張しない。$M_1$ 空間は `[L-0006]` より $M_3$ 空間なので、(1) から、$M_1$ 空間の全ての点は単一 CP 開近傍基を持つ。）

## L-0287 [非形式検証済み/未着手]
位相空間は `Type 0` のものとする（`SPEC.md` §10）。$\mathfrak S$ を、$M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）$F$ であって、clopen 集合からなる開基を持つ距離空間 $Z$ への連続単射 $F\to Z$ が存在するもの全体とする。このとき任意の $M_3$ 空間 $X$（$X=\emptyset$ を許す）に対し、$F\in\mathfrak S$ と写像 $\pi:F\to X$ で、$\pi$ が連続な閉全射、各ファイバー $\pi^{-1}(x)$ がコンパクト、かつ既約（$F$ の任意の真閉部分集合 $E$ に対し $\pi(E)\neq X$）であるものが存在する。（$F$ 自身が clopen 開基を持つとは主張しない。）

## L-0288 [非形式検証済み/未着手]
位相空間は `Type 0` のものとする。$\mathfrak S$ を、clopen 開基を持つ距離空間への連続単射を持つ $M_3$ 空間全体とし、$A_H$ は [L-0188] の定義による。次の 3 命題は互いに同値である。(a) 全ての $M_3$ 空間は $M_1$ 空間である（`SPEC.md` §1 の肯定命題）。(b) 全ての $Y\in\mathfrak S$ は $M_1$ 空間である。(c) 空でない全ての $Y\in\mathfrak S$ で $A_H(Y)\neq\emptyset$。さらに (a) が偽ならば、空でない $C\in\mathfrak S$ で、$A_H(C)=\emptyset$ かつ $C$ の空でない全ての開部分空間が第一類（それ自身の中で）であるものが存在する。（(a)〜(c) のどれが成り立つかは主張しない。）

## L-0376 [非形式検証済み/形式検証済み]
$A_H(Y)$ は [L-0188] の定義（開集合の閉包保存族 $\mathcal W$ で、全ての $W\in\mathcal W$ が $a\in\operatorname{cl}W$ を満たし、$a$ の任意の開近傍がある元を含むものがある点 $a$ の全体）とする。$Y$ を $M_3$ 空間（`SPEC.md` §2.6）、$I$ を孤立点の全体とする。$A\subseteq Y$ に対し $\delta(A):=A\cup\{p\in Y:\exists E\subseteq A,\ p\in\operatorname{cl}E\subseteq E\cup\{p\}\}$ とおき、$A_0:=I$、$A_{\alpha+1}:=\delta(A_\alpha)$、極限順序数 $\lambda$ で $A_\lambda:=\bigcup_{\alpha<\lambda}A_\alpha$ と定める。このとき次が成り立つ。
(1) 全ての順序数 $\alpha$ で $A_\alpha\subseteq A_H(Y)$。
(2) ある順序数 $\alpha$ で $A_\alpha=Y$ ならば、$Y$ は $M_1$ 空間である。

## L-0397 [非形式検証済み/形式検証済み]
CP 族とは、任意の部分族の和の閉包が各元の閉包の和に等しい族をいう。性質 (P) は [L-0370] の定義（全ての開集合 $O$ と $p\in\operatorname{cl}O\setminus O$ に対し、閉集合の CP 族 $\mathcal B_0$ で、$p$ の任意の開近傍 $U$ に $p\in B\subseteq U$ となる元があり、全ての元が $B=\operatorname{cl}(B\cap O)$ を満たすものがある）とする。$X$ を (P) を持つ $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）とする。このとき次が成り立つ。(a) 全ての閉集合 $M\subseteq X$ は、正則閉集合からなる CP 族 $\mathcal Q$ で、全ての $Q\in\mathcal Q$ が $M\subseteq\operatorname{int}Q$ を満たし、$M$ を含む任意の開集合がある $Q\in\mathcal Q$ を含むものを持つ。(b) 全ての閉集合 $M$ は CP 外開基（開集合の CP 族で、全ての元が $M$ を含み、$M$ を含む任意の開集合がある元を含むもの）を持つ。(c) $X$ は $M_1$ 空間（`Proj.IsM1`）である。

## L-0400 [非形式検証済み/未着手]
位相空間は `Type 0` のものとする。CP とは閉包保存（任意の部分族の和の閉包が各元の閉包の和に等しい）をいう。性質 (P) は [L-0370] の定義（全ての開集合 $O$ と $p\in\operatorname{cl}O\setminus O$ に対し、閉集合の CP 族 $\mathcal B_0$ で、$p$ の任意の開近傍 $U$ に $p\in B\subseteq U$ となる元があり、全ての元が $B=\operatorname{cl}(B\cap O)$ を満たすものがある）とする。次が成り立つ。(1)（(H15)）(P) を持つ $M_3$ 空間は全て $M_1$ 空間である。(2) 「全ての $M_3$ 空間は $M_1$ 空間である」（`SPEC.md` §1 の肯定命題）と「孤立点の全体が稠密な $M_3$ 空間は全て $M_1$ 空間である」は同値である。(2) は (H15) を仮定しない同値であり、どちらの命題の真偽も主張しない。

## L-0409 [非形式検証済み/未着手]
位相空間は `Type 0` のものとする。$\mathfrak{S}$ を、clopen 集合からなる開基を持つ距離空間 $Z$（`Type 0`）への連続単射が存在する $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）全体とする。次の 2 命題は同値である。(Ψ) 孤立点の全体が稠密な全ての $M_3$ 空間は $M_1$ 空間（`SPEC.md` §2.4 / `Proj.IsM1`）である。(Ψ_{\mathfrak{S}}) 孤立点の全体が稠密な全ての $Y \in \mathfrak{S}$ は $M_1$ 空間である。さらに、任意の空でない $M_3$ 空間 $X$ と `[L-0287]` が与える $F \in \mathfrak{S}$ および既約完全写像 $\pi : F \to X$ について、$X$ の孤立点全体を $I_X$、$F$ の孤立点全体を $I_F$ とすると $I_F = \pi^{-1}(I_X)$ が成り立ち、$I_X$ が $X$ で稠密ならば $I_F$ は $F$ で稠密である。

## L-0410 [非形式検証済み/未着手]
位相空間は `Type 0` のものとする。$\mathfrak{S}$ を、clopen 集合からなる開基を持つ距離空間 $Z$（`Type 0`）への連続単射が存在する $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）全体とする。$A_H$ は `[L-0188]` の定義とし、$\mathbb{N}_\infty := \mathbb{N} \cup \{\infty\}$ を $\mathbb{N} = \{0, 1, 2, \dots\}$ の一点コンパクト化とする。(1) $X \in \mathfrak{S}$ が $\operatorname{cl}_X A_H(X) = X$ を満たすならば、$X$ の閉離散集合の増大列 $D_0 \subseteq D_1 \subseteq \cdots$ で $\bigcup_{n \in \mathbb{N}} D_n \subseteq A_H(X)$ かつ $\operatorname{cl}_X(\bigcup_{n \in \mathbb{N}} D_n) = X$ を満たすものが存在し、部分空間 $Y := (X \times \{\infty\}) \cup \{(d, n) : n \in \mathbb{N},\ d \in D_n\} \subseteq X \times \mathbb{N}_\infty$ は $Y \in \mathfrak{S}$ であり、$D^* := \{(d, n) : n \in \mathbb{N},\ d \in D_n\}$ は $Y$ の孤立点からなる稠密部分集合であり、$Y$ の孤立点の全体は $Y$ で稠密であり、さらに $X$ が $M_1$ でないならば $Y$ も $M_1$ でない。(2) 次の 4 命題は互いに同値である：(Ψ) 孤立点の全体が稠密な全ての $M_3$ 空間は $M_1$ 空間である；(Ψ_{\mathfrak{S}}) 孤立点の全体が稠密な全ての $Y \in \mathfrak{S}$ は $M_1$ 空間である；(Θ) $\operatorname{cl}_X A_H(X) = X$ を満たす全ての $M_3$ 空間 $X$ は $M_1$ 空間である；(Θ_{\mathfrak{S}}) $\operatorname{cl}_Y A_H(Y) = Y$ を満たす全ての $Y \in \mathfrak{S}$ は $M_1$ 空間である。

## L-0411 [非形式検証済み/未着手]
CP とは閉包保存（任意の部分族の和の閉包が各元の閉包の和に等しいこと）をいう。$A_H(Y)$ は `[L-0188]` の定義とする。$Y$ を任意の位相空間（分離公理は仮定しない）、$I$ を $Y$ の孤立点の全体とし、$I$ が $Y$ で稠密であるとする。$p \in Y \setminus I$ を非孤立点とし、$B_0 = Y \supseteq B_1 \supseteq B_2 \supseteq \cdots$ を clopen 集合の減少列で $\bigcap_{n \in \mathbb{N}} B_n = \{p\}$ を満たすものとし、$A_n := B_n \setminus B_{n+1}$（$n \in \mathbb{N}$）とおく。このとき次の 2 条件は同値である。(a) $p \in A_H(Y)$。(b) 各 $n \in \mathbb{N}$ に対し、$I \cap A_n$ の空でない部分集合からなる $Y$ における CP 族 $\mathcal{M}_n \subseteq \mathcal{P}(I \cap A_n) \setminus \{\emptyset\}$（空族 $\mathcal{M}_n = \emptyset$ を許す）が存在して、$p$ の任意の開近傍 $O$ に対しある $n \in \mathbb{N}$ と $S \in \mathcal{M}_n$ で $S \subseteq O$ となるものが存在する。また各 $A_n$ について、$\mathcal{M}_n \subseteq \mathcal{P}(A_n)$ が $Y$ で CP であることと部分空間 $A_n$ で CP であることは同値である。さらに、$Y$ が `Type 0` で clopen 開基を持つ距離空間（`Type 0`）への連続単射を持つ $M_3$ 空間であるときは、各 $p \in Y \setminus I$ について条件を満たす clopen 減少列 $(B_n)$ が存在し、$Y$ が $M_1$ 空間であることは全ての $p \in Y \setminus I$ について (b) が成り立つことと同値である。

## L-0432 [非形式検証済み/未着手]
位相空間は `Type 0` のものとする。位相空間 $X$ が **WAP** であるとは、$X$ の閉でない任意の部分集合 $A$ に対し、点 $p\in\operatorname{cl}A\setminus A$ と部分集合 $F\subseteq A$ で $\operatorname{cl}F=F\cup\{p\}$ となるものがあることをいう。性質 (P) は [L-0370] の定義（全ての開集合 $O$ と全ての $p\in\operatorname{cl}O\setminus O$ に対し、閉集合からなる閉包保存族 $\mathcal B$ で、$p$ の任意の開近傍 $U$ に $p\in B\subseteq U$ となる $B\in\mathcal B$ があり、全ての $B\in\mathcal B$ が $B=\operatorname{cl}(B\cap O)$ を満たすものが存在する）とする。このとき、WAP である全ての $M_3$ 空間 $X$（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）は、性質 (P) を持ち、かつ $M_1$ 空間（`Proj.IsM1`）である。

## L-0445 [非形式検証済み/未着手]
$(X, \tau)$ を `Type 0` の $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X = \emptyset$ を許す）とし、孤立点の全体 $D := \{x \in X : \{x\} \in \tau\}$ が $X$ で稠密（$\operatorname{cl}_X(D) = X$）であるとする。このとき、`Type 0` の $M_1$ 空間 $(Z, \tau_Z)$（`SPEC.md` §2.4 / `Proj.IsM1`）と開集合 $V \in \tau_Z$ が存在して、正則閉部分空間 $R := \operatorname{cl}_Z(V)$（部分空間位相 $\tau_R := \{O \cap R : O \in \tau_Z\}$）は $(X, \tau)$ と同相である。

## L-0446 [非形式検証済み/未着手]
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

## L-0529 [非形式検証済み/未着手]
Type 0 の位相空間 (Y, τ_Y) について A_H(Y), K_H(Y) は [L-0188]（[L-0184] の定義と字義どおり一致）、Iso(Y) := {y ∈ Y : {y} ∈ τ_Y}、δ(A) := A ∪ {p ∈ Y : ∃ E ⊆ A, p ∈ cl_Y(E) ⊆ E ∪ {p}}（[L-0376]）、WAP は [L-0432]、逐次・Fréchet–Urysohn・k-空間は [L-0433]、Φ（全 Type 0 M_3 空間が M_1）・Ψ（Iso(Y) が稠密な全 Type 0 M_3 空間が M_1）は [L-0400](2)（[L-0446] と同じ）に従う。強形 𝒮 := (∃ (Y, τ_Y) : Type 0, Proj.IsM3(Y) ∧ cl_Y(Iso(Y)) = Y ∧ A_H(Y) ⊊ Y ∧ ∀ p ∈ K_H(Y), ∀ E ⊆ A_H(Y), ¬(p ∈ cl_Y(E) ⊆ E ∪ {p})) とおく。このとき次が成り立つ。(1) 任意の Type 0 の M_3 空間 (Y, τ_Y) において δ(A_H(Y)) = A_H(Y)、すなわち ∀ p ∈ K_H(Y), ∀ E ⊆ A_H(Y), ¬(p ∈ cl_Y(E) ⊆ E ∪ {p})（Y = ∅ を許す）。(2) 𝒮 ⇔ ¬Ψ。とくに [L-0400](2)（または [L-0397] を仮定した [L-0446](2)）の下では 𝒮 ⇔ ¬Φ。(3) Type 0 の M_3 空間 (Y, τ_Y) が cl_Y(Iso(Y)) = Y、Iso(Y) ⊊ Y、および ∀ p ∈ Y ∖ Iso(Y), ∀ E ⊆ Iso(Y), ¬(p ∈ cl_Y(E) ⊆ E ∪ {p}) を満たすならば、Y は WAP でなく、逐次空間・Fréchet–Urysohn 空間・k-空間・第一可算空間のいずれでもない。

## L-0531 [非形式検証済み/未着手]
ℝ（標準 Euclid 距離）において ℚ ⊆ ℝ、𝒩_ℚ := {N ⊆ ℚ : int_ℝ(cl_ℝ(N)) = ∅} とおき、L-0530 の空間 Y_0 := Y(ℝ, ℚ, 𝒩_ℚ) ∈ Type 0 を定める。このとき Y_0 は次を満たす。(1) Proj.IsM3(Y_0)、Iso(Y_0) = ℚ × {1}（可算無限）が Y_0 で稠密、かつ Iso(Y_0) ⊊ Y_0（非可算・可分・非離散）。(2) δ(Iso(Y_0)) = Iso(Y_0)。(3) Y_0 は WAP・逐次・Fréchet–Urysohn・k-空間・第一可算のいずれでもない。(4) Proj.IsM1(Y_0) かつ K_H(Y_0) = ∅（強形 𝒮 の実例ではない）。

## L-0557 [非形式検証済み/未着手]
位相空間は Type 0 とし、部分空間位相は $\tau_S := \{O \cap S : O \in \tau_Y\}$、$M_3$ 空間（`Proj.IsM3`）と $M_1$ 空間（`Proj.IsM1`）は `SPEC.md` §2.6・§2.4、$A_H(Z)$ および $K_H(Z) := Z \setminus A_H(Z)$ は `[L-0188]`（`[L-0184]` と字義どおり一致）の定義とする。$(Y, \tau_Y)$ を Type 0 の $M_3$ 空間（$Y = \emptyset$ を許す）とする。
1. $E \subseteq A_H(Y)$ とし、$H := \operatorname{cl}_Y(E) \setminus E \subseteq K_H(Y)$ とおく。このとき、任意の $s \in H$ に対し、部分集合 $F \subseteq H$ が存在して、$F$ は $Y$ の閉集合、$s \in F$、部分空間 $(F, \tau_F)$ は空でない $M_3$ 空間、かつ $A_H(F) = \emptyset$（同値に $K_H(F) = F$）を満たす（$Y = \emptyset$ や $H = \emptyset$ のときは空に真）。
2. $p \in K_H(Y)$ および $U \in \tau_Y$（$p \in U$）とする。このとき次が成り立つ：
- (2a) 部分集合 $C \subseteq K_H(Y) \cap U$ が存在して、$C$ は $Y$ の閉集合（したがって $K_H(Y) \cap U$ および $\operatorname{cl}_Y(K_H(Y)) \cap U$ の閉集合）、$p \in C$、$(C, \tau_C)$ は空でない $M_3$ 空間、かつ $p \in K_H(C)$（とくに $K_H(C) \neq \emptyset$ かつ $\neg\mathrm{Proj.IsM1}(C)$）を満たす。
- (2b) 部分空間 $L \subseteq K_H(Y) \cap U$ が存在して、$p \in L$、$(L, \tau_L)$ は空でない $M_3$ 空間、かつ $A_H(L) = \emptyset$（同値に $K_H(L) = L$）を満たす。さらに $p \in \operatorname{cl}_Y(A_H(Y))$ のときは $L$ を $K_H(Y) \cap U$ の閉集合にとることができ、$p \notin \operatorname{cl}_Y(A_H(Y))$ のときは $L$ を $Y$ の開集合（したがって $K_H(Y) \cap U$ の開集合）にとることができる。

## L-0559 [非形式検証済み/未着手]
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

## L-0593 [非形式検証済み/未着手]
$(L, \tau_L)$ を空でない `Type 0` の $M_3$ 空間（`Proj.IsM3(L)`）とし、$A_H(L) = \emptyset$（すなわち $K_H(L) = L \neq \emptyset$；`[L-0188]` の定義）とする。また $\mathbb{N} := \{0, 1, 2, \dots\}$、部分空間位相は $\tau_S := \{O \cap S : O \in \tau_L\}$、クラス $\mathcal{E}$ は `[L-0559]` の定義（(e1) WAP, (e2) 逐次, (e3) Fréchet–Urysohn, (e4) $k$-空間, (e5) 第一可算, (e6) 距離化可能, (e7) 可算コンパクトまたは擬コンパクト）、局所クラス $\mathcal{E}$・局所有限は `[L-0584]` の定義、局所コンパクト・Čech 完備は `[L-0558]` の定義、完備距離化可能は `[L-0571]` の定義、疎閉集合・Baire 空間は `[L-0232]` の定義に従う。このとき次が成り立つ：
1. （$L$-局所有限 Baire 族の閉包和の疎性）$\{N_\beta\}_{\beta \in \Delta}$（$\Delta : \mathrm{Type\ 0}$、$\Delta = \emptyset$ および $N_\beta = \emptyset$ を許す）を $L$ で局所有限な部分空間族（各 $N_\beta \subseteq L$ の $L$-閉性・$F_\sigma$ 性・クラス $\mathcal{E}$ 性は仮定しない）とし、すべての $\beta \in \Delta$ について $N_\beta$ が Baire 空間であるとする。このとき $K := \bigcup_{\beta \in \Delta} \operatorname{cl}_L(N_\beta)$ は $L$ の疎閉集合（$\operatorname{cl}_L(K) = K$ かつ $\operatorname{int}_L(K) = \emptyset$）であり、$V := L \setminus K \in \tau_L$ は空でない稠密開集合であって `Proj.IsM3(V)` および $A_H(V) = \emptyset$（すなわち $K_H(V) = V \neq \emptyset$）を満たす。
2. （混在被覆の統一除外）$L$ は次の形 $L = F_1 \cup F_2 \cup M$ のいかなる表示も持たない：
   - (i) $F_1 = \bigcup_{n \in \mathbb{N}} \bigcup_{\alpha \in \Gamma_n} M_{n, \alpha}$（各 $\Gamma_n : \mathrm{Type\ 0}$、$\Gamma_n = \emptyset$ および $M_{n, \alpha} = \emptyset$ を許す）であって、各 $n \in \mathbb{N}$ で添字付き族 $\{M_{n, \alpha}\}_{\alpha \in \Gamma_n}$ が $L$ で局所有限であり、各 $(n, \alpha)$（$n \in \mathbb{N},\ \alpha \in \Gamma_n$）ごとに独立に、(a) $M_{n, \alpha}$ が $L$ の $F_\sigma$ 集合かつ部分空間として局所クラス $\mathcal{E}$、または (b) $M_{n, \alpha}$ が（$L$-閉性も $F_\sigma$ 性も局所閉性も仮定せず）部分空間として局所コンパクト、のいずれかが成り立つ。
   - (ii) $F_2 = \bigcup_{k \in \mathbb{N}} H_k$（$H_k = \emptyset$ を許す）であって、すべての $k \in \mathbb{N}$ に対し $H_k$ が $L$ の閉集合かつ部分空間として `Proj.IsM1(H_k)` を満たす。
   - (iii) $M \subseteq L$ は $\operatorname{int}_L(\operatorname{cl}_L(M)) = \emptyset$（疎）を満たす（とくに、(1) により、任意の $L$-局所有限 Baire 部分空間族 $\{N_\beta\}_{\beta \in \Delta}$ の和 $M := \bigcup_{\beta \in \Delta} N_\beta$ を含み、さらに `[L-0571]`(1b) により各 $N_\beta$ が Čech 完備・局所コンパクト Hausdorff・完備距離化可能のいずれかである場合を含む）。

## L-0622 [非形式検証済み/未着手]
ℕ := {0, 1, 2, …} とし、ℚ には ℝ の標準 Euclid 距離 d(x, y) := |x - y| の制限が誘導する位相 τ_ℚ を与える。𝒩_ℚ := {N ⊆ ℚ : int_ℚ(cl_ℚ(N)) = ∅} とし、[L-0530] の構成により台集合 X_nw := (ℚ × {0}) ∪ (ℚ × {1}) ∈ Type 0 上の位相空間 X_nw := Y(ℚ, ℚ, 𝒩_ℚ) を定める（基本近傍 W(U, N) := (U × {0}) ∪ ((U ∖ N) × {1})、ここで U ∈ τ_ℚ, N ∈ 𝒩_ℚ）。このとき次が成り立つ：
1. X_nw は可算無限である（有限・1 点・離散のいずれでもない）。
2. Proj.IsM3(X_nw) であり、さらに X_nw は M_0 空間（T_3 空間かつ各元が clopen（開かつ閉）である σ-閉包保存開基を持つ空間）、したがって Proj.IsM1(X_nw) である。
3. Iso(X_nw) = ℚ × {1} は X_nw で開かつ稠密な真部分集合であり、ℚ × {0} = X_nw ∖ (ℚ × {1}) は X_nw で閉かつ疎（int_{X_nw}(ℚ × {0}) = ∅）であり、部分空間 (ℚ × {0}, τ_{ℚ × {0}}) は (ℚ, τ_ℚ) と位相同型である。
4. X_nw は WAP（[L-0564] の定義：閉でない任意の部分集合 A に対し p ∈ cl(A) ∖ A と F ⊆ A で cl(F) = F ∪ {p} を満たすものが存在する）・逐次空間（列閉集合は閉）・Fréchet–Urysohn 空間（x ∈ cl(B) なら B の点列が x に収束）・k-空間（すべてのコンパクト C で B ∩ C が C で閉なら B は閉）・第一可算空間・距離化可能空間・可算コンパクト空間（任意の可算開被覆が有限部分被覆を持つ）・擬コンパクト空間（任意の連続関数 g : X_nw → ℝ が有界）のいずれでもない。
5. （補助事実）(c_k)_{k ∈ ℕ} が ℚ 内の点列であって、(a) ある x ∈ ℝ に ℝ において収束する、または (b) 任意の M ∈ ℝ に対しある K ∈ ℕ が存在してすべての k ≥ K で |c_k| > M を満たす、のいずれかが成り立つならば、S := {c_k : k ∈ ℕ} ∈ 𝒩_ℚ である。

## L-0645 [非形式検証済み/未着手]
背景理論は ZFC（選択公理 Classical.choice を含む）、位相空間はいずれも Type 0 とする。位相空間 (X, τ_X) と A ⊆ X に対し、閉包を cl_X(A)、内部を int_X(A)、部分空間位相を τ_A := {U ∩ A : U ∈ τ_X} と書く。単一 CP 族とは任意の部分族 𝒜' ⊆ 𝒜 で cl_X(⋃ 𝒜') = ⋃_{A ∈ 𝒜'} cl_X(A) を満たす族（SPEC.md §2.2）をいう。A_H(·), K_H(·), C_CP(·), E_{¬CP}(·) は [L-0188] の定義、R_Z(Z) は [L-0179] の定義、性質 (P) は [L-0370] の定義（(O, p) に対し閉集合の CP 族 ℬ で、p の任意の開近傍 U に p ∈ B ⊆ U なる B ∈ ℬ があり、全ての B ∈ ℬ が B = cl(B ∩ O) を満たすものが存在すること）、また O ∈ τ_Y、M := cl_Y(O) ∖ O に対し P_3(Y, O) := {q ∈ M : q の開近傍基 𝒰 ⊆ τ_Y であって Y の単一 CP 族であり、全ての W ∈ 𝒰 が cl_Y(W) ∩ M ⊆ cl_Y(W ∩ O) を満たすものが存在する}（[L-0640]・[L-0497](1) の定義）とする。いま (Y, τ_Y) を Type 0 の M_1 空間（SPEC.md §2.4 / Proj.IsM1、Y = ∅ を許す）、O ∈ τ_Y、R := cl_Y(O)（部分空間位相 τ_R）、M := R ∖ O とする。このとき次が成り立つ：(1) P_3(Y, O) = C_CP(R) ∩ M であり、O ⊆ C_CP(R) である。とくに、次の 5 条件は互いに同値である：(a) P_3(Y, O) = M；(b) C_CP(R) = R；(c) Proj.IsM1(R)；(d) K_H(R) = ∅（同値に A_H(R) = R）；(e) 全ての p ∈ M に対し (O, p) で性質 (P) が成り立つ。(2) F^* := cl_Y(M ∖ P_3(Y, O)) とおくと、F^* = cl_R(K_H(R)) = R_R(R) = cl_R(E_{¬CP}(R)) ⊆ R_M(M) ⊆ M が成り立ち、F^* は「Y の閉集合 F ⊆ M かつ M ∖ F ⊆ P_3(Y, O)」を満たす最小（包含順）の集合である。さらに K_H(R) ⊆ K_H(F^*) および R_{F^*}(F^*) = cl_{F^*}(K_H(F^*)) = F^* が成り立ち、(F^*, τ_{F^*}) の任意の空でない開集合 U_0 ∈ τ_{F^*} は (i) 非 M_1、(ii) 非可算、(iii) 孤立点を持たない、(iv) 非第一可算（(U_0, τ_{U_0}) の全点が可算開近傍基を持つことがない）を全て満たす（とくに F^* ≠ ∅ ならば (F^*, τ_{F^*}) は非 M_1 の M_3 空間である）。(3) [L-0642] が与える欠陥核 F_∞ に対し常に F^* ⊆ F_∞ が成り立つ。さらに [L-0500] の空間 Y = ℝ × S_{(0, 1)} と開集合 O = ⋃_{α ∈ (0, 1)} ⋃_{m ∈ ℕ} ((α, 1) × {(α, m)}) においては、F^* = ∅ であるのに対し [L-0642] の超限列が安定化する閉集合は一意に F_∞ = [0, 1] × {∞} ≠ ∅ であり、真の包含 F^* ⊊ F_∞ が成り立つ。(4) もし R の閉集合列 (F_n)_{n ∈ ℕ}（F_n = ∅ を許す）で各部分空間 F_n が Proj.IsM1(F_n) を満たし F^* ⊆ ⋃_{n ∈ ℕ} F_n となるものが存在するならば、Proj.IsM1(R) であり、F^* = ∅ かつ P_3(Y, O) = M である。

## X-0111
- round: R25
- source: R23-P3, R24-P4, R25-P2
- statement: （方向の打ち切り。偽と示した主張ではない）性質 (P)（L-0293）と「A_H が稠密な M_3 空間は M_1」を、点ごとの CP 開近傍基の言い換えだけから攻める方向。3 ラウンド（R23-P3, R24-P4, R25-P2）続けて未決着。
- counterexample: なし（反例はない）
- how_verified: R25-P2 は失敗報告。単独の結果は L-0291・L-0321・L-0254(1) からほぼ直ちに出る系だけ（rounds/R25/verdicts/P2.json, cross.json）。再訪は、M = X の場合にも働く新しい要素があるときだけ。

## X-0127
- round: R29
- source: R29-cross（P1/D-L2・D-L3 への補足）
- statement: （言い換えの記録。候補 L-0374 が検証に合格することが条件）孤立点の全体 $I$ が稠密な $M_3$ 空間 $Y$ について、被覆条件 (C-目標)「[L-0007] の (1)(2)(3) を満たす $G$、全ての $m$ で $\{\nu<m\}$ が閉となる $\nu:I\to\mathbb N$、$M=Y\setminus I$ の閉 $\sigma$-CP 準基 $\mathcal Q^M$ で、全ての $Q\in\mathcal Q^M$ が $Q\subseteq\operatorname{cl}\{i\in I:i\in G(Q,\nu(i))\}$ を満たすものがある」は、「$Y$ は $M_1$ である」より真に弱い（残りの困難を減らした）中間目標である。
- counterexample: 否定に証明がある。$\operatorname{cl}I=Y$ の全ての $M_3$ 空間 $Y$ で、(C-目標) と「$Y$ は $M_1$」は同値である（候補 L-0374(1)）。$Y$ が $M_1$ なら、$\sigma$-CP 開基の各元 $B$ の情報を $G$ に書き込むことで、任意の $\nu$ について (C-目標) が満たされる。したがって、被覆条件だけを追う方向は、標的の言い換えを追うことになる。[X-0111] と同じ型の記録である。被覆条件を使った証明が不可能だという意味ではなく、標的の真偽についても何も示していない。$G$ を先に固定して $\nu$ だけを選ぶ形の条件が $M_1$ 性と同値かどうかは分からない。
- how_verified: 横断検証者の草稿に基づき、監査役が各段（$G'$ の (G1)〜(G3)、被覆、CP 性、準基性）を確かめて証明を書いた。独立の検証は未実施で、L-0374 が不合格なら、この記録も取り下げること。 （進行役の注：引用した R29 の候補はすべて単独検証に合格し、台帳に登録済み。）

## X-0148
- round: R35
- source: R35-P2, R35-P4
- statement: 孤立点の全体 $I$ が稠密な全ての `Type 0` の $M_3$ 空間 $Y$（clopen 開基を持つ距離空間への連続単射を持つものに限っても）で、$\delta'^\infty(I)=Y$ が成り立つ。ここで $\delta'(A):=A\cup\{p:\exists E\subseteq A,\ p\in\operatorname{cl}E\subseteq A\cup\{p\}\}$、$\delta'^\infty(I)$ はその超限反復。（したがって「全ての $M_3$ 空間は WAP である」も偽。残り $Y\setminus\delta'^\infty(I)$ が常に $\sigma$-離散である、という修正形も偽。）
- counterexample: $Y=\mathbb Q\times\{0,1\}$。$\mathbb Q\times\{1\}$ の点は孤立させ、$(x,0)$ の基本近傍を $W(U,N):=(U\times\{0\})\cup((U\setminus N)\times\{1\})$（$U$ は $x$ を含む $\mathbb Q$ の開集合、$N\subseteq\mathbb Q$ は疎集合）とする。$Y$ は可算な $M_3$ 空間（よって [L-0021] より $M_1$）で、$I=\mathbb Q\times\{1\}$ は稠密、$\delta'(I)=I\ne Y$。$\mathbb Q$ を $\mathbb Q\times 2^{\mathbb N}$ に替えると残り $Y\setminus I\cong\mathbb Q\times2^{\mathbb N}$ は $\sigma$-離散でない。別の例は R35-P2（$\mathbb Q\times\{0\}$ に集積する格子点を足し、集積点集合が散在な部分を除いた近傍を入れた空間）。いずれも $M_1$ であり、主定理の反例ではない。
- how_verified: $E'\subseteq X$ に対し $\operatorname{cl}_Y(E'\times\{1\})\setminus(E'\times\{1\})=\operatorname{cl}\operatorname{int}\operatorname{cl}E'\times\{0\}$。空でない正則閉集合は、孤立点のない $T_1$ 空間では無限なので、一点にならない。よって $\delta'(I)=I$。$M_3$ 性は、$X$ の層化と $X$ の疎集合への可算分割から層化を直接作って示す。R35-P2、R35-P4 の草稿検証がそれぞれ合格し、横断検証が両構成の層化の段を追い直した。

## X-0149
- round: R35
- source: R35-P2
- statement: 孤立点が稠密な $M_3$ 空間 $Y$ が $M_1$ ならば、[L-0376] の反復（$A_0=I$、$\delta(A)=A\cup\{p:\exists E\subseteq A,\ p\in\operatorname{cl}E\subseteq E\cup\{p\}\}$）はある段で $Y$ に達する。すなわち [L-0376](2) の仮定は $M_1$ であるための必要条件である。
- counterexample: 上の項の $Y=Y(\mathbb Q)$。可算な $M_3$ 空間なので $M_1$ だが、$\delta(I)\subseteq\delta'(I)=I$ より反復は $I$ で止まり、$I\ne Y$。
- how_verified: $E\subseteq A$ なら $E\cup\{p\}\subseteq A\cup\{p\}$ なので $\delta(A)\subseteq\delta'(A)$。R35-P2 の草稿検証が同型の指摘（P2 の例について）を確認した。

## X-0173
- round: R41
- source: R41-P3
- statement: 方法の限界：主張 (★)「任意の `Type 0` の $M_3$ 空間 $Z$ に対し、閉集合列 $(F_n)_{n \in \mathbb{N}}$（各 $F_n$ は `Proj.IsM1(F_n)`）で $K_H(Z) \subseteq \bigcup_{n \in \mathbb{N}} F_n$ ならば `Proj.IsM1(Z)`」を、`[L-0435]` の手順 8〜17 の再帰をそのまま $Z_k := F_{\varepsilon(k)}$ で走らせて証明する方法は、$A := Z \setminus \bigcup_{n \in \mathbb{N}} F_n \subseteq A_H(Z)$ 上に $Z_k$ の覆いがなく手順 14・17 で $i$ に依存しない開近傍 $\mu(x, N_k(x))$ が得られない（かつ $E_{k+1}$ に追加すると手順 12 が破綻する）ため止まる（なお有限和の場合は `[L-0439]` と `[L-0271]`(3) で従う）。
- counterexample: 反例はなく証明法の限界。 【追記（R54）：K_H(Z) と ⋃_n F_n の間に G_δ 集合がある場合（⋃_n F_n が G_δ、K_H(Z) が G_δ、cl K_H(Z) ⊆ ⋃_n F_n の各場合を含む）は、R54-P1/D-L3（L-0638）により Proj.IsM1(Z) が出る。(★) の残りは次の (★′) だけである：Z は M_3 空間、F_n は Z の閉 M_1 部分空間、K_H(Z) ⊆ ⋃_n F_n で、K_H(Z) ⊆ G ⊆ ⋃_n F_n となる G_δ 集合 G がないとき、Z は M_1 か。止まる段は前と同じで、A := Z ∖ ⋃_n F_n の点を含む使える片がなく、閉性の段と CP 性の段が動かない。独立した新しい障害ではなく、X-0173 の範囲を絞ったものである。】
- how_verified: `rounds/R41/drafts/P3_stripped.md` 行き詰まった箇所 2 および `rounds/R41/verdicts/P3.json` 補題外の確認で `ledger/proofs/L-0435.md` と照合済み。方法の限界 （草稿検証・監査による方法の限界の記録で単独検証対象外。）

## X-0249
- round: R53
- source: R53-P1/D-L4
- statement: 方法の限界：𝔖 に属する Arens 空間 S_2（[L-0018]）の標準単一 CP 閉近傍基 ℬ_∞ および閉 σ-CP 準基 𝒬 に対し、∞ に収束する点列 (y_j) で cl_{S_2}(∂(ℬ_∞))（または各 E_n^{(∞)}）を無限回脱出するものが存在するという主張（すなわち固定境界版 [L-0620](a),(b) を S_2 上の (ℬ_∞, 𝒬) に適用できるという方向）。
- counterexample: 任意の収束列 y_j → ∞ は {∞} ∪ {x_i : i ∈ ℕ} = cl_{S_2}(∂(ℬ_∞)) ⊆ E_n^{(∞)} を無限回脱出できない（p_{i_r, l_r} の無限部分列がとれると {i_r} 有界／非有界のいずれでも ∞ の開近傍で回避され収束に矛盾）。
- how_verified: R53-P1/D-L4（R53/verdicts/P1.json 合格、確信度 0.96）。一方 K-局所化版 R53-P1/D-L1, D-L2 は K_j := {∞, x_j} により S_2 に適用可能で ∞ ∈ A_H(S_2) を導く。

## X-0254
- round: R55
- source: R55-P3（補題外：行き詰まった箇所 2・探索の記録 2）
- statement: 決定的（方向全体を閉じる）：「第一類空間（とくに距離化可能な M_3 空間）E の閉部分空間 F も第一類空間である」（とくに P3 補題外にあった「A_H(E) = ∅ かつ [L-0236](1) より E が第一類空間ならば、K_H(Z_B) ⊆ E × {0} の閉包 K_cl(Z_B) も第一類空間にとどまり [R55-P3/D-L2](b) の反例判定条件を発動できない」）という主張は偽である。
- counterexample: E := [0, 1] × ℚ（通常 Euclid 位相の積空間；距離化可能ゆえ M_3 空間）および F := [0, 1] × {0} ⊆ E（E の閉部分集合）。E = ⋃_{q ∈ ℚ} ([0, 1] × {q}) は疎閉集合の可算和であるため第一類空間である（各 [0, 1] × {q} は閉で、ℚ に孤立点がないため任意非空開集合 (a, b) × (c, d) が q' ≠ q の点を含み内部空）が、閉部分空間 F は [0, 1] と同相な非空コンパクト Hausdorff 空間ゆえ Baire 空間（非第一類空間）である。
- how_verified: P3 検証 rounds/R55/verdicts/P3.json issue 1 および横断検証 rounds/R55/verdicts/cross.json で確認。また P2/D-L3(2)・D-L4(1) が示す第一類 M_3 空間 C_cw^{sub} の任意の非空開集合内への Baire 空間 Z_1 の閉コピー埋め込みとも同種の現象である。第一類空間性は開部分空間には遺伝するが閉部分空間には一般には遺伝しない（P3 補題 D-L1〜D-L3 の主張・証明には影響しない）。種別：決定的（方向全体を閉じる）

## X-0260
- round: R56
- source: R56-P1（探索の記録 1）
- statement: 個別の例：[L-0639] の F = ∅ 反復・木構成において、制御開集合族 {H_n : n ≥ 1} が単一 CP 族であれば、各 V_n^{(∞)} ⊆ H_n となる膨張結果の族 {V_n^{(∞)} : n ≥ 1} も単一 CP 族である、という主張は偽である。
- counterexample: Y := ℝ（通常位相）、各 n ≥ 1 に対し H_n := (-1, 1) ∖ {1 - 2^{-n}}、V_n^{(∞)} := (-1/2, 1 - 2^{-n}) とおく。全ての n ≥ 1 で cl_ℝ(H_n) = [-1, 1] ゆえ {H_n : n ≥ 1} は単一 CP 族であり、V_n^{(∞)} ⊆ H_n が成り立つ。しかし cl_ℝ(⋃_{n ≥ 1} V_n^{(∞)}) = cl_ℝ((-1/2, 1)) = [-1/2, 1] であるのに対し、⋃_{n ≥ 1} cl_ℝ(V_n^{(∞)}) = ⋃_{n ≥ 1} [-1/2, 1 - 2^{-n}] = [-1/2, 1) であり、点 1 ∈ cl_ℝ(⋃_{n ≥ 1} V_n^{(∞)}) ∖ ⋃_{n ≥ 1} cl_ℝ(V_n^{(∞)}) ゆえ {V_n^{(∞)} : n ≥ 1} は単一 CP 族ではない。
- how_verified: R56-P1 探索の記録 1 および P1.json details にて直接検算済み。個別の例

## X-0261
- round: R56
- source: R56-P1/D-L2（探索の記録 3）
- statement: 決定的（方向全体を閉じる）：全ての Type 0 の M_1 空間 (Y, τ_Y) と全ての開集合 O ∈ τ_Y に対し、[L-0642] が与える欠陥核 F_∞ が F_∞ = ∅ となる、という主張は偽である。
- counterexample: [L-0500] の空間 Y = ℝ × S_{(0, 1)} と開集合 O := ⋃_{α ∈ (0, 1)} ⋃_{m ∈ ℕ} ((α, 1) × {(α, m)}) において、M = C ∪ ⋃_{α ∈ (0, 1)} ⋃_{m ∈ ℕ} ({α, 1} × {(α, m)})（C := [0, 1] × {∞}）であり、S(M) = C、S(C) = C となるため超限列は F_1 = C ⊊ M = F_0（証人点 (1/2, (1/2, 0)) ∈ M ∖ C）で安定化し、F_∞ = [0, 1] × {∞} ≠ ∅ となる（一方 F^* = ∅）。
- how_verified: L-0645（R56-P1/D-L2）ステップ 8 で完全に証明され、P1.json および cross.json で独立検算済み。決定的（方向全体を閉じる）

## X-0262
- round: R56
- source: R56-P1（探索の記録 4）
- statement: 方法の限界：欠陥核 F^* := R_R(R) = cl_R(K_H(R))（R := cl_Y(O)）に対し、d'(F) := cl_Y(K_H(F)) の超限反復を再適用して F^* をさらに真に削減する手法は機能しない。
- counterexample: L-0645(2) により K_H(R) ⊆ K_H(F^*) かつ R_{F^*}(F^*) = cl_{F^*}(K_H(F^*)) = F^* が成り立ち、F^* は Y-閉集合であるため d'(F^*) = cl_Y(K_H(F^*)) = cl_{F^*}(K_H(F^*)) = F^* と既に固定化されている。
- how_verified: L-0645(2)（R56-P1/D-L2 ステップ 6）により証明済み。方法の限界

## X-0263
- round: R56
- source: R56-P1（探索の記録 2）
- statement: 方法の限界：[L-0270](2) が与える閉集合 Q(U, N)（Q(U, N) ∩ F = cl_F(U), U ⊆ int_Y(Q(U, N))）を直接 [L-0434] で Y 全体上で膨張させて閉包跡 cl_Y(V) ∩ F ⊆ cl_F(U) を保つ手法は機能しない。
- counterexample: cl_F(U) ⊆ int_Y(W) を要求すると W ∩ F が cl_F(U) の F-開近傍となり、U が F で clopen でない限り cl_F(U) からはみ出す（例えば Y = F = ℝ, U = (0, 1) では cl_F(U) = [0, 1] を内部に含む任意の開集合 W は端点 0, 1 の外側の点を含むため W ∩ F ⊈ [0, 1]）。回避策は Z := Y ∖ F 上でのみ [L-0434] を適用して U と合併する L-0644。
- how_verified: R56-P1 探索の記録 2 にて確認済み（なお上記 ℝ の例は監査役が補足した説明例）。方法の限界

