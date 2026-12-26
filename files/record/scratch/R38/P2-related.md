## L-0146 [非形式検証済み/形式検証済み] deps=['L-0002', 'L-0007', 'L-0025', 'L-0034', 'L-0107', 'L-0129'] 証明: ledger/proofs/L-0146.md
仮定: ['`(X, τ)` は任意の `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）である。']
任意の `M₃` 空間 `(X, τ)`（`SPEC.md` §2.6 / `Proj.IsM3`）は `M₂` 空間（`SPEC.md` §2.5：`T₃` 空間（`T₁` かつ正則）であり、`σ`-閉包保存（`σ`-CP）準基を持つ位相空間）である。したがって `(X, τ)` は、`[L-0129]`(1) の条件 (i)(ii) を満たす減少推移的開近傍割当列 `{V_n}_{n ∈ ℕ}`、および `[L-0107]`(1) による閉集合からなる `σ`-CP 準基 `𝒬 = ⋃_{n ∈ ℕ} 𝒬_n` を持つ。

## L-0236 [非形式検証済み/未着手] deps=['L-0234', 'L-0235', 'L-0002', 'L-0005', 'L-0146', 'L-0184', 'L-0188', 'L-0192'] 証明: ledger/proofs/L-0236.md
仮定: ['$(X, \\tau)$ は任意の $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X = \\emptyset$ を許す）である。', '(1) では $X \\neq \\emptyset \\land A_H(X) = \\emptyset$、(2) では非第一類性、(3) では均質性を仮定する。']
疎閉集合・第一類集合・第一類空間・非第一類空間・Baire 空間は `[L-0232]` の通りとし、$A_H(X), K_H(X), C_{\mathrm{CP}}(X), E_{\neg\mathrm{CP}}(X)$ は `[L-0184]` の通りとする。$(X, \tau)$ を任意の $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X = \emptyset$ を許す）とする。このとき：
1. （クラス (A) 空間は第一類）もし $X \neq \emptyset$ かつ $A_H(X) = \emptyset$（すなわち $K_H(X) = E_{\neg\mathrm{CP}}(X) = X$ かつ $C_{\mathrm{CP}}(X) = \emptyset$）であるならば、$(X, \tau)$ は $X$ において第一類（痩）空間である。したがって、非第一類（とくに空でない Baire）かつ $A_H(X) = \emptyset$ である $M_3$ 空間は存在しない。
2. （Baire 開部分空間への局所還元）もし $(X, \tau)$ が非第一類空間（したがって $X \neq \emptyset$）ならば、空でない開集合 $G \in \tau$（`[L-0235]` の $G(X)$）が存在して、$(G, \tau_G)$ は空でない Baire $M_3$ 空間であり、かつ $C_{\mathrm{CP}}(X) \cap G$ および $A_H(X) \cap G$ は $G$ の稠密 $G_\delta$ 部分集合（$X$ でも $G_\delta$ 集合）を含み、$G$ で稠密かつ補第一類（とくに非空・非第一類）である。
3. （均質 $M_3$ 空間の排他的二分法）もし $(X, \tau)$ が均質（任意の $x, y \in X$ に対し $h(x) = y$ なる自己同相 $h : X \to X$ が存在）ならば、次のいずれか一方のみが成り立つ：(a) $(X, \tau)$ は第一類空間である（$X = \emptyset$ は (a) に属し `Proj.IsM1(∅)`）；(b) $(X, \tau)$ は空でない Baire 空間であり、$C_{\mathrm{CP}}(X) = A_H(X) = X$ かつ `Proj.IsM1(X)` である。

## L-0303 [非形式検証済み/未着手] deps=['L-0035'] 証明: ledger/proofs/L-0303.md
仮定: ['$X$ は $M_3$ 空間', '$G$ は $X$ の開集合で、その空でない開部分集合はどれも $X$ の第一類集合でない']
$X$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）とする。$M\subseteq X$ が第一類集合であるとは、$X$ の可算個の疎閉集合の和に含まれることをいう。$G\subseteq X$ を開集合とし、$G$ の空でない開部分集合はどれも $X$ の第一類集合でないとする（部分空間 $G$ が Baire ならばこれを満たす）。このとき、$X$ の開集合の族 $\mathcal T=\bigcup_{r\in\mathbb N}\mathcal T_r$ で、各 $\mathcal T_r$ は $X$ で離散、元は全て $G$ に含まれ、$G$ の全ての空でない開集合が $\mathcal T$ の空でない元を含むものが存在する。とくに部分空間 $G$ は $\sigma$-離散な $\pi$-基（したがって各層が閉包保存な $\sigma$-CP $\pi$-基）を持つ。

