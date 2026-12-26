# 草稿 R21-P4

## 結果の分類
部分結果（`Proj.IsM1(K)` を追加で仮定した版を証明した。元の目標「クラス (C) ならば $M_1$」は示していない。）

## 目標（明示形）と SPEC との関係

記号は全体を通じて次のとおり。$\mathbb N=\{0,1,2,\dots\}$、$M_1,M_3$ は `SPEC.md` §2.4, §2.6。空間 $Z$ に対し $A_H(Z),K_H(Z)=Z\setminus A_H(Z),C_{\mathrm{CP}}(Z),E_{\neg\mathrm{CP}}(Z)$ は `[L-0188]`（$M_3$ 空間では `[L-0184]` と同じ）、$I_Z(\cdot)$ は `[L-0178]`、$R_Z(Z)$ は `[L-0179]`・`[L-0189]` の定義による。「CP 族」は単一の閉包保存族を指す。

- **元の目標 (G)**：$\forall (X,\tau)$、$X$ が $M_3$ で $K:=\operatorname{cl}_X(K_H(X))$ が非空疎閉ならば、$R_X(X)=\emptyset$（したがって `Proj.IsM1(X)`）。これは肯定命題 $(P)$ の途中の補題であり、$(P)$ より弱い。**本草稿では示していない。**
- **追加仮定版 (G′)（(G) とは別の主張）**：$\forall (X,\tau)$、$X$ が $M_3$ で、閉集合 $F\supseteq K_H(X)$ が `Proj.IsM1(F)` を満たすならば、`Proj.IsM1(X)`。疎閉性は仮定しない。**本草稿で証明する**（`[D-L3]`(3)）。$F:=K$ とすればブリーフィングの追加仮定版になる。
- **還元 (R)**：すべての $M_3$ 空間が $M_1$ であることは、$\operatorname{cl}_Y(K_H(Y))=Y\ne\emptyset$ を満たすすべての $M_3$ 空間 $Y$ が $M_1$ であることと同値である。**本草稿で証明する**（`[D-L4]`(4)）。

## 概略（5〜10行）

1. 閉集合 $F$ の外側 $X\setminus F$ に、1 つの推移的開近傍割当 $W$ を作る。$W$ は「任意の $x\in F$ と開近傍 $G\ni x$ に対し $x\notin\operatorname{cl}_X\bigcup\{W(z):z\in (X\setminus F)\setminus G\}$」を満たす（`[D-L1]`）。$F$ と交わらない閉集合だけでなく、$F$ に集積してよい集合 $(X\setminus F)\setminus G$ を扱える点が要である。
2. $F$ の開集合 $U$ を、単調な拡張 $\kappa(U)$（`[L-0037]`）を経由して、閉集合 $Q(U,N)=\operatorname{cl}_F(U)\cup\{z\in X\setminus F: z\notin W(z')\ (\forall z'\in (X\setminus F)\setminus(\kappa(U)\cap N))\}$ に広げる。
3. $\{U\}$ が $F$ で CP なら $\{Q(U,N)\}$ は $X$ で CP である。$F$ の点では $\kappa$ の単調性と分離性が、$X\setminus F$ の点では $W$ の推移性が効く。局所有限性は使わない（`[D-L2]`）。
4. $Q(U,N)\cap F=\operatorname{cl}_F(U)$ かつ $U\subseteq\operatorname{int}_X Q(U,N)$ なので、$K_H(X)\subseteq F$ なら `[L-0205]`(1) の仮定が自動的に満たされ、CP 開族に変換できる。
5. 結果として $A_H(F)\subseteq A_H(X)$、$C_{\mathrm{CP}}(F)\subseteq C_{\mathrm{CP}}(X)$、および `Proj.IsM1(F)` ⟹ `Proj.IsM1(X)` を得る（`[D-L3]`）。
6. $F:=K$ とすると $K_H(X)\subseteq K_H(K)$ となり、$K_H(X)\neq\emptyset$ なら $K$ 自身が「$K_H$ が稠密」な空間になる（`[D-L4]`）。

