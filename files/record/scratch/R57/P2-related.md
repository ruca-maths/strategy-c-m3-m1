# R57-P2 の関係する補題と行き止まり（台帳の全文を機械で転記）

## L-0005 [非形式検証済み/形式検証済み]
任意の位相空間 $(X, \tau)$ が $M_3$ 空間であり、$Y \subseteq X$ が任意の部分集合であるとき、部分空間 $(Y, \tau_Y)$（ここで $\tau_Y := \{U \cap Y : U \in \tau\}$）も $M_3$ 空間である。

## L-0013 [非形式検証済み/形式検証済み]
任意の $M_3$ 空間 $(X, \tau)$ は完全正規（すべての開集合が $F_\sigma$ 集合、すなわち閉集合の可算和であり、かつ正規空間）であり、さらに単調正規である。すなわち、互いに素な閉集合の組 $(A, B)$ に開集合 $H(A, B) \in \tau$ を割り当てる写像が存在して、(i) $A \subseteq H(A, B) \subseteq \overline{H(A, B)} \subseteq X \setminus B$、(ii) 閉集合の組 $(A, B), (A', B')$ が $A \cap B = \emptyset$, $A' \cap B' = \emptyset$, $A \subseteq A'$, $B' \subseteq B$ を満たせば $H(A, B) \subseteq H(A', B')$ が成り立つ。

## L-0039 [非形式検証済み/形式検証済み]
$\mathbb{P} := \mathbb{N}^{\mathbb{N}}$ を離散位相を持つ $\mathbb{N} = \{0, 1, 2, \dots\}$ の可算直積空間とし、有限列集合 $\mathbb{N}^{<\mathbb{N}} := \bigcup_{n \in \mathbb{N}} \mathbb{N}^n$（長さ $0$ の空列を $\langle\rangle$ と記す）の各元 $s \in \mathbb{N}^{<\mathbb{N}}$（長さ $|s| \in \mathbb{N}$）に対し基本円筒集合を $[s] := \{x \in \mathbb{P} : \forall i < |s|,\ x(i) = s(i)\}$（とくに $[\langle\rangle] = \mathbb{P}$）とおく。各 $x \in \mathbb{P}$ と $m \in \mathbb{N}$ に対し $x|_m := (x(0), \dots, x(m-1)) \in \mathbb{N}^m$（$x|_0 := \langle\rangle$）とおく。このとき以下が成り立つ：(1) 各 $[s]$（$s \in \mathbb{N}^{<\mathbb{N}}$）は $\mathbb{P}$ の clopen（開かつ閉）集合であり、$\{[s] : s \in \mathbb{N}^{<\mathbb{N}}\}$ は $\mathbb{P}$ の可算開基をなす。また任意の $s, t \in \mathbb{N}^{<\mathbb{N}}$ に対し $[s] \cap [t] \neq \emptyset$ ならば $|s| \le |t| \implies [t] \subseteq [s]$ かつ $|t| \le |s| \implies [s] \subseteq [t]$ が成り立つ；(2)（clopen 分離定理）$\mathbb{P}$ の任意の閉集合 $F$ と開集合 $W$ が $F \subseteq W$ を満たすならば、clopen 集合 $V \subseteq \mathbb{P}$ が存在して $F \subseteq V \subseteq W$ が成り立つ；(3)（コンパクト性特徴付け）部分集合 $K \subseteq \mathbb{P}$ がコンパクトであることと、$K$ が $\mathbb{P}$ の閉集合かつある $b \in \mathbb{N}^{\mathbb{N}}$ が存在して $K \subseteq K_b := \prod_{i \in \mathbb{N}} \{0, \dots, b(i)\}$ となることは同値である。

