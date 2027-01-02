## L-0035 [非形式検証済み/形式検証済み] deps=['L-0002', 'L-0007', 'L-0023'] 証明: ledger/proofs/L-0035.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）である。']
任意の $M_3$ 空間 $(X, \tau)$（`Proj.IsM3`）は $\sigma$-離散な閉ネットワーク $\mathcal{N} = \bigcup_{r \in \mathbb{N}} \mathcal{N}_r$ を持つ。すなわち、各 $r \in \mathbb{N}$ に対して $\mathcal{N}_r$ は離散な閉集合族（各 $D \in \mathcal{N}_r$ は閉集合であり、任意の $z \in X$ に対し $\{D \in \mathcal{N}_r : O_z \cap D \neq \emptyset\}$ の濃度が $\le 1$ となる開近傍 $O_z \in \tau$ が存在する）であり、かつ任意の $p \in X$ と任意の開集合 $U \in \tau$（$p \in U$）に対してある $r \in \mathbb{N}$ と $D \in \mathcal{N}_r$ が存在して $p \in D \subseteq U$ を満たす。

## L-0127 [非形式検証済み/形式検証済み] deps=['L-0029', 'L-0053', 'L-0107'] 証明: ledger/proofs/L-0127.md
仮定: ['(1) では $(X, \\tau)$ は任意の $M_2$ 空間、(2) では任意の $T_3$ 空間である。']
(1) 任意の $M_2$ 空間 $(X, \tau)$（`SPEC.md` §2.5：$T_3$ 空間かつ $\sigma$-閉包保存準基を持つ位相空間）は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3(X)`）である。(2) 任意の $T_3$ 空間 $(X, \tau)$（`SPEC.md` §2.1：$T_1$ かつ正則）について、次の 2 条件は同値である：(a) $(X, \tau)$ は $M_1$ 空間（`SPEC.md` §2.4 / `Proj.IsM1(X)`）である；(b) $(X, \tau)$ は、すべての元 $W \in \mathcal{W}$ が正則閉集合（すなわち $W = \overline{\operatorname{int}(W)}$）であるような $\sigma$-閉包保存（$\sigma$-CP）準基 $\mathcal{W} = \bigcup_{n \in \mathbb{N}} \mathcal{W}_n$ を持つ。(3) したがって ZFC において、正則閉集合からなる $\sigma$-CP 準基を持たない $M_2$ 空間が存在することと、$\exists (X, \tau),\ \mathrm{Proj.IsM2}(X) \land \neg\,\mathrm{Proj.IsM1}(X)$ が成り立つことは同値であり（そのような空間は (1) より特に $\mathrm{Proj.IsM3}(X) \land \neg\,\mathrm{Proj.IsM1}(X)$ を満たす）。

## L-0146 [非形式検証済み/形式検証済み] deps=['L-0002', 'L-0007', 'L-0025', 'L-0034', 'L-0107', 'L-0129'] 証明: ledger/proofs/L-0146.md
仮定: ['`(X, τ)` は任意の `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）である。']
任意の `M₃` 空間 `(X, τ)`（`SPEC.md` §2.6 / `Proj.IsM3`）は `M₂` 空間（`SPEC.md` §2.5：`T₃` 空間（`T₁` かつ正則）であり、`σ`-閉包保存（`σ`-CP）準基を持つ位相空間）である。したがって `(X, τ)` は、`[L-0129]`(1) の条件 (i)(ii) を満たす減少推移的開近傍割当列 `{V_n}_{n ∈ ℕ}`、および `[L-0107]`(1) による閉集合からなる `σ`-CP 準基 `𝒬 = ⋃_{n ∈ ℕ} 𝒬_n` を持つ。

