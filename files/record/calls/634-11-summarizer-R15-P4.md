# ブリーフィング R15-P4

## 目標

【攻撃方向 ID: DIR-D1（枠 P4・別手法・視点: 最小限）】

- **主目標（肯定解決）**：任意の $M_3$ 空間 $(X, \tau)$（`problem/SPEC.md` §2.6 / `Proj.IsM3`）において、障害核 $K_H := X \setminus A_H$ が空である（すなわちすべての点 $p \in X$ が条件 $H(p)$ を満たす）ことを、逐次性や散在性の追加仮定なしに ZFC で証明せよ。これにより `[L-0184]`(1)（$C_{CP} = X$）および `[L-0151]`(1) から主定理 $\forall (X, \tau),\ \mathrm{Proj.IsM3}(X) \implies \mathrm{Proj.IsM1}(X)$ を肯定解決する。
- **副次目標（無条件解決に至らない場合）**：閉部分空間 $\overline{K_H}^X$（`[L-0005]` により $M_3$ 空間）への帰着（$K_H$ が稠密な最小反例空間への還元、$\overline{K_H}^X$ 内の相対 $H(p)$ から周囲空間 $X$ の $H(p)$ への持ち上げ、または非逐次・非散在領域で $K_H = \emptyset$ を与える新たな十分条件）を ZFC で確立せよ。
- **排他範囲**：他枠の孤立点拡大やネットワーク境界 $o_\sigma$ 構成とは独立に、点 $p \in K_H$ の $H(p)$ 構造に集中すること。
- **使用禁止仮定**：`[X-0074]`（孤立点列仮定）、`[X-0075]`（散在 $K_H$・$E_{\neg CP}$ 仮定）、`[X-0076]`（逐次空間かつ $A_H$ 稠密仮定）。

### 共通記号表（厳守）

任意の位相空間 $(X, \tau)$ において以下の記号を固定する（$\overline{S}^X = \mathrm{cl}_X(S)$、$\operatorname{int}_X(S)$ はそれぞれ $X$ での閉包・内部、CP は閉包保存）。

- **$H(p)$**：単一の CP 開族 $\mathcal{W}(p) \subseteq \tau$ が存在し、$\forall W \in \mathcal{W}(p),\, p \in \overline{W}^X$ かつ $\forall O \in \tau,\, (p \in O \implies \exists W \in \mathcal{W}(p),\, W \subseteq O)$ を満たすこと。
- **$A_H$**：$A_H := \{a \in X : H(a)\}$。
- **$K_H$**：$K_H := X \setminus A_H$（障害核）。
- **$C_{CP}$**：$C_{CP} := \{a \in X : a \text{ は } X \text{ において単一 CP 開近傍基 } \mathcal{U}(a) \subseteq \tau \text{ を持つ}\}$。
- **$E_{\neg CP}$**：$E_{\neg CP} := X \setminus C_{CP}$。
- **$R(X)$**：$R(X) := X \setminus \bigcup \{W \in \tau : I(W)\}$（残余核。ここで $I(A)$ は、$X$ の $\sigma$-CP 開族 $\mathcal{B} \subseteq \tau$ が存在し $\forall x \in A,\, \forall U \in \tau\, (x \in U \implies \exists B \in \mathcal{B},\, x \in B \subseteq U)$ を満たすこと）。
- **$E_{\mathrm{int}}(\mathcal{C})$**：閉 CP 族 $\mathcal{C}$ に対し $E_{\mathrm{int}}(\mathcal{C}) := \{p \in X : p \in \overline{\bigcup \{\operatorname{int}_X(Q) : Q \in \mathcal{C},\, p \in Q \setminus \overline{\operatorname{int}_X(Q)}^X\}}^X\}$。

### 草稿作成時の必須点検

