## L-0069 [非形式検証済み/未着手] deps=[] 証明: ledger/proofs/L-0069.md
仮定: ['$I$ は高々可算集合であり、各 $k \\in I$ に対して $Y_k$ は $\\mu$-空間である。']
位相空間 $Y$ が **$\mu$-空間** であるとは、ある高々可算集合 $J$（空・有限・可算無限を含む）とパラコンパクト $F_\sigma$-距離化可能空間族 $\{W_j\}_{j \in J}$ が存在して $Y$ が積空間 $\prod_{j \in J} W_j$ へ位相埋め込み可能であることをいう。このとき、$I$ を任意の高々可算集合（空・有限・可算無限を含む）とし、各 $k \in I$ に対して $Y_k$ が $\mu$-空間であるならば、積空間 $Y := \prod_{k \in I} Y_k$ も $\mu$-空間である。

## L-0070 [非形式検証済み/未着手] deps=['L-0006', 'L-0039', 'L-0055', 'L-0066', 'L-0068', 'L-0069'] 証明: ledger/proofs/L-0070.md
仮定: ['$2^\\omega = \\{0, 1\\}^{\\mathbb{N}}$ は離散位相の積位相とこれを誘導する `[L-0055]` の超距離 $d$ を備え、$Z_{2^\\omega} = C_{\\mathcal{I}_{\\mathrm{ctbl}}}(2^\\omega, 2^\\omega)$ は基本近傍系 $\\{B_d(g; K, \\varepsilon)\\}$ による位相を備える。']
$\mathbb{N} := \{0, 1, 2, \dots\}$ とし、`[L-0055]` の $\Sigma = \{0, 1\}$ 上で $2^\omega := \{0, 1\}^{\mathbb{N}}$ の積位相を誘導する超距離 $d$ を固定し、$\mathcal{I}_{\mathrm{ctbl}}(2^\omega) := \{K \in \mathcal{K}(2^\omega) : K\text{ は高々可算}\}$ とおく。$Z_{2^\omega} := C_{\mathcal{I}_{\mathrm{ctbl}}}(2^\omega, 2^\omega)$ を連続写像全体 $C(2^\omega, 2^\omega)$ に基本近傍系 $B_d(g; K, \varepsilon) := \{h \in C(2^\omega, 2^\omega) : \forall x \in K,\ d(g(x), h(x)) < \varepsilon\}$（$K \in \mathcal{I}_{\mathrm{ctbl}}(2^\omega),\ \varepsilon > 0$）によって定まる $2^\omega$ 値 $\mathcal{I}_{\mathrm{ctbl}}$-一様収束位相を備えた位相空間とする。また $Z_2 := C_{\mathcal{I}_{\mathrm{ctbl}}}(2^\omega, \{0, 1\})$（`[L-0066]`）とおき、空間が $M_0$ 空間であるとは clopen $\sigma$-閉包保存開基を持つ $T_3$ 空間であること、$\mu$-空間であるとは高々可算個のパラコンパクト $F_\sigma$-距離化可能空間の積空間へ位相埋め込み可能であることとする。このとき：\n1. $\{B_d(g; K, \varepsilon) : K \in \mathcal{I}_{\mathrm{ctbl}}(2^\omega),\ \varepsilon > 0\}$ は $C(2^\omega, 2^\omega)$ 上の位相の基本近傍系公理を満たし、射影写像 $\Theta : Z_{2^\omega} \to \prod_{n \in \mathbb{N}} Z_2$（$g \mapsto (\pi_n \circ g)_{n \in \mathbb{N}}$、ここに $\pi_n : 2^\omega \to \{0, 1\}$ は第 $n$ 座標射影）は位相同型写像である。\n2. $Z_{2^\omega}$ は $M_0$ 空間であり、したがって `Proj.IsM1(Z_{2^\omega})` かつ `Proj.IsM3(Z_{2^\omega})` である。\n3. $Z_{2^\omega}$ は $\mu$-空間である。

