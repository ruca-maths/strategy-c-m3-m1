## L-0146 [非形式検証済み/形式検証済み] deps=['L-0002', 'L-0007', 'L-0025', 'L-0034', 'L-0107', 'L-0129'] 証明: ledger/proofs/L-0146.md
仮定: ['`(X, τ)` は任意の `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）である。']
任意の `M₃` 空間 `(X, τ)`（`SPEC.md` §2.6 / `Proj.IsM3`）は `M₂` 空間（`SPEC.md` §2.5：`T₃` 空間（`T₁` かつ正則）であり、`σ`-閉包保存（`σ`-CP）準基を持つ位相空間）である。したがって `(X, τ)` は、`[L-0129]`(1) の条件 (i)(ii) を満たす減少推移的開近傍割当列 `{V_n}_{n ∈ ℕ}`、および `[L-0107]`(1) による閉集合からなる `σ`-CP 準基 `𝒬 = ⋃_{n ∈ ℕ} 𝒬_n` を持つ。

## L-0171 [非形式検証済み/未着手] deps=['L-0146', 'L-0073', 'L-0006', 'L-0005', 'L-0126'] 証明: ledger/proofs/L-0171.md
仮定: ['X は T₃ で閉 σ-CP 準基 𝓠（x∈U 開に x∈int Q⊆Q⊆U）を持つ', 'D は σ-閉離散で各 Q に cl(D∩Q)=Q']
X は T₃ で閉 σ-CP 準基 𝓠（x∈U 開に x∈int Q⊆Q⊆U）を持つ、D は σ-閉離散で各 Q に cl(D∩Q)=Q。Z=(X×{★})∪(D×ℕ)、s(x)=(x,★)、r は第一射影とする。I=D×ℕ を孤立させ、切断上は開 U⊆X と有限 H⊆I について r⁻¹U∖H を基本開集合とする。Z は M₁、s は疎閉埋込、r は完全全射で繊維は {s(x)}∪(({x}∩D)×ℕ)、境界は高々一点。B(Q,H)=(s(int Q)∪((D∩Q)×ℕ))∖H 全てを含む σ-CP 開基があり、繊維全体が B に入る点の集合は int Q∖r(H)。さらに全 M₃ が M₁ であることは、閉切断を持つ M₁ からの完全全射で切断外は孤立、繊維は単点又は収束列型、境界高々一点、非単元繊維の添字集合が σ-閉離散の場合の M₁ 像保存と同値。こうした写像の既約な閉全射制限は同相。孤立補空間を持つ任意の疎閉対（周囲 M₁）に cl B∩F⊆cl_F(B∩F) を全元で満たす σ-CP 開基が存在することも同値。

## L-0069 [非形式検証済み/未着手] deps=[] 証明: ledger/proofs/L-0069.md
仮定: ['$I$ は高々可算集合であり、各 $k \\in I$ に対して $Y_k$ は $\\mu$-空間である。']
位相空間 $Y$ が **$\mu$-空間** であるとは、ある高々可算集合 $J$（空・有限・可算無限を含む）とパラコンパクト $F_\sigma$-距離化可能空間族 $\{W_j\}_{j \in J}$ が存在して $Y$ が積空間 $\prod_{j \in J} W_j$ へ位相埋め込み可能であることをいう。このとき、$I$ を任意の高々可算集合（空・有限・可算無限を含む）とし、各 $k \in I$ に対して $Y_k$ が $\mu$-空間であるならば、積空間 $Y := \prod_{k \in I} Y_k$ も $\mu$-空間である。

