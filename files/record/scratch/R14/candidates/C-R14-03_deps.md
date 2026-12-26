# C-R14-03 依存補題の公開主張

## [L-0025] (非形式検証済み, formal=未着手)
- 主張: 任意の $M_3$ 空間 $(X, \tau)$ について次が成り立つ：(a)（パラコンパクト性）任意の開被覆 $\mathcal{W} \subseteq \tau$（$\bigcup \mathcal{W} = X$）は、局所有限な開精密化 $\mathcal{O} \subseteq \tau$（$\bigcup \mathcal{O} = X$、各 $O \in \mathcal{O}$ に対しある $W \in \mathcal{W}$ で $O \subseteq W$、かつ任意の $z \in X$ に対し有限個の $O \in \mathcal{O}$ としか交わらない開近傍 $Q_z \in \tau$ が存在）を持つ；(b)（局所有限開拡大）添字付けられた局所有限な部分集合族 $\{D_\alpha : \alpha \in A\}$（任意の $z \in X$ に対し $\{\alpha \in A : P_z \cap D_\alpha \neq \emptyset\}$ が有限となる開近傍 $P_z \in \tau$ が存在）に対し、局所有限な開集合族 $\{W_\alpha : \alpha \in A\}$ であってすべての $\alpha \in A$ で $D_\alpha \subseteq W_\alpha$ を満たすものが存在する。
- 仮定: $(X, \tau)$ は $M_3$ 空間（SPEC.md §2.6 / Proj.IsM3）である。

## [L-0026] (非形式検証済み, formal=形式検証済み)
- 主張: 閉包保存性の3つの保存則が成り立つ：(a)（局所有限貼合せ）位相空間 $(X, \tau)$ において、添字付けられた局所有限な部分集合族 $\{W_\alpha : \alpha \in A\}$（任意の $z \in X$ に対し $\{\alpha \in A : Q_z \cap W_\alpha \neq \emptyset\}$ が有限となる開近傍 $Q_z \in \tau$ が存在）と、各 $\alpha \in A$ に対する閉包保存族 $\mathcal{C}_\alpha \subseteq \mathcal{P}(X)$ で $\forall C \in \mathcal{C}_\alpha,\ C \subseteq W_\alpha$ を満たすものが与えられたとき、$\mathcal{C} := \bigcup_{\alpha \in A} \mathcal{C}_\alpha$ も閉包保存族である；(b)（$G(F, n)$ による境界制御階層貼合せ）$M_3$ 空間 $(X, \tau)$ の閉集合 $F \subseteq X$ と `[L-0007]` の閉層化 $G$ に対し、各 $n \in \mathbb{N}$ で $\mathcal{C}_n \subseteq \{U \in \tau : U \subseteq G(F, n)\}$ が閉包保存族ならば、$\mathcal{O} := \{\bigcup_{n \in \mathbb{N}} C_n \mid (\forall n \in \mathbb{N},\ C_n \in \mathcal{C}_n) \land F \subseteq \bigcup_{n \in \mathbb{N}} C_n\}$ は閉包保存な開集合族である；(c)（直積の閉包保存性）2つの位相空間 $(X, \tau_X), (Y, \tau_Y)$ において $\mathcal{A} \subseteq \mathcal{P}(X), \mathcal{B} \subseteq \mathcal{P}(Y)$ がそれぞれ閉包保存族ならば、$\mathcal{A} \times_{\mathrm{prod}} \mathcal{B} := \{A \times B : A \in \mathcal{A},\ B \in \mathcal{B}\}$ は直積空間 $X \times Y$ の閉包保存族である。
- 仮定: 一般位相空間（(b) のみ $M_3$ 空間 $(X, \tau)$ および閉集合 $F \subseteq X$ を仮定する）。

## [L-0035] (非形式検証済み, formal=形式検証済み)
- 主張: 任意の $M_3$ 空間 $(X, \tau)$（`Proj.IsM3`）は $\sigma$-離散な閉ネットワーク $\mathcal{N} = \bigcup_{r \in \mathbb{N}} \mathcal{N}_r$ を持つ。すなわち、各 $r \in \mathbb{N}$ に対して $\mathcal{N}_r$ は離散な閉集合族（各 $D \in \mathcal{N}_r$ は閉集合であり、任意の $z \in X$ に対し $\{D \in \mathcal{N}_r : O_z \cap D \neq \emptyset\}$ の濃度が $\le 1$ となる開近傍 $O_z \in \tau$ が存在する）であり、かつ任意の $p \in X$ と任意の開集合 $U \in \tau$（$p \in U$）に対してある $r \in \mathbb{N}$ と $D \in \mathcal{N}_r$ が存在して $p \in D \subseteq U$ を満たす。
- 仮定: $(X, \tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）である。

