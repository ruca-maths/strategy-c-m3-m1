# 草稿 R24-P3

## 結果の分類
部分結果（標的は証明も反証もできていない。反例は構成していない）

## 目標（明示形）と SPEC との関係

記法は次の通り。$\mathbb N=\{0,1,2,\dots\}$。族が CP とは閉包保存のこと。$\sigma$-CP $\pi$-基は [L-0301] の定義による。位相空間 $X$ に対し
$$\Pi(X):=\{p\in X:\ \text{開集合の族 }\textstyle\bigcup_{n\in\mathbb N}\mathcal Q_n\ (\text{各 }\mathcal Q_n\text{ は }X\text{ で CP})\text{ があり、}p\text{ の全ての開近傍 }U\text{ が空でない }Q\in\textstyle\bigcup_n\mathcal Q_n\text{ を含む}\}$$
とおく。この族を $p$ の**証人**と呼ぶ。$p\in\operatorname{cl}Q$ は要求しない（前回草稿の主張 (Q) は $p\in\Pi(X)$ のこと）。$\mathfrak S$ は [L-0287] の類。

**標的 (T)**：全ての空でない $M_3$ 空間は、$\sigma$-CP $\pi$-基を持つ空でない開部分空間を含む。

SPEC の (P) から (T) は出る。(T) から (P) が出ることは示していない。

今回得たもの：
1. $\sigma$-CP $\pi$-基、$\Pi$ の点、$A_H$ の点は、閉既約連続全射で像へ移る（D-L1。前回の横断案の証明）。
2. $\Pi(X)$ は閉集合で $\operatorname{cl}A_H(X)\subseteq\Pi(X)$。$X$ が $\sigma$-CP $\pi$-基を持つ ⇔ $\Pi(X)$ が稠密（D-L2、D-L3）。
3. 障害は開集合 $X\setminus\Pi(X)$ にある（D-L4）。
4. (T) は「全ての空でない $F\in\mathfrak S$ で $\Pi(F)\neq\emptyset$」と同値（D-L5）。$\pi$-基を作らなくても、$\mathfrak S$ の各空間に $\Pi$ の点が 1 つあればよい。

## 概略（5〜10行）
- 閉既約全射 $\pi$ では $\pi^\#(B)=Y\setminus\pi(F\setminus B)$ が空でない開集合で、$\operatorname{cl}\pi^\#(B)=\pi(\operatorname{cl}B)$。CP 性はここから出る。
- $E\subseteq\Pi(X)$ なら、$\sigma$-離散閉ネットワークから $E$ の中の閉離散集合を取り、各点の証人を離散開族で分けて貼り合わせる。これで $E$ と交わる全ての開集合に元を持つ 1 つの $\sigma$-CP 族ができる。
- したがって $\Pi(X)$ は閉で、稠密なら $\pi$-基がある。
- [L-0287] と合わせると、(T) の反例があれば、$\mathfrak S$ の中に $\Pi=\emptyset$ の空でない空間がある。
- その空間で $\Pi$ の点を作る方法は見つからなかった。

## 補題と証明