## L-0070 [非形式検証済み/未着手] deps=['L-0006', 'L-0039', 'L-0055', 'L-0066', 'L-0068', 'L-0069'] 証明: ledger/proofs/L-0070.md
仮定: ['$2^\\omega = \\{0, 1\\}^{\\mathbb{N}}$ は離散位相の積位相とこれを誘導する `[L-0055]` の超距離 $d$ を備え、$Z_{2^\\omega} = C_{\\mathcal{I}_{\\mathrm{ctbl}}}(2^\\omega, 2^\\omega)$ は基本近傍系 $\\{B_d(g; K, \\varepsilon)\\}$ による位相を備える。']
$\mathbb{N} := \{0, 1, 2, \dots\}$ とし、`[L-0055]` の $\Sigma = \{0, 1\}$ 上で $2^\omega := \{0, 1\}^{\mathbb{N}}$ の積位相を誘導する超距離 $d$ を固定し、$\mathcal{I}_{\mathrm{ctbl}}(2^\omega) := \{K \in \mathcal{K}(2^\omega) : K\text{ は高々可算}\}$ とおく。$Z_{2^\omega} := C_{\mathcal{I}_{\mathrm{ctbl}}}(2^\omega, 2^\omega)$ を連続写像全体 $C(2^\omega, 2^\omega)$ に基本近傍系 $B_d(g; K, \varepsilon) := \{h \in C(2^\omega, 2^\omega) : \forall x \in K,\ d(g(x), h(x)) < \varepsilon\}$（$K \in \mathcal{I}_{\mathrm{ctbl}}(2^\omega),\ \varepsilon > 0$）によって定まる $2^\omega$ 値 $\mathcal{I}_{\mathrm{ctbl}}$-一様収束位相を備えた位相空間とする。また $Z_2 := C_{\mathcal{I}_{\mathrm{ctbl}}}(2^\omega, \{0, 1\})$（`[L-0066]`）とおき、空間が $M_0$ 空間であるとは clopen $\sigma$-閉包保存開基を持つ $T_3$ 空間であること、$\mu$-空間であるとは高々可算個のパラコンパクト $F_\sigma$-距離化可能空間の積空間へ位相埋め込み可能であることとする。このとき：\n1. $\{B_d(g; K, \varepsilon) : K \in \mathcal{I}_{\mathrm{ctbl}}(2^\omega),\ \varepsilon > 0\}$ は $C(2^\omega, 2^\omega)$ 上の位相の基本近傍系公理を満たし、射影写像 $\Theta : Z_{2^\omega} \to \prod_{n \in \mathbb{N}} Z_2$（$g \mapsto (\pi_n \circ g)_{n \in \mathbb{N}}$、ここに $\pi_n : 2^\omega \to \{0, 1\}$ は第 $n$ 座標射影）は位相同型写像である。\n2. $Z_{2^\omega}$ は $M_0$ 空間であり、したがって `Proj.IsM1(Z_{2^\omega})` かつ `Proj.IsM3(Z_{2^\omega})` である。\n3. $Z_{2^\omega}$ は $\mu$-空間である。

## L-0362 [非形式検証済み/未着手] deps=['L-0264'] 証明: ledger/proofs/L-0362.md
仮定: ['$J=J_0\\sqcup J_1$ は高々可算集合で、$J_0$ は有限である', '$j\\in J_0$ なら $W_j$ は $F_\\sigma$-距離化可能、$j\\in J_1$ なら $W_j$ は距離化可能である', '$X$ は $\\prod_{j\\in J}W_j$ に位相埋め込みできる', '(2) だけで、$X$ が $M_3$ 空間であることを仮定する']
位相空間が $F_\sigma$-距離化可能とは、その空間の閉集合の可算和 $\bigcup_{k\in\mathbb N}Y_k$ として表され、各 $Y_k$ が部分空間位相で距離化可能であることをいう（$Y_k=\emptyset$ を許す。[L-0265] と同じ定義）。$J$ を高々可算集合とし、$J=J_0\sqcup J_1$、$J_0$ は有限とする（$J_0=\emptyset$、$J_1=\emptyset$、$J=\emptyset$ を許す）。$\{W_j\}_{j\in J}$ を位相空間の族で、$j\in J_0$ なら $W_j$ は $F_\sigma$-距離化可能、$j\in J_1$ なら $W_j$ は距離化可能であるものとする（パラコンパクト性は仮定しない）。位相空間 $X$ が積空間 $\prod_{j\in J}W_j$ に位相埋め込みできるとする。このとき次が成り立つ。
(1) $X$ は $F_\sigma$-距離化可能である。
(2) さらに $X$ が $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）ならば、$X$ は $M_1$ 空間（`Proj.IsM1`）である。
（距離化可能でない因子が無限個ある場合については何も主張しない。）

