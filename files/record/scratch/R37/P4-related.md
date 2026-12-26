## L-0109 [非形式検証済み/未着手] deps=['L-0107', 'L-0108'] 証明: ledger/proofs/L-0109.md
仮定: ['各位相空間は `Type 0`（または任意の固定された宇宙）に属し、$M_1, M_2$ は `SPEC.md` §2.4, §2.5 に従う。']
ZFC において、次の 3 命題は互いに同値である：
- (i) すべての $M_2$ 空間は $M_1$ 空間（`Proj.IsM1`）である；
- (ii) すべての $M_1$ 空間 $(Z, \tau_Z)$ とすべての閉部分空間 $F \subseteq Z$ に対し、$(F, \tau_F)$ は $M_1$ 空間である；
- (iii) すべての $M_1$ 空間 $(Z, \tau_Z)$ と、$Z \setminus F$ のすべての点が $Z$ の孤立点となるすべての疎閉部分空間 $F \subseteq Z$ に対し、$(F, \tau_F)$ は $M_1$ 空間である。

## L-0291 [非形式検証済み/未着手] deps=['L-0007'] 証明: ledger/proofs/L-0291.md
仮定: ['$Y$ は $M_3$ 空間', '$M$ は $Y$ の空でない閉集合', '$Y\\setminus M$ の各点は $Y$ の孤立点']
$Y$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）、$M\subseteq Y$ を空でない閉集合とし、$Y\setminus M$ の全ての点が $Y$ の孤立点であるとする。このとき、連続写像 $r:Y\to M$（$M$ は部分空間位相）で $r|_M=\mathrm{id}_M$ を満たすものが存在する。

## L-0292 [非形式検証済み/未着手] deps=[] 証明: ledger/proofs/L-0292.md
仮定: ['$Y$ は位相空間（分離公理は不要）', '$Y\\setminus M$ の各点は $Y$ の孤立点', '$r:Y\\to M$ は連続で $M$ 上恒等', '$p\\in M$ は $M$ で CP 開近傍基を持つ']
$Y$ を位相空間、$M\subseteq Y$ を部分空間位相を持つ部分集合で、$Y\setminus M$ の全ての点が $Y$ の孤立点であるものとし、$r:Y\to M$ を $r|_M=\mathrm{id}_M$ を満たす連続写像とする。点 $p$ の CP 開近傍基とは、開集合の閉包保存族（任意の部分族で、和の閉包が閉包の和に等しい族）で、全ての元が $p$ を含み、$p$ の任意の開近傍がある元を含むものをいう。このとき、$p\in M$ が部分空間 $M$ で CP 開近傍基を持てば、$p$ は $Y$ でも CP 開近傍基を持つ。

## L-0434 [非形式検証済み/未着手] deps=['L-0007', 'L-0013', 'L-0024', 'L-0050'] 証明: ledger/proofs/L-0434.md
仮定: ['Z は Type 0 の M_3 空間', 'Z の全ての閉集合は Z で CP 外開基を持つ（性質 (E)）', 'B は Z の閉集合の CP 族で、各 α に B_α ∈ B と開集合 H_α ⊇ B_α がある']
位相空間は `Type 0` とする。CP（閉包保存）：添字付き族 $\{A_i\}_{i\in I}$ が全ての $J\subseteq I$ で $\operatorname{cl}\bigcup_JA_i=\bigcup_J\operatorname{cl}A_i$ を満たすこと（集合族では、任意の部分族で同じ等式）。空間 $Z$ の閉集合 $H$ の CP 外開基とは、開集合の CP 族で、全ての元が $H$ を含み、$H$ を含む任意の開集合がある元を含むもの。$Z$ が (E) を持つとは、$Z$ の全ての閉集合が $Z$ で CP 外開基を持つことをいう。
主張：$Z$ を (E) を持つ $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）、$\mathcal B$ を $Z$ の閉集合の CP 族、$A$ を任意の添字集合とし、各 $\alpha\in A$ に $B_\alpha\in\mathcal B$（重複を許す）と開集合 $H_\alpha\supseteq B_\alpha$ が与えられたとする。このとき、正則閉集合の添字付き CP 族 $\{W_\alpha\}_{\alpha\in A}$ で、全ての $\alpha$ で $B_\alpha\subseteq\operatorname{int}W_\alpha$ かつ $W_\alpha\subseteq H_\alpha$ となるものがある。

## L-0435 [非形式検証済み/未着手] deps=['L-0005', 'L-0007', 'L-0009', 'L-0013', 'L-0129', 'L-0146', 'L-0263', 'L-0270', 'L-0281', 'L-0434'] 証明: ledger/proofs/L-0435.md
仮定: ['X は Type 0 の M_3 空間', 'X は閉集合 Y_k (k ∈ ℕ) の和', '各部分空間 Y_k の全ての閉集合は Y_k で CP 外開基を持つ']
位相空間は `Type 0` とする。CP（閉包保存）：添字付き族 $\{A_i\}_{i\in I}$ が全ての $J\subseteq I$ で $\operatorname{cl}\bigcup_JA_i=\bigcup_J\operatorname{cl}A_i$ を満たすこと（集合族では任意の部分族で同じ）。空間 $Z$ が (E) を持つとは、$Z$ の全ての閉集合 $H$ が CP 外開基（開集合の CP 族で、全ての元が $H$ を含み、$H$ を含む任意の開集合がある元を含むもの）を持つことをいう。
主張：$X$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）、$(Y_k)_{k\in\mathbb N}$ を閉集合の列で $X=\bigcup_kY_k$、各部分空間 $Y_k$ は (E) を持つとする。このとき (i) $X$ の閉集合の任意の添字付き CP 族 $\{D_i\}_{i\in I}$ と開集合 $W_i\supseteq D_i$ に対し、正則閉集合の CP 族 $\{C_i\}_{i\in I}$ で $D_i\subseteq\operatorname{int}C_i$、$C_i\subseteq W_i$ となるものがある。(ii) $X$ は (E) を持つ。(iii) $X$ は $M_1$ 空間（`Proj.IsM1`）である。

