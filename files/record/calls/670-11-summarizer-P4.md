# ブリーフィング R16-P4

## 目標
攻撃方向 **`DIR-D2`**（停滞 0/3、クラス (B) 排除および $T_Q = \mathrm{cl}_X(T_Q \cap A_H)$ 単一 CP 開化）。P1（クラス (A)）・P2（クラス (C)）・P3（$C_k(\mathbb{P}, \mathbb{R})$）とは排他的な領域に集中する。

**共通記号表**（`M₃` 空間 $(X, \tau)$、`SPEC.md` §2.6 / `Proj.IsM3`）：
- $A_H(X) := \{a \in X : \text{単一 CP 開族 } \mathcal{W}(a) \subseteq \tau \text{ が存在し、}\forall W \in \mathcal{W}(a),\ a \in \mathrm{cl}_X(W) \land \forall O \in \tau,\ (a \in O \implies \exists W \in \mathcal{W}(a),\ W \subseteq O)\}$
- $K_H(X) := X \setminus A_H(X)$
- $C_{\mathrm{CP}}(X) := \{a \in X : a \text{ は } X \text{ で単一 CP 開近傍基を持つ}\}$、$E_{\neg\mathrm{CP}}(X) := X \setminus C_{\mathrm{CP}}(X)$
- $R(X) := X \setminus \bigcup \{W \in \tau : I(W)\}$（`[L-0178]`・`[L-0179]` の述語 $I(A)$ と残余核）
- 閉単一 CP 族 $\mathcal{C}$ に対し $E_{\mathrm{int}}(\mathcal{C}) := \{p \in X : p \in \mathrm{cl}_X(\bigcup\{\mathrm{int}_X(Q) : Q \in \mathcal{C},\ p \in Q \setminus \mathrm{cl}_X(\mathrm{int}_X(Q))\})\}$

**主目標**：`[L-0194]`(3)(I) と `[L-0192]`(3)(ii) が分離した主定理の**クラス (B)**——すなわち $A_H(X)$ が稠密かつ $U := \mathrm{int}_X(\mathrm{cl}_X(K_H(X))) \neq \emptyset$ となる非 $M_1$ な $M_3$ 空間（開部分空間 $U$ 上で $A_H(U)$・$K_H(U)$ が双方稠密、$\mathrm{int}_U(A_H(U)) = \emptyset$、$R_U(U) \subseteq \partial_U(A_H(U))$）——が存在しないことを ZFC で証明する。

**部分目標**（完全排除に至らない場合）：`rounds/R15/cross.json` 結合機会 3 に沿い、`[L-0195]`・`[L-0187]` の結合による単一 CP 開化条件の真の弱化（$T_Q := Q \cap \mathrm{cl}_X(E_{\mathrm{int}}(\mathcal{C}))$ につき $T_Q \subseteq A_H$ から $T_Q = \mathrm{cl}_X(T_Q \cap A_H)$ へ）およびそれに伴う `[L-0198]`・`[L-0199]` の $F^*(\mathcal{Q})$ の真の縮小を ZFC で確立する。

**記述規律（R14 助言）**：3 端点（$\mathcal{F} = \emptyset$、$X = \emptyset \land \mathcal{F} = \{\emptyset\}$、$X \neq \emptyset \land \mathcal{F} = \emptyset$）と結論属性の明記、単一 CP と $\sigma$-CP の型照合、主張外依存の禁止を守ること。

## 使える結果（状態つき）
**形式検証済み**（`record/STATE.md` 累計 27 件の関連分）：
- `[L-0127]`：$M_2 \implies M_3$；$T_3$ 空間の $M_1$ 性 $\iff$ 正則閉 $\sigma$-CP 準基の存在。
- 基盤補題：`[L-0002]`（$T_3$）、`[L-0004]`（部分空間閉包）、`[L-0005]`（遺伝性）、`[L-0007]`（閉層化 $G$）、`[L-0013]`（正規性）、`[L-0025]`（局所有限細分）、`[L-0026]`（CP 族の局所有限和等）、`[L-0027]`（境界保存による閉部分空間 $M_1$）、`[L-0029]`（閉 $\sigma$-CP 準基とクッション性）、`[L-0035]`（$\sigma$-離散閉ネットワーク）、`[L-0053]`（正則開/正則閉）、`[L-0054]`、`[L-0107]`。

