# 草稿 R30-P2

## 結果の分類
完全な証明（草稿、未検証）。

- 方向の標的（開遺伝、Lemma 9〜12、Remark 13）を証明する。
- 下半分の仮定 (F1)、Fact 4、Lemma 6、7 は、仮定として残さない。(F1) は [L-0270](3)、Fact 4 の必要な部分は [L-0050] で置き換え、Lemma 6、7 はここで証明する（D-L2、D-L3）。
- その結果、上段（Lemma 14、Theorem 15）も書けたので、(H15) 全体の証明を D-L8 に置く。
- 主定理 $\Phi$（全ての $M_3$ 空間は $M_1$）は証明していない。
- (H15) は文献で既知の定理（Mizokami–Shimane 2000, Thm 15）の書き起こしである。

## 目標（明示形）と SPEC との関係

空間は `Type 0`、$M_3$・$M_1$ は SPEC §2 の定義。CP は閉包保存。「閉 CP 族」は閉集合からなる CP 族（任意の部分族の和が閉）。添字付き族についても、任意の添字部分集合の和が閉であることをいう。$\mathrm{cl}$、$\mathrm{Int}$ は断らなければ全体空間でとる。性質 (P) は [L-0370]・[L-0297] の定義である。

- 開遺伝：[L-0297] そのもの（開部分空間と正則閉部分空間）。
- Lemma 9〜11：D-L4〜D-L6。
- Lemma 12、Remark 13：D-L7。
- (H15)：(P) を持つ $M_3$ 空間は $M_1$。さらに全閉集合が CP 外開基を持つ（D-L8）。

SPEC の $\Phi$ との関係：(H15) は $\Phi$ に仮定 (P) を足した弱い形である。D-L8 が検証に合格すれば、[L-0370](3) から $\Phi\iff\Psi$ が仮定なしになる（[L-0370](2) による）。

言い換えの確認：台帳には [L-0298]（(H15) の $A_H$ を使う同値形）があるが、この草稿では使わず、直接証明する。

## 概略
1. 共通の貼り合わせ補題 D-L1：小さな閉集合 $H_i\subset U_i\cap G(F_i,n_i)$ を、$F_i\subset K$ の範囲でいくつ $K$ に足しても閉である。
2. D-L2（L1 作用素）と D-L3（L2 拡大）を短く証明する。
3. D-L4 で (P) を使い、$M$ の閉 CP 族を「跡の点が内部の閉包に入る」閉 CP 近傍基に拡大する。
4. D-L5、D-L6 はその相対版。D-L7 は帰納で正則閉の CP 近傍基を作る。
5. D-L8 は、[L-0050] のタイルで $X$ を開集合 $Y=X\setminus\mathrm{cl}Z$ と $\mathrm{cl}Z$ に分け、両側の正則閉集合を貼り合わせる。最後に [L-0009]、[L-0035]、[L-0033](2) を使う。

## 補題と証明

以下、$G(F,n)$（$F$ 閉、$n\in\mathbb N$）は [L-0007] の開集合。$F\subset G(F,n+1)\subset G(F,n)$、$F\subset F'$ なら $G(F,n)\subset G(F',n)$、$F=\bigcap_n\mathrm{cl}\,G(F,n)$。

使う基本事実：
- $M_3$ の部分空間は $M_3$ [L-0005]。$M_3$ 空間は正則 [L-0002]、正規 [L-0013]。
- 閉 CP 族 $\mathcal B$ の、部分空間 $S$ への跡 $\{B\cap S\}$ は $S$ の閉 CP 族である。部分族の跡の和は、和の跡だからである。

### D-L1（貼り合わせ）
- 主張: $X$ は $M_3$。添字集合 $I$ の各 $i$ に、$n_i\in\mathbb N$、閉集合 $F_i$、開集合 $U_i$、閉集合 $H_i\subset U_i\cap G(F_i,n_i)$ があり、各 $n$ で $\{U_i:n_i=n\}$ は添字付き族として局所有限とする。このとき、任意の閉集合 $K$ と $J\subset\{i:F_i\subset K\}$ に対し、$K\cup\bigcup_{i\in J}H_i$ は閉である。
- 依存: [L-0007]
- 証明:
  1. $x\notin K\cup\bigcup_JH_i$ とする。$x\notin K$ なので、$x\notin\mathrm{cl}\,G(K,N)$ となる $N$ がある [L-0007](3)。
  2. $i\in J$、$n_i\ge N$ なら、$H_i\subset G(F_i,n_i)\subset G(K,n_i)\subset G(K,N)$ [L-0007](1),(2)。
  3. 各 $n<N$ で、$\{H_i:i\in J,\ n_i=n\}$ は局所有限な閉集合族なので、和は閉で、$x$ を含まない。
  4. よって $K\cup\bigcup_JH_i$ は閉集合 $K\cup\mathrm{cl}\,G(K,N)\cup\bigcup_{n<N}\bigcup_{i\in J,n_i=n}H_i$ に含まれる集合であり、その閉包は $x$ を含まない（$x$ はこの閉集合に属さない）。∎