### D-L1（閉既約全射による像への移行）
- 主張: $F,Y$ を位相空間（分離公理なし）、$\pi:F\to Y$ を連続な閉全射で既約（$F$ の真閉部分集合 $E$ は $\pi(E)\ne Y$）なものとする。開集合 $B\subseteq F$ に $\pi^\#(B):=Y\setminus\pi(F\setminus B)$ を対応させる。このとき
  (0) $\pi^\#(B)$ は開、$\pi^\#(B)\subseteq\pi(B)$、$B\ne\emptyset$ なら $\pi^\#(B)\neq\emptyset$、$\operatorname{cl}\pi^\#(B)=\pi(\operatorname{cl}B)$。
  (1) 開集合の族 $\mathcal B$ が $F$ で CP なら $\{\pi^\#(B):B\in\mathcal B\}$ は $Y$ で CP。
  (2) $F$ が $\sigma$-CP $\pi$-基を持てば $Y$ も持つ。
  (3) $\pi(\Pi(F))\subseteq\Pi(Y)$ かつ $\pi(A_H(F))\subseteq A_H(Y)$（$A_H$ は [L-0188] の定義）。
- 依存: [L-0188]（定義のみ）
- 証明:
  1. $\pi$ は閉なので $\pi^\#(B)$ は開。$y\in\pi^\#(B)$ なら、全射性よりファイバー $\pi^{-1}(y)$ は空でなく $B$ に含まれる。よって $\pi^\#(B)\subseteq\pi(B)$ かつ $\pi^{-1}(\pi^\#(B))\subseteq B$。
  2. $B\ne\emptyset$ なら $F\setminus B$ は真閉部分集合なので、既約性より $\pi(F\setminus B)\ne Y$。よって $\pi^\#(B)\ne\emptyset$。
  3. $\operatorname{cl}\pi^\#(B)\subseteq\pi(\operatorname{cl}B)$：1 と、$\pi(\operatorname{cl}B)$ が閉であることによる。
  4. 逆の包含：$y=\pi(f)$、$f\in\operatorname{cl}B$ とし、$W$ を $y$ の開近傍とする。$\pi^{-1}(W)\cap B$ は空でない開集合なので、2 より $\pi^\#(\pi^{-1}(W)\cap B)\ne\emptyset$。これは $\pi^\#(B)$ に含まれ、1 と全射性より $W$ にも含まれる。よって $y\in\operatorname{cl}\pi^\#(B)$。
  5. (1)：部分族は、ある $\mathcal S\subseteq\mathcal B$ により $\{\pi^\#(B):B\in\mathcal S\}$ と書ける。1 より $\bigcup_{B\in\mathcal S}\pi^\#(B)\subseteq\pi(\operatorname{cl}\bigcup\mathcal S)$ で、右辺は閉。$\mathcal B$ の CP 性と 4 より
  $\operatorname{cl}\bigcup_{B\in\mathcal S}\pi^\#(B)\subseteq\pi\bigl(\bigcup_{B\in\mathcal S}\operatorname{cl}B\bigr)=\bigcup_{B\in\mathcal S}\operatorname{cl}\pi^\#(B)$。逆の包含は常に成り立つ。
  6. (2)：$\bigcup_n\mathcal B_n$ を $F$ の $\pi$-基とする。$\{\pi^\#(B):B\in\mathcal B_n\}$ は 5 より CP。空でない開集合 $U\subseteq Y$ に対し $\pi^{-1}(U)$ は空でない開集合なので、$\emptyset\ne B\subseteq\pi^{-1}(U)$ となる $B\in\mathcal B_n$ がある。1、2 より $\emptyset\ne\pi^\#(B)\subseteq\pi(B)\subseteq U$。
  7. (3)：$f\in\Pi(F)$、証人 $\bigcup_n\mathcal Q_n$、$y=\pi(f)$ とする。$y$ の開近傍 $U$ に対し $\pi^{-1}(U)$ は $f$ の開近傍なので、$\emptyset\ne Q\subseteq\pi^{-1}(U)$ となる元があり、$\emptyset\ne\pi^\#(Q)\subseteq U$。5 より $\{\pi^\#(Q):Q\in\mathcal Q_n\}$ は $y$ の証人になる。$f\in A_H(F)$ のときは単一の CP 族 $\mathcal W$（$f\in\operatorname{cl}W$）をとる。4 より $y\in\pi(\operatorname{cl}W)=\operatorname{cl}\pi^\#(W)$ なので、$\{\pi^\#(W):W\in\mathcal W\}$ が条件を満たす。∎

### D-L2（貼り合わせ）
- 主張: $X$ を $M_3$ 空間、$E\subseteq\Pi(X)$ とする。このとき開集合の族 $\mathcal C=\bigcup_{(r,n)\in\mathbb N^2}\mathcal C_{r,n}$（各 $\mathcal C_{r,n}$ は $X$ で CP）で、$E$ と交わる全ての開集合 $U$ が空でない $C\in\mathcal C$ を含むものが存在する。
- 依存: [L-0024], [L-0035]
- 証明:
  1. [L-0035] の $\sigma$-離散閉ネットワーク $\bigcup_r\mathcal N_r$ をとる。$N\in\mathcal N_r$ で $N\cap E\neq\emptyset$ のもの全てについて、点 $d(N)\in N\cap E$ を選ぶ。選んだ点の集合を $D_r$ とする。
  2. $D_r$ は閉離散である。各 $z$ は、$\mathcal N_r$ の高々 1 元としか交わらない開近傍 $O_z$ を持つ。$d(N')\in O_z$ なら $N'$ は $O_z$ と交わる。よって $|O_z\cap D_r|\le1$ で、$X$ は $T_1$ だから主張が出る。
  3. 1 点集合の族 $\{\{d\}:d\in D_r\}$ は離散閉族なので、[L-0024]（全体集合を開膨張の上界にとる）より、$d\in O_d$ となる離散開族 $\{O_d:d\in D_r\}$ がある。
  4. 各 $d\in D_r\subseteq\Pi(X)$ の証人 $\bigcup_n\mathcal Q^d_n$ を選び、$\mathcal C_{r,n}:=\bigcup_{d\in D_r}\{Q\in\mathcal Q^d_n:\emptyset\ne Q\subseteq O_d\}$ とおく。
  5. $\mathcal C_{r,n}$ は CP である。部分族 $\mathcal S$ と $x\in\operatorname{cl}\bigcup\mathcal S$ をとる。$x$ は、高々 1 つの $O_d$ としか交わらない開近傍 $G$ を持つ。$G\cap\bigcup\mathcal S\ne\emptyset$ なので、そのような $d_0$ がちょうど 1 つある。$\mathcal S_0:=\{S\in\mathcal S: S\subseteq O_{d_0}\}$ とおく（$O_d$ は互いに素なので、非空な元の属する $d$ は一意）。このとき $x\in\operatorname{cl}\bigcup\mathcal S_0$。$\mathcal S_0\subseteq\mathcal Q^{d_0}_n$ の CP 性より、ある $S\in\mathcal S_0$ で $x\in\operatorname{cl}S$。逆の包含は常に成り立つ。
  6. $U$ を開集合、$e\in U\cap E$ とする。ネットワーク性より、ある $r$ と $N\in\mathcal N_r$ で $e\in N\subseteq U$。$N\cap E\ne\emptyset$ なので $d:=d(N)\in U$。$U\cap O_d$ は $d$ の開近傍だから、ある $n$ と空でない $Q\in\mathcal Q^d_n$ で $Q\subseteq U\cap O_d$。この $Q$ は $\mathcal C_{r,n}$ の元である。∎

### D-L3（$\Pi(X)$ の性質と判定条件）
- 主張: $X$ を $M_3$ 空間とする。
  (1) $\Pi(X)$ は閉集合である。
  (2) $\operatorname{cl}A_H(X)\subseteq\Pi(X)$。
  (3) $X$ が $\sigma$-CP $\pi$-基を持つ ⇔ $\Pi(X)=X$ ⇔ $\Pi(X)$ が $X$ で稠密。
  とくに $A_H(X)$ が稠密なら、$X$ は $\sigma$-CP $\pi$-基を持つ。
- 依存: [D-L2], [L-0188]
- 証明:
  1. (1)：D-L2 を $E=\Pi(X)$ に使う。$p\in\operatorname{cl}\Pi(X)$ の開近傍はどれも $\Pi(X)$ と交わるので、空でない $C\in\mathcal C$ を含む。よって $\mathcal C$ は $p$ の証人で、$p\in\Pi(X)$。
  2. (2)：$p\in A_H(X)$ の単一 CP 族 $\mathcal W$ の元は、$p\in\operatorname{cl}W$ より空でない。$\mathcal Q_0:=\mathcal W$（他の層は空）が証人になる。よって $A_H(X)\subseteq\Pi(X)$。(1) を使う。
  3. (3)：$\pi$-基があれば、それが全ての点の証人なので $\Pi(X)=X$。$\Pi(X)=X$ なら稠密。稠密なら D-L2（$E=\Pi(X)$）の $\mathcal C$ について、空でない開集合はどれも $E$ と交わるので、$\mathcal C$ は $\pi$-基である。（$X=\emptyset$ では 3 条件とも成り立つ。）∎

### D-L4（障害の開集合）
- 主張: $X$ を $M_3$ 空間、$R:=X\setminus\Pi(X)$ とする。$R$ は開で、$R\ne\emptyset$ ⇔ $X$ は $\sigma$-CP $\pi$-基を持たない。さらに次が成り立つ。
  (a) $R\cap A_H(X)=\emptyset$。
  (b) $p\in R$ のどの近傍にも元を含ませられる、空でない開集合の可算族は存在しない（非閉包版の π 指標が非可算）。
  (c) $R$ は $X$ の第一類集合である。
  (d) 空でない開集合 $W\subseteq R$ は、部分空間として $\sigma$-CP $\pi$-基を持たず、$\sigma$-離散でなく、$F_\sigma$-距離化可能でない。
- 依存: [D-L3], [L-0235], [L-0265], [L-0266], [L-0301], [L-0303]
- 証明:
  1. 開性と同値は D-L3(1)(3)。(a) は D-L3(2)。
  2. (b)：そのような族 $\{P_k\}$ があれば、$\mathcal Q_k:=\{P_k\}$ は 1 元族なので CP で、$p\in\Pi(X)$ になる。
  3. (d) の第 1 の主張：$W$ が $\sigma$-CP $\pi$-基を持てば、[L-0301](1) より、$X$ で CP な可算個の開族で、$W$ の全ての空でない開集合が元を含むものがある。これは $W$ の各点の証人で、$W\cap\Pi(X)=\emptyset$ に反する。
  4. (d) の残り：(a) より $W\subseteq K_H(X)$。$W$ が $\sigma$-離散なら、[L-0266](1) を開集合 $W$ に使うと $K_H(X)\cap W=\emptyset$ となり矛盾。$W\cap\operatorname{cl}K_H(X)=W\ne\emptyset$ なので、[L-0265](1) より $W$ は $F_\sigma$-距離化可能でない。
  5. (c)：空でない開集合 $W\subseteq R$ の空でない開部分集合がどれも $X$ の第一類集合でないとする。[L-0303] の族は $X$ で各層が離散、元は $W$ に含まれ、$W$ の各点の証人になる。これは矛盾。よって、$R$ に含まれる第一類開集合全体の和 $M_R$ は $R$ で稠密である。$M_R$ は [L-0235] の $M(X)$ に含まれるので $R\subseteq\operatorname{cl}M(X)$。[L-0235](1) より $\operatorname{cl}M(X)$ は第一類である。∎

### D-L5（$\mathfrak S$ への帰着）
- 主張: (T) と次の (T') は同値である。(T')：全ての空でない $F\in\mathfrak S$ で $\Pi(F)\ne\emptyset$。
  同じことだが、(T) が偽であることと、空でない $F\in\mathfrak S$ で $\Pi(F)=\emptyset$ となるものの存在は同値である。
- 依存: [D-L1], [D-L3], [L-0005], [L-0287], [L-0302]
- 証明:
  1. (T)⇒(T')：[L-0302](2) より全ての $M_3$ 空間が $\sigma$-CP $\pi$-基を持つ。$F\in\mathfrak S$ は $M_3$ なので $\Pi(F)=F\ne\emptyset$。
  2. (T) が偽とする。[L-0302](2) より $\sigma$-CP $\pi$-基を持たない $M_3$ 空間 $X$ がある。[L-0287] の $\pi:F\to X$（$F\in\mathfrak S$）をとる。D-L1(2) の対偶より $F$ も $\pi$-基を持たない。D-L3(3) より $R:=F\setminus\Pi(F)$ は空でない開集合である。
  3. $R\in\mathfrak S$：[L-0005] より $R$ は $M_3$ で、$F$ から距離空間への連続単射の制限が使える。
  4. $\Pi(R)=\emptyset$：$p\in\Pi(R)$ と、$R$ での証人 $\bigcup_n\mathcal Q_n$ があるとする。$S$ を $F$ の層化とし、$p\in S(R,m)$ となる $m$ をとる（$\operatorname{cl}_FS(R,m)\subseteq R$）。$\mathcal Q'_n:=\{Q\in\mathcal Q_n:Q\subseteq S(R,m)\}$ の部分族 $\mathcal S$ では $\operatorname{cl}_F\bigcup\mathcal S\subseteq R$ なので、$R$ での CP 性がそのまま $F$ での CP 性になる。$p$ の開近傍 $U$（$F$ の中）に対し、$U\cap S(R,m)$ は $R$ の中の $p$ の開近傍だから、空でない $Q\in\mathcal Q_n$ を含み、$Q\in\mathcal Q'_n$。よって $p\in\Pi(F)$ となり、$p\in R$ に反する。
  5. したがって $R$ は (T') の反例である。逆に、空でない $F\in\mathfrak S$ で $\Pi(F)=\emptyset$ なら、1 の対偶より (T) は偽である。∎

## 目標の証明（または反例）
(T) は証明していない。反例も構成していない。到達点は D-L5 の同値と D-L4 の制約である。

反例側：(T) が偽なら、次を全て満たす空でない空間 $F$ がある（D-L5 と、それに D-L4 を適用したもの）。
- $F\in\mathfrak S$。
- $\Pi(F)=\emptyset$、したがって $A_H(F)=\emptyset$。
- $F$ は第一類で、空でない開部分集合はどれも $\sigma$-離散でも $F_\sigma$-距離化可能でもない。
- どの点も、非閉包版の π 指標が非可算。

逆向きの十分条件として「全ての空でない $F\in\mathfrak S$ で $A_H(F)\ne\emptyset$」があれば (T) が出る（D-L3(2) と D-L5）。この条件の真偽は示していない。

(T) が解けても主定理は解けない。

## 行き詰まった箇所
必要だが示せなかった主張（自己完結形）：$F$ を空でない第一類の $M_3$ 空間で、clopen 開基を持つ距離空間への連続単射を持つものとする。このとき、ある点 $p$ と $\sigma$-CP 開族があって、$p$ の全ての開近傍が空でない元を含む。（真偽は不明。これは (T) と同値。）

次の方法では届かなかった。いずれも不可能とは示していない。
- 稠密な $\sigma$-閉離散集合 $D$ の点 $z$ に開集合 $C_z$ を取り、$V(U):=F\setminus\bigcup_{z\in D\setminus U}C_z$ とする方法。$F=\bigcup K_n$（$K_n$ 疎閉）を使い、$\{C_z\}$ を点有限にできる見込みはあった。その場合 $\{V(U)\}$ は CP な閉族になる。しかし必要なのは内部 $\operatorname{int}V(U)$ の CP 性で、$D$ の外の点 $y\notin U$ に $U$ の側から近づく場合を制御できなかった。閉 CP 準基だけなら [L-0146] で既にあるので、新しい情報にならない。この構成は検証しておらず、補題にしていない。
- 環と再帰で $p$ の証人を作る方法。各段で次の点の証人が必要になり、再帰が止まらなかった。

## 探索の記録（短く）
- 上の $V(U)$：内部の CP 性で止まった。
- clopen の距離分割（$\mathfrak S$ の構造）を直接使う方法：点は分離するが、層化と噛み合わせる手段を見つけられなかった。
- 計算実験はしていない。

## 形式化メモ
- D-L1 は短い。$\pi^\#(B)$ は Mathlib の `Set.kernImage`。閉写像との関係は `isClosedMap_iff_kernImage`、閉包の像は `IsClosedMap.closure_image_eq_of_continuous`（いずれも宣言の存在のみ確認）。仮定に分離公理が要らないので、先に単独で形式化できる。
- D-L2 は形式検証済みの [L-0024]、[L-0035] だけに依存するので、形式化の候補になる。CP 族は `ℕ × ℕ` で添字付けし、`Nat.pair` で $\mathbb N$ に直せる見込み。
- D-L3 は D-L2 から数行で出る。$A_H$ の定義は [L-0188] のものを Lean 側で用意する。