## L-0265 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0179', 'L-0181', 'L-0184', 'L-0188', 'L-0189', 'L-0243', 'L-0246', 'L-0252', 'L-0263', 'L-0264'] 証明: ledger/proofs/L-0265.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\\emptyset$ を許す）である。', '(1) では $W\\in\\tau$、$W\\cap K_{\\mathrm{cl}}\\neq\\emptyset$。(2) では $A_H(X)=\\emptyset$。(3) では `¬Proj.IsM1(X)`。(4) では $K_{\\mathrm{cl}}\\neq\\emptyset$。']
位相空間が **$F_\sigma$-距離化可能**とは、その空間の閉集合の可算和 $\bigcup_{k\in\mathbb N}Y_k$ として表され、各 $Y_k$ が部分空間位相で距離化可能であることをいう（$Y_k=\emptyset$ を許す）。空間 $Z$ に対し、$A_H(Z)$、$K_H(Z)=Z\setminus A_H(Z)$、$C_{\mathrm{CP}}(Z)$ は `[L-0188]` の定義、残余核 $R_Z(Z)$ は `[L-0179]`（`[L-0189]`）の定義による。$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とし、$K_{\mathrm{cl}}:=\operatorname{cl}_X(K_H(X))$ とおく。
(1) $W\in\tau$ が $W\cap K_{\mathrm{cl}}\neq\emptyset$ を満たすならば、部分空間 $W\cap K_{\mathrm{cl}}$ は $F_\sigma$-距離化可能でない。
(2) $A_H(X)=\emptyset$ ならば、$X$ の空でない開部分空間はどれも $F_\sigma$-距離化可能でない。
(3) $X$ が $M_1$ 空間でないならば、$R_X(X)\neq\emptyset$ であり、$R_X(X)$ の任意の点の任意の開近傍 $W$ に対し、$W\cap K_{\mathrm{cl}}$ は $F_\sigma$-距離化可能でない。
(4) $K_{\mathrm{cl}}\neq\emptyset$ ならば、$F:=K_{\mathrm{cl}}$ に対して `[L-0243]` の条件 (1)–(3) を満たす族 $\{K_{k,\alpha}:k\in\mathbb N,\ \alpha\in I_k\}$ は存在しない。したがって、`[L-0246]`(1) の仮定と `[L-0252]`(2) の仮定を満たす空間は存在しない。

## L-0053 [非形式検証済み/形式検証済み] deps=[] 証明: ledger/proofs/L-0053.md
仮定: ['$(X, \\tau)$ は任意の位相空間である。']
$(X, \tau)$ を位相空間とし、部分集合 $S \subseteq X$ の閉包保存（CP）外開基とは CP 開族 $\mathcal{O}_S \subseteq \tau$ で $\forall O \in \mathcal{O}_S,\ S \subseteq O$ かつ $\forall W \in \tau,\ (S \subseteq W \implies \exists O \in \mathcal{O}_S,\ S \subseteq O \subseteq W)$ を満たすもの、$\sigma$-CP 外開基とは同様の 2 条件を満たす $\sigma$-CP 開族 $\mathcal{O}_S = \bigcup_{n \in \mathbb{N}} \mathcal{O}_{S, n}$ をいう。このとき次が成り立つ：(a) $\mathcal{W} \subseteq \mathcal{P}(X)$ が閉集合からなる CP 族であり、すべての $W \in \mathcal{W}$ が正則閉集合（$\overline{\operatorname{int}(W)} = W$）ならば、開集合族 $\{\operatorname{int}(W) : W \in \mathcal{W}\}$ は CP 開族である；(b) $H \subseteq X$ を閉集合とし、$M := \operatorname{Bd}(H) = H \setminus \operatorname{int}(H)$ とおく。このとき $M$ は疎閉集合（閉集合かつ $\operatorname{int}(M) = \emptyset$）であり、もし $M$ が CP 外開基（または $\sigma$-CP 外開基）を持つならば、$H$ も CP 外開基（または $\sigma$-CP 外開基）を持つ。