## L-0438 [非形式検証済み/未着手] deps=['L-0006', 'L-0155', 'L-0270', 'L-0280'] 証明: ledger/proofs/L-0438.md
仮定: ['X は M_1 空間（T_1 かつ正則で σ-CP 開基を持つ）', 'M は X の閉集合']
位相空間の部分集合族 $\mathcal A$ が CP（閉包保存）とは、任意の部分族 $\mathcal S\subseteq\mathcal A$ で $\operatorname{cl}\bigcup\mathcal S=\bigcup_{S\in\mathcal S}\operatorname{cl}S$ となることをいう。部分集合 $M\subseteq X$ の CP 外開基とは、開集合からなる CP 族 $\mathcal O$ で、全ての $O\in\mathcal O$ が $M\subseteq O$ を満たし、$M\subseteq W$ となる任意の開集合 $W$ に対し $O\subseteq W$ となる $O\in\mathcal O$ があるものをいう。主張：$X$ を $M_1$ 空間（`SPEC.md` §2.4 / `Proj.IsM1`：$T_1$ かつ正則で、$\sigma$-CP 開基を持つ空間。$X=\emptyset$ を許す）とし、$M\subseteq X$ を任意の閉集合（$M=\emptyset$、$M=X$ を許す）とする。このとき $M$ は $X$ において CP 外開基を持つ。

## L-0439 [非形式検証済み/未着手] deps=['L-0435', 'L-0438'] 証明: ledger/proofs/L-0439.md
仮定: ['X は Type 0 の M_3 空間', 'F_k (k ∈ ℕ) は X の閉集合で X = ⋃ F_k', '各部分空間 F_k は M_1 空間']
位相空間は `Type 0` のものとする。$X$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とし、$(F_k)_{k\in\mathbb N}$ を $X$ の閉集合の列（$F_k=\emptyset$ を許す。局所有限性などの条件はない）で、$X=\bigcup_{k\in\mathbb N}F_k$ かつ各部分空間 $F_k$ が $M_1$ 空間（`SPEC.md` §2.4 / `Proj.IsM1`：$T_1$ かつ正則で、$\sigma$-閉包保存開基を持つ空間）であるものとする。このとき $X$ は $M_1$ 空間である。

## X-0117 行き止まり
$Z$ を $M_1$ 空間、$F$ を疎閉集合で $Z\setminus F$ の全点が孤立点であるもの、$p\in F$、$\mathcal W$ を $p$ の $Z$ での単一 CP 開近傍基とする。このとき、各 $W\in\mathcal W$ を、跡を変えずに（$U_W\cap F=W\cap F$）、$\operatorname{cl}_Z(U_W)\cap F\subseteq\operatorname{cl}_F(U_W\cap F)$ を満たす開集合 $U_W$ に取り替え、$\{U_W:W\in\mathcal W\}$ を単一 CP にすることが常にできる。
反例/理由: 候補 L-0344 の $Z=(\mathbb R\times\{0\})\cup\{(q_j,1/(mj)):j,m\ge1\}\subseteq\mathbb R^2$（$q_1=1$）、$F=\mathbb R\times\{0\}$、$p=(0,0)$、$\mathcal W=\{N_k\}\cup\{W_k\}$。条件を満たすどの取り替え方でも、$\{U_{W_k}\}_{k\ge1}$ は単一 CP にならない。壊れる点は $(1,0)$ である。この例でも $p$ は $F$ で単一 CP 開近傍基を持ち、跡を変えて $\{N_k\}$ だけをとれば閉包の条件も成り立つ。したがって否定されるのは「与えられた基の跡を保ったまま直す」手順だけで、基を選び直す方法や、$Z$ の $M_1$ 性から $p\in C_{\mathrm{CP}}(F)$ が出るかどうかについては何も示していない。

## X-0118 行き止まり
$Z$、$F$、$p$ を[X-0117] の設定とし、$\mathcal V$ を $p$ の $Z$ での単一 CP 開近傍基とする。$p\in C_{\mathrm{CP}}(F)$ ならば、$\mathcal V$ から漏れている元（$\operatorname{cl}_Z(V)\cap F\not\subseteq\operatorname{cl}_F(V\cap F)$ となる $V$）を全て捨てても、残りの元は $p$ の近傍を細分する（したがって、与えられた $\mathcal V$ について、この細分性は $p\in C_{\mathrm{CP}}(F)$ と同値である）。
反例/理由: [X-0117] の $Z,F,p$ で、$x_k:=5/(8k)=q_{j_k}$、$N_k:=\{z\in Z:|z-p|<1/(2k)\}$、$A_k:=\{(x_k,1/(mj_k)):m\ge k\}$、$V_k:=N_k\cup A_k$（$k\ge1$）とする。$\{V_k\}$ は $p$ の単一 CP 開近傍基だが、全ての元が $(x_k,0)$ で漏れているので、漏れた元を捨てると空族になる。一方 $F\cong\mathbb R$ なので $p\in C_{\mathrm{CP}}(F)$ である。逆に、残った元が近傍を細分すれば $p\in C_{\mathrm{CP}}(F)$ となる向きは成り立つ。基を自由に選び直してよい形の同値（候補 L-0343）も否定されない。

