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

## L-0317 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0188', 'L-0281', 'L-0290', 'L-0299'] 証明: ledger/proofs/L-0317.md
仮定: ['(1) では X は M₃ 空間で (O,p) で (P) が成り立たない', '(2) では Y は孤立点が稠密で M₁ でない M₃ 空間']
CP とは閉包保存（任意の部分族の和の閉包が各元の閉包の和に等しい）をいう。開集合 $O$ と点 $p\in\operatorname{cl}O\setminus O$ について「$(O,p)$ で (P) が成り立つ」とは、閉集合からなる CP 族 $\mathcal B$ で、$p$ の任意の開近傍 $U$ に対し $p\in B\subseteq U$ となる $B\in\mathcal B$ があり、全ての $B\in\mathcal B$ が $B=\operatorname{cl}(B\cap O)$ を満たすものが存在することをいう。$A_H$ は [L-0188] の定義、$K_H(Z):=Z\setminus A_H(Z)$ とする。このとき次が成り立つ。
(1) $X$ が $M_3$ 空間（`SPEC.md` §2.6）で $(O,p)$ で (P) が成り立たないとする。$D\subseteq O$ を部分空間 $O$ の閉離散集合で $\operatorname{cl}D=D\cup(\operatorname{cl}O\setminus O)$ を満たすもの（[L-0290] により存在する）とし、$Y:=\operatorname{cl}D$ とする。このとき $Y$ は孤立点が稠密な $M_3$ 空間で、$p\in K_H(Y)$ であり、$Y$ は $M_1$ でない。
(2) $Y$ が $M_3$ 空間で、孤立点の全体 $D^*$ が稠密で、$Y$ が $M_1$ でないならば、ある $p\in Y\setminus D^*$ で $(D^*,p)$ の (P) が成り立たない。
(3) とくに、「(P) が成り立たない $(O,p)$ を持つ $M_3$ 空間が存在する」ことと「孤立点が稠密で $M_1$ でない $M_3$ 空間が存在する」ことは同値である。

## L-0319 [非形式検証済み/未着手] deps=['L-0002', 'L-0186', 'L-0188', 'L-0254', 'L-0281', 'L-0318'] 証明: ledger/proofs/L-0319.md
仮定: ['X は M₃ 空間', 'cl A_H(X)=X']
CP とは閉包保存をいう。$A_H$ は [L-0188] の定義（開集合の CP 族 $\mathcal W$ で、全ての $W\in\mathcal W$ が $a\in\operatorname{cl}W$ を満たし、$a$ の任意の開近傍がある元を含むものがある点 $a$ の全体）とする。$X$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）で $\operatorname{cl}A_H(X)=X$ なるものとする。このとき次が成り立つ。
(1) $X$ の閉離散集合の増大列 $(D_n)_{n\in\mathbb N}$ で、$D:=\bigcup_nD_n\subseteq A_H(X)$ かつ $\operatorname{cl}D=X$ となるものがある。
(2) そのような任意の $(D_n)$ に対し、$\mathbb N_\infty$（$\mathbb N$ の一点コンパクト化）との積の部分空間 $Y:=X\times\{\infty\}\cup\{(d,n):d\in D_n\}$ を作ると、$(x,\infty)\in A_H(Y)$ ならば $x\in A_H(X)$。
(3) $X$ が $M_1$ でないならば、$Y$ は孤立点が稠密で $M_1$ でない $M_3$ 空間である。

## L-0320 [非形式検証済み/未着手] deps=['L-0188', 'L-0317', 'L-0319'] 証明: ledger/proofs/L-0320.md
仮定: ['位相空間は Type 0']
位相空間は `Type 0` のものとする。CP とは閉包保存をいう。開集合 $O$ と点 $p\in\operatorname{cl}O\setminus O$ について「$(O,p)$ で (P) が成り立つ」とは、閉集合からなる CP 族 $\mathcal B$ で、$p$ の任意の開近傍 $U$ に対し $p\in B\subseteq U$ となる $B\in\mathcal B$ があり、全ての $B\in\mathcal B$ が $B=\operatorname{cl}(B\cap O)$ を満たすものが存在することをいう。$A_H$ は [L-0188] の定義とする。次の 3 命題は互いに同値である。
(a) ある $M_3$ 空間 $X$ とある $(O,p)$ で (P) が成り立たない。
(b) 孤立点の全体が稠密で、$M_1$ でない $M_3$ 空間がある。
(c) $\operatorname{cl}A_H(X)=X$ で、$M_1$ でない $M_3$ 空間 $X$ がある。
（どれが成り立つかは主張しない。）