**非形式検証済み**（形式状態: 未着手；主要対象）：
- 還元・特徴付け：`[L-0109]`（$M_2 = M_1 \iff$ 孤立点補空間 $M_1$ の疎閉部分空間が $M_1$）、`[L-0126]`（孤立点補空間における境界保存 $\sigma$-CP 開基同値）、`[L-0146]`（$M_3 \implies M_2$ と閉 $\sigma$-CP 準基）、`[L-0151]`（全点 CP 開近傍基 $\implies M_1$、第一可算 $M_3 \implies M_1$）、`[L-0155]`・`[L-0164]`（$E_{\neg\mathrm{CP}}$ 閉分離・疎境界密度条件）、`[L-0182]`（点の単一 CP 閉近傍基）。
- 障害核・開局所性・3 クラス還元：`[L-0184]`（$\mathrm{int}(A_H) \subseteq C_{\mathrm{CP}} \subseteq A_H$、$K_H \subseteq E_{\neg\mathrm{CP}} \subseteq \mathrm{cl}(K_H)$、$K_H$ 無孤立点、$A_H$ 列閉）、`[L-0186]`（任意 $S$ への相対同時 $\sigma$-閉離散稠密化）、`[L-0187]`（$\mathrm{cl}(Q \cap A_H) = Q$ なる閉 CP 族の正則開/正則閉単一 CP 外近似）、`[L-0188]`（開内部点の $A_H, K_H, C_{\mathrm{CP}}, E_{\neg\mathrm{CP}}$ 局所性）、`[L-0191]`（$A_H$-稠密閉 $\sigma$-CP 準基 $\implies M_1$、$E_{\neg\mathrm{CP}}$ での相対開 $K_H$ 欠損）、`[L-0192]`（$R(X) \subseteq \mathrm{cl}(K_H)$、均質 $M_3$ で $A_H \neq \emptyset \implies M_1$、非 $M_1$ の二分岐還元）、`[L-0193]`（残余核 $R(X)$ の $M_1$ 十分条件）、`[L-0194]`（$U = \mathrm{int}(\mathrm{cl}(K_H))$ と $V = \mathrm{int}(A_H)$ による二分法）。
- $E_{\mathrm{int}}(\mathcal{C})$ と残余核局在化：`[L-0195]`（$E_{\mathrm{int}}(\mathcal{C}) \cap (Q_\lambda \setminus R_{Q_\lambda}) \subseteq \mathrm{cl}(A_\lambda)$ からの単一 CP 開族 $\{V_{Q_\lambda} \cup A_\lambda\}$ 構成）、`[L-0196]`（$T \subseteq A_H$ 閉 CP 族の単一 CP 開近似）、`[L-0197]`（$\mathcal{C}'$ の単一 CP 開化）、`[L-0198]`（$R(X) \subseteq F^*(\mathcal{Q})$ の大域局在化と局所障害）、`[L-0199]`（孤立点拡大 $Z$ での境界保存 $\sigma$-CP 条件と $I(W)$ の同値）。

**未確認引用の注記**：`[L-0161]`（非形式検証済み・前提つき合格）の主張 (4) 末尾にある Heath–Junnila (1981) `Thm 1` 表記は、`Q-0018` で原論文 PDF の組版番号（`Theorem`＋`Corollary` か `Theorem 1` か）および分離公理の原文文言が **[要確認]** とされた未確認前提を含む。利用・言及時はその旨を明記すること。

## 関係する行き止まり
以下は使用禁止仮定／既排除である（`ledger/dead_ends.jsonl`）：
- `[X-0071]`：$\sigma$-CP 開基の一層を疎閉部分空間に制限し全項保持で可算 CP 分割する主張（偽；`[L-0169]` の $A_a$ が反例）。
- `[X-0072]`：完全射影の $\sigma$-CP 開基の飽和核全体が開基なら $\sigma$-CP である主張（偽；`[L-0172]`）。
- `[X-0073]`：切断外孤立と繊維同相型のみで座標表示された $B(X, \emptyset)$ の核が $X$ になる主張（偽）。
- `[X-0074]`：$E_{\mathrm{int}}(\mathcal{C})$ の各点へ収束する孤立点列の存在仮定（偽；$\mathbb{R}$ 上の $\mathcal{C} = \{\{0\} \cup [1/(k+1), 1/k]\}$ が反例で、孤立点列極限は $A_H$ 列閉性 `[L-0184]`(4) より $K_H$ に到達不能）。
- `[X-0075]`：$E_{\neg\mathrm{CP}}$・$K_H$ が有限・閉離散・散在である非 $M_1$ の $M_3$ 空間の存在（不存在；`[L-0184]`(1)(3) で $K_H$ 無孤立点のため $K_H = \emptyset \implies M_1$）。
- `[X-0076]`：逐次空間かつ $A_H$ 稠密な非 $M_1$ の $M_3$ 空間の存在（不存在；`[L-0184]`(4) で $A_H$ 列閉ゆえ $A_H = X \implies M_1$）。
- `[X-0077]`：$C_k(S_2, \mathbb{R})$ および $C_k(W_I, \mathbb{R})$ の反例候補（$S_2, W_\mathbb{N}$ は距離化可能で $M_1$、非可算 $I$ の $W_I$ は非 $M_3$）。