## L-0127 [非形式検証済み/形式検証済み] deps=['L-0029', 'L-0053', 'L-0107'] 証明: ledger/proofs/L-0127.md
仮定: ['(1) では $(X, \\tau)$ は任意の $M_2$ 空間、(2) では任意の $T_3$ 空間である。']
(1) 任意の $M_2$ 空間 $(X, \tau)$（`SPEC.md` §2.5：$T_3$ 空間かつ $\sigma$-閉包保存準基を持つ位相空間）は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3(X)`）である。(2) 任意の $T_3$ 空間 $(X, \tau)$（`SPEC.md` §2.1：$T_1$ かつ正則）について、次の 2 条件は同値である：(a) $(X, \tau)$ は $M_1$ 空間（`SPEC.md` §2.4 / `Proj.IsM1(X)`）である；(b) $(X, \tau)$ は、すべての元 $W \in \mathcal{W}$ が正則閉集合（すなわち $W = \overline{\operatorname{int}(W)}$）であるような $\sigma$-閉包保存（$\sigma$-CP）準基 $\mathcal{W} = \bigcup_{n \in \mathbb{N}} \mathcal{W}_n$ を持つ。(3) したがって ZFC において、正則閉集合からなる $\sigma$-CP 準基を持たない $M_2$ 空間が存在することと、$\exists (X, \tau),\ \mathrm{Proj.IsM2}(X) \land \neg\,\mathrm{Proj.IsM1}(X)$ が成り立つことは同値であり（そのような空間は (1) より特に $\mathrm{Proj.IsM3}(X) \land \neg\,\mathrm{Proj.IsM1}(X)$ を満たす）。

## L-0035 [非形式検証済み/形式検証済み] deps=['L-0002', 'L-0007', 'L-0023'] 証明: ledger/proofs/L-0035.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）である。']
任意の $M_3$ 空間 $(X, \tau)$（`Proj.IsM3`）は $\sigma$-離散な閉ネットワーク $\mathcal{N} = \bigcup_{r \in \mathbb{N}} \mathcal{N}_r$ を持つ。すなわち、各 $r \in \mathbb{N}$ に対して $\mathcal{N}_r$ は離散な閉集合族（各 $D \in \mathcal{N}_r$ は閉集合であり、任意の $z \in X$ に対し $\{D \in \mathcal{N}_r : O_z \cap D \neq \emptyset\}$ の濃度が $\le 1$ となる開近傍 $O_z \in \tau$ が存在する）であり、かつ任意の $p \in X$ と任意の開集合 $U \in \tau$（$p \in U$）に対してある $r \in \mathbb{N}$ と $D \in \mathcal{N}_r$ が存在して $p \in D \subseteq U$ を満たす。

## L-0050 [非形式検証済み/未着手] deps=['L-0007', 'L-0013', 'L-0024', 'L-0035'] 証明: ledger/proofs/L-0050.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）である。', '$\\mathcal{B} \\subseteq \\mathcal{P}(X)$ は閉集合からなる閉包保存（CP）族である。']
$(X, \tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）とし、$\mathcal{B} \subseteq \mathcal{P}(X)$ を閉集合からなる閉包保存（CP）族とする（各 $B \in \mathcal{B}$ は閉集合であり、任意の $\mathcal{B}' \subseteq \mathcal{B}$ に対し $\overline{\bigcup \mathcal{B}'} = \bigcup_{B \in \mathcal{B}'} \overline{B} = \bigcup \mathcal{B}'$ が成り立つ）。このとき、閉集合族 $\mathcal{F}^* \subseteq \mathcal{P}(X)$ と写像 $V : \mathcal{F}^* \to \tau$ が存在して、次をすべて満たす：1. $\mathcal{F}^*$ は $X$ の $\sigma$-離散閉被覆である（すなわち $\mathcal{F}^* = \bigcup_{k \in \mathbb{N}} \mathcal{F}_k^*$ であり、各 $\mathcal{F}_k^*$ は離散閉族（各元が閉集合かつ任意の $z \in X$ に対し高々 1 個の元としか交わらない開近傍が存在）かつ $\bigcup \mathcal{F}^* = X$）。2. $\mathcal{V} := \{V(F) : F \in \mathcal{F}^*\}$ は $X$ の点有限かつ $\sigma$-離散な開被覆であり、すべての $F \in \mathcal{F}^*$ に対して $F \subseteq V(F)$（より強く、任意の $x \in X$ に対し $\{F \in \mathcal{F}^* : x \in V(F)\}$ は有限集合である）。3. すべての $F \in \mathcal{F}^*$ とすべての $B \in \mathcal{B}$ に対して、$F \cap B \neq \emptyset \implies F \subseteq B$ かつ $F \cap B = \emptyset \implies V(F) \cap B = \emptyset$。

## L-0186 [非形式検証済み/未着手] deps=['L-0002', 'L-0035', 'L-0050'] 証明: ledger/proofs/L-0186.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X = \\emptyset$ を許す）である。', '$\\mathcal{B} \\subseteq \\mathcal{P}(X)$ は閉集合からなる単一の閉包保存（CP）族である。', '$S \\subseteq X$ は任意の部分集合である。']
$(X, \tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X = \emptyset$ を許す）、$\mathcal{B} \subseteq \mathcal{P}(X)$ を閉集合からなる単一の閉包保存（CP）族（$\mathcal{B} = \emptyset$ および $X = \emptyset \land \mathcal{B} = \{\emptyset\}$ を許す）とし、$S \subseteq X$ を任意の部分集合とする。このとき、各 $D_k \subseteq X$（$k \in \mathbb{N}$）が $X$ で閉集合かつ離散部分空間であるような集合列 $\{D_k\}_{k \in \mathbb{N}}$ が存在して、$D := \bigcup_{k \in \mathbb{N}} D_k \subseteq S$ を満たし、かつすべての $B \in \mathcal{B}$ に対して $\operatorname{cl}_X(B \cap D) = \operatorname{cl}_X(B \cap S)$ が成り立つ。

## L-0025 [非形式検証済み/形式検証済み] deps=['L-0003', 'L-0013'] 証明: ledger/proofs/L-0025.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間（SPEC.md §2.6 / Proj.IsM3）である。']
任意の $M_3$ 空間 $(X, \tau)$ について次が成り立つ：(a)（パラコンパクト性）任意の開被覆 $\mathcal{W} \subseteq \tau$（$\bigcup \mathcal{W} = X$）は、局所有限な開精密化 $\mathcal{O} \subseteq \tau$（$\bigcup \mathcal{O} = X$、各 $O \in \mathcal{O}$ に対しある $W \in \mathcal{W}$ で $O \subseteq W$、かつ任意の $z \in X$ に対し有限個の $O \in \mathcal{O}$ としか交わらない開近傍 $Q_z \in \tau$ が存在）を持つ；(b)（局所有限開拡大）添字付けられた局所有限な部分集合族 $\{D_\alpha : \alpha \in A\}$（任意の $z \in X$ に対し $\{\alpha \in A : P_z \cap D_\alpha \neq \emptyset\}$ が有限となる開近傍 $P_z \in \tau$ が存在）に対し、局所有限な開集合族 $\{W_\alpha : \alpha \in A\}$ であってすべての $\alpha \in A$ で $D_\alpha \subseteq W_\alpha$ を満たすものが存在する。

## L-0229 [非形式検証済み/形式検証済み] deps=['L-0002', 'L-0007', 'L-0013'] 証明: ledger/proofs/L-0229.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）であり、$x \\in O \\in \\tau$ である。', '$\\{D_n\\}_{n \\in \\mathbb{N}}$ は各 $D_n$ が $X$ の閉集合かつ $x \\notin D_n$ を満たす列である（$D_n = \\emptyset$ を許す）。']
$(X, \tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$\mathbb{N} := \{0, 1, 2, \dots\}$）、$x \in X$、$O \in \tau$（$x \in O$）、および $\{D_n\}_{n \in \mathbb{N}}$ を各 $D_n \subseteq X$ が閉集合かつ $x \notin D_n$ を満たす部分集合列（$D_n = \emptyset$ を許す）とする。このとき次の 3 条件を満たす連続写像 $f : X \to [0, 1]$ が存在する：
1. $f^{-1}(\{0\}) = \{x\}$；
2. $f(X \setminus O) \subseteq \{1\}$；
3. $\forall n \in \mathbb{N},\ f(D_n) \subseteq [2^{-n}, 1]$（とくに $f(D_n) \subseteq [2^{-(n+1)}, 1]$）。

## L-0269 [非形式検証済み/未着手] deps=['L-0039', 'L-0047', 'L-0151', 'L-0184', 'L-0268'] 証明: ledger/proofs/L-0269.md
仮定: ['$X=C_k(\\mathbb P,\\mathbb R)$ はコンパクト開位相を持つ。ほかの仮定はない（ZFC）。']
$\mathbb N=\{0,1,2,\dots\}$、$\mathbb P=\mathbb N^{\mathbb N}$、$X=C_k(\mathbb P,\mathbb R)$（コンパクト開位相、`[L-0047]`）とし、$A_H(X)$、$C_{\mathrm{CP}}(X)$ は `[L-0184]` の定義による。このとき次が成り立つ。
(1) 定数関数 $\mathbf 0$ は $X$ で単一 CP 開近傍基を持つ。すなわち、開集合からなる単一の閉包保存族 $\mathcal U$ で、全ての $U\in\mathcal U$ が $\mathbf 0$ を含み、$\mathbf 0$ の任意の開近傍がある $U\in\mathcal U$ を含むものが存在する。
(2) $C_{\mathrm{CP}}(X)=A_H(X)=X$ であり、`Proj.IsM1(X)` が成り立つ。

## L-0109 [非形式検証済み/未着手] deps=['L-0107', 'L-0108'] 証明: ledger/proofs/L-0109.md
仮定: ['各位相空間は `Type 0`（または任意の固定された宇宙）に属し、$M_1, M_2$ は `SPEC.md` §2.4, §2.5 に従う。']
ZFC において、次の 3 命題は互いに同値である：
- (i) すべての $M_2$ 空間は $M_1$ 空間（`Proj.IsM1`）である；
- (ii) すべての $M_1$ 空間 $(Z, \tau_Z)$ とすべての閉部分空間 $F \subseteq Z$ に対し、$(F, \tau_F)$ は $M_1$ 空間である；
- (iii) すべての $M_1$ 空間 $(Z, \tau_Z)$ と、$Z \setminus F$ のすべての点が $Z$ の孤立点となるすべての疎閉部分空間 $F \subseteq Z$ に対し、$(F, \tau_F)$ は $M_1$ 空間である。

## X-0031 行き止まり
任意の M_0 空間（したがって `Proj.IsM1` かつ `Proj.IsM3`）かつ \mu-空間は F_\sigma-距離化可能である（あるいは非 F_\sigma-距離化可能な関数空間 C_{\mathcal{K}}(X, Y) は常に非 \mu-空間または \neg\mathrm{Proj.IsM1} である）。
反例/理由: Z_{2^\omega} := C_{\mathcal{I}_{\mathrm{ctbl}}}(2^\omega, 2^\omega)（基本近傍系 N(f; K, k) = B_d(f; K, 2^{-(k-1)})、k \ge 1）。`[L-0070]` により Z_{2^\omega} は M_0 空間（`Proj.IsM1` かつ `Proj.IsM3`）かつ \mu-空間である一方、`[L-0088]` により Baire の範疇定理のもとで F_\sigma-距離化可能でない。

## X-0071 行き止まり
任意の σ-CP 開基の一層を疎閉部分空間に制限し、全項を保持して可算 CP 分割できる。閉包跡の内部やその相対閉包でも同様。
反例/理由: 有限二進列と枝の空間を無限高さに置き有限高さを孤立させた L-0169 の A_a。

## X-0097 行き止まり
$C_k(\mathbb P,\mathbb R)$（$\mathbb P=\mathbb N^{\mathbb N}$、コンパクト開位相）は $F_\sigma$-距離化可能（部分空間として距離化可能な閉集合の可算和、`[L-0265]`）である。
反例/理由: $C_{k,j}:=[0^k{}^\frown(j+1)]$、$E:=\{\mathbf 0\}\cup\{\mathbf 1_{C_{k,j}}:k,j\in\mathbb N\}$ とおく。$E$ は閉で、$\mathbf 0$ 以外の点は孤立し、$\mathbf 0$ で第一可算でない。制限写像による同相 $C_k(\mathbb P,\mathbb R)\cong C_k(\mathbb P,\mathbb R)^{\mathbb N}$ により、$E^{\mathbb N}$ は $C_k(\mathbb P,\mathbb R)$ の閉部分空間 $Y$ と同相である。$Y$ は空でない Baire 空間で、空でない開部分空間はどれも $E$ のコピーを含むので距離化可能でない。$C_k(\mathbb P,\mathbb R)$ が距離化可能な閉集合の可算和なら、Baire 性より $Y$ の空でない開部分空間で距離化可能なものがあることになり、矛盾する。

## X-0124 行き止まり
$M_3$ 空間で $M_1$ でないもの $X$ で、高々可算個の位相空間の積 $\prod_{j\in J}W_j$ に位相埋め込みでき、因子が次の (i) または (ii) を満たすものが存在する。(i) 有限個の $j$ を除いて $W_j$ は距離化可能で、残りの有限個の $W_j$ は $F_\sigma$-距離化可能（部分空間として距離化可能な閉集合の可算和）である。(ii) 全ての $W_j$ が、$M_0$ 空間（clopen 集合からなる $\sigma$-閉包保存開基を持つ $T_3$ 空間）か距離化可能空間である（どちらの型の因子も無限個あってよい）。
反例/理由: 存在しない（否定の証明）。(i) では、$X$ は $F_\sigma$-距離化可能になるので、[L-0264](2) より $M_1$ である（候補 L-0362）。(ii) では、$M_0$ の因子の積 $A$ は [L-0068] より $M_0$、距離化可能な因子の積 $B$ は距離化可能なので第一可算 $M_3$ であり、[L-0174] より $A\times B$ の任意の部分空間は $M_1$ である。

