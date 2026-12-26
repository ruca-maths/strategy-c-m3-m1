# 草稿 R30-P1

## 結果の分類
部分結果。割り当てられた下半分 (F1)、(F3)、(Fact 4)、(Lemma 6)、(Lemma 7) はすべて証明を書いた（非形式の草稿で、未検証）。(H15) と `SPEC.md` の主張は証明していない。反例は、原論文に印刷された $\mathcal W(B)$ の式に対するもの（下の注）だけで、標的の 5 主張の反例は見つけていない。

## 目標（明示形）と SPEC との関係

$X$ は `Type 0` の $M_3$ 空間（`Proj.IsM3`、$X=\emptyset$ を許す）、$\mathbb N=\{0,1,2,\dots\}$、cl と int は $X$ でとる。CP とは、任意の部分族の和の閉包が各元の閉包の和に等しいことをいう。閉集合の族については「任意の部分族の和が閉」と同じである。CP 族の部分族は定義から CP である。

性質 (P) は使わない。5 主張は (H15) の証明の途中の補題である。(H15) は $\Phi$（`SPEC.md` §1 の肯定命題）の特殊な場合で、[L-0370](3) は (H15) の下で $\Phi\iff\Psi$ を述べる。

台帳との対応（一覧と下に挙げた全文の範囲）：

| 標的 | 状況 |
|---|---|
| F1 | [L-0270](3) が同じ主張。新しい証明は書かない |
| F3 | [L-0007] と [L-0013] から出る（D-L1） |
| Fact 4 | [L-0050] の主張には star-finite 性と $V(F)\subseteq S(F,n)$ がないので、直接作り直す（D-L3） |
| Lemma 6 | D-L2。一覧の範囲では同じ主張は見つからない |
| Lemma 7 | D-L4。一覧の範囲では同じ主張は見つからない（[L-0263](2) は閉距離化可能集合に沿う別の形の CP 膨張作用素） |

**原論文との違い**（画像 p.2〜p.4 による）
- Fact 4：原論文の $F(\delta,n)$ には空集合もありうる。$F=\emptyset$ では「$B\cap F\ne\emptyset\iff F\subset B$」が崩れるので、空でないものだけを添字に入れる。
- Lemma 6：原論文の (i)(ii) を示す。加えて $T(O)\subseteq O$ も出る。
- Lemma 7：原論文の証明は $\mathcal W(B)=\{B\cap W(\delta)\}$ と印刷している。この式は (ii) を満たさない。例：$X=\mathbb R$、$M=\{0\}$、$\mathcal B=\{\{1\}\}$（全仮定を満たす）では $B\cap W(\delta)\subseteq\{1\}$ で、$\mathbb R\setminus\{0\}$ における $1$ の近傍にならない。下では $B\cup W(\delta)$ を使う。原論文の (ii) にない $B\subseteq W$ もこの形で成り立つ。

## 概略
1. 単調正規作用素を $F$ と $X\setminus(S(F,n)\cap G(F,n+1))$ に帰納的に適用すると、入れ子で単調な閉層化 $S$ ができる。
2. $T(O)$ は原論文の式でよい。閉包の条件は $S(M,n)$ の入れ子と、有限和の閉包から出る。
3. タイルは $\mathcal B\cup\{X\}$ の型の分割片を $S(T(\delta),\cdot)$ の層で切る。離散性は $S(\{z\},n)\subseteq S(T(\delta),n)$ から出る。
4. $\mathcal W(B)=\{B\cup\bigcup_F C(F)\}$ の CP 性は、$M$ の点では $T$ の単調性から、$X\setminus M$ の点では $V(F)\subseteq S(F,n)$ と各層の離散性から出る。

## 補題と証明

