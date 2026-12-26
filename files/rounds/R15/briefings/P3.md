# ブリーフィング R15-P3

## 目標
- **攻撃方向 ID**: `DIR-C1`（反例探索・停滞 1/3 → 具体空間特化）
- 主定理の否定命題 $\exists (X : \mathrm{Type}),\ \mathrm{Proj.IsM3}(X) \land \neg\mathrm{Proj.IsM1}(X)$ を直接攻撃する。
- `[L-0146]`, `[L-0127]`, `[L-0151]`, `[L-0157]`(2b), `[L-0174]`, `[L-0181]`, `[L-0184]`, `[L-0185]` が課す全必要条件（非可算・非コンパクト・非第一可算・非 $k_\omega$、$K_H \neq \emptyset$ で孤立点なし・無限、$A_H$ 列閉ゆえ「逐次空間かつ $A_H$ 稠密」でない、$R(X) \subseteq \operatorname{cl}_X(K_H)$ に入れ子疎閉障害列あり）をすべて満たす**具体的な位相空間 $(X, \tau)$** を ZFC で構成し、$\mathrm{Proj.IsM3}(X)$ と $\neg\mathrm{Proj.IsM1}(X)$（または正則閉 $\sigma$-CP 準基の非存在・$K_H \neq \emptyset$）を証明せよ。
- 構成した具体空間族が $\mathrm{Proj.IsM1}$ または $\neg\mathrm{Proj.IsM3}$ に崩壊した場合は、当該具体空間族の完全除外定理と反証根拠を確定せよ。
- **厳守事項**:
  1. **一般抽象論（`[L-0182]`〜`[L-0185]` 等）の再証明を厳禁**する。既登録補題はそのまま引用し、具体空間の構成または具体空間族の除外に専念すること。
  2. **共通記号表**を厳守すること：
     - $A_H := \{a \in X : \text{単一 CP 開族 } \mathcal{W}(a) \subseteq \tau \text{ が存在し、}\forall W \in \mathcal{W}(a),\ a \in \operatorname{cl}_X(W) \text{ かつ } \forall O \in \tau,\ (a \in O \implies \exists W \in \mathcal{W}(a),\ W \subseteq O)\}$
     - $K_H := X \setminus A_H$
     - $C_{\mathrm{CP}} := \{a \in X : a \text{ は } X \text{ において単一 CP 開近傍基を持つ}\}$
     - $E_{\neg\mathrm{CP}} := X \setminus C_{\mathrm{CP}}$
     - $R(X) := X \setminus \bigcup \{W \in \tau : I(W)\}$（ただし $I(A)$ は「$X$ の $\sigma$-CP 開族 $\mathcal{B}$ が存在し $\forall x \in A,\ \forall U \in \tau,\ (x \in U \implies \exists B \in \mathcal{B},\ x \in B \subseteq U)$」：`[L-0178]`・`[L-0179]`）
     - $E_{\mathrm{int}}(\mathcal{C}) := \{p \in X : p \in \operatorname{cl}_X(\bigcup \{\operatorname{int}_X(Q) : Q \in \mathcal{C},\ p \in Q \setminus \operatorname{cl}_X(\operatorname{int}_X(Q))\})\}$（閉 CP 族 $\mathcal{C}$ の内部 CP 破綻点集合）
  3. 補題記述時は空空間・空族の 3 端点（$\mathcal{F} = \emptyset$、$X = \emptyset \land \mathcal{F} = \{\emptyset\}$、$X \neq \emptyset \land \mathcal{F} = \emptyset$）と引用補題の仮定型（単一 CP と $\sigma$-CP の区別等）を照合すること。

## 使える結果（状態つき）

