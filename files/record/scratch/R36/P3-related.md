## L-0423 [非形式検証済み/未着手] deps=['L-0421', 'L-0422', 'L-0002', 'L-0005', 'L-0025', 'L-0377'] 証明: ledger/proofs/L-0423.md
仮定: ['X は M_3 空間', 'X は、距離化可能な閉部分空間の可算和である空間の高々可算積に埋め込める']
位相空間は `Type 0` のものとする。(1) $X$ を $M_3$ 空間（`SPEC.md` §2.6、空を許す）とする。高々可算集合 $J$ と位相空間の族 $\{W_j\}_{j\in J}$ があり、各 $W_j$ は部分空間として距離化可能な閉集合の可算和（空集合を許す）で、$X$ は $\prod_{j\in J}W_j$ に位相埋め込みできるとする（パラコンパクト性も分離公理も $W_j$ に仮定しない）。このとき $X$ は $M_1$ 空間（`Proj.IsM1`）である。(2) [L-0069] の $\mu$-空間の定義の「$F_\sigma$-距離化可能」を「距離化可能な閉部分空間の可算和」と読むと、$M_3$ である $\mu$-空間は $M_1$ 空間で、$M_3$ である $\mu$-空間の任意の部分空間も $M_1$ 空間である。(3) 同じ読みの下で、命題 (T)「全ての $M_1$ 空間は $\mu$-空間である」を仮定すれば、全ての $M_3$ 空間は $M_1$ 空間である。（(T) の真偽は主張しない。）

## L-0362 [非形式検証済み/未着手] deps=['L-0264'] 証明: ledger/proofs/L-0362.md
仮定: ['$J=J_0\\sqcup J_1$ は高々可算集合で、$J_0$ は有限である', '$j\\in J_0$ なら $W_j$ は $F_\\sigma$-距離化可能、$j\\in J_1$ なら $W_j$ は距離化可能である', '$X$ は $\\prod_{j\\in J}W_j$ に位相埋め込みできる', '(2) だけで、$X$ が $M_3$ 空間であることを仮定する']
位相空間が $F_\sigma$-距離化可能とは、その空間の閉集合の可算和 $\bigcup_{k\in\mathbb N}Y_k$ として表され、各 $Y_k$ が部分空間位相で距離化可能であることをいう（$Y_k=\emptyset$ を許す。[L-0265] と同じ定義）。$J$ を高々可算集合とし、$J=J_0\sqcup J_1$、$J_0$ は有限とする（$J_0=\emptyset$、$J_1=\emptyset$、$J=\emptyset$ を許す）。$\{W_j\}_{j\in J}$ を位相空間の族で、$j\in J_0$ なら $W_j$ は $F_\sigma$-距離化可能、$j\in J_1$ なら $W_j$ は距離化可能であるものとする（パラコンパクト性は仮定しない）。位相空間 $X$ が積空間 $\prod_{j\in J}W_j$ に位相埋め込みできるとする。このとき次が成り立つ。
(1) $X$ は $F_\sigma$-距離化可能である。
(2) さらに $X$ が $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）ならば、$X$ は $M_1$ 空間（`Proj.IsM1`）である。
（距離化可能でない因子が無限個ある場合については何も主張しない。）

## L-0382 [非形式検証済み/未着手] deps=['L-0047'] 証明: ledger/proofs/L-0382.md
仮定: ['(1) では $A$ は完全不連結、$B$ は第一可算。', '(2) では各 $A_i$ は $M_0$ 空間、$B$ は第一可算。']
$\mathbb P=\mathbb N^{\mathbb N}$、$X=C_k(\mathbb P,\mathbb R)$（コンパクト開位相）とする。位相空間が完全不連結とは、空でない連結部分集合が全て 1 点であることをいう。$M_0$ 空間とは、clopen 集合からなる $\sigma$-閉包保存開基を持つ $T_3$ 空間をいう。このとき次が成り立つ。
(1) $A$ が完全不連結空間、$B$ が第一可算空間ならば、$X$ は積空間 $A\times B$ に位相埋め込みできない。
(2) $\{A_i\}_{i\in S}$ が $M_0$ 空間の任意の族（$S$ は任意の集合）、$B$ が第一可算空間ならば、$X$ は $(\prod_{i\in S}A_i)\times B$ に位相埋め込みできない。

