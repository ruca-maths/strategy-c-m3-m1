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

## L-0146 [非形式検証済み/形式検証済み] deps=['L-0002', 'L-0007', 'L-0025', 'L-0034', 'L-0107', 'L-0129'] 証明: ledger/proofs/L-0146.md
仮定: ['`(X, τ)` は任意の `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）である。']
任意の `M₃` 空間 `(X, τ)`（`SPEC.md` §2.6 / `Proj.IsM3`）は `M₂` 空間（`SPEC.md` §2.5：`T₃` 空間（`T₁` かつ正則）であり、`σ`-閉包保存（`σ`-CP）準基を持つ位相空間）である。したがって `(X, τ)` は、`[L-0129]`(1) の条件 (i)(ii) を満たす減少推移的開近傍割当列 `{V_n}_{n ∈ ℕ}`、および `[L-0107]`(1) による閉集合からなる `σ`-CP 準基 `𝒬 = ⋃_{n ∈ ℕ} 𝒬_n` を持つ。

## L-0107 [非形式検証済み/形式検証済み] deps=['L-0004'] 証明: ledger/proofs/L-0107.md
仮定: ['$(Z, \\tau_Z)$ は $M_2$ 空間であり、$Y \\subseteq Z$ は部分空間位相 $\\tau_Y$ を備える任意の部分集合である。']
$(Z, \tau_Z)$ を $M_2$ 空間（すなわち `SPEC.md` §2.5 に従い、$T_3$ 空間（$T_1$ かつ正則）であり、かつ $\sigma$-CP 準基 $\mathcal{B} = \bigcup_{n \in \mathbb{N}} \mathcal{B}_n$ を持つ位相空間）とする。このとき次が成り立つ：
1. $(Z, \tau_Z)$ は閉集合からなる $\sigma$-CP 準基 $\mathcal{Q} = \bigcup_{n \in \mathbb{N}} \mathcal{Q}_n$ を持つ（各 $\mathcal{Q}_n$ は閉集合からなる CP 族であり、任意の $z \in Z$ と $U \in \tau_Z$（$z \in U$）に対しある $n \in \mathbb{N}$ と $Q \in \mathcal{Q}_n$ が存在して $z \in \operatorname{int}_Z(Q) \subseteq Q \subseteq U$ を満たす）。
2. 任意の部分集合 $Y \subseteq Z$（部分空間位相 $\tau_Y := \{U \cap Y : U \in \tau_Z\}$ を備える）に対し、部分空間 $(Y, \tau_Y)$ も $M_2$ 空間である。特に、任意の $M_1$ 空間の任意の部分空間は $M_2$ 空間である。

## L-0007 [非形式検証済み/形式検証済み] deps=[] 証明: ledger/proofs/L-0007.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。']
$(X, \tau)$ を $M_3$ 空間とする。このとき、各閉集合 $F \subseteq X$ と $n \in \mathbb{N}$ に開集合 $G(F, n) \in \tau$ を対応させる写像 $G$ が存在して、次をすべて満たす：(1) 各 $G(F, n)$ は開集合であり、$F \subseteq G(F, n+1) \subseteq G(F, n)$；(2) 閉集合 $F_1 \subseteq F_2$ に対し、任意の $n \in \mathbb{N}$ で $G(F_1, n) \subseteq G(F_2, n)$；(3) 任意の閉集合 $F$ に対し $F = \bigcap_{n \in \mathbb{N}} G(F, n) = \bigcap_{n \in \mathbb{N}} \overline{G(F, n)}$；(4) 任意の閉集合 $F \subseteq X$ と任意の $x \in X \setminus F$ に対し、ある $n \in \mathbb{N}$ が存在して $x \notin \overline{\bigcup_{y \in F} G(\{y\}, n)}$ が成り立つ（ここで $T_1$ 性より $\{y\}$ は閉集合である）。