### 形式検証済み
- `[L-0127]`：**形式検証済み**。(1) $M_2 \Rightarrow M_3$。(2) $T_3$ 空間が $M_1 \iff$ 正則閉集合（$W = \overline{\operatorname{int}(W)}$）からなる $\sigma$-CP 準基を持つ。(3) 正則閉 $\sigma$-CP 準基を持たない $M_2$ 空間の存在と否定命題は同値。
- `[L-0021]`：**形式検証済み**。可算 $M_3$ 空間は $M_0$ かつ $M_1$（反例は非可算必須）。
- `[L-0027]`：**形式検証済み**。$M_1$ 空間 $X$ の部分空間 $F$ で全基元 $B$ が境界保存 $\overline{B}^X \cap F \subseteq \overline{B \cap F}^F$ を満たせば $F$ は $M_1$（開・稠密部分空間は常に $M_1$）。
- `[L-0029]`：**形式検証済み**。$T_1$ 空間が $\sigma$-クッション対開基を持てば $M_3$。
- `[L-0035]`：**形式検証済み**。任意の $M_3$ 空間は $\sigma$-離散閉ネットワークを持つ。
- `[L-0105]`：**形式検証済み**。閉集合 $M$ の $\sigma$-CP（resp. $1$-CP）閉近傍基の存在と、$X \setminus M$ 上の推移的開近傍割当列 $\{W_n\}$（resp. 単一割当 $W$）の存在は同値。
- `[L-0107]`：**形式検証済み**。$M_2$ 空間は閉 $\sigma$-CP 準基を持ち、任意部分空間も $M_2$。
- 基礎（いずれも**形式検証済み**）：`[L-0002]`（$M_3 \Rightarrow T_3$）、`[L-0005]`（$M_3$ の部分空間遺伝）、`[L-0006]`（$M_1 \Rightarrow M_3$）、`[L-0007]`（閉層化 $G$）、`[L-0013]`（$M_3 \Rightarrow$ 完全正規・単調正規）、`[L-0053]`（正則閉・境界条件）、`[L-0054]`（第一可算 $T_3$ 点は CP 開近傍基を持つ）。

### 非形式検証済み（形式未着手）
- `[L-0146]`：**非形式検証済み**。任意の $M_3$ 空間は $M_2$ 空間（閉 $\sigma$-CP 準基と減少推移的開近傍割当列を持つ）。
- `[L-0151]`：**非形式検証済み**。(1) $E_{\neg\mathrm{CP}} = \emptyset$ な $M_3 \Rightarrow M_1$（対偶：非 $M_1 \Rightarrow E_{\neg\mathrm{CP}} \neq \emptyset$）；(2) 第一可算 $M_3 \Rightarrow M_1$；(3) 高々可算閉集合 $E$ 外が $C_{\mathrm{CP}}$ で $E$ 上全点が $\sigma$-CP 開近傍基を持てば $M_1$。
- `[L-0157]`(2b)：**非形式検証済み**。反例空間は非コンパクト・非可算・非第一可算で $E_{\neg\mathrm{CP}} \neq \emptyset$、孤立点補空間を持つ $M_1$ の非コンパクト疎閉部分空間へ埋め込まれ、任意 $\sigma$-離散閉ネットワークに $\sigma$-CP 開外開基を持たない疎閉境界を持つ。
- `[L-0173]`：**非形式検証済み**。孤立点なし非空可算 $0$ 次元可分距離空間 $X$（$\mathbb{Q}, Q_0, Q_1$ 等）上の $C_k(X, \{0, 1\}), C_k(X, \mathbb{R})$ は非 $M_3$・非 $M_1$。
- `[L-0174]`：**非形式検証済み**。$M_0$ 空間 $A$ と第一可算 $M_3$ 空間 $B$ の積 $Z = A \times B$ の任意部分空間は $C_{\mathrm{CP}} = Z$ であり、任意閉縮約商 $Z/M$ の任意部分空間も $M_1$。一般に $|E_{\neg\mathrm{CP}}| \le 1$ なら $M_1$。
- `[L-0181]`：**非形式検証済み**。非 $M_1$ な $M_3$ 空間では $C_0 := R(X) \subseteq \operatorname{cl}_X(E_{\neg\mathrm{CP}})$ が非空閉集合であり、任意 $\sigma$-局所有限閉ネットワーク $\mathcal{N}$ に対し、各 $C_{k+1} \subseteq V \cap \partial H$ が非空疎閉かつ任意非空相対開 $V' \subseteq C_{k+1}$ で $\neg I(V')$ となる入れ子列 $C_0 \supseteq C_1 \supseteq \cdots$ が存在する。
- `[L-0184]`：**非形式検証済み**。$K_H \subseteq E_{\neg\mathrm{CP}} \subseteq \operatorname{cl}_X(K_H)$（ゆえに $\operatorname{cl}_X(E_{\neg\mathrm{CP}}) = \operatorname{cl}_X(K_H)$）；任意閉集合 $F$ と $p \in K_H \cap F$ について $p \in \operatorname{cl}_X(F \setminus \{p\}) \Rightarrow p \in \operatorname{cl}_X((K_H \cap F) \setminus \{p\})$；$K_H$ は孤立点なし；$A_H$ は列閉。
- `[L-0185]`：**非形式検証済み**。(1) 逐次空間かつ $A_H$ 稠密 $\Rightarrow M_1$；(2) $E_{\neg\mathrm{CP}}$ または $K_H$ が散在 $\Rightarrow M_1$；(3) 非 $M_1 \Rightarrow K_H$ は非空・無孤立点・無限、$E_{\neg\mathrm{CP}}$ 無限、正則閉 $\sigma$-CP 準基なし。
- ※注：`[L-0161]` は Heath–Junnila (1981) の見出し番号等が原文未照合（`Q-0018`）であり、未確認文献に依存しないこと。

