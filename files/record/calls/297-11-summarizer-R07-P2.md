<ブリーフィング R07-P2>
## 目標

非 $M_0$ かつ `Proj.IsM3` を満たす実数値関数空間群
$$Z \in \bigl\{C_k(\mathbb{P}, \mathbb{R})\ ([\mathrm{L\text{-}0047}]),\ C_{\mathcal{I}_{\mathrm{ctbl}}}(\mathbb{P}, \mathbb{R})\ ([\mathrm{L\text{-}0048}]),\ C_{\mathcal{I}_{\mathrm{ctbl}}}(2^\omega, \mathbb{R})\ ([\mathrm{L\text{-}0048}]),\ C_{\mathcal{K}_P}(\mathbb{P})\ ([\mathrm{L\text{-}0049}])\bigr\}$$
および値域制限閉部分空間 $F_{[0, 1]} := \{f \in Z : \forall x \in X,\ f(x) \in [0, 1]\}$（`[L-0092]`）を対象に、残余のギャップ A（下限半径 $r_j$ と上界半径 $R$ の乖離 $r_j < R$）を突破して $\neg\mathrm{Proj.IsM1}(Z)$ または $\neg\mathrm{Proj.IsM1}(F_{[0, 1]})$ を ZFC で証明できるか、あるいは逆にこれらの空間群に対して `[L-0085]`・`[L-0086]` 型の枠組みや特定の $\sigma$-CP 構成が破綻しない条件／`Proj.IsM1` が成り立つ条件を確定すること。

とくに、単元集合 $\{x\}$ のみの近傍 $U_x$ に限った議論や固定半径 $\Gamma$-拡大球族の非 CP 性は既に確定・障害化しているため、次の未決領域について真偽を詰めることが課題となる：
1. `[L-0085]` が保証する「$[z_0|_k]$ 内の任意の非単元コンパクト集合 $K \in \mathcal{K}$（収束列・高次 CB 階数集合・多点集合等）に対する $U_K \in \mathcal{C}_j$ の一様制御」の活用可否。
2. 多半径 $R$ の同時運用や比 $R/r_j$ を制御するスケーリング・凸化論法の有効性。
3. $\mathbf{0}$ 以外の点、または大域的 $\sigma$-CP 開基条件（`[L-0076]`(2) の (i)/(ii) を含む）における `Proj.IsM1` の成否。

## 使える結果（状態つき）

### 形式検証済み
- `[L-0002]`（非形式検証済み / 形式検証済み）：任意の $M_3$ 空間は $T_3$ 空間である。
- `[L-0005]`（非形式検証済み / 形式検証済み）：$M_3$ 性（`Proj.IsM3`）は任意の部分空間へ遺伝する。
- `[L-0006]`（非形式検証済み / 形式検証済み）：任意の $M_1$ 空間は $M_3$ 空間である。
- `[L-0007]`（非形式検証済み / 形式検証済み）：$M_3$ 空間における減少単調閉層化写像 $G(F, n)$ の存在。
- `[L-0013]`（形式検証済み / 検証済み）：任意の $M_3$ 空間は完全正規かつ単調正規である。

### 非形式検証済み（形式化は未着手）
**対象空間の基本性質**
- `[L-0047]`：$C_k(\mathbb{P}, \mathbb{R}) = C_{\mathcal{K}(\mathbb{P})}(\mathbb{P}, \mathbb{R})$ は位相が一致し、非可算・非 $\sigma$-離散・$\mathbf{0}$ で非第一可算な $T_3$ 空間かつ `Proj.IsM3`。
- `[L-0048]`：$C_{\mathcal{I}_{\mathrm{ctbl}}}(\mathbb{P}, \mathbb{R})$ および閉レトラクト埋め込み先の $C_{\mathcal{I}_{\mathrm{ctbl}}}(2^\omega, \mathbb{R})$ はともに `Proj.IsM3`・非可算・非 $\sigma$-離散・全点非第一可算・$T_3$。
- `[L-0049]`：$P \subseteq \mathbb{P} \setminus Q_0$（非空完全コンパクト）に対する $C_{\mathcal{K}_P}(\mathbb{P})$ は `Proj.IsM3`・非可算・非 $\sigma$-離散・全点非第一可算・$T_3$。
- `[L-0057]`：$(2^\omega, \mathcal{I}_{\mathrm{ctbl}}(2^\omega)), (\mathbb{P}, \mathcal{I}_{\mathrm{ctbl}}(\mathbb{P})), (\mathbb{P}, \mathcal{K}_P)$ の空間 $C_{\mathcal{K}}(X, \mathbb{R})$ は $F_\sigma$-距離化可能でない。
- `[L-0092]`：上記 4 空間の閉部分空間 $F_{[0, 1]}$ は非 $M_0$・弧状連結・`Proj.IsM3` であり、$0 < \varepsilon \le 1/2$ で $\mathcal{U}_{\Gamma, \varepsilon}|_{F_{[0, 1]}}$ は非 CP。