## 補題と証明

### D-L1
- **主張**: $(X,\tau)$ を $M_3$ 空間、$F\subseteq X$ を閉集合（$F=\emptyset$、$F=X$、$X=\emptyset$ を許す）とし、$V:=X\setminus F$ とおく。写像 $W:V\to\tau$ が存在して次を満たす。
  - (1) すべての $z\in V$ で $z\in W(z)\subseteq V$。
  - (2) すべての $z,z'\in V$ で、$z'\in W(z)$ ならば $W(z')\subseteq W(z)$。
  - (3) すべての $x\in F$ と、$x\in G$ を満たすすべての $G\in\tau$ に対し、$x\notin\operatorname{cl}_X\bigl(\bigcup_{z\in V\setminus G}W(z)\bigr)$。
- **依存**: `[L-0007]`, `[L-0013]`, `[L-0129]`(1), `[L-0146]`
- **証明**:
  1. （近傍割当列）`[L-0146]` により $X$ は $M_2$ 空間で、`[L-0129]`(1) の列 $\{V_n\}_{n\in\mathbb N}$、$V_n:X\to\tau$ を持つ。すなわち $z\in V_n(z)$、$V_{n+1}(z)\subseteq V_n(z)$、$z'\in V_n(z)\Rightarrow V_n(z')\subseteq V_n(z)$ であり、任意の閉集合 $C$ と $p\in X\setminus C$ に対しある $n$ で $p\notin\operatorname{cl}_X\bigcup_{z\in C}V_n(z)$ となる。
  2. （減少開列）$G(\cdot,\cdot)$ を `[L-0007]` の写像とする。$E_0:=X$ とし、$F\subseteq E_n\in\tau$ が決まったとき、互いに素な閉集合 $F$ と $X\setminus(E_n\cap G(F,n+1))$ に `[L-0013]`(i) の $H$ を適用して $E_{n+1}:=H\bigl(F,\,X\setminus(E_n\cap G(F,n+1))\bigr)$ とおく。すると $E_{n+1}\in\tau$ かつ $F\subseteq E_{n+1}\subseteq\operatorname{cl}_X(E_{n+1})\subseteq E_n\cap G(F,n+1)$。`[L-0007]`(3) より $\bigcap_n E_n=F$。
  3. （添字）$z\in V$ とする。$E_n$ は減少列で $z\in E_0$、かつステップ 2 よりある $n$ で $z\notin E_n$ だから、$n(z):=\max\{n:z\in E_n\}$ が定まる。$z\notin E_n$ なら $\operatorname{cl}_X(E_{n+1})\subseteq E_n$ より $z\notin\operatorname{cl}_X(E_{n+1})$ なので、$m(z):=\min\{m:z\notin\operatorname{cl}_X(E_m)\}$ も定まる。
  4. （定義と (1)）$W(z):=V_{n(z)}(z)\cap E_{n(z)}\cap\bigl(X\setminus\operatorname{cl}_X(E_{m(z)})\bigr)\in\tau$ とおく。3 つの因子はどれも $z$ を含む。$F\subseteq\operatorname{cl}_X(E_{m(z)})$ なので $W(z)\subseteq V$。
  5. （(2)）$z'\in W(z)$ とする。$z'\in E_{n(z)}$ より $n(z')\ge n(z)$。$z'\notin\operatorname{cl}_X(E_{m(z)})$ より $m(z')\le m(z)$。よって $E_{n(z')}\subseteq E_{n(z)}$、$\operatorname{cl}_X(E_{m(z')})\supseteq\operatorname{cl}_X(E_{m(z)})$。また $V_{n(z')}(z')\subseteq V_{n(z)}(z')\subseteq V_{n(z)}(z)$（前半は $n$ についての減少性、後半は $z'\in V_{n(z)}(z)$ と推移性）。3 つを合わせて $W(z')\subseteq W(z)$。
  6. （(3)）$x\in F$、$x\in G\in\tau$ とする。$X\setminus G$ は $x$ を含まない閉集合なので、ステップ 1 より、ある $n$ で $x\notin T:=\operatorname{cl}_X\bigcup_{y\in X\setminus G}V_n(y)$。$O:=E_{n+1}\setminus T$ は $x$ の開近傍である（$x\in F\subseteq E_{n+1}$）。任意の $z\in V\setminus G$ で $O\cap W(z)=\emptyset$ となることを示す。
     - $n(z)\ge n$ のとき：$W(z)\subseteq V_{n(z)}(z)\subseteq V_n(z)\subseteq T$ なので $O\cap W(z)=\emptyset$。
     - $n(z)<n$ のとき：$z\notin E_n$ なので $z\notin\operatorname{cl}_X(E_{n+1})$、よって $m(z)\le n+1$。したがって $E_{n+1}\subseteq E_{m(z)}\subseteq\operatorname{cl}_X(E_{m(z)})$ であり、$W(z)\cap E_{n+1}=\emptyset$。
     
     2 つの場合で尽くされている。よって開近傍 $O$ は $\bigcup_{z\in V\setminus G}W(z)$ と交わらない。
  7. （端点）$F=\emptyset$ なら (3) は空に真、$V=\emptyset$ なら $W$ は空写像で、(3) の和集合は $\emptyset$ である。∎

