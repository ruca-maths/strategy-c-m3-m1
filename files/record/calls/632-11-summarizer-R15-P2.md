# ブリーフィング R15-P2

## 目標

**攻撃方向 ID: DIR-B1（停滞 0/3・主攻撃）**

任意の $M_3$ 空間 $(X, \tau)$（`Proj.IsM3`）と `[L-0035]` の $\sigma$-離散閉ネットワーク $\mathcal{N}$ について、追加仮定なしに次のいずれかを示し、`[L-0180]`(2) により `Proj.IsM1(X)` を結論すること：
1. $R(X) = \emptyset$、または
2. すべての $H \in \mathcal{N}$ に対して、$R(X) \cap \partial H$ が $H$ に含まれる $o_\sigma$ 部分集合列 $\{D_s(H)\}_{s \in \mathbb{N}}$ の和で覆われること。

無条件解決に至らない場合（冒頭で**部分結果**と明記すること）は、$F = \mathrm{cl}_X(F \cap A_H)$ 型閉 CP 族の正則閉 CP 外近似（3 端点を厳密処理したもの）と `[L-0180]`・`[L-0181]`・`[L-0184]` 等を結合し、$R(X) \cap \partial H$ 上の入れ子疎閉障害列 $C_0 \supseteq C_1 \supseteq \dots$ を排除・縮小する新たな一般十分条件または還元定理を ZFC で確立すること。

### 共通記号表（厳守）
任意の $M_3$ 空間 $(X, \tau)$ に対して以下の記号を固定し、別対象への流用を禁じる：
- $A_H := \{a \in X : \text{単一 CP 開族 } \mathcal{W}(a) \subseteq \tau \text{ が存在し、}\forall W \in \mathcal{W}(a),\, a \in \mathrm{cl}_X(W) \land \forall O \in \tau,\, (a \in O \Rightarrow \exists W \in \mathcal{W}(a),\, W \subseteq O)\}$
- $K_H := X \setminus A_H$
- $C_{CP} := \{a \in X : a \text{ は } X \text{ において単一 CP 開近傍基を持つ}\}$
- $E_{\neg CP} := X \setminus C_{CP}$
- $I(A) :=$「$X$ の $\sigma$-CP 開族 $\mathcal{B} = \bigcup_{n \in \mathbb{N}} \mathcal{B}_n \subseteq \tau$ が存在し、$\forall x \in A,\, \forall U \in \tau,\, (x \in U \Rightarrow \exists B \in \mathcal{B},\, x \in B \subseteq U)$」、および残余核 $R(X) := X \setminus \bigcup \{W \in \tau : I(W)\}$（一般の部分集合 $A$ に対する $R(A)$ も `[L-0179]` に従う）
- $E_{\mathrm{int}}(\mathcal{C}) := \{p \in X : p \in \mathrm{cl}_X(\bigcup \{\mathrm{int}_X(Q) : Q \in \mathcal{C},\, p \in Q \setminus \mathrm{cl}_X(\mathrm{int}_X(Q))\})\}$（閉 CP 族 $\mathcal{C}$ の内部 CP 破綻点集合）

### 使用禁止仮定と必須点検
- **使用禁止仮定**：`[X-0074]`（孤立点列仮定）、`[X-0075]`（$E_{\neg CP}$・$K_H$ の有限・閉離散・散在仮定）、`[X-0076]`（逐次空間かつ $A_H$ 稠密仮定）。
- **3 端点チェック**：空空間・空族の端点は $\mathcal{F} = \emptyset$、$X = \emptyset \land \mathcal{F} = \{\emptyset\}$、$X \neq \emptyset \land \mathcal{F} = \emptyset$ の 3 ケースを区別して検証し、結論の各属性（開性・閉性・正則閉性など）も 1 行ずつ明示すること。
- **仮定型照合と独立性**：引用補題の仮定型（単一 CP 族 vs $\sigma$-CP 族など）を適用箇所で 1 対 1 照合すること。各内部補題 `D-Lk` は他補題の証明内部の構成に依存せず、主張文のみから独立に使える形で記述すること。

## 使える結果（状態つき）