## 関係する行き止まり（使用禁止・既排除構成族）
- **非 $M_3$ への崩壊**:
  - `[X-0050]`：収束列 $S$ を無限個の成分に含む箱積・箱位相 $\Sigma$-積は非 $F_\sigma$ 開集合を持ち `[L-0013]` に反し $\neg M_3$。
  - `[X-0051]`：非可算 Tychonoff 積の $\sigma$-積を含む部分空間は $\{0\}$ が非 $G_\delta$ で $\neg M_3$。
  - `[X-0053]`：$C_k(2^\omega, B), C_k(\mathbb{P}, B)$ は Baire の範疇定理と区分定数連続写像列により $\sigma$-クッション対開基に矛盾し $\neg M_3$。
  - `[X-0054]`（および `[X-0009]`, `[X-0018]`）：非可算正規 $T_1$ 全点 $G_\delta$ 空間上の $C_p(X, \mathbb{R})$、および有界 CB 階数イデアル $C_{\mathcal{K}^{(<n)}}$ は $\Delta$-システム補題・対角線木構成により $\neg M_3$。
  - `[X-0046]`：蝶ネクタイ空間のコンパクト超空間 $\mathcal{K}(B)$ は $\sigma$-クッション対開基を持たず $\neg M_3$。
  - `[L-0173]`：$C_k(\mathbb{Q}, \{0, 1\}), C_k(\mathbb{Q}, \mathbb{R})$ 等は条件 `(*)` 不成立により $\neg M_3$。
- **$M_1$ への崩壊（反例不在）**:
  - `[X-0052]`：基点に $1$-CP 開近傍基を持つ $M_1$ 空間の有限台箱位相 $\sigma$-積 $\sigma^{\mathrm{box}}_I(Y, 0)$ は常に $M_1$。
  - `[X-0056]`, `[X-0068]`：蝶ネクタイ空間 $B$ の部分空間・閉商 $B/A$、および $(B \times [0, 1])/M, (B \times B)/M$ とその閉部分空間は、点ごとの許容半径と繊維推移割当により常に $M_1$。
  - `[X-0069]`（および `[X-0039]`, `[X-0044]`, `[X-0045]`）：距離接着空間 $X \cup_f Y$、$(X \cup_f Y) \times [0, 1]$、$M_0 \times$ 第 2 可算 $T_3$、それらの閉商・閉部分空間、距離空間列の可算帰納極限・CW 複体・有限超空間 $\operatorname{Fin}(X)$、および $M_0 \cup_f M_1$, $(\varinjlim X_k) \cup_f M_1$, $(Z \times [0, 1]) \cup_g M_1$, $B \cup_f M_1$ はすべて常に $M_1$。
  - `[X-0070]`：局所コンパクト $M_3$ とその完全像（距離化可能）、$k_\omega$ な $M_3$ とその閉連続像（帰納極限同型）は常に $M_1$。
  - `[L-0174]`：$M_0 \times$ 第一可算 $M_3$ の閉縮約商とその任意部分空間は常に $M_1$。
  - `[X-0021]`, `[X-0022]`, `[X-0032]`, `[X-0033]`：$C_k(\mathbb{P}, \{0, 1\})$, $C_{\mathcal{I}_{\mathrm{ctbl}}}(\mathbb{P}, \{0, 1\})$, $C_{\mathcal{I}_{\mathrm{ctbl}}}(2^\omega, 2^\omega)$, 閉部分空間 $F_S, F_{\mathrm{prod}}$ は $M_0$ または直接構成により常に $M_1$。
