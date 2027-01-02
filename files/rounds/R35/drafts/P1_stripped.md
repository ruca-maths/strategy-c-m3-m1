# 草稿 R35-P1

## 結果の分類
完全な証明（割り当て標的「WAP な $M_3$ 空間は $M_1$」と系、中間の主張 (P1-M) について。非形式検証済みの台帳補題を前提とする）。

主定理（全ての $M_3$ 空間は $M_1$）は、証明も反証もしていない。

## 目標（明示形）と SPEC との関係
位相空間は全て `Type 0`。閉包は断らなければ全体空間でとる。

**定義（WAP）**：$X$ の閉でない任意の $A\subseteq X$ に対し、$p\in\operatorname{cl}A\setminus A$ と $F\subseteq A$ で $\operatorname{cl}F=F\cup\{p\}$ となるものがある。

- **最終標的**：全ての WAP な $M_3$ 空間は $M_1$。**達成**（D-L4）。
- **系**：逐次な $M_3$、Fréchet な $M_3$、k-空間である $M_3$ は $M_1$。**達成**（D-L5、D-L6）。
- **中間 (P1-M)**：逐次な $M_3$ 空間の全ての開集合 $O$ と全ての $p\in\operatorname{cl}O\setminus O$ で $(O,p)$ の (P)（[L-0370]）が成り立つ。**達成**（D-L3 と D-L5）。
- **SPEC との関係**：SPEC §1 の肯定命題に、仮定「WAP」を加えた、より弱い主張である。

## 概略
1. WAP は閉部分空間に遺伝する。
2. $M_3$ 空間では、$A_H$ は「一点だけ足す閉包」で閉じている（[L-0254](3)）。よって WAP なら $A_H$ は閉である。孤立点が稠密なら $A_H$ は全体になり、$M_1$ が出る（[L-0281](1)）。
3. 一般の WAP な $M_3$ 空間で (P) が破れると、[L-0317](1) から、孤立点が稠密で非 $M_1$ の閉部分空間ができる。1 と 2 に反する。よって (P) が成り立つ。
4. [L-0397] より $M_1$。
5. 逐次（Hausdorff）空間は WAP。$M_3$ の k-空間は逐次（コンパクト $M_3$ は距離化可能、[L-0157](1)）。

## 補題と証明

使う台帳補題（全て非形式検証済み。[L-0002]、[L-0005] は形式検証済み、他は形式未着手）：
[L-0002]（$M_3\Rightarrow T_3$）、[L-0005]、[L-0157](1)、[L-0254](3)、[L-0281](1)、[L-0290]、[L-0317](1)、[L-0397](c)。$A_H$ は [L-0188] の定義。

### D-L1（WAP の閉遺伝）
- 主張: $X$ が WAP で $Y\subseteq X$ が閉ならば、部分空間 $Y$ は WAP である。
- 依存: なし
- 証明:
  1. $A\subseteq Y$ が $Y$ で閉でないとする。$Y$ は $X$ で閉なので、$A$ は $X$ で閉でない。[標準: 閉部分空間の閉集合は全体で閉]
  2. $X$ の WAP より、$p\in\operatorname{cl}A\setminus A$ と $F\subseteq A$ で $\operatorname{cl}F=F\cup\{p\}$ となるものがある。
  3. $\operatorname{cl}A\subseteq Y$ なので $p\in Y$。$\operatorname{cl}_YF=\operatorname{cl}F\cap Y=F\cup\{p\}$、$p\in\operatorname{cl}_YA\setminus A$。∎

### D-L2（孤立点が稠密な場合）
- 主張: $Y$ が WAP な $M_3$ 空間で、孤立点の全体 $I$ が稠密ならば、$Y$ は $M_1$ である（$Y=\emptyset$ を含む）。
- 依存: [L-0188]、[L-0254](3)、[L-0281](1)
- 証明:
  1. $I\subseteq A_H(Y)$。$d\in I$ なら $\{d\}$ は開で、族 $\mathcal W=\{\{d\}\}$ をとる。部分族は $\emptyset$ と $\mathcal W$ だけなので閉包保存。$d\in\operatorname{cl}\{d\}$。$d$ の任意の開近傍は $\{d\}$ を含む。[L-0188 の定義]
  2. $A:=A_H(Y)$ は閉である。閉でないとする。WAP より $p\in\operatorname{cl}A\setminus A$ と $F\subseteq A$ で $\operatorname{cl}F=F\cup\{p\}$ となるものがある。
  3. $K:=\operatorname{cl}F$ は閉。$p\notin A$ より $p\notin F$ なので $K\setminus\{p\}=F\subseteq A_H(Y)$。また $p\in K=\operatorname{cl}F=\operatorname{cl}(K\setminus\{p\})$。
  4. [L-0254](3) より $p\in A_H(Y)=A$。$p\notin A$ に反する。
  5. 1、2〜4 より $A$ は稠密な集合 $I$ を含む閉集合なので $A=Y$。よって $K_H(Y)=\emptyset$ で、[L-0281](1) より $Y$ は $M_1$。∎