### 形式検証済み
- `[L-0002]`（形式検証済み）：$M_3 \Rightarrow T_3$。
- `[L-0004]`, `[L-0005]`（形式検証済み）：部分空間の閉包公式・開拡張、および $M_3$ 性の任意部分空間への遺伝性。
- `[L-0007]`（形式検証済み）：$M_3$ 空間の閉層化写像 $G(F, n)$（開性・減少性、包含単調性、$F = \bigcap_n G(F, n) = \bigcap_n \overline{G(F, n)}$、および閉集合 $F$ と $x \notin F$ に対する $x \notin \overline{\bigcup_{y \in F} G(\{y\}, n)}$）。
- `[L-0013]`（形式検証済み）：$M_3$ 空間の完全正規性・単調正規性。
- `[L-0026]`（形式検証済み）：CP 性の保存則（(a) 局所有限貼合せ、(b) $G(F, n)$ による境界制御階層貼合せ、(c) 直積）。
- `[L-0035]`（形式検証済み）：任意の $M_3$ 空間は $\sigma$-離散閉ネットワーク $\mathcal{N} = \bigcup_{r \in \mathbb{N}} \mathcal{N}_r$ を持つ。
- `[L-0053]`（形式検証済み）：(a) 正則閉 CP 族の内部族は CP 開族；(b) 閉集合 $H$ の疎閉境界 $\partial H = H \setminus \mathrm{int}_X(H)$ が $o_1$（resp. $o_\sigma$）を持てば $H$ も持つ。
- `[L-0054]`（形式検証済み）：第一可算空間の全点は CP 開近傍基を持つ。

### 非形式検証済み（形式未着手）
- `[L-0024]`, `[L-0025]`（非形式検証済み）：$M_3$ 空間の集団正規性（離散閉族の離散開拡大）、パラコンパクト性・局所有限開拡大。
- `[L-0073]`（非形式検証済み）：$M_3$ 空間の**単一**閉 CP 族 $\mathcal{B}$ に対し、$\sigma$-閉離散稠密集合 $D = \bigcup D_n$ で全 $B \in \mathcal{B}$ につき $\mathrm{cl}_X(B \cap D) = B$ を満たすものが存在（$\sigma$-CP 族への一括適用は不可）。
- `[L-0139]`（非形式検証済み）：(1)(a) 余コンパクト一様分離による $\sigma$-CP 閉近傍基；(1)(b) $M_1 \Leftrightarrow$ 正則閉 $\sigma$-CP 準基 $\Leftrightarrow$ 閉 $\sigma$-CP 準基 $\bigcup \mathcal{Q}_n$ の各層に開 CP 族 $\mathcal{O}_n$（$Q \subseteq O \Rightarrow \exists U \in \mathcal{O}_n,\, \mathrm{int}(Q) \subseteq U \subseteq O$）。
- `[L-0146]`（非形式検証済み）：任意の $M_3$ 空間は $M_2$ 空間（閉 $\sigma$-CP 準基と減少推移的開近傍割当列を持つ）。
- `[L-0151]`, `[L-0152]`（非形式検証済み）：全点 CP 開近傍基 $M_3 \Rightarrow M_1$、第一可算 $M_3 \Rightarrow M_1$、$\sigma$-CP 閉近傍基の $1$-CP 昇格、コンパクト集合の $1$-CP 閉近傍基。
- `[L-0155]`, `[L-0164]`, `[L-0166]`（非形式検証済み）：$E_{\neg CP}$ 閉離条件・局所可算コンパクト許容・疎境界密度許容による疎閉境界の $o_\sigma$/$o_1$ 変換、および閉集合 $E \supseteq E_{\neg CP}$ 外の閉 CP 族の局所開 CP 近似（`[L-0166]`）。
- `[L-0176]`（非形式検証済み）：閉集合の成分分解 $C \cup \bigcup_n A_n$ での $o_\sigma$/$o_1$ 保存、および $K = M \cap \mathrm{cl}_X(E_{\neg CP})$ に対する $M \setminus G(K, k)$ の $c_\sigma$ 条件による疎閉 $M$ の $o_\sigma$ 化。
- `[L-0178]`（非形式検証済み）：$I(A)$ の部分集合遺伝・可算和・局所有限和・相対開被覆による局所化。
- `[L-0179]`（非形式検証済み）：$I(X \setminus \mathrm{cl}_X(E_{\neg CP}))$、残余核 $R(A)$ の存在と $I(A) \Leftrightarrow R(A) = \emptyset$、$R(X)$ は閉かつ $R(X) \subseteq \mathrm{cl}_X(E_{\neg CP})$。
- `[L-0180]`（非形式検証済み）：(1) 各 $H \in \mathcal{N}$ で $(A \cap \partial H) \setminus E(H)$（$I(E(H))$）が $H$ 内の $o_\sigma \lor I$ 部分集合の $\sigma$-局所有限族で覆われれば $I(A)$；(2) 全 $H \in \mathcal{N}$ で $R(X) \cap \partial H$ が $H$ 内の $o_\sigma$ 集合列 $\{D_s(H)\}_{s \in \mathbb{N}}$ で覆われれば `Proj.IsM1(X)`。
- `[L-0181]`（非形式検証済み）：非 $M_1$ な $M_3$ 空間では $C_0 := R(X) \neq \emptyset$（任意の非空相対開 $V \subseteq C_0$ で $\neg I(V)$）；さらに任意の非空相対開 $V \subseteq C$ に対し、ある $H \in \mathcal{N}$ と非空疎閉集合 $C_1 \subseteq V \cap \partial H$ で同様の性質を満たすものが存在（入れ子列 $C_0 \supseteq C_1 \supseteq \dots$）。
- `[L-0182]`〜`[L-0185]`（非形式検証済み）：各点の単一 CP 閉近傍基（`[L-0182]`）；閉 $K$ で $K \setminus \{p\} \subseteq A_H \land p \in \mathrm{cl}_X(K \setminus \{p\}) \Rightarrow p \in A_H$（$p \in \mathrm{int}_X(K) \Rightarrow p \in C_{CP}$）（`[L-0183]`）；$K_H \subseteq E_{\neg CP} \subseteq \mathrm{cl}_X(K_H)$（ゆえに $\mathrm{cl}_X(E_{\neg CP}) = \mathrm{cl}_X(K_H)$・$\mathrm{int}_X(A_H) = \mathrm{int}_X(C_{CP})$）、任意閉集合内での $K_H$ の自己集積性、$A_H$ の列閉性（`[L-0184]`）；逐次＋$A_H$ 稠密および $E_{\neg CP}$ 散在での $M_1$ 性（`[L-0185]`）。