## L-0322 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0188', 'L-0290', 'L-0291', 'L-0299', 'L-0321'] 証明: ledger/proofs/L-0322.md
仮定: ['X は M₃ 空間', '(O,p) で (P) が成り立たない', 'D⊆O は O の閉離散集合で p∈cl D', '$O$ は開集合、$p\\in\\operatorname{cl}O\\setminus O$（単独判定の軽微な指摘により明記）。']
CP とは閉包保存をいう。開集合 $O$ と点 $p\in\operatorname{cl}O\setminus O$ について「$(O,p)$ で (P) が成り立つ」とは、閉集合からなる CP 族 $\mathcal B$ で、$p$ の任意の開近傍 $U$ に対し $p\in B\subseteq U$ となる $B\in\mathcal B$ があり、全ての $B\in\mathcal B$ が $B=\operatorname{cl}(B\cap O)$ を満たすものが存在することをいう。$A_H$ は [L-0188] の定義、$K_H(Z):=Z\setminus A_H(Z)$ とする。$X$ を $M_3$ 空間（`SPEC.md` §2.6）とし、$(O,p)$ で (P) が成り立たないとする。このとき、部分空間 $O$ の閉離散集合 $D\subseteq O$ で $p\in\operatorname{cl}D$ となる任意のものに対し、$F:=\operatorname{cl}D\setminus D$ は $p$ を含む $X$ の閉集合で、$p\in K_H(F)$（$K_H$ は部分空間 $F$ でとる）。とくに $p\in K_H(\operatorname{cl}O\setminus O)$。

## L-0321 [非形式検証済み/形式検証済み] deps=['L-0188'] 証明: ledger/proofs/L-0321.md
仮定: ['Y∖M の全点は Y の孤立点', 'r: Y→M は連続なレトラクション']
CP とは閉包保存（任意の部分族の和の閉包が各元の閉包の和に等しい）をいう。$A_H(Z)$ は、開集合の CP 族 $\mathcal W$ で、全ての $W\in\mathcal W$ が $a\in\operatorname{cl}W$ を満たし、$a$ の任意の開近傍がある元を含むものがある点 $a\in Z$ の全体とする（[L-0188]）。$Y$ を位相空間（分離公理は仮定しない）、$M\subseteq Y$ を部分空間で $Y\setminus M$ の全ての点が $Y$ の孤立点であるもの、$r:Y\to M$ を $r|_M=\mathrm{id}_M$ を満たす連続写像とする。このとき $A_H(M)\subseteq A_H(Y)$。

## L-0291 [非形式検証済み/未着手] deps=['L-0007'] 証明: ledger/proofs/L-0291.md
仮定: ['$Y$ は $M_3$ 空間', '$M$ は $Y$ の空でない閉集合', '$Y\\setminus M$ の各点は $Y$ の孤立点']
$Y$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）、$M\subseteq Y$ を空でない閉集合とし、$Y\setminus M$ の全ての点が $Y$ の孤立点であるとする。このとき、連続写像 $r:Y\to M$（$M$ は部分空間位相）で $r|_M=\mathrm{id}_M$ を満たすものが存在する。

## L-0290 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0013', 'L-0035', 'L-0170'] 証明: ledger/proofs/L-0290.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間', '$O$ は $X$ の開集合']
$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）、$O\subseteq X$ を開集合（$O=\emptyset$ を許す）とし、$\partial O:=\overline O\setminus O$（閉包は $X$ でとる）とおく。このとき、部分空間 $O$ の閉かつ離散な部分集合 $D\subseteq O$ で $\overline D=D\cup\partial O$ を満たすものが存在する。さらに、$D$ の各点は部分空間 $D\cup\partial O$ の孤立点であり、$D$ は $D\cup\partial O$ で稠密である。

