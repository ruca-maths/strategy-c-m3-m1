## L-0281 [非形式検証済み/未着手] deps=['L-0006', 'L-0151', 'L-0178', 'L-0179', 'L-0184', 'L-0188', 'L-0192', 'L-0280'] 証明: ledger/proofs/L-0281.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\\emptyset$ を許す）である。']
$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とし、$A_H(X)$、$K_H(X)=X\setminus A_H(X)$、$C_{\mathrm{CP}}(X)$ は `[L-0188]`、述語 $I_X(\cdot)$ は `[L-0178]`、残余核 $R_X(X)=X\setminus\bigcup\{W\in\tau:I_X(W)\}$ は `[L-0179]` の定義による。このとき次が成り立つ。
(1) この $X$ について、次の 3 条件は互いに同値である：`Proj.IsM1(X)`（`SPEC.md` §2.4）；$C_{\mathrm{CP}}(X)=X$；$K_H(X)=\emptyset$。
(2) $R_X(X)=\operatorname{cl}_X(K_H(X))$。
（(1) は、与えられた $M_3$ 空間について 3 条件の真偽が一致することを述べるだけで、全ての $M_3$ 空間でこれらが成り立つかどうかは主張しない。$M_1$ 空間は `[L-0006]` より $M_3$ 空間なので、(1) から、$M_1$ 空間の全ての点は単一 CP 開近傍基を持つ。）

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

## L-0269 [非形式検証済み/未着手] deps=['L-0039', 'L-0047', 'L-0151', 'L-0184', 'L-0268'] 証明: ledger/proofs/L-0269.md
仮定: ['$X=C_k(\\mathbb P,\\mathbb R)$ はコンパクト開位相を持つ。ほかの仮定はない（ZFC）。']
$\mathbb N=\{0,1,2,\dots\}$、$\mathbb P=\mathbb N^{\mathbb N}$、$X=C_k(\mathbb P,\mathbb R)$（コンパクト開位相、`[L-0047]`）とし、$A_H(X)$、$C_{\mathrm{CP}}(X)$ は `[L-0184]` の定義による。このとき次が成り立つ。
(1) 定数関数 $\mathbf 0$ は $X$ で単一 CP 開近傍基を持つ。すなわち、開集合からなる単一の閉包保存族 $\mathcal U$ で、全ての $U\in\mathcal U$ が $\mathbf 0$ を含み、$\mathbf 0$ の任意の開近傍がある $U\in\mathcal U$ を含むものが存在する。
(2) $C_{\mathrm{CP}}(X)=A_H(X)=X$ であり、`Proj.IsM1(X)` が成り立つ。

