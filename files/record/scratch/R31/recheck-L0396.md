# L-0396

## 主張
CP 族とは、任意の部分族の和の閉包が各元の閉包の和に等しい族をいう。性質 (P) は [L-0370] の定義（全ての開集合 $O$ と $p\in\operatorname{cl}O\setminus O$ に対し、閉集合の CP 族 $\mathcal B_0$ で、$p$ の任意の開近傍 $U$ に $p\in B\subseteq U$ となる元があり、全ての元が $B=\operatorname{cl}(B\cap O)$ を満たすものがある）とする。$X$ を (P) を持つ $M_3$ 空間、$\{X(n)\}_{n\ge1}$ を $X$ の分割（空の項を許す）で、各 $n\ge1$ で $X_{\le n}:=\bigcup_{t\le n}X(t)$ は閉、$X(n)\subseteq\operatorname{cl}(X\setminus X_{\le n})$ なるものとする。$\mathcal B$ を閉集合の CP 族とする。このとき各 $B\in\mathcal B$ に族 $\mathcal W(B)$ が対応して、次が成り立つ。(i) $\bigcup_B\mathcal W(B)$ の元は全て正則閉集合（$W=\operatorname{cl}\operatorname{int}W$）で、この族は CP。(ii) 全ての $W\in\mathcal W(B)$ で $B\subseteq\operatorname{int}W$。(iii) $B$ を含む任意の開集合 $U$ に対し $W\subseteq U$ となる $W\in\mathcal W(B)$ がある。

## 仮定
- X は (P) を持つ M_3 空間
- {X(n)} は分割で、各 X_{≤n} は閉、X(n) ⊆ cl(X∖X_{≤n})
- B は閉集合の CP 族

## 依存補題
- [L-0391]
- [L-0392]
- [L-0395]