### D-L3（WAP な $M_3$ は (P) を持つ）
- 主張: $X$ が WAP な $M_3$ 空間ならば、全ての開集合 $O$ と全ての $p\in\operatorname{cl}O\setminus O$ で $(O,p)$ の (P) が成り立つ。
- 依存: D-L1、D-L2、[L-0290]、[L-0317](1)
- 証明:
  1. ある $(O,p)$ で (P) が成り立たないとする。
  2. [L-0290] より、部分空間 $O$ の閉離散集合 $D\subseteq O$ で $\operatorname{cl}D=D\cup(\operatorname{cl}O\setminus O)$ となるものがある。$Y:=\operatorname{cl}D$ とする。
  3. [L-0317](1) より、$Y$ は孤立点が稠密な $M_3$ 空間で、$M_1$ でない。
  4. $Y$ は $X$ で閉なので、D-L1 より WAP。
  5. D-L2 より $Y$ は $M_1$。3 に反する。∎

### D-L4（主結果）
- 主張: `Type 0` の全ての WAP な $M_3$ 空間は $M_1$ である。
- 依存: D-L3、[L-0397](c)
- 証明:
  1. D-L3 より $X$ は、[L-0397] の意味で性質 (P) を持つ（[L-0317]、[L-0370]、[L-0397] の (P) は同じ文面：閉集合の CP 族、$p$ の局所ネットワーク、$B=\operatorname{cl}(B\cap O)$）。
  2. [L-0397](c) より $X$ は $M_1$。∎

### D-L5（逐次・Fréchet・k-空間は WAP）
- 主張: $X$ を $M_3$ 空間とする。$X$ が逐次、Fréchet–Urysohn、k-空間（$A$ が閉 $\iff$ 全てのコンパクト $C\subseteq X$ で $A\cap C$ が $C$ で閉）のどれかならば、$X$ は逐次かつ WAP である。
- 依存: [L-0002]、[L-0005]、[L-0157](1)
- 証明:
  1. $X$ は Hausdorff である。[L-0002]
  2. **Fréchet なら逐次**。$A$ が点列閉で $x\in\operatorname{cl}A$ なら、Fréchet 性より $A$ の点列が $x$ に収束し、点列閉性より $x\in A$。
  3. **k-空間なら逐次**。$A$ を閉でない集合とする。k-空間性より、コンパクトな $C$ で $A\cap C$ が $C$ で閉でないものがある。$C$ は [L-0005] より $M_3$ で、[L-0157](1) より距離化可能。よって $C$ の点 $p\notin A\cap C$ と、$A\cap C$ の点列で $p$ に収束するものがある [標準: 距離空間の閉包は点列で決まる]。$p\in C$ なので $p\notin A$。この点列は $X$ でも $p$ に収束する。よって $A$ は点列閉でない。
  4. **逐次なら WAP**。$A$ が閉でなければ点列閉でないので、$a_n\in A$、$a_n\to p\notin A$ となる点列がある。$F:=\{a_n:n\in\mathbb N\}\subseteq A$ とする。$p\in\operatorname{cl}F$。$F\cup\{p\}$ は収束列とその極限なのでコンパクトで、Hausdorff 空間では閉。よって $\operatorname{cl}F=F\cup\{p\}$。また $p\in\operatorname{cl}A\setminus A$。∎

### D-L6（系）
- 主張: `Type 0` の逐次な $M_3$ 空間、Fréchet な $M_3$ 空間、k-空間である $M_3$ 空間は、全て $M_1$ であり、(P) を持つ。
- 依存: D-L3、D-L4、D-L5
- 証明:
  1. D-L5 より WAP。
  2. D-L4 より $M_1$、D-L3 より (P)。∎

## 目標の証明（または反例）
- 最終標的は D-L4。
- WAP が閉部分空間に遺伝することは D-L1。使った部分空間は閉な $Y=\operatorname{cl}D$ だけである。コンパクト部分空間 $C$（D-L5 手順 3）も Hausdorff 性より閉だが、そこでは WAP の遺伝は使わない。
- 系は D-L6。中間の主張 (P1-M) は D-L6 の「(P) を持つ」の部分。