## L-0188 [非形式検証済み/形式検証済み] deps=['L-0004'] 証明: ledger/proofs/L-0188.md
仮定: ['$(X, \\tau)$ は $T_3$ 空間（`SPEC.md` §2.1、$X = \\emptyset$ を許す）である。', '$Y \\subseteq X$ は任意の部分集合であり、(1)(2) では $p \\in \\operatorname{int}_X(Y)$、(3) では $U \\in \\tau$ である。']
任意の位相空間 $(Z, \tau_Z)$ に対し、$A_H(Z) := \{a \in Z : \text{単一 CP 開族 } \mathcal{W}(a) \subseteq \tau_Z \text{ が存在し、} \forall W \in \mathcal{W}(a),\ a \in \operatorname{cl}_Z(W) \land \forall O \in \tau_Z,\ (a \in O \implies \exists W \in \mathcal{W}(a),\ W \subseteq O)\}$、$K_H(Z) := Z \setminus A_H(Z)$、$C_{\mathrm{CP}}(Z) := \{a \in Z : a \text{ は } Z \text{ で単一 CP 開近傍基を持つ}\}$、$E_{\neg\mathrm{CP}}(Z) := Z \setminus C_{\mathrm{CP}}(Z)$ と定める。いま $(X, \tau)$ を $T_3$ 空間（`SPEC.md` §2.1：$T_1$ かつ正則；$X = \emptyset$ を許す）、$Y \subseteq X$ を部分空間位相 $\tau_Y := \{O \cap Y : O \in \tau\}$ を備える任意の部分集合とし、点 $p \in \operatorname{int}_X(Y)$ とする。このとき次が成り立つ：
(1) $p \in A_H(X) \iff p \in A_H(Y)$（同値に $p \in K_H(X) \iff p \in K_H(Y)$）。
(2) $p \in C_{\mathrm{CP}}(X) \iff p \in C_{\mathrm{CP}}(Y)$（同値に $p \in E_{\neg\mathrm{CP}}(X) \iff p \in E_{\neg\mathrm{CP}}(Y)$）。
(3) とくに任意の開集合 $U \in \tau$（部分空間位相 $\tau_U$）に対して、$A_H(U) = A_H(X) \cap U$、$K_H(U) = K_H(X) \cap U$、$C_{\mathrm{CP}}(U) = C_{\mathrm{CP}}(X) \cap U$、および $E_{\neg\mathrm{CP}}(U) = E_{\neg\mathrm{CP}}(X) \cap U$ が成り立つ。

## L-0236 [非形式検証済み/未着手] deps=['L-0234', 'L-0235', 'L-0002', 'L-0005', 'L-0146', 'L-0184', 'L-0188', 'L-0192'] 証明: ledger/proofs/L-0236.md
仮定: ['$(X, \\tau)$ は任意の $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X = \\emptyset$ を許す）である。', '(1) では $X \\neq \\emptyset \\land A_H(X) = \\emptyset$、(2) では非第一類性、(3) では均質性を仮定する。']
疎閉集合・第一類集合・第一類空間・非第一類空間・Baire 空間は `[L-0232]` の通りとし、$A_H(X), K_H(X), C_{\mathrm{CP}}(X), E_{\neg\mathrm{CP}}(X)$ は `[L-0184]` の通りとする。$(X, \tau)$ を任意の $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X = \emptyset$ を許す）とする。このとき：
1. （クラス (A) 空間は第一類）もし $X \neq \emptyset$ かつ $A_H(X) = \emptyset$（すなわち $K_H(X) = E_{\neg\mathrm{CP}}(X) = X$ かつ $C_{\mathrm{CP}}(X) = \emptyset$）であるならば、$(X, \tau)$ は $X$ において第一類（痩）空間である。したがって、非第一類（とくに空でない Baire）かつ $A_H(X) = \emptyset$ である $M_3$ 空間は存在しない。
2. （Baire 開部分空間への局所還元）もし $(X, \tau)$ が非第一類空間（したがって $X \neq \emptyset$）ならば、空でない開集合 $G \in \tau$（`[L-0235]` の $G(X)$）が存在して、$(G, \tau_G)$ は空でない Baire $M_3$ 空間であり、かつ $C_{\mathrm{CP}}(X) \cap G$ および $A_H(X) \cap G$ は $G$ の稠密 $G_\delta$ 部分集合（$X$ でも $G_\delta$ 集合）を含み、$G$ で稠密かつ補第一類（とくに非空・非第一類）である。
3. （均質 $M_3$ 空間の排他的二分法）もし $(X, \tau)$ が均質（任意の $x, y \in X$ に対し $h(x) = y$ なる自己同相 $h : X \to X$ が存在）ならば、次のいずれか一方のみが成り立つ：(a) $(X, \tau)$ は第一類空間である（$X = \emptyset$ は (a) に属し `Proj.IsM1(∅)`）；(b) $(X, \tau)$ は空でない Baire 空間であり、$C_{\mathrm{CP}}(X) = A_H(X) = X$ かつ `Proj.IsM1(X)` である。