## L-0265 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0179', 'L-0181', 'L-0184', 'L-0188', 'L-0189', 'L-0243', 'L-0246', 'L-0252', 'L-0263', 'L-0264'] 証明: ledger/proofs/L-0265.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\\emptyset$ を許す）である。', '(1) では $W\\in\\tau$、$W\\cap K_{\\mathrm{cl}}\\neq\\emptyset$。(2) では $A_H(X)=\\emptyset$。(3) では `¬Proj.IsM1(X)`。(4) では $K_{\\mathrm{cl}}\\neq\\emptyset$。']
位相空間が **$F_\sigma$-距離化可能**とは、その空間の閉集合の可算和 $\bigcup_{k\in\mathbb N}Y_k$ として表され、各 $Y_k$ が部分空間位相で距離化可能であることをいう（$Y_k=\emptyset$ を許す）。空間 $Z$ に対し、$A_H(Z)$、$K_H(Z)=Z\setminus A_H(Z)$、$C_{\mathrm{CP}}(Z)$ は `[L-0188]` の定義、残余核 $R_Z(Z)$ は `[L-0179]`（`[L-0189]`）の定義による。$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とし、$K_{\mathrm{cl}}:=\operatorname{cl}_X(K_H(X))$ とおく。
(1) $W\in\tau$ が $W\cap K_{\mathrm{cl}}\neq\emptyset$ を満たすならば、部分空間 $W\cap K_{\mathrm{cl}}$ は $F_\sigma$-距離化可能でない。
(2) $A_H(X)=\emptyset$ ならば、$X$ の空でない開部分空間はどれも $F_\sigma$-距離化可能でない。
(3) $X$ が $M_1$ 空間でないならば、$R_X(X)\neq\emptyset$ であり、$R_X(X)$ の任意の点の任意の開近傍 $W$ に対し、$W\cap K_{\mathrm{cl}}$ は $F_\sigma$-距離化可能でない。
(4) $K_{\mathrm{cl}}\neq\emptyset$ ならば、$F:=K_{\mathrm{cl}}$ に対して `[L-0243]` の条件 (1)–(3) を満たす族 $\{K_{k,\alpha}:k\in\mathbb N,\ \alpha\in I_k\}$ は存在しない。したがって、`[L-0246]`(1) の仮定と `[L-0252]`(2) の仮定を満たす空間は存在しない。

## L-0264 [非形式検証済み/未着手] deps=['L-0002', 'L-0053', 'L-0151', 'L-0182', 'L-0263'] 証明: ledger/proofs/L-0264.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\\emptyset$ を許す）である。', '(1) では $X$ は閉集合列 $\\{Y_k\\}$ の和で、各 $Y_k$ に対して (a)–(d) を満たす写像 $M^{(k)}$ が存在する（$Y_k$ の距離化可能性は仮定しない）。', '(2) では $X$ は、部分空間として距離化可能な閉集合の可算和である。']
$\mathbb N=\{0,1,2,\dots\}$ とする。位相空間 $X$ の添字付き部分集合族 $\{A_i\}_{i\in I}$ が CP とは、すべての $J\subseteq I$ で $\operatorname{cl}\bigcup_{i\in J}A_i=\bigcup_{i\in J}\operatorname{cl}A_i$ となることをいう。$C_{\mathrm{CP}}(X)$ は、CP である開近傍基（開集合の CP 族で、全元が $p$ を含み、$p$ の任意の開近傍がその元を含むもの）を持つ点 $p\in X$ の全体とする。$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とする。
(1)（貼り合わせ）$\{Y_k\}_{k\in\mathbb N}$ を $X$ の閉集合の列で $X=\bigcup_kY_k$ とする。各 $k$ について、$X$ の閉集合の対 $(D,F)$ に $X$ の部分集合を対応させる写像 $M^{(k)}$ が存在して、$Z:=Y_k$、$M:=M^{(k)}$ として次の (a)–(d) を満たすと仮定する。(a) $M(D,F)\cap F=\emptyset$。(b) $(D\cap Z)\setminus F\subseteq\operatorname{int}M(D,F)$。(c) 閉集合の対の族 $\{(D_i,F_i)\}_{i\in I}$ で $\{D_i\}_{i\in I}$ が CP なら、$\{D_i\cup M(D_i,F_i)\}_{i\in I}$ は閉集合からなる CP 族である。(d) $M(D,F)\cap Z\subseteq\operatorname{cl}\operatorname{int}M(D,F)$。このとき $C_{\mathrm{CP}}(X)=X$ である。
(2)（$F_\sigma$-距離化可能な $M_3$ 空間）$X=\bigcup_{k\in\mathbb N}Y_k$ で、各 $Y_k$ が $X$ の閉集合かつ部分空間として距離化可能（$Y_k=\emptyset$ を許す）ならば、$C_{\mathrm{CP}}(X)=X$ であり、`Proj.IsM1(X)` が成り立つ。