### D-L2（原論文 Lemma 6、L1 作用素）
- 主張: $X$ は $M_3$、$M$ は閉。単調な $T:\tau\to\tau$ があり、全ての開 $O$ で $T(O)\cap M=O\cap M$、$\mathrm{cl}\,T(O)\setminus M\subset O$、$T(O)\subset O$。
- 依存: [L-0013]
- 証明:
  1. [L-0013] の $H$ を使い、互いに素な閉集合 $A,B$ に $H'(A,B)=H(A,B)\setminus\mathrm{cl}\,H(B,A)$ とおく。$A\subset H'(A,B)\subset X\setminus B$ である。$A\subset A'$、$B'\subset B$ なら $H'(A,B)\subset H'(A',B')$ である。また $H'(A,B)\cap H'(B,A)=\emptyset$ である。最後の式は、左の第1因子が $\mathrm{cl}\,H(A,B)$ の中、第2因子がその外にあることによる。
  2. $T(O)=\bigcup_{x\in O\cap M}H'(\{x\},X\setminus O)$ とおく。1 から $T(O)\subset O$、$T(O)\cap M=O\cap M$、単調性が出る。
  3. $z\notin M$、$z\notin O$ とする。$x\in O\cap M$ に対し、$H'(\{x\},X\setminus O)\subset H'(M,\{z\})$（1 の単調性）で、これは $H'(\{z\},M)$ と交わらない。よって $z$ の開近傍 $H'(\{z\},M)$ は $T(O)$ と交わらない。したがって $\mathrm{cl}\,T(O)\setminus M\subset O$。∎

### D-L3（原論文 Lemma 7、L2 拡大）
- 主張: $X$ は $M_3$、$M$ は閉、$\mathcal B$ は閉 CP 族。各 $B\in\mathcal B$ に閉集合の族 $\mathcal W(B)$ があり、次を満たす。
  - (i) $\bigcup_B\mathcal W(B)$ は CP。
  - (ii) 全ての $W\in\mathcal W(B)$ で、$B\subset W$、$W\cap M=B\cap M$、$B\setminus M\subset\mathrm{Int}\,W$。
  - (iii) 開集合 $U\subset X\setminus M$ が $B\setminus M$ を含めば、$W\setminus M\subset U$ となる $W\in\mathcal W(B)$ がある。
  - とくに $M=\emptyset$ なら、$\mathcal W(B)$ は $B$ の閉近傍基である。
- 依存: D-L1、[L-0050]、[L-0024]、[L-0013]、[L-0270](3)
- 証明:
  1. $\mathcal B\cup\{M\}$（閉 CP）に [L-0050] を使い、$\sigma$-離散閉被覆 $\mathcal F^*=\bigcup_k\mathcal F^*_k$ をとる。各 $F\in\mathcal F^*$ と $A\in\mathcal B\cup\{M\}$ で、$F\cap A\ne\emptyset$ なら $F\subset A$。
  2. $I=\{(k,F):F\in\mathcal F_k^*,\ F\ne\emptyset,\ F\cap M=\emptyset\}$ とおく。[L-0024] で、各 $k$ に離散開拡大 $\{U(F):F\in\mathcal F^*_k\}$ をとる。正規性により、開 $N_i$（$i=(k,F)\in I$）で $F\subset N_i\subset\mathrm{cl}N_i\subset U(F)\cap G(F,k)\setminus M$ となるものをとる。
  3. [L-0270](3) の $F$ の閉 CP 近傍基のうち、$\mathrm{cl}N_i$ に含まれる元を $\mathcal C_i$ とする。$\mathcal C_i$ は CP で、各元は $F$ を内部に含み、$F$ の近傍基である（開 $O\supset F$ に対し $O\cap N_i$ に入る元をとる）。
  4. $I(B)=\{(k,F)\in I:F\subset B\}$ とし、$\delta\in\prod_{i\in I(B)}\mathcal C_i$ に対し $W=B\cup\bigcup_{i\in I(B)}\delta_i$ とする。この全体を $\mathcal W(B)$ とする。
  5. $\delta_i\subset X\setminus M$ なので $B\subset W$、$W\cap M=B\cap M$。
  6. $x\in B\setminus M$ とする。$x\in F\in\mathcal F^*_k$ をとる。$F\cap B\ne\emptyset$ なので $F\subset B$。$F\cap M\ne\emptyset$ なら $F\subset M$ となり $x\notin M$ に反する。よって $(k,F)\in I(B)$ で、$x\in F\subset\mathrm{Int}\,\delta_{(k,F)}\subset\mathrm{Int}\,W$。
  7. (iii)：$i=(k,F)\in I(B)$ なら $F\subset B\setminus M\subset U$ なので、$\delta_i\subset U$ と選べる。このとき $W\setminus M=(B\setminus M)\cup\bigcup\delta_i\subset U$。
  8. CP：$\mathcal W(B_\alpha)$ の元 $W_\alpha$（データ $\delta^\alpha$）の任意の族をとる。$K=\bigcup B_\alpha$ は閉。$J=\bigcup_\alpha I(B_\alpha)$、$i\in J$ に $H_i=\bigcup\{\delta^\alpha_i:i\in I(B_\alpha)\}$ とおくと、$\mathcal C_i$ の CP 性から $H_i$ は閉で、$H_i\subset U(F)\cap G(F,k)$、$F\subset K$。D-L1 から $\bigcup W_\alpha=K\cup\bigcup_JH_i$ は閉。各 $W$ の閉性はその特別な場合である。∎