### D-L2
- **主張**: $(X,\tau)$ を $M_3$ 空間、$F\subseteq X$ を閉集合、$V:=X\setminus F$、$\tau_F$ を部分空間位相とする。$\mathcal U\subseteq\tau_F$ を $(F,\tau_F)$ における CP 族とし、$\Lambda(\mathcal U):=\{(U,N)\in\mathcal U\times\tau:\operatorname{cl}_F(U)\subseteq N\}$ とおく。このとき $X$ の閉集合の族 $\{Q(U,N):(U,N)\in\Lambda(\mathcal U)\}$ が存在して次を満たす。
  - (1) $\{Q(U,N):(U,N)\in\Lambda(\mathcal U)\}$ は $X$ で CP である。
  - (2) すべての $(U,N)\in\Lambda(\mathcal U)$ で $Q(U,N)\cap F=\operatorname{cl}_F(U)$ かつ $Q(U,N)\subseteq N$。
  - (3) すべての $(U,N)\in\Lambda(\mathcal U)$ で $U\subseteq\operatorname{int}_X(Q(U,N))$。
- **依存**: `[D-L1]`, `[L-0037]`
- **証明**:
  1. （準備）$W:V\to\tau$ を `[D-L1]` の写像、$\kappa:\tau_F\to\tau$ を `[L-0037]` の写像とする：$\kappa(U)\cap F=U$、$U_1\cap U_2=\emptyset\Rightarrow\kappa(U_1)\cap\kappa(U_2)=\emptyset$、$U_1\subseteq U_2\Rightarrow\kappa(U_1)\subseteq\kappa(U_2)$。
  2. （$\kappa$ の閉包）すべての $U\in\tau_F$ で $\operatorname{cl}_X(\kappa(U))\cap F=\operatorname{cl}_F(U)$ である。$\supseteq$ は $U\subseteq\kappa(U)$ による。$\subseteq$：$x\in F\setminus\operatorname{cl}_F(U)$ なら $U':=F\setminus\operatorname{cl}_F(U)\in\tau_F$ は $U$ と交わらず、$x\in U'\subseteq\kappa(U')\in\tau$ かつ $\kappa(U')\cap\kappa(U)=\emptyset$ なので $x\notin\operatorname{cl}_X(\kappa(U))$。
  3. （定義）$(U,N)\in\Lambda(\mathcal U)$ に対し $G_{U,N}:=\kappa(U)\cap N\in\tau$ とおき、
     $$P(U,N):=\{v\in V:\ \forall z\in V\setminus G_{U,N},\ v\notin W(z)\},\qquad Q(U,N):=\operatorname{cl}_F(U)\cup P(U,N)$$
     とする。$v\in V\setminus G_{U,N}$ なら $v\in W(v)$ より $v\notin P(U,N)$。よって $P(U,N)\subseteq G_{U,N}\cap V=\kappa(U)\cap N\cap V$。
  4. （(2)）$P(U,N)\cap F=\emptyset$ より $Q(U,N)\cap F=\operatorname{cl}_F(U)$。$\operatorname{cl}_F(U)\subseteq N$ と $P(U,N)\subseteq N$ より $Q(U,N)\subseteq N$。
  5. （(3)）$x\in U$ とする。$x\in\kappa(U)$ かつ $x\in\operatorname{cl}_F(U)\subseteq N$ なので $x\in G_{U,N}$。`[D-L1]`(3) より、ある開近傍 $O\ni x$ がすべての $W(z)$（$z\in V\setminus G_{U,N}$）と交わらない。$O':=O\cap\kappa(U)$ は $x$ の開近傍で、$O'\cap V\subseteq P(U,N)$、$O'\cap F\subseteq\kappa(U)\cap F=U\subseteq\operatorname{cl}_F(U)$。よって $x\in O'\subseteq Q(U,N)$。
  6. （和の閉性）$\{(U_\alpha,N_\alpha)\}_{\alpha\in A}\subseteq\Lambda(\mathcal U)$ を任意の添字族（$A=\emptyset$ も許す）とし、$S:=\bigcup_{\alpha\in A}Q(U_\alpha,N_\alpha)$ が $X$ の閉集合であることを示す。$U^*:=\bigcup_\alpha U_\alpha\in\tau_F$ とおく。$\mathcal U$ が $F$ で CP なので $\operatorname{cl}_F(U^*)=\bigcup_\alpha\operatorname{cl}_F(U_\alpha)=S\cap F$。
     - $x\in F\setminus S$ のとき：$x\notin\operatorname{cl}_F(U^*)$ なので、ステップ 2 より $O:=X\setminus\operatorname{cl}_X(\kappa(U^*))$ は $x$ の開近傍である。$S\cap F=\operatorname{cl}_F(U^*)\subseteq\operatorname{cl}_X(\kappa(U^*))$、かつ $P(U_\alpha,N_\alpha)\subseteq\kappa(U_\alpha)\subseteq\kappa(U^*)$ なので $O\cap S=\emptyset$。
     - $v\in V\setminus S$ のとき：各 $\alpha$ で $v\notin P(U_\alpha,N_\alpha)$ なので、$v\in W(z_\alpha)$ を満たす $z_\alpha\in V\setminus G_{U_\alpha,N_\alpha}$ がある。`[D-L1]`(2) より $W(v)\subseteq W(z_\alpha)$ なので $W(v)\cap P(U_\alpha,N_\alpha)=\emptyset$。$W(v)\subseteq V$ でもあるから、$W(v)$ は $v$ の開近傍で $S$ と交わらない。
     
     よって $X\setminus S$ は開である。
  7. （(1)）$|A|=1$ の場合から各 $Q(U,N)$ は閉。CP 性は、任意の部分族の和が閉であることから、$\operatorname{cl}_X(\bigcup\mathcal S)=\bigcup\mathcal S=\bigcup_{Q\in\mathcal S}\operatorname{cl}_X(Q)$ として従う（部分族の各元に代表 $(U,N)$ を 1 つ選んでステップ 6 を使う）。∎