## L-0263 [非形式検証済み/未着手] deps=['L-0002', 'L-0007', 'L-0025', 'L-0129', 'L-0146'] 証明: ledger/proofs/L-0263.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）である。', '(2) では $Z\\subseteq X$ は閉集合で、$(Z,\\tau_Z)$ は距離化可能である（$Z=\\emptyset$ を許す）。']
$\mathbb N=\{0,1,2,\dots\}$ とする。位相空間 $X$ の添字付き部分集合族 $\{A_i\}_{i\in I}$ が CP（単一の閉包保存族）とは、すべての $J\subseteq I$ で $\operatorname{cl}\bigcup_{i\in J}A_i=\bigcup_{i\in J}\operatorname{cl}A_i$ となることをいう。$\operatorname{cl},\operatorname{int}$ は $X$ でとる。$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）とする。このとき次が成り立つ。
(1)（点型単調正規作用素）$x\in U\in\tau$ であるすべての対 $(x,U)$ に開集合 $\mu(x,U)$ を対応させる写像 $\mu$ が存在して、(i) $x\in\mu(x,U)\subseteq U$、(ii) $\mu(x,U)\cap\mu(y,V)\neq\emptyset$ ならば $x\in V$ または $y\in U$、を満たす。
(2)（閉距離化可能集合に沿う CP 膨張作用素）$Z\subseteq X$ を閉集合で、部分空間 $(Z,\tau_Z)$ が距離化可能なもの（$Z=\emptyset$ を許す）とする。$X$ の閉集合の対 $(D,F)$ すべてに集合 $M(D,F)\subseteq X$ を対応させる写像 $M$ が存在して、次を満たす。
(a) $M(D,F)\cap F=\emptyset$。
(b) $(D\cap Z)\setminus F\subseteq\operatorname{int}M(D,F)$。
(c) $\{(D_i,F_i)\}_{i\in I}$ が閉集合の対の任意の添字付き族で、$\{D_i\}_{i\in I}$ が CP ならば、$\{D_i\cup M(D_i,F_i)\}_{i\in I}$ は閉集合からなる CP 族である（$\{F_i\}$ には何も仮定しない）。
(d) $M(D,F)\cap Z\subseteq\operatorname{cl}\operatorname{int}M(D,F)$。

