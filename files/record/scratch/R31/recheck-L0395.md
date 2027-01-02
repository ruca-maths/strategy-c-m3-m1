# L-0395

## 主張
CP 族とは、任意の部分族の和の閉包が各元の閉包の和に等しい族をいう。性質 (P) は [L-0370] の定義（全ての開集合 $O$ と $p\in\operatorname{cl}O\setminus O$ に対し、閉集合の CP 族 $\mathcal B_0$ で、$p$ の任意の開近傍 $U$ に $p\in B\subseteq U$ となる元があり、全ての元が $B=\operatorname{cl}(B\cap O)$ を満たすものがある）とする。$X$ を (P) を持つ $M_3$ 空間、$X_1\subseteq M$ をともに閉集合（$X_1=\emptyset$ を許す）で $M\setminus X_1\subseteq\operatorname{cl}(X\setminus M)$ なるもの、$\mathcal B$ を閉集合の CP 族とする。このとき各 $B\in\mathcal B$ に閉集合の族 $\mathcal W(B)$ が対応して、(i) $\bigcup_B\mathcal W(B)$ は CP、(ii) 全ての $W\in\mathcal W(B)$ で $B\subseteq W$、$W\cap X_1=B\cap X_1$、$\operatorname{cl}(\operatorname{int}W)\cap(M\setminus X_1)=W\cap(M\setminus X_1)$、(iii) $B\setminus X_1$ を含む任意の開集合 $O$ に対し $W\setminus X_1\subseteq O$ となる $W\in\mathcal W(B)$ がある。

## 仮定
- X は (P) を持つ M_3 空間
- X_1 ⊆ M はともに閉
- M∖X_1 ⊆ cl(X∖M)
- B は閉集合の CP 族

## 依存補題
- [L-0002]
- [L-0005]
- [L-0297]
- [L-0391]
- [L-0394]

## 証明
1. $X^*:=X\setminus X_1$ は $M_3$ 空間（[L-0005]）で、$X$ は正則（[L-0002]）なので [L-0297] より (P) を持つ。$M^*:=M\setminus X_1$ は $X^*$ で閉で、$X^*\setminus M^*=X\setminus M$ は仮定 $M\setminus X_1\subseteq\operatorname{cl}(X\setminus M)$ より $X^*$ で稠密である。跡 $\{B\setminus X_1:B\in\mathcal B\}$ は $X^*$ の閉集合の CP 族なので、[L-0394] の族 $\mathcal W'(B\setminus X_1)$ がある。
2. [L-0391] を閉集合 $X_1$ に使って作用素 $T$ をとり、$\mathcal W(B):=\{B\cup W:W\in\mathcal W'(B\setminus X_1),\ W\cap\operatorname{cl}T(X\setminus B)=\emptyset\}$ とする。
3. (i) と閉性：任意の部分族の和を $S=\bigcup_\alpha(B_\alpha\cup W_\alpha)$ とし、$K:=\bigcup B_\alpha$（閉）とする。$\bigcup W_\alpha$ は $X^*$ で閉なので $\operatorname{cl}\bigcup W_\alpha\subseteq\bigcup W_\alpha\cup X_1$。よって $\operatorname{cl}S\setminus S\subseteq X_1\setminus K$。$x\in X_1\setminus K$ なら、[L-0391](b) より $T(X\setminus K)\cap X_1=X_1\setminus K$ なので $T(X\setminus K)$ は $x$ の開近傍である。$T(X\setminus K)\subseteq X\setminus K$ で、$T(X\setminus K)\subseteq T(X\setminus B_\alpha)$ はどの $W_\alpha$ とも交わらない。よって $x\notin\operatorname{cl}S$。したがって $S$ は閉で、各元も閉、族は CP である。
4. (ii)：$W\subseteq X^*$ なので $(B\cup W)\cap X_1=B\cap X_1$。$B\setminus X_1\subseteq W$（[L-0394](ii)）より $B\subseteq B\cup W$ かつ $(B\cup W)\cap M^*=W\cap M^*$。[L-0394](ii) より、これは $X^*$ でとった $\operatorname{cl}\operatorname{int}W$ に含まれ、$X^*$ は開なので $\operatorname{cl}\operatorname{int}(B\cup W)$ に含まれる。逆の包含は閉性による。
5. (iii)：$B\setminus X_1\subseteq O$ とし、$O':=O\setminus(X_1\cup\operatorname{cl}T(X\setminus B))$ とおく。開集合である。$x\in B\setminus X_1$ が $\operatorname{cl}T(X\setminus B)$ に属すれば [L-0391](c) より $x\in X\setminus B$ となるので、属さない。よって $B\setminus X_1\subseteq O'$。[L-0394](iii) で $W\in\mathcal W'(B\setminus X_1)$ を $W\subseteq O'$ ととる。$B\cup W\in\mathcal W(B)$ で $(B\cup W)\setminus X_1=(B\setminus X_1)\cup W\subseteq O$。∎
