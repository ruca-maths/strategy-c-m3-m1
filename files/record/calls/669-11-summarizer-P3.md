# ブリーフィング R16-P3

## 目標
攻撃方向 **DIR-C2（均質空間 $C_k(\mathbb{P}, \mathbb{R})$ の直接決定）**。共通記号（`[L-0178]`, `[L-0179]`, `[L-0184]`, `[L-0195]`）：
- $A_H(X) := \{a \in X : \text{単一 CP 開族 } \mathcal{W}(a) \subseteq \tau,\ \forall W \in \mathcal{W}(a),\, a \in \operatorname{cl}_X(W) \land \forall O \in \tau,\,(a \in O \implies \exists W \in \mathcal{W}(a),\, W \subseteq O)\}$、$K_H(X) := X \setminus A_H(X)$
- $C_{\mathrm{CP}}(X) := \{a \in X : a \text{ は } X \text{ で単一 CP 開近傍基を持つ}\}$、$E_{\neg\mathrm{CP}}(X) := X \setminus C_{\mathrm{CP}}(X)$
- $R(X) := X \setminus \bigcup \{W \in \tau : I(W)\}$（$I(W)$ は $W$ の各点が $X$ の $\sigma$-CP 開族で局所被覆されること）
- $E_{\mathrm{int}}(\mathcal{C}) := \{p \in X : p \in \operatorname{cl}_X(\bigcup\{\operatorname{int}_X(Q) : Q \in \mathcal{C},\, p \in Q \setminus \operatorname{cl}_X(\operatorname{int}_X(Q))\})\}$

`[L-0047]`(2) により $M_3$ かつ $\mathbf{0}$ で非第一可算な位相線型空間（加法平行移動で均質）$C_k(\mathbb{P}, \mathbb{R})$（$\mathbb{P} = \mathbb{N}^{\mathbb{N}}$）において、ZFC で $\mathbf{0} \in A_H(C_k(\mathbb{P}, \mathbb{R}))$ の真偽を決着させよ：
- **(a) $\mathbf{0} \notin A_H(C_k(\mathbb{P}, \mathbb{R}))$** ならば、`[L-0047]`(2)・`[L-0184]`(1)・`[L-0151]`(1)（または `[L-0192]`(1)）より主定理の否定命題 $\exists X,\,\mathrm{Proj.IsM3}(X) \land \neg\mathrm{Proj.IsM1}(X)$ の反例（クラス (A)：$A_H = \emptyset$）が確定。
- **(b) $\mathbf{0} \in A_H(C_k(\mathbb{P}, \mathbb{R}))$** ならば、`[L-0192]`(1) より $\mathrm{Proj.IsM1}(C_k(\mathbb{P}, \mathbb{R}))$ の完全除外定理が確定（可能なら `[X-0050]`〜`[X-0070]`, `[X-0077]` 外の関連空間における非均質・$K_H$ 候補構成または除外確認まで進める）。

**端点・型照合の注意**：CP 性の 3 端点（$\mathcal{F} = \emptyset$、$X = \emptyset \land \mathcal{F} = \{\emptyset\}$、$X \neq \emptyset \land \mathcal{F} = \emptyset$）およびコンパクト集合の空集合端点 $K_n = \emptyset$（$\max_{x \in K_n} x(n)$ が未定義になる欠陥）を必ず明示処理し、**単一 CP 族**と **$\sigma$-CP 族**の型を厳密に照合すること。

## 使える結果（状態つき）
**形式検証済み（かつ非形式検証済み）**
- `[L-0002]` $M_3 \implies T_3$、`[L-0004]` 部分空間閉包公式、`[L-0005]` $M_3$ の任意部分空間遺伝、`[L-0006]` $M_1 \implies M_3$、`[L-0007]` $M_3$ の閉層化 $G(F, n)$、`[L-0013]` $M_3$ の完全正規・単調正規性。
- `[L-0026]` 閉包保存の保存則（局所有限・$G(F,n)$・直積）、`[L-0027]` 境界保存条件つき $M_1$ 遺伝、`[L-0053]` 正則閉 CP の内部は CP・境界外開基、`[L-0054]` 第一可算空間の全点単一 CP 開近傍基、`[L-0127]` $M_2 \implies M_3$ および $T_3$ での $M_1 \iff$ 正則閉 $\sigma$-CP 準基。