## L-0299 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0188', 'L-0254'] 証明: ledger/proofs/L-0299.md
仮定: ['$O$ は $X$ の開集合、$p\\in\\operatorname{cl}O\\setminus O$。', '(1) では $X$ は正則空間で $p\\in A_H(\\operatorname{cl}O)$。', '(2) では $X$ は $M_3$ 空間で $O\\subseteq A_H(X)$。']
【定義】部分集合族が CP とは、任意の部分族 $\mathcal S$ で $\operatorname{cl}\bigcup\mathcal S=\bigcup_{S\in\mathcal S}\operatorname{cl}S$ となることをいう。$A_H(\cdot)$ は `[L-0188]` の定義とする。開集合 $O$ と点 $p\in\operatorname{cl}O\setminus O$ について「$(O,p)$ で (P) が成り立つ」とは、閉集合からなる CP 族 $\mathcal B$ で、$p$ の任意の開近傍 $U$ に対し $p\in B\subseteq U$ となる $B\in\mathcal B$ があり、全ての $B\in\mathcal B$ が $B=\operatorname{cl}(B\cap O)$ を満たすものが存在することをいう。$Z:=\operatorname{cl}O$（部分空間）とする。【主張】(1) $X$ が正則空間で $p\in A_H(Z)$ ならば、$(O,p)$ で (P) が成り立つ。(2) $X$ が $M_3$ 空間（`SPEC.md` §2.6）で $O\subseteq A_H(X)$ ならば、$(O,p)$ で (P) が成り立つことと $p\in A_H(Z)$ は同値である。また、このとき $(O,p)$ の (P) から $p\in A_H(X)$ が従う。

## L-0298 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0188', 'L-0281', 'L-0295', 'L-0297'] 証明: ledger/proofs/L-0298.md
仮定: ['仮定のない同値である。']
【定義】部分集合族が CP とは、任意の部分族 $\mathcal S$ で $\operatorname{cl}\bigcup\mathcal S=\bigcup_{S\in\mathcal S}\operatorname{cl}S$ となることをいう。$A_H(X)$ は `[L-0188]` の定義、$K_H(X):=X\setminus A_H(X)$ とする。位相空間 $X$ が性質 (P) を持つとは、全ての開集合 $O$ と全ての点 $p\in\operatorname{cl}O\setminus O$ に対し、閉集合からなる CP 族 $\mathcal B$ で、$p$ の任意の開近傍 $U$ に対し $p\in B\subseteq U$ となる $B\in\mathcal B$ があり、全ての $B\in\mathcal B$ が $B=\operatorname{cl}(B\cap O)$ を満たすものが存在することをいう。位相空間は `Type 0` のものとする。【主張】次の (a)、(b) は同値である。(a) (P) を持つ全ての $M_3$ 空間は $M_1$ 空間である。(b) (P) を持つ空でない全ての $M_3$ 空間 $Y$ で $\operatorname{int}A_H(Y)\neq\emptyset$。さらに、(a) の反例が存在するならば、(P) を持ち $K_H(Y)$ が $Y$ で稠密な空でない $M_3$ 空間 $Y$ が存在する。（(a)、(b) のどちらが成り立つかは主張しない。）