## L-0359 [非形式検証済み/未着手] deps=['L-0002', 'L-0270'] 証明: ledger/proofs/L-0359.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\\emptyset$ を許す）、$Y$ は $X$ の閉集合である。', '$G$ は (G1)(G2)(G3) を満たす（[L-0007] の写像はこれらを満たす）。', '各 $\\mathcal B_j$ は $Y$ の開集合からなり、$Y$ で CP である。', '$G$ と $\\{\\mathcal B_j\\}$ は (★★) を満たす。']
$\mathbb N=\{0,1,2,\dots\}$ とする。添字付き部分集合族 $\{A_i\}_{i\in I}$ が CP とは、全ての $J\subseteq I$ で $\operatorname{cl}\bigcup_{i\in J}A_i=\bigcup_{i\in J}\operatorname{cl}A_i$ となることをいう。添字のない $\operatorname{cl},\operatorname{int}$ は $X$ でとる。$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）、$Y\subseteq X$ を閉集合（$Y=\emptyset$ を許す）とし、$\tau_Y$ をその部分空間位相とする。$X$ の各閉集合 $D$ と $j\in\mathbb N$ に開集合 $G(D,j)\in\tau$ を対応させる写像 $G$ が次を満たすとする。
(G1) $D\subseteq G(D,j+1)\subseteq G(D,j)$。
(G2) $D_1\subseteq D_2$ ならば $G(D_1,j)\subseteq G(D_2,j)$。
(G3) $x\notin D$ ならば、ある $m$ で $x\notin\operatorname{cl}G(D,m)$。
さらに $\mathcal B_j\subseteq\tau_Y$（$j\in\mathbb N$）を、それぞれ $Y$ で CP である族とし、次を仮定する。
(★★) 全ての $y\in Y$ と、$y\in W$ を満たす全ての $W\in\tau_Y$ に対し、ある $j\in\mathbb N$ と $U\in\mathcal B_j$ で $y\in U\subseteq\operatorname{cl}_YU\subseteq W\cap G(\{y\},j)$ となるものがある。
このとき、$X$ の閉集合の対 $(D,F)$ の全てに集合 $M(D,F)\subseteq X$ を対応させる写像 $M$ で、次の (a)–(d)（[L-0264](1) の条件で $Z:=Y$ としたもの）を満たすものが存在する。
(a) $M(D,F)\cap F=\emptyset$。
(b) $(D\cap Y)\setminus F\subseteq\operatorname{int}M(D,F)$。
(c) 閉集合の対の族 $\{(D_i,F_i)\}_{i\in I}$ で $\{D_i\}_{i\in I}$ が CP ならば、$\{D_i\cup M(D_i,F_i)\}_{i\in I}$ は閉集合からなる CP 族である。
(d) $M(D,F)\cap Y\subseteq\operatorname{cl}\operatorname{int}M(D,F)$。