### D-L3
- **主張**: $(X,\tau)$ を $M_3$ 空間（$X=\emptyset$ を許す）、$F\subseteq X$ を $K_H(X)\subseteq F$ を満たす閉集合とする（疎閉性・非空性・$F$ の開基についての仮定はない）。$A_H,K_H,C_{\mathrm{CP}}$ は `[L-0188]` の定義により、$A_H(F),C_{\mathrm{CP}}(F)$ は部分空間 $(F,\tau_F)$ でとる。このとき：
  - (1) $A_H(F)\subseteq A_H(X)$。同値に $K_H(X)\subseteq K_H(F)$。
  - (2) $C_{\mathrm{CP}}(F)\subseteq C_{\mathrm{CP}}(X)$。
  - (3) `Proj.IsM1(F)` ならば `Proj.IsM1(X)`（$R_X(X)=\emptyset$ も成り立つ）。
- **依存**: `[D-L2]`, `[L-0002]`, `[L-0178]`, `[L-0179]`(3), `[L-0192]`(1) 前半, `[L-0205]`(1)
- **証明**:
  1. （CP 開族への変換）**主張 (★)**：$\mathcal U\subseteq\tau_F$ が $F$ で CP ならば、$X$ の開集合の族 $\{B(U,N):(U,N)\in\Lambda(\mathcal U)\}$（$\Lambda(\mathcal U)=\{(U,N)\in\mathcal U\times\tau:\operatorname{cl}_F(U)\subseteq N\}$）が存在し、$X$ で CP であって、すべての $(U,N)$ で $U\subseteq B(U,N)\subseteq N$ かつ $\operatorname{cl}_F(U)\subseteq\operatorname{cl}_X(B(U,N))$ を満たす。
     証明：`[D-L2]` の閉 CP 族 $\mathcal C:=\{Q(U,N)\}$ をとる。`[L-0205]` の仮定を確かめる。$Q=Q(U,N)$ とすると、$K_H(X)\subseteq F$ と `[D-L2]`(2)(3) より
     $$Q\cap K_H(X)\subseteq Q\cap F=\operatorname{cl}_F(U)\subseteq\operatorname{cl}_X(U)\subseteq\operatorname{cl}_X(\operatorname{int}_X(Q)).$$
     これは `[L-0205]` の主張文にある同値な形の仮定である。`[L-0205]`(1) の $W(Q,N)$（$Q\subseteq N$ は `[D-L2]`(2)）を使い、$B(U,N):=W(Q(U,N),N)$ とおく。$U\subseteq\operatorname{int}_X(Q)\subseteq B(U,N)\subseteq N$、$\operatorname{cl}_F(U)\subseteq Q\subseteq\operatorname{cl}_X(B(U,N))$ である。CP 族の部分族なので CP である。
  2. （細分）$x\in F$、$x\in O\in\tau$ とする。`[L-0002]` の正則性より $x\in O_1\subseteq\operatorname{cl}_X(O_1)\subseteq O$ を満たす $O_1\in\tau$ がある。$U\in\tau_F$ が $U\subseteq O_1\cap F$ を満たせば $\operatorname{cl}_F(U)\subseteq\operatorname{cl}_X(O_1)\subseteq O$ なので、$(U,O)\in\Lambda(\mathcal U)$（$U\in\mathcal U$ のとき）である。
  3. （(1)）$p\in A_H(F)$ とし、$\mathcal U\subseteq\tau_F$ をその証拠の CP 族とする（全 $U\in\mathcal U$ で $p\in\operatorname{cl}_F(U)$、かつ $p$ の任意の $F$-開近傍に含まれる $U\in\mathcal U$ がある）。(★) の族 $\{B(U,N)\}$ は CP 開族で、全元で $p\in\operatorname{cl}_F(U)\subseteq\operatorname{cl}_X(B(U,N))$。任意の開近傍 $O\ni p$ に対し、ステップ 2 の $O_1$ について $U\subseteq O_1\cap F$ を満たす $U\in\mathcal U$ をとれば $B(U,O)\subseteq O$。よって $p\in A_H(X)$。同値な形は、$K_H(X)\subseteq F$ なので $p\in K_H(X)$ なら $p\in F$ かつ $p\notin A_H(F)$ となることによる。
  4. （(2)）$p\in C_{\mathrm{CP}}(F)$ とし、$\mathcal U$ を $p$ の $F$ における CP 開近傍基とする。全元で $p\in U\subseteq B(U,N)$ であり、細分性はステップ 3 と同じ論法（ステップ 2 と基の性質）で従う。よって $\{B(U,N)\}$ は $p$ の $X$ における CP 開近傍基である。
  5. （(3)）$\mathcal U=\bigcup_n\mathcal U_n$ を $F$ の $\sigma$-CP 開基とする。各 $\mathcal U_n$ に (★) を適用して CP 開族 $\mathcal B_n$ を得る。$x\in F$、$x\in O\in\tau$ に対し、ステップ 2 の $O_1$ と、$x\in U\subseteq O_1\cap F$ を満たす $U\in\mathcal U_n$（ある $n$）をとれば、$x\in U\subseteq B(U,O)\subseteq O$、$B(U,O)\in\mathcal B_n$。よって $I_X(F)$。
  6. （$X\setminus F$ の点）$X\setminus F$ は開で $K_H(X)$ と交わらないので $X\setminus F\subseteq\operatorname{int}_X(A_H(X))$。`[L-0192]`(1) 前半の $I_X(\operatorname{int}_X(A_H(X)))$ と `[L-0178]`(1) より $I_X(X\setminus F)$。
  7. ステップ 5、6 と `[L-0178]`(2) より $I_X(X)$、すなわち $X$ は $\sigma$-CP 開基を持つ。`[L-0002]` の $T_3$ 性と合わせて `Proj.IsM1(X)`。`[L-0179]`(3) より $R_X(X)=\emptyset$。$F=\emptyset$ のときはステップ 6 だけで足りる。∎