## L-0047 [非形式検証済み/未着手]
$\mathbb{P} := \mathbb{N}^{\mathbb{N}}$（離散位相を持つ $\mathbb{N} = \{0, 1, 2, \dots\}$ の可算直積位相空間）、$\mathcal{K}(\mathbb{P})$ を $\mathbb{P}$ のコンパクト部分集合全体、$\mathcal{K}^*(\mathbb{P}) := \mathcal{K}(\mathbb{P}) \setminus \{\emptyset\}$、$\mathcal{O}^*(\mathbb{P})$ を $\mathbb{P}$ の非空な開かつ閉（clopen）部分集合全体とする。連続関数全体の集合 $C(\mathbb{P}, \mathbb{R})$ において、各 $f \in C(\mathbb{P}, \mathbb{R})$、$K \in \mathcal{K}(\mathbb{P})$、$\varepsilon > 0$ に対し $B(f; K, \varepsilon) := \{g \in C(\mathbb{P}, \mathbb{R}) : \forall x \in K,\ |g(x) - f(x)| < \varepsilon\}$ とおき、$\{B(f; K, \varepsilon) : K \in \mathcal{K}(\mathbb{P}),\ \varepsilon > 0\}$ を $f$ の基本開近傍系とする位相空間を $C_{\mathcal{K}(\mathbb{P})}(\mathbb{P}, \mathbb{R})$ と書く。また $C_k(\mathbb{P}, \mathbb{R})$ を $C(\mathbb{P}, \mathbb{R})$ にコンパクト開位相 $\tau_k$（準基 $\{W(K, U) : K \in \mathcal{K}(\mathbb{P}),\ U \subseteq \mathbb{R}\text{ 開}\}$、$W(K, U) := \{f \in C(\mathbb{P}, \mathbb{R}) : f(K) \subseteq U\}$）を入れた空間とし、$\mathbf{0} \in C(\mathbb{P}, \mathbb{R})$ を恒等的に $0$ をとる定数関数とする。また位相空間が非 $\sigma$-離散であるとは、可算個の離散部分空間の和として表せないことをいう。各 $K \in \mathcal{K}^*(\mathbb{P})$ に対し累積最大値列 $\tilde{b}_K(i) := \max_{0 \le j \le i} \max_{x \in K} x(j)$ により $\varphi(K) := \{y \in \mathbb{P} : \forall i \in \mathbb{N},\ y(i) \le \tilde{b}_K(i)\}$ とおくと、次が成り立つ：(1) $\varphi : \mathcal{K}^*(\mathbb{P}) \to \mathcal{K}^*(\mathbb{P})$ は well-defined（$K \subseteq \varphi(K) \in \mathcal{K}^*(\mathbb{P})$）であり、さらに有限木 $T_V$ から構成される非空有限集合値写像 $\Phi : \mathcal{O}^*(\mathbb{P}) \to \mathcal{K}^*(\mathbb{P})$ であって、すべての $V \in \mathcal{O}^*(\mathbb{P})$ で $\Phi(V) \subseteq V$ かつすべての $K \in \mathcal{K}^*(\mathbb{P})$ で $V \cap K \neq \emptyset \implies \varphi(K) \cap \Phi(V) \neq \emptyset$ を満たすものが存在する；(2) したがって $C_k(\mathbb{P}, \mathbb{R})$ は $C_{\mathcal{K}(\mathbb{P})}(\mathbb{P}, \mathbb{R})$ と位相が一致し、非可算・非 $\sigma$-離散・$\mathbf{0}$ において非第一可算な $T_3$ 空間であり、かつ $M_3$ 空間（`Proj.IsM3`）である。

## L-0062 [非形式検証済み/未着手]
$(X, \tau_X)$ を非空位相空間、$(M, d)$ を距離空間とし、$C(X, M)$ を連続写像全体とする。$X$ の非空コンパクト部分集合族を $\mathcal{K}^*(X)$、すべてのコンパクト部分集合族を $\mathcal{K}(X)$ とするとき次が成り立つ：(1) $M(K, U) := \{f \in C(X, M) : f(K) \subseteq U\}$（$K \in \mathcal{K}(X)$、$U \subseteq M$ 開）を準開基とするコンパクト開位相 $\tau_{\mathrm{co}}(X, M)$ は、各 $f \in C(X, M)$ の基本開近傍系を $\{B_M(f; K, \varepsilon) : K \in \mathcal{K}^*(X),\ \varepsilon > 0\}$（ただし $B_M(f; K, \varepsilon) := \{g \in C(X, M) : \forall x \in K,\ d(f(x), g(x)) < \varepsilon\}$）とする位相 $\tau_{\mathrm{uc}}(X, M)$ と一致する（また $K \in \mathcal{K}^*(X)$ 上の連続関数 $x \mapsto d(f(x), g(x))$ は最大値をとるため $\forall x \in K,\ d(f(x), g(x)) < \varepsilon$ は $\sup_{x \in K} d(f(x), g(x)) < \varepsilon$ と同値である）；(2) 任意の部分空間 $A \subseteq M$ に対し、$C_k(X, A)$ のコンパクト開位相 $\tau_{\mathrm{co}}(X, A)$ は $C_k(X, M)$ からの部分空間位相と一致し、さらに $A$ が $M$ の閉集合ならば $C(X, A)$ は $C_k(X, M)$ の閉部分集合である。