### D-L1（閉集合版の層化、F3）
- 主張: 閉集合 $F$ と $n\in\mathbb N$ に開集合 $S(F,n)$ を対応させる写像で、次を満たすものがある。(i) $S(F,0)=X$、$F\subseteq S(F,n)$。(ii) $\operatorname{cl}S(F,n+1)\subseteq S(F,n)$。(iii) $F=\bigcap_nS(F,n)=\bigcap_n\operatorname{cl}S(F,n)$。(iv) 閉集合 $F\subseteq F'$ なら全ての $n$ で $S(F,n)\subseteq S(F',n)$。
- 依存: [L-0007]、[L-0013]
- 証明:
  1. [L-0007] の $G$ と [L-0013] の $H$ をとる。$S(F,0):=X$、$S(F,n+1):=H\bigl(F,\;X\setminus(S(F,n)\cap G(F,n+1))\bigr)$ とする。
  2. $F\subseteq S(F,n)$ を帰納法で示す。$n=0$ は自明。成り立てば $F\subseteq S(F,n)\cap G(F,n+1)$ なので、2 つの閉集合は互いに素で、[L-0013](i) より $F\subseteq S(F,n+1)\subseteq\operatorname{cl}S(F,n+1)\subseteq S(F,n)\cap G(F,n+1)$。これで (i)(ii) が出る。
  3. (iii)：$F\subseteq\bigcap_nS(F,n)\subseteq\bigcap_n\operatorname{cl}S(F,n)\subseteq\bigcap_{n\ge1}G(F,n)$。[L-0007](1)(3) より $G(F,\cdot)$ は減少列で交わりは $F$ だから、右端は $F$。
  4. (iv)：$n$ の帰納法。$n=0$ は等号。$S(F,n)\subseteq S(F',n)$ なら、[L-0007](2) と合わせて $X\setminus(S(F',n)\cap G(F',n+1))\subseteq X\setminus(S(F,n)\cap G(F,n+1))$。[L-0013](ii) より $S(F,n+1)\subseteq S(F',n+1)$。∎

以下、D-L1 の (i)〜(iv) を満たす $S$ を 1 つ固定する。

### D-L2（Lemma 6）
- 主張: $M$ を閉集合とする。写像 $T:\tau\to\tau$ で次を満たすものがある。(a) $T(O)\subseteq O$。(b) $T(O)\cap M=O\cap M$。(c) $\operatorname{cl}T(O)\setminus M\subseteq O$。(d) $O_1\subseteq O_2$ なら $T(O_1)\subseteq T(O_2)$。
- 依存: D-L1、[L-0013]
- 証明:
  1. $D(A,B)$ を [L-0013] の作用素とする。$H_n:=M\setminus S(X\setminus O,n)$、$K_n:=X\setminus(O\cap S(M,n))$ は閉集合である。$X\setminus O\subseteq S(X\setminus O,n)$ より $H_n\subseteq O$、また $H_n\subseteq M\subseteq S(M,n)$ なので $H_n\cap K_n=\emptyset$。$D_n:=D(H_n,K_n)$、$T(O):=\bigcup_{n\in\mathbb N}D_n$ とする。
  2. (a)：$\operatorname{cl}D_n\subseteq X\setminus K_n=O\cap S(M,n)$。
  3. (b)：$\subseteq$ は (a) による。$x\in O\cap M$ なら、D-L1(iii) を閉集合 $X\setminus O$ に使うと、ある $n$ で $x\notin S(X\setminus O,n)$。よって $x\in H_n\subseteq D_n$。
  4. (c)：$y\in\operatorname{cl}T(O)\setminus M$ とする。D-L1(iii) より $y\notin\operatorname{cl}S(M,N)$ となる $N$ がある。$n\ge N$ なら $D_n\subseteq S(M,n)\subseteq S(M,N)$（D-L1(ii)）なので、開近傍 $X\setminus\operatorname{cl}S(M,N)$ は $\bigcup_{n\ge N}D_n$ と交わらない。よって $y\in\operatorname{cl}\bigcup_{n<N}D_n=\bigcup_{n<N}\operatorname{cl}D_n$（有限和）。手順 2 より $y\in O$。
  5. (d)：$O_1\subseteq O_2$ なら D-L1(iv) より $S(X\setminus O_2,n)\subseteq S(X\setminus O_1,n)$ なので、$H_n$ は増え $K_n$ は減る。[L-0013](ii) より $D_n$ は増える。∎