### D-L4
- **主張**: $(X,\tau)$ を $M_3$ 空間、$K:=\operatorname{cl}_X(K_H(X))$（部分空間位相 $\tau_K$）とする。$A_H,K_H,C_{\mathrm{CP}}$ は `[L-0188]`、$R_X(X),R_K(K)$ は `[L-0189]` の定義による。このとき：
  - (1) $K_H(X)\subseteq K_H(K)$ であり、$\operatorname{cl}_K(K_H(K))=K$、$\operatorname{int}_K(A_H(K))=\operatorname{int}_K(C_{\mathrm{CP}}(K))=\emptyset$。
  - (2) `¬Proj.IsM1(X)` ならば $K\neq\emptyset$ かつ `¬Proj.IsM1(K)`。
  - (3) $R_X(X)\subseteq R_K(K)$。
  - (4) 次の (a)(b) は同値である：(a) すべての $M_3$ 空間は $M_1$ である；(b) $\operatorname{cl}_Y(K_H(Y))=Y$ を満たすすべての非空 $M_3$ 空間 $Y$ は $M_1$ である。
  - (5) 次の (a′)(b′) は同値である：(a′) すべての $M_3$ 空間 $X$ で $K_H(X)=\emptyset$；(b′) $\operatorname{cl}_Y(K_H(Y))=Y$ を満たす非空 $M_3$ 空間 $Y$ は存在しない。