## L-0324 [非形式検証済み/未着手]
$X$ を可分完備距離化可能な空間（$X=\emptyset$ を許す）、$M$ を可分距離化可能な空間（$M=\emptyset$ を許す。完備性は不要）とする。このときコンパクト開位相の $C_k(X,M)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）であり、その任意の部分空間も $M_3$ 空間である。

## L-0332 [非形式検証済み/形式検証済み]
位相空間 $Z$ の可算ネットワークとは、$Z$ の部分集合の高々可算な族 $\mathcal M$ で、任意の開集合 $O\subseteq Z$ と $p\in O$ に対し $p\in M\subseteq O$ となる $M\in\mathcal M$ があるものをいう（元が閉であることは求めない）。空間が可分とは、高々可算な稠密部分集合を持つことをいう。$(Y,\tau)$ を可分な $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$Y=\emptyset$ を許す）とする。このとき次が成り立つ。
(a) $Y$ の任意の開被覆は高々可算な部分被覆を持つ。
(b) $Y$ は閉集合だけからなる可算ネットワークを持つ。
(c) $Y$ の任意の部分空間 $A$ は可算ネットワークを持ち、可分である。
また、次は $M_3$ 性を仮定せずに成り立つ。
(d) 可算ネットワークを持つ任意の位相空間 $Z$ について、$Z$ の任意の部分空間は可算ネットワークを持ち、可分である。

## L-0333 [非形式検証済み/未着手]
位相空間は `Type 0` のものとする。空間 $Z$ に対し、$A_H(Z)$、$K_H(Z)=Z\setminus A_H(Z)$ は [L-0188] の定義による。空間が可分とは高々可算な稠密部分集合を持つこと、可算ネットワークを持つとは、部分集合の高々可算な族 $\mathcal M$ で、任意の開集合 $O$ と $p\in O$ に対し $p\in M\subseteq O$ となる $M\in\mathcal M$ があるものを持つことをいう。
(1) $X$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とする。$X$ の空でない全ての閉部分空間 $C$ で $A_H(C)\neq\emptyset$ ならば、$X$ は $M_1$ 空間（`Proj.IsM1`）である。
(2) 次の 3 命題は互いに同値である。(T) 空でない全ての可分な $M_3$ 空間 $Y$ で $A_H(Y)\neq\emptyset$。(S) 全ての可分な $M_3$ 空間は $M_1$ 空間である。(N) 可算ネットワークを持つ全ての $M_3$ 空間は $M_1$ 空間である。
（(T)、(S)、(N) の真偽は主張しない。）

## L-0432 [非形式検証済み/未着手]
位相空間は `Type 0` のものとする。位相空間 $X$ が **WAP** であるとは、$X$ の閉でない任意の部分集合 $A$ に対し、点 $p\in\operatorname{cl}A\setminus A$ と部分集合 $F\subseteq A$ で $\operatorname{cl}F=F\cup\{p\}$ となるものがあることをいう。性質 (P) は [L-0370] の定義（全ての開集合 $O$ と全ての $p\in\operatorname{cl}O\setminus O$ に対し、閉集合からなる閉包保存族 $\mathcal B$ で、$p$ の任意の開近傍 $U$ に $p\in B\subseteq U$ となる $B\in\mathcal B$ があり、全ての $B\in\mathcal B$ が $B=\operatorname{cl}(B\cap O)$ を満たすものが存在する）とする。このとき、WAP である全ての $M_3$ 空間 $X$（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）は、性質 (P) を持ち、かつ $M_1$ 空間（`Proj.IsM1`）である。