### D-L4（原論文 Lemma 9）
- 主張: $X$ は (P) を持つ $M_3$、$M$ は閉で $X\setminus M$ は稠密、$\mathcal B$ は $M$ の閉集合の CP 族。各 $B$ に閉集合の族 $\mathcal W(B)$ があり、(i) $\bigcup_B\mathcal W(B)$ は CP、(ii) 全ての $W\in\mathcal W(B)$ で $B\subset W$ かつ $\mathrm{cl}(\mathrm{Int}\,W)\cap M=W\cap M$、(iii) 開 $U\supset B$ に対し $W\subset U$ となる $W\in\mathcal W(B)$ がある。
- 原論文の形（$Y$ は (P) を持つ $M_3$、$O$ は開、$X=\mathrm{cl}_YO$、$M=\partial O$）はこれから出る。$X$ は $M_3$ [L-0005] で (P) を持ち [L-0297]、$X\setminus M=O$ は $X$ で稠密だからである。
- 依存: D-L1、D-L3、[L-0186]、[L-0024]、[L-0013]、[L-0007]
- 証明:
  1. $\mathcal B$ は $X$ の閉 CP 族である。[L-0186]（$S=M$）により、$D=\bigcup_nD_n\subset M$（各 $D_n$ は閉離散）で、全ての $B$ で $\mathrm{cl}(B\cap D)=B$ となるものがある。$D_n$ を $D_n\setminus\bigcup_{k<n}D_k$ に替えて、互いに素とする。
  2. $p\in D_n$ に対し、[L-0024] で $D_n$ の離散開拡大 $U(p)$ をとり、開 $N_p$ を $p\in N_p\subset\mathrm{cl}N_p\subset U(p)\cap G(\{p\},n)$ ととる。
  3. $p\in M\subset\mathrm{cl}(X\setminus M)$ なので、(P) を $(X\setminus M,p)$ に使って閉 CP 族 $\mathcal B_p$ をとる。$\mathcal G(p)=\{G\in\mathcal B_p:p\in G\subset\mathrm{cl}N_p\}$ とする。$\mathcal G(p)$ は CP で、各 $G$ は $G=\mathrm{cl}(G\setminus M)$ を満たす。$p$ の任意の開近傍 $V$ に対し $p\in G\subset V$ となる $G\in\mathcal G(p)$ がある（$V\cap N_p$ に (P) の局所ネットワーク性を使う）。
  4. $\delta\in\prod_{p\in D\cap B}\mathcal G(p)$ に対し $W'=B\cup\bigcup\delta_p$ とし、全体を $\mathcal W'(B)$ とする。
  5. $\mathcal W'=\bigcup_B\mathcal W'(B)$ は閉 CP 族である。元の任意の族 $W'_\alpha=B_\alpha\cup\bigcup\delta^\alpha_p$ に対し、$K=\bigcup B_\alpha$（閉）、$H_p=\bigcup\{\delta^\alpha_p:p\in B_\alpha\}$（閉）とおき、D-L1（$F_p=\{p\}\subset K$、$n_p=n$、$U_p=U(p)$）を使う。
  6. $W'\in\mathcal W'(B)$ は $W'=\mathrm{cl}(W'\setminus M)$ を満たす。各 $\delta_p=\mathrm{cl}(\delta_p\setminus M)$ である。とくに $p\in D\cap B$ は $\mathrm{cl}(W'\setminus M)$ に属するので、$B=\mathrm{cl}(B\cap D)\subset\mathrm{cl}(W'\setminus M)$。逆の包含は $W'$ が閉であることによる。
  7. 開 $U\supset B$ に対し、3 で $\delta_p\subset U$ と選べば $B\subset W'\subset U$。
  8. D-L3 を $(M,\mathcal W')$ に使い、$W'\in\mathcal W'$ の拡大 $\mathcal W''(W')$ をとる。$\mathcal W(B)=\bigcup\{\mathcal W''(W'):W'\in\mathcal W'(B)\}$ とする。(i) は D-L3(i)。
  9. (ii)：$W\in\mathcal W''(W')$ とする。$B\subset W'\subset W$、$W\cap M=W'\cap M$、$W'\setminus M\subset\mathrm{Int}\,W$。よって $\mathrm{cl}\,\mathrm{Int}\,W\supset\mathrm{cl}(W'\setminus M)=W'\supset W'\cap M=W\cap M$。逆の包含は $W$ が閉であることによる。
  10. (iii)：7 の $W'\subset U$ をとる。D-L3(iii) を開集合 $U\setminus M\supset W'\setminus M$ に使い、$W\setminus M\subset U$ とする。$W\cap M=W'\cap M\subset U$ なので $W\subset U$。∎

注：$W\cap M=B$ は主張していない（$\delta_p$ が $B$ の外の $M$ の点を含むことを、この構成は排除しない）。

### D-L5（原論文 Lemma 10）
- 主張: $X,M$ は D-L4 と同じ。$\mathcal B$ は $X$ の閉 CP 族。D-L4 の (i)〜(iii) を満たす $\mathcal W(B)$ がある。
- 依存: D-L4
- 証明:
  1. 跡 $\{B\cap M\}$ は $M$ の閉 CP 族なので、D-L4 の $\mathcal W'(B\cap M)$ がある。$\mathcal W(B)=\{B\cup W:W\in\mathcal W'(B\cap M)\}$ とする。
  2. CP：$\bigcup(B_\alpha\cup W_\alpha)=\bigcup B_\alpha\cup\bigcup W_\alpha$ は閉集合2つの和である。
  3. (ii)：$B\subset B\cup W$。$B\cap M\subset W$ なので $(B\cup W)\cap M=W\cap M\subset\mathrm{cl}\,\mathrm{Int}\,W\subset\mathrm{cl}\,\mathrm{Int}(B\cup W)$。逆の包含は閉性による。
  4. (iii)：開 $U\supset B$ に対し $W\subset U$ をとれば $B\cup W\subset U$。∎

### D-L6（原論文 Lemma 11）
- 主張: $X$ は (P) を持つ $M_3$、$X_1\subset M$ はともに閉、$M\setminus X_1\subset\mathrm{cl}(X\setminus M)$、$\mathcal B$ は閉 CP 族（$X_1=\emptyset$ も許す）。閉集合の族 $\mathcal W(B)$ があり、(i) $\bigcup\mathcal W(B)$ は CP、(ii) $W\in\mathcal W(B)$ なら $B\subset W$、$W\cap X_1=B\cap X_1$、$\mathrm{cl}\,\mathrm{Int}\,W\cap(M\setminus X_1)=W\cap(M\setminus X_1)$、(iii) 開 $O\supset B\setminus X_1$ に対し $W\setminus X_1\subset O$ となる $W\in\mathcal W(B)$ がある。
- 依存: D-L2、D-L5、[L-0297]、[L-0005]、[L-0002]
- 証明:
  1. $X^*=X\setminus X_1$ は (P) を持つ $M_3$ である。$M^*=M\setminus X_1$ は $X^*$ で閉で、$X^*\setminus M^*=X\setminus M$ は $X^*$ で稠密である。跡 $\{B\setminus X_1\}$ は $X^*$ の閉 CP 族なので、D-L5 の $\mathcal W'(B\setminus X_1)$ がある。
  2. $T$ を $X_1$ の L1 作用素（D-L2）とし、$\mathcal W(B)=\{B\cup W:W\in\mathcal W'(B\setminus X_1),\ W\cap\mathrm{cl}\,T(X\setminus B)=\emptyset\}$ とする。
  3. CP（各元の閉性を含む）：$S=\bigcup(B_\alpha\cup W_\alpha)$、$K=\bigcup B_\alpha$（閉）。$\bigcup W_\alpha$ は $X^*$ で閉なので、その $X$ での閉包は $\bigcup W_\alpha\cup X_1$ に含まれる。$x\in X_1\setminus K$ なら、$T(X\setminus K)$ は $x$ の開近傍である。$T(X\setminus K)\subset T(X\setminus B_\alpha)$ なので、これはどの $W_\alpha$ とも交わらない。よって $\mathrm{cl}S=S$。
  4. (ii)：$W\subset X^*$ なので $(B\cup W)\cap X_1=B\cap X_1$。$B\setminus X_1\subset W$ なので $B\subset B\cup W$ かつ $(B\cup W)\cap M^*=W\cap M^*$。D-L5(ii) より、これは $X^*$ での $\mathrm{cl\,Int}\,W$ に含まれ、したがって $\mathrm{cl}\,\mathrm{Int}(B\cup W)$ に含まれる（$X^*$ は開）。逆は閉性。
  5. (iii)：$O'=O\setminus(X_1\cup\mathrm{cl}\,T(X\setminus B))$ は開。$x\in B\setminus X_1$ は $\mathrm{cl}\,T(X\setminus B)$ に属さない。属せば D-L2 より $x\in X\setminus B$ となるからである。よって $B\setminus X_1\subset O'$。D-L5(iii) で $W\subset O'$ をとる。$B\cup W\in\mathcal W(B)$ で $(B\cup W)\setminus X_1\subset O$。∎

### D-L7（原論文 Lemma 12、Remark 13）
- 主張: $X$ は (P) を持つ $M_3$。$\{X(n)\}_{n\ge1}$ は $X$ の分割（空の項も可）で、$X_{\le n}:=\bigcup_{t\le n}X(t)$ は閉、$X(n)\subset\mathrm{cl}(X\setminus X_{\le n})$。$\mathcal B$ が閉 CP 族なら、各 $B$ に族 $\mathcal W(B)$ があり、$\bigcup_B\mathcal W(B)$ は正則閉集合の CP 族で、開 $U\supset B$ に対し $B\subset\mathrm{Int}\,W\subset W\subset U$ となる $W\in\mathcal W(B)$ がある。Remark 13（$X$ が (P) を持つ $M_3$ 空間の開部分空間の場合）は、[L-0297] と [L-0005] により同じ主張に含まれる。
- 依存: D-L2、D-L3、D-L6
- 証明:
  1. $\mathcal W(1)=\bigcup_B\mathcal W(B;1)$ を D-L3（$M=\emptyset$）の閉 CP 近傍基とする。
  2. $n\ge1$ で閉 CP 族 $\mathcal W(n)$ があるとき、D-L6 を $M=X_{\le n}$、$X_1=X_{\le n-1}$（$X_{\le0}=\emptyset$）、族 $\mathcal W(n)$ に使う（$M\setminus X_1=X(n)$）。各 $W\in\mathcal W(n)$ の族 $\mathcal W(W;n+1)$ と閉 CP 族 $\mathcal W(n+1)=\bigcup\mathcal W(W;n+1)$ を得る。$W'\in\mathcal W(W;n+1)$ は次を満たす。
     - (α) $W\subset W'$。
     - (β) $W'\cap X_{\le n-1}=W\cap X_{\le n-1}$。
     - (γ) $W'\cap X(n)\subset\mathrm{cl}\,\mathrm{Int}\,W'$。
     - (δ) 開 $O\supset W\setminus X_{\le n-1}$ に対し、$W'\setminus X_{\le n-1}\subset O$ となる $W'$ がある。
  3. $T_i$ を $X_{\le i}$ の L1 作用素とする。列 $\delta=(W_m)_{m\ge1}$ で、$W_1\in\mathcal W(B;1)$、$W_{m+1}\in\mathcal W(W_m;m+1)$、かつ全ての $m\ge3$ で次の (C$_m$) を満たすものの全体を $\Delta(B)$ とする。
     $$(\mathrm C_m)\qquad W_m\cap K_m\setminus X_{\le m-2}=\emptyset,\qquad K_m=\bigcup_{i=1}^{m-2}\mathrm{cl}\,T_i(X\setminus W_{i+1}).$$
     $W(\delta)=\bigcup_mW_m$、$\mathcal W(B)=\{W(\delta):\delta\in\Delta(B)\}$ とする。
  4. 全ての $i\ge1$、$m\ge1$ で $W_m\cap T_i(X\setminus W_{i+1})=\emptyset$。
     - $m\le i+1$ なら、(α) より $W_m\subset W_{i+1}$ で、$T_i(O)\subset O$ による。
     - $m\ge i+2$ は $m$ の帰納法。$x$ が左辺の点とする。$x\in X_{\le m-2}$ なら (β) より $x\in W_{m-1}$ となり、帰納法の仮定に反する。$x\notin X_{\le m-2}$ なら (C$_m$) に反する。
  5. $W(\delta)$ は閉。$p\notin W(\delta)$、$p\in X(n)$ とする。$p\in X_{\le n}\setminus W_{n+1}$ なので、D-L2 より $p\in T_n(X\setminus W_{n+1})$。4 より、この開近傍は $W(\delta)$ と交わらない。
  6. $W(\delta)=\mathrm{cl}\,\mathrm{Int}\,W(\delta)$。$x\in W(\delta)\cap X(n)$ とする。$x\in W_{n+1}$ である（添字 $\le n+1$ は (α)、それより先は (β) の反復で $W_m\cap X_{\le n}=W_{n+1}\cap X_{\le n}$）。(γ) より $x\in\mathrm{cl}\,\mathrm{Int}\,W_{n+1}\subset\mathrm{cl}\,\mathrm{Int}\,W(\delta)$。逆の包含は 5 による。
  7. $B\subset\mathrm{Int}\,W_1\subset\mathrm{Int}\,W(\delta)$（D-L3(ii)、$M=\emptyset$）。
  8. CP：$\delta^\alpha$ の任意の族をとり、$p\notin S=\bigcup W(\delta^\alpha)$、$p\in X(n)$ とする。$W^*=\bigcup_\alpha W^\alpha_{n+1}$ は $\mathcal W(n+1)$ の CP 性から閉で、$p\notin W^*$。よって $p\in T_n(X\setminus W^*)$。単調性より $T_n(X\setminus W^*)\subset T_n(X\setminus W^\alpha_{n+1})$ で、4 より、どの $W(\delta^\alpha)$ とも交わらない。
  9. 近傍基：開 $U\supset B$ をとり、$W_m\subset U$ を再帰的に選ぶ（従属選択）。
     - $W_1\subset U$ は D-L3(iii)、$W_2\subset U$ は (δ)（$n=1$、$O=U$）による。
     - $m\ge3$：(C$_3$)〜(C$_{m-1}$) を満たす $W_1,\dots,W_{m-1}\subset U$ があるとする。$O=U\setminus K_m$ は開。まず $W_{m-1}\setminus X_{\le m-2}\subset O$ を示す。$x$ が左辺の点で $x\in\mathrm{cl}\,T_i(X\setminus W_{i+1})$（$i\le m-2$）とする。$x\notin X_{\le i}$ なので、D-L2 より $x\notin W_{i+1}$。$i=m-2$ ならこれは $x\in W_{m-1}$ に反する。$i\le m-3$ なら、$x\in W_{m-1}\cap K_{m-1}\setminus X_{\le m-3}$ となり (C$_{m-1}$) に反する。
     - よって (δ)（$n=m-1$）で、$W_m\setminus X_{\le m-2}\subset O$ となる $W_m$ がとれる。これは (C$_m$) を満たす。(β) より $W_m\cap X_{\le m-2}=W_{m-1}\cap X_{\le m-2}\subset U$ なので、$W_m\subset U$。
     - こうして $\delta\in\Delta(B)$ で $W(\delta)\subset U$。∎

### D-L8（原論文 Lemma 14・Theorem 15、(H15)）
- 主張: $X$ が (P) を持つ $M_3$ なら、全ての閉集合 $M$ は、正則閉集合からなる CP 近傍基を持つ。したがって $M$ は CP 外開基を持ち、$X$ は $M_1$ である。
- 依存: D-L1、D-L2、D-L4、D-L7、[L-0270](3)、[L-0050]、[L-0186]、[L-0297]、[L-0005]、[L-0024]、[L-0013]、[L-0009]、[L-0035]、[L-0033](2)
- 証明:

**分割**
1. [L-0270](3) で $M$ の閉 CP 近傍基 $\mathcal B$ をとる（全ての $B$ で $M\subset\mathrm{Int}B$）。[L-0050] を $\mathcal B$ に使い、$\mathcal F(n):=\mathcal F^*_{n-1}$（$n\ge1$）とする。$X'(n)=\bigcup\mathcal F(n)\setminus\bigcup_{k<n}\bigcup\mathcal F(k)$ は $X$ の分割で、$X'_{\le n}=\bigcup_{k\le n}\bigcup\mathcal F(k)$ は閉である。$Z(n)=\mathrm{Int}\,X'(n)$、$Z=\bigcup Z(n)$、$Y=X\setminus\mathrm{cl}Z$、$X(n)=X'(n)\cap Y$ とする。
2. $\{X(n)\}$ は $Y$ で D-L7 の仮定を満たす。$X_{\le n}=X'_{\le n}\cap Y$ は $Y$ で閉。$x\in X(n)$ の開近傍 $N\subset Y$ が $\bigcup_{t>n}X(t)$ と交わらないとすると、$N\subset X'_{\le n}$。このとき $N\setminus X'_{\le n-1}$ は $x$ の開近傍で $X'(n)$ に含まれるので、$x\in Z(n)\subset Z$ となり、$x\in Y$ に反する。

**$\mathrm{cl}Z$ 側**
3. $\mathrm{cl}Z$ は (P) を持つ $M_3$ である [L-0297][L-0005]。$M_0=\mathrm{cl}Z\setminus Z$ は $\mathrm{cl}Z$ で閉で、補集合 $Z$ は稠密。$\{B\cap M_0\}$ に D-L4（全体空間は $\mathrm{cl}Z$）を使い、$\mathcal V(B\cap M_0)$ を得る。
4. $\Delta=\{(B_1,B_2)\in\mathcal B^2:B_1\subset\mathrm{Int}B_2\}$ とする。$\delta\in\Delta$ に対し、$W_1\in\mathcal V(B_1\cap M_0)$ で $W_1\subset\mathrm{Int}B_2$ となるものを選ぶ（D-L4(iii)）。$E(\delta)=(B_1\cap\mathrm{cl}Z)\cup W_1$ とする。$\{E(\delta)\}_{\delta\in\Delta}$ は閉 CP 族（$\mathcal B$ の跡と $\mathcal V$ の CP 性）で、$E(\delta)\subset\mathrm{Int}B_2$、$E(\delta)\cap M_0=W_1\cap M_0$（$B_1\cap M_0\subset W_1$）。
5. [L-0186]（$S=\mathrm{cl}Z$）で、$D=\bigcup_{n\ge0}D_n\subset\mathrm{cl}Z$（$D_n$ は閉離散で互いに素にとる）、全ての $\delta$ で $\mathrm{cl}(E(\delta)\cap D)=E(\delta)$ となる $D$ をとる。
6. $p\in D_n\cap Z$ に対し、$p\in Z(m)$ となる $m$ と、$p$ を含む $F\in\mathcal F(m)$ は一意である。$V(p)=F\cap Z(m)$ は開である（$\mathcal F(m)$ が離散なので、$Z(m)$ から他の元の和（閉）を除いたものに等しい）。$U(p)$ を $D_n$ の離散開拡大 [L-0024] とし、開 $O(p)$ を $p\in O(p)\subset\mathrm{cl}O(p)\subset U(p)\cap G(\{p\},n)\cap V(p)$ ととる。$O(p)$ は $\delta$ によらない。
7. $R(\delta)=E(\delta)\cup\bigcup\{\mathrm{cl}O(p):p\in D\cap Z\cap E(\delta)\}$ とする。$\{R(\delta)\}$ は閉 CP 族である。任意の添字の族の和は、閉集合 $K=\bigcup E(\delta_\alpha)$ に、$p\in K$ を満たす $\mathrm{cl}O(p)$ を足したものなので、D-L1 が使える。
8. $B_1\cap\mathrm{cl}Z\subset R(\delta)\subset\mathrm{cl}Z\cap B_2$。$\mathrm{cl}Z\cap B_2$ への包含のうち、$E(\delta)$ の部分は 4 による。$p\in D\cap Z\cap E(\delta)$ は $B_2$ の点なので、$p$ を含むタイル $F$ は $F\subset B_2$ を満たし [L-0050](3)、$\mathrm{cl}O(p)\subset V(p)\subset F\subset B_2$。
9. $R(\delta)=\mathrm{cl}\,\mathrm{Int}\,R(\delta)$（$X$ で）。$\supset$ は閉性。$\mathrm{cl}O(p)\subset\mathrm{cl}\,\mathrm{Int}R(\delta)$ は明示されている（$O(p)$ は開で $R(\delta)$ に含まれる）。$E(\delta)=\mathrm{cl}(E(\delta)\cap D)$ なので、$q\in E(\delta)\cap D$ を調べればよい。$q\in Z$ なら $q\in O(q)\subset\mathrm{Int}R(\delta)$。$q\in M_0$ なら、4 より $q\in W_1\cap M_0$ で、D-L4(ii) より $q\in\mathrm{cl}\,\mathrm{Int}_{\mathrm{cl}Z}W_1$。$\mathrm{Int}_{\mathrm{cl}Z}W_1=N\cap\mathrm{cl}Z$（$N$ は $X$ の開集合）と書くと、$N\cap Z$ は $X$ の開集合で $W_1$ に含まれ、$N\cap\mathrm{cl}Z\subset\mathrm{cl}(N\cap Z)$。よって $q\in\mathrm{cl}\,\mathrm{Int}R(\delta)$。

**$Y$ 側と貼り合わせ**

10. $Y$ は (P) を持つ $M_3$ である。D-L7 を $Y$ と跡 $\{B\cap Y\}$ に使い、正則閉（$Y$ で）の CP 近傍基 $\mathcal Y(B\cap Y)$ を得る。$T$ を $\mathrm{cl}Z$ の L1 作用素とする。
11. $\mathcal Q=\{W\cup R(\delta):\delta=(B_1,B_2)\in\Delta,\ W\in\mathcal Y(B_1\cap Y),\ W\cap\mathrm{cl}\,T(X\setminus B_1)=\emptyset\}$ とする。
12. $\mathcal Q$ は閉 CP 族である。元の任意の族 $W_\alpha\cup R(\delta_\alpha)$、$\delta_\alpha=(B_1^\alpha,B_2^\alpha)$ をとる。$\bigcup R(\delta_\alpha)$ は閉（7）。$\bigcup W_\alpha$ は $Y$ で閉（D-L7）なので、その閉包で足りない点は $\mathrm{cl}Z$ にしかない。$x\in\mathrm{cl}Z\setminus\bigcup R(\delta_\alpha)$ とする。8 より $x\notin K_1=\bigcup B_1^\alpha$（閉）。$T(X\setminus K_1)$ は $x$ の開近傍で、$T(X\setminus K_1)\subset T(X\setminus B^\alpha_1)$ なので、どの $W_\alpha$ とも交わらない。よって和は閉である。
13. 各 $Q=W\cup R(\delta)$ は正則閉である。$Y$ は開なので $W\subset\mathrm{cl}\,\mathrm{Int}W$。9 と合わせて $Q\subset\mathrm{cl}\,\mathrm{Int}Q$。
14. $B_1\cap Y\subset W$ と $B_1\cap\mathrm{cl}Z\subset R(\delta)$ から $B_1\subset Q$。よって $M\subset\mathrm{Int}B_1\subset\mathrm{Int}Q$。
15. 開 $O\supset M$ をとる。$B_2\in\mathcal B$ で $B_2\subset O$、次に $B_1\in\mathcal B$ で $B_1\subset\mathrm{Int}B_2$ となるものをとる（$\mathrm{Int}B_2$ は $M$ を含む開集合）。$U=(\mathrm{Int}B_2\cap Y)\setminus\mathrm{cl}\,T(X\setminus B_1)$ は開で $B_1\cap Y$ を含む（D-L2 より、$Y$ の点が $\mathrm{cl}\,T(X\setminus B_1)$ に属せば $B_1$ の外にある）。$W\in\mathcal Y(B_1\cap Y)$ で $W\subset U$ をとると、$Q=W\cup R(\delta)$ は $\mathcal Q$ の元で、8 より $Q\subset B_2\subset O$。

**結論**

16. $\mathcal Q$ は $M$ の、正則閉集合からなる CP 近傍基である。[L-0009] より $\{\mathrm{Int}Q\}$ は CP 開族で、14、15 より $M$ の外開基である。[L-0035] の $\sigma$-離散閉ネットワークの各元にこれを使い、[L-0033](2) から $X$ は $M_1$。∎

## 目標の証明（または反例）
- 開遺伝は [L-0297]。
- Lemma 9 は D-L4、Lemma 10 は D-L5、Lemma 11 は D-L6、Lemma 12 と Remark 13 は D-L7。
- 上段の Lemma 14 と Theorem 15（(H15)）は D-L8。
- 使う未証明の仮定はない。前提は台帳の非形式検証済み以上の補題だけである。

### 原論文（Mizokami–Shimane 2000）との違い

| 箇所 | 原論文 | この草稿 |
|---|---|---|
| Lemma 6 (pp.3–4) | 層化と単調正規による式 | 点ごとの単調正規作用素の和（D-L2） |
| Lemma 7 (p.4) | $T$ の条件を課す。式は $B\cap W(\delta)$ と読める | $B\cup W(\delta)$。$F_i\subset\mathrm{cl}N_i\subset G(F_i,k)$ に縮めるので $T$ の条件は不要。Fact 4 の star-finite 性は使わない |
| Lemma 9 (p.5) | $X=\mathrm{cl}O$、$M=\partial O$ | 「$M$ 閉、$X\setminus M$ 稠密」で述べる。$B\subset W$ を結論に追加。$\mathcal G(p)$ の元は $p$ を含むようにとる |
| Lemma 11 (p.6) | (ii)(iii) | 同じ。$B\subset W$ を (ii) にも書く。$X_1=\emptyset$ を許す |
| Lemma 12 (pp.6–8) | (ii) は $B\subset\mathrm{Int}W\subset W\subset U$ (p.7) | 結論は同じ。(9) を (C$_m$)（$m=n+2$）とした。$T_1(X\setminus M)$ は $T_1(X\setminus W)$、(6) の $X_2$ は $W_2$ の誤記として扱った |
| Lemma 14 (pp.8–9) | $W(B)\subset\mathrm{St}(O(B),\mathcal V)$ | 単独の補題にせず、組 $\delta$ を添字に $R(\delta)\subset B_2$ を直接示す（D-L8 の 3〜9） |
| Theorem 15 (pp.9–10) | (3) は「一般性を失わず」 | $\mathcal Y$ の元を $\mathrm{cl}\,T(X\setminus B_1)$ を避けるものに制限し、近傍基であることを 15 で確かめる |

## 行き詰まった箇所（あれば）
標的については、この草稿で残った段はない。$\Psi$（[L-0370]）は扱っていない。

## 探索の記録（短く）
- 当初は Lemma 7 と Fact 4 を仮定する予定だった。$F$ の閉近傍基を $G(F,k)$ の中に縮めると、Lemma 7、9、14 の閉性が同じ D-L1 になると分かり、仮定を外した。
- D-L4 で $W\cap M=B$ と書きかけたが、構成から出るのは $W\cap M\supset B$ だけなので取り下げた。後段で使うのは $\mathrm{cl}\,\mathrm{Int}W\cap M=W\cap M$ と $B\subset W$ だけである。
- 計算実験はしていない。

## 形式化メモ
- 順序の案：D-L1 → D-L2 → D-L3 → D-L4 → D-L5 → D-L6 → D-L7 → D-L8。D-L1、D-L2 は S 規模。
- [L-0050]、[L-0186]、[L-0297]、[L-0009]、[L-0033]、[L-0005] の形式化の状態を先に確かめる必要がある（ブリーフィングの一覧では [L-0270]、[L-0007]、[L-0013]、[L-0024]、[L-0035] が形式検証済み）。
- D-L1、D-L3 は「添字付き族の任意の部分和が閉」の形で述べると、CP の定義との変換が一度で済む。
- D-L7 は従属選択と、部分空間（D-L6 の $X\setminus X_1$、D-L8 の $\mathrm{cl}Z$、$Y$）の型の変換が手間になる見込みである。