## L-0276 [非形式検証済み/未着手] deps=['L-0188'] 証明: ledger/proofs/L-0276.md
仮定: ['$X$ は任意の位相空間、$p\\in X$ である。', '(ii) の族 $\\mathcal L$ の元は、全て空でない開集合である（この条件は外せない。空集合だけの族 $\\{\\emptyset\\}$ は (ii-1)(ii-2) を満たす）。']
位相空間 $X$ の部分集合族 $\mathcal W$ が単一 CP 族とは、任意の部分族 $\mathcal S\subseteq\mathcal W$ で $\operatorname{cl}\bigcup\mathcal S=\bigcup_{W\in\mathcal S}\operatorname{cl}W$ となることをいう。$X$ を任意の位相空間（分離公理は仮定しない）、$p\in X$ とし、$A_H(X)$ は `[L-0188]` の定義による（すなわち $p\in A_H(X)$ は、開集合の単一 CP 族 $\mathcal W$ で、全ての $W\in\mathcal W$ が $p\in\operatorname{cl}W$ を満たし、$p$ の任意の開近傍がある $W\in\mathcal W$ を含むものが存在することをいう）。このとき次の 2 条件は同値である。
(i) $p\in A_H(X)$。
(ii) $X$ の空でない開集合からなる族 $\mathcal L$ で、次の 2 条件を満たすものが存在する。(ii-1) $p$ の任意の開近傍 $O$ に対し、$L\subseteq O$ となる $L\in\mathcal L$ がある。(ii-2) 任意の $\mathcal L'\subseteq\mathcal L$ と、$x\neq p$ を満たす任意の $x\in\operatorname{cl}\bigcup\mathcal L'$ に対し、$x\in\operatorname{cl}L$ となる $L\in\mathcal L'$ がある。
（(ii) では、$p\in\operatorname{cl}L$ も、点 $p$ における閉包保存性も仮定していない。）

## L-0281 [非形式検証済み/未着手] deps=['L-0006', 'L-0151', 'L-0178', 'L-0179', 'L-0184', 'L-0188', 'L-0192', 'L-0280'] 証明: ledger/proofs/L-0281.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\\emptyset$ を許す）である。']
$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とし、$A_H(X)$、$K_H(X)=X\setminus A_H(X)$、$C_{\mathrm{CP}}(X)$ は `[L-0188]`、述語 $I_X(\cdot)$ は `[L-0178]`、残余核 $R_X(X)=X\setminus\bigcup\{W\in\tau:I_X(W)\}$ は `[L-0179]` の定義による。このとき次が成り立つ。
(1) この $X$ について、次の 3 条件は互いに同値である：`Proj.IsM1(X)`（`SPEC.md` §2.4）；$C_{\mathrm{CP}}(X)=X$；$K_H(X)=\emptyset$。
(2) $R_X(X)=\operatorname{cl}_X(K_H(X))$。
（(1) は、与えられた $M_3$ 空間について 3 条件の真偽が一致することを述べるだけで、全ての $M_3$ 空間でこれらが成り立つかどうかは主張しない。$M_1$ 空間は `[L-0006]` より $M_3$ 空間なので、(1) から、$M_1$ 空間の全ての点は単一 CP 開近傍基を持つ。）