**非形式検証済み（形式未着手）**
- `[L-0047]` $C_k(\mathbb{P}, \mathbb{R}) = C_{\mathcal{K}(\mathbb{P})}(\mathbb{P}, \mathbb{R})$ の位相一致、累積最大値 $\varphi$ と有限集合値 $\Phi$ の交差性質、非可算・非 $\sigma$-離散・$\mathbf{0}$ で非第一可算・$T_3$・`Proj.IsM3`。
- `[L-0073]` $M_3$ 空間と閉 CP 族に対する同時稠密 $\sigma$-閉離散集合。
- `[L-0146]` $M_3 \implies M_2$（閉 $\sigma$-CP 準基と減少推移的割当列の存在）。
- `[L-0151]`(1) 全点単一 CP 開近傍基を持つ $M_3$ は $M_1$（対偶で $E_{\neg\mathrm{CP}} \neq \emptyset$）。
- `[L-0182]` $M_3$ の全点における単一 CP 閉近傍基（`[L-0146]`＋`[L-0007]` の軽量版）。
- `[L-0184]` $K_H \subseteq E_{\neg\mathrm{CP}} \subseteq \operatorname{cl}_X(K_H)$、$K_H$ に孤立点なし、$A_H$ 列閉。
- `[L-0185]` 逐次かつ $A_H$ 稠密 $\implies M_1$；散在 $E_{\neg\mathrm{CP}}$/$K_H \implies M_1$；非 $M_1$ なら $K_H, E_{\neg\mathrm{CP}}$ 無限。
- `[L-0192]`(1) $R(X) \subseteq \operatorname{cl}_X(K_H)$、**均質 $M_3$ 空間で $A_H(X) \neq \emptyset \implies C_{\mathrm{CP}}(X) = X$ かつ `Proj.IsM1(X)`**。
- `[L-0194]` 稠密障害核クラス (I) と疎障害核クラス (II) の二分法。
- `[L-0198]`・`[L-0200]` $E_{\mathrm{int}}(\mathcal{Q}_n) \cap K_H$ による $R(X)$ 局在化；$C_k(S_2, \mathbb{R}), C_k(W_I, \mathbb{R})$ の完全二分（既排除）。

**使えない結果（未採択・欠陥あり）**
- **`C-R15-15`（`R15-P3/D-L1`）**：ステップ 5（(3)(c)）で $K_n \in \mathcal{K}(\mathbb{P})$ に $K_n = \emptyset$ を許すと $b_n := \max_{x \in K_n} x(n)$ が未定義になる端点欠陥あり（軽微な欠陥・台帳未採択）。**前提として使用不可。**
- **`C-R15-16`（`R15-P3/D-L2`：稠密部分空間 $C_k^{\mathrm{lc}}(\mathbb{P}, \mathbb{R})$ での $\mathbf{0} \in C_{\mathrm{CP}}$）・`C-R15-17`（`R15-P3/D-L3`）**：`C-R15-15` 依存の下流候補であり台帳未採択。**前提として使用不可**（必要なら $K_n = \emptyset$ を明示修正して自己完結に再証明すること）。

## 関係する行き止まり
**$C_k(\mathbb{P}, \mathbb{R})$ 内部の近傍族が非 CP／崩壊した記録**
- `[X-0007]` 標準球族 $\{B(K, 1/(n+1))\}$ と箱型族 $\{B(K_b, 1/(n+1))\}$ は非 CP（$U_m$ 上 $1+1/m$、他で $1$ の関数が反例）。
- `[X-0010]` 累積最大値反復族 $\{U(K_{b_m}, 1)\}$ も非 CP（$\varphi(K_{b_m})$ の不動点性と $2+1/m$ 構成で破綻）。
- `[X-0038]`・`[X-0041]`・`[X-0042]` 有限個の基本開球の共通部分のみ／$L^q(\mu_U)$ 測度球・重み和・菱形のみからなる $\sigma$-CP 開近傍基は $C_k(\mathbb{P}, \mathbb{R})$ の全点で存在しない；無限縮小球列も非開（`[X-0040]`）または $\lim r_k = R$ で非 CP（`[X-0042]`）。

**使用禁止・既排除族（再検証禁止）**
- `[X-0050]`〜`[X-0056]` 箱積・非可算 Tychonoff 積・$C_k(\mathbb{P}, B)$・$C_p(X, \mathbb{R})$（すべて $\neg M_3$）、$\sigma^{\mathrm{box}}$, 蝶ネクタイ空間 $B$ の部分空間／閉商（すべて $M_1$）。
- `[X-0057]`〜`[X-0070]` 全点 CP / 第一可算 $M_2$・コンパクト $M_2$、`C_k(ℚ, {0,1})` の `Φ_min`/`Φ_short`、$B \times [0,1]$・$B \times B$ 閉商、距離接着積、局所コンパクト・$k_\omega$ な $M_3$（いずれも反例なし／誤り）。
- `[X-0074]` 孤立点列仮定（`A_H` の列閉性により `K_H` に到達不能）。
- `[X-0075]` 散在・有限・閉離散な $E_{\neg\mathrm{CP}}$/$K_H$（必ず $M_1$）。
- `[X-0076]` 逐次空間かつ $A_H$ 稠密（必ず $M_1$）。
- `[X-0077]` $C_k(S_2, \mathbb{R})$ および $C_k(W_I, \mathbb{R})$（可算は距離化可能 $M_1$、非可算 $W_I$ は $\neg M_3$；再検証禁止）。