## L-0313 [非形式検証済み/未着手] deps=['L-0024', 'L-0035'] 証明: ledger/proofs/L-0313.md
仮定: ['X は M₃ 空間', 'E⊆Π(X)（空でもよい）']
$X$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）とする。CP とは、任意の部分族の和の閉包が各元の閉包の和に等しいことをいう。$\Pi(X)$ を次を満たす点 $p$ の全体とする：開集合の族 $\bigcup_{n\in\mathbb N}\mathcal Q_n$（各 $\mathcal Q_n$ は CP）があり、$p$ の全ての開近傍が空でない元を含む。$E\subseteq\Pi(X)$ とする。このとき開集合の族 $\mathcal C=\bigcup_{(r,n)\in\mathbb N^2}\mathcal C_{r,n}$（各 $\mathcal C_{r,n}$ は $X$ で CP）で、$E$ と交わる全ての開集合 $U$ に対し $\emptyset\neq C\subseteq U$ となる $C\in\mathcal C$ があるものが存在する。

## L-0314 [非形式検証済み/未着手] deps=['L-0188', 'L-0313'] 証明: ledger/proofs/L-0314.md
仮定: ['X は M₃ 空間（空でもよい）']
$X$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）とする。CP とは、任意の部分族の和の閉包が各元の閉包の和に等しいことをいう。$\sigma$-CP $\pi$-基とは、開集合の族 $\bigcup_{n\in\mathbb N}\mathcal B_n$（各 $\mathcal B_n$ は CP）で、全ての空でない開集合が空でない元を含むものをいう。$\Pi(X)$ を次を満たす点 $p$ の全体とする：開集合の族 $\bigcup_n\mathcal Q_n$（各 $\mathcal Q_n$ は CP）があり、$p$ の全ての開近傍が空でない元を含む。$A_H(X)$ は [L-0188] の定義とする。このとき次が成り立つ。
(1) $\Pi(X)$ は閉集合である。
(2) $\operatorname{cl}A_H(X)\subseteq\Pi(X)$。
(3) 次の 3 条件は同値である：$X$ が $\sigma$-CP $\pi$-基を持つ；$\Pi(X)=X$；$\Pi(X)$ が $X$ で稠密。
とくに $A_H(X)$ が稠密ならば $X$ は $\sigma$-CP $\pi$-基を持つ。

## L-0315 [非形式検証済み/未着手] deps=['L-0188', 'L-0235', 'L-0265', 'L-0266', 'L-0301', 'L-0303', 'L-0314'] 証明: ledger/proofs/L-0315.md
仮定: ['X は M₃ 空間（空でもよい）']
$X$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）とする。CP とは閉包保存、$\sigma$-CP $\pi$-基とは、開集合の族 $\bigcup_n\mathcal B_n$（各 $\mathcal B_n$ は CP）で全ての空でない開集合が空でない元を含むものをいう。$\Pi(X)$ を次を満たす点 $p$ の全体とする：開集合の族 $\bigcup_n\mathcal Q_n$（各 $\mathcal Q_n$ は CP）があり、$p$ の全ての開近傍が空でない元を含む。$A_H(X)$ は [L-0188] の定義とし、$R:=X\setminus\Pi(X)$ とおく。このとき $R$ は開集合で、$R\neq\emptyset$ は $X$ が $\sigma$-CP $\pi$-基を持たないことと同値であり、さらに次が成り立つ。
(a) $R\cap A_H(X)=\emptyset$。
(b) $p\in R$ に対し、空でない開集合の可算族で、$p$ の全ての近傍がその元を含むものは存在しない。
(c) $R$ は $X$ の第一類集合である。
(d) 空でない開集合 $W\subseteq R$ は、部分空間として $\sigma$-CP $\pi$-基を持たず、$\sigma$-離散（離散な部分集合の可算和）でなく、$F_\sigma$-距離化可能（部分空間として距離化可能な閉集合の可算和）でない。
（$R\neq\emptyset$ となる $M_3$ 空間の存在は主張しない。）

