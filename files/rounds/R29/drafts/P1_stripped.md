# 草稿 R29-P1
## 結果の分類
部分結果（第 1 段は完全な証明。第 2 段は未達で、部分結果と失敗報告）

## 目標（明示形）と SPEC との関係

記号。$Y$ は位相空間（`Type 0`）、$I:=\{y\in Y:\{y\}\text{ は開}\}$、$M:=Y\setminus I$。CP は閉包保存。$A_H$、$K_H$ は [L-0188] の定義。開集合 $O$ と $p\in\operatorname{cl}O\setminus O$ について「$(O,p)$ で (P)」は [L-0320] の定義（方向ファイルの定義と同文）。$X$ が (P) を持つとは、全ての開集合 $O$ と全ての $p\in\operatorname{cl}O\setminus O$ で $(O,p)$ の (P) が成り立つこと。

- **(H15)（仮定。台帳の補題ではない）**：(P) を持つ $M_3$ 空間は $M_1$ である。出典：Mizokami–Shimane 2000, Topology Appl. 105, Thm 15 [要確認]。原論文は未読（literature/requests/Q-0027.md、Q-0029.md の二次資料による）。
- **第 1 段**：(H15) のもとで、命題 $\Phi$「全ての $M_3$ 空間は $M_1$」と命題 $\Psi$「$\operatorname{cl}I=Y$ を満たす全ての $M_3$ 空間 $Y$ は $M_1$」は同値。
- **第 2 段**：$\Psi$ そのもの。

SPEC との関係：$\Phi$ は SPEC §1 の肯定命題そのもの。第 1 段により、(H15) のもとで第 2 段は主定理と**同値**。さらに (H15) を使わなくても、[L-0320]（(a)⇔(b)）により $\Psi$ は「全ての $M_3$ 空間が (P) を持つ」と同値である（下の D-L1(2)）。文献側では「全ての $M_3$ 空間が (P) を持つ」は Ceder の問題と同値と報告されている（[文献: Mizokami 2003, arXiv:math/0312457, Cor. 1.2][要確認、Q-0029 の二次資料]）。したがって第 2 段は未解決問題の全体と同じ強さで、この枠での決着は期待していなかった。

## 概略（5〜10行）
1. 第 1 段は [L-0320] から 3 行で出る（D-L1）。文献側の (P) と [L-0320] の (P) の照合も記す。
2. 第 2 段については、R25-P2 の「管」構成を一般化し、**どの段付け関数 $\nu$ を使っても管は漏れない**（和の閉包の $M$ での跡が元の閉集合の和に収まる）ことを証明した（D-L2）。R25-P2 では「CP は保てる見込み」で止まっていた部分である。
3. その結果、第 2 段の困難は「管が元の閉集合を覆う」という被覆条件 (C) 一点に集約される：$M$ の閉 σ-CP 準基の全ての元で (C) が成り立てば $Y$ は $M_1$（D-L3）。
4. (C) は空間だけでは決まらず、層化と $\nu$ の選び方に依存する：距離化可能な具体的な $Y$ で、自然な選び方では全ての管が空になり、別の $\nu$ では全ての閉集合が覆われる（D-L4）。ブリーフィングの小問 1 への回答（両立しないのは選び方であって、この例では空間ではない）。
5. 副産物として、R25-P2 の D-L1（$E\subseteq I$ なら $A_H(\operatorname{cl}E\setminus E)\subseteq A_H(Y)$）を台帳の補題だけから証明し直した（D-L5）。また $A_H$ が「1 点だけを足す閉包」で閉じていることと、その超限反復による $M_1$ の十分条件を記した（D-L6）。
6. 被覆条件 (C) を一般の $M_3$ 空間で示すことはできなかった。止まった段は「行き詰まった箇所」に自己完結の形で書く。

## 補題と証明

### D-L1（第 1 段）
- 主張: 位相空間は `Type 0` とする。
  (1) (H15) を仮定すると、$\Phi\iff\Psi$。
  (2) (H15) なしで、$\Psi\iff$「全ての $M_3$ 空間が (P) を持つ」。
