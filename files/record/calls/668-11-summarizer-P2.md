# ブリーフィング R16-P2

## 目標

**DIR-B2（停滞 0/3、クラス (C) 排除）**。以下の共通記号を厳守する（`X = ∅` を許す）：
- $A_H(X) := \{a \in X : \exists\,\text{単一 CP 開族 }\mathcal{W}(a) \subseteq \tau,\ \forall W \in \mathcal{W}(a),\, a \in \mathrm{cl}_X(W) \land \forall O \in \tau\, (a \in O \implies \exists W \in \mathcal{W}(a),\, W \subseteq O)\}$
- $K_H(X) := X \setminus A_H(X)$
- $C_{\mathrm{CP}}(X) := \{a \in X : a \text{ は } X \text{ で単一 CP 開近傍基を持つ}\}$、$E_{\neg\mathrm{CP}}(X) := X \setminus C_{\mathrm{CP}}(X)$
- $I(A)$：$X$ の $\sigma$-CP 開族で $A$ の全点に開近傍基を与えること（`[L-0178]`）；残余核 $R(X) := X \setminus \bigcup \{W \in \tau : I(W)\}$（`[L-0179]`）
- 閉単一 CP 族 $\mathcal{C}$ に対し $E_{\mathrm{int}}(\mathcal{C}) := \{p \in X : p \in \mathrm{cl}_X(\bigcup \{\mathrm{int}_X(Q) : Q \in \mathcal{C},\, p \in Q \setminus \mathrm{cl}_X(\mathrm{int}_X(Q))\})\}$

**主目標（クラス (C) 完全排除）**：`[L-0194]`(3)(II) および `[L-0192]`(3)(ii) が分離したクラス (C) の $M_3$ 空間——すなわち $K_H(X) \neq \emptyset$ が疎（$\mathrm{int}_X(\mathrm{cl}_X(K_H(X))) = \emptyset$）、$V := \mathrm{int}_X(A_H(X)) = X \setminus \mathrm{cl}_X(K_H(X))$ が稠密な開 $M_1$ 部分空間、かつ残余核 $R(X) \subseteq \partial_X(\mathrm{cl}_X(K_H(X))) = \mathrm{cl}_X(K_H(X))$ が空でない疎閉集合となる空間——がすべて `Proj.IsM1(X)` を満たす（そのような非 $M_1$ 空間は存在しない）ことを ZFC で証明せよ（P1 のクラス (A)、P4 のクラス (B) と排他的にクラス (C) に集中）。

**副次目標**：完全排除に至らない場合は、`[L-0193]` や `[L-0198]`・`[L-0199]` の $R(X) \subseteq F^*(\mathcal{Q}) \cap \partial_X(\mathrm{cl}_X(K_H(X)))$ を用い、非逐次・非散在領域のクラス (C) 空間を真に広く包含する新たな `M₁` 十分条件、または $R(X)$ 上の決定的還元定理を ZFC で確立せよ。

**厳守事項（R14 助言）**：3 端点（$\mathcal{F} = \emptyset$、$X = \emptyset \land \mathcal{F} = \{\emptyset\}$、$X \neq \emptyset \land \mathcal{F} = \emptyset$）と結論属性を明記し、単一 CP 族と $\sigma$-CP 族の型照合、主張外依存の禁止を守ること。`[X-0074]`〜`[X-0077]` の仮定は使用禁止。

## 使える結果（状態つき）

### 形式検証済み（基盤として安全に使用可）
- `[L-0002]`（$M_3 \implies T_3$）・`[L-0003]`（層化の単調化）・`[L-0004]`（部分空間の閉包・開性公式）・`[L-0005]`（$M_3$ の部分空間遺伝）・`[L-0007]`（閉層化 $G(F, n)$）・`[L-0013]`（$M_3 \implies$ 正規）
- `[L-0025]`（パラコンパクト性・局所有限精密化）・`[L-0026]`（CP 族の局所・有限和）・`[L-0027]`（閉部分空間の境界保存 $\sigma$-CP 開基）・`[L-0035]`（$\sigma$-離散閉ネットワークの存在）
- `[L-0053]`（正則開・正則閉の CP 対応）・`[L-0054]`（第一可算点の CP 開近傍基）・`[L-0105]`（推移的割当と閉近傍基）・`[L-0107]`（閉 $\sigma$-CP 準基）・`[L-0127]`（$M_2$ の $\sigma$-離散閉網・正則閉 $\sigma$-CP 準基同値）