1. **3 端点チェック**：集合族 $\mathcal{F}$ を扱う際は $\mathcal{F} = \emptyset$、$X = \emptyset \land \mathcal{F} = \{\emptyset\}$、$X \neq \emptyset \land \mathcal{F} = \emptyset$ の 3 ケースを区別して確認し、$X = \emptyset$ を $\mathcal{F} = \emptyset$ の特殊例として一括処理しないこと。また結論に含まれる開性・閉性・正則閉性などの各属性も 1 行ずつ明示すること。
2. **引用補題の仮定型照合**：単一 CP 族と $\sigma$-CP 族の違いなど、引用補題の仮定の型を適用箇所で 1 対 1 照合すること。
3. **内部補題の主張外依存禁止**：各内部補題 `D-Lk` は他の補題の証明内部の構成に依存せず、主張文のみから独立に使える形で記述すること。
4. **部分結果の明示**：追加仮定を導入する場合は冒頭で部分結果と明記し、その仮定が障害核 $K_H$ を空または退化させないか点検すること。

## 使える結果（状態つき）

### 形式検証済み（非形式検証済み / 形式検証済み）

- **`[L-0005]`**：$M_3$ 空間 $(X, \tau)$ の任意の部分空間 $(Y, \tau_Y)$ は $M_3$ 空間である。
- **`[L-0007]`**：$M_3$ 空間 $(X, \tau)$ には、閉集合 $F$ と $n \in \mathbb{N}$ に開集合 $G(F, n) \in \tau$ を対応させる閉層化が存在し、(1) $F \subseteq G(F, n+1) \subseteq G(F, n)$、(2) $F_1 \subseteq F_2 \implies G(F_1, n) \subseteq G(F_2, n)$、(3) $F = \bigcap_n G(F, n) = \bigcap_n \overline{G(F, n)}^X$、(4) 任意の閉集合 $F$ と $x \in X \setminus F$ に対しある $n$ で $x \notin \overline{\bigcup_{y \in F} G(\{y\}, n)}^X$ を満たす。
- **`[L-0013]`**：任意の $M_3$ 空間は完全正規（全開集合が $F_\sigma$ かつ正規）であり、単調正規である。
- **`[L-0035]`**：任意の $M_3$ 空間は $\sigma$-離散閉ネットワーク $\mathcal{N} = \bigcup_{r \in \mathbb{N}} \mathcal{N}_r$ を持つ。

### 非形式検証済み（非形式検証済み / 形式未着手）

- **`[L-0024]`**：任意の $M_3$ 空間は集団正規（任意の離散閉族 $\{F_\alpha\}$ と開包摂族 $F_\alpha \subseteq W_\alpha$ に対し離散開族 $F_\alpha \subseteq U_\alpha \subseteq W_\alpha$ が存在）。
- **`[L-0073]`**：$M_3$ 空間 $(X, \tau)$ と**単一の閉 CP 族** $\mathcal{B}$ に対し、各 $D_n$ が閉離散部分空間となる列 $\{D_n\}_{n \in \mathbb{N}}$ が存在し、$D := \bigcup_n D_n$ は $X$ で稠密かつすべての $B \in \mathcal{B}$ で $\overline{B \cap D}^X = B$ を満たす。
- **`[L-0129]`**(1)：$T_3$ 空間が $M_2$ であることと、減少・推移的開近傍割当列 $\{V_n\}_{n \in \mathbb{N}}$（$V_{n+1}(z) \subseteq V_n(z)$、$z' \in V_n(z) \implies V_n(z') \subseteq V_n(z)$、かつ任意の閉集合 $K$ と $p \in X \setminus K$ に対しある $n$ で $p \notin \overline{\bigcup_{z \in K} V_n(z)}^X$）の存在は同値。
- **`[L-0146]`**：任意の $M_3$ 空間は $M_2$ 空間であり、`[L-0129]`(1) の減少推移的開近傍割当列および閉集合からなる $\sigma$-CP 準基を持つ。
- **`[L-0151]`**(1)：$M_3$ 空間 $(X, \tau)$ で $C_{CP} = X$ ならば $(X, \tau)$ は $M_1$ 空間であり正則閉 $\sigma$-CP 準基を持つ。
- **`[L-0182]`**：任意の $M_3$ 空間の任意の点 $p \in X$ は、単一の CP 閉近傍基 $\mathcal{B}$ を持つ。
- **`[L-0183]`**：$M_3$ 空間 $(X, \tau)$ の閉集合 $K \subseteq X$ と点 $p \in X$ が $K \setminus \{p\} \subseteq A_H$ かつ $p \in \overline{K \setminus \{p\}}^X$ を満たすならば $p \in A_H$ である。さらに $p \in \operatorname{int}_X(K)$ ならば $p \in C_{CP}$ である。
- **`[L-0184]`**：任意の $M_3$ 空間 $(X, \tau)$ において、(1) $\operatorname{int}_X(A_H) \subseteq C_{CP} \subseteq A_H$（同値に $K_H \subseteq E_{\neg CP} \subseteq \overline{K_H}^X$）、(2) 任意の閉集合 $F \subseteq X$ と $p \in K_H \cap F$ に対し $p \in \overline{F \setminus \{p\}}^X \implies p \in \overline{(K_H \cap F) \setminus \{p\}}^X$、(3) $K_H$ は孤立点を持たない、(4) $A_H$ は $X$ で列閉である。
- **`[L-0185]`**：$M_3$ 空間 $(X, \tau)$ において、(1) 逐次かつ $A_H$ 稠密ならば $M_1$、(2) $E_{\neg CP}$ または $K_H$ が散在ならば $M_1$、(3) 非 $M_1$ ならば $K_H$ は空でなく無孤立点ゆえ無限であり、正則閉 $\sigma$-CP 準基を持たない。