- 依存: [L-0320]、仮定 (H15)。
- 証明:
  1. $\Phi\Rightarrow\Psi$：$\Psi$ は $\Phi$ の特別な場合。
  2. (2) を示す。$\neg\Psi$ は [L-0320] の (b)「孤立点の全体が稠密で $M_1$ でない $M_3$ 空間がある」そのもの。「全ての $M_3$ 空間が (P) を持つ」の否定は [L-0320] の (a)「ある $M_3$ 空間とある $(O,p)$ で (P) が成り立たない」そのもの（(P) を持つことの定義は全ての $(O,p)$ についての連言だから）。[L-0320] の (a)⇔(b) の対偶をとれば (2)。
  3. $\Psi\Rightarrow\Phi$（(H15) のもと）：$X$ を任意の $M_3$ 空間とする。$\Psi$ と (2) より $X$ は (P) を持つ。(H15) より $X$ は $M_1$。∎

- **定義の照合**（方向ファイルの指示）：
  - [L-0320] の (P)：閉集合からなる CP 族 $\mathcal B$ で、$p$ の任意の開近傍 $U$ に $p\in B\subseteq U$ となる $B\in\mathcal B$ があり、全ての $B$ が $B=\operatorname{cl}(B\cap O)$。
  - Q-0027 §2 の (P)：「任意の開集合 $O$ と $p\in\partial O$ に対し、$p$ における CP な閉局所ネットワーク $\mathcal B$ があり、各 $B$ で $\overline{B\cap O}=B$」。局所ネットワークは「$p$ の任意の開近傍 $U$ に $p\in B\subseteq U$ となる元がある族」と定義されている。
  - 両者は文言の上で同じ条件である（$\partial O=\overline O\setminus O$）。Q-0029 (1b) の zbMATH 版の文言（「$\overline U$ の閉部分集合の CP 族」）との差は、$\overline{B\cap O}=B$ から $B\subseteq\overline O$ が出るので実質がない。
  - 空間の分離公理：文献の空間は正則 $T_1$。SPEC の $M_3$ は $T_1$ を課し、正則性は SPEC §6 の最後の行のとおり定義から出る。$M_1$ の定義（σ-CP 開基＋$T_3$）が文献の定義と一致するかは、原論文が未読のため [要確認]。
  - 残る不確かさは (H15) の出典そのもの（原論文未読）だけで、これは仮定として扱う。

### D-L2（管は漏れない）
- 主張: $Y$ を $M_3$ 空間、$G$ を [L-0007] の写像（閉集合 $F$ と $n\in\mathbb N$ に開集合 $G(F,n)$ を対応させ、[L-0007] の (1)(2)(3) を満たすもの。以下では (1)(2)(3) だけを使う）とする。$I$ を $Y$ の孤立点全体とし、$\nu:I\to\mathbb N$ を、全ての $m\in\mathbb N$ で $V_m:=\{i\in I:\nu(i)<m\}$ が $Y$ の閉集合になる写像とする（このような $\nu$ は存在する：[L-0022](2) の $I=\bigcup_kF_k$（$F_k$ は閉離散）に対し $\nu(i):=\min\{k:i\in F_k\}$ とおけば $V_m=\bigcup_{k<m}F_k$ は閉）。閉集合 $B\subseteq Y$ に対し
  $$T_\nu(B):=\{i\in I:\ i\in G(B,\nu(i))\}$$
  とおく。このとき、閉集合からなる任意の族 $\mathcal B$ で $K:=\bigcup\mathcal B$ が閉集合であるものに対し、
  $$\operatorname{cl}\Bigl(\bigcup_{B\in\mathcal B}T_\nu(B)\Bigr)\subseteq\bigcup_{B\in\mathcal B}T_\nu(B)\ \cup\ K .$$
  とくに $\mathcal B$ が閉集合の CP 族なら、全ての部分族 $\mathcal B'\subseteq\mathcal B$ で $\operatorname{cl}(\bigcup_{\mathcal B'}T_\nu(B))\cap M\subseteq\bigcup\mathcal B'$（$M:=Y\setminus I$）。