## L-0389 [非形式検証済み/未着手] deps=['L-0002', 'L-0013', 'L-0039', 'L-0047', 'L-0362', 'L-0385', 'L-0387'] 証明: ledger/proofs/L-0389.md
仮定: ['ほかの仮定はない（ZFC）。$A(E)$ が $M_3$ であることは仮定しない。']
$\mathbb N=\{0,1,2,\dots\}$、$\mathbb P=\mathbb N^{\mathbb N}$、$E:=C_k(\mathbb P,\mathbb R)$（コンパクト開位相）とし、$A(E)$ を、$E$ 上の自由 Abel 群に、標準写像を連続にする最も細かい群位相を入れたもの（L-0385 の $\tau_T$）とする。位相空間が $F_\sigma$-距離化可能とは、部分空間として距離化可能な閉集合（空集合を許す）の可算和で表されることをいう（[L-0265]）。$k_\omega$ 空間とは、コンパクト集合の増大列 $(K_n)$ の和で、全ての $K_n$ との共通部分が $K_n$ で閉である集合が閉になる空間をいう。このとき次が成り立つ。
(1) $E$ は $F_\sigma$-距離化可能でない。
(2) $A(E)$ は第一類空間で、Baire 空間でない。
(3) $A(E)$ は $F_\sigma$-距離化可能でない。
(4) $A(E)$ は $\sigma$-コンパクトでなく、$k_\omega$ 空間でもない。
(5) $A(E)$ はどの点でも第一可算でない。
(6) $A(E)$ は、有限個の $F_\sigma$-距離化可能空間と高々可算個の距離化可能空間の積に位相埋め込みできない。

## L-0047 [非形式検証済み/未着手] deps=['L-0030', 'L-0039', 'L-0040'] 証明: ledger/proofs/L-0047.md
仮定: ['$\\mathbb{P} = \\mathbb{N}^{\\mathbb{N}}$ は離散空間 $\\mathbb{N}$ の可算直積空間であり、$C_k(\\mathbb{P}, \\mathbb{R})$ はコンパクト開位相 $\\tau_k$ を備える。']
$\mathbb{P} := \mathbb{N}^{\mathbb{N}}$（離散位相を持つ $\mathbb{N} = \{0, 1, 2, \dots\}$ の可算直積位相空間）、$\mathcal{K}(\mathbb{P})$ を $\mathbb{P}$ のコンパクト部分集合全体、$\mathcal{K}^*(\mathbb{P}) := \mathcal{K}(\mathbb{P}) \setminus \{\emptyset\}$、$\mathcal{O}^*(\mathbb{P})$ を $\mathbb{P}$ の非空な開かつ閉（clopen）部分集合全体とする。連続関数全体の集合 $C(\mathbb{P}, \mathbb{R})$ において、各 $f \in C(\mathbb{P}, \mathbb{R})$、$K \in \mathcal{K}(\mathbb{P})$、$\varepsilon > 0$ に対し $B(f; K, \varepsilon) := \{g \in C(\mathbb{P}, \mathbb{R}) : \forall x \in K,\ |g(x) - f(x)| < \varepsilon\}$ とおき、$\{B(f; K, \varepsilon) : K \in \mathcal{K}(\mathbb{P}),\ \varepsilon > 0\}$ を $f$ の基本開近傍系とする位相空間を $C_{\mathcal{K}(\mathbb{P})}(\mathbb{P}, \mathbb{R})$ と書く。また $C_k(\mathbb{P}, \mathbb{R})$ を $C(\mathbb{P}, \mathbb{R})$ にコンパクト開位相 $\tau_k$（準基 $\{W(K, U) : K \in \mathcal{K}(\mathbb{P}),\ U \subseteq \mathbb{R}\text{ 開}\}$、$W(K, U) := \{f \in C(\mathbb{P}, \mathbb{R}) : f(K) \subseteq U\}$）を入れた空間とし、$\mathbf{0} \in C(\mathbb{P}, \mathbb{R})$ を恒等的に $0$ をとる定数関数とする。また位相空間が非 $\sigma$-離散であるとは、可算個の離散部分空間の和として表せないことをいう。各 $K \in \mathcal{K}^*(\mathbb{P})$ に対し累積最大値列 $\tilde{b}_K(i) := \max_{0 \le j \le i} \max_{x \in K} x(j)$ により $\varphi(K) := \{y \in \mathbb{P} : \forall i \in \mathbb{N},\ y(i) \le \tilde{b}_K(i)\}$ とおくと、次が成り立つ：(1) $\varphi : \mathcal{K}^*(\mathbb{P}) \to \mathcal{K}^*(\mathbb{P})$ は well-defined（$K \subseteq \varphi(K) \in \mathcal{K}^*(\mathbb{P})$）であり、さらに有限木 $T_V$ から構成される非空有限集合値写像 $\Phi : \mathcal{O}^*(\mathbb{P}) \to \mathcal{K}^*(\mathbb{P})$ であって、すべての $V \in \mathcal{O}^*(\mathbb{P})$ で $\Phi(V) \subseteq V$ かつすべての $K \in \mathcal{K}^*(\mathbb{P})$ で $V \cap K \neq \emptyset \implies \varphi(K) \cap \Phi(V) \neq \emptyset$ を満たすものが存在する；(2) したがって $C_k(\mathbb{P}, \mathbb{R})$ は $C_{\mathcal{K}(\mathbb{P})}(\mathbb{P}, \mathbb{R})$ と位相が一致し、非可算・非 $\sigma$-離散・$\mathbf{0}$ において非第一可算な $T_3$ 空間であり、かつ $M_3$ 空間（`Proj.IsM3`）である。