## L-0268 [非形式検証済み/未着手] deps=['L-0039', 'L-0047', 'L-0267'] 証明: ledger/proofs/L-0268.md
仮定: ['$X=C_k(\\mathbb P,\\mathbb R)$ はコンパクト開位相を持つ（`[L-0047]`(2) より $\\{B(f;K,\\varepsilon):K\\subseteq\\mathbb P\\text{ コンパクト},\\ \\varepsilon>0\\}$ が $f$ の基本近傍系をなす）。', '$b$ は非減少列 $\\mathbb B$ を動く。各 $D_s$ の番号づけは固定する。']
**記号。** $\mathbb N=\{0,1,2,\dots\}$、$\mathbb P=\mathbb N^{\mathbb N}$、$X=C_k(\mathbb P,\mathbb R)$、$B(f;K,\varepsilon)=\{g\in X:\forall x\in K,\ |g(x)-f(x)|<\varepsilon\}$（`[L-0047]`）。$\mathbb N^{<\mathbb N}$、$|s|$、$[s]$、$x|_n$、$K_b=\prod_i\{0,\dots,b(i)\}$ は `[L-0039]` の通り。$\langle\rangle$ は空列、$s^\frown j$ は連結、$s\subseteq t$ は「$s$ は $t$ の始切片」（等号を含む）。$z_s:=s^\frown0^\omega\in[s]$、$D:=\{z_s:s\in\mathbb N^{<\mathbb N}\}$、$D_s:=D\cap[s]$（可算無限集合）とし、各 $s$ に対し単射な番号づけ $D_s=\{y^s_0,y^s_1,\dots\}$ を固定する（どの番号づけでもよい）。$\theta_k:=2-2^{-k}$、$\eta_k:=2-2^{-(k+1)}$（$k\in\mathbb N$）とし、
$$L_s^k:=\{f\in X:\exists n,\ |f(y^s_n)|<\tfrac12\ \land\ \forall i<n,\ |f(y^s_i)|<\eta_k\}$$
とおく。$f\in X$ の状態 $\kappa_f:\mathbb N^{<\mathbb N}\to\mathbb N$ を、$\kappa_f(\langle\rangle)=0$、$f\in L_s^{\kappa_f(s)}$ のとき $\kappa_f(s^\frown j)=\kappa_f(s)+1$、それ以外のとき $\kappa_f(s^\frown j)=\kappa_f(s)$、で定める。$\mathbb B:=\{b\in\mathbb N^{\mathbb N}:\forall i,\ b(i)\le b(i+1)\}$、$b\in\mathbb B$ に対し $T_b:=\{s:\forall i<|s|,\ s(i)\le b(i)\}$ とし、$W_b$ を次の 2 条件を満たす $f\in X$ の全体とする。
(W1) $\forall s\in T_b,\ |f(z_s)|<\theta_{\kappa_f(s)}$。
(W2) $\forall x\in K_b,\ \exists n\in\mathbb N,\ |f(x)|<\theta_{\kappa_f(x|_n)}$。
**主張。** (1) 任意の $b\in\mathbb B$ に対し、$W_b$ は $X$ の開集合で、$B(\mathbf 0;K_b,1)\subseteq W_b\subseteq B(\mathbf 0;K_b,2)$。(2) $\{W_b:b\in\mathbb B\}$ は $X$ で単一の閉包保存（CP）族である。すなわち、すべての $\mathbb B'\subseteq\mathbb B$ で $\operatorname{cl}_X\bigcup_{b\in\mathbb B'}W_b=\bigcup_{b\in\mathbb B'}\operatorname{cl}_X(W_b)$。

## L-0192 [非形式検証済み/未着手] deps=['L-0188', 'L-0189', 'L-0002', 'L-0005', 'L-0035', 'L-0151', 'L-0179', 'L-0181', 'L-0184'] 証明: ledger/proofs/L-0192.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X = \\emptyset$ を許す）である。']
$(X, \tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X = \emptyset$ を許す）とする。任意の $M_3$ 空間 $Z$ に対し、$A_H(Z) := \{a \in Z : \text{単一 CP 開族 } \mathcal{W}(a) \subseteq \tau_Z \text{ が存在し、} \forall W \in \mathcal{W}(a),\ a \in \operatorname{cl}_Z(W) \land \forall O \in \tau_Z,\ (a \in O \implies \exists W \in \mathcal{W}(a),\ W \subseteq O)\}$、$K_H(Z) := Z \setminus A_H(Z)$、$C_{\mathrm{CP}}(Z) := \{a \in Z : a \text{ は } Z \text{ で単一 CP 開近傍基を持つ}\}$、$E_{\neg\mathrm{CP}}(Z) := Z \setminus C_{\mathrm{CP}}(Z)$、ならびに `[L-0178]`・`[L-0179]` の述語 $I_Z(A)$ と残余核 $R_Z(Z) := Z \setminus \bigcup \{W \in \tau_Z : I_Z(W)\}$ を定める。このとき次が成り立つ：
(1)（残余核の精密評価および均質空間の $M_1$ 化）$I_X(\operatorname{int}_X(A_H(X)))$ が成り立ち、$R_X(X) \subseteq \operatorname{cl}_X(K_H(X))$ である。さらに、もし $(X, \tau)$ が均質（任意の $x, y \in X$ に対し $h(x) = y$ を満たす自己同相写像 $h : X \to X$ が存在）かつ $A_H(X) \neq \emptyset$ であるならば、$C_{\mathrm{CP}}(X) = X$ であり $(X, \tau)$ は $M_1$ 空間（`SPEC.md` §2.4 / `Proj.IsM1`）である。
(2)（$A_H$ 非空性と稠密性の同値還元）次の 2 条件は同値である：(a) 任意の空でない $M_3$ 空間 $Y$ に対して $A_H(Y) \neq \emptyset$；(b) 任意の $M_3$ 空間 $Z$ において $A_H(Z)$ は $Z$ で稠密である（同値に $\operatorname{int}_Z(K_H(Z)) = \emptyset$）。
(3)（非 $M_1$ 空間の二分岐構造還元）もし $(X, \tau)$ が $M_1$ 空間でないならば、次の (i), (ii) のいずれか一方が成り立つ：
  - (i) 開部分空間 $Y := \operatorname{int}_X(K_H(X)) \in \tau$ は空でない非 $M_1$ な $M_3$ 空間であって、$A_H(Y) = \emptyset$（すなわち $K_H(Y) = Y$）かつ $R_Y(Y) = R_X(X) \cap Y \neq \emptyset$ を満たす；
  - (ii) $R_X(X) \subseteq \operatorname{cl}_X(A_H(X)) \cap \operatorname{cl}_X(K_H(X)) = \partial_X(A_H(X))$ が成り立つ（とくに $R_X(X)$ のすべての点は $A_H(X)$ と $K_H(X)$ の双方の閉包に属する）。さらに追加して $R_X(X) \cap \operatorname{int}_X(\operatorname{cl}_X(K_H(X))) = \emptyset$ であれば、$R_X(X) \subseteq \partial_X(\operatorname{cl}_X(K_H(X)))$ は $X$ の疎閉集合（閉集合かつ $\operatorname{int}_X(R_X(X)) = \emptyset$）である。

## L-0236 [非形式検証済み/未着手] deps=['L-0234', 'L-0235', 'L-0002', 'L-0005', 'L-0146', 'L-0184', 'L-0188', 'L-0192'] 証明: ledger/proofs/L-0236.md
仮定: ['$(X, \\tau)$ は任意の $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X = \\emptyset$ を許す）である。', '(1) では $X \\neq \\emptyset \\land A_H(X) = \\emptyset$、(2) では非第一類性、(3) では均質性を仮定する。']
疎閉集合・第一類集合・第一類空間・非第一類空間・Baire 空間は `[L-0232]` の通りとし、$A_H(X), K_H(X), C_{\mathrm{CP}}(X), E_{\neg\mathrm{CP}}(X)$ は `[L-0184]` の通りとする。$(X, \tau)$ を任意の $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X = \emptyset$ を許す）とする。このとき：
1. （クラス (A) 空間は第一類）もし $X \neq \emptyset$ かつ $A_H(X) = \emptyset$（すなわち $K_H(X) = E_{\neg\mathrm{CP}}(X) = X$ かつ $C_{\mathrm{CP}}(X) = \emptyset$）であるならば、$(X, \tau)$ は $X$ において第一類（痩）空間である。したがって、非第一類（とくに空でない Baire）かつ $A_H(X) = \emptyset$ である $M_3$ 空間は存在しない。
2. （Baire 開部分空間への局所還元）もし $(X, \tau)$ が非第一類空間（したがって $X \neq \emptyset$）ならば、空でない開集合 $G \in \tau$（`[L-0235]` の $G(X)$）が存在して、$(G, \tau_G)$ は空でない Baire $M_3$ 空間であり、かつ $C_{\mathrm{CP}}(X) \cap G$ および $A_H(X) \cap G$ は $G$ の稠密 $G_\delta$ 部分集合（$X$ でも $G_\delta$ 集合）を含み、$G$ で稠密かつ補第一類（とくに非空・非第一類）である。
3. （均質 $M_3$ 空間の排他的二分法）もし $(X, \tau)$ が均質（任意の $x, y \in X$ に対し $h(x) = y$ なる自己同相 $h : X \to X$ が存在）ならば、次のいずれか一方のみが成り立つ：(a) $(X, \tau)$ は第一類空間である（$X = \emptyset$ は (a) に属し `Proj.IsM1(∅)`）；(b) $(X, \tau)$ は空でない Baire 空間であり、$C_{\mathrm{CP}}(X) = A_H(X) = X$ かつ `Proj.IsM1(X)` である。

## L-0364 [非形式検証済み/未着手] deps=['L-0034', 'L-0151'] 証明: ledger/proofs/L-0364.md
仮定: ['$G$ は位相群である（分離公理は仮定しない）。', '$g$ は (B$_e$) を満たす（$g(n,x)$ が開であること、$x\\in g(n,x)$、$n$ についての減少性は仮定しない）。', '$e$ の開近傍 $U_n$ と近傍 $N$ があって、$x\\in N$ で $xU_n\\subseteq g(n,x)$（または $U_nx\\subseteq g(n,x)$）である。', '(2)(3) では $G$ の台空間は $M_3$ 空間（`Proj.IsM3`）である。(3) ではさらに第一可算でない。']
$\mathbb N=\{0,1,2,\dots\}$ とする。$G$ を位相群（乗法と逆元が連続。分離公理は仮定しない）、$e$ をその単位元とし、写像 $g$ が各 $(n,x)\in\mathbb N\times G$ に部分集合 $g(n,x)\subseteq G$ を対応させ、次の (B$_e$) を満たすとする。
(B$_e$) $G$ の点列 $(x_n)_{n\in\mathbb N}$ が全ての $n$ で $e\in g(n,x_n)$ を満たすならば、$x_n\to e$。
さらに、$e$ の開近傍の列 $(U_n)_{n\in\mathbb N}$ と $e$ の近傍 $N$ があって、「全ての $n\in\mathbb N$ と $x\in N$ で $xU_n\subseteq g(n,x)$」または「全ての $n\in\mathbb N$ と $x\in N$ で $U_nx\subseteq g(n,x)$」が成り立つとする。このとき次が成り立つ。
(1) $\{U_n^{-1}\cap\operatorname{int}N:n\in\mathbb N\}$ は $e$ の開近傍基であり、$G$ は第一可算である（$N=G$ なら $\{U_n^{-1}\}_n$ が $e$ の開近傍基である）。
(2) $G$ の台空間が $M_3$ 空間（`Proj.IsM3`）ならば、$G$ は $M_1$ 空間（`Proj.IsM1`）である。
(3) $G$ の台空間が第一可算でない $M_3$ 空間ならば、[L-0034] の関数 $g(n,x)=G_0(\{x\},n)$（$G_0$ は [L-0007] の写像）、$e$ の開近傍の任意の列 $(U_n)$、$e$ の任意の近傍 $N$ に対し、$xU_n\not\subseteq g(n,x)$ となる $n\in\mathbb N$ と $x\in N$ がある。$U_nx$ についても同じである。とくに、[L-0034] の関数を $g(n,x)=xU_n$ の形にとることはできない。

## L-0261 [非形式検証済み/未着手] deps=['L-0002', 'L-0140', 'L-0151', 'L-0182', 'L-0183', 'L-0184', 'L-0188', 'L-0245'] 証明: ledger/proofs/L-0261.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X = \\emptyset$ を許す）である。', '$F \\subseteq X$ は $E_{\\neg\\mathrm{CP}}(X) \\subseteq F$ を満たす任意の閉集合である。']
以下 $\mathbb{N} := \{0, 1, 2, \dots\}$ とし、位相空間 $(X, \tau)$ において単一 CP 族・$\sigma$-CP 族・$A_H(X)$・$K_H(X)$・$K_{\mathrm{cl}}(X) := \operatorname{cl}_X(K_H(X))$・$C_{\mathrm{CP}}(X)$・$E_{\neg\mathrm{CP}}(X) := X \setminus C_{\mathrm{CP}}(X)$ は `[L-0184]` の通りに定める。また閉集合 $F \subseteq X$ の $1$-CP（resp. $\sigma$-CP）開外開基とは、単一 CP（resp. $\sigma$-CP）開族 $\mathcal{O} \subseteq \tau$ であって全 $O \in \mathcal{O}$ で $F \subseteq O$ かつ任意 $W \in \tau$（$F \subseteq W$）に対しある $O \in \mathcal{O}$ で $O \subseteq W$ を満たす族をいい、$1$-CP（resp. $\sigma$-CP）閉近傍基とは、閉集合の単一 CP（resp. $\sigma$-CP）族 $\mathcal{C}$ であって全 $C \in \mathcal{C}$ で $F \subseteq \operatorname{int}_X(C)$ かつ任意 $W \in \tau$（$F \subseteq W$）に対しある $C \in \mathcal{C}$ で $C \subseteq W$ を満たす族をいう。$(X, \tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X = \emptyset$ を許す）とし、$F \subseteq X$ を $E_{\neg\mathrm{CP}}(X) \subseteq F$ を満たす任意の閉集合とする（疎閉性・コンパクト性・非空性を仮定しない；とくに $F := K_{\mathrm{cl}}(X)$ は `[L-0184]`(1) より自動充足）。このとき次が成り立つ：(1) $F = \emptyset$ ならば（$X = \emptyset$ を含む）$C_{\mathrm{CP}}(X) = X$、`Proj.IsM1(X)`、かつ $\{\emptyset\}$ は $F$ の $1$-CP 閉近傍基かつ $1$-CP 開外開基である。(2) $F \neq \emptyset$ ならば、商空間 $Y_F := X / F = (X \setminus F) \cup \{p_F\}$ および商写像 $q_F : X \to Y_F$（`[L-0140]` の構成；$p_F \notin X \setminus F$）について：(2a) `Proj.IsM1(Y_F)` かつ $C_{\mathrm{CP}}(Y_F) = Y_F$（とくに $p_F \in C_{\mathrm{CP}}(Y_F)$）；(2b) $F$ は $X$ において $1$-CP 閉近傍基および $1$-CP 開外開基をともに持つ（とくに $\sigma$-CP 閉近傍基および $\sigma$-CP 開外開基を持つ）；(2c) さらに $F$ が $X$ の疎閉集合（$\operatorname{int}_X(F) = \emptyset$）ならば `[L-0245]`(1) の 7 同値条件 (i)–(vii) はすべて無条件に成り立つ；(2d) (2c) の下で、任意の非空 $F$-clopen 部分集合 $M \subseteq F$ は $X$ で $1$-CP 閉近傍基および $1$-CP 開外開基を持ち、商 $Y_M := X / M$ で $p_M \in C_{\mathrm{CP}}(Y_M)$（$E_{\neg\mathrm{CP}}(X) \subseteq M$ なら `Proj.IsM1(Y_M)` かつ $C_{\mathrm{CP}}(Y_M) = Y_M$）。

## L-0219 [非形式検証済み/未着手] deps=['L-0002', 'L-0004', 'L-0007', 'L-0026'] 証明: ledger/proofs/L-0219.md
仮定: ['(a) $(X, \\tau)$ は任意の位相空間、$D \\subseteq X$ は稠密部分空間である。', '(b) $\\{(X_j, \\tau_j)\\}_{j \\in \\mathbb{N}}$ はすべて $M_3$ 空間かつ $C_{\\mathrm{CP}}(X_j) = X_j$ を満たす空間列である。']
次が成り立つ：
- **(a)（稠密部分空間）**：任意の位相空間 $(X, \tau)$（$X = \emptyset$ を許す）と稠密部分空間 $D \subseteq X$（$\operatorname{cl}_X(D) = X$）に対し、$C_{\mathrm{CP}}(X) \cap D \subseteq C_{\mathrm{CP}}(D)$（とくに $C_{\mathrm{CP}}(X) = X \implies C_{\mathrm{CP}}(D) = D$）。
- **(b)（可算直積）**：$\{(X_j, \tau_j)\}_{j \in \mathbb{N}}$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）の可算列、$X := \prod_{j \in \mathbb{N}} X_j$ を直積位相空間とする。もしすべての $j \in \mathbb{N}$ で $C_{\mathrm{CP}}(X_j) = X_j$ であるならば、$C_{\mathrm{CP}}(X) = X$ である
（ここで $C_{\mathrm{CP}}(Z) := \{a \in Z : \exists\,\text{単一 CP 開族 } \mathcal{U} \subseteq \tau_Z,\ (\forall U \in \mathcal{U},\ a \in U) \land (\forall O \in \tau_Z,\ (a \in O \implies \exists U \in \mathcal{U},\ U \subseteq O))\}$）。

## L-0265 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0179', 'L-0181', 'L-0184', 'L-0188', 'L-0189', 'L-0243', 'L-0246', 'L-0252', 'L-0263', 'L-0264'] 証明: ledger/proofs/L-0265.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\\emptyset$ を許す）である。', '(1) では $W\\in\\tau$、$W\\cap K_{\\mathrm{cl}}\\neq\\emptyset$。(2) では $A_H(X)=\\emptyset$。(3) では `¬Proj.IsM1(X)`。(4) では $K_{\\mathrm{cl}}\\neq\\emptyset$。']
位相空間が **$F_\sigma$-距離化可能**とは、その空間の閉集合の可算和 $\bigcup_{k\in\mathbb N}Y_k$ として表され、各 $Y_k$ が部分空間位相で距離化可能であることをいう（$Y_k=\emptyset$ を許す）。空間 $Z$ に対し、$A_H(Z)$、$K_H(Z)=Z\setminus A_H(Z)$、$C_{\mathrm{CP}}(Z)$ は `[L-0188]` の定義、残余核 $R_Z(Z)$ は `[L-0179]`（`[L-0189]`）の定義による。$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とし、$K_{\mathrm{cl}}:=\operatorname{cl}_X(K_H(X))$ とおく。
(1) $W\in\tau$ が $W\cap K_{\mathrm{cl}}\neq\emptyset$ を満たすならば、部分空間 $W\cap K_{\mathrm{cl}}$ は $F_\sigma$-距離化可能でない。
(2) $A_H(X)=\emptyset$ ならば、$X$ の空でない開部分空間はどれも $F_\sigma$-距離化可能でない。
(3) $X$ が $M_1$ 空間でないならば、$R_X(X)\neq\emptyset$ であり、$R_X(X)$ の任意の点の任意の開近傍 $W$ に対し、$W\cap K_{\mathrm{cl}}$ は $F_\sigma$-距離化可能でない。
(4) $K_{\mathrm{cl}}\neq\emptyset$ ならば、$F:=K_{\mathrm{cl}}$ に対して `[L-0243]` の条件 (1)–(3) を満たす族 $\{K_{k,\alpha}:k\in\mathbb N,\ \alpha\in I_k\}$ は存在しない。したがって、`[L-0246]`(1) の仮定と `[L-0252]`(2) の仮定を満たす空間は存在しない。

## L-0266 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0007', 'L-0024', 'L-0151', 'L-0182', 'L-0184', 'L-0188', 'L-0212', 'L-0226', 'L-0254', 'L-0257'] 証明: ledger/proofs/L-0266.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\\emptyset$ を許す）である。', '(1) では $O\\in\\tau$ で $K_H(X)\\cap O$ が $\\sigma$-離散である。(2) では $S$ が $\\sigma$-離散で $X\\setminus S\\subseteq A_H(X)$ である。(3) では $X$ が $M_1$ でなく、$A_H(X)$ が稠密で、$\\operatorname{int}_X(\\operatorname{cl}_X(K_H(X)))\\neq\\emptyset$ である。']
$\mathbb N=\{0,1,2,\dots\}$ とする。空間 $Z$ に対し、$A_H(Z)$、$K_H(Z)=Z\setminus A_H(Z)$、$C_{\mathrm{CP}}(Z)$ は `[L-0184]`・`[L-0188]` の定義による。部分集合 $S\subseteq Z$ が **$\sigma$-離散**とは、$S$ が高々可算個の集合 $L_n$ の和で、各 $L_n$ が部分空間位相で離散であることをいう（高々可算集合は $\sigma$-離散である）。$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とする。
(1) $O\in\tau$ で $K_H(X)\cap O$ が $\sigma$-離散ならば、$K_H(X)\cap O=\emptyset$、$O\subseteq C_{\mathrm{CP}}(X)$、かつ部分空間 $(O,\tau_O)$ は $M_1$ 空間である。
(2) $S\subseteq X$ が $\sigma$-離散で、$X\setminus S$ の全点が $A_H(X)$ に属する（たとえば $X\setminus S$ の全点で $X$ が第一可算である）ならば、`Proj.IsM1(X)` が成り立つ。$S$ が閉であることも、$S$ の点についての条件も仮定しない。
(3) $X$ が `¬Proj.IsM1(X)`、$\operatorname{cl}_X(A_H(X))=X$、$U:=\operatorname{int}_X(\operatorname{cl}_X(K_H(X)))\neq\emptyset$ を満たす（`[L-0212]`・`[L-0257]` の仮定）ならば、すべての空でない開集合 $O\subseteq U$ で $K_H(X)\cap O$ は $\sigma$-離散でなく、とくに非可算である。したがって、`[L-0257]` の分岐 (1)(2) の $W$ と分岐 (3) の $U$ のどれについても、その空でない開部分空間 $O$ で $K_H(O)$ が $\sigma$-離散になることはない。

## L-0109 [非形式検証済み/未着手] deps=['L-0107', 'L-0108'] 証明: ledger/proofs/L-0109.md
仮定: ['各位相空間は `Type 0`（または任意の固定された宇宙）に属し、$M_1, M_2$ は `SPEC.md` §2.4, §2.5 に従う。']
ZFC において、次の 3 命題は互いに同値である：
- (i) すべての $M_2$ 空間は $M_1$ 空間（`Proj.IsM1`）である；
- (ii) すべての $M_1$ 空間 $(Z, \tau_Z)$ とすべての閉部分空間 $F \subseteq Z$ に対し、$(F, \tau_F)$ は $M_1$ 空間である；
- (iii) すべての $M_1$ 空間 $(Z, \tau_Z)$ と、$Z \setminus F$ のすべての点が $Z$ の孤立点となるすべての疎閉部分空間 $F \subseteq Z$ に対し、$(F, \tau_F)$ は $M_1$ 空間である。

## X-0097 行き止まり
$C_k(\mathbb P,\mathbb R)$（$\mathbb P=\mathbb N^{\mathbb N}$、コンパクト開位相）は $F_\sigma$-距離化可能（部分空間として距離化可能な閉集合の可算和、`[L-0265]`）である。
反例/理由: $C_{k,j}:=[0^k{}^\frown(j+1)]$、$E:=\{\mathbf 0\}\cup\{\mathbf 1_{C_{k,j}}:k,j\in\mathbb N\}$ とおく。$E$ は閉で、$\mathbf 0$ 以外の点は孤立し、$\mathbf 0$ で第一可算でない。制限写像による同相 $C_k(\mathbb P,\mathbb R)\cong C_k(\mathbb P,\mathbb R)^{\mathbb N}$ により、$E^{\mathbb N}$ は $C_k(\mathbb P,\mathbb R)$ の閉部分空間 $Y$ と同相である。$Y$ は空でない Baire 空間で、空でない開部分空間はどれも $E$ のコピーを含むので距離化可能でない。$C_k(\mathbb P,\mathbb R)$ が距離化可能な閉集合の可算和なら、Baire 性より $Y$ の空でない開部分空間で距離化可能なものがあることになり、矛盾する。

## X-0125 行き止まり
$M_3$ 空間を台とする任意の位相群 $G$、$G$ の閉集合からなる任意の CP 族（任意の部分族の和の閉包が各元の閉包の和に等しい族）$\{B_i\}_{i\in I}$、単位元の任意の開近傍 $V$ に対し、開集合の族 $\{B_iV\}_{i\in I}$ は CP である。（固定した開近傍を掛けて閉 CP 族を開 CP 族に変える操作は、CP 性を保つ。）
反例/理由: $G=\ell^2$（加法群、ノルム位相。距離空間なので $M_3$）、$(e_k)_{k\in\mathbb N}$ を標準正規直交系、$q:=3e_0$、$p_i:=q+(1+\tfrac1i)e_i$（$i\ge1$）、$B_i:=\{p_i\}$、$V:=\{x:\|x\|<1\}$ とする。$\{B_i\}_{i\ge1}$ は閉集合からなる CP 族だが、$\{B_i+V\}_{i\ge1}$ は CP でない。壊れる点は $q$ である。

## X-0126 行き止まり
$M_3$ 空間（$M_3$ 位相群に限っても）の点 $p$ の CP 閉近傍基 $\mathcal B$（閉集合からなる単一の CP 族で、全ての元の内部が $p$ を含み、$p$ の任意の開近傍がある元を含むもの）に対し、内部の族 $\{\operatorname{int}B:B\in\mathcal B\}$ は常に CP である。
反例/理由: 加法群 $\mathbb R$（通常の位相）、$p=0$、$\mathcal B:=\{[-\tfrac1k,\tfrac1k]:k\ge3\}\cup\{C_k:k\ge2\}$、$C_k:=[-\tfrac13,\tfrac13]\cup\{1\}\cup[1+\tfrac1k,2]$。壊れる点は $1$ である。