- **構造制約による排除**:
  - `[X-0075]`：$E_{\neg\mathrm{CP}}$ または $K_H$ が有限・閉離散・散在な非 $M_1$ 空間は存在しない（`[L-0184]`(1)(3) より $K_H = \emptyset \Rightarrow M_1$）。
  - `[X-0076]`：逐次空間かつ $A_H$ 稠密（とくに第一可算点稠密）な非 $M_1$ 空間は存在しない（`[L-0184]`(4) の $A_H$ 列閉性から $A_H = X \Rightarrow M_1$）。
- **非 $M_1$ 証明手法の失敗**:
  - `[X-0034]`, `[X-0035]`, `[X-0037]`, `[X-0038]`, `[X-0041]`, `[X-0042]`：$C_{\mathcal{K}}(X, \mathbb{R})$ で有限交叉開球や $L^q(\mu)$ 球のみの $\sigma$-CP 近傍基は否定できたが、一般の入れ子開近傍や非凸開近傍が実際に CP 族となる障壁（Barrier 1/2）により、単一点 $\mathbf{0}$ での一般 $\sigma$-CP 近傍基の否定は頓挫した。

## これまでの試行（失敗重視）
1. **関数空間 $C_{\mathcal{K}}(\mathbb{P}, \mathbb{R})$ の単一点非 CP 化の頓挫（R01〜R09）**：値域が $\{0, 1\}$ の空間はすべて $M_0$ に崩壊し（`[X-0032]`）、実数値 $C_{\mathcal{K}}(X, \mathbb{R})$ では特定の基本近傍形しか排除できず、Barrier 1/2（`[X-0034]`, `[X-0035]`, `[X-0037]`）が示すように一般の開近傍を扱う決定打を欠いた。
2. **幾何・商・接着・超空間構成の網羅的崩壊（R08〜R13）**：蝶ネクタイ空間 $B$・距離接着・帰納極限・$k_\omega$・$M_0 \times$ 第一可算 $M_3$ の閉縮約商はすべて $M_1$ へ崩壊し、逆に箱積・非可算積・$C_p$・$C_k(\mathbb{Q}, \{0, 1\})$・$\mathcal{K}(B)$ は $M_3$ 性自体を失った。
3. **R14-P3 の停滞原因（具体例不在と重複）**：R14 の P3 は具体空間を 1 つも構成せず、P4 と重複する一般抽象補題（`[L-0182]`〜`[L-0185]`）の導出に費やしたため、反例方向が停滞 1/3 となった。また R14 の盲目検証不採択 2 件はいずれも空空間・$\{\emptyset\}$ 族の端点誤記が原因だった。

## まだ答えの出ていない小さな問い
- 既排除族（`[X-0050]`〜`[X-0070]`, `[L-0174]`, `[X-0075]`, `[X-0076]`）の外にある具体的な $M_3$ 空間で、非逐次かつ $K_H$ が無孤立点・無限（とくに $A_H$ 内の点列が $K_H$ の点に収束しない）となるものは実際に構成できるか？
- 非 $M_0$ かつ非第一可算な具体的 $M_1$ 空間の閉部分空間・非既約完全像・非コンパクト閉商、または $C_k(\mathbb{P}, \mathbb{R})$ の非 $M_0$ 閉部分空間・中間位相において、$K_H \neq \emptyset$（または正則閉 $\sigma$-CP 準基の非存在・入れ子疎閉障害列 `[L-0181]`）を判定できるか？

## 参照ファイル
- `problem/PROBLEM.md`、`problem/SPEC.md`
- `ledger/ledger.jsonl`（特に `L-0127`, `L-0146`, `L-0151`, `L-0157`, `L-0173`, `L-0174`, `L-0181`, `L-0184`, `L-0185`）
- `ledger/dead_ends.jsonl`（特に `X-0034`〜`X-0076`）
- `rounds/R14/cross.json`、`rounds/R14/advisor.json`、`record/attempts.jsonl`
- `literature/SURVEY.md`、`literature/requests/Q-0018.md`
