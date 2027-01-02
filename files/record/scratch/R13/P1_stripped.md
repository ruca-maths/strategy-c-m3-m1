# **草稿 R13-P1**

## **結果の分類**

部分結果（主定理の直接構成に対する障害の特定、および特定の修復戦略に対する反例）。

主定理 \\(M_3\Rightarrow M_1\\) の肯定証明および否定証明には至っていない。

本草稿では、孤立点補空間を持つ \\(M_1\\) 空間の閉部分空間において、閉包保存性の破綻を引き起こす孤立点からの閉包滲出を点ごとに特徴付ける。さらに、既存の閉包保存開基を部分空間に制限し、その閉包の正則閉部分を取り出した後、可算個の CP 族へ再分割するという修復戦略が、一般には成立しないことを具体的な反例によって示す。

## **目標（明示形）と SPEC との関係**

すべての位相空間は、ZFC における集合上の位相空間とし、形式化では SPEC が指定する `Type 0` に属するものとする。

主目標は次の命題である。

\\[ \forall (X,\tau_X),\quad \operatorname{IsM3}(X) \Longrightarrow \operatorname{IsM1}(X). \tag{P} \\]

割り当てられた直接攻撃の対象は、次の命題である。

任意の \\(M_1\\) 空間 \\((Z,\tau_Z)\\) と部分集合 \\(F\subseteq Z\\) に対して、

\\[ \begin{aligned} &F\text{ は }Z\text{ の閉集合},\\\ &\operatorname{int}\_Z(F)=\varnothing,\\\ &\forall z\in Z\setminus F,\quad \\{z\\}\in\tau_Z \end{aligned} \\]

が成り立つならば、ある開基

\\[ \mathcal B=\bigcup\_{n\in\mathbb N}\mathcal B_n \\]

が存在し、次の条件をすべて満たす。

1. 各 \\(\mathcal B_n\\) は \\(Z\\) における CP 開族である。
2. \\(\mathcal B\\) は \\(Z\\) の開基である。
3. 任意の \\(B\in\mathcal B\\) に対して、

\\[ \operatorname{cl}\_Z(B)\cap F \subseteq \operatorname{cl}\_F(B\cap F). \tag{BP} \\]

以下、この命題を \\((P\_{\mathrm{BP}})\\) とする。

\\((P\_{\mathrm{BP}})\\) と SPEC の主命題 \\((P)\\) との同値性は、D-L1 で引用仮定を照合したうえで確認する。

## **概略（5〜10行）**

- \\(M_1\\) 空間 \\(Z\\) の CP 開族から、閉部分空間 \\(F\\) 上の閉 CP 族を取り出す。
- 各閉集合の内部および正則閉部分を考え、孤立点からの閉包滲出による余剰部分を分離する。
- CP 性の破綻が、同一の点における余剰部分を持つ元の集積によって完全に特徴付けられることを示す。
- 破綻点全体を閉集合 \\(E\subseteq F\\) に局在化し、その外部において \\(F\\) 内の CP 性まで保持する開近傍基を構成する。
- 二進有限列と無限列からなる具体的空間を用いて、可算再分割によっても修復できない CP 開族を構成する。
- この反例では、正則閉部分への変換後も、任意の CP 部分族は有限族に限られる。
- したがって、元の開基全体を保持したまま可算再分割する戦略では、主定理を一般に証明できない。
- 最後に、閉ネットワークを利用した局在的修復に必要な未証明条件を特定する。

## **補題と証明**

### **D-L1**

- **主張：**

  SPEC の定義および ZFC の下で、次の三命題は同値である。

  \\[\
  \begin{aligned}\
  (A)\quad&\
  \forall X,\ M_3(X)\Rightarrow M_1(X),\\\
  (B)\quad&\
  \forall Z\ \forall F\subseteq Z,\\\
  &\bigl[\
  M_1(Z)\land F\text{ は疎閉}\\\
  &\qquad\land\
  \forall z\in Z\setminus F,\
  {z}\text{ は開}\
  \bigr]\\\
  &\qquad\Longrightarrow M_1(F),\\\
  (C)\quad&\
  (P\_{\mathrm{BP}}).\
  \end{aligned}\
  \\]

  ここで \\(F\\) には常に部分空間位相を入れる。
- **依存：** `[L-0146]`、`[L-0127]`(1)、`[L-0109]`、`[L-0126]`、`[L-0027]`、SPEC §2。
- **証明：**
  1. 空間 \\(X=\varnothing\\) および一元空間 \\(X=\\{x\\}\\) は、族 \\(\\{X\\}\\) を第 \\(0\\) 層とし、残りを空族とする \\(\sigma\\)-CP 開基を持つ。いずれも \\(T_3\\) 空間であるため \\(M_1\\) 空間である。従って、これらは命題 (A) の反例とならない。

     `[標準: 空空間・一元空間の位相、有限集合族の閉包保存性]`
  2. \\(Z=\varnothing\\) の場合、\\(F=\varnothing\\) であり、(B)、(C) の結論は成立する。一般に \\(F=\varnothing\\) の場合も、(B) はステップ 1 により成立し、(C) の境界保存条件は両辺が空集合なので任意の開基について成立する。

     \\(Z\\) が一元空間の場合、疎閉性より \\(F=\varnothing\\) である。

     `[標準: 空集合の閉包、疎閉集合の定義]`
  3. 任意の \\(M_3\\) 空間は、SPEC §2.6 に従う \\(M_3\\) 空間という `[L-0146]` の全仮定を満たす。したがって \\(M_2\\) 空間である。

     逆に、任意の \\(M_2\\) 空間は、SPEC §2.5 に従う \\(M_2\\) 空間という `[L-0127]`(1) の全仮定を満たす。したがって \\(M_3\\) 空間である。

     従って、

     \\[\
     (A)\iff\
     \bigl[\forall X,\ M_2(X)\Rightarrow M_1(X)\bigr].\
     \\]

     `[L-0146]`、`[L-0127]`(1)。
  4. すべての空間は固定された宇宙に属し、\\(M_1,M_2\\) の定義は SPEC §2.4、§2.5 に従う。これは `[L-0109]` の全仮定である。

     従って、ステップ 3 と `[L-0109]` の (i)、(iii) の同値性から、

     \\[\
     (A)\iff(B)\
     \\]

     を得る。

     `[L-0109]`。
  5. (B) を仮定し、(C) の仮定を満たす任意の \\(Z,F\\) を取る。

     \\(Z\\) は \\(M_1\\) 空間である。その \\(\sigma\\)-CP 開基は、各開集合 \\(B\\) について

     \\[\
     \operatorname{int}\_Z(B)=B\
     \\]

     であるため、同時に \\(\sigma\\)-CP 準基である。従って \\(Z\\) は \\(M_2\\) 空間である。

     また、\\(F\\) は閉集合であり、\\(Z\setminus F\\) の全点は \\(Z\\) の孤立点である。従って `[L-0126]` の全仮定が満たされる。

     (B) により \\(F\\) は \\(M_1\\) 空間なので、`[L-0126]` の (1) から (2) を適用して、(BP) を満たす \\(\sigma\\)-CP 開基を得る。

     よって \\((B)\Rightarrow(C)\\)。

     `[標準: SPEC の開基・準基の定義]`、`[L-0126]`。
  6. (C) を仮定し、(B) の仮定を満たす任意の \\(Z,F\\) を取る。

     (C) が保証する \\(\sigma\\)-CP 開基 \\(\mathcal B\\) は、すべての \\(B\in\mathcal B\\) に対して (BP) を満たす。\\(Z\\) は \\(M_1\\) 空間であり、\\(F\subseteq Z\\) には部分空間位相が入っている。

     従って `[L-0027]` の全仮定が満たされ、\\(F\\) は \\(M_1\\) 空間である。

     よって \\((C)\Rightarrow(B)\\)。

     `[L-0027]`。
  7. ステップ 4〜6 から、

     \\[\
     (A)\iff(B)\iff(C)\
     \\]

     が成立する。

     `[標準: 命題論理]`

  \\(\square\\)

### **D-L2**

- **主張：CP 性の破綻に関する孤立点滲出条件**

  \\(Z\\) を任意の位相空間、\\(F\subseteq Z\\) を閉集合とし、\\(D:=Z\setminus F\\) のすべての点が \\(Z\\) の孤立点であるとする。

  \\(\mathcal A\subseteq\tau_Z\\) を任意の CP 開族とする。各 \\(A\in\mathcal A\\) に対して、

  \\[\
  \begin{aligned}\
  K_A&:=\operatorname{cl}\_Z(A)\cap F,\\\
  V_A&:=\operatorname{int}\_F(K_A),\\\
  R_A&:=\operatorname{cl}\_F(V_A),\\\
  L_A&:=K_A\setminus R_A\
  \end{aligned}\
  \\]

  と定める。

  このとき、次が成立する。

  (i) \\(\mathcal K:=\\{K_A:A\in\mathcal A\\}\\) は \\(F\\) における閉 CP 族である。

  (ii) 各 \\(A\in\mathcal A\\) について \\(R_A\\) は \\(F\\) の正則閉集合であり、

  \\[\
  L_A\subseteq\
  \operatorname{cl}\_Z(A\cap D)\cap F.\
  \tag{2.1}\
  \\]

  (iii) 各 \\(p\in F\\) に対して、

  \\[\
  \mathcal J(p):=\
  {A\in\mathcal A:p\in L_A}\
  \\]

  と定める。このとき、

  \\[\
  \boxed{\
  \begin{aligned}\
  &{V_A:A\in\mathcal A}\text{ が }F\
  \text{ において CP}\\\
  &\quad\Longleftrightarrow\\\
  &\forall p\in F,\quad\
  p\notin\
  \operatorname{cl}*F*\
  *\left(*\
  *\bigcup*{A\in\mathcal J(p)}V_A\
  \right).\
  \end{aligned}}\
  \tag{2.2}\
  \\]

  (iv) (iii) の右辺がある点 \\(p\\) で破綻するならば、任意の \\(p\\) の開近傍 \\(O\subseteq F\\) は、\\(\mathcal J(p)\\) に属する元から得られる相異なる無限個の \\(V_A\\) と交わる。
