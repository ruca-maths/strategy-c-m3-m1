## L-0035 [非形式検証済み/形式検証済み] deps=['L-0002', 'L-0007', 'L-0023'] 証明: ledger/proofs/L-0035.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）である。']
任意の $M_3$ 空間 $(X, \tau)$（`Proj.IsM3`）は $\sigma$-離散な閉ネットワーク $\mathcal{N} = \bigcup_{r \in \mathbb{N}} \mathcal{N}_r$ を持つ。すなわち、各 $r \in \mathbb{N}$ に対して $\mathcal{N}_r$ は離散な閉集合族（各 $D \in \mathcal{N}_r$ は閉集合であり、任意の $z \in X$ に対し $\{D \in \mathcal{N}_r : O_z \cap D \neq \emptyset\}$ の濃度が $\le 1$ となる開近傍 $O_z \in \tau$ が存在する）であり、かつ任意の $p \in X$ と任意の開集合 $U \in \tau$（$p \in U$）に対してある $r \in \mathbb{N}$ と $D \in \mathcal{N}_r$ が存在して $p \in D \subseteq U$ を満たす。

## L-0127 [非形式検証済み/形式検証済み] deps=['L-0029', 'L-0053', 'L-0107'] 証明: ledger/proofs/L-0127.md
仮定: ['(1) では $(X, \\tau)$ は任意の $M_2$ 空間、(2) では任意の $T_3$ 空間である。']
(1) 任意の $M_2$ 空間 $(X, \tau)$（`SPEC.md` §2.5：$T_3$ 空間かつ $\sigma$-閉包保存準基を持つ位相空間）は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3(X)`）である。(2) 任意の $T_3$ 空間 $(X, \tau)$（`SPEC.md` §2.1：$T_1$ かつ正則）について、次の 2 条件は同値である：(a) $(X, \tau)$ は $M_1$ 空間（`SPEC.md` §2.4 / `Proj.IsM1(X)`）である；(b) $(X, \tau)$ は、すべての元 $W \in \mathcal{W}$ が正則閉集合（すなわち $W = \overline{\operatorname{int}(W)}$）であるような $\sigma$-閉包保存（$\sigma$-CP）準基 $\mathcal{W} = \bigcup_{n \in \mathbb{N}} \mathcal{W}_n$ を持つ。(3) したがって ZFC において、正則閉集合からなる $\sigma$-CP 準基を持たない $M_2$ 空間が存在することと、$\exists (X, \tau),\ \mathrm{Proj.IsM2}(X) \land \neg\,\mathrm{Proj.IsM1}(X)$ が成り立つことは同値であり（そのような空間は (1) より特に $\mathrm{Proj.IsM3}(X) \land \neg\,\mathrm{Proj.IsM1}(X)$ を満たす）。

## L-0146 [非形式検証済み/形式検証済み] deps=['L-0002', 'L-0007', 'L-0025', 'L-0034', 'L-0107', 'L-0129'] 証明: ledger/proofs/L-0146.md
仮定: ['`(X, τ)` は任意の `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）である。']
任意の `M₃` 空間 `(X, τ)`（`SPEC.md` §2.6 / `Proj.IsM3`）は `M₂` 空間（`SPEC.md` §2.5：`T₃` 空間（`T₁` かつ正則）であり、`σ`-閉包保存（`σ`-CP）準基を持つ位相空間）である。したがって `(X, τ)` は、`[L-0129]`(1) の条件 (i)(ii) を満たす減少推移的開近傍割当列 `{V_n}_{n ∈ ℕ}`、および `[L-0107]`(1) による閉集合からなる `σ`-CP 準基 `𝒬 = ⋃_{n ∈ ℕ} 𝒬_n` を持つ。