- 依存: [L-0007](1)(2)(3)、[L-0022](2)（$\nu$ の存在のみ）。
- 証明:
  1. $z\notin\bigcup_{\mathcal B}T_\nu(B)\cup K$ をとり、$z$ の開近傍で $\bigcup_{\mathcal B}T_\nu(B)$ と交わらないものを作る。$\mathcal B=\emptyset$ なら左辺は空で自明。
  2. $z\in I$ の場合：$\{z\}$ は開で、$z\notin\bigcup T_\nu(B)$ だから $\{z\}$ が求める近傍。
  3. $z\notin I$ の場合：$K$ は閉で $z\notin K$ なので、[L-0007](3)（$K=\bigcap_n\overline{G(K,n)}$）より、ある $N$ で $z\notin\overline{G(K,N)}$。$V:=Y\setminus(\overline{G(K,N)}\cup V_N)$ とおく。$V_N$ は仮定より閉で $V_N\subseteq I$ だから $z\notin V_N$。よって $V$ は $z$ の開近傍。
  4. $i\in V\cap T_\nu(B)$（$B\in\mathcal B$）があったとする。$i\notin V_N$ より $\nu(i)\ge N$。$B\subseteq K$ はともに閉なので [L-0007](2) より $G(B,\nu(i))\subseteq G(K,\nu(i))$、[L-0007](1)（$n$ について減少）より $G(K,\nu(i))\subseteq G(K,N)$。よって $i\in G(K,N)\subseteq\overline{G(K,N)}$ となり $i\in V$ に反する。
  5. 後半：CP なら全ての部分族 $\mathcal B'$ で $\bigcup\mathcal B'$ は閉（$\operatorname{cl}\bigcup\mathcal B'=\bigcup\operatorname{cl}B=\bigcup\mathcal B'$）。前半を $\mathcal B'$ に使い、$T_\nu(B)\subseteq I$ が $M$ と交わらないことから従う。∎
- 注：[L-0036] の証明の第 4〜7 段と同じ型の議論だが、[L-0036] は $B\subseteq M$ のとき $S(B)=\emptyset$ でも結論を満たすので、被覆の情報を持たない（ブリーフィングの観察と一致）。D-L2 の $T_\nu(B)$ は $B\subseteq M$ でも空とは限らない。R25-P2 の管 $\bigcup_n(E_n\cap g(n,B))$ は、$E_n=\{\nu=n\}$、$g(n,B)=\bigcup_{y\in B}G(\{y\},n)$ の場合で、$\bigcup_{y\in B}G(\{y\},n)\subseteq G(B,n)$（[L-0007](2)）より D-L2 の $T_\nu(B)$ に含まれる。部分集合なので D-L2 の結論はその管にも成り立つ。

### D-L3（被覆条件からの $M_1$）
- 主張: $Y$ を $M_3$ 空間、$I,M,G,\nu,T_\nu$ を D-L2 のとおりとし、$p\in M$ とする。閉集合の族 $\mathcal Q=\bigcup_{n\in\mathbb N}\mathcal Q_n$ で次を満たすものがあるとする：(i) 各 $Q\in\mathcal Q$ は $Q\subseteq M$、$Y$ で閉、$p\in Q$；(ii) 各 $\mathcal Q_n$ は $Y$ で CP；(iii) $p$ の任意の開近傍 $U$ に $Q\subseteq U$ となる $Q\in\mathcal Q$ がある；(iv)（被覆条件 (C)）全ての $Q\in\mathcal Q$ で $Q\subseteq\operatorname{cl}T_\nu(Q)$。このとき $p\in A_H(Y)$。
  系：$M$（部分空間）の閉集合からなる σ-CP 準基 $\mathcal Q^M=\bigcup_n\mathcal Q^M_n$ で、全ての元 $Q$ が $Q\subseteq\operatorname{cl}T_\nu(Q)$ を満たすものがあれば、$Y$ は $M_1$。
