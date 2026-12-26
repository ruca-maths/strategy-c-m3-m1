# L-0397

## 主張
CP 族とは、任意の部分族の和の閉包が各元の閉包の和に等しい族をいう。性質 (P) は [L-0370] の定義（全ての開集合 $O$ と $p\in\operatorname{cl}O\setminus O$ に対し、閉集合の CP 族 $\mathcal B_0$ で、$p$ の任意の開近傍 $U$ に $p\in B\subseteq U$ となる元があり、全ての元が $B=\operatorname{cl}(B\cap O)$ を満たすものがある）とする。$X$ を (P) を持つ $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）とする。このとき次が成り立つ。(a) 全ての閉集合 $M\subseteq X$ は、正則閉集合からなる CP 族 $\mathcal Q$ で、全ての $Q\in\mathcal Q$ が $M\subseteq\operatorname{int}Q$ を満たし、$M$ を含む任意の開集合がある $Q\in\mathcal Q$ を含むものを持つ。(b) 全ての閉集合 $M$ は CP 外開基（開集合の CP 族で、全ての元が $M$ を含み、$M$ を含む任意の開集合がある元を含むもの）を持つ。(c) $X$ は $M_1$ 空間（`Proj.IsM1`）である。

## 仮定
- X は (P) を持つ M_3 空間

## 依存補題
- [L-0005]
- [L-0007]
- [L-0009]
- [L-0013]
- [L-0024]
- [L-0033]
- [L-0035]
- [L-0050]
- [L-0186]
- [L-0270]
- [L-0297]
- [L-0390]
- [L-0391]
- [L-0393]
- [L-0396]