### D-L3（Fact 4。タイルとフリル）
- 主張: $\mathcal B$ を閉集合の CP 族とする（$\mathcal B=\emptyset$、$\emptyset\in\mathcal B$ も許す）。添字集合 $\Lambda$、層の番号 $n:\Lambda\to\{1,2,\dots\}$、空でない閉集合 $F_\lambda$、開集合 $V_\lambda$（$\lambda\in\Lambda$）で次を満たすものがある。
  (a) $\bigcup_\lambda F_\lambda=X$。
  (b) 各 $k$ で、添字付き族 $\{F_\lambda:n(\lambda)=k\}$ と $\{V_\lambda:n(\lambda)=k\}$ は離散。
  (c) 各 $\lambda$ に対し、$F_\lambda\cap F_\mu\ne\emptyset$ となる $\mu$ は高々 3 個（star-finite）。
  (d) $B\in\mathcal B$ について、$F_\lambda\cap B\ne\emptyset\iff F_\lambda\subseteq B$。
  (e) $F_\lambda\subseteq V_\lambda\subseteq S(F_\lambda,n(\lambda))$。
  (f) $B\in\mathcal B$、$F_\lambda\cap B=\emptyset$ なら $V_\lambda\cap B=\emptyset$。
  (g) 各点 $x$ は有限個の $V_\lambda$ にしか属さない。