## L-0269 [非形式検証済み/未着手] deps=['L-0039', 'L-0047', 'L-0151', 'L-0184', 'L-0268'] 証明: ledger/proofs/L-0269.md
仮定: ['$X=C_k(\\mathbb P,\\mathbb R)$ はコンパクト開位相を持つ。ほかの仮定はない（ZFC）。']
$\mathbb N=\{0,1,2,\dots\}$、$\mathbb P=\mathbb N^{\mathbb N}$、$X=C_k(\mathbb P,\mathbb R)$（コンパクト開位相、`[L-0047]`）とし、$A_H(X)$、$C_{\mathrm{CP}}(X)$ は `[L-0184]` の定義による。このとき次が成り立つ。
(1) 定数関数 $\mathbf 0$ は $X$ で単一 CP 開近傍基を持つ。すなわち、開集合からなる単一の閉包保存族 $\mathcal U$ で、全ての $U\in\mathcal U$ が $\mathbf 0$ を含み、$\mathbf 0$ の任意の開近傍がある $U\in\mathcal U$ を含むものが存在する。
(2) $C_{\mathrm{CP}}(X)=A_H(X)=X$ であり、`Proj.IsM1(X)` が成り立つ。

## X-0097 行き止まり
$C_k(\mathbb P,\mathbb R)$（$\mathbb P=\mathbb N^{\mathbb N}$、コンパクト開位相）は $F_\sigma$-距離化可能（部分空間として距離化可能な閉集合の可算和、`[L-0265]`）である。
反例/理由: $C_{k,j}:=[0^k{}^\frown(j+1)]$、$E:=\{\mathbf 0\}\cup\{\mathbf 1_{C_{k,j}}:k,j\in\mathbb N\}$ とおく。$E$ は閉で、$\mathbf 0$ 以外の点は孤立し、$\mathbf 0$ で第一可算でない。制限写像による同相 $C_k(\mathbb P,\mathbb R)\cong C_k(\mathbb P,\mathbb R)^{\mathbb N}$ により、$E^{\mathbb N}$ は $C_k(\mathbb P,\mathbb R)$ の閉部分空間 $Y$ と同相である。$Y$ は空でない Baire 空間で、空でない開部分空間はどれも $E$ のコピーを含むので距離化可能でない。$C_k(\mathbb P,\mathbb R)$ が距離化可能な閉集合の可算和なら、Baire 性より $Y$ の空でない開部分空間で距離化可能なものがあることになり、矛盾する。