**ブリーフィングの小さな問いへの答え**
1. WAP は閉部分空間に遺伝する（D-L1）。
2. 逐次・Hausdorff なら WAP（D-L5 手順 4）。
3. $M_3$ の k-空間は逐次（D-L5 手順 3）。
4. 孤立点が稠密な WAP な $Y$ では、[L-0376] の反復は全体に届く。反復が止まる集合 $A=\delta(A)$ は、WAP より閉で、$I$ を含むので $Y$ になる。上の D-L2 は超限反復を使わず、$A_H(Y)$ に直接同じ議論をしている。
5. 各仮定の確認は D-L2 手順 3、D-L3、D-L4 手順 1 のとおり。

**付記（主結果では使わない）**

### D-L7（WAP が与える集合は離散に取り直せる）
- 主張: $X$ が WAP な $M_3$ 空間で $A$ が閉でなければ、$p\in\operatorname{cl}A\setminus A$ と、離散な $D\subseteq A$ で $\operatorname{cl}D=D\cup\{p\}$ となるものがある。
- 依存: [L-0005]、[L-0290]
- 証明:
  1. WAP の $p$ と $F$ をとり、$K:=\operatorname{cl}F=F\cup\{p\}$ とする。[L-0005] より $K$ は $M_3$。$p\notin F$ で、$K$ は $T_1$ なので $F$ は $K$ の開集合。$p\in\operatorname{cl}F$ より $\operatorname{cl}_KF\setminus F=\{p\}$。
  2. [L-0290] を空間 $K$ と開集合 $F$ に使うと、部分空間 $F$ の閉離散集合 $D\subseteq F$ で $\operatorname{cl}_KD=D\cup\{p\}$ となるものがある。
  3. $K$ は $X$ で閉なので $\operatorname{cl}D=D\cup\{p\}$。$D\subseteq F\subseteq A$。∎

これは literature/requests/Q-0033.md §4 が「残る穴」とした点（WAP が与える $B$ が離散とは限らない）を埋める。同 §4 の補題 A（未検証）は、この草稿では使っていない。

### D-L8（非 $M_1$ の $M_3$ 空間が持つべき構造）
- 主張: $X$ が非 $M_1$ の $M_3$ 空間ならば、閉部分空間 $Y\subseteq X$ で次を満たすものがある。$Y$ は孤立点が稠密な $M_3$ 空間、$A_H(Y)$ は $Y$ で稠密、$A_H(Y)\ne Y$。さらに、$q\in Y\setminus A_H(Y)$ と $F\subseteq A_H(Y)$ で $\operatorname{cl}F=F\cup\{q\}$ となるものはない。
- 依存: D-L2 手順 1 と 3〜4、[L-0281](1)、[L-0290]、[L-0317](1)、[L-0397](c)
- 証明:
  1. [L-0397](c) の対偶より、ある $(O,p)$ で (P) が成り立たない。
  2. [L-0290]、[L-0317](1) より、孤立点が稠密で非 $M_1$ の $M_3$ 空間 $Y=\operatorname{cl}D$ がある。
  3. 孤立点は $A_H(Y)$ に属する（D-L2 手順 1）ので $A_H(Y)$ は稠密。[L-0281](1) より $A_H(Y)\ne Y$。
  4. 主張の $q$ と $F$ があれば、D-L2 手順 3〜4 と同じく [L-0254](3) より $q\in A_H(Y)$ となり矛盾する。∎

## 行き詰まった箇所（あれば）
割り当ての標的については、なし。

主定理については、WAP でない $M_3$ 空間の場合が残る。Q-0033 §2 によれば、可算な層状非 WAP 空間がある（Gruenhage–Tamano の例。この草稿では確かめていない）。D-L8 の $Y$ で $A_H(Y)=Y$ を示すには、稠密な $A_H(Y)$ から一点だけでは到達できない点を扱う必要がある。この草稿の方法では示せていない。

## 探索の記録（短く）
- Q-0033 §4 の補題 A と系を経由する方針：使える見込みだが、D-L3 のほうが台帳の引用だけで済むので採らなかった。
- [L-0376] の超限反復を経由する方針：使えるが、$A_H(Y)$ が $\delta$ で閉じていること（[L-0254](3)）を直接使うほうが短い。順序数が要らない。

## 形式化メモ
- WAP の定義は Mathlib に `WhyburnSpace` などがあるかを確かめていない。`def` で自前定義すればよい。
- D-L1、D-L5 手順 2・4 は一般位相の短い証明。`SequentialSpace`、`FrechetUrysohnSpace` が使えるはず（宣言名はこの草稿では検索していない）。
- k-空間の定義（Mathlib の `CompactlyGeneratedSpace` 系）が、ここで使う定義と一致するかは要確認。
- D-L2、D-L3 は、[L-0254](3)、[L-0281](1)、[L-0290]、[L-0317](1) の形式化があれば数行で済む。重いのは [L-0397] の依存の連鎖である。
