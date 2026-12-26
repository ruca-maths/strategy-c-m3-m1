# ブリーフィング R16-P1

## 目標

攻撃方向 **DIR-A2（クラス (A) 排除）**：`[L-0192]`(2)(3)(i) と `[L-0194]`(3)(I) が分離した主定理のクラス (A) ギャップに対し、ZFC で次のいずれかを達成せよ。

1. **完全排除**：任意の空でない $M_3$ 空間 $(X, \tau)$ に対して $A_H(X) \neq \emptyset$ を証明する（`[L-0192]`(2) により全 $M_3$ 空間での $A_H(X)$ の稠密性と同値であり、`[L-0192]`(3)(i) を閉じる）。
2. **強化的還元**：完全排除に至らない場合、$A_H(X) = \emptyset$（よって $K_H(X) = R(X) = X$、無孤立点、全点非第一可算、正則閉 $\sigma$-CP 準基なし）を満たす $M_3$ 空間に対する新たな必要障害構造または同値条件（既存補題の言い換えでないもの）を確立する。

**担当境界**：一般論に徹し、$C_k(\mathbb{P}, \mathbb{R})$ の個別判定（P3）およびクラス (C)/(B)（P2/P4）とは排他的に扱う。

**共通記号（厳守）**：
- $A_H(X) := \{a \in X : \exists \text{単一 CP 開族 } \mathcal{W}(a) \subseteq \tau,\ (\forall W \in \mathcal{W}(a),\, a \in \operatorname{cl}_X(W)) \land (\forall O \in \tau,\, a \in O \implies \exists W \in \mathcal{W}(a),\, W \subseteq O)\}$
- $K_H(X) := X \setminus A_H(X)$
- $C_{\mathrm{CP}}(X) := \{a \in X : a \text{ は } X \text{ で単一 CP 開近傍基を持つ}\}$、$E_{\neg\mathrm{CP}}(X) := X \setminus C_{\mathrm{CP}}(X)$
- $I(A)$：$\sigma$-CP 開族 $\mathcal{B} \subseteq \tau$ が存在し $\forall x \in A,\,\forall U \in \tau\ (x \in U \implies \exists B \in \mathcal{B},\, x \in B \subseteq U)$；$R(X) := X \setminus \bigcup\{W \in \tau : I(W)\}$
- 閉 CP 族 $\mathcal{C}$ に対し $E_{\mathrm{int}}(\mathcal{C}) := \{p \in X : p \in \operatorname{cl}_X(\bigcup\{\operatorname{int}_X(Q) : Q \in \mathcal{C},\, p \in Q \setminus \operatorname{cl}_X(\operatorname{int}_X(Q))\})\}$

**検証上の注記**：3 端点（$\mathcal{F}=\emptyset$、$X=\emptyset \land \mathcal{F}=\{\emptyset\}$、$X\neq\emptyset \land \mathcal{F}=\emptyset$）と結論属性を明記し、単一 CP と $\sigma$-CP の型を厳密に区別すること。主張外の未検証前提への依存は禁止。

## 使える結果（状態つき）

### 形式検証済み（非形式検証済み・形式検証済み）
- `[L-0002]` $M_3 \implies T_3$（$T_1$ かつ正則）。
- `[L-0003]` $M_3$ 空間には $n$ に関して単調増大な層化写像 $S'$ が存在する。
- `[L-0005]` $M_3$ 性は任意の部分空間に遺伝する。
- `[L-0006]` $M_1 \implies M_3$。
- `[L-0007]` $M_3$ 空間には閉層化写像 $G(F,n)$（減少・単調・閉包交わり $=F$・点分離）が存在する。
- `[L-0013]` $M_3$ 空間は完全正規かつ単調正規。
- `[L-0025]` $M_3$ 空間はパラコンパクトで、局所有限部分集合族は局所有限開拡大を持つ。
- `[L-0026]` CP 性の保存則：局所有限貼合せ、$G(F,n)$ 境界制御貼合せ、直積。
- `[L-0027]` 境界保存条件 $\overline{B}^X \cap F \subseteq \overline{B \cap F}^F$ を満たす $\sigma$-CP 開基があれば $F$ は $M_1$（開・稠密部分空間は常に遺伝）。
- `[L-0034]` $g(n,x):=G(\{x\},n)$ は Heath–Hodel の条件 (C)・(B) を満たす。
- `[L-0035]` $M_3$ 空間は $\sigma$-離散閉ネットワークを持つ。
- `[L-0053]` 正則閉 CP 族の内部族は CP 開族；閉集合 $H$ の境界 $\operatorname{Bd}(H)$ が（$\sigma$-）CP 外開基を持てば $H$ も持つ。
- `[L-0054]` 第一可算空間の全点は単一 CP 開近傍基を持つ。
- `[L-0107]` $M_2$ 空間は閉 $\sigma$-CP 準基を持ち、任意部分空間へ遺伝する。
- `[L-0127]` $M_2 \implies M_3$；$T_3$ 空間で $M_1 \iff$ 正則閉 $\sigma$-CP 準基を持つ。