- **依存**: `[D-L3]`, `[L-0002]`, `[L-0005]`, `[L-0179]`(3), `[L-0184]`(1), `[L-0188]`(3), `[L-0189]`, `[L-0192]`(1) 前半
- **証明**:
  1. （(1)）$F:=K$ に `[D-L3]`(1) を適用して $K_H(X)\subseteq K_H(K)\subseteq K$。$K$ での閉包をとると、$K_H(X)$ は $K$ で稠密なので $\operatorname{cl}_K(K_H(K))=K$。`[L-0005]` より $K$ は $M_3$ 空間なので、`[L-0184]`(1) を $K$ に適用して $\operatorname{int}_K(A_H(K))=\operatorname{int}_K(C_{\mathrm{CP}}(K))=K\setminus\operatorname{cl}_K(K_H(K))=\emptyset$。
  2. （(2)）$K=\emptyset$ なら $K$ は $M_1$（`SPEC.md` §6 の空空間）なので、どちらの結論も `[D-L3]`(3)（$F:=K$）の対偶から従う。
  3. （(3)）$p\in X\setminus R_K(K)$ とし、$p\notin R_X(X)$ を示す。$p\notin K$ のとき：`[L-0192]`(1) 前半の $R_X(X)\subseteq K$ による。$p\in K$ のとき：$R_K(K)$ の定義より $p\in S\in\tau_K$、$I_K(S)$ を満たす $S$ がある。$S=O\cap K$（$O\in\tau$）と書く。$K$ は $M_3$、$S$ は $K$ の開集合なので、`[L-0189]`(1) より $I_S(S)$、すなわち $S$ は $\sigma$-CP 開基を持ち、`[L-0005]`・`[L-0002]` より $T_3$ なので `Proj.IsM1(S)`。$O$ は `[L-0005]` より $M_3$ で、`[L-0188]`(3) より $K_H(O)=K_H(X)\cap O\subseteq S$、$S$ は $O$ の閉集合である。$O$ と $F:=S$ に `[D-L3]`(3) を適用して $R_O(O)=\emptyset$。`[L-0189]`(2) より $R_X(X)\cap O=R_O(O)=\emptyset$、よって $p\notin R_X(X)$。
  4. （(4)）(a)⟹(b) は特殊化。(b)⟹(a)：$X$ を $M_3$ 空間とする。$K=\emptyset$ なら `[D-L3]`(3)（$F:=\emptyset$）より $X$ は $M_1$。$K\ne\emptyset$ なら (1) より $Y:=K$ は (b) の仮定を満たす $M_3$ 空間なので $M_1$、`[D-L3]`(3) より $X$ は $M_1$。
  5. （(5)）(a′)⟹(b′)：$K_H(Y)=\emptyset$ なら $\operatorname{cl}_Y(K_H(Y))=\emptyset\ne Y$。(b′)⟹(a′)：$K_H(X)\neq\emptyset$ なら $Y:=K$ が (1) より (b′) に反する。∎