### 使用不可（未採択・参考のみ）
- `C-R14-08`（R14-P3/D-L2、**未採択・使用不可**）：$F = \mathrm{cl}_X(F \cap A_H)$ を満たす閉 CP 族 $\mathcal{F}$ の正則閉 CP 外近似。核心証明は正当だがステップ 1 の $X = \emptyset \land \mathcal{F} = \{\emptyset\}$ 端点誤記により不採択。前提として引用不可であり、使う場合は 3 端点を厳密化した上で自己完結に証明する必要がある。

## 関係する行き止まり

- `[X-0074]`（使用禁止仮定）：閉 CP 族 $\mathcal{C}$ の破綻点 $E_{\mathrm{int}}(\mathcal{C})$ への収束孤立点列の存在仮定。反例は $X = \mathbb{R}$ 上の $\{\{0\} \cup [1/(k+1), 1/k]\}$（$E_{\mathrm{int}}(\mathcal{C}) = \{0\}$ だが孤立点なし）。さらに `[L-0184]`(4) より孤立点（$\subseteq A_H$）列の極限は $A_H$ に属するため、本質的障害核 $K_H$ に到達できない。
- `[X-0075]`（使用禁止仮定）：$E_{\neg CP}$・$K_H$ が有限・閉離散・散在である非 $M_1$ な $M_3$ 空間の存在（否定証明済み）。`[L-0184]`(1)(3) より $K_H$ は孤立点を持たないため、散在なら $K_H = E_{\neg CP} = \emptyset$ となり自動的に $M_1$ 化する。
- `[X-0076]`（使用禁止仮定）：逐次空間かつ $A_H$（特に第一可算点集合）が稠密な非 $M_1$ な $M_3$ 空間の存在（否定証明済み）。`[L-0184]`(4) の $A_H$ 列閉性により $A_H = X$ となり自動的に $M_1$ 化する。
- `[X-0003]`, `[X-0026]`：閉 CP 族の内部族・正則閉包族は一般に CP でなく、点の CP 開近傍基の開集合への単純制限も CP を保たない。

## これまでの試行（視点に沿って：部分成功重視）

1. **境界外開基ギャップの大幅縮小（R12〜R14）**：
   - R12〜R13（`[L-0155]`, `[L-0164]`, `[L-0176]`）までは、境界 $\partial H$ 全体や外側閉片 $M \setminus G(K, k)$ の $c_\sigma$ 条件を制御する必要があった。
   - R14-P2（`[L-0178]`〜`[L-0181]`）は局所化述語 $I(A)$ と残余核 $R(X)$ を導入し、外側 $c_\sigma$ 条件を完全に除去して、十分条件を「各 $H \in \mathcal{N}$ で $R(X) \cap \partial H$ が $H$ 内の $o_\sigma$ 集合列で覆われること」（`[L-0180]`(2)）まで絞り込んだ。
   - **目標に足りない部分**：$R(X) \neq \emptyset$ のとき $R(X) \cap \partial H$ 上の疎閉障害列 $C_0 \supseteq C_1 \supseteq \dots$（`[L-0181]`）から矛盾を導くか、$R(X) \cap \partial H$ へ $o_\sigma$ 集合列を無条件に供給する機構が未確立。

