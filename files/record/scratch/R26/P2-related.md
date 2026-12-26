## L-0285 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0188', 'L-0271', 'L-0277', 'L-0281'] 証明: ledger/proofs/L-0285.md
仮定: ['(1)(2) では $(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\\emptyset$ を許す）である。', '(1) では $s\\in K_H(X)$ である。', '(3) は仮定のない同値である。']
空間 $Z$ に対し、$A_H(Z)$ と $K_H(Z)=Z\setminus A_H(Z)$ は `[L-0188]` の定義による。部分集合には部分空間位相を入れる。$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とする。
(1) 各 $s\in K_H(X)$ に対し、$X$ の閉集合 $C$ で、$s\in C\subseteq K_H(X)$ かつ $A_H(C)=\emptyset$ となるものが存在する（$A_H(C)$ は部分空間 $C$ についてとる。$C$ は `[L-0005]` より空でない $M_3$ 空間である）。
(2) この $X$ について、次の 2 条件は同値である。(a) $X$ の全ての閉部分空間が $M_1$ 空間（`Proj.IsM1`）である。(b) $X$ の空でない全ての閉部分空間 $C$ で $A_H(C)\neq\emptyset$。
(3) 次の 2 命題は同値である（位相空間は `SPEC.md` §10 の通り `Type 0` に固定する）。(a) 全ての $M_3$ 空間は $M_1$ 空間である（`SPEC.md` §1 の肯定命題）。(b) 空でない全ての $M_3$ 空間 $Y$ で $A_H(Y)\neq\emptyset$。
（(2) と (3) は同値を述べるだけで、(a)、(b) のどれが成り立つかは主張しない。$K_H(X)\neq\emptyset$ となる $M_3$ 空間や、$A_H(Y)=\emptyset$ となる空でない $M_3$ 空間 $Y$ が存在するかどうかも主張しない。）

## L-0281 [非形式検証済み/未着手] deps=['L-0006', 'L-0151', 'L-0178', 'L-0179', 'L-0184', 'L-0188', 'L-0192', 'L-0280'] 証明: ledger/proofs/L-0281.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\\emptyset$ を許す）である。']
$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とし、$A_H(X)$、$K_H(X)=X\setminus A_H(X)$、$C_{\mathrm{CP}}(X)$ は `[L-0188]`、述語 $I_X(\cdot)$ は `[L-0178]`、残余核 $R_X(X)=X\setminus\bigcup\{W\in\tau:I_X(W)\}$ は `[L-0179]` の定義による。このとき次が成り立つ。
(1) この $X$ について、次の 3 条件は互いに同値である：`Proj.IsM1(X)`（`SPEC.md` §2.4）；$C_{\mathrm{CP}}(X)=X$；$K_H(X)=\emptyset$。
(2) $R_X(X)=\operatorname{cl}_X(K_H(X))$。
（(1) は、与えられた $M_3$ 空間について 3 条件の真偽が一致することを述べるだけで、全ての $M_3$ 空間でこれらが成り立つかどうかは主張しない。$M_1$ 空間は `[L-0006]` より $M_3$ 空間なので、(1) から、$M_1$ 空間の全ての点は単一 CP 開近傍基を持つ。）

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

## L-0263 [非形式検証済み/未着手] deps=['L-0002', 'L-0007', 'L-0025', 'L-0129', 'L-0146'] 証明: ledger/proofs/L-0263.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）である。', '(2) では $Z\\subseteq X$ は閉集合で、$(Z,\\tau_Z)$ は距離化可能である（$Z=\\emptyset$ を許す）。']
$\mathbb N=\{0,1,2,\dots\}$ とする。位相空間 $X$ の添字付き部分集合族 $\{A_i\}_{i\in I}$ が CP（単一の閉包保存族）とは、すべての $J\subseteq I$ で $\operatorname{cl}\bigcup_{i\in J}A_i=\bigcup_{i\in J}\operatorname{cl}A_i$ となることをいう。$\operatorname{cl},\operatorname{int}$ は $X$ でとる。$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）とする。このとき次が成り立つ。
(1)（点型単調正規作用素）$x\in U\in\tau$ であるすべての対 $(x,U)$ に開集合 $\mu(x,U)$ を対応させる写像 $\mu$ が存在して、(i) $x\in\mu(x,U)\subseteq U$、(ii) $\mu(x,U)\cap\mu(y,V)\neq\emptyset$ ならば $x\in V$ または $y\in U$、を満たす。
(2)（閉距離化可能集合に沿う CP 膨張作用素）$Z\subseteq X$ を閉集合で、部分空間 $(Z,\tau_Z)$ が距離化可能なもの（$Z=\emptyset$ を許す）とする。$X$ の閉集合の対 $(D,F)$ すべてに集合 $M(D,F)\subseteq X$ を対応させる写像 $M$ が存在して、次を満たす。
(a) $M(D,F)\cap F=\emptyset$。
(b) $(D\cap Z)\setminus F\subseteq\operatorname{int}M(D,F)$。
(c) $\{(D_i,F_i)\}_{i\in I}$ が閉集合の対の任意の添字付き族で、$\{D_i\}_{i\in I}$ が CP ならば、$\{D_i\cup M(D_i,F_i)\}_{i\in I}$ は閉集合からなる CP 族である（$\{F_i\}$ には何も仮定しない）。
(d) $M(D,F)\cap Z\subseteq\operatorname{cl}\operatorname{int}M(D,F)$。