## これまでの試行（視点：失敗重視）
- **R14-P3（`主張不一致`, conf 0.95）**：全正則閉 $\sigma$-CP 準基を持たず $E_{\neg\mathrm{CP}}$ が無限な $M_3$ 空間の具体構成を求められたが、構成に到達せず同値還元（`[L-0182]`〜`[L-0185]` 相当）にとどまった。また `D-L3` では開近傍 $O$ で切った閉近傍基がなお基であることの確認漏れが軽微欠陥として指摘された。
- **R15-P3（`主張不一致`, conf 0.96）**：主目標の反例構成に未達で、2 つの具体関数空間族の完全除外定理にとどまった。`C_k^{lc}(ℙ, ℝ)` で `[L-0047]` の $\varphi, \Phi$ を使う手法（未採択 `C-R15-16`）は**局所定数関数ゆえ上水準集合 $\{|f - f_0| > 2^{-k}\}$ が clopen になる**点に決定的に依存しており、一般の連続関数空間 $C_k(\mathbb{P}, \mathbb{R})$ ではその上水準集合が開集合（非 clopen）になるため同じ議論がそのままでは破綻している。加えて `C-R15-15` ステップ 5 で $K_n = \emptyset$ の端点漏れ（`b_n` 未定義）が生じた。
- **過去の関数空間攻撃の共通失敗因**：R01〜R08 で $C_k(\mathbb{P}, \mathbb{R})$ に対して試された標準球・箱型球・$\varphi$ 反復球・有限交差球・$L^q$ 測度球・無限縮小列は、`[X-0007]`, `[X-0010]`, `[X-0038]`, `[X-0040]`〜`[X-0042]` で軒並み非 CP 化または非開化している。一方で $\mathbf{0}$ における**任意の**単一 CP 開族 $\mathcal{W}(\mathbf{0})$（$\mathbf{0} \in \operatorname{cl}(W)$ のみ要求）の非存在証明はまだ得られていない。

## まだ答えの出ていない小さな問い
1. $C_k(\mathbb{P}, \mathbb{R})$ において、上水準集合 $\{x \in \mathbb{P} : |f(x)| > 2^{-k}\}$ が非 clopen（単なる開集合）である一般の連続関数 $f$ に対し、`[L-0047]`(1) の $(\varphi, \Phi)$ に代わる交差性質・分離機構は構成できるか、それとも任意の基本開球を含む単一 CP 開族 $\mathcal{W}(\mathbf{0})$ 自体が対角線論法で排除されるか。
2. `[L-0184]`(4) の列閉性から、$C_k^{\mathrm{lc}}(\mathbb{P}, \mathbb{R})$ で $\mathbf{0} \in A_H$ が成立する（仮に再証明できた）としても、稠密部分空間での $A_H$ 性と全体空間 $C_k(\mathbb{P}, \mathbb{R})$ での $\mathbf{0} \in A_H$ の間にどんな障害（点列極限では埋められない非逐次性・閉包保存の破壊点）があるか。
3. もし $\mathbf{0} \notin A_H(C_k(\mathbb{P}, \mathbb{R}))$ を否定証明する場合、任意の単一 CP 開族 $\mathcal{W}(\mathbf{0})$ から $W_\alpha \subseteq B(\mathbf{0}; K_\alpha, r_\alpha)$ をとったとき、$\mathbf{0} \in \operatorname{cl}(W_\alpha)$（$\mathbf{0} \in W_\alpha$ ではない弱さ）のもとで「$f \in \operatorname{cl}(\bigcup W_\alpha) \setminus \bigcup \operatorname{cl}(W_\alpha)$」を作るにはどの種類の連続関数 $f$ が必要か。

## 参照ファイル
- `rounds/R15/cross.json`（結合機会 1：均質性 `[L-0192]`(1) と $C_k(\mathbb{P}, \mathbb{R})$ の結合）
- `rounds/R15/verdicts/C-R15-15.json`（`K_n = ∅` 欠陥の詳細）
- `rounds/R15/drafts/P3.md`、`rounds/R15/verdicts/P3.json`、`rounds/R14/verdicts/P3.json`
- `record/attempts.jsonl`（R14〜R15 の各枠結果）
- `ledger/dead_ends.jsonl`（`X-0007`, `X-0010`, `X-0038`, `X-0040`〜`X-0042`, `X-0050`〜`X-0070`, `X-0074`〜`X-0077`）
- `ledger/proofs/L-0047.md`, `ledger/proofs/L-0146.md`, `ledger/proofs/L-0151.md`, `ledger/proofs/L-0182.md`, `ledger/proofs/L-0184.md`, `ledger/proofs/L-0185.md`, `ledger/proofs/L-0192.md`, `ledger/proofs/L-0194.md`, `ledger/proofs/L-0200.md`
- `literature/SURVEY.md`（背景：Gartside–Reznichenko 2000 ほか）