## L-0316 [非形式検証済み/未着手] deps=['L-0005', 'L-0287', 'L-0302', 'L-0312', 'L-0314'] 証明: ledger/proofs/L-0316.md
仮定: ['位相空間は Type 0']
位相空間は `Type 0` のものとする。$\mathfrak S$ を、$M_3$ 空間 $F$ であって clopen 集合からなる開基を持つ距離空間への連続単射が存在するもの全体とする。CP とは閉包保存、$\sigma$-CP $\pi$-基とは、開集合の族 $\bigcup_n\mathcal B_n$（各 $\mathcal B_n$ は CP）で全ての空でない開集合が空でない元を含むものをいう。空間 $Z$ に対し $\Pi(Z)$ を次を満たす点 $p$ の全体とする：開集合の族 $\bigcup_n\mathcal Q_n$（各 $\mathcal Q_n$ は $Z$ で CP）があり、$p$ の全ての開近傍が空でない元を含む。次の 2 命題は同値である。
(T) 全ての空でない $M_3$ 空間は、$\sigma$-CP $\pi$-基を持つ空でない開部分空間を含む。
(T') 全ての空でない $F\in\mathfrak S$ で $\Pi(F)\neq\emptyset$。
（(T)、(T') の真偽は主張しない。）

## L-0332 [非形式検証済み/未着手] deps=['L-0025', 'L-0035'] 証明: ledger/proofs/L-0332.md
仮定: ['(a)(b)(c) では $(Y,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$Y=\\emptyset$ を許す）で、高々可算な稠密部分集合を持つ。', '(d) では $Z$ は可算ネットワークを持つ任意の位相空間である（分離公理は仮定しない）。']
位相空間 $Z$ の可算ネットワークとは、$Z$ の部分集合の高々可算な族 $\mathcal M$ で、任意の開集合 $O\subseteq Z$ と $p\in O$ に対し $p\in M\subseteq O$ となる $M\in\mathcal M$ があるものをいう（元が閉であることは求めない）。空間が可分とは、高々可算な稠密部分集合を持つことをいう。$(Y,\tau)$ を可分な $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$Y=\emptyset$ を許す）とする。このとき次が成り立つ。
(a) $Y$ の任意の開被覆は高々可算な部分被覆を持つ。
(b) $Y$ は閉集合だけからなる可算ネットワークを持つ。
(c) $Y$ の任意の部分空間 $A$ は可算ネットワークを持ち、可分である。
また、次は $M_3$ 性を仮定せずに成り立つ。
(d) 可算ネットワークを持つ任意の位相空間 $Z$ について、$Z$ の任意の部分空間は可算ネットワークを持ち、可分である。

## L-0333 [非形式検証済み/未着手] deps=['L-0005', 'L-0188', 'L-0281', 'L-0285', 'L-0332'] 証明: ledger/proofs/L-0333.md
仮定: ['(1) では $X$ は $M_3$ 空間（$X=\\emptyset$ を許す）で、空でない全ての閉部分空間 $C$ が $A_H(C)\\neq\\emptyset$ を満たす。', '(2) は仮定のない同値である（位相空間は `Type 0` に固定する）。']
位相空間は `Type 0` のものとする。空間 $Z$ に対し、$A_H(Z)$、$K_H(Z)=Z\setminus A_H(Z)$ は [L-0188] の定義による。空間が可分とは高々可算な稠密部分集合を持つこと、可算ネットワークを持つとは、部分集合の高々可算な族 $\mathcal M$ で、任意の開集合 $O$ と $p\in O$ に対し $p\in M\subseteq O$ となる $M\in\mathcal M$ があるものを持つことをいう。
(1) $X$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とする。$X$ の空でない全ての閉部分空間 $C$ で $A_H(C)\neq\emptyset$ ならば、$X$ は $M_1$ 空間（`Proj.IsM1`）である。
(2) 次の 3 命題は互いに同値である。(T) 空でない全ての可分な $M_3$ 空間 $Y$ で $A_H(Y)\neq\emptyset$。(S) 全ての可分な $M_3$ 空間は $M_1$ 空間である。(N) 可算ネットワークを持つ全ての $M_3$ 空間は $M_1$ 空間である。
（(T)、(S)、(N) の真偽は主張しない。）

## L-0334 [非形式検証済み/未着手] deps=[] 証明: ledger/proofs/L-0334.md
仮定: ['(1) では $Y$ は任意の位相空間、$\\mathcal A$ は任意の部分集合族である。', '(2) では $Y$ は可算ネットワークを持つ位相空間で、$\\mathcal S$ と $\\mathcal A$ の元は全て $Y$ の開集合である。']
位相空間 $Y$ の部分集合族 $\mathcal A$ が CP（閉包保存）とは、任意の部分族 $\mathcal S\subseteq\mathcal A$ で $\operatorname{cl}\bigcup\mathcal S=\bigcup_{A\in\mathcal S}\operatorname{cl}A$ となることをいう。$Y$ を任意の位相空間（分離公理は仮定しない）とする。
(1) $\mathcal A$ を $Y$ の任意の部分集合族とし、$x\in Y$ に対し $\mathcal A_x:=\{A\in\mathcal A:x\notin\operatorname{cl}A\}$ とおく。$\mathcal A$ が CP であることと、全ての $x\in Y$ で $x\notin\operatorname{cl}\bigcup\mathcal A_x$ が成り立つことは同値である。
(2) $Y$ が可算ネットワーク（部分集合の高々可算な族 $\mathcal M$ で、任意の開集合 $O$ と $p\in O$ に対し $p\in M\subseteq O$ となる $M\in\mathcal M$ があるもの）を持つとする。$Y$ の開集合からなる任意の族 $\mathcal S$ に対し、高々可算な $\mathcal S_0\subseteq\mathcal S$ で $\bigcup\mathcal S_0=\bigcup\mathcal S$ となるものがある。したがって、開集合の族 $\mathcal A$ が CP であることと、全ての高々可算な部分族 $\mathcal S_0\subseteq\mathcal A$ で $\operatorname{cl}\bigcup\mathcal S_0=\bigcup_{A\in\mathcal S_0}\operatorname{cl}A$ となることは同値である。

## L-0442 [非形式検証済み/未着手] deps=['L-0005', 'L-0006', 'L-0107', 'L-0108', 'L-0146', 'L-0333'] 証明: ledger/proofs/L-0442.md
仮定: ['(1): X は M_3 で可算ネットワークを持つ（k-ネットワークの部分では可算 k-ネットワークを持つ）']
位相空間は `Type 0` とする。可算ネットワークとは、部分集合の高々可算な族 $\mathcal M$ で、任意の開集合 $O$ と $p\in O$ に対し $p\in M\subseteq O$ となる $M\in\mathcal M$ があるもの。可算 k-ネットワークとは、部分集合の高々可算な族 $\mathcal N$ で、任意のコンパクト $K$ と開集合 $O\supseteq K$ に対し、有限個の元の和 $H$ で $K\subseteq H\subseteq O$ となるものがあるもの。
(1) $X$ を可算ネットワークを持つ $M_3$ 空間とする。高々可算な $D\subseteq X$ があって次が成り立つ。$X\times(\mathbb N\cup\{\infty\})$ を台とし、$X\times\mathbb N$ の点を孤立点、$(x,\infty)$ の基本近傍を $W(U,m)=U\times(\{\infty\}\cup\{k:k\ge m\})$（$x\in U$ 開、$m\in\mathbb N$）とする空間（[L-0108] の構成）の部分空間 $Y:=X\times\{\infty\}\cup D\times\mathbb N$ は、可算ネットワークを持つ $M_1$ 空間で、$X\times\{\infty\}$ は $Y$ の閉部分空間で $X$ と同相、$D\times\mathbb N$ の各点は $Y$ の孤立点である。$X$ が可算 k-ネットワークを持てば $Y$ も持つ。
(2) 次の 2 命題は同値である。(T) 可算 k-ネットワークを持つ全ての $M_3$ 空間は $M_1$ である。(T') 可算 k-ネットワークを持つ $M_1$ 空間の閉部分空間は全て $M_1$ である。
(3) 次の 3 命題は互いに同値である。(N) 可算ネットワークを持つ全ての $M_3$ 空間は $M_1$ である。(N') 可算ネットワークを持つ $M_1$ 空間の閉部分空間は全て $M_1$ である。(S) 全ての可分な $M_3$ 空間は $M_1$ である。
(4) (T') と (N') は、閉部分空間を「補集合が高々可算個の孤立点であるもの」に限った命題に置き換えても、それぞれ (T)、(N) と同値である。
（(T)、(N)、(S) の真偽は主張しない。）

## L-0443 [非形式検証済み/未着手] deps=['L-0324'] 証明: ledger/proofs/L-0443.md
仮定: []
$\mathbb P=\mathbb N^{\mathbb N}$、$E=C_k(\mathbb P,\mathbb R)$（コンパクト開位相）とする。可算 k-ネットワークとは、部分集合の高々可算な族 $\mathcal N$ で、任意のコンパクト $\mathcal K$ と開集合 $O\supseteq\mathcal K$ に対し、有限個の元の和 $H$ で $\mathcal K\subseteq H\subseteq O$ となるものがあるもの。可算ネットワークはコンパクト集合を 1 点に限った条件を満たす高々可算な族。
(1) $E$ の全ての部分空間は可算 k-ネットワークと可算ネットワークを持つ。
(2) 命題「可算 k-ネットワークを持つ全ての $M_3$ 空間は $M_1$ である」から「$C_k(\mathbb P,\mathbb R)$ の全ての部分空間は $M_1$ である」が従う。