- 依存: D-L1、[L-0024]
- 証明:
  1. $\mathcal B':=\mathcal B\cup\{X\}$ は閉 CP 族である。$x\in X$ の型を $\beta(x):=\{B\in\mathcal B':x\in B\}$ とし、$\Delta:=\{\beta(x):x\in X\}$ とする。$\delta\in\Delta$ に対し $K(\delta):=\bigcap\delta$、$T(\delta):=\bigcup(\mathcal B'\setminus\delta)$ はともに閉（後者は CP 性）。$P(\delta):=K(\delta)\setminus T(\delta)=\{x:\beta(x)=\delta\}$。
  2. $k\ge1$ に対し $F(\delta,k):=K(\delta)\cap\bigl(\operatorname{cl}S(T(\delta),k-1)\setminus S(T(\delta),k)\bigr)$ とする。閉集合である。$T(\delta)\subseteq S(T(\delta),k)$ より $F(\delta,k)\subseteq P(\delta)$。$\Lambda:=\{(\delta,k):F(\delta,k)\ne\emptyset\}$、$n(\delta,k):=k$ とする。
  3. (a)：$x\in X$、$\delta:=\beta(x)$ とする。$x\notin T(\delta)=\bigcap_kS(T(\delta),k)$ で $S(T(\delta),0)=X$ だから、$x\notin S(T(\delta),k)$ となる最小の $k\ge1$ がある。$x\in S(T(\delta),k-1)$ なので $x\in F(\delta,k)$。
  4. (b) の $F$ の側：$z\in X$ とし、$U(z):=X\setminus\bigcup\{B\in\mathcal B:z\notin B\}$、$N_z:=U(z)\cap S(\{z\},k)$ とする。$N_z$ は $z$ の開近傍である（$\{z\}$ は $T_1$ 性より閉）。$y\in N_z\cap F(\delta,k)$ なら、$\beta(y)=\delta$ で $y\in U(z)$ だから $\delta\subseteq\beta(z)$。$B\in\beta(z)\setminus\delta$ があれば $z\in B\subseteq T(\delta)$ なので、D-L1(iv) より $S(\{z\},k)\subseteq S(T(\delta),k)$。これは $y\in S(\{z\},k)$ と $y\notin S(T(\delta),k)$ に反する。よって $\delta=\beta(z)$ で、$N_z$ が交わる $F(\delta,k)$ は高々 1 個。
  5. (c)：$F(\delta,k)\cap F(\delta',m)\ne\emptyset$ なら、$P$ が互いに素なので $\delta=\delta'$。$m\ge k+2$ なら $F(\delta,m)\subseteq\operatorname{cl}S(T(\delta),m-1)\subseteq\operatorname{cl}S(T(\delta),k+1)\subseteq S(T(\delta),k)$ で、これは $F(\delta,k)$ と交わらない。よって $|m-k|\le1$。
  6. (d)：$F(\delta,k)\subseteq P(\delta)$ は空でない。$B\in\delta$ なら $F(\delta,k)\subseteq B$、$B\notin\delta$ なら $F(\delta,k)\cap B=\emptyset$。
  7. $V$ の構成：$S(\cdot,-1):=X$ とし、$R(\delta,k):=S(F(\delta,k),k)\cap S(T(\delta),k-2)\setminus\operatorname{cl}S(T(\delta),k+1)$（開集合）とする。$F(\delta,k)\subseteq R(\delta,k)$ である。第 1 因子は D-L1(i)。第 2 因子は、$k\ge2$ なら $\operatorname{cl}S(T(\delta),k-1)\subseteq S(T(\delta),k-2)$、$k=1$ なら $X$。第 3 の条件は $\operatorname{cl}S(T(\delta),k+1)\subseteq S(T(\delta),k)$ による。
  8. 各 $k$ で、手順 4 の離散閉族 $\{F(\delta,k)\}_{(\delta,k)\in\Lambda}$ と $F(\delta,k)\subseteq R(\delta,k)$ に [L-0024] を適用し、離散開族 $\{V(\delta,k)\}$ で $F(\delta,k)\subseteq V(\delta,k)\subseteq R(\delta,k)$ となるものをとる。これで (b)(e) が出る。
  9. (f)：(d) より $F(\delta,k)\cap B=\emptyset$ は $B\notin\delta$ を意味し、$B\subseteq T(\delta)\subseteq S(T(\delta),k+1)$。$V(\delta,k)$ はこの集合と交わらない。
  10. (g)：$x\in V(\delta,k)$、$\beta:=\beta(x)$ とする。$T(\delta)\subseteq S(T(\delta),k+1)$ より $x\notin T(\delta)$、つまり $\beta\subseteq\delta$。よって $T(\delta)\subseteq T(\beta)$。$x\notin T(\beta)$ なので $x\notin S(T(\beta),N)$ となる $N\ge1$ がある（$N$ は $x$ だけで決まる）。$k\ge N+2$ なら $x\in S(T(\delta),k-2)\subseteq S(T(\delta),N)\subseteq S(T(\beta),N)$ となり矛盾。よって $k\le N+1$。各 $k$ では (b) より該当する $\delta$ は高々 1 個。∎

### D-L4（Lemma 7）
- 主張: $M$ を閉集合、$\mathcal B$ を閉集合の CP 族、$T$ を D-L2 の作用素とする。各 $B\in\mathcal B$ に閉集合の空でない族 $\mathcal W(B)$ が対応して、次を満たす。
  (i) $\bigcup_{B\in\mathcal B}\mathcal W(B)$ は CP。
  (ii) 各 $W\in\mathcal W(B)$ で $B\subseteq W$、$W\cap M=B\cap M$。
  (iii) 各 $W\in\mathcal W(B)$ で $B\setminus M\subseteq\operatorname{int}W$、$(W\setminus M)\cap\operatorname{cl}T(X\setminus B)=\emptyset$。
  (iv) $B\setminus M\subseteq O$ となる任意の開集合 $O$ に対し、$W\setminus M\subseteq O$ となる $W\in\mathcal W(B)$ がある。
  とくに $\mathcal W(B)|(X\setminus M)$ は $B\setminus M$ の $X\setminus M$ における閉近傍基で、$\mathcal W(B)|M=\{B\cap M\}$。
- 依存: D-L1、D-L2、D-L3、[L-0270](3)
- 証明:
  1. $\mathcal B\cup\{M\}$ は閉 CP 族である。これに D-L3 を適用し、$\Lambda_0:=\{\lambda:F_\lambda\cap M=\emptyset\}$、$\Lambda(B):=\{\lambda\in\Lambda_0:F_\lambda\subseteq B\}$ とする。
  2. $B\setminus M\subseteq\bigcup_{\lambda\in\Lambda(B)}F_\lambda$：$x\in B\setminus M$ は D-L3(a) よりある $F_\lambda$ に属し、(d) より $F_\lambda\subseteq B$。$F_\lambda$ が $M$ と交われば (d) より $F_\lambda\subseteq M$ となり $x\notin M$ に反する。
  3. $\lambda\in\Lambda_0$ に対し、[L-0270](3)（F1）で閉集合 $F_\lambda$ の CP 閉近傍基 $\mathcal C_\lambda$ をとり、$\mathcal B_\lambda:=\{C\in\mathcal C_\lambda:C\subseteq V_\lambda\setminus M\}$ とする。$V_\lambda\setminus M$ は $F_\lambda$ を含む開集合なので、$\mathcal B_\lambda$ も $F_\lambda$ の閉近傍基で、部分族なので CP である。
  4. $\Delta(B)$ を、選択 $C=(C_\lambda)\in\prod_{\lambda\in\Lambda(B)}\mathcal B_\lambda$ で $W(C):=\bigcup_{\lambda\in\Lambda(B)}C_\lambda$ が $\operatorname{cl}T(X\setminus B)$ と交わらないもの全体とし、$\mathcal W(B):=\{B\cup W(C):C\in\Delta(B)\}$ とする。$W(C)\cap M=\emptyset$ である。$\Lambda(B)=\emptyset$（とくに $B\setminus M=\emptyset$）なら空な選択がただ 1 つあり、$\mathcal W(B)=\{B\}$。
  5. (iv) と非空性：$O$ を $B\setminus M$ を含む開集合とする。$\lambda\in\Lambda(B)$ では $F_\lambda\subseteq B\setminus M\subseteq O$。D-L2(c) より $\operatorname{cl}T(X\setminus B)\setminus M\subseteq X\setminus B$ なので、$F_\lambda\cap\operatorname{cl}T(X\setminus B)=\emptyset$。よって $N_\lambda:=O\cap(V_\lambda\setminus M)\setminus\operatorname{cl}T(X\setminus B)$ は $F_\lambda$ を含む開集合で、$C_\lambda\subseteq N_\lambda$ となる $C_\lambda\in\mathcal B_\lambda$ を選べる。この $C$ は $\Delta(B)$ に属し、$(B\cup W(C))\setminus M=(B\setminus M)\cup W(C)\subseteq O$。$O=X$ とすれば $\mathcal W(B)\ne\emptyset$。
  6. (ii)(iii)：$B\subseteq B\cup W(C)$ と $(B\cup W(C))\cap M=B\cap M$ は手順 4 から出る。手順 2 と $F_\lambda\subseteq\operatorname{int}C_\lambda$ より $B\setminus M\subseteq\operatorname{int}(B\cup W(C))$。$W\setminus M=(B\setminus M)\cup W(C)$ で、$B\setminus M$ は D-L2(c) より、$W(C)$ は定義より $\operatorname{cl}T(X\setminus B)$ と交わらない。
  7. (i)：$B_i\in\mathcal B$、$C^i\in\Delta(B_i)$（$i\in I$、$I=\emptyset$ も許す）を任意にとる。$Y:=\bigcup_i\bigl(B_i\cup W(C^i)\bigr)$ が閉であることを示す。$B^*:=\bigcup_iB_i$ は CP 性より閉。$y\notin Y$ とする。
  8. **$y\in M$ の場合。** $y\notin B^*$ なので、D-L2(b) より $y\in T(X\setminus B^*)$。D-L2(d) より $T(X\setminus B^*)\subseteq T(X\setminus B_i)$ だから、この開集合はどの $W(C^i)$ とも交わらない。D-L2(a) より $B^*$ とも交わらない。よって $y$ の近傍で $Y$ と交わらない。
  9. **$y\notin M$ の場合。** $y\notin B^*$ と D-L1(iii) より、$y\notin\operatorname{cl}S(B^*,N)$ となる $N$ がある。$O_1:=X\setminus\operatorname{cl}S(B^*,N)$ とする。$\lambda\in\Lambda(B_i)$ で $n(\lambda)\ge N$ なら、D-L3(e) と D-L1(iv)(ii) より $C^i_\lambda\subseteq V_\lambda\subseteq S(F_\lambda,n(\lambda))\subseteq S(B^*,n(\lambda))\subseteq S(B^*,N)$ なので、$O_1$ と交わらない。
  10. $1\le k<N$ の各層は D-L3(b) より離散なので、$y$ の開近傍 $O_2$ で、各 $k<N$ について層 $k$ の $V_\lambda$ の高々 1 個としか交わらないものがある。$O_2$ が交わるこれらの添字を $\lambda_1,\dots,\lambda_r$（$r<\infty$）とし、$E_j:=\bigcup\{C^i_{\lambda_j}:i\in I,\ \lambda_j\in\Lambda(B_i)\}$ とする。$E_j$ は CP 閉族 $\mathcal B_{\lambda_j}$ の元の和なので閉で、$y\notin Y$ より $y\notin E_j$。
  11. $O_1\cap O_2\setminus\bigl(B^*\cup E_1\cup\dots\cup E_r\bigr)$ は $y$ の開近傍である。手順 9、10 より $Y$ と交わらない。
  12. 手順 8、11 より $Y$ は閉。$\bigcup_B\mathcal W(B)$ の任意の部分族は各元の表示 $(B_i,C^i)$ を 1 つ選んで $Y$ の形に書ける。よって各元は閉で、任意の部分族の和は閉、すなわち CP。∎

## 目標の証明

- **F1**：[L-0270](3)。閉集合 $M$（$\emptyset$、$X$ を含む）に対する閉集合の CP 族で、各元の内部が $M$ を含み、$M$ を含む任意の開集合がある元を含む。
- **F3**：D-L1。
- **Fact 4**：D-L3。$\mathcal F=\{F_\lambda\}$、$\mathcal F(k)=\{F_\lambda:n(\lambda)=k\}$、$V(F_\lambda)=V_\lambda$。D-L3 の番号付けは添字付き族である。同じ集合が 2 つの層に現れても (a)〜(g) はそのまま成り立つ。
- **Lemma 6**：D-L2。
- **Lemma 7**：D-L4。$M=\emptyset$ の場合は、閉 CP 族 $\mathcal B$ の各元 $B$ の閉近傍基 $\mathcal W(B)$ を、和全体が CP になるようにとれることを述べる（原論文 p.7 の Lemma 12 の最初の段が使う形）。$M=X$ の場合は $\mathcal W(B)=\{B\}$。

**(H15) への影響**：この 5 主張が検証に通れば、(H15) の証明のうち性質 (P) を使わない下半分がそろう。原論文の p.5〜p.10（Lemma 9〜14、Theorem 15）は、この草稿では扱っていない。p.9〜p.10 の Theorem 15 の証明を画像で読んだ範囲では、タイルについて引いているのは各層の離散性と D-L3(d) で、star-finite 性を引く箇所は目に付かなかった（上段の証明は確かめていない）。

## 行き詰まった箇所
標的の範囲では、残った段はない。(H15) の上段は未着手。

## 探索の記録（短く）
- [L-0050] を土台に star-finite 性と $V(F)\subseteq S(F,n)$ を足す方法は、試す前に、原論文の型と層による構成を直接書く方法に切り替えた。こちらは [L-0035] を使わずに済んだ。
- Lemma 7 の印刷どおりの $B\cap W(\delta)$ は、上の例で (ii) を満たさないので捨てた。
- Q-0030 の草稿と計算実験は使っていない。

## 形式化メモ
- D-L1：`Nat.rec` で $S$ を定義する。閉集合の引数は全域関数にして `IsClosed F` を仮定に付けるのがよい。[L-0013] の $H$ の引数の形に合わせる。
- D-L2：有限和の閉包（`Set.Finite.closure_biUnion`）。
- D-L3：型 $\beta(x)$ は `Set (Set X)`、$\Delta$ は `Set.range β`、$\Lambda$ は部分型にする。[L-0024] を層ごとに適用して選択する。$k-2$ の端（$k=1$）は、`S F (k-2)`（自然数の引き算で $0$ になり $S(\cdot,0)=X$）でそのまま扱える。
- D-L4：CP は「添字付き族の和が閉」の形で示すと短い。$\mathcal W(B)$ は依存関数型の像として定義する。
- 台帳に登録するなら、D-L1、D-L2、D-L3、D-L4 の 4 件に分け、F1 は [L-0270](3) を引くのがよいと考える。
