# 草稿 R26-P1
## 結果の分類
部分結果

（標的 (T) は証明も反証もしていない。示したのは、接続部分（(T) ⇒ 可分な $M_3$ 空間は $M_1$。証明には可算閉ネットワークを使う）、(T) の同値な言い換え、稠密集合からの延長がどこで壊れるかの正確な特徴づけ、可算の場合の修復補題である。）

## 目標（明示形）と SPEC との関係
**標的 (T)**：位相空間（`Type 0`）$Y$ が $M_3$（`SPEC.md` §2.6）で、$Y\neq\emptyset$、かつ可算な稠密部分集合 $D$（$\operatorname{cl}_YD=Y$、$D$ は有限または可算無限）を持つならば、$A_H(Y)\neq\emptyset$ である。ここで $A_H$ は [L-0188] の定義による。

**SPEC との関係**：(T) は SPEC §1 の肯定命題 (P) より弱い（(P) ⇒ [L-0285](3) ⇒ (T)）。本草稿の D-L2 により、(T) は「可分な $M_3$ 空間は全て $M_1$」とも「可算ネットワークを持つ $M_3$ 空間は全て $M_1$」とも同値である。(T) だけでは主定理は解けない。(P) を得るには、可分でない $M_3$ 空間の場合（P2 の担当）が別に要る。反証側について：(T) が偽なら、D-L2 により可分な非 $M_1$ の $M_3$ 空間があり、¬P が成り立つ。

## 概略
1. D-L1：可分な $M_3$ 空間は Lindelöf で、閉集合からなる可算ネットワークを持つ。したがって任意の部分空間が可分である（[L-0025](a)、[L-0035]）。
2. D-L2：D-L1 と [L-0285](1)・[L-0281](1) から、(T) ⇔「可分な $M_3$ 空間は全て $M_1$」⇔「可算ネットワークを持つ $M_3$ 空間は全て $M_1$」が出る。これで briefing の「接続」を確かめた。
3. D-L3：開集合族の CP 性は、点ごとの条件「$x\notin\operatorname{cl}\bigcup\{W:x\notin\operatorname{cl}W\}$」と同値である（標準的）。可算ネットワークがあれば、可算部分族で判定してよい。
4. D-L4（本草稿の中心）：正則空間 $Y$、稠密集合 $D$、$p\in Y$ について、$p\in A_H(Y)$ は、$D$ の開集合の族 $\mathcal U$ で (a) $p\in\operatorname{cl}_YU$、(b) 近傍性、(c) $D$ で CP、(d) $Y\setminus D$ の各点 $x$ で $x\notin\operatorname{cl}_Y\bigcup\{U:x\notin\operatorname{cl}_YU\}$ を満たすものの存在と同値である。延長は $E(U)=Y\setminus\operatorname{cl}_Y(D\setminus U)$ でとり、壊れうるのは (d) だけである。
5. D-L5：$p$ に、$p$ を閉包に含む開集合からなる可算な局所 π-族があれば（$\pi_{\mathrm{cl}}(p,Y)\le\aleph_0$）、$p\in A_H(Y)$ である。σ-CP π-基は仮定しない。
6. 系：(T) の反例 $Y$ があれば、$Y$ は非可算で、第一類で、可算ネットワークを持ち、全ての点で $\pi_{\mathrm{cl}}(p,Y)\ge\aleph_1$ となる。
7. 壊れる箇所：[L-0021] の証明は、ステップ 3・5・7 で点 $z$ の番号 $f(z)$ を使って点有限性を得ている。$Y\setminus D$ の点には番号がない。そのため $D$ の証人は (d) を満たすとは限らない（例 D-E1）。可算族なら D-L5 の切り詰めで修復できるが、非可算族には効かない。

## 補題と証明

### D-L1
- **主張**：$(Y,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6）とし、可算な稠密部分集合 $D$ を持つとする（$Y=\emptyset$ のときは $D=\emptyset$）。このとき次が成り立つ。
  (a) $Y$ の任意の開被覆 $\mathcal W$ は可算な部分被覆を持つ。
  (b) 閉集合からなる可算族 $\mathcal N'$ で、任意の $p\in O\in\tau$ に対し $p\in N\subseteq O$ となる $N\in\mathcal N'$ があるもの（可算閉ネットワーク）が存在する。
  (c) 任意の部分集合 $A\subseteq Y$ について、$\mathcal N'_A:=\{N\cap A:N\in\mathcal N'\}$ は部分空間 $A$ の可算ネットワークであり、$A$ は可分である（$A$ の可算部分集合で $A$ において稠密なものがある）。