## これまでの試行（視点に沿って：文献技法重視）
`literature/SURVEY.md` および `literature/requests/Q-0018.md` に基づく主要文献技法の到達点と限界は次の通り。
1. **Gruenhage (1976)・Junnila (1978)**：$M_3 \implies M_2$ を確立（台帳 `[L-0146]`）。ただし $\sigma$-CP 準基の各元に内部作用素をそのまま施すと CP 性が壊れる（`[X-0003]`）点が古典的障壁として残る。
2. **Itō (1985)・Lin–Lin (2013)**：全点が CP 外開基を持つ $M_3$ 空間（$m_1$ 空間）は $M_1$（台帳 `[L-0151]`(1)）。これは $E_{\neg\mathrm{CP}} = \emptyset$ を要求する。
3. **Tamano (1989)・Mizokami (2003/2004)・Mizokami–Shimane (2000/2008)**：各点 CP 局所ネットワークによる外開基化や、各疎閉集合 $M$ の各点 $p \in M$ に $\mathrm{cl}(B) = \mathrm{cl}(B \setminus M)$ を満たす CP 閉局所ネットワークを課す Property $(\delta)$ が確立されている。また Mizokami (2004) は $M_1$ 空間の任意の閉集合が全体空間内で CP 外開基を持つことを示した。しかし「全体空間での CP 外開基」と「部分空間での相対 $\sigma$-CP 開基」の間の境界集積漏れは未解消である。
4. **Heath–Junnila (1981) & Borges–Lutzer (1974)**：任意の $M_3$ 空間が孤立点補空間を持つ $M_1$ 空間の完全レトラクトであることを介し、「$M_3 \implies M_1 \iff M_1$ の閉遺伝 $\iff$ 完全像の $M_1$ 保存」を得る（台帳 `[L-0109]`, `[L-0126]`, `[L-0161]`；`Q-0018` で PDF 細部は [要確認]）。
5. **最新状況（2018–2026）**：Leibo (`arXiv:2608.21257`, 2026) でも $M_3 \implies M_1$ は未解決問題と明記され、Chen–Wang (`arXiv:1809.03763`, 2018) の査読・独立検証はなく、ZFC 独立性結果も未発見。
6. **台帳独自の到達点と R15 の位置**（`Q-0018`）：$E_{\neg\mathrm{CP}}$ の明示分離や $E_{\mathrm{int}}(\mathcal{C})$ を用いた局所精密化は調査範囲の先行論文に同型結果が見当たらない。R15 で `[X-0074]`（孤立点列仮定）が完全撤廃され、`[L-0195]`〜`[L-0199]` が残余核を $R(X) \subseteq F^*(\mathcal{Q})$ に押し込んだが、クラス (B)（$A_H, K_H$ 双方稠密）は未排除である。なお `rounds/R15/cross.json` 結合機会 3 によれば、`[L-0197]` は `[L-0195]` と `[L-0196]`（仮定 $T_Q \subseteq A_H$）を結合したに留まり、`[L-0187]`（仮定 $T_Q = \mathrm{cl}_X(T_Q \cap A_H)$）との結合は未実施である。

## まだ答えの出ていない小さな問い
1. **クラス (B) の存在制約**：$M_3$ 空間 $U$ で $A_H(U)$ と $K_H(U)$ が双方稠密・$\mathrm{int}_U(A_H(U)) = \emptyset$・無孤立点・非逐次（`[X-0076]`）かつ $R_U(U) \subseteq \partial_U(A_H(U))$ のとき、`[L-0186]` の同時稠密 $\sigma$-閉離散列や `[L-0191]`(2) の相対開 $K_H$ 欠損、Property $(\delta)$ 型条件から矛盾や $M_1$ 性が導けるか。
2. **結合機会 3 の型整合と弱化幅**：`[L-0187]` の正則開化前開族 $\mathcal{U}$ が与える開集合 $W(T_Q, \varphi) \subseteq O_1$ と `[L-0195]` の条件 (i)(ii) を組み合わせたとき、単一 CP 性（$\sigma$-CP への退化なし）を保ったまま $T_Q \subseteq A_H$ を $T_Q = \mathrm{cl}_X(T_Q \cap A_H)$ に弱化できるか（とくに 3 端点と $T_Q \subseteq U$ の制御）。
3. **$F^*(\mathcal{Q})$ の真の縮小**：上の弱化が成立したとき、`[L-0198]` の $F^*(\mathcal{Q})$ で除去される点集合は `cl_X(E_int(𝒬_n)) ∩ K_H` のどの部分か。それはクラス (B) の $A_H$-稠密域において $R(X)$ の真縮小をもたらすか。

## 参照ファイル
- `record/STATE.md`（形式検証済み 27 件一覧・R15 引き継ぎ）
- `rounds/R15/cross.json`（結合機会 3・3 クラス還元）
- `ledger/proofs/L-0109.md`, `L-0126.md`, `L-0127.md`, `L-0146.md`, `L-0151.md`, `L-0155.md`, `L-0161.md`, `L-0164.md`, `L-0182.md`, `L-0184.md`, `L-0186.md`, `L-0187.md`, `L-0188.md`, `L-0191.md`, `L-0192.md`, `L-0193.md`, `L-0194.md`, `L-0195.md`, `L-0196.md`, `L-0197.md`, `L-0198.md`, `L-0199.md`
- `ledger/dead_ends.jsonl`（特に `X-0071`〜`X-0077`）
- `record/attempts.jsonl`（R14〜R15）
- `literature/SURVEY.md`、`literature/requests/Q-0018.md`