## L-0013 [非形式検証済み/形式検証済み] deps=[] 証明: ledger/proofs/L-0013.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。']
任意の $M_3$ 空間 $(X, \tau)$ は完全正規（すべての開集合が $F_\sigma$ 集合、すなわち閉集合の可算和であり、かつ正規空間）であり、さらに単調正規である。すなわち、互いに素な閉集合の組 $(A, B)$ に開集合 $H(A, B) \in \tau$ を割り当てる写像が存在して、(i) $A \subseteq H(A, B) \subseteq \overline{H(A, B)} \subseteq X \setminus B$、(ii) 閉集合の組 $(A, B), (A', B')$ が $A \cap B = \emptyset$, $A' \cap B' = \emptyset$, $A \subseteq A'$, $B' \subseteq B$ を満たせば $H(A, B) \subseteq H(A', B')$ が成り立つ。

## L-0023 [非形式検証済み/形式検証済み] deps=['L-0003'] 証明: ledger/proofs/L-0023.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間（SPEC.md §2.6 / Proj.IsM3）であり、$\\mathcal{W} \\subseteq \\tau$ は $\\bigcup \\mathcal{W} = X$ を満たす開被覆である。']
$M_3$ 空間 $(X, \tau)$ の任意の開被覆 $\mathcal{W} \subseteq \tau$（$\bigcup \mathcal{W} = X$）に対し、閉集合族の列 $\{\mathcal{F}_n\}_{n \in \mathbb{N}}$ が存在して、次をすべて満たす：(1) 各 $n \in \mathbb{N}$ について $\mathcal{F}_n$ は離散な閉集合族（各元が閉集合であり、任意の $z \in X$ に対し、高々1個の $F \in \mathcal{F}_n$ としか交わらない開近傍 $O_z \in \tau$ が存在する）、(2) $\bigcup_{n \in \mathbb{N}} \bigcup \mathcal{F}_n = X$、(3) すべての $n \in \mathbb{N}$ とすべての $F \in \mathcal{F}_n$ に対し、ある $W \in \mathcal{W}$ が存在して $F \subseteq W$ が成り立つ。