## L-0442 [非形式検証済み/未着手]
位相空間は `Type 0` とする。可算ネットワークとは、部分集合の高々可算な族 $\mathcal M$ で、任意の開集合 $O$ と $p\in O$ に対し $p\in M\subseteq O$ となる $M\in\mathcal M$ があるもの。可算 k-ネットワークとは、部分集合の高々可算な族 $\mathcal N$ で、任意のコンパクト $K$ と開集合 $O\supseteq K$ に対し、有限個の元の和 $H$ で $K\subseteq H\subseteq O$ となるものがあるもの。
(1) $X$ を可算ネットワークを持つ $M_3$ 空間とする。高々可算な $D\subseteq X$ があって次が成り立つ。$X\times(\mathbb N\cup\{\infty\})$ を台とし、$X\times\mathbb N$ の点を孤立点、$(x,\infty)$ の基本近傍を $W(U,m)=U\times(\{\infty\}\cup\{k:k\ge m\})$（$x\in U$ 開、$m\in\mathbb N$）とする空間（[L-0108] の構成）の部分空間 $Y:=X\times\{\infty\}\cup D\times\mathbb N$ は、可算ネットワークを持つ $M_1$ 空間で、$X\times\{\infty\}$ は $Y$ の閉部分空間で $X$ と同相、$D\times\mathbb N$ の各点は $Y$ の孤立点である。$X$ が可算 k-ネットワークを持てば $Y$ も持つ。
(2) 次の 2 命題は同値である。(T) 可算 k-ネットワークを持つ全ての $M_3$ 空間は $M_1$ である。(T') 可算 k-ネットワークを持つ $M_1$ 空間の閉部分空間は全て $M_1$ である。
(3) 次の 3 命題は互いに同値である。(N) 可算ネットワークを持つ全ての $M_3$ 空間は $M_1$ である。(N') 可算ネットワークを持つ $M_1$ 空間の閉部分空間は全て $M_1$ である。(S) 全ての可分な $M_3$ 空間は $M_1$ である。
(4) (T') と (N') は、閉部分空間を「補集合が高々可算個の孤立点であるもの」に限った命題に置き換えても、それぞれ (T)、(N) と同値である。
（(T)、(N)、(S) の真偽は主張しない。）

## L-0443 [非形式検証済み/未着手]
$\mathbb P=\mathbb N^{\mathbb N}$、$E=C_k(\mathbb P,\mathbb R)$（コンパクト開位相）とする。可算 k-ネットワークとは、部分集合の高々可算な族 $\mathcal N$ で、任意のコンパクト $\mathcal K$ と開集合 $O\supseteq\mathcal K$ に対し、有限個の元の和 $H$ で $\mathcal K\subseteq H\subseteq O$ となるものがあるもの。可算ネットワークはコンパクト集合を 1 点に限った条件を満たす高々可算な族。
(1) $E$ の全ての部分空間は可算 k-ネットワークと可算ネットワークを持つ。
(2) 命題「可算 k-ネットワークを持つ全ての $M_3$ 空間は $M_1$ である」から「$C_k(\mathbb P,\mathbb R)$ の全ての部分空間は $M_1$ である」が従う。

## L-0444 [非形式検証済み/未着手]
位相空間は `Type 0` とする。$\mathbb P=\mathbb N^{\mathbb N}$、$E:=C_k(\mathbb P,\mathbb R)$（コンパクト開位相）とする。$A_H$ は [L-0188] の定義。
(1) 任意の部分空間 $X\subseteq E$ に対し、$M_1$ である部分空間 $Y\subseteq E$ と、$Y$ の閉部分空間 $X'$ で $X$ と同相かつ $Y\setminus X'$ が高々可算個の $Y$ の孤立点であるものがある。$X$ が $E$ の閉集合なら $Y$ も $E$ の閉集合にとれる。
(2) 次の 4 条件は互いに同値である。(a) $E$ の全ての部分空間は $M_1$。(b) $E$ の全ての閉部分空間は $M_1$。(c) $E$ の閉部分空間で $M_1$ であるもの $Y$ の閉部分空間は全て $M_1$。(d) $E$ の空でない全ての閉部分空間 $C$ で $A_H(C)\ne\emptyset$。
（(a)-(d) の真偽は主張しない。）

## L-0531 [非形式検証済み/未着手]
ℝ（標準 Euclid 距離）において ℚ ⊆ ℝ、𝒩_ℚ := {N ⊆ ℚ : int_ℝ(cl_ℝ(N)) = ∅} とおき、L-0530 の空間 Y_0 := Y(ℝ, ℚ, 𝒩_ℚ) ∈ Type 0 を定める。このとき Y_0 は次を満たす。(1) Proj.IsM3(Y_0)、Iso(Y_0) = ℚ × {1}（可算無限）が Y_0 で稠密、かつ Iso(Y_0) ⊊ Y_0（非可算・可分・非離散）。(2) δ(Iso(Y_0)) = Iso(Y_0)。(3) Y_0 は WAP・逐次・Fréchet–Urysohn・k-空間・第一可算のいずれでもない。(4) Proj.IsM1(Y_0) かつ K_H(Y_0) = ∅（強形 𝒮 の実例ではない）。

## L-0575 [非形式検証済み/未着手]
$\mathbb{N} := \{0, 1, 2, \dots\}$、$\mathbb{P} := \mathbb{N}^{\mathbb{N}}$、$E := C_k(\mathbb{P}, \mathbb{R})$（コンパクト開位相）、$B$ を蝶ネクタイ空間（`[L-0572]`；$B_0 = \mathbb{R} \times \{0\}$、$B_+ = \{(u, v) \in \mathbb{R}^2 : v \neq 0\}$）、$W := E \times B$ とし、$\mathbb{R}$ は標準 Euclid 位相を持つものとする。`Proj.IsM1`・`Proj.IsM3` は `SPEC.md` §2.4・§2.6、$A_H, K_H, C_{\mathrm{CP}}$ は `[L-0188]` の定義、$\mathrm{Iso}(Y) := \{y \in Y : \{y\} \in \tau_Y\}$、性質 `(P)` は `[L-0370]` の定義に従う。次の命題を考える：
- (A) $\forall Y \subseteq W,\ \mathrm{Proj.IsM1}(Y)$（`[L-0572]`(b) と `[L-0281]`(1) より各 $Y$ について $C_{\mathrm{CP}}(Y) = Y$ および $K_H(Y) = \emptyset$ と同値）。
- (B) $\forall Y \subseteq W$（$Y$ は $W$ の閉部分空間）, $\mathrm{Proj.IsM1}(Y)$。
- (C) $\forall S \subseteq E,\ \mathrm{Proj.IsM1}(S)$。
- ($\mathrm{C}_1$) $\forall S \subseteq E \times \mathbb{R},\ \mathrm{Proj.IsM1}(S)$。
- (D) $\forall F \subseteq E$（$F$ は $E$ の閉部分空間）, $\mathrm{Proj.IsM1}(F)$。
- (E) $\forall C \subseteq E$（$C$ は $E$ の空でない閉部分空間）, $A_H(C) \neq \emptyset$。
- (F) $\forall Y \subseteq W,\ (\operatorname{cl}_Y(\mathrm{Iso}(Y)) = Y \implies \mathrm{Proj.IsM1}(Y) \land K_H(Y) = \emptyset)$。
- (G) $\forall Y \subseteq W,\ Y$ は性質 `(P)`（`[L-0370]` の定義）を持つ。
- (H) $\forall S \subseteq E,\ (\operatorname{cl}_S(\mathrm{Iso}(S)) = S \implies \mathrm{Proj.IsM1}(S) \land K_H(S) = \emptyset)$。
- ($\mathrm{H}_1$) $\forall S \subseteq E \times \mathbb{R},\ (\operatorname{cl}_S(\mathrm{Iso}(S)) = S \implies \mathrm{Proj.IsM1}(S) \land K_H(S) = \emptyset)$。
- (I) $\forall S \subseteq E,\ S$ は性質 `(P)` を持つ。
- ($\mathrm{RC}_W$) $\forall V \in \tau_W,\ \mathrm{Proj.IsM1}(\operatorname{cl}_W(V))$。
- ($\mathrm{RC}_E$) $\forall U \in \tau_E,\ \mathrm{Proj.IsM1}(\operatorname{cl}_E(U))$。
このとき ZFC 無条件で次がすべて成り立つ：
1. (A) $\iff$ (B) $\iff$ (C) $\iff$ ($\mathrm{C}_1$) $\iff$ (D) $\iff$ (E)。
2. (F) $\iff$ (G)、(H) $\iff$ ($\mathrm{H}_1$) $\iff$ (I)、(A) $\implies$ (F) $\implies$ (H)。
3. (A) $\implies$ ($\mathrm{RC}_W$) $\implies$ ($\mathrm{RC}_E$)。
（各命題の真偽そのものは主張しない。）

## L-0583 [非形式検証済み/未着手]
ℕ := {0, 1, 2, …}、ℙ := ℕ^ℕ（離散 ℕ の可算直積位相）、P_fan := {𝟎} ∪ {p_{k, j} : k, j ∈ ℕ} ⊆ C_k(ℙ, ℝ)（[L-0576] の定義および部分空間位相 τ_fan）、Z_1 := P_fan^ℕ（積位相）、Z_2 := C_k(ℙ, ℝ)（コンパクト開位相）、Z_3 := C_k(ℙ, ℝ) × ℕ（ℕ は離散位相、積位相）とする。また位相空間が σ-閉 WAP であるとは、閉部分空間の列 (F_m)_{m ∈ ℕ}（空集合を許す）が存在して全空間 = ⋃_{m ∈ ℕ} F_m かつ各 (F_m, τ_{F_m}) が [L-0564] の意味で WAP（閉でない任意の部分集合 A に対し p ∈ cl(A) ∖ A と F ⊆ A で cl(F) = F ∪ {p} となるものが存在）となることをいう。このとき次が成り立つ：
1. Z_1 は空でない Baire 空間であり、Z_1 のいかなる空でない開集合 V（積位相）も、Z_1 と同相な Z_1 の閉部分空間 C ⊆ V を含む。
2. Z_1 が σ-閉 WAP であることと、Z_1 自身が WAP であることは同値である。また、もし Z_1 が WAP でないならば、Z_2 および Z_3 も σ-閉 WAP ではない。
3. Z ∈ {Z_1, Z_2, Z_3} のいずれも、Z = ⋃_{m ∈ ℕ} F_m（各 F_m は Z の閉部分集合、空集合を許す）であって各 (F_m, τ_{F_m}) が逐次空間・Fréchet–Urysohn 空間・k-空間・第一可算空間・距離化可能空間・可算コンパクト空間・擬コンパクト空間（定義は [L-0558], [L-0559]）のいずれか 1 つ（m ごとに異なってよい）を満たすという表示を持たない。とくに Z_1, Z_2, Z_3 はいずれも [L-0566] の仮定における逐次・Fréchet–Urysohn・k-空間・第一可算の σ-閉被覆を持たない。

## L-0588 [非形式検証済み/未着手]
ℕ := {0, 1, 2, …}、ℙ := ℕ^ℕ（離散 ℕ の可算直積位相）、E := C_k(ℙ, ℝ)（コンパクト開位相）とする。ℙ 上の座標ごとの半順序を x ≤ y :⇔ ∀ i ∈ ℕ, x(i) ≤ y(i) で定め、
C_cw := {f ∈ E : ∀ x, y ∈ ℙ, x ≤ y ⇒ f(x) ≤ f(y)}
（E からの部分空間位相 τ_cw）と定義する。また P_fan ⊆ E（部分空間位相 τ_fan）および Z_1 := P_fan^ℕ（積位相）は [L-0576] の定義に従う。このとき次が成り立つ：
- (a) C_cw は E の空でない閉部分空間であり、Proj.IsM3(C_cw) である。また C_cw は退化せず、非線形（−f で閉じない）・非対称・clopen 貼合せ非閉包（[L-0328] の性質 (P) を満たさない）な閉凸錐である。
- (b) C_cw は [L-0586] の条件 (EB) を満たす（x_0 = 0^ω, δ = 1/2）。したがって C_cw は第一類空間であり、いかなる非空開部分集合 W ∈ τ_cw も W で稠密な Baire 部分空間を含まない（[L-0559](3d) の条件を充足）。
- (c) C_cw はいかなる点 f ∈ C_cw においても第一可算ではない（[L-0559](3a) の条件を充足）。
- (d) 任意の非空開集合 W ∈ τ_cw は、Z_1 = P_fan^ℕ と同相な C_cw の閉部分空間を含む。したがって W は F_σ-距離化可能でなく（[L-0559](3c) の条件を充足）、またいかなる点 f ∈ C_cw も [L-0559] の (e2) 逐次・(e3) Fréchet–Urysohn・(e4) k-空間・(e5) 第一可算・(e6) 距離化可能・(e7) 可算コンパクトまたは擬コンパクトのいずれかを満たす近傍を持たない（クラス ℰ のうち (e1) WAP のみ未確認）。

## L-0622 [非形式検証済み/未着手]
ℕ := {0, 1, 2, …} とし、ℚ には ℝ の標準 Euclid 距離 d(x, y) := |x - y| の制限が誘導する位相 τ_ℚ を与える。𝒩_ℚ := {N ⊆ ℚ : int_ℚ(cl_ℚ(N)) = ∅} とし、[L-0530] の構成により台集合 X_nw := (ℚ × {0}) ∪ (ℚ × {1}) ∈ Type 0 上の位相空間 X_nw := Y(ℚ, ℚ, 𝒩_ℚ) を定める（基本近傍 W(U, N) := (U × {0}) ∪ ((U ∖ N) × {1})、ここで U ∈ τ_ℚ, N ∈ 𝒩_ℚ）。このとき次が成り立つ：
1. X_nw は可算無限である（有限・1 点・離散のいずれでもない）。
2. Proj.IsM3(X_nw) であり、さらに X_nw は M_0 空間（T_3 空間かつ各元が clopen（開かつ閉）である σ-閉包保存開基を持つ空間）、したがって Proj.IsM1(X_nw) である。
3. Iso(X_nw) = ℚ × {1} は X_nw で開かつ稠密な真部分集合であり、ℚ × {0} = X_nw ∖ (ℚ × {1}) は X_nw で閉かつ疎（int_{X_nw}(ℚ × {0}) = ∅）であり、部分空間 (ℚ × {0}, τ_{ℚ × {0}}) は (ℚ, τ_ℚ) と位相同型である。
4. X_nw は WAP（[L-0564] の定義：閉でない任意の部分集合 A に対し p ∈ cl(A) ∖ A と F ⊆ A で cl(F) = F ∪ {p} を満たすものが存在する）・逐次空間（列閉集合は閉）・Fréchet–Urysohn 空間（x ∈ cl(B) なら B の点列が x に収束）・k-空間（すべてのコンパクト C で B ∩ C が C で閉なら B は閉）・第一可算空間・距離化可能空間・可算コンパクト空間（任意の可算開被覆が有限部分被覆を持つ）・擬コンパクト空間（任意の連続関数 g : X_nw → ℝ が有界）のいずれでもない。
5. （補助事実）(c_k)_{k ∈ ℕ} が ℚ 内の点列であって、(a) ある x ∈ ℝ に ℝ において収束する、または (b) 任意の M ∈ ℝ に対しある K ∈ ℕ が存在してすべての k ≥ K で |c_k| > M を満たす、のいずれかが成り立つならば、S := {c_k : k ∈ ℕ} ∈ 𝒩_ℚ である。

## L-0624 [非形式検証済み/未着手]
ℕ := {0, 1, 2, …} とし、[L-0623] の空間 (Z_nw, τ_{Z_nw}) において、K ⊆ Z_nw を (a) ある非空開集合 U ∈ τ_{Z_nw} を含む部分集合（とくに K = Z_nw）、または (b) (Z_nw, τ_{Z_nw}) と位相同型な部分集合、のいずれかとする。このとき K の閉部分集合列 (F_n)_{n ∈ ℕ}（空集合を許す）であって、(i) K = ⋃_{n ∈ ℕ} F_n、かつ (ii) 各 n ∈ ℕ について部分空間 (F_n, τ_{F_n}) が [L-0559] のクラス ℰ（(e1) WAP［[L-0564] の定義］、(e2) 逐次、(e3) Fréchet–Urysohn、(e4) k-空間、(e5) 第一可算、(e6) 距離化可能、(e7) 可算コンパクトまたは擬コンパクト、のいずれか；n ごとに異なってよい）に属する、というものは存在しない。とくに、閉部分集合列 (F_n)_{n ∈ ℕ}（空集合を許す）で Z_nw = ⋃_{n ∈ ℕ} F_n かつ各 F_n が WAP・逐次・Fréchet–Urysohn・k-空間・第一可算のいずれかを満たすもの（σ-閉 WAP 条件および 5 条件の可算閉被覆条件）は存在しない。

## X-0148
- round: R35
- source: R35-P2, R35-P4
- statement: 孤立点の全体 $I$ が稠密な全ての `Type 0` の $M_3$ 空間 $Y$（clopen 開基を持つ距離空間への連続単射を持つものに限っても）で、$\delta'^\infty(I)=Y$ が成り立つ。ここで $\delta'(A):=A\cup\{p:\exists E\subseteq A,\ p\in\operatorname{cl}E\subseteq A\cup\{p\}\}$、$\delta'^\infty(I)$ はその超限反復。（したがって「全ての $M_3$ 空間は WAP である」も偽。残り $Y\setminus\delta'^\infty(I)$ が常に $\sigma$-離散である、という修正形も偽。）
- counterexample: $Y=\mathbb Q\times\{0,1\}$。$\mathbb Q\times\{1\}$ の点は孤立させ、$(x,0)$ の基本近傍を $W(U,N):=(U\times\{0\})\cup((U\setminus N)\times\{1\})$（$U$ は $x$ を含む $\mathbb Q$ の開集合、$N\subseteq\mathbb Q$ は疎集合）とする。$Y$ は可算な $M_3$ 空間（よって [L-0021] より $M_1$）で、$I=\mathbb Q\times\{1\}$ は稠密、$\delta'(I)=I\ne Y$。$\mathbb Q$ を $\mathbb Q\times 2^{\mathbb N}$ に替えると残り $Y\setminus I\cong\mathbb Q\times2^{\mathbb N}$ は $\sigma$-離散でない。別の例は R35-P2（$\mathbb Q\times\{0\}$ に集積する格子点を足し、集積点集合が散在な部分を除いた近傍を入れた空間）。いずれも $M_1$ であり、主定理の反例ではない。
- how_verified: $E'\subseteq X$ に対し $\operatorname{cl}_Y(E'\times\{1\})\setminus(E'\times\{1\})=\operatorname{cl}\operatorname{int}\operatorname{cl}E'\times\{0\}$。空でない正則閉集合は、孤立点のない $T_1$ 空間では無限なので、一点にならない。よって $\delta'(I)=I$。$M_3$ 性は、$X$ の層化と $X$ の疎集合への可算分割から層化を直接作って示す。R35-P2、R35-P4 の草稿検証がそれぞれ合格し、横断検証が両構成の層化の段を追い直した。

## X-0258
- round: R56
- source: R56-P2
- statement: 決定的（方向全体を閉じる）：空間 C_cw^{sub} := {f ∈ C_k(ℕ^ℕ, ℝ) : f(0^ω) = 0 ∧ 単調 ∧ 劣加法}（部分空間位相 τ_{sub}）において、定数関数 𝟎 が 𝟎 ∉ C_CP(C_cw^{sub})（したがって K_H(C_cw^{sub}) = {𝟎} 型の反例候補になる）という主張は偽である。
- counterexample: L-0648（R56-P2 の定理）が ZFC で 𝟎 ∈ C_CP(C_cw^{sub})（および [L-0188] の定義より 𝟎 ∈ A_H(C_cw^{sub})、したがって 𝟎 ∉ K_H(C_cw^{sub})）を自己完結に証明した。なお C_cw^{sub} 全体の Proj.IsM1 性自体は未確定である。
- how_verified: R56-P2 の全証明を P2.json（合格, confidence: 0.94）および cross.json（支持）が独立検算し、R55 cross.json の疑義（X-0255）が完全解消されたことを確認した。決定的（方向全体を閉じる）

## X-0259
- round: R56
- source: R56-P2 / cross.json
- statement: 決定的（方向全体を閉じる）：E := C_k(ℕ^ℕ, ℝ) の単調・凸・劣加法型部分空間から 𝟎 ∉ C_CP となる M_3 ∧ ¬M_1 反例を構成する探索路線（R56-P2 計画 (d) の継続条件に該当）。
- counterexample: 既知の [L-0597]（C_cw）・[L-0598]（C_cw^{gap}）・[L-0599]（C_cw^0, C_cw^{sup}）に加え、残る最後の反例候補 C_cw^{sub} でも L-0648 により 𝟎 ∈ C_CP(C_cw^{sub}) が確立された。また L-0645(1)（P_3(Y, O) = C_CP(R) ∩ M）との組み合わせにより、仮に C_cw^{sub} と同相な空間を M_1 空間の正則閉部分空間 R = cl_Y(O) として埋め込めても 𝟎 の像は自動的に P_3(Y, O) に属するため、𝟎 を特異点とする (P1-M) 反例も C_cw^{sub} からは作れない。
- how_verified: R56-P2 検証判定（P2.json target_match_note）が計画 (d) の「E の部分空間の反例探索路線を行き止まりとして閉じる」条件の充足を確認し、cross.json も L-0648 + L-0645(1) の組合せによる事前除外を確認した。決定的（方向全体を閉じる）