### 非形式検証済み（クラス (C) 攻撃の主要資産）
- **基盤・局所化**：
  - `[L-0146]`：全 $M_3$ 空間は $M_2$（減少推移的開近傍割当列 $\{V_n\}$ と閉 $\sigma$-CP 準基 $\mathcal{Q} = \bigcup_n \mathcal{Q}_n$ を持つ）
  - `[L-0151]`：全点 $C_{\mathrm{CP}}$ の $M_3$ 空間は $M_1$（対偶：非 $M_1 \implies E_{\neg\mathrm{CP}} \neq \emptyset$）；高々可算閉特異点での $M_1$ 性
  - `[L-0182]` / `[L-0152]`：各点（`[L-0152]` は任意コンパクト集合）は単一 CP 閉近傍基を持つ
  - `[L-0184]`：$\mathrm{int}_X(A_H) \subseteq C_{\mathrm{CP}} \subseteq A_H$（$\mathrm{cl}_X(E_{\neg\mathrm{CP}}) = \mathrm{cl}_X(K_H)$）、$K_H$ 無孤立点性、$A_H$ の列閉性
  - `[L-0188]` / `[L-0189]`：開内部点・開部分空間での $A_H, K_H, C_{\mathrm{CP}}, E_{\neg\mathrm{CP}}, I, R$ の局所不変性
- **構造還元**：
  - `[L-0194]`(3)：$M_3$ 空間の二分法帰着。(0) $K_H = \emptyset \implies M_1$、(I) $U = \mathrm{int}_X(\mathrm{cl}_X(K_H)) \neq \emptyset$ 上で $K_H(U)$ 稠密、(II) $K_H \neq \emptyset$ 疎・$V = X \setminus \mathrm{cl}_X(K_H)$ 稠密開 $M_1$
  - `[L-0192]`(1)(3)：$I_X(\mathrm{int}_X(A_H))$、$R(X) \subseteq \mathrm{cl}_X(K_H)$。均質 $M_3$ 空間で $A_H \neq \emptyset \implies M_1$。非 $M_1$ かつ $R(X) \cap \mathrm{int}_X(\mathrm{cl}_X(K_H)) = \emptyset$ なら $R(X) \subseteq \partial_X(\mathrm{cl}_X(K_H))$ は疎閉集合
  - `[L-0178]`〜`[L-0181]`：$I(A)$ の保存則、$R(X)$ の相対開非 $I$ 性、$R(X) \cap \partial H$ の $o_\sigma$ 被覆による $M_1$ 十分条件（`[L-0180]`(2)）、および入れ子疎閉障害列 $C_0 = R(X) \supseteq C_1 \supseteq \cdots$（`[L-0181]`(2)）
- **稠密化・CP 持ち上げ・境界変換**：
  - `[L-0139]`：非コンパクト閉集合の余コンパクト一様分離・正則閉準基・孤立点補空間 4 条件同値
  - `[L-0155]` / `[L-0164]`：$\mathrm{cl}_X(E_{\neg\mathrm{CP}} \setminus M) \cap M = \emptyset$ 条件下（`[L-0155]`）、局所高々可算コンパクト許容型・疎境界密度許容型（`[L-0164]`）の疎閉境界 $o_\sigma$ 変換
  - `[L-0186]` / `[L-0187]`：任意 $S \subseteq X$ への相対同時 $\sigma$-閉離散稠密化と、$\forall Q \in \mathcal{C},\ \mathrm{cl}_X(Q \cap A_H) = Q$ な閉単一 CP 族の正則開・正則閉単一 CP 族への持ち上げ（3 端点厳密）
  - `[L-0190]` / `[L-0191]`：$A_H$-稠密閉近傍基や $W \setminus D \subseteq A_H$ による $o_1(D)/o_\sigma(D)$ 供給；$A_H$-稠密閉 $\sigma$-CP 準基による $M_1$ 化と $K_H$ 局所集積障害
  - `[L-0193]`：$R(X) \cap \partial H$ の $A_H$-稠密閉近傍基被覆（(1)）、$W_s \setminus D_s \subseteq A_H$ 被覆（(2)）、$o_\sigma$ 閉族 $\mathcal{D}$ 被覆（(3)、とくに $A_H$ 稠密かつ $K_H$ コンパクト 0 次元第二可算）による $M_1$ 十分条件
  - `[L-0195]`〜`[L-0199]`：孤立点列なしの $E_{\mathrm{int}}(\mathcal{C}) \cap A_H$ 除去、閉集合 $F^*(\mathcal{Q}) := \mathrm{cl}_X(\bigcup_n (\mathrm{cl}_X(E_{\mathrm{int}}(\mathcal{Q}_n)) \cap K_H))$ による $I(X \setminus F^*(\mathcal{Q}))$ と $R(X) \subseteq F^*(\mathcal{Q})$（`[L-0198]`）、孤立点拡大 $Z$ 上の境界保存 $\sigma$-CP 開族と $I(W)$ の同値化（`[L-0199]`）