## L-0275 [非形式検証済み/未着手] deps=['L-0002', 'L-0151', 'L-0182', 'L-0184', 'L-0188', 'L-0205', 'L-0263'] 証明: ledger/proofs/L-0275.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\\emptyset$ を許す）である。', '(1) では、$X$ の閉集合の列 $\\{Y_k\\}$ が $X$ を覆い、各 $k$ で (a)(c)(e) を満たす写像 $M^{(k)}$ が与えられている。', '(3) では、$M$ は閉集合 $Y$ について (a)(b)(c)(d) を満たす。']
$\mathbb N=\{0,1,2,\dots\}$ とする。添字付き部分集合族 $\{A_i\}_{i\in I}$ が CP とは、全ての $J\subseteq I$ で $\operatorname{cl}\bigcup_{i\in J}A_i=\bigcup_{i\in J}\operatorname{cl}A_i$ となることをいう。$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とし、$A_H(X)$、$K_H(X)=X\setminus A_H(X)$、$C_{\mathrm{CP}}(X)$ は `[L-0188]` の定義による。$\operatorname{cl},\operatorname{int}$ は $X$ でとる。$Q\subseteq X$ に対し $$\Gamma(Q):=\operatorname{cl}(\operatorname{int}Q)\cup\operatorname{cl}(Q\cap A_H(X))$$ とおく。閉集合 $Y\subseteq X$ と、$X$ の閉集合の対 $(D,F)$ の全てに集合 $M(D,F)\subseteq X$ を対応させる写像 $M$ について、次の条件を考える。
(a) 全ての $(D,F)$ で $M(D,F)\cap F=\emptyset$。
(c) 閉集合の対の添字付き族 $\{(D_i,F_i)\}_{i\in I}$ で $\{D_i\}_{i\in I}$ が CP なら、$\{D_i\cup M(D_i,F_i)\}_{i\in I}$ は閉集合からなる CP 族である。
(e) 全ての $(D,F)$ で、$Q:=D\cup M(D,F)$ とおくと $(Q\cap Y\cap K_H(X))\setminus F\subseteq\Gamma(Q)$。
このとき次が成り立つ。
(1) $X$ の閉集合の列 $\{Y_k\}_{k\in\mathbb N}$ で $X=\bigcup_kY_k$ となるものと、各 $k$ で $Y:=Y_k$ について (a)(c)(e) を満たす写像 $M^{(k)}$ が存在するならば、$C_{\mathrm{CP}}(X)=X$ であり、`Proj.IsM1(X)` が成り立つ。
(2) (1) の仮定を満たす $\{Y_k\}$、$\{M^{(k)}\}$ が存在することと、$K_H(X)=\emptyset$ とは同値である（どちらが成り立つかは主張しない）。
(3) $M$ が (a)(c) と、(b) 全ての $(D,F)$ で $(D\cap Y)\setminus F\subseteq\operatorname{int}M(D,F)$、(d) 全ての $(D,F)$ で $M(D,F)\cap Y\subseteq\operatorname{cl}\operatorname{int}M(D,F)$ を満たすならば、$M$ は (e) を満たす。

## L-0219 [非形式検証済み/未着手] deps=['L-0002', 'L-0004', 'L-0007', 'L-0026'] 証明: ledger/proofs/L-0219.md
仮定: ['(a) $(X, \\tau)$ は任意の位相空間、$D \\subseteq X$ は稠密部分空間である。', '(b) $\\{(X_j, \\tau_j)\\}_{j \\in \\mathbb{N}}$ はすべて $M_3$ 空間かつ $C_{\\mathrm{CP}}(X_j) = X_j$ を満たす空間列である。']
次が成り立つ：
- **(a)（稠密部分空間）**：任意の位相空間 $(X, \tau)$（$X = \emptyset$ を許す）と稠密部分空間 $D \subseteq X$（$\operatorname{cl}_X(D) = X$）に対し、$C_{\mathrm{CP}}(X) \cap D \subseteq C_{\mathrm{CP}}(D)$（とくに $C_{\mathrm{CP}}(X) = X \implies C_{\mathrm{CP}}(D) = D$）。
- **(b)（可算直積）**：$\{(X_j, \tau_j)\}_{j \in \mathbb{N}}$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）の可算列、$X := \prod_{j \in \mathbb{N}} X_j$ を直積位相空間とする。もしすべての $j \in \mathbb{N}$ で $C_{\mathrm{CP}}(X_j) = X_j$ であるならば、$C_{\mathrm{CP}}(X) = X$ である
（ここで $C_{\mathrm{CP}}(Z) := \{a \in Z : \exists\,\text{単一 CP 開族 } \mathcal{U} \subseteq \tau_Z,\ (\forall U \in \mathcal{U},\ a \in U) \land (\forall O \in \tau_Z,\ (a \in O \implies \exists U \in \mathcal{U},\ U \subseteq O))\}$）。

