# 草稿 R26-P4
## 結果の分類
部分結果（標的は未達。標的を点ごとに $p\in C_{\mathrm{CP}}(F)$ と同値に戻し、その同値の証明に $Z$ の CP 構造がまったく要らないことを示した。また、跡を変えずに漏れを除く操作が壊れる具体例を与えた。後者は標的の反例ではない）

## 目標（明示形）と SPEC との関係
**設定.** $X$ は空でない $M_3$ 空間。[L-0146]・[L-0171] により、次を満たす $M_1$ 空間 $Z$ と閉集合 $F\subseteq Z$ をとる：$F$ は $X$ と同相、$\operatorname{int}_Z F=\emptyset$、$Z\setminus F$ の全点が $Z$ の孤立点。$F$ には部分空間位相 $\tau_F$ を入れる。

**標的 (T).** 全ての $p\in F$ に対し、$Z$ の開集合族 $\mathcal U=\bigcup_{n\in\mathbb N}\mathcal U_n$（各 $\mathcal U_n$ は $Z$ で単一 CP、空族も許す）で、次を満たすものが存在する。
- (a) 全ての $U\in\mathcal U$ で $p\in U$。
- (b) $p\in G\in\tau_Z$ ならば、ある $U\in\mathcal U$ で $U\subseteq G$。
- (c) 全ての $U\in\mathcal U$ で $\operatorname{cl}_Z(U)\cap F=\operatorname{cl}_F(U\cap F)$。

**SPEC との関係.** 全ての $M_3$ 空間 $X$ について (T) が成り立つことは、肯定命題 $(P)$ と同値である（下の D-L2 と系による）。この草稿は (T) を証明も反証もしていない。示したのは次の 3 つである。(1) D-L2：点ごとに「(T) が $p$ で成り立つ」$\iff p\in C_{\mathrm{CP}}(F)$。$Z$ 側で使うのは「$Z$ が $M_2$ 空間で、$Z\setminus F$ が孤立点からなる」ことだけである。(2) D-L3：跡を変えずに漏れを除く操作が CP 性を壊す具体例。(3) ブリーフィングの小さな問いへの回答。

## 概略（5〜10行）
1. D-L1：$Z$ の単一 CP 開族の元が全て (c) を満たせば、跡は $F$ で単一 CP である（ブリーフィングの「この確認」）。
2. D-L2：(T) が $p$ で成り立つことは、$p\in C_{\mathrm{CP}}(F)$ と同値である。$\Leftarrow$ の向きでは、$F$ の CP 開近傍基 $\mathcal V$ と、$p$ の $Z$ での**任意の**開近傍 $W$ から $\kappa(V)\cap W$ を作り、[L-0274](1)(2) の $\#$ を施す。$Z$ の CP 開近傍基（[L-0281](1)）は使わない。
3. 系：(T) が $F$ の全点で成り立つ $\iff$ $F$（したがって $X$）が $M_1$。点ごとの (T) は $F$ 内部の問題 $p\in C_{\mathrm{CP}}(F)$ と同じもので、「$Z$ に既にある基から漏れだけを除く」という言い換えは、$Z$ の $M_1$ 性から何の情報も引き出していない。
4. D-L3：$Z\subseteq\mathbb R^2$ が距離化可能で $F=\mathbb R\times\{0\}$ の例を作る。$p=(0,0)$ の $Z$ での単一 CP 開近傍基 $\mathcal W$ で、ある無限部分族の全ての元が $q=(1,0)\neq p$ で漏れ、跡が $F$ で CP でないものがある。跡を変えずに (c) を満たす族に替えると、どう替えても CP でなくなる。この例では $F$ は $M_1$ なので、(T) 自体は成り立つ（跡を変えれば直る）。
5. CP 性が壊れる仕組み：$Z$ では、$q$ が全ての元の閉包に、孤立点の列（漏れ）を通して既に入っているので、CP 性が保たれる。漏れを除くと、跡の集積点 $q$ を受け止める元がなくなる。これは [L-0274](3) の $L^{\mathrm{ess}}_F\subseteq\operatorname{Leak}_F$ の具体例である。

## 補題と証明

