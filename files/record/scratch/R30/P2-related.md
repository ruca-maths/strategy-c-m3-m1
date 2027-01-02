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

## L-0320 [非形式検証済み/未着手] deps=['L-0188', 'L-0317', 'L-0319'] 証明: ledger/proofs/L-0320.md
仮定: ['位相空間は Type 0']
位相空間は `Type 0` のものとする。CP とは閉包保存をいう。開集合 $O$ と点 $p\in\operatorname{cl}O\setminus O$ について「$(O,p)$ で (P) が成り立つ」とは、閉集合からなる CP 族 $\mathcal B$ で、$p$ の任意の開近傍 $U$ に対し $p\in B\subseteq U$ となる $B\in\mathcal B$ があり、全ての $B\in\mathcal B$ が $B=\operatorname{cl}(B\cap O)$ を満たすものが存在することをいう。$A_H$ は [L-0188] の定義とする。次の 3 命題は互いに同値である。
(a) ある $M_3$ 空間 $X$ とある $(O,p)$ で (P) が成り立たない。
(b) 孤立点の全体が稠密で、$M_1$ でない $M_3$ 空間がある。
(c) $\operatorname{cl}A_H(X)=X$ で、$M_1$ でない $M_3$ 空間 $X$ がある。
（どれが成り立つかは主張しない。）