- 依存: [D-L2]、[L-0286]、[L-0281](1)、[L-0005]、[L-0146]。
- 証明:
  1. $\Lambda_n:=\{(Q,U):Q\in\mathcal Q_n,\ U\text{ は開},\ Q\subseteq U\}$、$L(Q,U):=T_\nu(Q)\cap U$、$\mathcal L_n:=\{L(Q,U):(Q,U)\in\Lambda_n\}$ とおく。
  2. 各 $L(Q,U)$ は開：$I$ の部分集合は開な一点集合の和だから。
  3. $\operatorname{cl}L(Q,U)=L(Q,U)\cup Q$：
     - ($\supseteq$) $b\in Q$ と $b$ の開近傍 $W$ をとる。$W\cap U$ は $b$ の開近傍で、(iv) より $T_\nu(Q)$ と交わる。よって $W\cap L(Q,U)\neq\emptyset$。
     - ($\subseteq$) D-L2 を $\mathcal B=\{Q\}$ に使うと $\operatorname{cl}T_\nu(Q)\subseteq T_\nu(Q)\cup Q$。$\operatorname{cl}L(Q,U)$ の $I$ の点は、孤立点なので $L(Q,U)$ 自身に属する。よって $\operatorname{cl}L(Q,U)\subseteq L(Q,U)\cup Q$。
  4. 各 $\mathcal L_n$ は CP：$\Lambda'\subseteq\Lambda_n$ をとる。$\{Q:(Q,U)\in\Lambda'\}\subseteq\mathcal Q_n$ は CP 閉族なので和は閉。D-L2 と $L(Q,U)\subseteq T_\nu(Q)$ より、$\operatorname{cl}\bigcup_{\Lambda'}L\subseteq\bigcup_{\Lambda'}T_\nu(Q)\cup\bigcup_{\Lambda'}Q$。$I$ の点は孤立しているので、左辺の $I$ の点は $\bigcup_{\Lambda'}L$ に属する。よって $\operatorname{cl}\bigcup_{\Lambda'}L\subseteq\bigcup_{\Lambda'}(L\cup Q)=\bigcup_{\Lambda'}\operatorname{cl}L$（段 3）。逆の包含は常に成り立つ。
  5. 全ての $L(Q,U)$ で $p\in\operatorname{cl}L(Q,U)$：$p\in Q$ と段 3。
  6. 細分：$p$ の開近傍 $U$ に、(iii) より $Q\in\mathcal Q_n$ で $Q\subseteq U$ となるものがあり、$(Q,U)\in\Lambda_n$、$L(Q,U)\subseteq U$。
  7. [L-0286] の (ii)⇒(i) より $p\in A_H(Y)$。
  8. 系：$M$ は $M_3$（[L-0005]）なので [L-0146] は使えるが、ここでは仮定の $\mathcal Q^M$ を使う。$p\in M$ に対し $\mathcal Q_n:=\{Q\in\mathcal Q^M_n:p\in Q\}$。$M$ が $Y$ で閉なので、$M$ の閉集合は $Y$ で閉、$M$ の部分集合の閉包は $Y$ と $M$ で一致し、$M$ での CP は $Y$ での CP。準基の定義より (iii)（$p\in\operatorname{int}_MQ\subseteq Q\subseteq U\cap M$）。段 1〜7 で $M\subseteq A_H(Y)$。孤立点 $d$ は族 $\{\{d\}\}$ で $A_H(Y)$ に入る。よって $K_H(Y)=\emptyset$ で、[L-0281](1) より $M_1$。∎
- 注：(i)〜(iii) を満たす $\mathcal Q$ は常にある（[L-0005]、[L-0146] の閉 σ-CP 準基から系と同じ作り方）。欠けるのは (iv) だけ。D-L3 は十分条件で、$p\in A_H(Y)$ から (iv) を満たす $\nu$ と $\mathcal Q$ が取れるかどうかは分からない（逆向きは調べたが示せなかった。「探索の記録」）。

### D-L4（被覆条件は選び方に依存する。具体例）
- 主張: $\mathbb R^2$ の部分空間 $Y:=M\cup I$、$M:=\mathbb R\times\{0\}$、$I:=\{(a2^{-k},2^{-k}):a\in\mathbb Z,\ k\ge1\}$（ユークリッド距離 $d$）を考える。
  (a) $I$ は $Y$ の孤立点全体で、$\operatorname{cl}I=Y$。$Y$ は距離化可能なので $M_1$。
  (b) $G(F,n):=\{y\in Y:d(y,F)<2^{-n}\}$（$F\neq\emptyset$）、$G(\emptyset,n):=\emptyset$ は [L-0007] の (1)〜(4) を満たす。
  (c) $\nu_1(i):=\min\{n:2^{-n}\le d(i,M)\}$ は D-L2 の条件を満たし、全ての閉集合 $B\subseteq M$ で $T_{\nu_1}(B)=\emptyset$。とくに (C) は空でない全ての $B\subseteq M$ で破れる。
  (d) $\nu_2(i):=\min\{n:4^{-n}\le d(i,M)\}$ も D-L2 の条件を満たし、全ての閉集合 $B\subseteq M$ で $B\subseteq\operatorname{cl}T_{\nu_2}(B)$。
- 依存: [標準: 距離化可能空間は $M_1$（SPEC §6 健全性の表、Nagata–Smirnov）]、[計算: record/scratch/R29-P1-tube-example.py]（有限の切り取りでの数値確認。証明の根拠ではない）。
- 証明:
  1. (a) 第 $k$ 段の点の高さは $2^{-k}$、水平間隔は $2^{-k}$。$l\ne k$ の段との高さの差は $\ge2^{-k-1}$、$M$ との距離は $2^{-k}$。よって半径 $2^{-k-2}$ の球は他の点を含まず、$I$ の点は孤立。$M$ の点 $(x,0)$ には $(a_k2^{-k},2^{-k})$（$|a_k2^{-k}-x|\le2^{-k-1}$）が収束するので孤立でなく、$\operatorname{cl}I=Y$。
  2. (b) (1) 開で $F\subseteq G(F,n+1)\subseteq G(F,n)$。(2) $F_1\subseteq F_2$ なら $d(\cdot,F_2)\le d(\cdot,F_1)$。(3) $\bigcap_n\overline{G(F,n)}\subseteq\{d(\cdot,F)=0\}=F$（$F$ は閉）。(4) $x\notin F$、$F\neq\emptyset$ なら $\delta:=d(x,F)>0$。$\bigcup_{y\in F}G(\{y\},n)=G(F,n)$ の閉包は $\{d(\cdot,F)\le2^{-n}\}$ に含まれ、$2^{-n}<\delta$ で $x$ を含まない。$F=\emptyset$ は自明。
  3. (c) $i\in I$ では $d(i,M)>0$ なので $\nu_1$ は定義される。$V_0=\emptyset$、$m\ge1$ で $V_m=\{y\in Y:d(y,M)\ge2^{-(m-1)}\}$（$M$ の点は $d=0$ で入らない）は連続関数の逆像として閉。$B\subseteq M$ が閉で空でなく、$i\in T_{\nu_1}(B)$ なら $d(i,B)<2^{-\nu_1(i)}\le d(i,M)\le d(i,B)$ で矛盾。$B=\emptyset$ なら $G(\emptyset,n)=\emptyset$。
  4. (d) 段 3 と同様に $V_m=\{d(\cdot,M)\ge4^{-(m-1)}\}$ は閉。$b=(x,0)\in B$ とし、$k\ge2$ で $a_k$ を $|a_k2^{-k}-x|\le2^{-k-1}$ にとり $i_k:=(a_k2^{-k},2^{-k})$。$d(i_k,M)=2^{-k}$ なので $\nu_2(i_k)=\lceil k/2\rceil$、$2^{-\nu_2(i_k)}\ge2^{-(k+1)/2}$。一方 $d(i_k,B)\le d(i_k,b)\le2^{-k}\sqrt{1+1/4}<2^{-k}\cdot2^{(k-1)/2}=2^{-(k+1)/2}$（$k\ge2$ で $2^{(k-1)/2}\ge\sqrt2>1.12$）。よって $i_k\in T_{\nu_2}(B)$、$i_k\to b$。∎
- 退化の確認：$Y$ は 1 点でも離散でもない（$M$ は非可算で孤立点を持たない）。この例は第 2 段の反例ではない（$M_1$ だから）。「被覆条件 (C) が層化と $\nu$ の任意の選び方で成り立つ」という主張の反例であり、その主張の仮定（$Y$ は $M_3$、$\operatorname{cl}I=Y$、$G$ と $\nu$ が D-L2 の条件を満たす）を全て満たすことを段 1〜3 で確かめた。

### D-L5（R25-P2 の D-L1 の証明し直し）
- 主張: $Y$ を $M_3$ 空間、$I$ を孤立点全体、$E\subseteq I$、$Z:=\operatorname{cl}E$、$F:=Z\setminus E$ とする。このとき (1) $F$ は閉で $F\subseteq M$、(2) $A_H(Z)\subseteq A_H(Y)$、(3) $A_H(F)\subseteq A_H(Y)$（$A_H(Z)$、$A_H(F)$ は部分空間でとる）。
- 依存: [L-0005]、[L-0291]、[L-0321]（形式検証済み）、[L-0188]。
- 証明:
  1. (1) $E$ の点は $Y$ で孤立しているので、$Z\setminus F=E$ は開。よって $F=Z\cap(Y\setminus E)$ は閉。$\operatorname{cl}E$ の点で $I$ に属するものは、孤立点だから $E$ に属する。よって $F\subseteq M$。
  2. (2) $p\in A_H(Z)$ とし、証人を $\mathcal W$（$Z$ の開集合の CP 族、全ての $W$ で $p\in\operatorname{cl}_ZW$、$Z$ での $p$ の近傍を細分）とする。$W':=W\cap E$ とおく。
     - $W'$ は $Y$ で開（$I$ の部分集合）。
     - $W\subseteq\operatorname{cl}_Z W'$：$x\in W$ と $Z$ での $x$ の開近傍 $N$ に対し、$N\cap W$ は $Z$ の空でない開集合で、$E$ は $Z$ で稠密だから $E$ と交わる。
     - よって $\operatorname{cl}_YW'=\operatorname{cl}_ZW'=\operatorname{cl}_ZW$（$Z$ は $Y$ で閉）。
     - CP：部分族について $\operatorname{cl}_Y\bigcup W'\subseteq\operatorname{cl}_Z\bigcup W=\bigcup\operatorname{cl}_ZW=\bigcup\operatorname{cl}_YW'$。
     - $p\in\operatorname{cl}_ZW=\operatorname{cl}_YW'$。
     - 細分：$Y$ での $p$ の開近傍 $U$ に、$U\cap Z$ に含まれる $W$ があり、$W'\subseteq U$。
     - よって $\{W'\}$ は $p\in A_H(Y)$ の証人。
  3. (3) $F=\emptyset$ なら自明。$F\neq\emptyset$ なら、$Z$ は $M_3$（[L-0005]）、$F$ は $Z$ の空でない閉集合、$Z\setminus F=E$ の点は $Z$ で孤立。[L-0291] より連続なレトラクション $r:Z\to F$ があり、[L-0321]（$Y:=Z$、$M:=F$）より $A_H(F)\subseteq A_H(Z)$。(2) と合わせて (3)。∎
- 系：$p\in K_H(Y)$ なら、$p\in\operatorname{cl}E$ を満たす全ての $E\subseteq I$ で $p\in K_H(\operatorname{cl}E\setminus E)$。$E=I$ なら $p\in K_H(M)$（これは [L-0291]＋[L-0321] から既に出ていた）。

### D-L6（$A_H$ は「1 点を足す閉包」で閉じる。超限反復）
- 主張: $Y$ を $M_3$ 空間とする。$A\subseteq Y$ に対し $\delta(A):=A\cup\{p\in Y:\exists E\subseteq A,\ p\in\operatorname{cl}E\subseteq E\cup\{p\}\}$ とおく。
  (1) $\delta(A_H(Y))=A_H(Y)$。
  (2) $A_0:=I$、$A_{\alpha+1}:=\delta(A_\alpha)$、極限順序数 $\lambda$ で $A_\lambda:=\bigcup_{\alpha<\lambda}A_\alpha$ とおくと、全ての順序数 $\alpha$ で $A_\alpha\subseteq A_H(Y)$。とくに、ある $\alpha$ で $A_\alpha=Y$ なら $Y$ は $M_1$。
  (3) $p\in K_H(Y)$ なら、$p\in\operatorname{cl}E$ を満たす全ての $E\subseteq A_H(Y)$ で $\operatorname{cl}E\setminus(E\cup\{p\})\neq\emptyset$。とくに $A_H(Y)\setminus\{p\}$ の点列で $p$ に収束するものはない。
- 依存: [L-0254](3)、[L-0281](1)、[L-0188]、[標準: Hausdorff 空間では収束列の値域の集積点は極限だけ]。
- 証明:
  1. (1) $\supseteq$ は定義から。$p\in\delta(A_H)\setminus A_H$ とし、$E\subseteq A_H$ を $p\in\operatorname{cl}E\subseteq E\cup\{p\}$ となるものとする。$p\notin E$（$E\subseteq A_H$）。$K:=\operatorname{cl}E$ は閉で $K\setminus\{p\}=E\subseteq A_H$、$p\in\operatorname{cl}E=\operatorname{cl}(K\setminus\{p\})$。[L-0254](3) より $p\in A_H$。矛盾。
  2. (2) $A_0=I\subseteq A_H$（孤立点 $d$ は族 $\{\{d\}\}$ で入る）。後続段は (1) と $\delta$ の単調性（$A\subseteq A'$ なら $\delta(A)\subseteq\delta(A')$）から、極限段は和だから保たれる。$A_\alpha=Y$ なら $K_H(Y)=\emptyset$ で [L-0281](1) より $M_1$。
  3. (3) (1) の対偶。点列 $e_k\to p$、$e_k\in A_H\setminus\{p\}$ なら $E:=\{e_k\}$ について $\operatorname{cl}E=E\cup\{p\}$（$Y$ は $T_3$ なので Hausdorff）で、(3) の前半に反する。∎
- 注：(2) は文献の「$\delta$-order をもつ $M_3$ 空間は $\mathcal P$ に属する」（[文献: Mizokami–Shimane–Kitamura 2001, JP J. Geom. Topol. 1; [M03] Thm 1.7][要確認、原論文未読]）の、$A=I$ だけに反復を課した弱い版で、台帳の補題だけから出る。一覧の範囲では、超限反復の形の補題は見つからない（[L-0338] は $K_H$ の点列的導集合の反復で別物）。新規性は主張しない。

## 目標の証明（または反例）
- **第 1 段**：D-L1(1) で完了（(H15) は仮定）。
- **第 2 段**：未達。示せたのは次の帰着である。$\operatorname{cl}I=Y$ の $M_3$ 空間 $Y$ は、ある $\nu$（D-L2 の条件を満たす）と $M$ のある閉 σ-CP 準基 $\mathcal Q^M$ について、被覆条件 (C)「全ての $Q\in\mathcal Q^M$ で $Q\subseteq\operatorname{cl}T_\nu(Q)$」が成り立てば $M_1$ である（D-L3）。漏れの制御（CP の保持）は $\nu$ によらず自動的に成り立つ（D-L2）。反例側の構成も得ていない。

## 行き詰まった箇所（あれば）
止まった段は被覆条件 (C) である。必要だが示せなかった主張を自己完結の形で書く。

**(C-目標)** $Y$ を $M_3$ 空間、$I$ をその孤立点全体で $\operatorname{cl}I=Y$、$M:=Y\setminus I$ とする。このとき、[L-0007] の (1)(2)(3) を満たす $G$、全ての $m$ で $\{\nu<m\}$ が閉になる $\nu:I\to\mathbb N$、$M$ の閉集合からなる σ-CP 準基 $\mathcal Q^M$ で、全ての $Q\in\mathcal Q^M$ が $Q\subseteq\operatorname{cl}\{i\in I:i\in G(Q,\nu(i))\}$ を満たすものが存在する。

(C-目標) から第 2 段が出る（D-L3）。点 $p\in M$ だけを見る弱い形（$p$ を含む元だけに (C) を課す）でも足りる。

観察（どれも証明つき）：
- $Q=\{b\}$ に (C) が成り立つことは、$E:=T_\nu(\{b\})$ について $b\in\operatorname{cl}E\subseteq E\cup\{b\}$ となること（D-L2 を $\{\{b\}\}$ に使う）、つまり $b\in\delta(I)$ を意味する。このとき $b\in A_H$ は D-L6 から既に出る。したがって (C) の中身は、$\delta$ の反復に入らない点 $p\in M\setminus\bigcup_\alpha A_\alpha$ を含む元 $Q$ にある。そのような $p$ と $p\in Q$ について (C) が成り立つと、$\operatorname{cl}T_\nu(Q)\subseteq T_\nu(Q)\cup Q$（D-L2）と $p\notin\delta(I)$ の定義から、$T_\nu(Q)$ は $p$ 以外の $Q$ の点にも集積する。つまり $p$ への $I$ の点の接近は、$Q$ の他の点への接近と同時に作られなければならない。
- $\nu$ を小さく取るほど $T_\nu(Q)$ は大きくなる（$G$ は $n$ について減少）。制約は $\{\nu<m\}$ が閉であることだけで、これが $M$ への接近の速さを縛る。D-L4 はこの 2 つが、距離化可能な例でも選び方しだいで衝突することを示す。一般の $M_3$ 空間で衝突を避けられる $\nu$ を選ぶ方法は見つからなかった。

答えの出ていない問い（ブリーフィングの小問への対応）：
- 小問 1：D-L4 が部分的な答え。$Y$ は $M_1$ なので、そこで両立しないのは層化と $\nu$ の選び方であり、空間ではない。空間そのもので (C-目標) が破れる例は得ていない。
- 小問 2：D-L5 により、$p\in\operatorname{cl}E$ かつ $p\in A_H(\operatorname{cl}E\setminus E)$ となる $E\subseteq I$ があれば $p\in A_H(Y)$。境界 $\operatorname{cl}E\setminus E$ が $\{p\}$ より大きい $E$ をいつ取れるかは、この草稿の方法では決められなかった。
- 小問 3：[L-0036] の結論 $B\setminus M\subseteq S(B)$ が空でない内容を持つのは $B\setminus M\neq\emptyset$ の元についてで、$p$ の近傍を細分しそういう元からなる閉 CP 族として試したのは $B=\operatorname{cl}(B\cap I)$ の形のものだけであり、それは (P) の証人そのものだった。その方向では循環し、新しい情報は得られなかった（証明ではなく、試みた範囲の報告）。

## 探索の記録（短く）
- R25-P2 の管を、$\bigcup_{y\in B}G(\{y\},n)$ から $G(B,n)$ に広げ、段付けを一般の $\nu$ にした。漏れの制御は $\nu$ によらないこと（D-L2）が分かったので、自由度は $\nu$（と $G$）の選び方だけに残る。
- 段付けを元 $B$ ごとに変える案 $\nu_B$：漏れの制御には $\{i:\nu_B(i)<m\}$ の和が $M$ に集積しないことが要り、この草稿で確かめた十分な形は $B$ によらない下界 $\nu\le\nu_B$ を置くもので、それより弱い条件で足りるかは調べていない。$G$ が減少なので $\nu_B=\nu$ が被覆に最も有利。この案は捨てた。
- D-L3 の逆（$p\in A_H(Y)$ なら (C) を満たす $\nu$ がある）：$p\in A_H$ から [L-0299](1) で (P) の証人 $\mathcal B$ を取り、$B\cap I$ がある段の $G(B\cap M,n)$ に入るように $\nu$ を決めようとした。元ごとには $\{i\in B\cap I:i\notin G(B\cap M,m)\}$ が閉になるが、全ての元にわたる和が閉になることを示せなかった。逆は未決着。
- 距離空間の場合：$G(F,n)$ を距離で取ると、漏れの制御は和の閉性だけで済み、困難は全て被覆（$M$ への接線的な接近）に移る。これが D-L4 の動機。
- (H15) の証明（段 B）は標的外なので扱っていない。

## 形式化メモ
- D-L1 は [L-0320] の主張を Lean で持てば数行（命題論理）。(H15) は仮定（`hypothesis`）として引数に置く形になる。
- D-L2：[L-0007] の写像 `G : Set Y → ℕ → Set Y` の性質 (1)(2)(3) と、`ν : Y → ℕ`（$I$ の外は任意）、`IsClosed {i | i ∈ I ∧ ν i < m}` を仮定に取る。証明は `closure` の補集合での近傍作り（`isOpen_compl_iff`、`IsClosed.union`）で、難所はない。
- D-L3：[L-0286] の Lean 版（形式検証済み）に、添字つき族 `Λ n → Set Y` を渡す。CP の定義が集合族 `Set (Set Y)` で書かれているなら、像 `Set.range` に直す補助補題が要る。
- D-L4：$\mathbb R^2$ の部分空間と具体的な距離計算。Mathlib の `EuclideanSpace ℝ (Fin 2)` か `ℝ × ℝ`（sup 距離）でよい。sup 距離にすると $\sqrt{5}/2$ の評価が $1$ になり、D-L4(d) の不等式は $2^{-k}<2^{-(k+1)/2}$（$k\ge2$）でさらに簡単になる。
- D-L5：[L-0291]（未形式化）と [L-0321]（形式検証済み）に依存。
- D-L6：順序数による超限反復は、`OrdinalApprox` か、$\delta$ の単調性から最小不動点（`OrderHom.lfp`）を使う形が楽。(2) の主張は「$\delta$ で閉じた $I$ を含む最小の集合が $Y$ なら $M_1$」と言い換えれば順序数を避けられる。