## 証明
$\operatorname{cl},\operatorname{int}$ は断らなければ $X$ でとる。$G$ は [L-0007] の写像。$X$ は正則なので [L-0297] が使える。$M$ を閉集合とする。
1. [L-0270](3) で $M$ の閉 CP 近傍基 $\mathcal B$（全ての $B$ で $M\subseteq\operatorname{int}B$）をとる。[L-0050] を $\mathcal B$ に使い、閉被覆の層 $\mathcal F(n)$（$n\ge1$、各層は離散）で、タイル $F\in\bigcup\mathcal F(n)$ と $B\in\mathcal B$ に $F\cap B\ne\emptyset\Rightarrow F\subseteq B$ となるものをとる。$X'(n):=\bigcup\mathcal F(n)\setminus\bigcup_{k<n}\bigcup\mathcal F(k)$ は $X$ の分割で、$X'_{\le n}:=\bigcup_{k\le n}X'(k)=\bigcup_{k\le n}\bigcup\mathcal F(k)$ は閉。$Z(n):=\operatorname{int}X'(n)$、$Z:=\bigcup_nZ(n)$、$Y:=X\setminus\operatorname{cl}Z$、$X(n):=X'(n)\cap Y$ とする。
2. $\{X(n)\}$ は空間 $Y$ で [L-0396] の仮定を満たす。$X_{\le n}=X'_{\le n}\cap Y$ は $Y$ で閉。$x\in X(n)$ の開近傍 $N\subseteq Y$ が $\bigcup_{t>n}X(t)$ と交わらないとすると $N\setminus X'_{\le n-1}\subseteq X'_{\le n}$。$N\setminus X'_{\le n-1}$（$X'_{\le0}=\emptyset$）は $x$ の開近傍で $X'(n)$ に含まれるので $x\in Z(n)\subseteq Z$ となり、$x\in Y$ に反する。よって $X(n)\subseteq\operatorname{cl}_Y(Y\setminus X_{\le n})$。
3. $\operatorname{cl}Z$ は (P) を持つ $M_3$ 空間（[L-0297]、[L-0005]）。$M_0:=\operatorname{cl}Z\setminus Z$ は $\operatorname{cl}Z$ で閉で、補集合 $Z$ は稠密。$\{B\cap M_0:B\in\mathcal B\}$ は $M_0$ の閉 CP 族なので、空間 $\operatorname{cl}Z$ で [L-0393] を使い、族 $\mathcal V(B\cap M_0)$ を得る。
4. $\Delta:=\{(B_1,B_2)\in\mathcal B^2:B_1\subseteq\operatorname{int}B_2\}$。$\delta\in\Delta$ に対し、[L-0393](iii) で $W_1\in\mathcal V(B_1\cap M_0)$ を $W_1\subseteq\operatorname{int}B_2$ と選び、$E(\delta):=(B_1\cap\operatorname{cl}Z)\cup W_1$ とする。$\{E(\delta)\}_{\delta\in\Delta}$ は閉 CP 族（$\mathcal B$ の跡と $\mathcal V$ の CP 性）で、$E(\delta)\subseteq\operatorname{cl}Z\cap\operatorname{int}B_2$、$E(\delta)\cap M_0=W_1\cap M_0$（$B_1\cap M_0\subseteq W_1$）。
5. [L-0186]（$S=\operatorname{cl}Z$）より、閉離散集合 $D_n$（互いに素にとる）の和 $D\subseteq\operatorname{cl}Z$ で、全ての $\delta$ で $\operatorname{cl}(E(\delta)\cap D)=E(\delta)$ となるものがある。
6. $p\in D_n\cap Z$ に対し、$p\in Z(m)$ となる $m$ と $p$ を含む $F\in\mathcal F(m)$ は一意である。$V(p):=F\cap Z(m)$ は開である（$\mathcal F(m)$ は離散で元は互いに素なので、$F\cap Z(m)$ は $Z(m)$ から $\mathcal F(m)$ の他の元の和（閉）を除いた集合）。[L-0024] で $D_n$ の点の離散開拡大 $U(p)$ をとり、正則性より開集合 $O(p)$ を $p\in O(p)\subseteq\operatorname{cl}O(p)\subseteq U(p)\cap G(\{p\},n)\cap V(p)$ ととる。$O(p)$ は $\delta$ によらない。
7. $R(\delta):=E(\delta)\cup\bigcup\{\operatorname{cl}O(p):p\in D\cap Z\cap E(\delta)\}$。$\{R(\delta)\}_{\delta\in\Delta}$ は閉 CP 族である。任意の添字の族の和は、閉集合 $K=\bigcup E(\delta_\alpha)$ に、ある $E(\delta_\alpha)$ に属する $p\in D\cap Z$ の $\operatorname{cl}O(p)$ を足したもので、[L-0390]（$F_p=\{p\}$、$n_p=n$、$U_p=U(p)$、$H_p=\operatorname{cl}O(p)$）より閉。
8. $B_1\cap\operatorname{cl}Z\subseteq R(\delta)\subseteq\operatorname{cl}Z\cap B_2$。左は定義による。右は、$E(\delta)$ については手順 4。$p\in D\cap Z\cap E(\delta)$ については、$\operatorname{cl}O(p)\subseteq V(p)\subseteq Z(m)\subseteq Z\subseteq\operatorname{cl}Z$ であり、$p\in B_2$ なので $p$ のタイル $F$ は $F\subseteq B_2$、よって $V(p)\subseteq B_2$。
9. $R(\delta)=\operatorname{cl}\operatorname{int}R(\delta)$。$\supseteq$ は閉性。各 $O(p)$ は開で $R(\delta)$ に含まれるので $\operatorname{cl}O(p)\subseteq\operatorname{cl}\operatorname{int}R(\delta)$。$E(\delta)=\operatorname{cl}(E(\delta)\cap D)$ なので、$q\in E(\delta)\cap D$ が $\operatorname{cl}\operatorname{int}R(\delta)$ に属することを示せばよい。$q\in Z$ なら $q\in O(q)\subseteq\operatorname{int}R(\delta)$。$q\in M_0$ なら、手順 4 より $q\in W_1\cap M_0$ で、[L-0393](ii) より $q\in\operatorname{cl}\operatorname{int}_{\operatorname{cl}Z}W_1$。$\operatorname{int}_{\operatorname{cl}Z}W_1=N\cap\operatorname{cl}Z$（$N$ は $X$ の開集合）と書くと、$N\cap Z$ は $X$ の開集合で $W_1\subseteq R(\delta)$ に含まれ、$q\in\operatorname{cl}(N\cap\operatorname{cl}Z)\subseteq\operatorname{cl}(N\cap Z)\subseteq\operatorname{cl}\operatorname{int}R(\delta)$。
10. $Y$ は開で、(P) を持つ $M_3$ 空間。手順 2 より [L-0396] を $Y$ と跡 $\{B\cap Y:B\in\mathcal B\}$（$Y$ の閉 CP 族）に使い、族 $\mathcal Y(B\cap Y)$ を得る（元は $Y$ で正則閉、全体は $Y$ で CP、全ての元で $B\cap Y\subseteq\operatorname{int}W$、$B\cap Y$ の近傍基）。$T$ を閉集合 $\operatorname{cl}Z$ に対する [L-0391] の作用素とする。
11. $\mathcal Q:=\{W\cup R(\delta):\delta=(B_1,B_2)\in\Delta,\ W\in\mathcal Y(B_1\cap Y),\ W\cap\operatorname{cl}T(X\setminus B_1)=\emptyset\}$。
12. $\mathcal Q$ は閉 CP 族である。任意の部分族の元を $W_\alpha\cup R(\delta_\alpha)$、$\delta_\alpha=(B_1^\alpha,B_2^\alpha)$ とする。$\bigcup R(\delta_\alpha)$ は閉（手順 7）。$\bigcup W_\alpha$ は $Y=X\setminus\operatorname{cl}Z$ で閉なので、その閉包で足りない点は $\operatorname{cl}Z$ にしかない。$x\in\operatorname{cl}Z\setminus\bigcup R(\delta_\alpha)$ とすると、手順 8 より $x\notin K_1:=\bigcup B_1^\alpha$（閉）。$x\in T(X\setminus K_1)$ で、$T(X\setminus K_1)\subseteq T(X\setminus B_1^\alpha)$ はどの $W_\alpha$ とも交わらない。$T(X\setminus K_1)\setminus\bigcup R(\delta_\alpha)$ は $x$ の開近傍で和と交わらない。よって和は閉。
13. 各 $Q=W\cup R(\delta)$ は正則閉である。$Y$ は開で $W$ は $Y$ で正則閉なので $W\subseteq\operatorname{cl}\operatorname{int}W$。手順 9、12 と合わせて $Q=\operatorname{cl}\operatorname{int}Q$。
14. $B_1\cap Y\subseteq\operatorname{int}W$（手順 10、全ての $W$ で成り立つ）と $B_1\cap\operatorname{cl}Z\subseteq R(\delta)$ より $B_1\subseteq Q$。よって $M\subseteq\operatorname{int}B_1\subseteq\operatorname{int}Q$。
15. 開集合 $O\supseteq M$ をとる。$B_2\in\mathcal B$ を $B_2\subseteq O$、$B_1\in\mathcal B$ を $B_1\subseteq\operatorname{int}B_2$ ととる。$U:=(\operatorname{int}B_2\cap Y)\setminus\operatorname{cl}T(X\setminus B_1)$ は開で $B_1\cap Y$ を含む（[L-0391](c) より、$Y$ の点が $\operatorname{cl}T(X\setminus B_1)$ に属せば $B_1$ の外にある）。$W\in\mathcal Y(B_1\cap Y)$ を $W\subseteq U$ ととれば $Q=W\cup R(\delta)\in\mathcal Q$ で、手順 8 より $Q\subseteq B_2\subseteq O$。手順 12〜15 で (a)。
16. [L-0009] より $\{\operatorname{int}Q:Q\in\mathcal Q\}$ は CP 開族で、手順 14、15 と $\operatorname{int}Q\subseteq Q$ より $M$ の外開基である。これで (b)。[L-0035] の $\sigma$-離散閉ネットワークの各元（閉集合）に (b) を使い、[L-0033](2) より $X$ は $M_1$。これで (c)。∎