### D-L1
- 主張: $(Z,\tau_Z)$ を位相空間、$F\subseteq Z$ を部分集合（部分空間位相 $\tau_F$）とする。$\mathcal U\subseteq\tau_Z$ が $Z$ で単一 CP であり、全ての $U\in\mathcal U$ で $\operatorname{cl}_Z(U)\cap F\subseteq\operatorname{cl}_F(U\cap F)$ が成り立つとする。このとき $\mathcal U|_F:=\{U\cap F:U\in\mathcal U\}$ は $F$ の開集合からなる単一 CP 族である。とくに、$\mathcal U=\bigcup_n\mathcal U_n$ が $\sigma$-CP で全元がこの包含を満たせば、$\mathcal U|_F=\bigcup_n\mathcal U_n|_F$ は $F$ で $\sigma$-CP である。
- 重複の点検: [L-0274](2) の証明のステップ 3 と同じ論法である（そこでは $\mathcal B^\#$ に対して述べている）。主張の形は L-0274 からは直ちには出ないので、短い補題として残す。
- 依存: [L-0004](1)
- 証明:
  1. $U\cap F\in\tau_F$ は部分空間位相の定義による。
  2. $\mathcal T\subseteq\mathcal U|_F$ とする。$\mathcal T=\emptyset$ なら両辺とも $\emptyset$ である。そうでなければ、各 $T\in\mathcal T$ に $U_T\in\mathcal U$ で $U_T\cap F=T$ となるものを選び、$\mathcal S:=\{U_T:T\in\mathcal T\}\subseteq\mathcal U$ とおく。
  3. $\operatorname{cl}_F(\bigcup\mathcal T)=\operatorname{cl}_Z(\bigcup\mathcal T)\cap F$ [L-0004](1)。$\bigcup\mathcal T\subseteq\bigcup\mathcal S$ より、これは $\operatorname{cl}_Z(\bigcup\mathcal S)\cap F$ に含まれる。
  4. $\mathcal U$ の CP 性より $\operatorname{cl}_Z(\bigcup\mathcal S)=\bigcup_{T}\operatorname{cl}_Z(U_T)$ なので、3 の右辺は $\bigcup_T(\operatorname{cl}_Z(U_T)\cap F)\subseteq\bigcup_T\operatorname{cl}_F(U_T\cap F)=\bigcup_{T\in\mathcal T}\operatorname{cl}_F(T)$（仮定の包含による）。
  5. 逆の包含 $\bigcup_T\operatorname{cl}_F T\subseteq\operatorname{cl}_F\bigcup\mathcal T$ は常に成り立つ。よって $\mathcal U|_F$ は単一 CP である。$\sigma$ 版は層ごとに適用すればよい。∎

### D-L2
- 主張: $(Z,\tau_Z)$ を $M_2$ 空間（SPEC §2.5。とくに $M_1$ 空間なら [L-0006]・[L-0146] によりこれに当たる）、$F\subseteq Z$ を閉集合で $Z\setminus F$ の全点が $Z$ の孤立点であるもの、$p\in F$ とする。$F$ には部分空間位相を入れ、$C_{\mathrm{CP}}(F)$ は [L-0188] の定義（$F$ で単一 CP 開近傍基を持つ点の全体）による。このとき次の 4 条件は同値である。
  - (i) $Z$ の $\sigma$-CP 開族 $\mathcal U$ で、上の (a)(b)(c) を満たすものがある。
  - (ii) (i) の $\mathcal U$ を単一 CP 族にとれる。
  - (iii) $p\in C_{\mathrm{CP}}(F)$。
  - (iv) $Z$ の開集合族 $\mathcal B$ で (a)(b) を満たし、跡 $\mathcal B|_F$ が $F$ で $\sigma$-CP であるものがある（$\mathcal B$ 自身の CP 性は問わない）。

  さらに (iii)$\Rightarrow$(ii) の構成では、$Z$ の CP 開族は一つも使わない（$p$ の $Z$ での開近傍全体を使う）。