## 目標の証明（または反例）

- **(G′) の証明**：`[D-L3]`(3) で $F:=K$ とすればよい（$K_H(X)\subseteq K$、$K$ は閉）。クラス (C) の仮定（$K$ が非空疎閉）は使っていない。
- **(G) について**：証明も反例も得ていない。得たのは次の必要条件である。クラス (C) の $X$ が非 $M_1$ なら、$K$ は非空の非 $M_1$ な $M_3$ 空間で、$K_H(K)$ は $K$ で稠密である（`[D-L4]`(1)(2)）。
- **循環の有無**：`[D-L1]`〜`[D-L4]` は `[L-0109]`・`[L-0126]` を使わない。$K$ の $M_1$ 性は仮定として置いただけで、$X$ から導いてはいない。
- **`[L-0109]`・`[L-0126]` とのつながり**：`[L-0126]` の (1)⟹(2) のうち「$F$ が $M_1$ なら $Z$ が $M_1$」の部分は、$Z\setminus F$ の点が孤立点（ゆえに $A_H(Z)$ の点）なので `[D-L3]`(3) の特別な場合にもなる。逆向き（周囲空間が $M_1$ なら閉部分空間が $M_1$）は `[L-0109]`(ii)(iii) の内容であり、本草稿は何も与えない。
- **ブリーフィングの小問 2**（$K$ が零次元 $M_1$ なら $X$ は $M_1$ か）：肯定。`[D-L3]`(3) の特別な場合で、零次元性は不要である。
- **小問 3**（CP 開族の拡大）：$K_H(X)\subseteq F$ の下で、$F$ の CP 開族 $\mathcal U$ は `[D-L3]` ステップ 1 (★) の意味で $X$ の CP 開族に広げられる。ただし $B(U,N)\cap F=U$ は主張していない（得られるのは $U\subseteq B(U,N)\subseteq N$ と $\operatorname{cl}_F(U)\subseteq\operatorname{cl}_X(B(U,N))$ である）。

## 行き詰まった箇所（あれば）

1. **(G) に残る主張**：`[D-L4]`(2) により、(G) は次の主張 (H) から従う（(H) が (G) から従うかは分からない）。
   > (H) $(Y,\tau_Y)$ が非空 $M_3$ 空間で $\operatorname{cl}_Y(K_H(Y))=Y$ ならば、$Y$ は $M_1$ 空間である。

   $Y$ に `[D-L3]` を再び使おうとすると、$K_H(Y)\subseteq F$ を満たす閉集合 $F$ は $Y$ だけなので情報が増えない。(H) は `[D-L4]`(4) により主問題の肯定命題と同値なので、クラス (C) を (H) 経由で閉じることは主問題を解くことに等しい。
