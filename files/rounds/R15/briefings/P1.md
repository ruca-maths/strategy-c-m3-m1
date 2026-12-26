# ブリーフィング R15-P1

## 目標

- **枠・攻撃方向**: R15-P1 / 主攻撃 / `DIR-A1`（閉遺伝・孤立点拡大系：停滞 1/3 → 転換）。
- **主目標**: 任意の $M_3$ 空間 $(X, \tau)$ に対し、`[L-0171]` の孤立点補空間拡大 $Z$（切断 $F \cong X$）または $X$ の閉 $\sigma$-CP 準基層 $\mathcal{C}$ において、**孤立点列仮定を一切用いずに**内部 CP 破綻点集合 $E_{\mathrm{int}}(\mathcal{C})$（とくに障害核との交わり $E_{\mathrm{int}}(\mathcal{C}) \cap K_H$）を解消し、すべての基元 $B$ で境界保存条件 $F \cap \operatorname{cl}_Z(B) \subseteq \operatorname{cl}_F(B \cap F)$ を満たす $\sigma$-CP 開基（同値に $X$ の正則閉 $\sigma$-CP 準基）が存在することを示し、主定理 `Proj.IsM3(X) ⇒ Proj.IsM1(X)` を ZFC で肯定解決すること。
- **無条件解決に至らない場合**: 冒頭で部分結果と明記した上で、(1) $E_{\mathrm{int}}(\mathcal{C}) \cap A_H$ 部分の除去（孤立点列なしの一般化）を確立し、(2) $E_{\mathrm{int}}(\mathcal{C}) \cap K_H$ が満たすべき新たな必要障害構造（`[X-0071]`〜`[X-0074]` と排他）を ZFC で確定すること。
- **使用禁止仮定**: `[X-0071]`（単一層全項保持の可算 CP 分割）、`[X-0072]`（飽和核全体の $\sigma$-CP 性）、`[X-0073]`（座標表示のみによる核一致）、`[X-0074]`（破綻点へ収束する孤立点列の存在仮定）。

### 共通記号表（厳守）
枠間の記号衝突を防ぐため、以下を固定する（$(X, \tau)$ は $M_3$ 空間）：
- $A_H := \{a \in X : \text{単一 CP 開族 } \mathcal{W}(a) \subseteq \tau \text{ が存在し } \forall W \in \mathcal{W}(a),\, a \in \operatorname{cl}_X(W) \land \forall O \in \tau,\, (a \in O \Rightarrow \exists W \in \mathcal{W}(a),\, W \subseteq O)\}$
- $K_H := X \setminus A_H$
- $C_{\mathrm{CP}} := \{a \in X : a \text{ は } X \text{ で単一 CP 開近傍基を持つ}\}$
- $E_{\neg\mathrm{CP}} := X \setminus C_{\mathrm{CP}}$
- $R(X) := X \setminus \bigcup\{W \in \tau : I(W)\}$（$I(A)$ は `[L-0178]` の「任意の $x \in A$ と $x \in U \in \tau$ に $x \in B \subseteq U$ なる $B \in \mathcal{B}$ を与える $\sigma$-CP 開族 $\mathcal{B} \subseteq \tau$ の存在」）
- $E_{\mathrm{int}}(\mathcal{C}) := \{p \in X : p \in \operatorname{cl}_X(\bigcup\{\operatorname{int}_X(Q) : Q \in \mathcal{C},\, p \in Q \setminus \operatorname{cl}_X(\operatorname{int}_X(Q))\})\}$（閉 CP 族 $\mathcal{C}$ に対して）

### 草稿作成時の必須点検（R14 失敗の再発防止）
1. **3 端点チェック**: 空空間・空族の端点は `ℱ = ∅`、`X = ∅ ∧ ℱ = {∅}`、`X ≠ ∅ ∧ ℱ = ∅` の 3 ケースを区別して確認し（`X = ∅ ⇒ ℱ = ∅` と誤記しない）、開性・閉性・正則閉性などの結論属性も 1 行ずつ明示する。
2. **引用補題の仮定型照合**: 単一 CP 族用（例：`[L-0073]`）と $\sigma$-CP 族用の違いを適用箇所で 1 対 1 照合する。
3. **内部補題の独立性**: 各 `D-Lk` は他補題の証明内部の手順・分解に依存せず、主張文のみから使える形で記述する。

## 使える結果（状態つき）