- 重複の点検: 大域版は [L-0139](2)（(i)$\Leftrightarrow$(iv)）と [L-0274](3) の $E=\emptyset$ の場合である。点ごとの形は、ledger_view_R26.txt を $C_{\mathrm{CP}}(F)$ と $\kappa$ で検索した範囲では見つからなかった。[L-0274](1)(2)、[L-0037]、[L-0280] を組み合わせたもので、新規性は小さい。
- 依存: [L-0127](1)、[L-0005]、[L-0037]、[L-0274](1)(2)、[L-0280]、[D-L1]
- 証明:
  1. （準備）$Z$ は [L-0127](1) より $M_3$ であり、[L-0005] より $F$ も $M_3$ である。[L-0037] の $\kappa:\tau_F\to\tau_Z$ を固定し、[L-0274] の $B^\#$ をこの $\kappa$ で定める。
  2. （(ii)$\Rightarrow$(i)）単一 CP 族は、$\mathcal U_0=\mathcal U$、$\mathcal U_n=\emptyset$（$n\ge1$）とおけば $\sigma$-CP である。
  3. （(i)$\Rightarrow$(iv)）$\mathcal B:=\mathcal U$ とおく。(a)(b) はそのまま成り立つ。各層 $\mathcal U_n$ に [D-L1] を使うと（(c) の $\subseteq$ を使う）、$\mathcal U|_F=\bigcup_n\mathcal U_n|_F$ は $F$ で $\sigma$-CP である。
  4. （(iv)$\Rightarrow$(iii)）$\mathcal C:=\mathcal B|_F=\bigcup_n\mathcal C_n$（各 $\mathcal C_n$ は $F$ の単一 CP 開族）とする。$p\in O\in\tau_F$ とし、$O=G\cap F$（$G\in\tau_Z$）と書く。$p\in G$ なので、(b) より $B\in\mathcal B$ で $B\subseteq G$ となるものがある。(a) より $p\in B$ である。よって $p\in B\cap F\subseteq O$ で、$B\cap F\in\mathcal C$。[L-0280] を $M_3$ 空間 $F$、点 $p$、族 $\mathcal C$ に適用すると $p\in C_{\mathrm{CP}}(F)$。
  5. （(iii)$\Rightarrow$(ii)：構成）$\mathcal V\subseteq\tau_F$ を、$F$ における $p$ の単一 CP 開近傍基とする。$\mathcal N_p:=\{W\in\tau_Z:p\in W\}$ とおき、
  $$\mathcal B:=\{\kappa(V)\cap W:\ V\in\mathcal V,\ W\in\mathcal N_p,\ V\subseteq W\},\qquad \mathcal U:=\mathcal B^\#$$
  と定める（$\mathcal B$ の元を、それを与える対 $(V,W)$ で添字づけてよい。重複しても族としては同じである）。
  6. （跡）$B=\kappa(V)\cap W\in\mathcal B$ について $B\cap F=(\kappa(V)\cap F)\cap W=V\cap W=V$（[L-0037](1) と $V\subseteq W$ による）。よって $\mathcal B|_F\subseteq\mathcal V$。CP 族の部分族は CP なので（定義で部分族をとり直せばよい）、$\mathcal B|_F$ は $F$ で単一 CP である。
  7. （CP）[L-0274](2) より $\mathcal U=\mathcal B^\#$ は $Z$ の単一 CP 開族である。
  8. （(a)）$B\in\mathcal B$ について $B\cap F=V\ni p$ なので $B\cap F\neq\emptyset$。[L-0274](1) より $B^\#\cap F=B\cap F\ni p$、よって $p\in B^\#$。
  9. （(b)）$p\in G\in\tau_Z$ とする。$W:=G\in\mathcal N_p$ とおく。$G\cap F\in\tau_F$ は $p$ を含むので、$V\in\mathcal V$ で $V\subseteq G\cap F\subseteq G$ となるものがある。$B:=\kappa(V)\cap G\in\mathcal B$ で、[L-0274](1) より $B^\#\subseteq B\subseteq G$。
  10. （(c)）[L-0274](1) より、全ての $B\in\tau_Z$ で $\operatorname{cl}_Z(B^\#)\cap F=\operatorname{cl}_F(B^\#\cap F)$。
  11. 5〜10 で (ii) が示された。使った $Z$ 側の性質は、$M_2$ 性（[L-0274] と [L-0037] の前提）と $Z\setminus F$ の孤立性（[L-0274] の前提）だけである。$\mathcal N_p$ は CP である必要がない。∎

### D-L3
- 主張（跡を変えない漏れ除去の失敗例）: $(q_j)_{j\ge1}$ を $\mathbb Q$ の単射な列挙で $q_1=1$ となるもの、$I:=\{(q_j,\tfrac{1}{mj}):j,m\ge1\}\subseteq\mathbb R^2$、$F:=\mathbb R\times\{0\}$、$Z:=F\cup I$ とし、$Z$ に $\mathbb R^2$ のユークリッド部分空間位相を入れる。$p:=(0,0)$、$q:=(1,0)$ とする。$k\ge1$ について
  $$N_k:=\{z\in Z:|z-p|<\tfrac{1}{2k}\},\quad P_k:=Z\cap\bigl((1+\tfrac1{k+1},\,1+\tfrac1k)\times\mathbb R\bigr),\quad A:=\{(1,\tfrac1m):m\ge1\},\quad W_k:=N_k\cup P_k\cup A$$
  とおき、$\mathcal W_0:=\{N_k\}_{k\ge1}$、$\mathcal W_1:=\{W_k\}_{k\ge1}$、$\mathcal W:=\mathcal W_0\cup\mathcal W_1$ とする。このとき次が成り立つ。
  - (1) $Z$ は $M_1$ 空間であり、$F$ は $Z$ の疎閉集合で、$Z\setminus F=I$ の全点は孤立点である。とくに $Z,F$ は D-L2 の仮定と標的の設定（$X=\mathbb R$）を満たす。
  - (2) $\mathcal W$ は $p$ の $Z$ での単一 CP 開近傍基である（(a)(b) を満たす）。
  - (3) 全ての $k\ge1$ で $q\in(\operatorname{cl}_Z(W_k)\cap F)\setminus\operatorname{cl}_F(W_k\cap F)$。すなわち $\mathcal W_1$ の全元が $q\ne p$ で漏れている。
  - (4) $S\subseteq\{1,2,\dots\}$ を無限集合とする。$Z$ の開集合 $U_k$（$k\in S$）が、$U_k\cap F=W_k\cap F$ と $\operatorname{cl}_Z(U_k)\cap F\subseteq\operatorname{cl}_F(U_k\cap F)$ を満たすならば、$\{U_k\}_{k\in S}$ は $Z$ で単一 CP でない。とくに $\{W_k^\#\}_{k\in S}$（[L-0274] の $\#$）は単一 CP でない。
  - (5) それでも $p$ では (T) が成り立つ（$\mathcal W_0$ が (a)(b)(c) を満たす）。
- 重複の点検: 新規の例（[X-0003] と同じ型の集積を $F$ の内部で起こし、それを $Z$ の孤立点の列で覆ったもの）。[X-0026]・[X-0079]（CP 開近傍族を開近傍で切ると壊れる）とは操作が違う。ここでは跡を保つ縮小を扱う。
- 依存: [L-0100]、[L-0151](2)、[L-0274](1)(2)、[D-L1]、[標準: 有限個の CP 族の和は CP]
- 証明:
  1. （$I$ の点の孤立性）$z=(q_j,\tfrac1n)\in I$（$n=mj$）とする。$I$ の点の第 2 座標は $\{1/n':n'\ge1\}$ に属する。$1/n$ とそれ以外の値の距離は $\tfrac1n-\tfrac1{n+1}=\tfrac1{n(n+1)}$ 以上である。高さがちょうど $1/n$ の $I$ の点は $(q_{j'},1/n)$ で $j'\mid n$ のものに限られ、有限個である。$F$ の点との距離は $1/n$ 以上である。よって十分小さい半径の球は $Z$ の中で $\{z\}$ だけを含む。
  2. （(1)）$Z$ は距離化可能なので、[L-0100] より $M_3$、第一可算なので [L-0151](2) より $M_1$。1 より $I$ は開集合なので $F=Z\setminus I$ は閉である。$F$ の疎性：$x\in\mathbb R$ に、相異なる有理数 $q_{j_i}\to x$（$q_{j_i}\neq x$）をとる。列挙が単射なので $j_i\to\infty$ であり、$(q_{j_i},1/j_i)\in I$ は $(x,0)$ に収束する。よって $F$ の各点は $I$ の閉包に入り、$\operatorname{int}_ZF=\emptyset$。
  3. （開性）$N_k$ は $Z$ の開球、$P_k$ は開集合 $(1+\tfrac1{k+1},1+\tfrac1k)\times\mathbb R$ と $Z$ の共通部分、$A\subseteq I$ は孤立点の和なので開集合である。よって $W_k\in\tau_Z$。
  4. （$\mathcal W_0$ の CP 性）$S\subseteq\{1,2,\dots\}$ が空でなければ $k_0:=\min S$ について $\bigcup_{k\in S}N_k=N_{k_0}$（$N_k$ は $k$ について減少）なので、$\operatorname{cl}_Z\bigcup_SN_k=\operatorname{cl}_ZN_{k_0}\subseteq\bigcup_S\operatorname{cl}_ZN_k$。$S=\emptyset$ は自明。
  5. （$\operatorname{cl}_Z A$）$(1,\tfrac1m)\to q$ なので $q\in\operatorname{cl}_ZA$。よって全ての $k$ で $q\in\operatorname{cl}_Z(W_k)$。
  6. （$\mathcal W_1$ の CP 性）$S$ を空でないとし、$k_0:=\min S$ とする。$\bigcup_SW_k=N_{k_0}\cup\bigcup_SP_k\cup A$ で、有限和の閉包は閉包の和なので、$\operatorname{cl}_Z(\bigcup_SP_k)\subseteq\bigcup_S\operatorname{cl}_ZP_k\cup\{q\}$ を示せば十分である（$\operatorname{cl}N_{k_0}\cup\operatorname{cl}A\cup\{q\}\subseteq\operatorname{cl}W_{k_0}$ は 5 による）。$z\in\operatorname{cl}_Z(\bigcup_SP_k)$ とする。$Z$ は距離空間なので、点列 $z_i\in P_{k_i}$（$k_i\in S$）で $z_i\to z$ となるものがある。(α) ある $k$ が $k_i$ に無限回現れれば $z\in\operatorname{cl}_ZP_k$。(β) そうでなければ $k_i\to\infty$ で、$z_i$ の第 1 座標は $(1+\tfrac1{k_i+1},1+\tfrac1{k_i})$ にあるので $1$ に収束し、$z$ の第 1 座標は $1$ である。$z\in F$ なら $z=q$。$z\in I$ なら $z=(q_j,\cdot)$ で $q_j=1$、つまり $j=1$ なので $z\in A$。$z$ は孤立点だから十分大きい $i$ で $z_i=z$ となるが、$z_i$ の第 1 座標は $1$ より大きいので矛盾する。よって $z=q$。
  7. （(2)）4、6 と [標準: 有限個の CP 族の和は CP]（$\operatorname{cl}(\bigcup\mathcal S_0\cup\bigcup\mathcal S_1)=\operatorname{cl}\bigcup\mathcal S_0\cup\operatorname{cl}\bigcup\mathcal S_1$ による）より、$\mathcal W$ は単一 CP 開族である。(a)：$p\in N_k\subseteq W_k$。(b)：$p\in G\in\tau_Z$ なら、ある $k$ で球 $N_k\subseteq G$。
  8. （(3)）$W_k\cap F=\bigl((-\tfrac1{2k},\tfrac1{2k})\cup(1+\tfrac1{k+1},1+\tfrac1k)\bigr)\times\{0\}$（$A\cap F=\emptyset$）。その $F$ での閉包は $\bigl([-\tfrac1{2k},\tfrac1{2k}]\cup[1+\tfrac1{k+1},1+\tfrac1k]\bigr)\times\{0\}$ で、$\tfrac1{2k}<1<1+\tfrac1{k+1}$ より $q$ を含まない。5 と合わせて (3) が成り立つ。
  9. （(4)）$\{U_k\}_{k\in S}$ が単一 CP だと仮定すると、[D-L1] より跡 $\{U_k\cap F\}_{k\in S}=\{W_k\cap F\}_{k\in S}$ は $F$ で単一 CP である。ところが $c_k:=1+\tfrac12(\tfrac1{k+1}+\tfrac1k)$ について $(c_k,0)\in W_k\cap F$ で、$S$ が無限なので $(c_k,0)\to q$（$k\in S$）となり、$q\in\operatorname{cl}_F\bigcup_S(W_k\cap F)$。一方 8 より $q\notin\bigcup_S\operatorname{cl}_F(W_k\cap F)$。これは矛盾である。$U_k:=W_k^\#$ は [L-0274](1) より仮定を満たす（$W_k\cap F\neq\emptyset$ なので $W_k^\#=W_k\cap\kappa(W_k\cap F)$）。
  10. （(5)）$\operatorname{cl}_ZN_k\subseteq\{z:|z-p|\le\tfrac1{2k}\}$ である。$\operatorname{cl}_ZN_k\cap F$ の点 $(x,0)$ は $|x|\le\tfrac1{2k}$ を満たし、$(-\tfrac1{2k},\tfrac1{2k})\times\{0\}\subseteq N_k\cap F$ の $F$ での閉包に入る。よって (c) が成り立つ。(a)(b) と CP 性は 4、7 による。∎

## 目標の証明（または反例）
示していない。得られたのは次の還元と観察だけである。

**系（D-L2 から）.** 設定の $(Z,F)$ について、次の 3 つは同値である：(T) が全ての $p\in F$ で成り立つ；$C_{\mathrm{CP}}(F)=F$；$F$ が $M_1$。理由：(T)$\Leftrightarrow\forall p,\ p\in C_{\mathrm{CP}}(F)$ は [D-L2]。$C_{\mathrm{CP}}(F)=F\Leftrightarrow$ `Proj.IsM1(F)` は、$M_3$ 空間 $F$（[L-0005]）に [L-0281](1) を使う。$F\cong X$ なので、これは `Proj.IsM1(X)` と同値である。

**この還元が足場にならない理由（失敗の特定）.**
- [D-L2] の (iii)$\Rightarrow$(ii) では、$Z$ の CP 構造は使わず、$p$ の開近傍全体 $\mathcal N_p$ で足りる。逆向き (i)$\Rightarrow$(iii) でも、$\mathcal U$ の跡しか使っていない。したがって、点 $p$ での (T) は、$F$ だけで決まる性質 $p\in C_{\mathrm{CP}}(F)$ と同じである。方向ファイルの「[L-0281](1) により $p$ の CP 開近傍基が既にあるので、漏れだけを除く問題に変わる」という見込みは、この意味で成り立たない。$Z$ の基の CP 性は、跡の CP 性について何も教えない。
- [D-L1] から、跡を変えない漏れ除去（$U\mapsto U'$ で $U'\cap F=U\cap F$、$U'$ は (c) を満たす）が CP 族を生むのは、元の跡が既に CP のときだけである（[L-0274](2) と同じ内容）。[D-L3] はその失敗が実際に起こることを示す。$Z$ の単一 CP 開近傍基 $\mathcal W$ の無限部分族 $\mathcal W_1$ の全元が $q\neq p$ で漏れ、漏れを除くとどう除いても CP でなくなる。
- CP 性が壊れる点と段（方向ファイル「示せない場合」の要求）：[D-L3] では、壊れる点は $q=(1,0)$ である。段は「$W_k\mapsto W_k^\#$ で孤立点の列 $A$（$q$ に収束する）を除く」ところである。$Z$ では、$q$ が全ての $\operatorname{cl}_ZW_k$ に $A$ を通して入っているので、跡が $q$ に外側から（$x>1$ の側から）集積しても CP 性が保たれる。$A$ を除くと、この集積を受け止める元がなくなる。この例では $\mathcal W_1$ を捨てる（跡を変える）と直る（[D-L3](5)）。一般の $X$ で「どの元を捨て、どう縮めるか」を決めることは、[D-L2] により $p\in C_{\mathrm{CP}}(F)$ を示すことと同じである。

**ブリーフィングの小さな問いへの回答.**
1. 「跡が CP でない $Z$ の単一 CP 開近傍基を、跡を変えて (a)〜(c) を満たす族に直せるか」：直せることは、与えられた基によらず $p\in C_{\mathrm{CP}}(F)$ と同値である（[D-L2]）。与えられた基が手がかりになるかどうかは、[D-L2] の証明からは何も言えない（基を使わずに同値が出るので）。
2. 「[L-0279] の $E$ で切った後、$E$ の中に漏れはどれだけ残るか」：調べていない。[D-L3] の例では、半径 $\tfrac12$ の球の中に $E$ をとれば $W_k\cap E=N_k\cap E$（$k\ge1$）となり、漏れは消える。ただし、これは例が $p$ から離れた所でしか漏れないためで、一般の傾向は示していない。
3. 「$\sigma$-CP で足りることは漏れの層分けに役立つか」：点ごとの問題としては役立たない。[L-0280] により、$p$ の近傍を細分する $\sigma$-CP 開族があれば単一 CP 開近傍基があり、[D-L2] の (i) と (ii) は同値である。

## 行き詰まった箇所（あれば）
- 必要だが示せなかった主張（自己完結形）：「$(Z,\tau_Z)$ を $M_1$ 空間、$F\subseteq Z$ を疎閉集合で $Z\setminus F$ が全て孤立点からなるものとする。このとき全ての $p\in F$ は、$F$ で単一 CP 開近傍基を持つ。」[D-L2] により、これは (T) と同値であり、系により主定理 $(P)$ と同値である（[L-0109]・[L-0171] の還元を通して）。
- 足りないもの：$p$ の $F$ での近傍の跡を、$F$ の外の孤立点を使わずに CP に保つ選び方。$Z$ の CP 開族を出発点にすると、跡の非 CP 点は全て漏れ点である（[L-0274](3)）。しかし [D-L3] が示すように、漏れは基の選び方の産物でありうる。そのため、漏れの集合から $F$ の性質を読み取るには、基を正しく選ぶ別の原理が要る。[L-0171] の $Z$ では、基の元 $B(Q,H)$ の漏れは $s(Q\setminus\operatorname{cl}\operatorname{int}Q)$ である（[L-0171] の閉包公式から。この草稿では検証していない）。漏れのない元を選ぶことは、$p$ で正則閉な CP 準近傍基を選ぶことに当たり、[L-0127](2) の問題の点ごと版に戻る（未検証の観察）。

## 探索の記録（短く）
- 「$Z$ の CP 開近傍基 $\mathcal W$ をとり、$\#$ で漏れを除く」：[D-L3] で失敗。跡を保つ限り、元の跡の CP 性が必要十分である（[D-L1]、[L-0274](2)）。
- 「漏れている元だけを捨てる」：[D-L3] では $\mathcal W_0$ が残るので成功する。しかし、一般の $X$ では、捨てた後に残った元が近傍を細分するかどうかが、$p\in C_{\mathrm{CP}}(F)$ と同値な問題になる（[D-L2]）。打ち切った。
- 「$Z$ の基の CP 性を使って $F$ の跡を制御する」：[D-L2] の証明では $Z$ の CP 性がまったく不要だと分かり、この情報源から引き出せるものがないことを確認した。
- 正則閉集合の点ごとの観察：$\mathcal Q$ が正則閉集合からなる単一 CP 族なら、$\operatorname{cl}\bigcup\operatorname{int}Q\subseteq\operatorname{cl}\bigcup Q=\bigcup Q=\bigcup\operatorname{cl}\operatorname{int}Q$ なので $\{\operatorname{int}Q\}$ は CP である。したがって「$p$ が、正則閉集合からなる CP 準近傍基を持つ」は $p\in C_{\mathrm{CP}}$ を導く。これは [L-0127](2) の点ごと版と思われるが、台帳の照合はしていないので補題にしなかった。

## 形式化メモ
- [D-L1]：`closure_subtype` 系の補題（`IsClosed` と部分型の閉包）を使う。$F$ を部分型にするか `Set Z` のまま `closure` の制限で扱うかで手間が大きく変わる。[L-0004](1) は形式検証済みなので、それを使える。
- [D-L2]：[L-0274] が形式化未着手なのが律速である。[L-0037]（形式検証済み）と [L-0280]（形式検証済み）は使える。$\mathcal B$ を対 $(V,W)$ の像として `Set.image2` 風に定義すると扱いやすい。
- [D-L3]：$\mathbb R^2$ の部分空間と $\mathbb Q$ の列挙（`Denumerable`/`Encodable`）、孤立性の議論が要り、形式化は重い。形式化の優先度は低い（反例ではなく、失敗の例示にすぎない）。