- **重複点検**：新規。台帳に「可算ネットワーク」「Lindelöf」を含む主張はない（`ledger/ledger.jsonl` を検索した）。
- **依存**：[L-0025](a)、[L-0035]
- **証明**：
  1. (a)：$\mathcal W$ を開被覆とする。[L-0025](a) により局所有限な開精密化 $\mathcal O$ がある。$\mathcal O^+:=\{O\in\mathcal O:O\neq\emptyset\}$ とおく。$O\in\mathcal O^+$ は空でない開集合なので、$D$ の稠密性から $O\cap D\neq\emptyset$ である。各 $d\in D$ には、有限個の $O\in\mathcal O$ としか交わらない開近傍 $Q_d$ がある（局所有限性）。したがって $\{O\in\mathcal O:d\in O\}$ は有限である。よって $\mathcal O^+=\bigcup_{d\in D}\{O\in\mathcal O:d\in O\}$ は可算個の有限集合の和なので可算である。各 $O\in\mathcal O^+$ に対し、$O\subseteq W_O$ となる $W_O\in\mathcal W$ を一つ選ぶ（精密化の定義）。任意の $y\in Y$ はある $O\in\mathcal O$ に属し、その $O$ は空でないから $O\in\mathcal O^+$ である。よって $y\in W_O$ となり、$\{W_O:O\in\mathcal O^+\}$ は可算な部分被覆である。
  2. (b)：[L-0035] により $\mathcal N=\bigcup_r\mathcal N_r$ がある。各 $\mathcal N_r$ は離散な閉集合族で、$\mathcal N$ はネットワークである。$r$ を固定する。各 $z\in Y$ に対し、$\{N\in\mathcal N_r:O_z\cap N\neq\emptyset\}$ の濃度が 1 以下になる開近傍 $O_z$ がある。$\{O_z\}_z$ は開被覆なので、(a) により可算部分被覆 $\{O_{z_j}\}_{j\in J}$（$J\subseteq\mathbb N$）がある。空でない $N\in\mathcal N_r$ をとると、ある $y\in N$ がある $O_{z_j}$ に属するので、$\{j:N\cap O_{z_j}\neq\emptyset\}$ は空でない。その最小元を $j(N)$ とおく。$j(N)=j(N')$ なら $N$ と $N'$ はともに $O_{z_{j(N)}}$ と交わるので、濃度の条件から $N=N'$ である。よって $N\mapsto j(N)$ は単射で、$\mathcal N_r$ の空でない元は可算個しかない。そこで $\mathcal N':=\{N\in\bigcup_r\mathcal N_r:N\neq\emptyset\}$ とおくと、$\mathcal N'$ は可算である。$p\in O\in\tau$ に対し [L-0035] が与える $N$ は $p$ を含むから空でなく、$N\in\mathcal N'$ である。各元は閉集合である。
  3. (c)：$\mathcal N'_A$ は可算である。$A$ の開集合 $V=O\cap A$（$O\in\tau$）と $p\in V$ をとる。2 により $p\in N\subseteq O$ となる $N\in\mathcal N'$ があり、$p\in N\cap A\subseteq V$ となる。空でない各 $M\in\mathcal N'_A$ から点 $a_M\in M$ を一つ選び、$E:=\{a_M\}$ とおく（可算）。$A$ の空でない開集合 $V$ は点 $p$ を含む。上の議論から $p\in M\subseteq V$ となる $M\in\mathcal N'_A$ があり、$a_M\in V$ となる。よって $E$ は $A$ で稠密である。$A=\emptyset$ のときは $E=\emptyset$ でよい。

### D-L2
- **主張**：位相空間は `Type 0` とする。次の 3 命題は同値である。
  (T) 空でない可分な $M_3$ 空間 $Y$ は全て $A_H(Y)\neq\emptyset$ を満たす。
  (S) 可分な $M_3$ 空間は全て $M_1$ 空間（`Proj.IsM1`）である。
  (N) 可算ネットワーク（D-L1(b) の意味。閉集合からなる必要はない）を持つ $M_3$ 空間は全て $M_1$ 空間である。
  さらに、個々の可分な $M_3$ 空間 $X$ について、「$X$ の空でない全ての閉部分空間 $C$ で $A_H(C)\neq\emptyset$」ならば $X$ は $M_1$ である。
- **重複点検**：(T)⇒(S) の部分は [L-0285](1) と [L-0281](1) の組合せに D-L1(c) を加えたもので、新規である（[L-0285](2)(3) は可分性を扱っていない）。
- **依存**：D-L1、[L-0005]、[L-0285](1)、[L-0281](1)
- **証明**：
  1. 後半の主張：可分な $M_3$ 空間 $X$ がその仮定を満たすとし、$K_H(X)\neq\emptyset$ と仮定して $s\in K_H(X)$ をとる。[L-0285](1) により、閉集合 $C$ で $s\in C\subseteq K_H(X)$、$A_H(C)=\emptyset$ となるものがある。$C\ni s$ なので $C$ は空でない閉部分空間であり、仮定 $A_H(C)\neq\emptyset$ に反する。よって $K_H(X)=\emptyset$ で、[L-0281](1) により $X$ は $M_1$ である。
  2. (T)⇒(S)：$X$ を可分な $M_3$ 空間とする。$X=\emptyset$ なら [L-0281](1) により $M_1$ である（$K_H(\emptyset)=\emptyset$）。空でない閉部分空間 $C$ は [L-0005] により $M_3$ で、D-L1(c)（$A=C$）により可分である。よって (T) から $A_H(C)\neq\emptyset$ となり、1 から $X$ は $M_1$ である。
  3. (S)⇒(T)：$Y$ が空でない可分な $M_3$ 空間なら、(S) により $M_1$ である。[L-0281](1) から $K_H(Y)=\emptyset$ となり、$A_H(Y)=Y\neq\emptyset$ である。
  4. (S)⇔(N)：可算ネットワーク $\mathcal M$ を持つ空間は可分である（D-L1(c) の 3 の議論は $\mathcal M$ の閉性も $M_3$ 性も使わない。各空でない $M\in\mathcal M$ から一点ずつ選べばよい）。よって (S)⇒(N) が出る。逆に、可分な $M_3$ 空間は D-L1(b) により可算ネットワークを持つので、(N)⇒(S) が出る。

### D-L3
- **主張**：$Y$ を位相空間、$\mathcal A$ を $Y$ の部分集合族とする。
  (1) $\mathcal A$ が CP であることは、全ての $x\in Y$ について $x\notin\operatorname{cl}\bigcup\mathcal A_x$（$\mathcal A_x:=\{A\in\mathcal A:x\notin\operatorname{cl}A\}$）が成り立つことと同値である。
  (2) $Y$ が可算ネットワーク $\mathcal M$ を持ち、$\mathcal A$ の元が全て開集合ならば、任意の $\mathcal S\subseteq\mathcal A$ に対し $\bigcup\mathcal S=\bigcup\mathcal S_0$ となる可算な $\mathcal S_0\subseteq\mathcal S$ がある。したがって $\mathcal A$ が CP であることは、全ての可算部分族が CP の等式を満たすことと同値である。
- **重複点検**：(1) は CP 族の標準的な点ごとの特徴づけである [標準: CP 族の点ごとの判定]（台帳内の同型の主張は見つけていない）。(2) は新規の小補題である。
- **依存**：なし
- **証明**：
  1. (1)⇒：$\mathcal A$ が CP なら、$\operatorname{cl}\bigcup\mathcal A_x=\bigcup_{A\in\mathcal A_x}\operatorname{cl}A$ であり、右辺は $x$ を含まない。
  2. (1)⇐：$\mathcal S\subseteq\mathcal A$、$x\in\operatorname{cl}\bigcup\mathcal S$ とする。$\bigcup\mathcal S=\bigcup(\mathcal S\cap\mathcal A_x)\cup\bigcup(\mathcal S\setminus\mathcal A_x)$ であり、2 個の和の閉包は閉包の和なので、$x\in\operatorname{cl}\bigcup(\mathcal S\cap\mathcal A_x)$ か $x\in\operatorname{cl}\bigcup(\mathcal S\setminus\mathcal A_x)$ のどちらかが成り立つ。前者の集合は $\operatorname{cl}\bigcup\mathcal A_x$ に含まれ、仮定によりこれは $x$ を含まない。よって後者が成り立ち、とくに $\mathcal S\setminus\mathcal A_x\neq\emptyset$ である。その元 $A$ は $x\in\operatorname{cl}A$ を満たす。逆向きの包含 $\bigcup\operatorname{cl}A\subseteq\operatorname{cl}\bigcup\mathcal S$ は常に成り立つ。
  3. (2)：$V:=\bigcup\mathcal S$ とおく。$\{M\in\mathcal M:\exists S\in\mathcal S,\ M\subseteq S\}$ の各 $M$ に対し、$M\subseteq S_M$ となる $S_M\in\mathcal S$ を一つ選ぶ。$v\in V$ なら $v\in S$ となる $S\in\mathcal S$ があり、$S$ は開なので、ネットワークの性質から $v\in M\subseteq S$ となる $M\in\mathcal M$ がある。すると $v\in S_M$ である。よって $\mathcal S_0:=\{S_M\}$ は可算で、$\bigcup\mathcal S_0=V$ となる。このとき $\operatorname{cl}\bigcup\mathcal S=\operatorname{cl}\bigcup\mathcal S_0$ である。$\mathcal S_0$ が CP の等式を満たせば、これは $\bigcup_{\mathcal S_0}\operatorname{cl}S\subseteq\bigcup_{\mathcal S}\operatorname{cl}S$ に等しい。

### D-L4（稠密集合による $A_H$ の判定。延長が壊れる場所）
- **主張**：$(Y,\tau)$ を正則空間（`SPEC.md` §2.1 の意味の正則性だけを使う）、$D\subseteq Y$ を稠密集合（$\operatorname{cl}_YD=Y$）、$p\in Y$ とする。$D$ には部分空間位相を入れる。$D$ の開集合 $U$ に対し $E(U):=Y\setminus\operatorname{cl}_Y(D\setminus U)$ とおく。このとき次が成り立つ。
  (0) $E(U)$ は $Y$ の開集合で、$U\subseteq E(U)$、$E(U)\cap D=U$、$E(U)\subseteq\operatorname{cl}_YU$ を満たす。とくに $\operatorname{cl}_YE(U)=\operatorname{cl}_YU$ である。
  (1) 次の 2 条件は同値である。
   (i) $p\in A_H(Y)$。
   (ii) $D$ の開集合からなる族 $\mathcal U$ で、次の (a)〜(d) を満たすものがある。
    (a) 全ての $U\in\mathcal U$ で $p\in\operatorname{cl}_YU$。
    (b) $p$ の $Y$ における任意の開近傍 $O$ に対し、$U\subseteq O$ となる $U\in\mathcal U$ がある。
    (c) $\mathcal U$ は $D$ で CP である。すなわち全ての $\mathcal S\subseteq\mathcal U$ で $\operatorname{cl}_D\bigcup\mathcal S=\bigcup_{U\in\mathcal S}\operatorname{cl}_DU$。
    (d) 全ての $x\in Y\setminus(D\cup\{p\})$ で $x\notin\operatorname{cl}_Y\bigcup\{U\in\mathcal U:x\notin\operatorname{cl}_YU\}$。
  (2) (ii) が成り立てば $\{E(U):U\in\mathcal U\}$ は (i) の証人である。(i) の証人 $\mathcal W$ があれば $\mathcal U:=\{W\cap D:W\in\mathcal W\}$ は (ii) を満たし、このとき (d) は $x\in D\cup\{p\}$ を含む全ての $x\in Y$ で成り立つ。
- **重複点検**：(i)⇒(ii) は [L-0250](1)(3) から直ちに出る部分を含む。(ii)⇒(i)（$Y\setminus D$ 上の条件 (d) を付け加えれば延長できること）と、条件が (d) に集約されることは新規である。[L-0250] は向きが $Z\to D$ だけである。
- **依存**：D-L3(1)、[標準: 部分空間の閉包 $\operatorname{cl}_DA=\operatorname{cl}_YA\cap D$（$A\subseteq D$）]
- **証明**：
  1. (0)：$D\setminus U$ の $Y$ での閉包は閉集合なので、$E(U)$ は開である。$U$ は $D$ で開だから、$U=V\cap D$ となる $V\in\tau$ がある。$V\cap(D\setminus U)=\emptyset$ なので $V\cap\operatorname{cl}_Y(D\setminus U)=\emptyset$ となり（$V$ は開）、$U\subseteq V\subseteq E(U)$ である。$x\in E(U)\cap D$ なら $x\notin D\setminus U$ なので $x\in U$ である。よって $E(U)\cap D=U$ となる。$E(U)$ は開で $D$ は稠密なので、$E(U)\subseteq\operatorname{cl}_Y(E(U)\cap D)=\operatorname{cl}_YU$ である。（開集合 $G$ について $G\subseteq\operatorname{cl}(G\cap D)$：$g\in G$ の任意の開近傍 $N$ について、$N\cap G$ は空でない開集合なので $D$ と交わる。）
  2. (ii)⇒(i)：$\mathcal W:=\{E(U):U\in\mathcal U\}$ とおく。(0) より $E(U)\cap D=U$ なので、$U\mapsto E(U)$ は単射である。したがって $\mathcal W$ の部分族は $\mathcal U$ の部分族 $\mathcal S$ と一対一に対応する。
     2a. $\mathcal W$ は開集合からなる（(0)）。
     2b. $p\in\operatorname{cl}_YE(U)=\operatorname{cl}_YU$（(0) と (a)）。
     2c. $p\in O\in\tau$ とする。正則性から $p\in O'\subseteq\operatorname{cl}O'\subseteq O$ となる開集合 $O'$ がある。(b) を $O'$ に使うと $U\subseteq O'$ となる $U\in\mathcal U$ があり、(0) より $E(U)\subseteq\operatorname{cl}_YU\subseteq\operatorname{cl}O'\subseteq O$ となる。
     2d. CP 性：$\mathcal S\subseteq\mathcal U$ とする。(0) より $\bigcup_{\mathcal S}U\subseteq\bigcup_{\mathcal S}E(U)\subseteq\bigcup_{\mathcal S}\operatorname{cl}_YU\subseteq\operatorname{cl}_Y\bigcup_{\mathcal S}U$ なので、$\operatorname{cl}_Y\bigcup_{\mathcal S}E(U)=\operatorname{cl}_Y\bigcup_{\mathcal S}U$ である。$x$ をこの集合の点とし、$x\in\operatorname{cl}_YU=\operatorname{cl}_YE(U)$ となる $U\in\mathcal S$ があることを示す。
       - $x\in D$ の場合：$x\in\operatorname{cl}_Y\bigcup\mathcal S\cap D=\operatorname{cl}_D\bigcup\mathcal S=\bigcup_{\mathcal S}\operatorname{cl}_DU$（(c)）。よってある $U\in\mathcal S$ で $x\in\operatorname{cl}_DU\subseteq\operatorname{cl}_YU$ となる。
       - $x=p$ の場合：$\mathcal S\neq\emptyset$ である（$\operatorname{cl}\emptyset=\emptyset$）。任意の $U\in\mathcal S$ が (a) により $p\in\operatorname{cl}_YU$ を満たす。
       - $x\in Y\setminus(D\cup\{p\})$ の場合：$\mathcal U_x:=\{U\in\mathcal U:x\notin\operatorname{cl}_YU\}$ とおく。D-L3(1) の 2 と同じ論法を使う。$\bigcup\mathcal S$ を $\bigcup(\mathcal S\cap\mathcal U_x)$ と $\bigcup(\mathcal S\setminus\mathcal U_x)$ に分ける。前者の閉包は $\operatorname{cl}_Y\bigcup\mathcal U_x\not\ni x$（(d)）に含まれるので、$x\in\operatorname{cl}_Y\bigcup(\mathcal S\setminus\mathcal U_x)$ である。とくに $\mathcal S\setminus\mathcal U_x\neq\emptyset$ で、その元 $U$ は $x\in\operatorname{cl}_YU$ を満たす。
       3 つの場合は $Y$ を覆い尽くしている。よって $\mathcal W$ は CP で、2a〜2c と合わせて $p\in A_H(Y)$ の証人になる（[L-0188] の定義）。
  3. (i)⇒(ii)：$\mathcal W$ を証人とし、$\mathcal U:=\{W\cap D:W\in\mathcal W\}$ とおく。各元は $D$ で開である。
     3a. 開集合 $W$ と稠密な $D$ について $\operatorname{cl}_Y(W\cap D)=\operatorname{cl}_YW$ が成り立つ（1 の括弧内の議論、または [L-0250](1)）。よって (a) が成り立つ。
     3b. (b)：$W\subseteq O$ なら $W\cap D\subseteq O$ である。
     3c. $\mathcal S\subseteq\mathcal U$ をとる。各 $U\in\mathcal S$ に対し、$W_U\cap D=U$ となる $W_U\in\mathcal W$ を一つ選ぶ。$\bigcup_{\mathcal S}U=(\bigcup W_U)\cap D$ で、$\bigcup W_U$ は開である。よって 3a と $\mathcal W$ の CP 性から、$\operatorname{cl}_Y\bigcup_{\mathcal S}U=\operatorname{cl}_Y\bigcup W_U=\bigcup\operatorname{cl}_YW_U=\bigcup_{\mathcal S}\operatorname{cl}_YU$ である。つまり $\mathcal U$ は $Y$ の部分集合族として CP である。これを $D$ と交わらせると (c) が出る。D-L3(1) を使うと、全ての $x\in Y$ で (d) の式が出る。

### D-L5（可算な $\pi_{\mathrm{cl}}$ なら $A_H$ に入る）
- **主張**：$(Y,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6）、$p\in Y$ とする。開集合の可算族 $\mathcal P$（有限を許す）で、全ての $P\in\mathcal P$ が $p\in\operatorname{cl}P$ を満たし、$p$ の任意の開近傍 $O$ が $P\subseteq O$ となる $P\in\mathcal P$ を含むものがあるとする（[L-0284] の記号では $\pi_{\mathrm{cl}}(p,Y)\le\aleph_0$）。このとき $p\in A_H(Y)$ である。
- **重複点検**：[L-0284](2) は、$p$ の近傍が σ-CP π-基を持つことを仮定して、$\pi_{\mathrm{cl}}(p,X)<\mathfrak d$ から $p\in A_H$ を出す。本補題は可算の場合について π-基の仮定を外したもので、新規である。[L-0054]（第一可算点）を含む。
- **依存**：`SPEC.md` §2.6 の定義のみ（$T_1$ と層化の条件 (i)）
- **証明**：
  1. $Y$ 自身が $p$ の開近傍なので $\mathcal P\neq\emptyset$ である。全射 $\mathbb N\to\mathcal P$、$k\mapsto P_k$ をとる（重複を許す）。
  2. $T_1$ 性から $U:=Y\setminus\{p\}$ は開である。層化 $S$ について $U_n:=S(U)(n)$ とおくと、§2.6(i) により $U=\bigcup_nU_n=\bigcup_n\operatorname{cl}U_n$ である。$G_n:=Y\setminus\operatorname{cl}U_n$ は開で、$\operatorname{cl}U_n\subseteq U$ なので $p\in G_n$ である。$G'_n:=\bigcap_{j\le n}G_j$ は開で、$p\in G'_n$、$G'_{n+1}\subseteq G'_n$ を満たす。$U_n$ は開なので、$\operatorname{cl}G'_n\subseteq\operatorname{cl}G_n\subseteq Y\setminus U_n$ である。よって $\bigcap_n\operatorname{cl}G'_n\subseteq Y\setminus\bigcup_nU_n=\{p\}$ となる。
  3. $W_k:=P_k\cap G'_k$ とおき、$\mathcal W:=\{W_k:k\in\mathbb N\}$ とする。各 $W_k$ は開である。$p$ の任意の開近傍 $N$ について、$N\cap G'_k$ は $p$ の開近傍で、$p\in\operatorname{cl}P_k$ なので $P_k$ と交わる。よって $p\in\operatorname{cl}W_k$ である。$p\in O\in\tau$ なら $P_k\subseteq O$ となる $k$ があり、$W_k\subseteq P_k\subseteq O$ となる。
  4. CP 性：$\mathcal S\subseteq\mathcal W$、$x\in\operatorname{cl}\bigcup\mathcal S$ とする。$I:=\{k:W_k\in\mathcal S\}$ とおくと $\bigcup\mathcal S=\bigcup_{k\in I}W_k$ である。
     - $x=p$ の場合：$\mathcal S\neq\emptyset$ で、どの元も 3 により $p$ を閉包に含む。
     - $x\neq p$ の場合：2 により $x\notin\operatorname{cl}G'_N$ となる $N$ がある。$k\ge N$ なら $W_k\subseteq G'_k\subseteq G'_N$ なので、$\operatorname{cl}\bigcup_{k\in I,k\ge N}W_k\subseteq\operatorname{cl}G'_N\not\ni x$ である。$\bigcup\mathcal S=\bigcup_{k\in I,k<N}W_k\cup\bigcup_{k\in I,k\ge N}W_k$ であり、2 個の和の閉包は閉包の和なので、$x\in\operatorname{cl}\bigcup_{k\in I,k<N}W_k=\bigcup_{k\in I,k<N}\operatorname{cl}W_k$ となる（有限和）。よってある $k\in I$ で $x\in\operatorname{cl}W_k$ である。
     以上で $\mathcal W$ は [L-0188] の意味の証人になり、$p\in A_H(Y)$ である。

### 例 D-E1（D-L4 の (d) が実際に壊れる例。(T) の反例ではない）
$Y=\mathbb R$、$D=\mathbb Q$、$p=0$ とする。$b_n:=\sqrt2/n$、$\alpha:=2\sqrt2$、$a_n:=\alpha+\sqrt2/n$（$n\ge1$。いずれも無理数で、$a_n\downarrow\alpha$）とおき、
$U_n:=(-b_n,b_n)\cap\mathbb Q$、$V_n:=\bigl((-b_1,b_1)\cup(a_{n+1},a_n)\bigr)\cap\mathbb Q$、$\mathcal U:=\{U_n\}\cup\{V_n\}$ と定める。
- (a)(b) は成り立つ（$U_n\to0$）。
- (c)：部分族の和は $T\cap\mathbb Q$ の形をしている。ここで $T$ は区間 $(-b_m,b_m)$ と $(a_{n+1},a_n)$（$n\in I$）の和である。$\operatorname{cl}_{\mathbb R}T\setminus T$ は端点と $\alpha$ に含まれ、これらは全て無理数なので、$\operatorname{cl}_{\mathbb Q}(T\cap\mathbb Q)=T\cap\mathbb Q$ となる。よって CP である。
- (d) は $x=\alpha\in Y\setminus D$ で壊れる。$\alpha\in\operatorname{cl}_{\mathbb R}\bigcup_nV_n$ だが、$\operatorname{cl}V_n=[-b_1,b_1]\cup[a_{n+1},a_n]\not\ni\alpha$ である。
- この $\mathcal U$ は可算なので、D-L5 の切り詰め $V_n\cap G'_k$ で修復できる（$\mathbb R$ は $M_1$ なので当然である）。[計算] は使っていない。全て手計算で確かめた。

## 目標の証明（または反例）
(T) の証明も反例も得ていない。得たのは次の通りである。

1. **接続（briefing の依頼事項）**：D-L2 により、(T) ⇒「可分な $M_3$ 空間は全て $M_1$」が成り立つ。[L-0285](1) の $C$ が可分であることの根拠は D-L1(c) である。$M_3$ 空間でパラコンパクト性 [L-0025](a) を使うと、可分性から Lindelöf 性が出る（D-L1(a)）。Lindelöf 性があると、[L-0035] の σ-離散閉ネットワークは可算になる（D-L1(b)）。可算ネットワークは部分空間に遺伝し、可分性を与える。よって briefing の小さな問い 1 の答えは「はい」である。
2. **(T) の同値形**：(T) ⇔ (S) ⇔ (N)（D-L2）。(T) が偽なら、反例 $Y$ を、可算閉ネットワークを持つものとして（D-L1）、また $Y$ の閉部分空間として（[L-0285](1)）とれる。さらに次が成り立つ。
   - $Y$ は非可算である（[L-0021] と [L-0281](1)、または [L-0266](1)）。
   - $Y$ は第一類である（[L-0236](1)）。
   - 全ての $p\in Y$ で $\pi_{\mathrm{cl}}(p,Y)\ge\aleph_1$ である（D-L5 の対偶）。とくに $A_H(Y)=\emptyset$ の証人候補 $\mathcal U$ で (a)(b) を満たすものは、どれも非可算である。
   これは「反例の条件の絞り込み」であり、反例の存在は主張しない。
3. **延長が壊れる場所（briefing の「示せない場合」）**：D-L4 により、$p\in A_H(Y)$ は、$D$ の族について (a)(b)(c)(d) が成り立つことと同値である。(a)(b)(c) は $D$ の中の条件で、壊れうるのは $Y\setminus(D\cup\{p\})$ の点 $x$ での条件 (d)「$x\notin\operatorname{cl}_Y\bigcup\{U\in\mathcal U:x\notin\operatorname{cl}_YU\}$」だけである。$Y$ が可算ネットワークを持てば、D-L3(2) によりこれは「$x\notin\operatorname{cl}_YU_k$（全ての $k$）となる任意の列 $U_k\in\mathcal U$ で $x\notin\operatorname{cl}_Y\bigcup_kU_k$」と同値である。
   - [L-0021] の証人の中で壊れる段は次の通りである。[L-0021] の証明は、点有限性（ステップ 5：$K^*(n,z)\subseteq\{y:f(y)\le f(z)\}$）と $C^*_n(U)$ の開性（ステップ 7：$F_1=\{y\in F:f(y)\le f(z)\}$ が有限）を、点 $z$ の番号 $f(z)$ によって得ている。$D$ の CP 性はこの二つから出る。$x\in Y\setminus D$ には番号がないので、$\{\operatorname{cl}_Yh^*(n,y):y\in D\}$ が $x$ で点有限になる保証はない（ステップ 2・4 の clopen 集合の選び方は任意で、$x$ を端点に持つ選び方を禁じていない）。この点で (d) が保証されなくなる。ただし、「[L-0021] のどの選び方でも (d) が壊れる空間がある」とは示していない。
   - 一般の $D$ の証人について：例 D-E1 では、$p$ から離れた点 $x$ に $D$ の元の「余分な部分」が集積して、(d) が壊れた。可算族なら、D-L5 の $G'_k$ による切り詰めで、$p$ 以外の点での集積は常に除ける。しかし (T) の反例では、D-L5 により (a)(b) を満たす族は必ず非可算である。そのため、$\mathbb N$ で添字付けた切り詰め $G'_k$ を族の元に割り当てる方法（各元の段数を決める方法）がなく、この修復は届かない。briefing の問い 2 は、D-L4 によりその $p$ で $p\in A_H(Y)$ が成り立つことと同値であり、未解決のまま残る。問い 3 も未解決である。

## 行き詰まった箇所（あれば）
**必要だが示せなかった主張**（(T) と同値。D-L4 による）：
> $Y$ を空でない $M_3$ 空間で、可算な稠密集合 $D$ を持つとする。このとき、ある $p\in Y$ と、$D$ の開集合の族 $\mathcal U$ で次を満たすものがある。(a) 全ての $U\in\mathcal U$ で $p\in\operatorname{cl}_YU$。(b) $p$ の任意の開近傍が $\mathcal U$ のある元を含む。(c) $\mathcal U$ は $D$ で CP。(d) 全ての $x\in Y\setminus(D\cup\{p\})$ で $x\notin\operatorname{cl}_Y\bigcup\{U\in\mathcal U:x\notin\operatorname{cl}_YU\}$。

何が足りないか：
- (a)(b)(c) は [L-0021] から得られる（$p\in D$ にとる。[L-0021] と [L-0281](1) から $p\in C_{\mathrm{CP}}(D)$）。しかし [L-0021] の構成は、$D$ の点の番号を使って可算個の要請だけを満たすものである。(d) は $Y\setminus D$ の非可算個の点への要請である。
- 可算族で済むのは $\pi_{\mathrm{cl}}(p,Y)\le\aleph_0$ の場合で、これは D-L5 で解決する。反例の候補は、全ての点で $\pi_{\mathrm{cl}}$ が非可算なものに限られる。
- 第一類であること（[L-0236](1)）のほかに、$Y\setminus D$ の点の「数え上げ」の代わりになる構造が必要である。可算閉ネットワーク $\mathcal N'$（D-L1）は使える候補だが、$\mathcal N'$ の元に沿って (d) を段ごとに満たす方法は見つけていない。

## 探索の記録（短く）
- D の証人を $E(U)$ でそのまま延ばす方法：$\mathbb Q\subseteq\mathbb R$ で (d) が壊れる（D-E1）。延長の仕方によらず閉包は同じなので（D-L4(0)）、延長の仕方を工夫しても直らない。族の選び方の問題に帰着する。
- 証人を $p$ の $G_\delta$ 列 $G'_k$ で切り詰める方法：可算族では有効だった（D-L5）。非可算族では、元に段数を割り当てる手段がなく、捨てた。
- $\pi_{\mathrm{cl}}<\mathfrak d$ と [L-0284](2) を使う方法：σ-CP π-基の存在を途中の標的にすることになり、briefing の制約に反する。また $C_k(\mathbb P)$ のような可算ネットワークを持つ空間では、$\pi_{\mathrm{cl}}$ が $\mathfrak d$ 以上になりうると推測する（位相群では π-指標と指標が一致するという記憶に基づく。[要確認]、未検証）。そのため一般の方法にならないと判断した。
- 計算実験は行っていない（主張はすべて手で検証できる大きさだった）。

## 形式化メモ
- D-L1：`TopologicalSpace.SeparableSpace`、`LocallyFinite`、Lindelöf は `LindelofSpace`／`IsLindelof`（Mathlib にあると記憶。宣言名は未検索）。ネットワークは Mathlib にないと思われるので、自前で定義する。[L-0025](a)、[L-0035] は形式検証済みなので、それらの Lean 宣言を引けばよい。
- D-L2：[L-0285](1)、[L-0281](1) は未形式化なので、形式化は「条件付き」になる。
- D-L4：$E(U)$ は `(closure (Subtype.val '' (Uᶜ)))ᶜ` の形になる。`Subtype` の閉包と全体の閉包の対応（`closure_subtype` 系、`embedding_subtype_val`）が要る。部分族と元の対応では、$U\mapsto E(U)$ の単射性を使う。
- D-L5：短く、形式化しやすい。`Proj.IsM3` の層化から $G'_n$ を作る部分は、`Finset.range` 上の `⋂` でよい。