## L-0024 [非形式検証済み/形式検証済み] deps=['L-0013'] 証明: ledger/proofs/L-0024.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間（SPEC.md §2.6 / Proj.IsM3）である。', '$\\{F_\\alpha : \\alpha \\in A\\}$ は離散閉集合族であり、各 $\\alpha \\in A$ で $F_\\alpha \\subseteq W_\\alpha \\in \\tau$ である。']
任意の $M_3$ 空間 $(X, \tau)$ は集団正規（collectionwise normal）である。すなわち、添字付けられた任意の離散閉集合族 $\{F_\alpha : \alpha \in A\}$（各 $F_\alpha$ は閉集合であり、任意の $z \in X$ に対し $\{\alpha \in A : O_z \cap F_\alpha \neq \emptyset\}$ の濃度が $\le 1$ となる開近傍 $O_z \in \tau$ が存在する）と、各 $\alpha \in A$ で $F_\alpha \subseteq W_\alpha$ を満たす開集合族 $\{W_\alpha : \alpha \in A\}$ が与えられたとき、添字付けられた離散開集合族 $\{U_\alpha : \alpha \in A\}$（各 $U_\alpha \in \tau$ であり、任意の $z \in X$ に対し $\{\alpha \in A : O'_z \cap U_\alpha \neq \emptyset\}$ の濃度が $\le 1$ となる開近傍 $O'_z \in \tau$ が存在する）であって、すべての $\alpha \in A$ で $F_\alpha \subseteq U_\alpha \subseteq W_\alpha$ を満たすものが存在する。

## L-0025 [非形式検証済み/形式検証済み] deps=['L-0003', 'L-0013'] 証明: ledger/proofs/L-0025.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間（SPEC.md §2.6 / Proj.IsM3）である。']
任意の $M_3$ 空間 $(X, \tau)$ について次が成り立つ：(a)（パラコンパクト性）任意の開被覆 $\mathcal{W} \subseteq \tau$（$\bigcup \mathcal{W} = X$）は、局所有限な開精密化 $\mathcal{O} \subseteq \tau$（$\bigcup \mathcal{O} = X$、各 $O \in \mathcal{O}$ に対しある $W \in \mathcal{W}$ で $O \subseteq W$、かつ任意の $z \in X$ に対し有限個の $O \in \mathcal{O}$ としか交わらない開近傍 $Q_z \in \tau$ が存在）を持つ；(b)（局所有限開拡大）添字付けられた局所有限な部分集合族 $\{D_\alpha : \alpha \in A\}$（任意の $z \in X$ に対し $\{\alpha \in A : P_z \cap D_\alpha \neq \emptyset\}$ が有限となる開近傍 $P_z \in \tau$ が存在）に対し、局所有限な開集合族 $\{W_\alpha : \alpha \in A\}$ であってすべての $\alpha \in A$ で $D_\alpha \subseteq W_\alpha$ を満たすものが存在する。

## L-0035 [非形式検証済み/形式検証済み] deps=['L-0002', 'L-0007', 'L-0023'] 証明: ledger/proofs/L-0035.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）である。']
任意の $M_3$ 空間 $(X, \tau)$（`Proj.IsM3`）は $\sigma$-離散な閉ネットワーク $\mathcal{N} = \bigcup_{r \in \mathbb{N}} \mathcal{N}_r$ を持つ。すなわち、各 $r \in \mathbb{N}$ に対して $\mathcal{N}_r$ は離散な閉集合族（各 $D \in \mathcal{N}_r$ は閉集合であり、任意の $z \in X$ に対し $\{D \in \mathcal{N}_r : O_z \cap D \neq \emptyset\}$ の濃度が $\le 1$ となる開近傍 $O_z \in \tau$ が存在する）であり、かつ任意の $p \in X$ と任意の開集合 $U \in \tau$（$p \in U$）に対してある $r \in \mathbb{N}$ と $D \in \mathcal{N}_r$ が存在して $p \in D \subseteq U$ を満たす。

## L-0050 [非形式検証済み/未着手] deps=['L-0007', 'L-0013', 'L-0024', 'L-0035'] 証明: ledger/proofs/L-0050.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）である。', '$\\mathcal{B} \\subseteq \\mathcal{P}(X)$ は閉集合からなる閉包保存（CP）族である。']
$(X, \tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）とし、$\mathcal{B} \subseteq \mathcal{P}(X)$ を閉集合からなる閉包保存（CP）族とする（各 $B \in \mathcal{B}$ は閉集合であり、任意の $\mathcal{B}' \subseteq \mathcal{B}$ に対し $\overline{\bigcup \mathcal{B}'} = \bigcup_{B \in \mathcal{B}'} \overline{B} = \bigcup \mathcal{B}'$ が成り立つ）。このとき、閉集合族 $\mathcal{F}^* \subseteq \mathcal{P}(X)$ と写像 $V : \mathcal{F}^* \to \tau$ が存在して、次をすべて満たす：1. $\mathcal{F}^*$ は $X$ の $\sigma$-離散閉被覆である（すなわち $\mathcal{F}^* = \bigcup_{k \in \mathbb{N}} \mathcal{F}_k^*$ であり、各 $\mathcal{F}_k^*$ は離散閉族（各元が閉集合かつ任意の $z \in X$ に対し高々 1 個の元としか交わらない開近傍が存在）かつ $\bigcup \mathcal{F}^* = X$）。2. $\mathcal{V} := \{V(F) : F \in \mathcal{F}^*\}$ は $X$ の点有限かつ $\sigma$-離散な開被覆であり、すべての $F \in \mathcal{F}^*$ に対して $F \subseteq V(F)$（より強く、任意の $x \in X$ に対し $\{F \in \mathcal{F}^* : x \in V(F)\}$ は有限集合である）。3. すべての $F \in \mathcal{F}^*$ とすべての $B \in \mathcal{B}$ に対して、$F \cap B \neq \emptyset \implies F \subseteq B$ かつ $F \cap B = \emptyset \implies V(F) \cap B = \emptyset$。