## 関係する行き止まり

- **`[X-0074]`**：任意の $M_3$ 空間で $E_{\mathrm{int}}(\mathcal{C})$ の各点へ収束する孤立点列が存在するという仮定は偽（反例：$X = \mathbb{R}$ 上の閉 CP 族 $\mathcal{C} = \{\{0\} \cup [1/(k+1), 1/k] : k \ge 1\}$）。さらに `[L-0184]`(4) より孤立点列の極限は必ず $A_H$ に属するため、この仮定は $K_H$ に原理的に到達できない。
- **`[X-0075]`**：$E_{\neg CP}$ または $K_H$ が有限・閉離散・散在である非 $M_1$ の $M_3$ 空間は存在しない（`[L-0184]`(1)(3)・`[L-0185]`(2) により必ず $K_H = \emptyset$・$M_1$ となる）。
- **`[X-0076]`**：逐次空間かつ $A_H$ が稠密である非 $M_1$ の $M_3$ 空間は存在しない（`[L-0184]`(4)・`[L-0185]`(1) により必ず $A_H = X$・$M_1$ となる）。

## これまでの試行（視点に沿って）

（最小限の視点のため、探索の経緯は省略する。上記の目標・使える結果・行き止まりのみを前提として独立に検討せよ。）

## まだ答えの出ていない小さな問い

1. 任意の $M_3$ 空間 $(X, \tau)$ において、閉部分空間 $Y := \overline{K_H}^X$ 上で相対的に定義した障害核 $K_H(Y)$ と元の $K_H(X)$ の関係はどうなるか（特に $p \in Y$ が $Y$ で相対 $H(p)$ を満たすとき、周囲空間 $X$ の $H(p)$ へ持ち上げられるか）。
2. `[L-0182]` の単一 CP 閉近傍基 $\mathcal{B}(p)$、および `[L-0073]` の同時稠密 $\sigma$-閉離散集合 $D = \bigcup_n D_n$ を $p \in K_H$ 周りに適用したとき、$D \cap K_H$ 上の点たちの局所構造はどのような制約を受けるか。
3. $K_H \neq \emptyset$ を仮定したとき、無孤立点かつ任意の閉集合 $F$ 上で自己集積する（`[L-0184]`(2)(3)）という性質と、$M_3$ 空間の $\sigma$-離散閉ネットワーク（`[L-0035]`）・集団正規性（`[L-0024]`）・減少推移的開近傍割当列（`[L-0129]`, `[L-0146]`）の間に矛盾は生じるか。

## 参照ファイル

- 仕様書：`problem/SPEC.md`
- 台帳本体：`ledger/ledger.jsonl`
- 行き止まり一覧：`ledger/dead_ends.jsonl`
- 主要補題の証明：`ledger/proofs/L-0073.md`, `ledger/proofs/L-0129.md`, `ledger/proofs/L-0146.md`, `ledger/proofs/L-0151.md`, `ledger/proofs/L-0182.md`, `ledger/proofs/L-0183.md`, `ledger/proofs/L-0184.md`, `ledger/proofs/L-0185.md`