## L-0284 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0007', 'L-0188'] 証明: ledger/proofs/L-0284.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）である。', '(1) では $X$ が $\\sigma$-CP $\\pi$-基 $\\mathcal B$ を持ち、$p$ は $X$ の孤立点でない。', '(2) では $p$ のある開近傍 $W$ が $\\sigma$-CP $\\pi$-基を持ち、$\\pi_{\\mathrm{cl}}(p,X)<\\mathfrak d$ である（$p$ は孤立点でもよい）。']
$\mathbb N=\{0,1,2,\dots\}$ とし、CP 族は単一の閉包保存族、$A_H(\cdot)$ は `[L-0188]` の定義による。位相空間 $X$ と $p\in X$ について、次のように定める。
・$X$ の $\sigma$-CP $\pi$-基とは、開集合の族 $\mathcal B=\bigcup_{n\in\mathbb N}\mathcal B_n$（各 $\mathcal B_n$ は CP）で、$X$ の全ての空でない開集合 $U$ に対し $\emptyset\neq B\subseteq U$ となる $B\in\mathcal B$ があるものをいう（$\sigma$-CP 開基は $\sigma$-CP $\pi$-基である）。
・$\pi_{\mathrm{cl}}(p,X)$ を、次を満たす開集合の族 $\mathcal P$ の濃度の最小値とする：全ての $P\in\mathcal P$ で $p\in\operatorname{cl}_X(P)$、かつ $p$ の任意の開近傍 $O$ に対し $P\subseteq O$ となる $P\in\mathcal P$ がある（$\mathcal P$ の CP 性は求めない。$p$ の開近傍基はこの条件を満たすので、$\pi_{\mathrm{cl}}(p,X)$ は $p$ の指標以下である）。
・$\mathfrak d$ は、支配的な族 $\mathcal D\subseteq\mathbb N^{\mathbb N}$ の濃度の最小値とする。$\mathcal D$ が支配的とは、全ての $h\in\mathbb N^{\mathbb N}$ に対し、有限個を除く全ての $k$ で $h(k)\le\psi(k)$ となる $\psi\in\mathcal D$ があることをいう。
(1) $(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）、$\mathcal B=\bigcup_n\mathcal B_n$ を $X$ の $\sigma$-CP $\pi$-基、$p\in X$ を孤立点でない点とする。このとき、互いに素な開集合の列 $(A_k)_{k\in\mathbb N}$ が存在して次が成り立つ。
　(a) 全ての $k$ で $p\notin A_k$ であり、全ての $x\in X\setminus\{p\}$ は、有限個の $A_k$ としか交わらない開近傍を持つ。
　(b) $P\in\tau$ が $p\in\operatorname{cl}_X(P)$ を満たすならば、$\{k:P\cap A_k\neq\emptyset\}$ は無限集合である。
　(c) $n\in\mathbb N$、$U\in\tau$ に対し $H_n(U):=\bigcup\{B\in\mathcal B_0\cup\dots\cup\mathcal B_n:B\subseteq U\}$ とおき、$g\in\mathbb N^{\mathbb N}$ と $p$ の開近傍 $O$ に対し $W_g(O):=\bigcup_kH_{g(k)}(O\cap A_k)$ とおく。一つの $g$ について、$p$ の全ての開近傍 $O$ で $W_g(O)\neq\emptyset$ となるならば、$p\in A_H(X)$ である。
(2) $(X,\tau)$ を $M_3$ 空間、$p\in X$、$W$ を $p$ の開近傍とする。部分空間 $W$ が $\sigma$-CP $\pi$-基を持ち、かつ $\pi_{\mathrm{cl}}(p,X)<\mathfrak d$ ならば、$p\in A_H(X)$ である。
（全ての $M_3$ 空間が $\sigma$-CP $\pi$-基を持つかどうかは主張しない。）

## L-0287 [非形式検証済み/未着手] deps=['L-0005', 'L-0013', 'L-0024', 'L-0035'] 証明: ledger/proofs/L-0287.md
仮定: ['$X$ は $M_3$ 空間である（$X=\\emptyset$ を許す）。']
位相空間は `Type 0` のものとする（`SPEC.md` §10）。$\mathfrak S$ を、$M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）$F$ であって、clopen 集合からなる開基を持つ距離空間 $Z$ への連続単射 $F\to Z$ が存在するもの全体とする。このとき任意の $M_3$ 空間 $X$（$X=\emptyset$ を許す）に対し、$F\in\mathfrak S$ と写像 $\pi:F\to X$ で、$\pi$ が連続な閉全射、各ファイバー $\pi^{-1}(x)$ がコンパクト、かつ既約（$F$ の任意の真閉部分集合 $E$ に対し $\pi(E)\neq X$）であるものが存在する。（$F$ 自身が clopen 開基を持つとは主張しない。）

## L-0301 [非形式検証済み/未着手] deps=[] 証明: ledger/proofs/L-0301.md
仮定: ['$X$ は $M_3$ 空間', '$Z$ は $X$ の開集合で、部分空間として $\\sigma$-CP $\\pi$-基を持つ', '(2) では $Z$ は $X$ で稠密']
位相空間 $Y$ の部分集合族が CP（閉包保存）であるとは、任意の部分族 $\mathcal S$ で $\operatorname{cl}_Y\bigcup\mathcal S=\bigcup_{S\in\mathcal S}\operatorname{cl}_Y S$ となることをいう。$Y$ の $\sigma$-CP $\pi$-基とは、開集合の族 $\bigcup_{n\in\mathbb N}\mathcal B_n$（各 $\mathcal B_n$ は $Y$ で CP）で、$Y$ の全ての空でない開集合 $U$ に対し $\emptyset\ne B\subseteq U$ となる元 $B$ を持つものをいう。$X$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）、$Z\subseteq X$ を開集合とし、部分空間 $Z$ が $\sigma$-CP $\pi$-基を持つとする。このとき次が成り立つ。(1) $X$ の開集合からなる可算個の族 $\mathcal C_k$（$k\in\mathbb N$）で、各 $\mathcal C_k$ は $X$ で CP、元は全て $Z$ に含まれ、$Z$ の全ての空でない開集合が $\bigcup_k\mathcal C_k$ の空でない元を含むものが存在する。(2) とくに $Z$ が $X$ で稠密ならば、$X$ は $\sigma$-CP $\pi$-基を持つ。

## L-0302 [非形式検証済み/未着手] deps=['L-0005', 'L-0301'] 証明: ledger/proofs/L-0302.md
仮定: ['(1) $X$ は $M_3$ 空間で、全ての空でない開集合が、$\\sigma$-CP $\\pi$-基を持つ空でない開部分集合を含む', '(2) は仮定のない同値']
位相空間 $Y$ の $\sigma$-CP $\pi$-基とは、開集合の族 $\bigcup_{n\in\mathbb N}\mathcal B_n$（各 $\mathcal B_n$ は $Y$ で閉包保存、すなわち任意の部分族の和の閉包が各元の閉包の和に等しい）で、$Y$ の全ての空でない開集合が空でない元を含むものをいう。(1) $X$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）とする。$X$ の全ての空でない開集合 $U$ が、部分空間として $\sigma$-CP $\pi$-基を持つ空でない開集合 $V\subseteq U$ を含むならば、$X$ は $\sigma$-CP $\pi$-基を持つ。(2) 次の 2 命題は同値である。(a) 全ての $M_3$ 空間は $\sigma$-CP $\pi$-基を持つ。(b) 全ての空でない $M_3$ 空間は、$\sigma$-CP $\pi$-基を持つ空でない開部分空間を含む。（(a)、(b) の真偽は主張しない。）

## L-0303 [非形式検証済み/未着手] deps=['L-0035'] 証明: ledger/proofs/L-0303.md
仮定: ['$X$ は $M_3$ 空間', '$G$ は $X$ の開集合で、その空でない開部分集合はどれも $X$ の第一類集合でない']
$X$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）とする。$M\subseteq X$ が第一類集合であるとは、$X$ の可算個の疎閉集合の和に含まれることをいう。$G\subseteq X$ を開集合とし、$G$ の空でない開部分集合はどれも $X$ の第一類集合でないとする（部分空間 $G$ が Baire ならばこれを満たす）。このとき、$X$ の開集合の族 $\mathcal T=\bigcup_{r\in\mathbb N}\mathcal T_r$ で、各 $\mathcal T_r$ は $X$ で離散、元は全て $G$ に含まれ、$G$ の全ての空でない開集合が $\mathcal T$ の空でない元を含むものが存在する。とくに部分空間 $G$ は $\sigma$-離散な $\pi$-基（したがって各層が閉包保存な $\sigma$-CP $\pi$-基）を持つ。

## L-0304 [非形式検証済み/未着手] deps=['L-0005', 'L-0226', 'L-0235', 'L-0302', 'L-0303'] 証明: ledger/proofs/L-0304.md
仮定: ['$X$ は $M_3$ 空間', '$X$ は $\\sigma$-CP $\\pi$-基を持たない']
位相空間の $\sigma$-CP $\pi$-基とは、開集合の族 $\bigcup_{n\in\mathbb N}\mathcal B_n$（各 $\mathcal B_n$ は閉包保存）で、全ての空でない開集合が空でない元を含むものをいう。$\sigma$-離散な集合とは、部分空間として離散な集合の可算和をいう。$X$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）で $\sigma$-CP $\pi$-基を持たないものとする。このとき $X$ の空でない開集合 $R$ で次を満たすものが存在する。(a) $R$ は（部分空間 $R$ において、同値に $X$ において）第一類集合である。(b) $R$ の空でない開部分集合はどれも、部分空間として $\sigma$-CP $\pi$-基を持たない。(c) $R$ の空でない開部分集合はどれも $\sigma$-離散でない（とくに可算個の閉離散集合の和でなく、$R$ は孤立点を持たない）。（そのような $X$ の存在は主張しない。）

## L-0305 [非形式検証済み/未着手] deps=['L-0005', 'L-0188', 'L-0284', 'L-0301', 'L-0303'] 証明: ledger/proofs/L-0305.md
仮定: ['$X$ は $M_3$ 空間', '$G$ は $X$ の開集合で、部分空間として Baire 空間', '(2) では $p\\in\\operatorname{int}\\operatorname{cl}G$ かつ $\\pi_{\\mathrm{cl}}(p,X)<\\mathfrak d$']
$\sigma$-CP $\pi$-基とは、開集合の族 $\bigcup_{n\in\mathbb N}\mathcal B_n$（各 $\mathcal B_n$ は閉包保存）で、全ての空でない開集合が空でない元を含むものをいう。$A_H(\cdot)$ は `[L-0188]` の定義による。$\mathfrak d$ は $\mathbb N^{\mathbb N}$ の支配的な族の濃度の最小値、$\pi_{\mathrm{cl}}(p,X)$ は、開集合の族 $\mathcal P$ で「全ての $P\in\mathcal P$ で $p\in\operatorname{cl}P$、かつ $p$ の任意の開近傍 $O$ に対し $P\subseteq O$ となる $P\in\mathcal P$ がある」を満たすものの濃度の最小値とする（`[L-0284]`）。$X$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）、$G\subseteq X$ を部分空間として Baire である開集合、$W:=\operatorname{int}\operatorname{cl}G$ とする。このとき (1) 部分空間 $W$ は $\sigma$-CP $\pi$-基を持つ。(2) $p\in W$ かつ $\pi_{\mathrm{cl}}(p,X)<\mathfrak d$ ならば $p\in A_H(X)$ である。

## X-0003 行き止まり
閉包保存な閉集合族 $\mathcal{F}$ に対し、その内部の族 $\{\operatorname{int}(F) : F \in \mathcal{F}\}$ や正則閉包の族 $\{\overline{\operatorname{int}(F)} : F \in \mathcal{F}\}$ も常に閉包保存である。
反例/理由: 標準位相の $\mathbb{R}$ 上の閉集合族 $\mathcal{F} = \{\{0\} \cup [1/k, 1] : k \in \mathbb{N}_{\ge 1}\}$（または $\mathcal{Q} = \{\{0\} \cup [1/(m+1), 1/m] : m \ge 1\}$）は閉包保存だが、$\bigcup_{k \ge 2} \overline{\operatorname{int}(F_k)} = (0, 1]$ の閉包が $0$ を含む一方、どの $k$ でも $0 \notin \overline{\operatorname{int}(F_k)}$ である。

## X-0071 行き止まり
任意の σ-CP 開基の一層を疎閉部分空間に制限し、全項を保持して可算 CP 分割できる。閉包跡の内部やその相対閉包でも同様。
反例/理由: 有限二進列と枝の空間を無限高さに置き有限高さを孤立させた L-0169 の A_a。

## X-0085 行き止まり
非第一類（とくに空でない Baire）かつ $A_H(X) = \emptyset$（クラス (A)）を満たす $M_3$ 空間 $(X, \tau)$ が存在する。
反例/理由: 存在しない。任意の $M_3$ 空間 $(X, \tau)$ と閉 $\sigma$-CP 準基 $\mathcal{Q}$ に対し、$V(\mathcal{Q}) := \bigcap_{n \in \mathbb{N}} (X \setminus \operatorname{cl}_X(\partial(\mathcal{Q}_n)))$ は補第一類であり、Baire・$Z^K$・$Z_0$ の仮定なしで $V(\mathcal{Q}) \subseteq C_{\mathrm{CP}}(X) \subseteq A_H(X)$ が成り立つため、$A_H(X) = \emptyset$ ならば $X = X \setminus V(\mathcal{Q})$ は必ず第一類空間になる。