### 非形式検証済み（形式：未着手）
- `[L-0109]` 「全 $M_2 \implies M_1$」$\iff$「全 $M_1$ の閉部分空間は $M_1$」$\iff$「補空間が孤立点のみからなる $M_1$ の疎閉部分空間は $M_1$」。
- `[L-0126]` $M_2$ 空間 $Z$ と $Z \setminus F$ が孤立点のみの閉集合 $F$ に対し、$F \in M_1 \iff Z$ が境界保存 $\sigma$-CP 開基を持つ。
- `[L-0146]` 任意の $M_3$ 空間は $M_2$ 空間（閉 $\sigma$-CP 準基と減少推移的開近傍割当列を持つ）。
- `[L-0151]` 全点 CP 開近傍基の $M_3$ 空間は $M_1$；非 $M_1$ な $M_3$ 空間には $E_{\neg\mathrm{CP}} \neq \emptyset$。
- `[L-0182]` $M_3$ 空間の全点は単一 CP 閉近傍基を持つ。
- `[L-0184]` $\operatorname{int}_X(A_H) \subseteq C_{\mathrm{CP}} \subseteq A_H$（$K_H \subseteq E_{\neg\mathrm{CP}} \subseteq \operatorname{cl}_X(K_H)$）；閉集合 $F$ の非孤立点 $p \in K_H \cap F$ は $p \in \operatorname{cl}_X((K_H \cap F) \setminus \{p\})$；$K_H$ は無孤立点；$A_H$ は列閉。
- `[L-0188]` $T_3$ 空間と部分空間 $Y$、$p \in \operatorname{int}_X(Y)$ に対し $A_H, K_H, C_{\mathrm{CP}}, E_{\neg\mathrm{CP}}$ への帰属が一致（開集合 $U$ で厳密制限）。
- `[L-0189]` $M_3$ 空間の開部分空間 $Y$ に対し $A \subseteq Y$ で $I_X(A) \iff I_Y(A)$、かつ $R_Y(Y) = R_X(X) \cap Y$。
- `[L-0192]` (1) 均質 $M_3$ で $A_H \neq \emptyset \implies M_1$；(2)「全非空 $M_3$ で $A_H \neq \emptyset$」$\iff$「全 $M_3$ で $A_H$ 稠密（$\operatorname{int}(K_H)=\emptyset$）」；(3) 非 $M_1$ なら (i) $Y := \operatorname{int}_X(K_H)$ が空でない $A_H(Y)=\emptyset$ の非 $M_1$ $M_3$ 空間、または (ii) $R_X(X) \subseteq \partial_X(A_H)$。
- `[L-0194]` $M_3$ 空間の二分法：(0) $K_H = \emptyset$（$M_1$）、(I) $U = \operatorname{int}_X(\operatorname{cl}_X(K_H)) \neq \emptyset$（$K_H(U)$ 稠密・無孤立点）、(II) $K_H$ 非空疎閉包（$X \setminus \operatorname{cl}_X(K_H)$ が稠密開 $M_1$）。
- `[L-0198]` $F^*(\mathcal{Q}) := \operatorname{cl}_X(\bigcup_n (\operatorname{cl}_X(E_{\mathrm{int}}(\mathcal{Q}_n)) \cap K_H))$ に対し $I(X \setminus F^*(\mathcal{Q}))$ かつ $R(X) \subseteq F^*(\mathcal{Q})$；非 $M_1$ なら任意の $R(X)$ 交差開集合 $O$ で $\exists n,\, O \cap \operatorname{cl}_X(E_{\mathrm{int}}(\mathcal{Q}_n)) \cap K_H \neq \emptyset$；各 $p \in E_{\neg\mathrm{CP}}$ の単一 CP 閉近傍基 $\mathcal{B}_p$ に対し $p \notin E_{\mathrm{int}}(\mathcal{B}_p)$ かつ $p \in \operatorname{cl}_X((\operatorname{cl}_X(E_{\mathrm{int}}(\mathcal{B}_p)) \cap K_H) \setminus \{p\})$。
- `[L-0199]` 孤立点拡大 $Z = (X \times \{\star\}) \cup (D \times \mathbb{N})$（$D = \bigcup_m D_m$ 閉離散、$\forall Q \in \mathcal{Q},\, \operatorname{cl}_X(D \cap Q) = Q$）で、任意の開集合 $W$ について $I(W) \iff Z$ 上で境界保存 $\sigma$-CP 開族が $s(W) \cup I_Z$ の局所基をなす。