### 使用不可（参照注意）
- `C-R15-15`〜`17`（R15 不採択・未検証）、および `[L-0161]`(4) 末尾の Heath–Junnila 1981 Thm 1 引用（原文未照合）。

## 関係する行き止まり

- `[X-0074]`（R14）：$E_{\mathrm{int}}(\mathcal{C})$ の点へ収束する孤立点列仮定は $X = \mathbb{R}$ で偽であり、`[L-0184]`(4) より孤立点列極限は $A_H$ に入り $K_H$ に到達不能。
- `[X-0075]`（R14）：$E_{\neg\mathrm{CP}}$（または $K_H$）が有限・閉離散・散在である非 $M_1$ な $M_3$ 空間は不存在（`[L-0184]`(3) より $K_H$ 無孤立点）。
- `[X-0076]`（R14）：逐次空間かつ $A_H$（第一可算点含む）稠密な非 $M_1$ な $M_3$ 空間は不存在（`[L-0184]`(4) より $A_H$ 列閉）。
- `[X-0077]`（R15）：$C_k(S_2, \mathbb{R}), C_k(W_I, \mathbb{R})$ には反例が存在しない（可算側は距離化可能で $M_1$、非可算 $W_I$ は非 $M_3$）。
- （参考）`[X-0071]`〜`[X-0073]`：単一層全項保持の可算 CP 分割・飽和核全体の $\sigma$-CP 性・座標表示のみによる核一致はいずれも反証済み。

## これまでの試行（部分成功重視）

R14〜R15 を通じて、以下の強力な部分結果が確立された一方、クラス (C) 排除までには明確なギャップが残っている。

1. **得られた部分成功（R15 の成果）**：
   - 全 4 枠が草稿内補題 19/19 件合格（15 件が `[L-0186]`〜`[L-0200]` として採択）。特に、`[X-0074]` の孤立点列仮定を完全撤廃し、$A_H$-稠密単一閉 CP 族の正則開・正則閉単一 CP 持ち上げ（`[L-0187]`）を 3 端点厳密に確立した。
   - `[L-0194]` と `[L-0192]` の結合により、非 $M_1$ 空間をクラス (A), (B), (C) の 3 クラスに精密分離した。クラス (C) ではすでに $A_H(X)$ が稠密（`cl_X(A_H) = X`）、$V = X \setminus \mathrm{cl}_X(K_H)$ が稠密開 $M_1$、かつ $R(X) \subseteq F^*(\mathcal{Q}) \cap \partial_X(\mathrm{cl}_X(K_H))$ が疎閉集合まで追い込まれている。
   - `[L-0193]` により、$R(X) \cap \partial H$ や $R(X)$ が $A_H$-稠密閉近傍基（または局所 $A_H$ 補空間）を持つ閉集合列で覆われれば $M_1$ になることが示された（系：$A_H$ 稠密＋$K_H$ コンパクト 0 次元第二可算）。
   - `[L-0199]` により、$X$ での $I(X \setminus F^*(\mathcal{Q}))$ と孤立点拡大 $Z$ での境界保存 $\sigma$-CP 開族の存在が完全同値化された。