## 証明
$X_{\le0}:=\emptyset$ とする。
1. [L-0392]（$M=\emptyset$）より、各 $B\in\mathcal B$ の族 $\mathcal W(B;1)$ で、$\mathcal W(1):=\bigcup_B\mathcal W(B;1)$ が閉 CP 族、全ての元が $B\subseteq\operatorname{int}W$ を満たし、$B$ の閉近傍基となるものがある。
2. $n\ge1$ で閉 CP 族 $\mathcal W(n)$ があるとする。[L-0395] を $M=X_{\le n}$、$X_1=X_{\le n-1}$（$M\setminus X_1=X(n)\subseteq\operatorname{cl}(X\setminus X_{\le n})$）、族 $\mathcal W(n)$ に使い、各 $W\in\mathcal W(n)$ の族 $\mathcal W(W;n+1)$ と閉 CP 族 $\mathcal W(n+1):=\bigcup_W\mathcal W(W;n+1)$ を得る。$W'\in\mathcal W(W;n+1)$ は次を満たす。(α) $W\subseteq W'$。(β) $W'\cap X_{\le n-1}=W\cap X_{\le n-1}$。(γ) $W'\cap X(n)\subseteq\operatorname{cl}\operatorname{int}W'$。また (δ) 開集合 $O\supseteq W\setminus X_{\le n-1}$ に対し、$W'\setminus X_{\le n-1}\subseteq O$ となる $W'\in\mathcal W(W;n+1)$ がある。
3. $T_i$ を閉集合 $X_{\le i}$ に対する [L-0391] の作用素とする。列 $\delta=(W_m)_{m\ge1}$ で、$W_1\in\mathcal W(B;1)$、$W_{m+1}\in\mathcal W(W_m;m+1)$、かつ全ての $m\ge3$ で (C$_m$): $W_m\cap K_m\setminus X_{\le m-2}=\emptyset$（$K_m:=\bigcup_{i=1}^{m-2}\operatorname{cl}T_i(X\setminus W_{i+1})$）を満たすものの全体を $\Delta(B)$ とする。$W(\delta):=\bigcup_mW_m$、$\mathcal W(B):=\{W(\delta):\delta\in\Delta(B)\}$ とする。
4. $\delta\in\Delta(B)$、$i,m\ge1$ で $W_m\cap T_i(X\setminus W_{i+1})=\emptyset$。$m\le i+1$ なら (α) より $W_m\subseteq W_{i+1}$ で、$T_i(O)\subseteq O$ による。$m\ge i+2$ は $m$ の帰納法。$x\in W_m\cap T_i(X\setminus W_{i+1})$ とする。$x\in X_{\le m-2}$ なら (β)（$n=m-1$）より $x\in W_{m-1}$ で、$m-1$ の場合に反する。$x\notin X_{\le m-2}$ なら $x\in K_m$ となり (C$_m$) に反する。
5. $W(\delta)$ は閉である。$p\notin W(\delta)$、$p\in X(n)$ とすると、$p\in X_{\le n}\setminus W_{n+1}$ なので [L-0391](b) より $p\in T_n(X\setminus W_{n+1})$。手順 4 より、この開近傍は $W(\delta)$ と交わらない。
6. $W(\delta)=\operatorname{cl}\operatorname{int}W(\delta)$。$x\in W(\delta)\cap X(n)$ とする。$x\in W_m$ となる $m$ をとる。$m\le n+1$ なら (α) より $x\in W_{n+1}$。$m\ge n+2$ なら $X_{\le n}\subseteq X_{\le m-2}$ なので、(β) より $W_m\cap X_{\le n}=W_{m-1}\cap X_{\le n}$ であり、繰り返して $x\in W_{n+1}$。(γ) より $x\in\operatorname{cl}\operatorname{int}W_{n+1}\subseteq\operatorname{cl}\operatorname{int}W(\delta)$。逆の包含は手順 5 の閉性による。
7. (ii)：全ての $\delta\in\Delta(B)$ で $B\subseteq\operatorname{int}W_1\subseteq\operatorname{int}W(\delta)$。
8. CP：$\delta^\alpha\in\Delta(B_\alpha)$ の任意の族をとり、$S:=\bigcup_\alpha W(\delta^\alpha)$、$p\notin S$、$p\in X(n)$ とする。$W^*:=\bigcup_\alpha W^\alpha_{n+1}$ は $\mathcal W(n+1)$ の CP 性より閉で、$p\notin W^*$。よって $p\in T_n(X\setminus W^*)$。単調性より $T_n(X\setminus W^*)\subseteq T_n(X\setminus W^\alpha_{n+1})$ で、手順 4 より、どの $W(\delta^\alpha)$ とも交わらない。よって $S$ は閉。手順 5、6 と合わせて (i)。
9. (iii)：$U\supseteq B$ を開集合とし、$W_m\subseteq U$ なる $\delta$ を再帰的に選ぶ（従属選択）。$W_1\subseteq U$ は手順 1 の近傍基性。$W_2\subseteq U$ は (δ)（$n=1$、$O=U$）。$m\ge3$ とし、(C$_3$)〜(C$_{m-1}$) を満たす $W_1,\dots,W_{m-1}\subseteq U$ があるとする。$K_m$ はこれらで定まる閉集合で、$O:=U\setminus K_m$ は開。$W_{m-1}\setminus X_{\le m-2}\subseteq O$ を示す。$x$ が左辺の点で $x\in\operatorname{cl}T_i(X\setminus W_{i+1})$（$1\le i\le m-2$）とする。$x\notin X_{\le i}$ なので [L-0391](c) より $x\notin W_{i+1}$。$i=m-2$ なら $x\in W_{m-1}$ に反する。$i\le m-3$ なら $x\in K_{m-1}\cap W_{m-1}\setminus X_{\le m-3}$ となり (C$_{m-1}$) に反する。
10. よって (δ)（$n=m-1$、$W=W_{m-1}$）で $W_m\setminus X_{\le m-2}\subseteq O$ となる $W_m$ がとれ、(C$_m$) を満たす。(β) より $W_m\cap X_{\le m-2}=W_{m-1}\cap X_{\le m-2}\subseteq U$ なので $W_m\subseteq U$。こうして $\delta\in\Delta(B)$ で $W(\delta)\subseteq U$ となる。とくに $\mathcal W(B)\ne\emptyset$。∎