## L-0254 [非形式検証済み/未着手] deps=['L-0002', 'L-0007', 'L-0024', 'L-0035', 'L-0050', 'L-0182', 'L-0184'] 証明: ledger/proofs/L-0254.md
仮定: ['$(X, \\tau)$ は任意の $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X = \\emptyset$ を許す）である。', '$D \\subseteq A_H(X)$ は任意の部分集合（(2) ではさらに $X$ で稠密）である。']
以下 $\mathbb{N} := \{0, 1, 2, \dots\}$ とし、単一 CP 族・$A_H(X), K_H(X), C_{\mathrm{CP}}(X), E_{\neg\mathrm{CP}}(X)$ は `[L-0184]` の通りに定める。$(X, \tau)$ を任意の $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X = \emptyset$ を許す）、$D \subseteq A_H(X)$ を任意の部分集合（$D = \emptyset$ 許容）、$p \in X$ を任意の点とする。このとき次が成り立つ：(1)（$D$-痕跡 CP 復元定理）閉集合からなる単一 CP 族 $\mathcal{T} \subseteq \mathcal{P}(X)$ が存在して、(i) 全 $T \in \mathcal{T}$ で $T = \operatorname{cl}_X(T \cap D)$、(ii) 全 $T \in \mathcal{T}$ で $p \in T$、(iii) 任意の $O \in \tau$（$p \in O$）に対しある $T \in \mathcal{T}$ で $T \subseteq O$ を満たすならば、$p \in A_H(X)$ である。さらに (ii') 全 $T \in \mathcal{T}$ で $p \in \operatorname{int}_X(T)$ を満たすならば、$p \in C_{\mathrm{CP}}(X)$ である。(2)（稠密 $D \subseteq A_H(X)$ 下の完全特徴付け）さらに $D \subseteq A_H(X)$ が $X$ で稠密（$\operatorname{cl}_X(D) = X$）ならば、任意の $p \in X$ に対し：(2a) $p \in A_H(X) \iff$ 部分集合族 $\mathcal{A} \subseteq \mathcal{P}(X)$ が存在して (a1) 全 $A \in \mathcal{A}$ で $p \in \operatorname{cl}_X(A \cap D)$、(a2) 任意 $O \in \tau$（$p \in O$）に対しある $A \in \mathcal{A}$ で $A \subseteq O$、(a3) $\{\operatorname{cl}_X(A \cap D) : A \in \mathcal{A}\}$ が $X$ の単一 CP 閉族である；(2b) $p \in C_{\mathrm{CP}}(X) \iff$ (a2)(a3) および (a1') 全 $A \in \mathcal{A}$ で $p \in \operatorname{int}_X(\operatorname{cl}_X(A \cap D))$ を満たす部分集合族 $\mathcal{A} \subseteq \mathcal{P}(X)$ が存在する；(2c) 任意の $p \in E_{\neg\mathrm{CP}}(X)$ に対し、$X$ における $p$ のいかなる閉近傍基 $\mathcal{B}_p$（単一 CP 不問）をとっても、閉集合族 $\{\operatorname{cl}_X(B \cap D) : B \in \mathcal{B}_p\}$ は $X$ の単一 CP 族ではない（とくに $p$ は正則閉単一 CP 閉近傍基を持たない）。(3)（`[L-0183]` の回収）閉集合 $K \subseteq X$ と点 $p \in X$ が $K \setminus \{p\} \subseteq A_H(X)$ かつ $p \in \operatorname{cl}_X(K \setminus \{p\})$ を満たすならば $p \in A_H(X)$ であり、さらに $p \in \operatorname{int}_X(K)$ ならば $p \in C_{\mathrm{CP}}(X)$ である。

## L-0286 [非形式検証済み/形式検証済み] deps=['L-0007', 'L-0188', 'L-0279'] 証明: ledger/proofs/L-0286.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）、$p\\in X$ である。', '(ii) では、$\\mathcal L$ の全ての元 $L$ が $p\\in\\operatorname{cl}L$ を満たす。']
$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）、$p\in X$ とし、$A_H(X)$ は `[L-0188]` の定義による。次の 2 条件は同値である。
(i) $p\in A_H(X)$。すなわち、開集合からなる単一の CP 族 $\mathcal W$ で、全ての $W\in\mathcal W$ が $p\in\operatorname{cl}W$ を満たし、$p$ の任意の開近傍がある $W\in\mathcal W$ を含むものが存在する。
(ii) 開集合の族 $\mathcal L=\bigcup_{n\in\mathbb N}\mathcal L_n$（各 $\mathcal L_n$ は単一の CP 族。空族を許す）で、全ての $L\in\mathcal L$ が $p\in\operatorname{cl}L$ を満たし、$p$ の任意の開近傍がある $L\in\mathcal L$ を含むものが存在する。
（(ii) から条件 $p\in\operatorname{cl}L$ を外してよいとは主張しない。）