**CP / $\sigma$-CP 近傍基・非 CP 判定**
- `[L-0043]`：$C_k(\mathbb{P}, \mathbb{R})$ での連続レトラクション閉包条件 (1)、$\varphi$-反復和族の非 CP 性 (2)、2値遮断不能性 (3a) と逃避列非 CP 条件 (3b)。
- `[L-0055]`・`[L-0056]`：$\Gamma(K)$ のイデアル内閉性、`[L-0056]`(2) 閉球の記述、および (3) $y \notin \overline{\bigcup\{A \in \mathcal{A} : y \notin \overline{A}\}}$ による CP 特徴付け。
- `[L-0058]`：$(\mathbb{P}, \mathcal{I}_{\mathrm{ctbl}}), (2^\omega, \mathcal{I}_{\mathrm{ctbl}}), (\mathbb{P}, \mathcal{K}_P)$ 上の $C_{\mathcal{K}}(X_\Sigma, \mathbb{R})$ で固定半径 $\mathcal{U}_{\Gamma, \varepsilon}$ は非 CP。
- `[L-0084]`：$\mathbf{0}$ の開近傍 $U$ と $r > 0$ に対し $K_r(U) := \{x \in X : \forall g \in U, |g(x)| \le r\} \in \mathcal{K}$、$U \subseteq B(\mathbf{0}; K, r) \implies K \subseteq K_r(U)$、および $f \in \overline{U} \implies \forall x \in K_r(U), |f(x)| \le r$。
- `[L-0085]`：収束列閉性 $(*)$ を満たす上記 4 空間で $\mathbf{0}$ が $\sigma$-CP 開近傍基 $\bigcup_n \mathcal{B}_n$ を持つならば、$\forall z \in X, \forall R > 0, \exists n, k, \forall K \in \mathcal{K}\ (K \subseteq [z|_k] \implies \exists U_K \in \mathcal{B}_n,\ U_K \subseteq B(\mathbf{0}; K, R))$。
- `[L-0086]`：$\mathbf{0}$ の $\sigma$-CP 開近傍基は、各 $\mathcal{C}_j$ が CP で共通下限半径 $r_j > 0$（$\forall U \in \mathcal{C}_j, \exists L_U \in \mathcal{K},\ B(\mathbf{0}; L_U, r_j) \subseteq U$）を持つ分解 $\bigcup_{j \in \mathbb{N}} \mathcal{C}_j$ へ細分可能。
- `[L-0087]`：$Z = C_{\mathcal{K}}(X, \mathbb{R})$ で列 $\{U_m\}$、$\varepsilon^* > 0$、$z \in X$、$e_m \in W_m \cap K_{\varepsilon^*}(U_m)$、$B(\mathbf{0}; L_m, \varepsilon^*) \subseteq U_m$、片側逃避 $W_k \cap L_m = \emptyset\ (k < m)$、$W_m \to z$ を満たせば $\{U_m\}$ は非 CP。