## X-0133 行き止まり
$C_k(\mathbb P,\mathbb R)$ は、「$M_0$ 空間（clopen 集合からなる $\sigma$-閉包保存開基を持つ $T_3$ 空間）の積 × 距離化可能空間」に位相埋め込みできる（[L-0174]、[X-0124](ii) の型に入る）。
反例/理由: $C_k(\mathbb P,\mathbb R)$ 自身。連結なので、完全不連結な因子への射影は 1 点になり、残りの因子に埋め込まれて第一可算になるが、$\mathbf 0$ で第一可算でない（[L-0047](2)）。

## X-0140 行き止まり
$E := C_k(\mathbb{P}, \mathbb{R})$（$\mathbb{P} = \mathbb{N}^{\mathbb{N}}$、コンパクト開位相）において、(1) 準開基元 $W(K, (a, b))$（$K \in \mathcal{K}(\mathbb{P})$、$-\infty \le a < 0 < b \le \infty$）の有限交叉の有限和からなる $\mathbf{0}$ の近傍基 $\mathcal{U}$ で $\sigma$-mosaical であるものが存在する；または (2) $0$ を含む任意の開集合 $O \subseteq \mathbb{R}$ に対する $W(K, O)$ の有限交叉からなる $\mathbf{0}$ の近傍基 $\mathcal{U}$ で $\sigma$-mosaical であるものが存在する。
反例/理由: 存在しない（否定が C-R31-15（rounds/R31/audit.json / drafts/P4.md、Q5 規約により補題モード未検証）（rounds/R31/audit.json / drafts/P4.md、Q5 規約により補題モード未検証） により `(Ta)` 不使用・無条件で証明された）。連続路 $\gamma_s(t) = t \cdot \mathbf{1}_{[s]}$ の脱出閾値集合 $Q$ が `[L-0418]` より高々可算になり、$\Phi_{s, q, m}(z) = q(1 - 2^{-m}\rho(z, \cdot))\mathbf{1}_{[s]}$ と `[L-0379]` により $\mathbb{P}$ が痩集合となって完備距離空間の Baire 性に矛盾する。

## X-0141 行き止まり
$E := C_k(\mathbb{P}, \mathbb{R})$（$\mathbb{P} = \mathbb{N}^{\mathbb{N}}$、コンパクト開位相）において、$\bigcup_{K \in \mathcal{K}} K$ が $\mathbb{P}$ で痩せていないコンパクト集合族 $\mathcal{K} \subseteq \mathcal{K}(\mathbb{P})$ と関数 $r : \mathcal{K} \to (0, \infty)$ で、族 $\{B(\mathbf{0}; K, r(K)) : K \in \mathcal{K}\}$ が $\sigma$-mosaical になるものが存在する。
反例/理由: 存在しない（否定が C-R31-16（rounds/R31/audit.json / drafts/P4.md、Q5 規約により補題モード未検証）（rounds/R31/audit.json / drafts/P4.md、Q5 規約により補題モード未検証） により `(Ta)` 不使用・無条件で証明された）。$\gamma_{\langle\rangle}(t) = t \cdot \mathbf{1}_{\mathbb{P}}$ に対する脱出閾値 $r(K)$ の集合 $Q$ が `[L-0418]` より高々可算になり、各 $q \in Q$ で $\Phi_{\langle\rangle, q, 1}$ と `[L-0379]` より $\bigcup_{r(K)=q} K$ が痩集合となるため $\bigcup_{K \in \mathcal{K}^*} K$ が痩せて矛盾する。