## L-0270 [非形式検証済み/形式検証済み] deps=['L-0007', 'L-0013', 'L-0037', 'L-0129', 'L-0146'] 証明: ledger/proofs/L-0270.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）、$F\\subseteq X$ は任意の閉集合である。$F$ の疎閉性、コンパクト性、開基についての条件は仮定しない。', '(2) では $\\mathcal U$ は $(F,\\tau_F)$ の開集合の CP 族である。']
位相空間の部分集合族が CP（単一の閉包保存族）とは、任意の部分族 $\mathcal S$ で $\operatorname{cl}(\bigcup\mathcal S)=\bigcup_{A\in\mathcal S}\operatorname{cl}(A)$ となることをいう。$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）、$F\subseteq X$ を閉集合（$F=\emptyset$、$F=X$、$X=\emptyset$ を許す）とし、$V:=X\setminus F$、$\tau_F$ を $F$ の部分空間位相とする。
(1)（推移的開近傍割当）写像 $W:V\to\tau$ が存在して次を満たす。(1a) 全ての $z\in V$ で $z\in W(z)\subseteq V$。(1b) 全ての $z,z'\in V$ で、$z'\in W(z)$ ならば $W(z')\subseteq W(z)$。(1c) 全ての $x\in F$ と、$x\in G$ を満たす全ての $G\in\tau$ に対し、$x\notin\operatorname{cl}_X\bigl(\bigcup_{z\in V\setminus G}W(z)\bigr)$。
(2)（閉 CP 族への拡張）$\mathcal U\subseteq\tau_F$ を $(F,\tau_F)$ における CP 族とし、$\Lambda(\mathcal U):=\{(U,N)\in\mathcal U\times\tau:\operatorname{cl}_F(U)\subseteq N\}$ とおく。このとき $X$ の閉集合の族 $\{Q(U,N):(U,N)\in\Lambda(\mathcal U)\}$ が存在して、$X$ で CP であり、全ての $(U,N)\in\Lambda(\mathcal U)$ で $Q(U,N)\cap F=\operatorname{cl}_F(U)$、$Q(U,N)\subseteq N$、$U\subseteq\operatorname{int}_X(Q(U,N))$ を満たす。
(3) とくに、$F$ は $X$ で 1-CP 閉近傍基を持つ。すなわち、閉集合の CP 族 $\mathcal C$ で、全ての $C\in\mathcal C$ で $F\subseteq\operatorname{int}_X(C)$ であり、任意の開集合 $N\supseteq F$ に対しある $C\in\mathcal C$ で $C\subseteq N$ となるものが存在する。

## L-0146 [非形式検証済み/形式検証済み] deps=['L-0002', 'L-0007', 'L-0025', 'L-0034', 'L-0107', 'L-0129'] 証明: ledger/proofs/L-0146.md
仮定: ['`(X, τ)` は任意の `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）である。']
任意の `M₃` 空間 `(X, τ)`（`SPEC.md` §2.6 / `Proj.IsM3`）は `M₂` 空間（`SPEC.md` §2.5：`T₃` 空間（`T₁` かつ正則）であり、`σ`-閉包保存（`σ`-CP）準基を持つ位相空間）である。したがって `(X, τ)` は、`[L-0129]`(1) の条件 (i)(ii) を満たす減少推移的開近傍割当列 `{V_n}_{n ∈ ℕ}`、および `[L-0107]`(1) による閉集合からなる `σ`-CP 準基 `𝒬 = ⋃_{n ∈ ℕ} 𝒬_n` を持つ。

## L-0139 [非形式検証済み/未着手] deps=['L-0002', 'L-0007', 'L-0033', 'L-0035', 'L-0053', 'L-0105', 'L-0107', 'L-0126', 'L-0127', 'L-0129'] 証明: ledger/proofs/L-0139.md
仮定: ['(1) では `(X, τ)` は `M₂` 空間、(2) では `(Z, τ_Z)` は `M₂` 空間かつ `F ⊆ Z` は `Z ∖ F` の全点が `Z` で孤立点となる閉集合である。']
1. （`M₂` 空間における非コンパクト閉集合の余コンパクト一様分離と正則閉 `σ`-CP 準基十分条件）：`(X, τ)` を `M₂` 空間（`SPEC.md` §2.5）とし、`[L-0129]`(1) による減少推移的開近傍割当列を `{V_n}_{n ∈ ℕ}` とする。
   - (a) 閉集合 `M ⊆ X`（非コンパクトを許す）が余コンパクト一様分離条件「`∀ K ⊆ X ∖ M`（閉）, `∃ C ⊆ M`（コンパクト）, `∃ n₀ ∈ ℕ`, `(M ∖ C) ∩ cl_X(⋃_{z ∈ K} (V_{n₀}(z) ∖ M)) = ∅`」を満たすならば、`W_n(z) := V_n(z) ∩ (X ∖ M)`（`z ∈ X ∖ M`）は `[L-0105]`(B) の推移的開近傍割当列をなし、したがって `M` は `X` で `σ`-CP 閉近傍基を持つ。
   - (b) 非コンパクト疎閉境界を持ち得る任意の `M₂` 空間 `(X, τ)` について、次の 2 条件は同値である：(i) `(X, τ)` は `M₁` 空間（`Proj.IsM1`；同値に `[L-0127]`(2) より正則閉集合からなる `σ`-CP 準基を持つ）である；(ii) ある閉集合からなる `σ`-CP 準基 `𝒬 = ⋃_{n ∈ ℕ} 𝒬_n` と各 `n ∈ ℕ` に対する CP 開集合族 `𝒪_n ⊆ τ` が存在して、`∀ n ∈ ℕ, ∀ Q ∈ 𝒬_n, ∀ O ∈ τ, (Q ⊆ O ⇒ ∃ U ∈ 𝒪_n, int(Q) ⊆ U ⊆ O)` が成り立つ。さらに、`[L-0127]`(1) と `[L-0035]` により存在するある `σ`-離散閉ネットワーク `𝒩 = ⋃_{r ∈ ℕ} 𝒩_r` のすべての元 `N ∈ 𝒩` の疎閉境界 `Bd(N)` が `σ`-CP 開外開基を持つならば、(i), (ii) が成り立つ。
2. （孤立点補空間 `M₂`／`M₁` 空間の疎閉部分空間上での境界保存 `σ`-CP 開基の 4 条件同値還元）：`(Z, τ_Z)` を `M₂` 空間とし、`F ⊆ Z` を閉部分集合であって補空間 `Z ∖ F` のすべての点が `Z` の孤立点であるものとする（`F` は非コンパクト・疎閉を許す）。このとき ZFC において次の 4 条件は互いに同値である：
   - (i) `(F, τ_F)` は `M₁` 空間である；
   - (ii) `(Z, τ_Z)` は `M₁` 空間であり、かつすべての元 `C ∈ 𝒞` について `[L-0027]` の境界保存条件 `cl_Z(C) ∩ F ⊆ cl_F(C ∩ F)` を満たす `σ`-CP 開基 `𝒞` を持つ；
   - (iii) `(F, τ_F)` は正則閉集合（`W = cl_F(int_F(W))`）からなる `σ`-CP 準基を持つ；
   - (iv) `(Z, τ_Z)` において開集合族列 `{𝒪_n}_{n ∈ ℕ}`（各 `𝒪_n ⊆ τ_Z`）が存在して、(a) 各 `𝒪_n` は `Z` で CP であり、(b) すべての `O ∈ ⋃_{n ∈ ℕ} 𝒪_n` で境界保存条件 `cl_Z(O) ∩ F ⊆ cl_F(O ∩ F)` を満たし、(c) 任意の `x ∈ F` と `U ∈ τ_Z`（`x ∈ U`）に対しある `n ∈ ℕ` と `O ∈ 𝒪_n` が存在して `x ∈ O ⊆ U` を満たす。

## L-0155 [非形式検証済み/未着手] deps=['L-0002', 'L-0004', 'L-0005', 'L-0007', 'L-0013', 'L-0022', 'L-0024', 'L-0035', 'L-0053', 'L-0073', 'L-0077', 'L-0127', 'L-0129', 'L-0139', 'L-0146'] 証明: ledger/proofs/L-0155.md
仮定: ['(1) では `Proj.IsM3(X)`、`M ⊆ X` は疎閉集合、`cl_X(E_{¬CP} ∖ M) ∩ M = ∅`、`M` は `σ`-CP（resp. `1`-CP）閉近傍基を持つ。', '(2) では `(X, τ)` は正規 `T₁` 空間（後半は `Proj.IsM3(X)`）、`M ⊆ X` は閉集合である。', '(3) では `(X, τ)` は `M₂` 空間（または `Proj.IsM3(X)`）である。']
1. （非 CP 点閉離条件の下での疎閉境界における `σ`-CP / `1`-CP 閉近傍基から開外開基への変換）：`(X, τ)` を `M₃` 空間（`Proj.IsM3(X)`）、`M ⊆ X` を疎閉集合（閉集合かつ `int_X(M) = ∅`）とし、`E_{¬CP} := {p ∈ X : p は X において CP 開近傍基を持たない}` とおく。もし `cl_X(E_{¬CP} ∖ M) ∩ M = ∅`（とくに `E_{¬CP} ⊆ M` の場合、および `E_{¬CP}` が `X` で閉離散集合や有限集合の場合を含む）であり、かつ `M` が `X` において `σ`-CP 閉近傍基（resp. `1`-CP 閉近傍基）を持つならば、`M` は `X` において `σ`-CP 開外開基（resp. `1`-CP 開外開基）を持つ。
2. （局所孤立補空間条件による `1`-CP clopen 外開基の無条件構成）：`(X, τ)` を正規 `T₁` 空間（とくに `[L-0013]` より任意の `M₃` 空間）、`M ⊆ X` を閉集合とする。もし `M` を含む開集合 `U₀ ∈ τ` が存在して `U₀ ∖ M` のすべての点が `X` の孤立点である（同値に、非孤立点集合 `X' := {x ∈ X : {x} ∉ τ}` に対し `cl_X(X' ∖ M) ∩ M = ∅`）ならば、`M` はすべての元が clopen 集合である `1`-CP 開外開基を持つ。とくに、非孤立点集合 `X'` が閉離散部分空間である任意の `M₃` 空間 `(X, τ)`（非可算・非第一可算点を許す）においては、すべての点 `p ∈ X` が clopen 集合からなる `1`-CP 開近傍基を持ち、したがって `[L-0022]`(2)(3) より `Proj.IsM1(X)` である。
3. （非第一可算点を許容する `M₂`・`M₃` 空間の `M₁` 新十分条件）：`(X, τ)` を `M₂` 空間（`[L-0146]` より任意の `M₃` 空間）とする。もし `[L-0127]`(1) と `[L-0035]` により存在するある `σ`-離散閉ネットワーク `𝒩` のすべての元 `N ∈ 𝒩` について、疎閉境界 `M := Bd(N) = N ∖ int_X(N)` が `cl_X(E_{¬CP} ∖ M) ∩ M = ∅` を満たし、かつ `M` がコンパクトであるかまたは `[L-0139]`(1)(a) の余コンパクト一様分離条件を満たすならば、`(X, τ)` は `Proj.IsM1(X)` である。とくに `E_{¬CP}` が `X` の閉離散部分空間（有限集合・高々 1 点集合を含む）であり、ある `σ`-離散閉ネットワーク `𝒩` の全元 `N ∈ 𝒩` の境界 `Bd(N)` がコンパクトまたは `[L-0139]`(1)(a) を満たすならば、`Proj.IsM1(X)` である。

## L-0164 [非形式検証済み/未着手] deps=['L-0002', 'L-0004', 'L-0005', 'L-0007', 'L-0013', 'L-0021', 'L-0024', 'L-0026', 'L-0033', 'L-0035', 'L-0039', 'L-0053', 'L-0054', 'L-0073', 'L-0077', 'L-0100', 'L-0110', 'L-0129', 'L-0139', 'L-0143', 'L-0146', 'L-0155'] 証明: ledger/proofs/L-0164.md
仮定: ['`(X, τ)` は `Proj.IsM3(X)` を満たす（`X = ∅` を含む）。', '(1), (2), (3b) はそれぞれ上記の疎閉境界 `M`・ネットワーク `𝒩` に関する仮定を満たし、(3a) では `I` は任意の非可算離散空間である。']
`(X, τ)` を `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3(X)`）とし、`E_{¬CP} := {p ∈ X : p は X において CP 開近傍基を持たない}` とおく。
1. （局所高々可算コンパクト許容型・疎閉境界 `σ`-CP 開外開基変換定理）：`M ⊆ X` を疎閉集合（閉集合かつ `int_X(M) = ∅`）とし、`M` は `X` において `σ`-CP 閉近傍基を持つと仮定する（とくに `[L-0129]`(2)(a) および `[L-0146]` より `M` がコンパクトである場合は自動成立）。もし `M` を含む開集合 `U₀ ∈ τ` が存在して、閉集合 `K := cl_X((E_{¬CP} ∖ M) ∩ U₀)` が高々可算かつコンパクトであり（`cl_X(E_{¬CP} ∖ M) ∩ M = ∅` を仮定しない）、かつすべての `p ∈ K` が `X` において `σ`-CP 開近傍基を持つならば、`M` は `X` において `σ`-CP 開外開基を持つ。
2. （疎境界密度許容型・疎閉境界 `σ`-CP / `1`-CP 開外開基変換定理）：`M ⊆ X` を疎閉集合とし、`F_bad := cl_X(E_{¬CP} ∖ M)` が `X` で疎閉（`int_X(F_bad) = ∅`；したがって開集合 `Y := X ∖ (M ∪ F_bad)` は `X` で稠密）であるとする（`cl_X(E_{¬CP} ∖ M) ∩ M = ∅` を仮定しない）。もし `M` が `X` において `σ`-CP（resp. `1`-CP）閉近傍基 `ℬ = ⋃_{m ∈ ℕ} ℬ_m` であってすべての `B ∈ ℬ` につき `B ∩ (F_bad ∖ M) ⊆ cl_X(B ∩ Y)` を満たすものを持つならば、`M` は `X` において `σ`-CP（resp. `1`-CP）開外開基を持つ。
3. （非 `k_ω`・非可算 `σ`-離散閉特異点具体例および境界変換接続）：
   - (3a) 任意の非可算離散空間 `I` に対し、`X := (I × S_ω) ⊔ ℙ`（`[L-0077]`(3) の sequential fan `S_ω`、および `[L-0039]`・`[L-0110]`(a)・`[L-0100]` の `ℙ = ℕ^ℕ`）は非空・非 `k_ω` な `M₃` 空間であり、非可算離散閉部分集合 `E := I × {0}` の各点が clopen `σ`-CP 開近傍基を持ち `X ∖ E` が `M₁` 空間であるため、`[L-0143]`(3)・`[L-0024]`・`[L-0026]`(a)（および直和分解）により `Proj.IsM1(X)` を満たす。
   - (3b) `[L-0035]` によるある `σ`-離散閉ネットワーク `𝒩 = ⋃_{r ∈ ℕ} 𝒩_r` のすべての元 `N ∈ 𝒩` の疎閉境界 `M := Bd_X(N)` が `[L-0155]`(1)・(2) または上記 (1) または (2) の条件を満たす（とくに全 `M` がコンパクトまたは `[L-0139]`(1)(a) を満たしかつ各 `M` 上で (1) または (2) を満たす）ならば、`Proj.IsM1(X)` である。

## X-0111 行き止まり
（方向の打ち切り。偽と示した主張ではない）性質 (P)（L-0293）と「A_H が稠密な M_3 空間は M_1」を、点ごとの CP 開近傍基の言い換えだけから攻める方向。3 ラウンド（R23-P3, R24-P4, R25-P2）続けて未決着。
反例/理由: なし（反例はない）

## X-0117 行き止まり
$Z$ を $M_1$ 空間、$F$ を疎閉集合で $Z\setminus F$ の全点が孤立点であるもの、$p\in F$、$\mathcal W$ を $p$ の $Z$ での単一 CP 開近傍基とする。このとき、各 $W\in\mathcal W$ を、跡を変えずに（$U_W\cap F=W\cap F$）、$\operatorname{cl}_Z(U_W)\cap F\subseteq\operatorname{cl}_F(U_W\cap F)$ を満たす開集合 $U_W$ に取り替え、$\{U_W:W\in\mathcal W\}$ を単一 CP にすることが常にできる。
反例/理由: 候補 L-0344 の $Z=(\mathbb R\times\{0\})\cup\{(q_j,1/(mj)):j,m\ge1\}\subseteq\mathbb R^2$（$q_1=1$）、$F=\mathbb R\times\{0\}$、$p=(0,0)$、$\mathcal W=\{N_k\}\cup\{W_k\}$。条件を満たすどの取り替え方でも、$\{U_{W_k}\}_{k\ge1}$ は単一 CP にならない。壊れる点は $(1,0)$ である。この例でも $p$ は $F$ で単一 CP 開近傍基を持ち、跡を変えて $\{N_k\}$ だけをとれば閉包の条件も成り立つ。したがって否定されるのは「与えられた基の跡を保ったまま直す」手順だけで、基を選び直す方法や、$Z$ の $M_1$ 性から $p\in C_{\mathrm{CP}}(F)$ が出るかどうかについては何も示していない。

## X-0118 行き止まり
$Z$、$F$、$p$ を[X-0117] の設定とし、$\mathcal V$ を $p$ の $Z$ での単一 CP 開近傍基とする。$p\in C_{\mathrm{CP}}(F)$ ならば、$\mathcal V$ から漏れている元（$\operatorname{cl}_Z(V)\cap F\not\subseteq\operatorname{cl}_F(V\cap F)$ となる $V$）を全て捨てても、残りの元は $p$ の近傍を細分する（したがって、与えられた $\mathcal V$ について、この細分性は $p\in C_{\mathrm{CP}}(F)$ と同値である）。
反例/理由: [X-0117] の $Z,F,p$ で、$x_k:=5/(8k)=q_{j_k}$、$N_k:=\{z\in Z:|z-p|<1/(2k)\}$、$A_k:=\{(x_k,1/(mj_k)):m\ge k\}$、$V_k:=N_k\cup A_k$（$k\ge1$）とする。$\{V_k\}$ は $p$ の単一 CP 開近傍基だが、全ての元が $(x_k,0)$ で漏れているので、漏れた元を捨てると空族になる。一方 $F\cong\mathbb R$ なので $p\in C_{\mathrm{CP}}(F)$ である。逆に、残った元が近傍を細分すれば $p\in C_{\mathrm{CP}}(F)$ となる向きは成り立つ。基を自由に選び直してよい形の同値（候補 L-0343）も否定されない。