## L-0050 [非形式検証済み/未着手] deps=['L-0007', 'L-0013', 'L-0024', 'L-0035'] 証明: ledger/proofs/L-0050.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）である。', '$\\mathcal{B} \\subseteq \\mathcal{P}(X)$ は閉集合からなる閉包保存（CP）族である。']
$(X, \tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）とし、$\mathcal{B} \subseteq \mathcal{P}(X)$ を閉集合からなる閉包保存（CP）族とする（各 $B \in \mathcal{B}$ は閉集合であり、任意の $\mathcal{B}' \subseteq \mathcal{B}$ に対し $\overline{\bigcup \mathcal{B}'} = \bigcup_{B \in \mathcal{B}'} \overline{B} = \bigcup \mathcal{B}'$ が成り立つ）。このとき、閉集合族 $\mathcal{F}^* \subseteq \mathcal{P}(X)$ と写像 $V : \mathcal{F}^* \to \tau$ が存在して、次をすべて満たす：1. $\mathcal{F}^*$ は $X$ の $\sigma$-離散閉被覆である（すなわち $\mathcal{F}^* = \bigcup_{k \in \mathbb{N}} \mathcal{F}_k^*$ であり、各 $\mathcal{F}_k^*$ は離散閉族（各元が閉集合かつ任意の $z \in X$ に対し高々 1 個の元としか交わらない開近傍が存在）かつ $\bigcup \mathcal{F}^* = X$）。2. $\mathcal{V} := \{V(F) : F \in \mathcal{F}^*\}$ は $X$ の点有限かつ $\sigma$-離散な開被覆であり、すべての $F \in \mathcal{F}^*$ に対して $F \subseteq V(F)$（より強く、任意の $x \in X$ に対し $\{F \in \mathcal{F}^* : x \in V(F)\}$ は有限集合である）。3. すべての $F \in \mathcal{F}^*$ とすべての $B \in \mathcal{B}$ に対して、$F \cap B \neq \emptyset \implies F \subseteq B$ かつ $F \cap B = \emptyset \implies V(F) \cap B = \emptyset$。

## L-0186 [非形式検証済み/未着手] deps=['L-0002', 'L-0035', 'L-0050'] 証明: ledger/proofs/L-0186.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X = \\emptyset$ を許す）である。', '$\\mathcal{B} \\subseteq \\mathcal{P}(X)$ は閉集合からなる単一の閉包保存（CP）族である。', '$S \\subseteq X$ は任意の部分集合である。']
$(X, \tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X = \emptyset$ を許す）、$\mathcal{B} \subseteq \mathcal{P}(X)$ を閉集合からなる単一の閉包保存（CP）族（$\mathcal{B} = \emptyset$ および $X = \emptyset \land \mathcal{B} = \{\emptyset\}$ を許す）とし、$S \subseteq X$ を任意の部分集合とする。このとき、各 $D_k \subseteq X$（$k \in \mathbb{N}$）が $X$ で閉集合かつ離散部分空間であるような集合列 $\{D_k\}_{k \in \mathbb{N}}$ が存在して、$D := \bigcup_{k \in \mathbb{N}} D_k \subseteq S$ を満たし、かつすべての $B \in \mathcal{B}$ に対して $\operatorname{cl}_X(B \cap D) = \operatorname{cl}_X(B \cap S)$ が成り立つ。

## L-0254 [非形式検証済み/未着手] deps=['L-0002', 'L-0007', 'L-0024', 'L-0035', 'L-0050', 'L-0182', 'L-0184'] 証明: ledger/proofs/L-0254.md
仮定: ['$(X, \\tau)$ は任意の $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X = \\emptyset$ を許す）である。', '$D \\subseteq A_H(X)$ は任意の部分集合（(2) ではさらに $X$ で稠密）である。']
以下 $\mathbb{N} := \{0, 1, 2, \dots\}$ とし、単一 CP 族・$A_H(X), K_H(X), C_{\mathrm{CP}}(X), E_{\neg\mathrm{CP}}(X)$ は `[L-0184]` の通りに定める。$(X, \tau)$ を任意の $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X = \emptyset$ を許す）、$D \subseteq A_H(X)$ を任意の部分集合（$D = \emptyset$ 許容）、$p \in X$ を任意の点とする。このとき次が成り立つ：(1)（$D$-痕跡 CP 復元定理）閉集合からなる単一 CP 族 $\mathcal{T} \subseteq \mathcal{P}(X)$ が存在して、(i) 全 $T \in \mathcal{T}$ で $T = \operatorname{cl}_X(T \cap D)$、(ii) 全 $T \in \mathcal{T}$ で $p \in T$、(iii) 任意の $O \in \tau$（$p \in O$）に対しある $T \in \mathcal{T}$ で $T \subseteq O$ を満たすならば、$p \in A_H(X)$ である。さらに (ii') 全 $T \in \mathcal{T}$ で $p \in \operatorname{int}_X(T)$ を満たすならば、$p \in C_{\mathrm{CP}}(X)$ である。(2)（稠密 $D \subseteq A_H(X)$ 下の完全特徴付け）さらに $D \subseteq A_H(X)$ が $X$ で稠密（$\operatorname{cl}_X(D) = X$）ならば、任意の $p \in X$ に対し：(2a) $p \in A_H(X) \iff$ 部分集合族 $\mathcal{A} \subseteq \mathcal{P}(X)$ が存在して (a1) 全 $A \in \mathcal{A}$ で $p \in \operatorname{cl}_X(A \cap D)$、(a2) 任意 $O \in \tau$（$p \in O$）に対しある $A \in \mathcal{A}$ で $A \subseteq O$、(a3) $\{\operatorname{cl}_X(A \cap D) : A \in \mathcal{A}\}$ が $X$ の単一 CP 閉族である；(2b) $p \in C_{\mathrm{CP}}(X) \iff$ (a2)(a3) および (a1') 全 $A \in \mathcal{A}$ で $p \in \operatorname{int}_X(\operatorname{cl}_X(A \cap D))$ を満たす部分集合族 $\mathcal{A} \subseteq \mathcal{P}(X)$ が存在する；(2c) 任意の $p \in E_{\neg\mathrm{CP}}(X)$ に対し、$X$ における $p$ のいかなる閉近傍基 $\mathcal{B}_p$（単一 CP 不問）をとっても、閉集合族 $\{\operatorname{cl}_X(B \cap D) : B \in \mathcal{B}_p\}$ は $X$ の単一 CP 族ではない（とくに $p$ は正則閉単一 CP 閉近傍基を持たない）。(3)（`[L-0183]` の回収）閉集合 $K \subseteq X$ と点 $p \in X$ が $K \setminus \{p\} \subseteq A_H(X)$ かつ $p \in \operatorname{cl}_X(K \setminus \{p\})$ を満たすならば $p \in A_H(X)$ であり、さらに $p \in \operatorname{int}_X(K)$ ならば $p \in C_{\mathrm{CP}}(X)$ である。

## L-0277 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0050', 'L-0182', 'L-0188', 'L-0254'] 証明: ledger/proofs/L-0277.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）である。', '(1) では $A\\subseteq X$、$s\\in\\operatorname{cl}A\\setminus A$（したがって $A\\neq\\emptyset$）である。', '(2) では $s\\in K_H(X)\\cap\\operatorname{cl}A_H(X)$ である。']
空間 $Z$ に対し、$A_H(Z)$ と $K_H(Z)=Z\setminus A_H(Z)$ は `[L-0188]` の定義による。$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）とし、部分集合には部分空間位相を入れる。$\operatorname{cl}$ は $X$ でとる。
(1)（間引き）$A\subseteq X$、$s\in\operatorname{cl}A\setminus A$ とする。このとき、集合 $D\subseteq A$ と開集合 $G\in\tau$ で $A\subseteq G$ となるものが存在し、$H:=\operatorname{cl}D$ とおくと次が成り立つ。(a) $s\in H$。(b) $H\cap G=D$。(c) 部分空間 $H$ の孤立点の集合はちょうど $D$ で、$D$ は $H$ で稠密である。(d) $H\setminus D=H\setminus G$ は $X$ の閉集合で、$s$ を含み、$A$ と交わらない。
(2)（条件 (D) の閉部分空間）$s\in K_H(X)\cap\operatorname{cl}A_H(X)$ とする。このとき $X$ の閉集合 $H$ で $s\in H$ となるものが存在し、部分空間 $H$ は空でない $M_3$ 空間（`Proj.IsM3(H)`）で、$H$ の孤立点の集合を $I$ とすると、$I=H\cap A_H(X)$ は $H$ で稠密であり、$A_H(H)=I$、$K_H(H)=H\setminus I=H\cap K_H(X)\ni s$ が成り立つ。$H\setminus I$ は $X$ の閉集合である。
（(2) の仮定を満たす $X$ と $s$ が存在するかどうかは主張しない。）

## L-0330 [非形式検証済み/未着手] deps=[] 証明: ledger/proofs/L-0330.md
仮定: ['X は M_3 空間、S はその層化写像', 'M は H(θ) の初等部分モデルで X, τ, S を元に持つ']
$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6：$T_1$ で層化写像 $S$ を持つ）とし、$\theta$ を十分大きい正則基数、$M\prec H(\theta)$ を $X,\tau,S\in M$ である初等部分モデルとする。$X_M$ を、台集合が $X\cap M$、開基が $\{U\cap M:U\in\tau\cap M\}$ である位相空間とする（この族は開基をなす。位相は部分空間位相より粗いことがある）。このとき $X_M$ は $M_3$ 空間で、重みは $|M|$ 以下である。とくに $M$ が可算ならば、$X_M$ は可算な $M_3$ 空間である。

## L-0331 [非形式検証済み/未着手] deps=['L-0013', 'L-0188', 'L-0330'] 証明: ledger/proofs/L-0331.md
仮定: ['M は H(θ) の初等部分モデルで X, τ を元に持つ', '(3) では X は M_3 かつ M_1 で、層化写像 S が M の元']
$(X,\tau)$ を位相空間、$\theta$ を十分大きい正則基数、$M\prec H(\theta)$ を $X,\tau\in M$ である初等部分モデルとする。$X_M$ を、台集合が $X\cap M$、開基が $\{U\cap M:U\in\tau\cap M\}$ である位相空間とし、その閉包を $\mathrm{cl}_M$ と書く。CP（閉包保存）とは、任意の部分族の和の閉包が各元の閉包の和に等しいことをいう。$A_H(\cdot)$ は [L-0188] の定義とする。
(1) $A\subseteq X$、$A\in M$ ならば $\mathrm{cl}_M(A\cap M)=\mathrm{cl}_X(A)\cap M$。
(2) $\mathcal A\in M$ が $X$ の CP 族ならば、$\{A\cap M:A\in\mathcal A\cap M\}$ は $X_M$ の CP 族である。
(3) $X$ が $M_3$ 空間で層化写像 $S$ を $M$ の元にとれ、$X$ が $M_1$ 空間ならば、$X_M$ は $M_1$ 空間である。
(4) $p\in A_H(X)\cap M$ ならば $p\in A_H(X_M)$。
（$X_M$ の $M_1$ 性から $X$ の $M_1$ 性が出るという逆向きは主張しない。）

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

## X-0110 行き止まり
$M_3$ 空間 $X$ と可算な初等部分モデル $M$（$X,\tau,S\in M$）で、$X_M$ が $M_1$ でないものがある（非 $M_1$ 性は可算モデルの空間 $X_M$ に反映する）。
反例/理由: 存在しない。$X_M$ は可算な $M_3$ 空間（候補 L-0330）なので、[L-0021] より常に $M_1$ である。$X$ が $M_1$ かどうかによらない。閉部分空間 $\mathrm{cl}_X(X\cap M)$ の形については何も示していない。