## L-0186 [非形式検証済み/未着手] deps=['L-0002', 'L-0035', 'L-0050'] 証明: ledger/proofs/L-0186.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X = \\emptyset$ を許す）である。', '$\\mathcal{B} \\subseteq \\mathcal{P}(X)$ は閉集合からなる単一の閉包保存（CP）族である。', '$S \\subseteq X$ は任意の部分集合である。']
$(X, \tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X = \emptyset$ を許す）、$\mathcal{B} \subseteq \mathcal{P}(X)$ を閉集合からなる単一の閉包保存（CP）族（$\mathcal{B} = \emptyset$ および $X = \emptyset \land \mathcal{B} = \{\emptyset\}$ を許す）とし、$S \subseteq X$ を任意の部分集合とする。このとき、各 $D_k \subseteq X$（$k \in \mathbb{N}$）が $X$ で閉集合かつ離散部分空間であるような集合列 $\{D_k\}_{k \in \mathbb{N}}$ が存在して、$D := \bigcup_{k \in \mathbb{N}} D_k \subseteq S$ を満たし、かつすべての $B \in \mathcal{B}$ に対して $\operatorname{cl}_X(B \cap D) = \operatorname{cl}_X(B \cap S)$ が成り立つ。

## L-0073 [非形式検証済み/未着手] deps=['L-0002', 'L-0035', 'L-0050'] 証明: ledger/proofs/L-0073.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間（`Proj.IsM3`）であり、$\\mathcal{B} \\subseteq \\mathcal{P}(X)$ は閉集合からなる閉包保存族である。']
$(X, \tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）、$\mathcal{B} \subseteq \mathcal{P}(X)$ を閉集合の閉包保存（CP）族とする（$\mathbb{N} := \{0, 1, 2, \dots\}$）。このとき、各 $D_n \subseteq X$（$n \in \mathbb{N}$）が $X$ で閉集合かつ離散部分空間であるような集合列 $\{D_n\}_{n \in \mathbb{N}}$ が存在し、$D := \bigcup_{n \in \mathbb{N}} D_n$ は $X$ で稠密（$\overline{D} = X$）であり、かつすべての $B \in \mathcal{B}$ に対して $\overline{B \cap D} = B$ が成り立つ。

## L-0007 [非形式検証済み/形式検証済み] deps=[] 証明: ledger/proofs/L-0007.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。']
$(X, \tau)$ を $M_3$ 空間とする。このとき、各閉集合 $F \subseteq X$ と $n \in \mathbb{N}$ に開集合 $G(F, n) \in \tau$ を対応させる写像 $G$ が存在して、次をすべて満たす：(1) 各 $G(F, n)$ は開集合であり、$F \subseteq G(F, n+1) \subseteq G(F, n)$；(2) 閉集合 $F_1 \subseteq F_2$ に対し、任意の $n \in \mathbb{N}$ で $G(F_1, n) \subseteq G(F_2, n)$；(3) 任意の閉集合 $F$ に対し $F = \bigcap_{n \in \mathbb{N}} G(F, n) = \bigcap_{n \in \mathbb{N}} \overline{G(F, n)}$；(4) 任意の閉集合 $F \subseteq X$ と任意の $x \in X \setminus F$ に対し、ある $n \in \mathbb{N}$ が存在して $x \notin \overline{\bigcup_{y \in F} G(\{y\}, n)}$ が成り立つ（ここで $T_1$ 性より $\{y\}$ は閉集合である）。

## L-0050 [非形式検証済み/未着手] deps=['L-0007', 'L-0013', 'L-0024', 'L-0035'] 証明: ledger/proofs/L-0050.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）である。', '$\\mathcal{B} \\subseteq \\mathcal{P}(X)$ は閉集合からなる閉包保存（CP）族である。']
$(X, \tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）とし、$\mathcal{B} \subseteq \mathcal{P}(X)$ を閉集合からなる閉包保存（CP）族とする（各 $B \in \mathcal{B}$ は閉集合であり、任意の $\mathcal{B}' \subseteq \mathcal{B}$ に対し $\overline{\bigcup \mathcal{B}'} = \bigcup_{B \in \mathcal{B}'} \overline{B} = \bigcup \mathcal{B}'$ が成り立つ）。このとき、閉集合族 $\mathcal{F}^* \subseteq \mathcal{P}(X)$ と写像 $V : \mathcal{F}^* \to \tau$ が存在して、次をすべて満たす：1. $\mathcal{F}^*$ は $X$ の $\sigma$-離散閉被覆である（すなわち $\mathcal{F}^* = \bigcup_{k \in \mathbb{N}} \mathcal{F}_k^*$ であり、各 $\mathcal{F}_k^*$ は離散閉族（各元が閉集合かつ任意の $z \in X$ に対し高々 1 個の元としか交わらない開近傍が存在）かつ $\bigcup \mathcal{F}^* = X$）。2. $\mathcal{V} := \{V(F) : F \in \mathcal{F}^*\}$ は $X$ の点有限かつ $\sigma$-離散な開被覆であり、すべての $F \in \mathcal{F}^*$ に対して $F \subseteq V(F)$（より強く、任意の $x \in X$ に対し $\{F \in \mathcal{F}^* : x \in V(F)\}$ は有限集合である）。3. すべての $F \in \mathcal{F}^*$ とすべての $B \in \mathcal{B}$ に対して、$F \cap B \neq \emptyset \implies F \subseteq B$ かつ $F \cap B = \emptyset \implies V(F) \cap B = \emptyset$。

## L-0009 [非形式検証済み/未着手] deps=[] 証明: ledger/proofs/L-0009.md
仮定: ['$(X, \\tau)$ は位相空間であり、$\\mathcal{Q} \\subseteq \\mathcal{P}(X)$ はすべての $Q \\in \\mathcal{Q}$ が $Q = \\overline{\\operatorname{int}(Q)}$ を満たす閉包保存族である。']
位相空間 $(X, \tau)$ において、$\mathcal{Q} \subseteq \mathcal{P}(X)$ が正則閉集合（すなわちすべての $Q \in \mathcal{Q}$ が $Q = \overline{\operatorname{int}(Q)}$ を満たし、特に閉集合）からなる閉包保存族であるならば、$\mathcal{A} := \{\operatorname{int}(Q) : Q \in \mathcal{Q}\}$ は開集合からなる閉包保存族である。

## L-0033 [非形式検証済み/未着手] deps=['L-0002', 'L-0025', 'L-0026'] 証明: ledger/proofs/L-0033.md
仮定: ['(1) $(X, \\tau)$ は $T_3$ 空間であり、可算閉ネットワークの各元が CP 外開基を持つ。', '(2) $(X, \\tau)$ は `Proj.IsM3` を満たす空間であり、$\\sigma$-局所有限閉ネットワークの各元が $\\sigma$-CP 外開基を持つ。']
位相空間 $(X, \tau)$ の部分集合 $S \subseteq X$ の閉包保存（CP）外開基とは、CP 開族 $\mathcal{O}_S \subseteq \tau$ であって $\forall O \in \mathcal{O}_S,\ S \subseteq O$ かつ $\forall W \in \tau,\ (S \subseteq W \implies \exists O \in \mathcal{O}_S,\ S \subseteq O \subseteq W)$ を満たすものをいい、$\sigma$-CP 外開基とは CP 開族列 $\{\mathcal{O}_{S, m}\}_{m \in \mathbb{N}}$ の和 $\mathcal{O}_S = \bigcup_{m \in \mathbb{N}} \mathcal{O}_{S, m}$ が同様の 2 条件を満たすものをいう。このとき次が成り立つ：(1) $T_3$ 空間（$T_1$ かつ正則）$(X, \tau)$ が可算な閉ネットワーク $\mathcal{F} = \{F_n : n \in \mathbb{N}\}$（各 $F_n \subseteq X$ は閉集合であり、任意の $x \in X$ と $U \in \tau$（$x \in U$）に対しある $n \in \mathbb{N}$ で $x \in F_n \subseteq U$）を持ち、かつすべての $n \in \mathbb{N}$ で $F_n$ が CP 外開基 $\mathcal{O}_{F_n}$ を持つならば、$(X, \tau)$ は $M_1$ 空間（`Proj.IsM1`）である；(2) $M_3$ 空間（`Proj.IsM3`）$(X, \tau)$ が $\sigma$-局所有限（とくに $\sigma$-離散）な閉ネットワーク $\mathcal{N} = \bigcup_{n \in \mathbb{N}} \mathcal{N}_n$（各 $\mathcal{N}_n$ は局所有限な閉集合族）を持ち、かつすべての $D \in \mathcal{N}$ が $\sigma$-CP 外開基 $\mathcal{O}_D = \bigcup_{m \in \mathbb{N}} \mathcal{O}_{D, m}$ を持つならば、$(X, \tau)$ は $M_1$ 空間（`Proj.IsM1`）である。