### 形式検証済み（非形式検証済み・形式検証済み）
- `[L-0002]`, `[L-0005]`, `[L-0006]`, `[L-0007]`, `[L-0013]`, `[L-0026]`, `[L-0035]`: $M_3$ の $T_3$ 性・遺伝性・$M_1 \Rightarrow M_3$・閉層化 $G(F, n)$・単調正規性・CP 局所有限貼合せ・$\sigma$-離散閉網。
- `[L-0027]`: $M_1$ 空間 $(Z, \tau_Z)$ の $\sigma$-CP 開基 $\mathcal{B}$ が全元で境界保存条件 $\operatorname{cl}_Z(B) \cap F \subseteq \operatorname{cl}_F(B \cap F)$ を満たせば $(F, \tau_F)$ も $M_1$。
- `[L-0127]`: $M_2 \Rightarrow M_3$、および $T_3$ 空間で $M_1 \Leftrightarrow$ 正則閉集合からなる $\sigma$-CP 準基の存在。

### 非形式検証済み（非形式検証済み・形式未着手）
- `[L-0024]`: $M_3$ の集団正規性（離散閉族の離散開拡大）。
- `[L-0073]`: $M_3$ の**単一**閉 CP 族 $\mathcal{B}$ に対する同時稠密 $\sigma$-閉離散集合 $D$（**$\sigma$-CP 族への一括適用は不可**；各層適用＋可算和が必要。$\sigma$-CP 族用には `[L-0170]` がある）。
- `[L-0146]`: 任意の $M_3$ 空間は $M_2$ 空間であり、閉 $\sigma$-CP 準基 $\mathcal{Q} = \bigcup_{n \in \mathbb{N}} \mathcal{Q}_n$ を持つ。
- `[L-0109]`: $M_2 \Rightarrow M_1 \Leftrightarrow M_1$ 閉部分空間遺伝 $\Leftrightarrow$ 孤立点補空間を持つ疎閉部分空間遺伝。
- `[L-0126]`: $M_2$ 空間 $Z$ と補空間 $Z \setminus F$ が孤立点のみからなる閉部分空間 $F$ について、$F$ が $M_1 \Leftrightarrow Z$ が全元境界保存な $\sigma$-CP 開基を持つ。
- `[L-0170]`: $\sigma$-離散閉網を持つ $T_1$ 空間の閉 $\sigma$-CP 族 $\bigcup \mathcal{Q}_n$ に対し、全 $Q$ で $\operatorname{cl}(D \cap Q) = Q$ となる $\sigma$-閉離散 $D$ が存在。
- `[L-0171]`: $T_3$ 空間の閉 $\sigma$-CP 準基 $\mathcal{Q}$ と同時稠密 $\sigma$-閉離散 $D$ から構成する孤立点拡大 $Z = (X \times \{\star\}) \cup (D \times \mathbb{N})$ は $M_1$、切断 $F = s(X) \cong X$ は疎閉、射影 $r : Z \to X$ は完全全射（繊維は単点または収束列型・境界高々 1 点）。主定理は全元境界保存な $\sigma$-CP 開基の存在（同値にこの型の完全像 $M_1$ 保存）と同値。
- `[L-0168]`: $M_1$ 空間 $Z$ の閉部分空間 $F$ と $\sigma$-CP 開基 $\mathcal{B} = \bigcup \mathcal{B}_n$ に対する $K_B = F \cap \operatorname{cl}_Z B$, $V_B = \operatorname{int}_F K_B$, $R_B = \operatorname{cl}_F V_B$ と破綻点集合 $E_n$ の特徴付け：各層 CP $\Leftrightarrow E_n = \emptyset$、$F$ 非 $M_1 \Rightarrow E = \operatorname{cl}_F \bigcup E_n \neq \emptyset$。
- `[L-0177]`: 閉離散被覆＋各破綻点への収束孤立点列仮定下での開族 $A(Q, U)$ の CP / $\sigma$-CP 構成（孤立点列仮定つきのため $K_H$ には適用不可）。
- `[L-0178]`, `[L-0179]`, `[L-0181]`: 述語 $I(A)$ の保存則、残余核 $R(X) \subseteq \operatorname{cl}_X(E_{\neg\mathrm{CP}})$、非 $M_1$ なら $R(X) \neq \emptyset$ かつ入れ子疎閉障害列が存在。
- `[L-0182]`: $M_3$ の各点 $p$ は単一 CP 閉近傍基を持つ。
- `[L-0183]`: 閉集合 $K$ と点 $p$ が $K \setminus \{p\} \subseteq A_H$ かつ $p \in \operatorname{cl}_X(K \setminus \{p\}) \Rightarrow p \in A_H$；さらに $p \in \operatorname{int}_X(K) \Rightarrow p \in C_{\mathrm{CP}}$。
- `[L-0184]`: (1) $\operatorname{int}_X(A_H) \subseteq C_{\mathrm{CP}} \subseteq A_H$ かつ $K_H \subseteq E_{\neg\mathrm{CP}} \subseteq \operatorname{cl}_X(K_H)$（ゆえに $\operatorname{cl}_X(E_{\neg\mathrm{CP}}) = \operatorname{cl}_X(K_H)$）；(2) 任意閉 $F$ 内で $K_H \cap F$ は $F$-非孤立点において自己集積；(3) $K_H$ は孤立点なし；(4) $A_H$ は列閉。
- `[L-0185]`: $X$ 非 $M_1 \Rightarrow K_H, E_{\neg\mathrm{CP}}$ は無限かつ正則閉 $\sigma$-CP 準基なし。