## L-0285 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0188', 'L-0271', 'L-0277', 'L-0281'] 証明: ledger/proofs/L-0285.md
仮定: ['(1)(2) では $(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\\emptyset$ を許す）である。', '(1) では $s\\in K_H(X)$ である。', '(3) は仮定のない同値である。']
空間 $Z$ に対し、$A_H(Z)$ と $K_H(Z)=Z\setminus A_H(Z)$ は `[L-0188]` の定義による。部分集合には部分空間位相を入れる。$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とする。
(1) 各 $s\in K_H(X)$ に対し、$X$ の閉集合 $C$ で、$s\in C\subseteq K_H(X)$ かつ $A_H(C)=\emptyset$ となるものが存在する（$A_H(C)$ は部分空間 $C$ についてとる。$C$ は `[L-0005]` より空でない $M_3$ 空間である）。
(2) この $X$ について、次の 2 条件は同値である。(a) $X$ の全ての閉部分空間が $M_1$ 空間（`Proj.IsM1`）である。(b) $X$ の空でない全ての閉部分空間 $C$ で $A_H(C)\neq\emptyset$。
(3) 次の 2 命題は同値である（位相空間は `SPEC.md` §10 の通り `Type 0` に固定する）。(a) 全ての $M_3$ 空間は $M_1$ 空間である（`SPEC.md` §1 の肯定命題）。(b) 空でない全ての $M_3$ 空間 $Y$ で $A_H(Y)\neq\emptyset$。
（(2) と (3) は同値を述べるだけで、(a)、(b) のどれが成り立つかは主張しない。$K_H(X)\neq\emptyset$ となる $M_3$ 空間や、$A_H(Y)=\emptyset$ となる空でない $M_3$ 空間 $Y$ が存在するかどうかも主張しない。）

## L-0286 [非形式検証済み/未着手] deps=['L-0007', 'L-0188', 'L-0279'] 証明: ledger/proofs/L-0286.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）、$p\\in X$ である。', '(ii) では、$\\mathcal L$ の全ての元 $L$ が $p\\in\\operatorname{cl}L$ を満たす。']
$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）、$p\in X$ とし、$A_H(X)$ は `[L-0188]` の定義による。次の 2 条件は同値である。
(i) $p\in A_H(X)$。すなわち、開集合からなる単一の CP 族 $\mathcal W$ で、全ての $W\in\mathcal W$ が $p\in\operatorname{cl}W$ を満たし、$p$ の任意の開近傍がある $W\in\mathcal W$ を含むものが存在する。
(ii) 開集合の族 $\mathcal L=\bigcup_{n\in\mathbb N}\mathcal L_n$（各 $\mathcal L_n$ は単一の CP 族。空族を許す）で、全ての $L\in\mathcal L$ が $p\in\operatorname{cl}L$ を満たし、$p$ の任意の開近傍がある $L\in\mathcal L$ を含むものが存在する。
（(ii) から条件 $p\in\operatorname{cl}L$ を外してよいとは主張しない。）

## L-0287 [非形式検証済み/未着手] deps=['L-0005', 'L-0013', 'L-0024', 'L-0035'] 証明: ledger/proofs/L-0287.md
仮定: ['$X$ は $M_3$ 空間である（$X=\\emptyset$ を許す）。']
位相空間は `Type 0` のものとする（`SPEC.md` §10）。$\mathfrak S$ を、$M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）$F$ であって、clopen 集合からなる開基を持つ距離空間 $Z$ への連続単射 $F\to Z$ が存在するもの全体とする。このとき任意の $M_3$ 空間 $X$（$X=\emptyset$ を許す）に対し、$F\in\mathfrak S$ と写像 $\pi:F\to X$ で、$\pi$ が連続な閉全射、各ファイバー $\pi^{-1}(x)$ がコンパクト、かつ既約（$F$ の任意の真閉部分集合 $E$ に対し $\pi(E)\neq X$）であるものが存在する。（$F$ 自身が clopen 開基を持つとは主張しない。）

## L-0288 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0160', 'L-0188', 'L-0236', 'L-0281', 'L-0285', 'L-0287'] 証明: ledger/proofs/L-0288.md
仮定: ['仮定のない同値である（位相空間は `Type 0`）。']
位相空間は `Type 0` のものとする。$\mathfrak S$ を、clopen 開基を持つ距離空間への連続単射を持つ $M_3$ 空間全体とし、$A_H$ は [L-0188] の定義による。次の 3 命題は互いに同値である。(a) 全ての $M_3$ 空間は $M_1$ 空間である（`SPEC.md` §1 の肯定命題）。(b) 全ての $Y\in\mathfrak S$ は $M_1$ 空間である。(c) 空でない全ての $Y\in\mathfrak S$ で $A_H(Y)\neq\emptyset$。さらに (a) が偽ならば、空でない $C\in\mathfrak S$ で、$A_H(C)=\emptyset$ かつ $C$ の空でない全ての開部分空間が第一類（それ自身の中で）であるものが存在する。（(a)〜(c) のどれが成り立つかは主張しない。）