## L-0270 [非形式検証済み/形式検証済み] deps=['L-0007', 'L-0013', 'L-0037', 'L-0129', 'L-0146'] 証明: ledger/proofs/L-0270.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）、$F\\subseteq X$ は任意の閉集合である。$F$ の疎閉性、コンパクト性、開基についての条件は仮定しない。', '(2) では $\\mathcal U$ は $(F,\\tau_F)$ の開集合の CP 族である。']
位相空間の部分集合族が CP（単一の閉包保存族）とは、任意の部分族 $\mathcal S$ で $\operatorname{cl}(\bigcup\mathcal S)=\bigcup_{A\in\mathcal S}\operatorname{cl}(A)$ となることをいう。$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）、$F\subseteq X$ を閉集合（$F=\emptyset$、$F=X$、$X=\emptyset$ を許す）とし、$V:=X\setminus F$、$\tau_F$ を $F$ の部分空間位相とする。
(1)（推移的開近傍割当）写像 $W:V\to\tau$ が存在して次を満たす。(1a) 全ての $z\in V$ で $z\in W(z)\subseteq V$。(1b) 全ての $z,z'\in V$ で、$z'\in W(z)$ ならば $W(z')\subseteq W(z)$。(1c) 全ての $x\in F$ と、$x\in G$ を満たす全ての $G\in\tau$ に対し、$x\notin\operatorname{cl}_X\bigl(\bigcup_{z\in V\setminus G}W(z)\bigr)$。
(2)（閉 CP 族への拡張）$\mathcal U\subseteq\tau_F$ を $(F,\tau_F)$ における CP 族とし、$\Lambda(\mathcal U):=\{(U,N)\in\mathcal U\times\tau:\operatorname{cl}_F(U)\subseteq N\}$ とおく。このとき $X$ の閉集合の族 $\{Q(U,N):(U,N)\in\Lambda(\mathcal U)\}$ が存在して、$X$ で CP であり、全ての $(U,N)\in\Lambda(\mathcal U)$ で $Q(U,N)\cap F=\operatorname{cl}_F(U)$、$Q(U,N)\subseteq N$、$U\subseteq\operatorname{int}_X(Q(U,N))$ を満たす。
(3) とくに、$F$ は $X$ で 1-CP 閉近傍基を持つ。すなわち、閉集合の CP 族 $\mathcal C$ で、全ての $C\in\mathcal C$ で $F\subseteq\operatorname{int}_X(C)$ であり、任意の開集合 $N\supseteq F$ に対しある $C\in\mathcal C$ で $C\subseteq N$ となるものが存在する。

## L-0035 [非形式検証済み/形式検証済み] deps=['L-0002', 'L-0007', 'L-0023'] 証明: ledger/proofs/L-0035.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）である。']
任意の $M_3$ 空間 $(X, \tau)$（`Proj.IsM3`）は $\sigma$-離散な閉ネットワーク $\mathcal{N} = \bigcup_{r \in \mathbb{N}} \mathcal{N}_r$ を持つ。すなわち、各 $r \in \mathbb{N}$ に対して $\mathcal{N}_r$ は離散な閉集合族（各 $D \in \mathcal{N}_r$ は閉集合であり、任意の $z \in X$ に対し $\{D \in \mathcal{N}_r : O_z \cap D \neq \emptyset\}$ の濃度が $\le 1$ となる開近傍 $O_z \in \tau$ が存在する）であり、かつ任意の $p \in X$ と任意の開集合 $U \in \tau$（$p \in U$）に対してある $r \in \mathbb{N}$ と $D \in \mathcal{N}_r$ が存在して $p \in D \subseteq U$ を満たす。

## L-0182 [非形式検証済み/未着手] deps=['L-0007', 'L-0146'] 証明: ledger/proofs/L-0182.md
仮定: ['`(X, τ)` は `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）である（`X = ∅` のときは空に真）。']
`(X, τ)` を `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）とする。このとき任意の点 `p ∈ X` は `X` において単一の閉包保存（CP）閉近傍基 `ℬ ⊆ 𝒫(X)`（すなわち、閉集合からなる単一の CP 族 `ℬ` であって、(i) すべての `B ∈ ℬ` で `p ∈ int_X(B)`、かつ (ii) 任意の開集合 `O ∈ τ`（`p ∈ O`）に対しある `B ∈ ℬ` で `B ⊆ O` を満たす族）を持つ。

## L-0280 [非形式検証済み/形式検証済み] deps=['L-0007', 'L-0188', 'L-0279'] 証明: ledger/proofs/L-0280.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）、$p\\in X$ である。', '$\\mathcal C=\\bigcup_n\\mathcal C_n$ は $\\sigma$-CP 開族で、$p$ の任意の開近傍 $O$ に対し $p\\in C\\subseteq O$ となる $C\\in\\mathcal C$ がある。']
$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）、$p\in X$ とし、$C_{\mathrm{CP}}(X)$ は `[L-0188]` の定義（単一 CP 開近傍基を持つ点の全体）による。$\mathcal C=\bigcup_{n\in\mathbb N}\mathcal C_n\subseteq\tau$（各 $\mathcal C_n$ は開集合からなる単一の CP 族。空族を許す）が「$p\in O\in\tau$ ならば、ある $C\in\mathcal C$ で $p\in C\subseteq O$」を満たすとする。このとき $p\in C_{\mathrm{CP}}(X)$ である。すなわち、$p$ は開集合からなる単一の CP 開近傍基を持つ。
（$\mathcal C$ の元が全て $p$ を含むことは仮定しない。）

## L-0286 [非形式検証済み/形式検証済み] deps=['L-0007', 'L-0188', 'L-0279'] 証明: ledger/proofs/L-0286.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）、$p\\in X$ である。', '(ii) では、$\\mathcal L$ の全ての元 $L$ が $p\\in\\operatorname{cl}L$ を満たす。']
$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）、$p\in X$ とし、$A_H(X)$ は `[L-0188]` の定義による。次の 2 条件は同値である。
(i) $p\in A_H(X)$。すなわち、開集合からなる単一の CP 族 $\mathcal W$ で、全ての $W\in\mathcal W$ が $p\in\operatorname{cl}W$ を満たし、$p$ の任意の開近傍がある $W\in\mathcal W$ を含むものが存在する。
(ii) 開集合の族 $\mathcal L=\bigcup_{n\in\mathbb N}\mathcal L_n$（各 $\mathcal L_n$ は単一の CP 族。空族を許す）で、全ての $L\in\mathcal L$ が $p\in\operatorname{cl}L$ を満たし、$p$ の任意の開近傍がある $L\in\mathcal L$ を含むものが存在する。
（(ii) から条件 $p\in\operatorname{cl}L$ を外してよいとは主張しない。）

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

## X-0031 行き止まり
任意の M_0 空間（したがって `Proj.IsM1` かつ `Proj.IsM3`）かつ \mu-空間は F_\sigma-距離化可能である（あるいは非 F_\sigma-距離化可能な関数空間 C_{\mathcal{K}}(X, Y) は常に非 \mu-空間または \neg\mathrm{Proj.IsM1} である）。
反例/理由: Z_{2^\omega} := C_{\mathcal{I}_{\mathrm{ctbl}}}(2^\omega, 2^\omega)（基本近傍系 N(f; K, k) = B_d(f; K, 2^{-(k-1)})、k \ge 1）。`[L-0070]` により Z_{2^\omega} は M_0 空間（`Proj.IsM1` かつ `Proj.IsM3`）かつ \mu-空間である一方、`[L-0088]` により Baire の範疇定理のもとで F_\sigma-距離化可能でない。

## X-0101 行き止まり
$M_3$ 空間 $X$ と開集合 $O$ で、$K_H(X)\cap O$ が空でなく、かつ $O$ の閉集合で部分空間として距離化可能なものの可算和に含まれるものが存在する。
反例/理由: 存在しない。$s\in K_H(X)\cap O$ があれば、部分空間 $O$ の閉集合 $C$ で、$s\in C\subseteq K_H(O)$ かつ $C$ の空でない開集合がどれも $F_\sigma$-距離化可能でないものがとれる。一方、仮定より $C$ 自身が $F_\sigma$-距離化可能になり、矛盾する。