> **使用不可（台帳未登録・R14 不採択候補）**: `C-R14-01`（R14-P1/D-L1 由来：$\{V_{Q_i} \cup A_i\}$ の CP 性）と `C-R14-08`（R14-P3/D-L2 由来：$F = \operatorname{cl}(F \cap A_H)$ の閉 CP 族の正則閉 CP 外近似）は、ステップ 1 の空空間・$\{\emptyset\}$ 族端点誤記のみにより不採択となった。前提として引用不可であり、必要なら 3 端点を修正して自己完結に証明し直すこと。

## 関係する行き止まり

- **`[X-0071]`（単一層全項保持の可算 CP 分割は偽）**: `[L-0169]` の $Z = Y \times (\mathbb{N} \cup \{\infty\})$ と $A_a$ が反例。$F$ への跡 $P_a$ および $\operatorname{int}_F(F \cap \operatorname{cl}_Z A_a)$ は非可算だが各 CP 部分族は有限となるため、全項を保持した可算 CP 分割は存在しない。
- **`[X-0072]`（完全射影の $\sigma$-CP 開基の飽和核全体の $\sigma$-CP 性は偽）**: `[L-0172]` の $X = [0, 1]$・Cantor 集合 $K$・$Q_t = K \cup [0, t]$ が反例。飽和核全体は開基だが最大元を欠く部分族の上限で CP が破れ、各 CP 層が可算となるため $\sigma$-CP でない。$\{\operatorname{cl}\operatorname{int} Q_t\}$ も $\sigma$-CP でない。
- **`[X-0073]`（座標表示のみによる飽和核一致は偽）**: `[L-0172]` の $Z$ に孤立点 $p$ を直和し $r(p) = 0$ とすると、切断外孤立と繊維同相型（収束列型）を保ったまま核から $0$ が抜ける。
- **`[X-0074]`（破綻点へ収束する孤立点列の存在仮定は偽・到達不能）**: 標準位相の $X = \mathbb{R}$ 上の閉 CP 族 $\mathcal{C} = \{\{0\} \cup [1/(k+1), 1/k] : k \ge 1\}$ では $E_{\mathrm{int}}(\mathcal{C}) = \{0\} \neq \emptyset$ だが孤立点自体が存在しない。さらに `[L-0184]`(4) より孤立点（$C_{\mathrm{CP}} \subseteq A_H$）の列極限は必ず $A_H$ に属するため、孤立点列仮定は本質的障害核 $K_H$ に原理的に到達できない。
- **`[X-0075]`, `[X-0076]`（反例側の既排除領域）**: $E_{\neg\mathrm{CP}}$ が散在空間である非 $M_1$ の $M_3$ 空間、および逐次空間で $A_H$ が稠密な非 $M_1$ の $M_3$ 空間はいずれも存在しない。

## これまでの試行（失敗重視）