※ 全 27 件の形式検証済み補題は `record/STATE.md` を参照。本枠で関係する台帳補題に草稿・反証済み・失効のものはない。

## 関係する行き止まり

以下の仮定・主張は使用禁止（いずれも偽または反証済み）。
- `[X-0071]` 任意の $\sigma$-CP 開基の一層を疎閉部分空間へ制限し全項保持で可算 CP 分割できる（閉包跡内部・相対閉包も同様）→ 偽（有限二進列と枝の空間で反証）。
- `[X-0072]` 完全射影の $\sigma$-CP 開基の飽和核全体が開基なら必ず $\sigma$-CP → 偽（Cantor 集合内部端点上の射影で反証）。
- `[X-0073]` 切断外孤立と繊維の同相型だけで座標表示された $B(X,\emptyset)$ の核は $X$ → 偽（$0$ 上の孤立点直和で反証）。
- `[X-0074]` 一般の閉 CP 族 $\mathcal{C}$ の $E_{\mathrm{int}}(\mathcal{C})$ の各点へ収束する孤立点列が存在するという追加条件 → 偽（$\mathbb{R}$ 上の $\{\{0\} \cup [1/(k+1), 1/k]\}$ で反証；また `A_H` の列閉性より `K_H` に到達不能）。
- `[X-0075]` $E_{\neg\mathrm{CP}}$ が有限・閉離散・散在である非 $M_1$ な $M_3$ 空間の存在 → 偽（`K_H` 無孤立点より $K_H = \emptyset$ となり $M_1$ になる）。
- `[X-0076]` 逐次空間で第一可算点集合（または $A_H$）が稠密な非 $M_1$ な $M_3$ 空間の存在 → 偽（$A_H$ 列閉より $A_H = X$ となり $M_1$ になる）。
- `[X-0077]` $C_k(S_2, \mathbb{R})$ および $C_k(W_I, \mathbb{R})$ の中の反例存在 → 偽（可算側は距離化可能で $M_1$、非可算 $W_I$ は非 $M_3$）。

## これまでの試行（視点に沿って）

最小限の視点のため、経緯は記載しない。

## まだ答えの出ていない小さな問い

- $A_H(X) = \emptyset$（したがって $K_H(X) = R(X) = X$）を満たす空でない $M_3$ 空間は存在しうるか。
- 閉 $\sigma$-CP 準基 $\mathcal{Q} = \bigcup_n \mathcal{Q}_n$ に対し $F^*(\mathcal{Q}) = X$（すなわち $\bigcup_n \operatorname{cl}_X(E_{\mathrm{int}}(\mathcal{Q}_n))$ が $X$ で稠密）が全閉 $\sigma$-CP 準基で強制されるとき、孤立点拡大 $Z$ や `[L-0182]` の単一 CP 閉近傍基の条件と矛盾が生じるか。
- $A_H(X) = \emptyset$ の空間に対し、`[L-0198]`(3) と `[L-0184]`(2)(4) からさらに強い（非逐次性・高濃度性・位相次元などの）必要障害構造が導けるか。

## 参照ファイル

- `problem/PROBLEM.md`
- `record/STATE.md`
- `ledger/ledger.jsonl`（および `ledger/proofs/L-xxxx.md`）
- `ledger/dead_ends.jsonl`
- `record/attempts.jsonl`
- `rounds/R15/cross.json`
- `literature/SURVEY.md`