**大域還元・対比用 $M_0 / M_1$ 空間**
- `[L-0033]`・`[L-0035]`・`[L-0076]`：$M_3 \land \neg M_1$ ならば (i) CP 開近傍基を持たない点が存在、または (ii) 任意の $\sigma$-離散閉ネットワーク $\mathcal{N}$ のある元 $N$ の境界 $\operatorname{Bd}(N)$ が $\sigma$-CP 閉近傍基を持たない。
- `[L-0093]`：$F_{\mathrm{prod}} = \{t \cdot g : t \in [0, 1], g \in C(2^\omega, \{0, 1\})\} \subseteq C_{\mathcal{I}_{\mathrm{ctbl}}}(2^\omega, \mathbb{R})$ は非 $M_0$・弧状連結・`Proj.IsM3` かつ `Proj.IsM1`。
- `[L-0044]`, `[L-0061]`, `[L-0066]`, `[L-0068]`, `[L-0071]`, `[L-0072]`, `[L-0098]`：$\{0, 1\}$ 値空間・可算 clopen 基空間上の $C_k / C_{\mathcal{I}_{\mathrm{ctbl}}}$ とその可算積・任意部分空間はすべて $M_0 \subseteq \mathrm{Proj.IsM1}$。

## 関係する行き止まり

- **`[X-0034]`（Barrier 1: $r_j < R$ での単元近傍制御の破綻）**：`[L-0085]` を単元 $\{e_m\}$ にのみ適用し、$0 < r < R$ で $L_m = \{y_0, \dots, y_m\} \to z$ と $U_m = B(\mathbf{0}; \{e_m\}, R) \cap B(\mathbf{0}; L_m, r)$ をとると、前後逃避や $e_m \in K_R(U_m)$ を満たすにもかかわらず、`[L-0087]` に反して $\{U_m\}$ は CP となる（任意の無限 $S \subseteq \mathbb{N}$ で $f \in \overline{\bigcup_{m \in S} U_m}$ ならば $\forall k, |f(y_k)| \le r$ より $|f(z)| \le r < R$ が強制され $(1 - \theta)f \in U_m$ で近似できるため）。
- **`[X-0035]`（Barrier 2: 非凸近傍での $K_r(U_m) = \emptyset$ 回避の破綻）**：殻 $S_m$ 内の 3 枝 $W_m, Y_m, Z_m$ を用いた非凸開近傍 $U_m = B(\mathbf{0}; \{e_m\}, R) \cap (B(\mathbf{0}; \{z\}, r) \cup \{g : g(y_m) > 0.9R \land g(w_m) < -0.9R\})$ は全 $m$ で $K_r(U_m) = \emptyset$ だが、コンパクト集合 $M = \{z\} \cup \{y_m, w_m : m \in S, m \ge M_1\}$ 上での $f$ の連続性（$|g(y_m) - g(w_m)| < 0.4R$ と $> 1.8R$ の矛盾）が $|f(z)| \le r < R$ を強制し、やはり CP となる。
- **`[X-0036]`（$F_{[0, 1]}$ の固定半径 $\Gamma$-拡大球族）**：`[L-0092]` により $0 < \varepsilon \le 1/2$ で $\mathcal{U}_{\Gamma, \varepsilon}|_{F_{[0, 1]}}$ は非 CP（`[X-0023]`/`[L-0058]` の部分空間版）。ただし単一族の破綻は全 $\sigma$-CP 開近傍基の非存在を直ちには含意しない。
- **`[X-0033]`（非 $M_0$・弧状連結・`Proj.IsM3` だけの不足）**：`[L-0093]` の $F_{\mathrm{prod}}$ はこれらの性質をすべて満たしつつ `Proj.IsM1` となる。
- **`[X-0021]`, `[X-0022]`, `[X-0032]`（$\{0, 1\}$ 値空間等の $M_0$ 崩壊）**：$Y_{\mathrm{ctbl}} = C_{\mathcal{I}_{\mathrm{ctbl}}}(\mathbb{P}, \{0, 1\})$ 等はすべて $M_0$ であり反例になり得ない。
- **`[X-0009]`, `[X-0018]`（有限 CB 階数イデアル等の非 $M_3$ 性）**：`[L-0041]`, `[L-0045]` により `Proj.IsM3` 自体が成り立たない。

## これまでの試行（視点に沿って）