## L-0289 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0188', 'L-0236', 'L-0281', 'L-0285'] 証明: ledger/proofs/L-0289.md
仮定: ['仮定のない同値と含意である（位相空間は `Type 0`）。']
位相空間は `Type 0` のものとする。$\mathfrak C_0$ を、clopen 集合からなる開基を持つ $M_3$ 空間の全体とし、$A_H$ は [L-0188] の定義による。(1) 次の 2 命題は同値である。(a) 全ての $X\in\mathfrak C_0$ は $M_1$ 空間である。(b) 空でない全ての $X\in\mathfrak C_0$ で $A_H(X)\neq\emptyset$。(2) (a) が偽ならば、空でない $C\in\mathfrak C_0$ で次を満たすものが存在する。$A_H(C)=\emptyset$。$C$ の空でない全ての開部分空間は第一類である。$C$ のどの点も可算な近傍基を持たない（とくに $C$ は孤立点を持たない）。（(a) の真偽は主張しない。）

## X-0002 行き止まり
任意の $M_3$ 空間と層化写像 $S$（あるいは閉層化 $G$）に対し、各層の像 $\{S(U, n) : U \in \tau\}$、$\{\overline{S(U, n)} : U \in \tau\}$、および点閉層化族 $\{G(\{x\}, n) : x \in X\}$ は閉包保存族である。
反例/理由: 標準位相の $\mathbb{R}$ 上で $S(U, n) = \{x \in \mathbb{R} : \inf_{y \notin U} |x - y| > \frac{1}{n+1}\}$ とおき $U_k = (\frac{1}{k} - r - \frac{1}{2k}, \frac{1}{k} + r + \frac{1}{2k})$（$r = \frac{1}{n+1}$）をとると $S(U_k, n) = (\frac{1}{2k}, \frac{3}{2k})$ となり、$0 \in \overline{\bigcup_{k \ge 1} S(U_k, n)} = [0, \frac{3}{2}]$ だが $0 \notin \bigcup_{k \ge 1} \overline{S(U_k, n)}$。また $G(\{x\}, n) = (x - r, x + r)$ で $A = (0, 1)$ をとると $-r \in \overline{\bigcup_{x \in A} G(\{x\}, n)} \setminus \bigcup_{x \in A} \overline{G(\{x\}, n)}$。

## X-0003 行き止まり
閉包保存な閉集合族 $\mathcal{F}$ に対し、その内部の族 $\{\operatorname{int}(F) : F \in \mathcal{F}\}$ や正則閉包の族 $\{\overline{\operatorname{int}(F)} : F \in \mathcal{F}\}$ も常に閉包保存である。
反例/理由: 標準位相の $\mathbb{R}$ 上の閉集合族 $\mathcal{F} = \{\{0\} \cup [1/k, 1] : k \in \mathbb{N}_{\ge 1}\}$（または $\mathcal{Q} = \{\{0\} \cup [1/(m+1), 1/m] : m \ge 1\}$）は閉包保存だが、$\bigcup_{k \ge 2} \overline{\operatorname{int}(F_k)} = (0, 1]$ の閉包が $0$ を含む一方、どの $k$ でも $0 \notin \overline{\operatorname{int}(F_k)}$ である。

## X-0085 行き止まり
非第一類（とくに空でない Baire）かつ $A_H(X) = \emptyset$（クラス (A)）を満たす $M_3$ 空間 $(X, \tau)$ が存在する。
反例/理由: 存在しない。任意の $M_3$ 空間 $(X, \tau)$ と閉 $\sigma$-CP 準基 $\mathcal{Q}$ に対し、$V(\mathcal{Q}) := \bigcap_{n \in \mathbb{N}} (X \setminus \operatorname{cl}_X(\partial(\mathcal{Q}_n)))$ は補第一類であり、Baire・$Z^K$・$Z_0$ の仮定なしで $V(\mathcal{Q}) \subseteq C_{\mathrm{CP}}(X) \subseteq A_H(X)$ が成り立つため、$A_H(X) = \emptyset$ ならば $X = X \setminus V(\mathcal{Q})$ は必ず第一類空間になる。