- **依存：** SPEC §2.2、閉包・内部・部分空間位相の基本性質。
- **証明：**
  1. \\(Z=\varnothing\\) または \\(F=\varnothing\\) の場合、すべての \\(K_A,V_A,R_A,L_A\\) は空集合であり、(i)、(ii)、(iii) は成立する。(iv) の前件は成立しない。

     \\(\mathcal A=\varnothing\\) の場合も、各集合族の和集合は空集合であり、同様である。

     \\(F\\) が一元空間の場合、任意の \\(K_A\subseteq F\\) は開かつ閉である。従って \\(K_A=V_A=R_A\\)、\\(L_A=\varnothing\\) である。すべての結論が成立する。

     \\(Z\\) が一元空間の場合は、以上の空部分空間または一元部分空間の場合に含まれる。

     `[標準: 空集合・一元空間の閉包と内部]`
  2. \\(A\in\mathcal A\\) に対し、\\(\operatorname{cl}\_Z(A)\\) は \\(Z\\) の閉集合なので、\\(K_A\\) は \\(F\\) の閉集合である。

     任意の部分族 \\(\mathcal K'\subseteq\mathcal K\\) を取り、

     \\[\
     \mathcal A':=\
     {A\in\mathcal A:K_A\in\mathcal K'}\
     \\]

     と定める。

     \\(\mathcal A\\) は CP 族であるから、

     \\[\
     \begin{aligned}\
     \bigcup\_{K\in\mathcal K'}K\
     &=\
     F\cap\bigcup\_{A\in\mathcal A'}\
     \operatorname{cl}\_Z(A)\\\
     &=\
     F\cap\operatorname{cl}*Z*\
     *\left(\bigcup*{A\in\mathcal A'}A\right).\
     \end{aligned}\
     \\]

     右辺は \\(F\\) の閉集合である。従って、\\(\mathcal K\\) の任意の部分族の和集合が \\(F\\) で閉となり、\\(\mathcal K\\) は CP 族である。

     `[標準: CP の定義、閉集合族の CP 性、部分空間の閉集合]`
  3. \\(V_A\\) は \\(F\\) の開集合であるため、

     \\[\
     V_A\subseteq\
     \operatorname{int}\_F(R_A).\
     \\]

     閉包の単調性と \\(R_A\\) の閉性から、

     \\[\
     R_A\
     \subseteq\
     \operatorname{cl}\_F(\operatorname{int}\_F(R_A))\
     \subseteq R_A.\
     \\]

     従って、

     \\[\
     R_A=\
     \operatorname{cl}\_F(\operatorname{int}\_F(R_A))\
     \\]

     であり、\\(R_A\\) は正則閉集合である。

     また、\\(K_A\\) は閉集合であり \\(V_A\subseteq K_A\\) なので \\(R_A\subseteq K_A\\) である。

     `[標準: 閉包・内部の単調性、正則閉集合の定義]`
  4. \\(A\cap F\\) は \\(F\\) の開集合であり、\\(K_A\\) に含まれる。従って、

     \\[\
     A\cap F\subseteq V_A,\
     \\]

     したがって、

     \\[\
     \operatorname{cl}\_F(A\cap F)\subseteq R_A.\
     \tag{2.3}\
     \\]

     一方、\\(A=(A\cap F)\cup(A\cap D)\\) であるから、

     \\[\
     \begin{aligned}\
     K_A\
     &=\
     F\cap\operatorname{cl}\_Z(A)\\\
     &=\
     \operatorname{cl}\_F(A\cap F)\
     \cup\
     \bigl(F\cap\operatorname{cl}\_Z(A\cap D)\bigr).\
     \end{aligned}\
     \\]

     ここで有限和に対する閉包の保存性と部分空間の閉包公式を使用した。

     (2.3) によって、\\(p\in K_A\setminus R_A\\) ならば

     \\[\
     p\in F\cap\operatorname{cl}\_Z(A\cap D)\
     \\]

     である。従って (2.1) が成立する。

     `[標準: 有限和の閉包、部分空間の閉包公式]`
  5. \\(\mathcal V:=\\{V_A:A\in\mathcal A\\}\\) が CP 族であると仮定する。

     任意の \\(p\in F\\) に対して、\\(A\in\mathcal J(p)\\) ならば定義より \\(p\notin R_A\\) である。

     CP 性から、

     \\[\
     \begin{aligned}\
     \operatorname{cl}*F*\
     *\left(*\
     *\bigcup*{A\in\mathcal J(p)}V_A\
     \right)\
     &=\
     \bigcup\_{A\in\mathcal J(p)}\
     \operatorname{cl}*F(V_A)\\*\
     *&=*\
     *\bigcup*{A\in\mathcal J(p)}R_A.\
     \end{aligned}\
     \\]

     右辺に \\(p\\) は属さない。従って (2.2) の右辺が成立する。

     `[標準: CP の定義]`
  6. 逆に、(2.2) の右辺を仮定する。

     任意の部分族 \\(\mathcal V'\subseteq\mathcal V\\) に対して、

     \\[\
     \mathcal I:=\
     {A\in\mathcal A:V_A\in\mathcal V'}\
     \\]

     と定める。

     任意の

     \\[\
     p\in F\setminus\
     \bigcup\_{A\in\mathcal I}R_A\
     \\]

     を固定する。CP 性を示すには、

     \\[\
     p\notin\operatorname{cl}*F*\
     *\left(\bigcup*{A\in\mathcal I}V_A\right)\
     \\]

     を示せば十分である。

     `[標準: CP の定義、集合の包含関係]`
  7. \\(\mathcal I\\) を次の二部分族に分ける。

     \\[\
     \begin{aligned}\
     \mathcal I_0&:=\
     {A\in\mathcal I:p\notin K_A},\\\
     \mathcal I_1&:=\
     {A\in\mathcal I:p\in K_A}.\
     \end{aligned}\
     \\]

     この場合分けは網羅的かつ排他的である。

     ステップ 2 より \\(\mathcal K\\) は閉 CP 族なので、

     \\[\
     H_0:=\bigcup\_{A\in\mathcal I_0}K_A\
     \\]

     は \\(F\\) の閉集合である。

     \\(p\notin H_0\\) であり、

     \\[\
     \bigcup\_{A\in\mathcal I_0}V_A\
     \subseteq H_0\
     \\]

     だから、

     \\[\
     p\notin\
     \operatorname{cl}*F*\
     *\left(\bigcup*{A\in\mathcal I_0}V_A\right).\
     \tag{2.4}\
     \\]

     `[標準: 閉 CP 族の定義、閉包の最小性]`
  8. \\(A\in\mathcal I_1\\) ならば \\(p\in K_A\\) であり、ステップ 6 における \\(p\\) の選択から \\(p\notin R_A\\) である。

     従って \\(p\in L_A\\)、すなわち

     \\[\
     \mathcal I_1\subseteq\mathcal J(p).\
     \\]

     (2.2) の右辺と閉包の単調性から、

     \\[\
     p\notin\
     \operatorname{cl}*F*\
     *\left(\bigcup*{A\in\mathcal I_1}V_A\right).\
     \tag{2.5}\
     \\]

     `[標準: 集合の包含、閉包の単調性]`
  9. (2.4)、(2.5) と有限和に対する閉包の保存性により、

     \\[\
     p\notin\
     \operatorname{cl}*F*\
     *\left(\bigcup*{A\in\mathcal I}V_A\right).\
     \\]

     従って、

     \\[\
     \operatorname{cl}*F*\
     *\left(\bigcup*{A\in\mathcal I}V_A\right)\
     \subseteq\
     \bigcup\_{A\in\mathcal I}R_A.\
     \\]

     逆包含は閉包の単調性から自動的に成立する。

     \\(\mathcal V'\\) は任意であったため、\\(\mathcal V\\) は CP 族である。

     `[標準: 有限和の閉包、CP の定義]`
  10. ある \\(p\in F\\) において (2.2) の右辺が破綻したと仮定する。すなわち、

      \\[\
      p\in\
      \operatorname{cl}*F*\
      *\left(*\
      *\bigcup*{A\in\mathcal J(p)}V_A\
      \right).\
      \tag{2.6}\
      \\]

      \\(p\\) のある開近傍 \\(O\\) が、相異なる有限個の集合 \\(V_1,\ldots,V_m\\) としか交わらないと仮定する。\\(m=0\\) も許す。

      各 \\(V_i\\) はある \\(A\in\mathcal J(p)\\) に対応するため、\\(p\notin\operatorname{cl}\_F(V_i)\\) である。

      従って、

      \\[\
      O':=\
      O\setminus\
      \bigcup\_{i=1}^{m}\operatorname{cl}\_F(V_i)\
      \\]

      は \\(p\\) を含む開集合であり、

      \\[\
      O'\cap\
      \bigcup\_{A\in\mathcal J(p)}V_A\
      \=\varnothing.\
      \\]

      これは (2.6) に矛盾する。

      従って任意の \\(p\\) の開近傍は、相異なる無限個の \\(V_A\\) と交わる。

      `[標準: 閉包の近傍による特徴付け、有限閉和]`

  \\(\square\\)

### **D-L3**

- **主張：閉包滲出による CP 破綻の局在化**

  \\(Z\\) を \\(M_1\\) 空間、\\(F\subseteq Z\\) を疎閉集合とし、\\(Z\setminus F\\) の全点が \\(Z\\) の孤立点であるとする。

  任意の \\(\sigma\\)-CP 開基

  \\[\
  \mathcal B=\
  \bigcup\_{n\in\mathbb N}\mathcal B_n\
  \\]

  を固定する。

  各 \\(B\in\mathcal B\\) に対し、

  \\[\
  \begin{aligned}\
  K_B&:=\operatorname{cl}\_Z(B)\cap F,\\\
  V_B&:=\operatorname{int}\_F(K_B),\\\
  R_B&:=\operatorname{cl}\_F(V_B)\
  \end{aligned}\
  \\]

  と定める。

  各 \\(n\in\mathbb N\\)、\\(p\in F\\) に対して、

  \\[\
  \mathcal J_n(p):=\
  {B\in\mathcal B_n:p\in K_B\setminus R_B},\
  \\]

  \\[\
  E_n:=\
  \left{\
  p\in F:\
  p\in\operatorname{cl}*F*\
  *\left(*\
  *\bigcup*{B\in\mathcal J_n(p)}V_B\
  \right)\
  \right}\
  \\]

  とし、

  \\[\
  E:=\
  \operatorname{cl}*F*\
  *\left(\bigcup*{n\in\mathbb N}E_n\right)\
  \\]

  と定める。

  このとき次が成立する。

  (i) \\(\mathcal V:=\\{V_B:B\in\mathcal B\\}\\) は \\(F\\) の開基である。

  (ii) \\(E=\varnothing\\) ならば \\(F\\) は \\(M_1\\) 空間である。

  (iii) 各 \\(n\in\mathbb N\\) について、

  \\[\
  \mathcal V_n^0:=\
  {V_B:B\in\mathcal B_n,\ K_B\cap E=\varnothing}\
  \\]

  は、部分空間 \\(F\setminus E\\) だけでなく、空間 \\(F\\) 全体において CP 開族である。

  さらに、

  \\[\
  \mathcal V^0:=\
  \bigcup\_{n\in\mathbb N}\mathcal V_n^0\
  \\]

  は \\(F\setminus E\\) のすべての点における \\(F\\) の開近傍基を与える。

  (iv) 次のいずれかが成立するならば \\(F\\) は \\(M_1\\) 空間である。
  - \\(E\\) は高々可算であり、その各点が \\(F\\) において \\(\sigma\\)-CP 開近傍基を持つ。
  - \\(E\\) は部分空間として \\(\sigma\\)-局所有限閉ネットワークを持ち、そのすべての非空元が \\(F\\) において \\(\sigma\\)-CP 開外開基を持つ。
- **依存：** `[D-L2]`、`[L-0127]`(1)、`[L-0165]`(2)、SPEC §2。
- **証明：**
  1. \\(Z=\varnothing\\)、\\(F=\varnothing\\)、または \\(F\\) が一元空間の場合、D-L2 の定義に関する空集合・一元空間の場合の結論から、すべての \\(E_n\\) は空集合であり \\(E=\varnothing\\) である。

     この場合、\\(\mathcal V\\) は開基となり、すべての層は CP である。\\(F\\) は \\(M_1\\) 空間であり、(i)〜(iv) が成立する。

     \\(Z\\) が一元空間の場合は疎閉性より \\(F=\varnothing\\) である。

     `[D-L2]`、`[標準: 空空間・一元空間の開基]`
  2. \\(Z\\) は \\(M_1\\) 空間なので \\(T_3\\) 空間である。\\(T_1\\) 性と正則性は部分空間に遺伝するため、\\(F\\) は \\(T_3\\) 空間である。

     具体的に、\\(p\in F\\) の単元集合は \\(Z\\) の閉集合 \\(\\{p\\}\\) と \\(F\\) との交差であるため \\(F\\) で閉である。また、\\(F\\) の開近傍を \\(F\cap O\\) と表し、\\(Z\\) の正則性によって \\(p\in G\subseteq\operatorname{cl}\_Z(G)\subseteq O\\) となる開集合 \\(G\\) を取れば、

     \\[\
     p\in G\cap F\
     \subseteq\operatorname{cl}\_F(G\cap F)\
     \subseteq O\cap F\
     \\]

     となる。

     `[標準: T₃ の定義、部分空間の閉包]`
  3. 任意の \\(p\in F\\) と \\(F\\) における開近傍 \\(U\\) を取る。ある \\(Z\\) の開集合 \\(O\\) が存在して、

     \\[\
     U=O\cap F.\
     \\]

     \\(Z\\) の正則性により、ある開集合 \\(G\subseteq Z\\) が存在して、

     \\[\
     p\in G\subseteq\operatorname{cl}\_Z(G)\subseteq O.\
     \\]

     \\(\mathcal B\\) は開基なので、ある \\(B\in\mathcal B\\) が存在して \\(p\in B\subseteq G\\) となる。

     従って、

     \\[\
     \begin{aligned}\
     p&\in B\cap F\
     \subseteq V_B\
     \subseteq K_B\\\
     &\subseteq\operatorname{cl}\_Z(G)\cap F\
     \subseteq U.\
     \end{aligned}\
     \\]

     各 \\(V_B\\) は \\(F\\) の開集合であるため、\\(\mathcal V\\) は \\(F\\) の開基である。

     `[標準: 正則性、開基、内部・閉包の単調性]`
  4. \\(E=\varnothing\\) を仮定する。

     各 \\(E_n=\varnothing\\) である。\\(Z\\) は位相空間、\\(F\\) は閉集合、その補空間の全点は孤立点であり、各 \\(\mathcal B_n\\) は CP 開族である。

     従って D-L2 の全仮定が満たされ、(2.2) より各

     \\[\
     \mathcal V_n:=\
     {V_B:B\in\mathcal B_n}\
     \\]

     は \\(F\\) において CP である。

     ステップ 2、3 と合わせ、\\(F\\) は \\(T_3\\) かつ \\(\sigma\\)-CP 開基を持つため \\(M_1\\) 空間である。

     `[D-L2]`、`[標準: M₁ の定義]`
  5. 任意の \\(n\in\mathbb N\\) と部分族 \\(\mathcal U\subseteq\mathcal V_n^0\\) を取る。

     CP 性を示すため、

     \\[\
     p\in\
     F\setminus\
     \bigcup\_{V\in\mathcal U}\operatorname{cl}\_F(V)\
     \\]

     を任意に取る。

     \\(\mathcal U=\varnothing\\) ならば和集合とその閉包はいずれも空集合なので結論は成立する。

     以下、\\(\mathcal U\neq\varnothing\\) とする。

     `[標準: CP の定義、空集合の閉包]`
  6. \\(p\in E\\) の場合を考える。

     \\[\
     \mathcal I:=\
     {B\in\mathcal B_n:\
     K_B\cap E=\varnothing,\ V_B\in\mathcal U}\
     \\]

     とおく。

     D-L2 の全仮定はステップ 4 と同様に満たされる。その (i) より、

     \\[\
     H:=\bigcup\_{B\in\mathcal I}K_B\
     \\]

     は \\(F\\) の閉集合である。

     各 \\(K_B\\) は \\(E\\) と交わらないので、\\(p\notin H\\) である。また、

     \\[\
     \bigcup\_{V\in\mathcal U}V\subseteq H.\
     \\]

     従って、

     \\[\
     p\notin\
     \operatorname{cl}*F*\
     *\left(\bigcup*{V\in\mathcal U}V\right).\
     \\]

     `[D-L2]`、`[標準: 閉集合による閉包の上界]`
  7. \\(p\notin E\\) の場合を考える。

     \\(p\notin E_n\\) であるから、

     \\[\
     p\notin\
     \operatorname{cl}*F*\
     *\left(*\
     *\bigcup*{B\in\mathcal J_n(p)}V_B\
     \right).\
     \\]

     \\(\mathcal I\\) をステップ 6 と同様に定め、

     \\[\
     \mathcal I_0={B\in\mathcal I:p\notin K_B},\
     \qquad\
     \mathcal I_1={B\in\mathcal I:p\in K_B}\
     \\]

     と分ける。

     D-L2 (i) の適用仮定が満たされているので、

     \\[\
     \bigcup\_{B\in\mathcal I_0}K_B\
     \\]

     は \\(p\\) を含まない閉集合である。

     またステップ 5 の \\(p\\) の選択により、すべての \\(B\in\mathcal I_1\\) について \\(p\notin R_B\\) である。従って、

     \\[\
     \mathcal I_1\subseteq\mathcal J_n(p).\
     \\]

     以上から、

     \\[\
     \begin{aligned}\
     p&\notin\operatorname{cl}*F*\
     *\left(\bigcup*{B\in\mathcal I_0}V_B\right),\\\
     p&\notin\operatorname{cl}*F*\
     *\left(\bigcup*{B\in\mathcal I_1}V_B\right).\
     \end{aligned}\
     \\]

     有限和の閉包公式により、

     \\[\
     p\notin\
     \operatorname{cl}*F*\
     *\left(\bigcup*{V\in\mathcal U}V\right).\
     \\]

     `[D-L2]`、`[標準: 閉包の単調性、有限和の閉包]`
  8. ステップ 6、7 は \\(p\in F\\) に関する網羅的な場合分けである。

     従って \\(\mathcal V_n^0\\) は \\(F\\) における CP 開族である。

     `[標準: CP の定義]`
  9. 任意の \\(p\in F\setminus E\\) と、その \\(F\\) における開近傍 \\(U\\) を取る。

     \\(E\\) は \\(F\\) の閉集合であり、\\(F\\) は \\(Z\\) の閉集合なので、\\(E\\) は \\(Z\\) でも閉集合である。

     \\(U=O\cap F\\) となる \\(Z\\) の開集合 \\(O\\) を取り、\\(Z\\) の正則性によって、

     \\[\
     p\in G\subseteq\operatorname{cl}\_Z(G)\
     \subseteq O\setminus E\
     \\]

     となる \\(Z\\) の開集合 \\(G\\) を選ぶ。

     開基 \\(\mathcal B\\) から \\(p\in B\subseteq G\\) となる \\(B\\) を取れば、

     \\[\
     p\in V_B\subseteq U,\
     \qquad\
     K_B\cap E=\varnothing.\
     \\]

     よって \\(V_B\in\mathcal V^0\\) である。従って \\(\mathcal V^0\\) は \\(F\setminus E\\) の全点における \\(F\\) の開近傍基を与える。

     `[標準: 閉性の推移性、正則性、開基]`
  10. \\(E\\) が高々可算であり、各 \\(p\in E\\) が \\(F\\) において \\(\sigma\\)-CP 開近傍基 \\(\mathcal U(p)\\) を持つと仮定する。

      \\(E=\varnothing\\) の場合はステップ 4 で処理済みである。

      ZFC の選択公理により、各点の近傍基とその CP 層分解を選ぶ。

      \\[\
      \mathcal W:=\
      \mathcal V^0\cup\
      \bigcup\_{p\in E}\mathcal U(p)\
      \\]

      は \\(F\\) の開基である。ステップ 8 により \\(\mathcal V^0\\) は \\(\sigma\\)-CP であり、\\(E\\) は高々可算なので、\\(\mathcal W\\) も \\(\sigma\\)-CP である。

      \\(F\\) は \\(T_3\\) 空間なので \\(M_1\\) 空間である。

      `[標準: 選択公理、可算和の可算性、M₁ の定義]`
  11. (iv) の第二条件を仮定する。

      `[L-0165]`(2) の適用に先立ち、その空間に関する仮定を確認する。

      \\(Z\\) は \\(M_1\\) 空間なので、SPEC の定義から \\(M_2\\) 空間である。従って `[L-0127]`(1) の仮定を満たし、\\(Z\\) は \\(M_3\\) 空間である。

      \\(Z\\) の層化を \\(S_Z\\) とする。任意の \\(F\\) の開集合 \\(U\\) に対して、

      \\[\
      \widehat U:=Z\setminus(F\setminus U),\
      \qquad\
      S_F(U)(n):=F\cap S_Z(\widehat U)(n)\
      \\]

      と定める。

      \\(F\setminus U\\) は \\(F\\) で閉であり、\\(F\\) は \\(Z\\) で閉なので \\(\widehat U\\) は \\(Z\\) の開集合である。

      層化の定義から、

      \\[\
      \bigcup_n S_F(U)(n)\
      \=F\cap\widehat U=U\
      \\]

      である。また、

      \\[\
      \operatorname{cl}\_F(S_F(U)(n))\
      \subseteq F\cap\
      \operatorname{cl}\_Z(S_Z(\widehat U)(n))\
      \subseteq U.\
      \\]

      よって、

      \\[\
      \bigcup_n\
      \operatorname{cl}\_F(S_F(U)(n))=U.\
      \\]

      \\(U\subseteq U'\\) ならば \\(\widehat U\subseteq\widehat U'\\) なので、\\(S_F\\) は単調性も満たす。

      ステップ 2 より \\(F\\) は \\(T_1\\) 空間であり、以上から \\(F\\) は SPEC の定義に従う \\(M_3\\) 空間である。

      `[L-0127]`(1)、`[標準: M₃ の定義、閉包の単調性]`
  12. \\(F\setminus E\\) は \\(F\\) の開部分空間である。

      ステップ 8、9 により、\\(\mathcal V^0\\) は \\(F\setminus E\\) の開基であり、各元は \\(F\setminus E\\) に含まれる。

      \\(F\\) における CP 等式を \\(F\setminus E\\) と交差させ、部分空間の閉包公式を用いることで、各 \\(\mathcal V_n^0\\) は \\(F\setminus E\\) においても CP 族となる。

      \\(F\setminus E\\) は \\(T_3\\) 空間であるから \\(M_1\\) 空間である。\\(F\setminus E=\varnothing\\) の場合も成立する。

      `[標準: 部分空間の閉包、T₃ の遺伝性、M₁ の定義]`
  13. (iv) の第二条件から、\\(E\\) は \\(\sigma\\)-局所有限閉ネットワーク \\(\mathcal N_E\\) を持ち、すべての非空元が \\(F\\) において \\(\sigma\\)-CP 開外開基を持つ。

      空元が存在する場合は除去する。空元は点を含まないため、この除去はネットワーク性および各層の局所有限性を損なわない。

      ステップ 11、12 により、
      - \\(F\\) は \\(M_3\\) 空間。
      - \\(E\\) は \\(F\\) の閉集合。
      - \\(F\setminus E\\) は \\(M_1\\) 空間。
      - \\(E\\) は所定の \\(\sigma\\)-局所有限閉ネットワークを持つ。
      - その全元が \\(F\\) において \\(\sigma\\)-CP 開外開基を持つ。

      という `[L-0165]`(2) の全仮定が満たされる。

      従って \\(F\\) は \\(M_1\\) 空間である。

      `[L-0165]`(2)。

  \\(\square\\)

### **D-L4**

- **主張：正則閉部分の抽出後における可算再分割戦略の反例**

  ZFC において、次の条件をすべて満たす位相空間 \\(Z\\)、部分集合 \\(F\subseteq Z\\)、開族 \\(\mathcal A\subseteq\tau_Z\\) が存在する。
  1. \\(Z\\) は \\(M_1\\) 空間である。
  2. \\(F\\) は \\(Z\\) の非空疎閉集合である。
  3. \\(Z\setminus F\\) のすべての点は \\(Z\\) の孤立点である。
  4. \\(\mathcal A\\) は \\(Z\\) における CP 開族であり、ある \\(\sigma\\)-CP 開基の一層として含めることができる。
  5. 各 \\(A\in\mathcal A\\) に対し、

     \\[\
     \begin{aligned}\
     K_A&:=\operatorname{cl}\_Z(A)\cap F,\\\
     V_A&:=\operatorname{int}\_F(K_A),\\\
     R_A&:=\operatorname{cl}\_F(V_A)\
     \end{aligned}\
     \\]

     と定めたとき、

     \\[\
     A\cap F=V_A\
     \\]

     が成立する。
  6. \\(\\{V_A:A\in\mathcal A\\}\\) および \\(\\{R_A:A\in\mathcal A\\}\\) の任意の CP 部分族は有限族である。
  7. \\(\\{V_A:A\in\mathcal A\\}\\) および \\(\\{R_A:A\in\mathcal A\\}\\) は非可算族である。従って、いずれも \\(\sigma\\)-CP 族ではない。
  8. \\(F\\) 自体は \\(M_1\\) 空間である。

  特に、\\(Z\\) の既存の CP 開族に対して、閉部分空間への制限、閉包の内部の抽出、正則閉部分の抽出、可算個の CP 層への再分割を順に適用しても、すべての元を保持する限り、一般には修復できない。
- **依存：** SPEC §2、有限列・無限列の基本的性質、ZFC の選択公理および可算性に関する基本事実。
- **証明：**
  1. 次の集合を定める。

     \\[\
     \begin{aligned}\
     T&:=\bigcup\_{m\in\mathbb N}{0,1}^{m},\\\
     C&:={0,1}^{\mathbb N}.\
     \end{aligned}\
     \\]

     \\(T\\) は空列を含むすべての有限二進列の集合であり、\\(C\\) はすべての無限二進列の集合である。

     \\(T\\) と \\(C\\) の元を区別した直和として、

     \\[\
     Y:=T\sqcup C\
     \\]

     を定める。

     \\(Y\\) は空列および相異なる無限二進列を含むため、空空間でも一元空間でもない。

     `[標準: 有限列・無限列、直和集合]`
  2. 各有限列 \\(s\in T\\) の長さを \\(|s|\in\mathbb N\\) とする。

     有限列 \\(s\\) を、最初の \\(|s|\\) 個の成分が \\(s\\) に一致し、その後のすべての成分が \\(2\\) である無限列として符号化する。

     無限二進列 \\(a\in C\\) は、そのまま無限列として符号化する。

     これにより \\(Y\\) を \\(\\{0,1,2\\}^{\mathbb N}\\) の部分集合と同一視する。

     任意の有限三進列 \\(t\in\\{0,1,2\\}^{m}\\)、\\(m\in\mathbb N\\) に対し、

     \\[\
     [t]\:=\
     {y\in Y:\
     y\text{ の最初の }m\text{ 成分が }t\
     \text{ に一致する}}\
     \\]

     と定める。

     これらの円筒集合を開基として \\(Y\\) に位相を入れる。

     空列に対応する円筒集合は \\(Y\\) 全体であり、二つの円筒集合の共通部分は空集合またはいずれか一方である。従って、この集合族は位相の開基を定める。

     `[標準: 開基の判定条件]`
  3. 各円筒集合 \\([t]\\) は開かつ閉である。

     実際、\\(t\\) の長さを \\(m\\) とすると、
     # **\\[ Y\setminus[t]**
     \bigcup\_{\substack{\
     u\in{0,1,2}^{m}\u\neq t\
     }}[u].\
     \\]

     右辺は開集合である。

     また、相異なる二点は、ある有限成分で相異なるため、それらを区別する円筒集合が存在する。従って \\(Y\\) は \\(T_1\\) 空間である。

     clopen 開基が存在するため、任意の開近傍にその点を含む閉開集合を選ぶことができ、\\(Y\\) は正則である。

     円筒集合全体は可算族である。各円筒集合を単独の CP 層とすることで、\\(Y\\) は \\(\sigma\\)-CP 開基を持つ。

     従って \\(Y\\) は \\(M_1\\) 空間である。

     `[標準: 円筒集合、可算和の可算性、T₃ および M₁ の定義]`
  4. 各有限列 \\(s\in T\\) は \\(Y\\) の孤立点である。実際、\\(s\\) の直後に \\(2\\) を付け加えた有限列を \\(s^\frown 2\\) とすれば、

     \\[\
     [s^\frown 2]={s}.\
     \\]

     従って \\(T\\) の任意の部分集合は \\(Y\\) の開集合である。また \\(C=Y\setminus T\\) は閉集合である。

     任意の \\(a\in C\\) の円筒近傍には、\\(a\\) の十分に長い有限接頭列が属する。従って \\(C\\) は内部を持たず、\\(Y\\) の疎閉集合である。

     `[標準: 孤立点、開集合の任意和、疎閉集合の定義]`
  5. 任意の \\(a\in C\\) と \\(m\in\mathbb N\\) に対し、\\(a|m\\) を \\(a\\) の長さ \\(m\\) の有限接頭列とする。

     次の集合を定める。

     \\[\
     P_a:={a|m:m\in\mathbb N}\subseteq T,\
     \\]

     \\[\
     Q_a:=C\cup P_a.\
     \\]

     \\(P_a\\) は孤立点からなる開集合であり、\\(Y\setminus Q_a\subseteq T\\) も開集合なので、\\(Q_a\\) は閉集合である。

     `[標準: 孤立点、開集合の任意和]`
  6. 任意の \\(a\in C\\) に対して、

     \\[\
     \boxed{\
     \operatorname{cl}\_Y(P_a)=P_a\cup{a}\
     }\
     \tag{4.1}\
     \\]

     が成立することを示す。

     \\(a\\) の任意の円筒近傍は十分に長い有限接頭列を含むので、\\(a\in\operatorname{cl}\_Y(P_a)\\) である。

     一方、\\(b\in C\setminus\\{a\\}\\) を取る。ある有限成分において \\(a\\) と \\(b\\) は相異なる。その相違する成分までを指定した \\(b\\) の円筒近傍は、\\(P_a\\) と交わらない。

     また \\(s\in T\setminus P_a\\) は孤立点であり、近傍 \\(\\{s\\}\\) は \\(P_a\\) と交わらない。

     以上は \\(Y\setminus(P_a\cup\\{a\\})\\) の全点に対する網羅的な場合分けである。

     従って (4.1) が成立する。

     `[標準: 閉包の近傍による特徴付け]`
  7. 任意の \\(a\in C\\) に対して、

     \\[\
     \boxed{\
     \operatorname{int}\_Y(Q_a)=P_a\
     }\
     \tag{4.2}\
     \\]

     が成立することを示す。

     \\(P_a\\) は開集合であり \\(P_a\subseteq Q_a\\) なので、

     \\[\
     P_a\subseteq\operatorname{int}\_Y(Q_a).\
     \\]

     任意の \\(b\in C\\) とその円筒近傍を取る。この近傍を定める有限二進列を \\(t\\) とする。

     \\(t\\) の二つの一成分延長 \\(t^\frown0\\)、\\(t^\frown1\\) のうち、高々一方のみが \\(a\\) の有限接頭列である。

     従って少なくとも一方は \\(T\setminus P_a\\) に属し、元の円筒近傍に含まれる。

     その点は \\(Q_a\\) に属さないため、\\(b\notin\operatorname{int}\_Y(Q_a)\\) である。

     任意の \\(b\in C\\) について成立するので、(4.2) を得る。

     `[標準: 内部の近傍による特徴付け、二進列の延長]`
  8. 閉集合族

     \\[\
     \mathcal Q:={Q_a:a\in C}\
     \\]

     は \\(Y\\) において CP である。

     任意の部分族 \\(\mathcal Q'\subseteq\mathcal Q\\) を取る。

     \\(\mathcal Q'=\varnothing\\) の場合、和集合は空集合であり閉である。

     \\(\mathcal Q'\neq\varnothing\\) の場合、

     \\[\
     C\subseteq\bigcup\_{Q\in\mathcal Q'}Q.\
     \\]

     従ってその補集合は \\(T\\) の部分集合であり、開集合である。よって

     \\[\
     \bigcup\_{Q\in\mathcal Q'}Q\
     \\]

     は閉集合である。

     任意の部分族の和集合が閉であるため、\\(\mathcal Q\\) は閉 CP 族である。

     `[標準: 閉集合族の CP 性、孤立点の任意和]`
  9. \\(\infty\notin\mathbb N\\) を一つの新しい記号とし、

     \\[\
     Z:=\
     (Y\times{\infty})\
     \cup\
     (Y\times\mathbb N)\
     \\]

     と定める。

     任意の \\(Y\\) の開集合 \\(U\\) と \\(m\in\mathbb N\\) に対して、

     \\[\
     W(U,m):=\
     (U\times{\infty})\
     \cup\
     \bigcup\_{k\geq m}(U\times{k})\
     \\]

     と定める。

     集合族

     \\[\
     \begin{aligned}\
     \mathcal H:={}&\
     {W(U,m):\
     U\in\tau_Y,\ m\in\mathbb N}\\\
     &\cup\
     {{(y,k)}:y\in Y,\ k\in\mathbb N}\
     \end{aligned}\
     \\]

     を \\(Z\\) の開基とする。

     この族は \\(Z\\) を被覆する。また、
     # **\\[ W(U,m)\cap W(V,n)**
     W(U\cap V,\max{m,n})\
     \\]

     であり、単元集合との共通部分は空集合またはその単元集合である。

     従って \\(\mathcal H\\) は位相を定める開基である。

     \\(Z\\) は非空であり、\\(Y\\) が相異なる二点を持つので一元空間でもない。

     `[標準: 開基の判定条件、直積集合]`
  10. \\(Z\\) が \\(T_3\\) 空間であることを示す。

      任意の孤立点 \\((y,k)\\) の単元集合は閉である。実際、他の孤立点は自身の単元近傍を持ち、任意の \\((x,\infty)\\) は

      \\[\
      W(Y,k+1)\
      \\]

      という \\((y,k)\\) を含まない近傍を持つ。

      相異なる二つの点 \\((x,\infty),(y,\infty)\\) は、\\(Y\\) の \\(T_1\\) 性により適切な \\(W(U,0)\\) を用いて分離できる。

      従って \\(Z\\) は \\(T_1\\) 空間である。

      さらに、\\(U\subseteq Y\\) が clopen ならば \\(W(U,m)\\) も \\(Z\\) で clopen である。

      実際、\\(Z\setminus W(U,m)\\) に属する有限層の点は単元近傍を持ち、無限層の点 \\((x,\infty)\\) は \\(x\notin U\\) を満たすため、

      \\[\
      W(Y\setminus U,0)\
      \\]

      という補集合内の開近傍を持つ。

      \\(Y\\) は clopen 開基を持つので、これらの \\(W(U,m)\\) と有限層の単元集合は \\(Z\\) の clopen 開基をなす。

      従って \\(Z\\) は正則であり、\\(T_3\\) 空間である。

      `[標準: T₁ 性、clopen 開基による正則性]`
  11. \\(Z\\) の \\(\sigma\\)-CP 開基を構成する。

      \\(Y\\) の円筒開基を \\(\mathcal C_Y\\) とし、

      \\[\
      \mathcal W:=\
      {W(U,m):\
      U\in\mathcal C_Y,\ m\in\mathbb N}\
      \\]

      と定める。

      \\(\mathcal W\\) は可算族であるため、各元を単独の CP 層に置くことができる。

      また、各 \\(k\in\mathbb N\\) に対して、

      \\[\
      \mathcal D_k:=\
      {{(y,k)}:y\in Y}\
      \\]

      と定める。

      \\(\mathcal D_k\\) の任意の部分族の和集合は \\(Z\\) の閉集合である。

      実際、その和集合に属さない有限層の点は単元開近傍を持ち、無限層の全点は \\(W(Y,k+1)\\) という和集合に交わらない開近傍を持つ。

      各元も閉集合なので、\\(\mathcal D_k\\) は CP 開族である。

      従って、

      \\[\
      \mathcal B^\*:=\
      \mathcal W\cup\
      \bigcup\_{k\in\mathbb N}\mathcal D_k\
      \\]

      は \\(\sigma\\)-CP 開基である。

      ステップ 10 から \\(Z\\) は \\(T_3\\) 空間なので \\(M_1\\) 空間である。

      `[標準: CP の定義、可算和の可算性、M₁ の定義]`
  12. \\(F:=Y\times\\{\infty\\}\\) と定める。

      \\(Z\setminus F=Y\times\mathbb N\\) は孤立点からなる開集合なので、\\(F\\) は閉集合である。

      任意の \\((y,\infty)\in F\\) の基本近傍 \\(W(U,m)\\) は有限層の点 \\((y,m)\\) を含む。従って、

      \\[\
      \operatorname{int}\_Z(F)=\varnothing.\
      \\]

      \\(F\\) は非空疎閉集合である。

      写像

      \\[\
      \iota:Y\longrightarrow F,\qquad\
      \iota(y):=(y,\infty)\
      \\]

      は全単射であり、

      \\[\
      W(U,m)\cap F=\iota(U)\
      \\]

      が成立するので位相同型写像である。

      ステップ 3 より \\(Y\\) は \\(M_1\\) 空間であるため、\\(F\\) も \\(M_1\\) 空間である。

      `[標準: 部分空間位相、位相同型不変性、疎閉集合の定義]`
  13. 任意の \\(a\in C\\) に対して、

      \\[\
      A_a:=\
      (P_a\times{\infty})\
      \cup\
      (Q_a\times\mathbb N)\
      \\]

      と定め、

      \\[\
      \mathcal A:={A_a:a\in C}\
      \\]

      とする。

      \\(A_a\\) に属する有限層の点は孤立点である。

      また \\((s,\infty)\in A_a\\) ならば \\(s\in P_a\\) である。\\(s\\) は \\(Y\\) の孤立点なので、

      \\[\
      W({s},0)\subseteq A_a.\
      \\]

      従って \\(A_a\\) は \\(Z\\) の開集合である。

      `[標準: 開基による開集合の判定]`
  14. 各 \\(a\in C\\) に対して、
      # **\\[ \boxed{ \operatorname{cl}\_Z(A_a)**
      (Q_a\times{\infty})\
      \cup\
      (Q_a\times\mathbb N)\
      }\
      \tag{4.3}\
      \\]

      が成立する。

      有限層の点は孤立点なので、その点が左辺に属することと \\(A_a\\) に属することは同値である。

      無限層の点 \\((y,\infty)\\) について、\\(y\in Q_a\\) ならば任意の基本近傍 \\(W(U,m)\\) は \\((y,m)\in A_a\\) を含む。

      従って \\((y,\infty)\in\operatorname{cl}\_Z(A_a)\\) である。

      逆に \\(y\notin Q_a\\) ならば、\\(Q_a\\) の閉性により

      \\[\
      W(Y\setminus Q_a,0)\
      \\]

      は \\(A_a\\) と交わらない \\((y,\infty)\\) の開近傍である。

      従って \\((y,\infty)\notin\operatorname{cl}\_Z(A_a)\\) である。

      以上は全点について網羅的であり、(4.3) が成立する。

      `[標準: 孤立点の閉包判定、閉包の近傍による特徴付け]`
  15. \\(\mathcal A\\) が CP 開族であることを示す。

      任意の部分族 \\(\mathcal A'\subseteq\mathcal A\\) を取り、

      \\[\
      I:={a\in C:A_a\in\mathcal A'},\
      \qquad\
      Q_I:=\bigcup\_{a\in I}Q_a\
      \\]

      とおく。

      \\(I=\varnothing\\) の場合、CP 等式の両辺は空集合である。

      \\(I\neq\varnothing\\) の場合、ステップ 8 より \\(Q_I\\) は \\(Y\\) の閉集合である。

      (4.3) により、
      # **\\[ \bigcup\_{a\in I}\operatorname{cl}\_Z(A_a)**
      (Q_I\times{\infty})\
      \cup(Q_I\times\mathbb N).\
      \tag{4.4}\
      \\]

      右辺は \\(Z\\) の閉集合である。実際、その補集合は

      \\[\
      W(Y\setminus Q_I,0)\
      \\]

      という開集合である。

      従って (4.4) の右辺は \\(\bigcup\_{a\in I}A_a\\) の閉包を含む。

      逆に、閉包の単調性により、

      \\[\
      \bigcup\_{a\in I}\operatorname{cl}\_Z(A_a)\
      \subseteq\
      \operatorname{cl}*Z*\
      *\left(\bigcup*{a\in I}A_a\right).\
      \\]

      以上から CP 等式が成立する。

      \\(\mathcal A'\\) は任意なので、\\(\mathcal A\\) は CP 開族である。

      `[標準: CP の定義、閉包の単調性と最小性]`
  16. ステップ 11 の \\(\sigma\\)-CP 開基に \\(\mathcal A\\) を一つの CP 層として追加する。

      \\[\
      \mathcal B:=\mathcal B^\*\cup\mathcal A.\
      \\]

      \\(\mathcal B^\*\\) は開基であり、\\(\mathcal A\\) の全元も開集合なので、\\(\mathcal B\\) は開基である。

      可算個の CP 層に一つの CP 層を追加しただけであるから、\\(\mathcal B\\) は \\(\sigma\\)-CP 開基である。

      `[標準: 開基の開集合による拡大、可算性]`
  17. 各 \\(a\in C\\) について、

      \\[\
      \begin{aligned}\
      K\_{A_a}&:=\operatorname{cl}*Z(A_a)\cap F,\\*\
      *V*{A_a}&:=\operatorname{int}*F(K*{A_a}),\\\
      R\_{A_a}&:=\operatorname{cl}*F(V*{A_a})\
      \end{aligned}\
      \\]

      とする。

      ステップ 12 の位相同型 \\(\iota\\)、(4.1)、(4.2)、(4.3) により、

      \\[\
      \boxed{\
      \begin{aligned}\
      K\_{A_a}&=\iota(Q_a),\\\
      V\_{A_a}&=\iota(P_a)=A_a\cap F,\\\
      R\_{A_a}&=\iota(P_a\cup{a}).\
      \end{aligned}}\
      \tag{4.5}\
      \\]

      特に、
      # **\\[ K\_{A_a}\setminus R\_{A_a}**
      \iota(C\setminus{a}).\
      \tag{4.6}\
      \\]

      `[標準: 位相同型による閉包・内部の保存]`
  18. 任意の無限部分集合 \\(I\subseteq C\\) に対して、ある \\(b\in C\\) が存在して、

      \\[\
      b\in\operatorname{cl}\_Y(I\setminus{b})\
      \tag{4.7}\
      \\]

      となることを示す。

      長さ \\(0\\) の有限二進列を \\(t_0\\) とする。

      帰納的に、長さ \\(m\\) の有限二進列 \\(t_m\\) が選ばれ、

      \\[\
      {a\in I:a|m=t_m}\
      \\]

      が無限集合であると仮定する。

      この集合は、次の成分が \\(0\\) の部分集合と \\(1\\) の部分集合の二つに分割される。少なくとも一方は無限集合である。

      そのうち無限集合を与える成分を選び、\\(t_m\\) の延長 \\(t\_{m+1}\\) を定める。

      この帰納的構成によって、

      \\[\
      b|m=t_m\qquad(m\in\mathbb N)\
      \\]

      を満たす無限二進列 \\(b\in C\\) が定まる。

      任意の \\(b\\) の円筒近傍は無限個の \\(I\\) の元を含むため、\\(b\\) 自身を除いても \\(I\setminus\\{b\\}\\) と交わる。

      従って (4.7) が成立する。

      `[標準: 自然数上の帰納的構成、有限分割、閉包の近傍による特徴付け]`
  19. 開集合族

      \\[\
      \mathcal P:={P_a:a\in C}\
      \\]

      の任意の CP 部分族が有限族であることを示す。

      まず \\(a\neq b\\) ならば \\(P_a\neq P_b\\) である。実際、\\(a\\) と \\(b\\) が異なる成分までの有限接頭列によって区別される。

      ある無限部分族 \\(\mathcal P'\subseteq\mathcal P\\) が CP であると仮定し、

      \\[\
      I:={a\in C:P_a\in\mathcal P'}\
      \\]

      とおく。

      \\(I\\) は無限集合であるため、ステップ 18 の (4.7) を満たす \\(b\in C\\) が存在する。

      \\[\
      J:=I\setminus{b}\
      \\]

      とおく。\\(J\\) は無限集合であり、

      \\[\
      b\in\operatorname{cl}\_Y(J).\
      \\]

      (4.1) より、各 \\(a\in J\\) は

      \\[\
      a\in\operatorname{cl}*Y(P_a)*\
      *\subseteq*\
      *\operatorname{cl}Y*\
      *\left(\bigcup{a'\in J}P*{a'}\right)\
      \\]

      を満たす。

      右辺は閉集合なので、

      \\[\
      b\in\
      \operatorname{cl}*Y*\
      *\left(\bigcup*{a\in J}P_a\right).\
      \tag{4.8}\
      \\]

      一方、すべての \\(a\in J\\) について \\(a\neq b\\) であり、\\(b\in C\\)、\\(P_a\subseteq T\\) である。

      (4.1) から、

      \\[\
      b\notin\
      \bigcup\_{a\in J}\operatorname{cl}\_Y(P_a).\
      \tag{4.9}\
      \\]

      (4.8)、(4.9) は \\(\mathcal P'\\) の部分族 \\(\\{P_a:a\in J\\}\\) における CP 性に矛盾する。

      従って \\(\mathcal P\\) の任意の CP 部分族は有限族である。

      `[標準: CP の定義、閉包の最小性]`
  20. 正則閉集合族

      \\[\
      \mathcal R:=\
      {P_a\cup{a}:a\in C}\
      \\]

      の任意の CP 部分族も有限族であることを示す。

      各元は (4.1) により開集合 \\(P_a\\) の閉包なので正則閉集合である。

      ある無限部分族を \\(\mathcal R'\subseteq\mathcal R\\) とし、

      \\[\
      I:={a\in C:P_a\cup{a}\in\mathcal R'}\
      \\]

      とおく。

      各元と \\(C\\) との交差は \\(\\{a\\}\\) であるから、異なる \\(a\\) は異なる元を与える。従って \\(I\\) は無限集合である。

      ステップ 18 により、ある \\(b\in C\\) が存在して、

      \\[\
      b\in\operatorname{cl}\_Y(I\setminus{b}).\
      \\]

      \\(J:=I\setminus\\{b\\}\\) とおくと、

      \\[\
      J\subseteq\
      \bigcup\_{a\in J}(P_a\cup{a})\
      \\]

      である。

      しかし、

      \\[\
      b\notin\
      \bigcup\_{a\in J}(P_a\cup{a}).\
      \\]

      従ってこの和集合は閉ではない。

      \\(\mathcal R'\\) の元は閉集合なので、ある部分族の和集合が閉でないことは CP 性の破綻を意味する。

      よって任意の無限部分族は CP ではない。

      `[標準: 閉集合族の CP 性、閉包の単調性]`
  21. \\(C=\\{0,1\\}^{\mathbb N}\\) は非可算集合である。

      実際、任意の列 \\((a_j)\_{j\in\mathbb N}\\) に対して、

      \\[\
      b(j):=1-a_j(j)\
      \qquad(j\in\mathbb N)\
      \\]

      と定めれば \\(b\in C\\) であり、すべての \\(j\\) について \\(b\neq a_j\\) である。

      従って \\(C\\) の全元を自然数で列挙することはできない。

      ステップ 19、20 により、\\(\mathcal P\\)、\\(\mathcal R\\) はともに非可算族である一方、その CP 部分族は有限族に限られる。

      仮にいずれかが \\(\sigma\\)-CP 族であれば、可算個の有限族の和となって可算族となる。これは矛盾する。

      従って、

      \\[\
      \mathcal P\text{ は }\sigma\text{-CP ではない},\
      \\]

      \\[\
      \mathcal R\text{ は }\sigma\text{-CP ではない}.\
      \\]

      `[標準: Cantor の対角線論法、可算個の有限集合の和]`
  22. (4.5) と位相同型による CP 性の保存から、

      \\[\
      {V_A:A\in\mathcal A}\
      \\]

      および

      \\[\
      {R_A:A\in\mathcal A}\
      \\]

      はともに非可算族であり、任意の CP 部分族は有限族である。

      したがって、これらの族は CP 層の割り当てをどのように変更しても \\(\sigma\\)-CP 族にならない。

      一方、ステップ 12 により \\(F\\) 自体は \\(M_1\\) 空間である。

      よって本構成は主命題の反例ではなく、指定した修復戦略に対する反例である。

      `[標準: 位相同型による CP 性の保存、σ-CP の定義]`

  \\(\square\\)

### **D-L5**

- **主張：主定理の反例に必須となる局在障害**

  \\(Z\\) を \\(M_1\\) 空間、\\(F\subseteq Z\\) を疎閉集合とし、\\(Z\setminus F\\) の全点が \\(Z\\) の孤立点であるとする。

  \\(F\\) は \\(M_1\\) 空間ではないと仮定する。

  任意の \\(\sigma\\)-CP 開基

  \\[\
  \mathcal B=\bigcup\_{n\in\mathbb N}\mathcal B_n\
  \\]

  に対し、D-L3 と同じ定義によって \\(K_B,V_B,R_B,E_n,E\\) を定める。

  このとき次が成立する。

  (i) \\(E\neq\varnothing\\)。

  (ii) \\(F\setminus E\\) は \\(M_1\\) 空間であり、さらにその全点における \\(F\\) 内の開近傍基を与える、\\(F\\) における \\(\sigma\\)-CP 開族が存在する。

  (iii) \\(E\\) が高々可算ならば、ある \\(p\in E\\) は \\(F\\) において \\(\sigma\\)-CP 開近傍基を持たない。

  (iv) \\(E\\) は \\(M_3\\) 空間であり、\\(\sigma\\)-離散閉ネットワークを持つ。しかし、その任意の \\(\sigma\\)-局所有限閉ネットワーク \\(\mathcal N_E\\) に対して、ある非空元 \\(N\in\mathcal N_E\\) が存在し、\\(N\\) は \\(F\\) において次のいずれも持たない。
  - 可算外開近傍基。
  - 可算閉近傍基。
  - \\(\sigma\\)-CP 開外開基。

  (v) \\(F\\) は CP 開近傍基を持たない点を少なくとも一つ含む。

  ただし、その点が必ず \\(E\\) に属するとは主張しない。
- **依存：** `[D-L3]`、`[L-0127]`(1)、`[L-0035]`、`[L-0151]`(1)、`[L-0167]`(1)(a)。
- **証明：**
  1. \\(Z=\varnothing\\)、\\(F=\varnothing\\)、または \\(F\\) が一元空間である場合、\\(F\\) は \\(M_1\\) 空間であり、本補題の非 \\(M_1\\) 仮定に矛盾する。

     \\(Z\\) が一元空間ならば \\(F\\) は疎閉性により空集合となり、同様に矛盾する。

     従ってこれらの退化ケースでは本補題の前件が成立しない。

     `[標準: 空空間・一元空間の M₁ 性]`
  2. \\(Z,F,\mathcal B\\) は D-L3 の全仮定を満たす。

     仮に \\(E=\varnothing\\) ならば、D-L3 (ii) により \\(F\\) は \\(M_1\\) 空間となる。これは仮定に矛盾する。

     従って \\(E\neq\varnothing\\) である。

     `[D-L3]`
  3. 同じ仮定の下で、D-L3 (iii) により、ある \\(\sigma\\)-CP 開族 \\(\mathcal V^0\\) が存在して、\\(F\setminus E\\) の全点における \\(F\\) の開近傍基を与える。

     その各元は \\(F\setminus E\\) に含まれるため、部分空間の閉包公式から \\(F\setminus E\\) においても \\(\sigma\\)-CP である。

     \\(F\setminus E\\) は \\(T_3\\) 空間 \\(Z\\) の部分空間なので \\(T_3\\) である。

     従って \\(F\setminus E\\) は \\(M_1\\) 空間である。空の場合も同様に成立する。

     `[D-L3]`、`[標準: 部分空間の閉包、T₃ の遺伝性、M₁ の定義]`
  4. \\(E\\) が高々可算であると仮定する。

     さらに \\(E\\) の全点が \\(F\\) において \\(\sigma\\)-CP 開近傍基を持つと仮定すれば、D-L3 (iv) の第一条件が満たされる。

     その結果 \\(F\\) は \\(M_1\\) 空間となり、仮定に矛盾する。

     従って少なくとも一つの \\(p\in E\\) は、\\(F\\) において \\(\sigma\\)-CP 開近傍基を持たない。

     `[D-L3]`、`[標準: 背理法]`
  5. \\(Z\\) は \\(M_1\\) 空間なので、SPEC の定義により \\(M_2\\) 空間である。

     従って `[L-0127]`(1) の全仮定を満たし、\\(Z\\) は \\(M_3\\) 空間である。

     \\(Z\\) の層化を \\(S\\) とする。

     任意の閉部分集合 \\(H\subseteq Z\\) について、任意の \\(H\\) の開集合 \\(U\\) に対し、

     \\[\
     \widehat U:=Z\setminus(H\setminus U),\
     \\]

     \\[\
     S_H(U)(n):=H\cap S(\widehat U)(n)\
     \\]

     と定める。

     \\(H\setminus U\\) は \\(Z\\) の閉集合であるため、この定義は可能である。

     層化の性質から、

     \\[\
     \bigcup_nS_H(U)(n)=U,\
     \\]

     \\[\
     \bigcup_n\
     \operatorname{cl}\_H(S_H(U)(n))=U.\
     \\]

     また \\(U\subseteq V\\) ならば \\(\widehat U\subseteq\widehat V\\) であるから、\\(S_H\\) は単調である。

     \\(H\\) は \\(T_1\\) 空間でもあるため \\(M_3\\) 空間である。

     \\(H=\varnothing\\) の場合は各層が空集合となり、一元空間の場合も上記構成は成立する。

     `[L-0127]`(1)、`[標準: 閉部分空間への層化の制限、M₃ の定義]`
  6. \\(F\\) は \\(Z\\) の閉集合であり、\\(E\\) は定義により \\(F\\) の閉集合である。従って \\(E\\) も \\(Z\\) の閉集合である。

     ステップ 5 の閉部分空間に関する結論を \\(F\\) と \\(E\\) に適用し、両者が \\(M_3\\) 空間であることを得る。

     従って \\(E\\) は `[L-0035]` の全仮定を満たし、\\(\sigma\\)-離散閉ネットワークを持つ。

     `[L-0035]`、`[標準: 閉性の推移性]`
  7. \\(E\\) の任意の \\(\sigma\\)-局所有限閉ネットワーク \\(\mathcal N_E\\) を固定する。

     仮にそのすべての非空元 \\(N\\) が、\\(F\\) において可算外開近傍基、可算閉近傍基、または \\(\sigma\\)-CP 開外開基の少なくとも一つを持つとする。

     最初の二条件のいずれかを満たす元 \\(N\\) について、\\(F\\) は位相空間であり、\\(N\subseteq F\\) は所定の可算近傍基を持つので、`[L-0167]`(1)(a) の全仮定が満たされる。

     したがって \\(N\\) は CP 開外開基を持ち、特に \\(\sigma\\)-CP 開外開基を持つ。

     第三条件を満たす元については、既に \\(\sigma\\)-CP 開外開基が存在する。

     従って、すべての非空元が \\(F\\) において \\(\sigma\\)-CP 開外開基を持つ。

     `[L-0167]`(1)(a)。
  8. \\(Z,F,\mathcal B\\) は D-L3 の全仮定を満たす。またステップ 7 の結論は D-L3 (iv) の第二条件に一致する。

     従って \\(F\\) は \\(M_1\\) 空間となる。これは仮定に矛盾する。

     よって任意の \\(\mathcal N_E\\) に対して、三種類の近傍基をすべて欠く非空元が存在する。

     `[D-L3]`、`[標準: 量化命題の否定、背理法]`
  9. ステップ 6 より \\(F\\) は \\(M_3\\) 空間であり、仮定により \\(M_1\\) 空間ではない。

     これは `[L-0151]`(1) の対偶部分の全仮定である。

     従って \\(F\\) は CP 開近傍基を持たない点を少なくとも一つ含む。

     `[L-0151]`(1)。

  \\(\square\\)

## **目標の証明（または反例）**

### **1. 主定理に対する直接構成の到達点**

D-L1 により、主定理 \\(M_3\Rightarrow M_1\\) を証明するには、孤立点補空間を持つ疎閉部分空間 \\(F\\) の \\(M_1\\) 性を証明すれば十分である。

任意の \\(M_1\\) 空間 \\(Z\\)、その疎閉部分空間 \\(F\\)、および \\(Z\setminus F\\) の全点が孤立点であるという条件を固定する。

\\(F=\varnothing\\)、\\(Z=\varnothing\\)、または \\(F\\) が一元空間の場合は成立する。以下、これら以外の場合を考える。

\\(Z\\) の任意の \\(\sigma\\)-CP 開基

\\[ \mathcal B=\bigcup\_{n\in\mathbb N}\mathcal B_n \\]

から、次の閉集合族を構成することは無条件に可能である。

\\[ \mathcal K_n= \\{\operatorname{cl}\_Z(B)\cap F: B\in\mathcal B_n\\}. \\]

各 \\(\mathcal K_n\\) は \\(F\\) における閉 CP 族である。

その元の内部を取ると、

\\[ \mathcal V= \bigcup\_{n\in\mathbb N} \\{\operatorname{int}\_F(K):K\in\mathcal K_n\\} \\]

は \\(F\\) の開基となる。

ここまでの構成には追加仮定を必要としない。

しかし、D-L2 により各層の CP 性は、任意の \\(p\in F\\) に対する次の条件と同値である。

\\[ \boxed{ p\notin \operatorname{cl}\_F \left( \bigcup\_{\substack{ B\in\mathcal B_n\\\ p\in K_B\setminus R_B }} V_B \right) } \tag{G} \\]

ここで、

\\[ \begin{aligned} K_B&=\operatorname{cl}\_Z(B)\cap F,\\\ V_B&=\operatorname{int}\_F(K_B),\\\ R_B&=\operatorname{cl}\_F(V_B). \end{aligned} \\]

さらに、

\\[ p\in K_B\setminus R_B \\]

ならば、

\\[ p\in\operatorname{cl}\_Z(B\setminus F) \\]

である。

したがって、既存の CP 開基から \\(F\\) の開基を構成する際の障害は、単に個々の元について境界保存条件が破綻することではない。

正確には、孤立点からの閉包滲出によって \\(p\\) を閉包に含むが、その正則閉部分には \\(p\\) を含まない元が多数存在し、それらの正則閉部分の和集合が再び \\(p\\) に集積することである。

### **2. 可算再分割による修復の不可能性**

D-L4 は、上記の障害が実際に発生することを示す。

その反例においては、

\\[ K\_{A_a}=\iota(C\cup P_a), \\]

\\[ R\_{A_a}=\iota(P_a\cup\\{a\\}), \\]

\\[ K\_{A_a}\setminus R\_{A_a} =\iota(C\setminus\\{a\\}). \\]

元の閉集合族の CP 性は、共通する閉集合 \\(C\\) によって保持されている。

しかし、その共通部分の大部分は、各元の内部の閉包を取ることで失われる。失われた点は、他の元の正則閉部分からの集積点となり得る。

特に、

\\[ \forall\mathcal R'\subseteq \\{R\_{A_a}:a\in C\\},\quad \operatorname{CP}(\mathcal R') \Longrightarrow |\mathcal R'|\text{ は有限}. \\]

それにもかかわらず、

\\[ |\\{R\_{A_a}:a\in C\\}| =2^{\aleph_0}>\aleph_0. \\]

従って、次の一般的な修復命題は偽である。

> 孤立点補空間を持つ疎閉部分空間について、任意の周囲空間の CP 開族から得られる閉集合の正則閉部分は、可算個の CP 族に再分割できる。

この否定結果は、単一の CP 層の保存に失敗するだけでなく、可算個の追加層を許しても、すべての元を保持する限り修復できないことを示している。

ただし D-L4 の \\(F\\) は \\(M_1\\) 空間である。従って、不要な元を除去すること、別の開集合によって置換すること、または新しい開基を構成することまで否定されたわけではない。

### **3. 残存障害の局在化**

D-L3 によって、条件 (G) が破綻する点全体の閉包

\\[ E= \operatorname{cl}\_F \left(\bigcup\_{n\in\mathbb N}E_n\right) \\]

を導入すれば、\\(F\setminus E\\) については、\\(F\\) 全体における CP 性まで保持した開近傍基を構成できる。

従って、残る問題は \\(E\\) の各点を処理する開近傍基の構成である。

ここで `[L-0165]` の閉集合接合定理が要求する、補空間の \\(M_1\\) 性は D-L3 によって確保されている。

また、D-L5 により、仮に \\(F\\) が主定理の反例を与えるならば、任意に選んだ周囲空間 \\(Z\\) の \\(\sigma\\)-CP 開基から生じる障害集合 \\(E\\) について、次の条件が必須である。

1. \\(E\neq\varnothing\\)。
2. \\(E\\) が高々可算ならば、\\(E\\) は \\(F\\) における \\(\sigma\\)-CP 開近傍基を持たない点を含む。
3. \\(E\\) の任意の \\(\sigma\\)-局所有限閉ネットワークは、可算外開近傍基、可算閉近傍基、\\(\sigma\\)-CP 開外開基のすべてを欠く非空元を含む。

一方、D-L4 の反例は、\\(F\\) が \\(M_1\\) 空間である場合にも、開基の選び方によって大きな CP 破綻が生じ得ることを示している。

したがって、条件 (G) の破綻のみから \\(F\\) の非 \\(M_1\\) 性を導くことはできない。

### **4. 主定理に対する判定**

本草稿では、

\\[ M_3\Rightarrow M_1 \\]

の肯定命題も否定命題も証明していない。

得られた結果は、主定理の直接構成に対する次の二点である。

- 既存の CP 層の正則閉化における破綻条件を、孤立点からの閉包滲出とその集積によって完全に特徴付けた。
- 正則閉化後の可算再分割だけでは修復できない具体的反例を構成し、その戦略を一般的な肯定証明の候補から除外した。

## **行き詰まった箇所（あれば）**

### **1. 正確な未証明命題**

以下の命題を示すことができれば、D-L3 と D-L1 によって主定理の肯定証明が完成する。

**未証明命題 H：障害集合上の開近傍基の修復**

任意の \\(M_1\\) 空間 \\(Z\\) と、補空間 \\(Z\setminus F\\) の全点が孤立点である任意の疎閉集合 \\(F\subseteq Z\\) に対して、ある \\(\sigma\\)-CP 開基

\\[ \mathcal B=\bigcup\_{n\in\mathbb N}\mathcal B_n \\]

が存在し、次を満たす。

各 \\(B\in\mathcal B\\) について、

\\[ \begin{aligned} K_B&:=\operatorname{cl}\_Z(B)\cap F,\\\ V_B&:=\operatorname{int}\_F(K_B),\\\ R_B&:=\operatorname{cl}\_F(V_B) \end{aligned} \\]

とし、

\\[ E= \operatorname{cl}\_F \left( \bigcup\_{n\in\mathbb N} \left\\{ p\in F: p\in\operatorname{cl}\_F \left( \bigcup\_{\substack{ B\in\mathcal B_n\\\ p\in K_B\setminus R_B }} V_B \right) \right\\} \right) \\]

と定める。

このとき、ある \\(F\\) の \\(\sigma\\)-CP 開族 \\(\mathcal O_E\subseteq\tau_F\\) が存在して、

\\[ \forall p\in E\ \forall U\in\tau_F,\quad p\in U\Longrightarrow \exists O\in\mathcal O_E,\ p\in O\subseteq U \tag{H} \\]

が成立する。

\\(Z=\varnothing\\)、\\(F=\varnothing\\)、または \\(F\\) が一元空間の場合、D-L3 により \\(E=\varnothing\\) であるため、\\(\mathcal O_E=\varnothing\\) とすることができる。

一般の場合、(H) が成立すれば、D-L3 (iii) が保証する \\(\sigma\\)-CP 開族 \\(\mathcal V^0\\) と合わせて、

\\[ \mathcal V^0\cup\mathcal O_E \\]

が \\(F\\) の \\(\sigma\\)-CP 開基になる。

\\(F\\) は \\(T_3\\) 空間なので \\(M_1\\) 空間であり、D-L1 により主定理が従う。

ただし (H) は主定理より論理的に弱い独立した補題として確立されたわけではない。主定理が成立すれば \\(F\\) の \\(\sigma\\)-CP 開基を \\(\mathcal O_E\\) として選べるため、全称命題としての (H) は主定理と同値である。

本草稿で得られた進展は、(H) における修復対象 \\(E\\) を既存の CP 開基から具体的に定義し、\\(F\setminus E\\) の処理を無条件で完了させたことにある。

### **2. 台帳補題によって埋められない仮定**

| 台帳補題             | 適用に必要だが確立できなかった条件                                              |
| ---------------- | -------------------------------------------------------------- |
| `[L-0151]`(1)    | \\(F\\) の全点における CP 開近傍基の存在                                     |
| `[L-0155]`(1)    | 疎閉境界における非 CP 点との閉離条件、および \\(\sigma\\)-CP 閉近傍基                  |
| `[L-0164]`(1)    | 局所的な非 CP 点集合の閉包の高々可算コンパクト性と所定の近傍基                              |
| `[L-0164]`(2)    | 非 CP 点の閉包の疎閉性、および閉近傍基に関する密度条件                                  |
| `[L-0165]`(2)    | 障害集合 \\(E\\) の閉ネットワークの各非空元における \\(F\\) 内の \\(\sigma\\)-CP 開外開基 |
| `[L-0166]`(1)(2) | 障害集合 \\(E\\) の外部にある全点の CP 開近傍基                                 |
| `[L-0167]`(2)    | \\(F\\) のある \\(\sigma\\)-局所有限閉ネットワークの全非空元における所定の外近傍基           |

特に、D-L3 で得られた \\(F\setminus E\\) の \\(M_1\\) 性から、その各点が \\(F\\) において CP 開近傍基を持つとは結論できない。

従って `[L-0166]` の仮定は自動的には満たされない。

また、孤立点補空間条件は \\(Z\setminus F\\) の点についての条件であり、\\(F\\) 内部の閉ネットワークの境界の補集合について同じ孤立点条件が成立するわけではない。従って `[L-0155]`(2) をそのまま \\(F\\) の各境界に適用することもできない。

### **3. 次に解消すべき構成上の障害**

任意の既存の CP 開基をそのまま保持する戦略は D-L4 により排除された。

従って、この直接構成を続ける場合には、次のいずれかの操作が必要となる。

- CP 性を破壊する元を除去しつつ、開基性を維持する。
- 個々の正則閉部分を変更し、開基性と CP 性を同時に回復する。
- 障害集合 \\(E\\) の点を処理する新しい \\(\sigma\\)-CP 開族を、元の開基とは独立に構成する。

いずれについても、任意の \\(M_1\\) 空間 \\(Z\\) と所定の疎閉部分空間 \\(F\\) に対して成立する一般的な構成は得られていない。

## **探索の記録（短く）**

| 試行した方法                     | 判定・棄却理由                         |
| -------------------------- | ------------------------------- |
| CP 開基をそのまま \\(F\\) に制限する   | 個々の境界保存条件が保証されない                |
| 閉包を \\(F\\) に制限して閉 CP 族を作る | 成立するが、閉集合族であり開基ではない             |
| 各閉集合の内部を取る                 | 開基性は成立するが、D-L2 の条件 (G) が必要      |
| 正則閉部分へ変換する                 | D-L4 により CP 性が一般には保存されない        |
| 破綻した層を可算個の CP 層へ再分割する      | D-L4 により、すべての元を保持する限り不可能        |
| CP 破綻点の閉包を除外する             | D-L3 により成立し、その外部での開近傍基を構成できる    |
| 閉ネットワークに基づき障害集合を修復する       | `[L-0165]`(2) の外開基に関する仮定を確立できない |

本草稿では、外部文献、他枠の草稿、計算実験を数学的根拠として使用していない。

## **形式化メモ**

### **D-L2**

必要となる Mathlib の概念は、主に以下である。

- `TopologicalSpace`
- `Set`
- `closure`
- `interior`
- `IsOpen`
- `IsClosed`
- 部分型に付随する部分空間位相
- 集合族の和集合
- プロジェクト既存の CP 族の定義

形式化上の中心となる等式は、

\\[ \bigcup\_{A\in\mathcal A'} (\operatorname{cl}\_Z(A)\cap F) = F\cap \operatorname{cl}\_Z \left(\bigcup\_{A\in\mathcal A'}A\right) \\]

である。

その後の議論は、閉包の単調性、有限和の閉包公式、閉集合の和集合に関する CP 性によって構成できる。

集合族を写像による像として実装する場合、異なる \\(A\\) が同じ \\(V_A\\) または \\(K_A\\) を与える可能性がある。部分族の引き戻しを明示し、単射性を仮定しない実装が必要である。

### **D-L3**

追加で必要となる概念は以下である。

- 正則空間および \\(T_1\\) 空間
- `Set.Countable`
- 可算添字族の合併
- 層化写像
- 部分空間における開基
- 既存の `[L-0165]` に対応する形式化命題

\\(\mathcal V_n^0\\) が単に \\(F\setminus E\\) において CP であるだけでなく、\\(F\\) 全体において CP であることを独立補題として形式化するのが適切である。

これにより、開近傍基の接合時に部分空間の CP 性を周囲空間の CP 性へ無条件に持ち上げる誤りを回避できる。

### **D-L4**

反例は、有限列と無限列の直和型によって直接表現できる。

```
def FiniteBinary := List Bool
def InfiniteBinary := ℕ → Bool

def Y := Sum FiniteBinary InfiniteBinary

def Z := Y × Option ℕ
```

`Option ℕ` の `none` を \\(\infty\\)、`some k` を有限層 \\(k\\) に対応させる。

必要となる主要概念は以下である。

- 有限列と無限列
- 接頭列
- 二進円筒集合
- 円筒集合による位相の生成
- `Set.Finite`
- `Set.Infinite`
- `Set.Countable`
- Cantor の対角線論法
- 自然数上の再帰的構成

特に難しい箇所は、任意の無限集合 \\(I\subseteq C\\) から、

\\[ \forall m\in\mathbb N,\quad \\{a\in I:a|m=b|m\\}\text{ は無限} \\]

を満たす \\(b\in C\\) を構成する部分である。

各段階では、成分 \\(0\\) に対応する部分集合が無限ならば \\(0\\)、そうでなければ \\(1\\) を選ぶことで、帰納的構成を決定的に定義できる。

D-L4 は台帳の非形式検証済み補題を使用せず、位相空間の基本的性質と集合論によって証明されている。そのため、主定理とは独立に形式化する優先度が高い。

### **D-L5**

D-L5 の形式化には D-L3 および `[L-0127]`、`[L-0035]`、`[L-0151]`、`[L-0167]` が必要となる。

特に、次の二種類の点集合を別々の定義として維持する必要がある。

\\[ E\_{\neg\mathrm{CP}}(F):= \\{p\in F: p\text{ は CP 開近傍基を持たない}\\}, \\]

\\[ E\_{\mathrm{leak}}(\mathcal B,F):= \operatorname{cl}\_F \left(\bigcup_n E_n\right). \\]

本草稿は両者の包含関係を確立していない。形式化においても、これらを同一視してはならない。

**形式化の推奨順序：D-L2 → D-L4 → D-L3 → D-L5。**

D-L4 の形式化を先行させることで、正則閉化および可算再分割による修復の不可能性を、主定理の真偽とは独立した確定結果として台帳に追加できる可能性がある。

本草稿には Lean による実装・コンパイル・カーネル検証を実施していない。また、D-L2〜D-L5 が既存台帳の全167件に対して新規であるかどうかは、ワークパッケージに収録された関連補題の範囲を超えて確認していない。