1. **R13-P1（跡の全項保持分割の失敗 → `[X-0071]`）**: $M_1$ 空間 $Z$ の $\sigma$-CP 開基層 $\mathcal{B}_n$ を疎閉部分空間 $F$ に制限して全項保持のまま可算 CP 分割する方針は、`[L-0169]` により反証された。内部跡 $V_B = \operatorname{int}_F(F \cap \operatorname{cl}_Z B)$ の CP 破綻は $E_n$ に局在化された（`[L-0168]`）が、$E_n$ を除去する手段がなく主張不一致に終わった。
2. **R13-P2（飽和核・正則閉化の失敗 → `[X-0072]`, `[X-0073]`）**: `[L-0171]` の孤立点拡大 $Z$ と完全全射 $r : Z \to X$ を確立したものの、開基の飽和核全体や $\{\operatorname{cl}\operatorname{int} Q\}$ がそのまま $\sigma$-CP になることは `[L-0172]` で反証され、繊維同相型のみで核一致を保証する試みも破綻した。
3. **R14-P1（孤立点列仮定への逸脱と手続ミス → `[X-0074]`・`C-R14-01` 不採択）**:
   - *致命的失敗*: 各破綻点 $p \in E_{\mathrm{int}}(\mathcal{C})$ に収束する孤立点列の存在と閉離散列被覆（$\exists m,\, P_Q \subseteq C_m$）を追加仮定した。これは孤立点のない空間で $E_{\mathrm{int}}(\mathcal{C}) = \emptyset$ に退化し、`[L-0184]`(4) により $K_H$ へ一切届かず主張不一致となった。
   - *記述・引用上の失敗*: (a) 単一 CP 族用の `[L-0073]` を $\sigma$-CP 族 $\mathcal{Q} = \bigcup \mathcal{Q}_n$ へ直接一括適用した；(b) `D-L3` と目標証明が下位補題の主張ではなく証明内部の手順・群分解に依存していた；(c) 抽出した `C-R14-01`（R14-P1/D-L1）がステップ 1 の `$X = \emptyset \Rightarrow \mathcal{F}' = \emptyset$` の誤記と開性確認 1 行省略で盲目検証不採択となった。
4. **R14 全枠共通の失敗と収斂（`rounds/R14/cross.json`）**: P1〜P4 の全 4 枠が主張不一致に終わり、行き詰まりはすべて「$K_H$ が稠密かつ無孤立点（$R(X) \subseteq \operatorname{cl}_X(K_H)$）」という同一の障害核へ収斂した。また `cross.json` は、R14-P1/D-L1 が要求した条件 $E_{\mathrm{int}}(\mathcal{C}) \cap (Q \setminus \operatorname{cl}\operatorname{int} Q) \subseteq \operatorname{cl}_X(A_Q)$ が「開集合 $A_Q$ が破綻点を含む必要はなく閉包で届けばよい」点で $A_H$ の定義と構造的に一致していることも記録している。

## まだ答えの出ていない小さな問い

1. 閉 CP 族 $\mathcal{C}$ について、$E_{\mathrm{int}}(\mathcal{C}) \cap A_H$ 上の破綻を、孤立点列仮定なしで（また閉離散列被覆の仮定を除去または弱化して）解消できるか？
2. 任意の $M_3$ 空間の閉 $\sigma$-CP 準基 $\mathcal{Q} = \bigcup_n \mathcal{Q}_n$ において、障害核との交わり $E_{\mathrm{int}}(\mathcal{Q}_n) \cap K_H$ はどのような必要構造（`[L-0184]`(2) の自己集積性や `[L-0181]` の $R(X)$ 上の入れ子疎閉障害との関係を含む）を満たすか？
3. `[L-0171]` の孤立点拡大 $Z$ において、標準基元 $B(Q, H)$ の直接補正ではなく、$K_H$ 上の境界保存破綻を回避する新たな $\sigma$-CP 開基が存在するための必要十分条件は何か？

## 参照ファイル

- `problem/PROBLEM.md`, `problem/SPEC.md`
- `ledger/ledger.jsonl`（とくに `L-0024`, `L-0027`, `L-0073`, `L-0109`, `L-0126`, `L-0127`, `L-0146`, `L-0168`, `L-0169`, `L-0170`, `L-0171`, `L-0172`, `L-0177`, `L-0178`, `L-0179`, `L-0181`, `L-0182`, `L-0183`, `L-0184`, `L-0185`）
- `ledger/proofs/L-0168.md`, `ledger/proofs/L-0171.md`, `ledger/proofs/L-0177.md`, `ledger/proofs/L-0183.md`, `ledger/proofs/L-0184.md`
- `ledger/dead_ends.jsonl`（とくに `X-0071`〜`X-0076`）
- `rounds/R14/drafts/P1.md`, `rounds/R14/verdicts/P1.json`, `rounds/R14/cross.json`, `rounds/R14/advisor.json`