2. **仮定 $K_H(X)\subseteq F$ を外せない理由**：次の主張 (E) を示せなかった。
   > (E) $X$ が $M_3$ 空間、$F\subseteq X$ が閉集合で、$F$ と $X\setminus F$ がともに $M_1$ 空間ならば、$X$ は $M_1$ 空間である。

   `[D-L2]` は (E) の仮定の下でも使え、$X\setminus F$ の部分を含めて閉 CP 族を与える。止まるのは開族への変換である。`[L-0205]` は、$Q$ の点のうち $\operatorname{cl}_X(\operatorname{int}_X Q)$ に入らないものが $\operatorname{cl}_X(Q\cap A_H(X))$ に入ることを要求する。$X\setminus F$ が $M_1$ であることからは、各点の **単一** CP 族が得られない（使用禁止の逆向き）。$\sigma$-CP 族で代用すると、各点で必要な層の番号が $N$ に依存して有界にならず、$G(Q,k)$ による切り落とし（`[L-0205]` の証明ステップ 5(b)）が有限個の層に帰着しない。$F$ が 1 点の場合でも同じ所で止まる。

## 探索の記録（短く）

- **$X\setminus F$ の局所有限な標準被覆（Dugundji 型）で $\kappa(U)$ を近似する**：各 $x\in F$ と開近傍 $O$ に対し、$x$ の近くの被覆元がすべて $O$ に入るような局所有限被覆があれば、CP 開族が直接得られる。しかし $F$ が 1 点のときでも `[X-0080]` の $S_2$ が障害になる。そこで局所有限性を捨て、推移的割当に置き換えた。これが `[D-L1]` である。
- **`[L-0261]` の $1$-CP 外開基と $\kappa(U)$ の交差**：`[X-0008]` により $X\setminus F$ の点で CP 性が保証されない。`[D-L2]` では任意の開集合 $N$ で直接切り、$W$-飽和集合の補集合をとるので、外開基は不要になった。
- **$V_n$ だけを使う割当 $V_{n(z)}(z)\cap E_{n(z)}$**：$F$ から離れた（$n(z)$ が小さい）点の $W(z)$ が $F$ に集積しうるため、`[D-L1]`(3) が示せない。$X\setminus\operatorname{cl}_X(E_{m(z)})$ との交わりを加えて解消した。
- **(E) を使って $R_X(X)$ を超限回反復する**：(E) が示せないため捨てた。
- 計算実験は行っていない。

## 形式化メモ

- `[D-L1]`・`[D-L2]` は初等的で、依存先のうち `[L-0007]`・`[L-0037]`・`[L-0146]` は形式検証済みである。`[L-0013]`（正規性）と `[L-0129]`(1) は未着手だが、`[L-0129]`(1) で必要なのは「$M_2$ ならば列が存在する」の向きだけで、閉 $\sigma$-CP 準基 $\{\mathcal Q_k\}$ から $V_n(z):=X\setminus\bigcup\{Q\in\mathcal Q_k:k\le n,\ z\notin Q\}$ と直接定義できる。
- $n(z)$・$m(z)$ は `Nat.find` で書ける（$n(z)+1=\min\{n:z\notin E_n\}$ と置き換えると扱いやすい）。
- `[D-L2]` の CP 性は「任意の添字族の和が閉」という形で述べると、部分族の代表選択を最後の 1 回にまとめられる。
- `[D-L3]` は `[L-0205]`(1) の形式化が先に必要で、そこが最も重い（`[L-0186]`・`[L-0196]` に依存する）。
- 選択公理は、`[D-L1]` の $E_n$ の選択（`[L-0013]` の写像 $H$ を固定すれば不要）、`[D-L2]` ステップ 7 の代表の選択、および依存補題経由で使う。