2. **点障害核 $K_H$ の確定と残余核 $R(X)$ との合流（R14）**：
   - R14-P3・P4（`[L-0182]`〜`[L-0185]`）により、点障害は $E_{\neg CP}$ からより精密な核 $K_H = X \setminus A_H$ へ還元された。
   - `rounds/R14/cross.json`（結合機会 1）で確認された通り、`[L-0184]`(1)（$\mathrm{cl}_X(E_{\neg CP}) = \mathrm{cl}_X(K_H)$）と `[L-0179]` を合わせると、(i) 点別結果 $\mathrm{int}_X(A_H) \subseteq C_{CP}$ が開集合全体での同時細分 $I(\mathrm{int}_X(A_H))$ に強化され、(ii) 残余核の評価が $R(X) \subseteq \mathrm{cl}_X(K_H)$ へ精密化される。
   - **目標に足りない部分**：$K_H$ が非空・孤立点なし（非散在）かつ $A_H$ が非稠密（あるいは $X$ が非逐次）な場合に、$K_H = \emptyset$ や $R(X) = \emptyset$ を強制できていない。

3. **正則閉 CP 外近似による $o_\sigma$ 供給の萌芽（R14 結合機会 3）**：
   - 未採択 `C-R14-08` は $F = \mathrm{cl}_X(F \cap A_H)$ 型閉 CP 族に対する正則閉 CP 外近似を与えており（3 端点修正で成立見込み）、`[L-0053]`(a) と合わせると、各元 $B$ が $B = \mathrm{cl}_X(B \cap A_H)$ を満たす閉近傍基を持つ閉集合 $D \subseteq \partial H$ に対して $o_1(D)$ / $o_\sigma(D)$ を供給できる可能性が指摘されている。
   - **目標に足りない部分**：$B = \mathrm{cl}_X(B \cap A_H)$ 条件は $A_H$ の局所稠密性に依存するため、$\mathrm{int}_X(\mathrm{cl}_X(K_H)) \neq \emptyset$ のように $K_H$ が局所的に稠密で $A_H$ が届かない領域での $o_\sigma$ 供給・障害排除が未解決。

## まだ答えの出ていない小さな問い

1. $R(X) \subseteq \mathrm{cl}_X(K_H)$ と $I(\mathrm{int}_X(A_H))$ を組み合わせたとき、`[L-0181]` の入れ子疎閉障害列 $C_0 \supseteq C_1 \supseteq \dots$（$C_{k+1} \subseteq C_k \cap \partial H_k$）と $K_H \cap C_k$ の自己集積性（`[L-0184]`(2)）から、どのような新しい構造制約や縮小が得られるか？
2. 3 端点厳密版の正則閉 CP 外近似（$F = \mathrm{cl}_X(F \cap A_H)$ 型）を用いたとき、$R(X) \cap \partial H$ のうち $\mathrm{cl}_X(A_H)$ に属する部分はどこまで $o_\sigma$ 集合列で覆えるか？また残る $R(X) \setminus \mathrm{cl}_X(A_H) \subseteq \mathrm{int}_X(K_H)$（あるいは $\mathrm{int}_X(\mathrm{cl}_X(K_H))$）上の障害はどう振る舞うか？
3. 任意の $M_3$ 空間において $R(X) \cap \mathrm{int}_X(\mathrm{cl}_X(K_H)) = \emptyset$ あるいは $K_H$ の疎性（$A_H$ の稠密性）に相当する構造が成り立つか、それとも別種の還元が必要か？

## 参照ファイル

- `c:/strategy-c/m3-m1/problem/PROBLEM.md`
- `c:/strategy-c/m3-m1/ledger/ledger.jsonl`（関連ID: `L-0035`, `L-0139`, `L-0146`, `L-0155`, `L-0164`, `L-0176`, `L-0178`〜`L-0185`）
- `c:/strategy-c/m3-m1/ledger/proofs/L-0178.md`, `L-0179.md`, `L-0180.md`, `L-0181.md`, `L-0183.md`, `L-0184.md`
- `c:/strategy-c/m3-m1/rounds/R14/cross.json`（結合機会 1・3）
- `c:/strategy-c/m3-m1/rounds/R14/verdicts/C-R14-08.json`（3 端点指摘詳細）
- `c:/strategy-c/m3-m1/ledger/dead_ends.jsonl`（特に `X-0074`〜`X-0076`）