反例候補として多くの空間が $M_0$ に崩壊（`[L-0044]`, `[L-0072]`, `[L-0098]`）あるいは $M_1$ と判明（`[L-0093]`）する中、実数値関数空間 $Z$ 4種と $F_{[0, 1]}$ は「非 $M_0$・非 $F_\sigma$-距離化可能・`Proj.IsM3`」を維持して残った最有力対象である（`[L-0047]`–`[L-0049]`, `[L-0057]`, `[L-0092]`）。

$\mathbf{0}$ における $\sigma$-CP 開近傍基の否定に向けた部分成功として、`[L-0084]`–`[L-0087]` の枠組みが得られた。すなわち、`[L-0086]` で各 CP 層 $\mathcal{C}_j$ に共通下限半径 $r_j > 0$ を割り当て、`[L-0085]` で任意の $z, R > 0$ に対し $[z|_k]$ 内の全コンパクト $K \in \mathcal{K}$ を半径 $R$ で一様制御する $U_K \in \mathcal{C}_j$ を取り、`[L-0087]` で共通半径 $\varepsilon^*$ の片側逃避列を非 CP 化できる。しかし、この 3 補題を単元 $\{e_m\}$ のみ・単一組 $(r_j, R)$ で結合すると $r_j < R$（ギャップ A）が残り、`[X-0034]`・`[X-0035]` が示す通り、$f \in \overline{\bigcup U_m}$ 上で $|f(z)| \le r_j < R$ が強制されて $\{U_m\}$ が CP に戻る障害が発生している。

他方、`[L-0056]`(2) により平行移動は同相であり、大域的 $M_1$ 性に関しては `[L-0076]`(2) が「CP 開近傍基の不在」または「$\sigma$-離散閉ネットワーク元の境界の $\sigma$-CP 閉近傍基の不在」への明確な還元を与えている。

## まだ答えの出ていない小さな問い

1. `[L-0085]` が与える $[z_0|_k]$ 内の**非単元コンパクト集合** $K \in \mathcal{K}$（例えば $z_0$ への収束列 $\{e_m\} \cup \{z_0\}$ や多点集合、あるいは $K \subseteq [z_0|_k]$ に対する $U_K \in \mathcal{C}_j$）を用いたとき、`[X-0034]`・`[X-0035]` の「$|f(z)| \le r_j < R$ 強制」を回避して $\overline{\bigcup U_{K_m}}$ と $\bigcup \overline{U_{K_m}}$ を分離できるか。
2. 単一の $R$ ではなく複数の $R$（例えば $R \to 0$ やスケーリング $r_j \ll R$、あるいは $U_K$ の凸性・有界性・$F_{[0, 1]}$ の非負性 $[0, 1]$）を用いると、`[L-0085]`–`[L-0087]` 型の障害を突破できるか、あるいは逆にこれらの空間で $\mathbf{0}$ の $\sigma$-CP 開近傍基を構成できてしまうか。
3. $C_k(\mathbb{P}, \mathbb{R})$ における `Proj.IsM1` の真偽、および $Z$ や $F_{[0, 1]}$ について $\mathbf{0}$ 以外の点や `[L-0076]`(2)(ii) の境界条件（$\operatorname{Bd}(N)$ の $\sigma$-CP 閉近傍基）が $M_1$ 性・非 $M_1$ 性のどちら側へ決着するか。

## 参照ファイル

- `problem/SPEC.md`
- `ledger/ledger.jsonl`（特に `[L-0047]`–`[L-0049]`, `[L-0057]`, `[L-0058]`, `[L-0076]`, `[L-0084]`–`[L-0087]`, `[L-0092]`, `[L-0093]`, `[L-0098]`）
- `ledger/dead_ends.jsonl`（特に `X-0021`–`X-0023`, `X-0032`–`X-0036`）
- 既定着補題の詳細証明：`ledger/proofs/L-0047.md`, `ledger/proofs/L-0048.md`, `ledger/proofs/L-0049.md`, `ledger/proofs/L-0057.md`, `ledger/proofs/L-0058.md`, `ledger/proofs/L-0076.md`, `ledger/proofs/L-0084.md`, `ledger/proofs/L-0085.md`, `ledger/proofs/L-0086.md`, `ledger/proofs/L-0087.md`, `ledger/proofs/L-0092.md`, `ledger/proofs/L-0093.md`
</ブリーフィング R07-P2>