2. **クラス (C) への不足ギャップ**：
   - **ギャップ G1（`A_H`-稠密性の破れ）**：クラス (C) では $A_H$ が $X$ 全体で稠密であるにもかかわらず、任意の閉 $\sigma$-CP 準基 $\mathcal{Q}$ の元 $Q$（あるいは単一 CP 閉近傍 $B \ni p \in K_H$）が $Q = \mathrm{cl}_X(Q \cap A_H)$ を満たすとは限らない（`[L-0191]`(2) により $p \in K_H$ の近傍基には必ず $B \setminus \mathrm{cl}_X(B \cap A_H) \neq \emptyset$ となる元が現れる）。この「相対開な $K_H$ 欠損」が `[L-0187]` の直接適用を阻んでいる。
   - **ギャップ G2（`K_H` の非コンパクト性・非 0 次元性）**：`[L-0193]`(3) 系の具体十分条件は $K_H$ にコンパクト・0 次元・第二可算を要求しており、疎だが非コンパクト・非散在な一般 $K_H$（および $R(X) \subseteq F^*(\mathcal{Q}) \cap \mathrm{cl}_X(K_H)$ の入れ子疎閉列）を覆うには足りない。
   - **R15 交差検証（`rounds/R15/cross.json`）で未回収の結合機会**：
     - `[L-0195]`（$E_{\mathrm{int}}(\mathcal{C})$ 外での和の CP 性）と `[L-0187]` の結合により、$\mathrm{cl}_X(E_{\mathrm{int}}(\mathcal{C})) \cap K_H = \emptyset$ を「$\forall Q \in \mathcal{C},\ T_Q := Q \cap \mathrm{cl}_X(E_{\mathrm{int}}(\mathcal{C})) = \mathrm{cl}_X(T_Q \cap A_H)$」へ弱化できる可能性が指摘されている。
     - `[L-0198]`(1) の $R(X) \subseteq F^*(\mathcal{Q})$ は `[L-0192]`(1) の $R(X) \subseteq \mathrm{cl}_X(K_H)$ を真に精密化しており、`[L-0193]` 側の $K_H$ 条件を $F^*(\mathcal{Q})$ 側へ局在化できる候補が残っている。

## まだ答えの出ていない小さな問い

1. クラス (C) 空間で閉単一 CP 族 $\mathcal{C}$ に対し $T_Q := Q \cap \mathrm{cl}_X(E_{\mathrm{int}}(\mathcal{C}))$ を考えるとき、$\mathrm{cl}_X(T_Q \cap A_H) = T_Q$ はどこまで成り立つか？破綻する点 $p \in T_Q \setminus \mathrm{cl}_X(T_Q \cap A_H)$ は、$A_H$ の稠密性のもとでどんな局所幾何（例：相対開集合 $\subseteq K_H$ だが全体空間では疎閉）を強制されるか？
2. クラス (C) において、疎閉集合 $Y := \mathrm{cl}_X(K_H(X))$ 自身（`[L-0005]` より $M_3$）または $R(X)$ の上で相対的に $A_H(Y)$ や $R_Y(Y)$ を取ったとき、`[L-0194]`(3) と連動してどのような制約が生じるか？
3. `[L-0193]`(3) の「$K_H$ がコンパクト・0 次元・第二可算」という条件からコンパクト性・0 次元性・第二可算性（例：$\sigma$-コンパクト、局所有限閉被覆、$K_H$ の代わりにより小さい $F^*(\mathcal{Q})$ や $R(X)$）をどれだけ弱められるか？
4. `[L-0199]` の孤立点拡大 $Z$ 上で、$W := X \setminus F^*(\mathcal{Q})$ が稠密開集合（クラス (C) では自動的に稠密）であるとき、残る疎閉集合 $s(F^*(\mathcal{Q}) \cap \mathrm{cl}_X(K_H))$ の周りで境界保存条件を壊す障害は何か？

## 参照ファイル

- 状態・形式検証済み一覧：`record/STATE.md`
- 交差検証（結合機会）：`rounds/R15/cross.json`
- R15 検証結果：`rounds/R15/verdicts/P1.json`、`rounds/R15/verdicts/P2.json`、`rounds/R15/verdicts/P4.json`
- 台帳・証明：`ledger/ledger.jsonl`、`ledger/proofs/L-0139.md`〜`L-0199.md`
- 行き止まり：`ledger/dead_ends.jsonl`（特に `X-0071`〜`X-0077`）
- 試行履歴：`record/attempts.jsonl`（R14〜R15）
- 文献調査：`literature/SURVEY.md`