<ブリーフィング R05-P4>
## 目標

ZFC（Lean `Type 0` 上の位相空間）において $\mathrm{Proj.IsM3}(X) \land \neg\mathrm{Proj.IsM1}(X)$ を満たす反例空間 $X$ を構成すること、または主標的空間群における $\neg\mathrm{Proj.IsM1}$ 判定・$\sigma$-CP 開近傍基を妨げる構造的障害を証明すること。

`[X-0021]`・`[X-0022]` により $M_0$ 空間群（clopen な $\sigma$-CP 開基を持つ $T_3$ 空間）・$F_S = C_k(\mathbb{P}, S)$・$C_{\mathcal{I}_{\mathrm{ctbl}}}(2^\omega, \{0, 1\})$ はすべて $\mathrm{Proj.IsM1}$ として反例候補から除外された。また Heath–Junnila (1981) の同値定理（すべての $M_3$ 空間が $M_1$ $\iff$ $M_1$ 空間のすべての閉部分空間が $M_1$）および Mizokami (1984)（すべての層状 $\mu$-空間は $M_1$）より、反例は必ず**非 $M_0$ かつ非 $\mu$-空間**の領域にある（`Q-0014.md`）。

したがって本枠の主標的は以下の2系統に絞られる：
1. すでに `Proj.IsM3` が確定済みの**非 $M_0$ 関数空間群**：$C_k(\mathbb{P}, \mathbb{R})$（`[L-0047]`；非 $\sigma$-compact Polish 空間 $\mathbb{P} = \mathbb{N}^{\mathbb{N}}$ 上の主要未決空間）、$C_{\mathcal{I}_{\mathrm{ctbl}}}(\mathbb{P}, \mathbb{R})$・$C_{\mathcal{I}_{\mathrm{ctbl}}}(2^\omega, \mathbb{R})$（`[L-0048]`）、$C_{\mathcal{K}_P}(\mathbb{P})$（`[L-0049]`）。
2. これら実数値関数空間群（または既知 $M_1$ 空間）の**非 $M_0$ 閉部分空間**（単調関数・凸部分集合・非 0 次元値域・制限値域・極限条件等；`[L-0005]` よりすべて `Proj.IsM3`）。

探索にあたっては、`[L-0057]`（非 $F_\sigma$-距離化可能性）および `[L-0043]`・`[L-0058]`（連続実数値域のレベル境界集積による標準球族・$\Gamma$-拡大球族の非 CP 性）をてこに、一般の任意の $\sigma$-CP 開近傍基を妨げる障害（あるいは $\neg\mathrm{Proj.IsM1}$ 反例・非 $\mu$-空間性等）を最小限の仮定で探索すること。

**厳禁事項**：
- 下記の公開補題（`[L-0005]`〜`[L-0061]`）の再証明は厳禁（直接引用すること）。
- 除外済み空間（`X-0006, X-0009, X-0015, X-0016, X-0018, X-0020, X-0021, X-0022`）の再検証は厳禁。

## 使える結果（状態つき）

### 形式検証済み（非形式検証済み・形式検証済み。前提として直接利用可）
- `[L-0005]`：$M_3$ 空間（`Proj.IsM3`）の任意部分空間は $M_3$ 空間である。
- `[L-0006]`：$M_1$ 空間（`Proj.IsM1`）は $M_3$ 空間（`Proj.IsM3`）である。

### 非形式検証済み（形式化未着手。前提として直接利用可）
- `[L-0027]`：$M_1$ 空間の $\sigma$-CP 開基 $\mathcal{B}$ の全元が $\overline{B}^X \cap F \subseteq \overline{B \cap F}^F$ を満たせば部分空間 $F$ も $M_1$（特に開部分空間・稠密部分空間は $M_1$）。
- `[L-0030]`：$C_k(\mathbb{P}, \mathbb{R})$ は $T_3$ 空間で可算閉ネットワークを持ち、弧状連結かつ非自明な clopen 集合を持たない。
- `[L-0043]`：$C_k(\mathbb{P}, \mathbb{R})$ において、(1) $f \in \overline{\bigcup_\alpha B(K_\alpha, \varepsilon_\alpha)} \iff \forall M \in \mathcal{K}^*(\mathbb{P}), \forall \delta > 0, \exists \alpha, \forall x \in M \cap K_\alpha, |f(x)| < \varepsilon_\alpha + \delta$；(2) $\varphi$-反復和族 $\{U(K_{b_m}, 1)\}_{m \ge 1}$ は非 CP；(3)(a) $2 \cdot \mathbf{1}_W$（$W = \{x : x(0) \ge 1\}$）では $\mathcal{U}_{\mathrm{box}} = \{B(K_b, 1)\}$ の非 CP 性を反証できない；(3)(b) 共通半径 $\varepsilon^* > 0$・収束点列 $e_m \in K_{\alpha_m}$ ($e_m \to z$)・互いに素な clopen 逃避列 $U_m$（$e_m \in U_m$、$U_m \cap K_{\alpha_k} = \emptyset$ ($k \neq m$)、$z$ の各近傍に有限個を除き含まれる）を許す球族 $\mathcal{U} = \{B(K_\alpha, \varepsilon_\alpha)\}$ は非 CP。
- `[L-0047]`：$C_k(\mathbb{P}, \mathbb{R}) = C_{\mathcal{K}(\mathbb{P})}(\mathbb{P}, \mathbb{R})$ は `Proj.IsM3`、$T_3$、非可算、非 $\sigma$-離散、$\mathbf{0}$ で非第一可算（未検証前提：可算選択）。
- `[L-0048]`：$C_{\mathcal{I}_{\mathrm{ctbl}}}(\mathbb{P}, \mathbb{R})$ および連続レトラクション $\rho(x)(i) = \min(x(i), 1)$ による閉レトラクト埋め込み像 $C_{\mathcal{I}_{\mathrm{ctbl}}}(2^\omega, \mathbb{R})$ はともに `Proj.IsM3`、$T_3$、非可算、非 $\sigma$-離散、全点非第一可算（未検証前提：可算選択・König・Cantor 対角線）。
- `[L-0049]`：空でない完全コンパクト集合 $P \subseteq \mathbb{P} \setminus Q_0$（例 $P = \{1, 2\}^{\mathbb{N}}$）に対する $\mathcal{K}_P = \{K \in \mathcal{K}(\mathbb{P}) : K \cap P \text{ 高々可算}\}$ は $\mathcal{I}_{\mathrm{ctbl}} \subsetneq \mathcal{K}_P \subsetneq \mathcal{K}(\mathbb{P})$ を満たし、$C_{\mathcal{K}_P}(\mathbb{P})$ は `Proj.IsM3`、$T_3$、非可算、非 $\sigma$-離散、全点非第一可算（未検証前提：可算/従属選択等）。
- `[L-0056]`：$X_\Sigma = \Sigma^{\mathbb{N}}$（$\Sigma \in \{\{0, 1\}, \mathbb{N}\}$）上で $C_{\mathcal{K}}(X_\Sigma, \mathbb{R})$ は $T_3$、$\overline{B(f; K, \varepsilon)} = \{g : \forall x \in K, |g(x) - f(x)| \le \varepsilon\}$、平行移動 $g \mapsto g + q$ は同相。一般位相空間 $Z$ の族 $\mathcal{A}$ が CP $\iff \forall y \in Z,\ y \notin \overline{\bigcup\{A \in \mathcal{A} : y \notin \overline{A}\}}$。
- `[L-0057]`：$(2^\omega, \mathcal{I}_{\mathrm{ctbl}}(2^\omega))$、$(\mathbb{P}, \mathcal{I}_{\mathrm{ctbl}}(\mathbb{P}))$、$(\mathbb{P}, \mathcal{K}_P)$ のいずれに対しても $C_{\mathcal{K}}(X, \mathbb{R})$ は $F_\sigma$-距離化可能でない（未検証前提：Baire の範疇定理）。
- `[L-0058]`：上記3空間の $C_{\mathcal{K}}(X_\Sigma, \mathbb{R})$ において、任意の固定 $\varepsilon > 0$ に対し $\Gamma$-拡大球族 $\mathcal{U}_{\Gamma, \varepsilon} := \{B(\mathbf{0}; \Gamma(K), \varepsilon) : K \in \mathcal{K}\}$（$\Gamma(K) = K \cup \{s^\frown 0^\omega : [s] \cap K \neq \emptyset\}$）は CP でない。
- `[L-0061]`：$M_0$ 空間の任意の部分空間は再び $M_0$（したがって `Proj.IsM1` かつ `Proj.IsM3`）。

## 関係する行き止まり

- `[X-0007]`（$C_k(\mathbb{P})$ の標準球族・箱型近傍族の CP 性：偽）：$b_m(i) = 1 + \delta_{i,m}$ と $U_m$ 上で $1 + 1/m$・他で $1$ の関数 $f$ により $\overline{\bigcup B(K_{b_m}, 1)}$ が $f$ を含むが各 $\overline{B(K_{b_m}, 1)}$ に含まれない。
- `[X-0010]`（$\varphi$-反復和族 $\{U(K_{b_m}, 1)\}$ の CP 性：偽）：$\varphi^n(K_{b_m}) = \varphi(K_{b_m})$ の不動点性と連続レトラクション閉包条件により $2 + 1/m$ をとる関数 $f$ で破綻。
- `[X-0011]`（$2 \cdot \mathbf{1}_W$ による $\mathcal{U}_{\mathrm{box}}$ 非 CP 性の反証：不可）：$K_b \cap W \neq \emptyset$ な全 $b$ が固定点 $p_0 = (1, 0^\omega)$ を共有するため 2 値指示関数では反証不能。
- `[X-0012]`（$\mathcal{I}_{\mathrm{ctbl}}$ での $\varphi$ 閉性：偽）：$\varphi(\{\mathbf{1}\}) = \{0, 1\}^{\mathbb{N}} \notin \mathcal{I}_{\mathrm{ctbl}}$。
- `[X-0013]`（$C_k(\mathbb{P}, \{0, 1\})$ の $\{N(\emptyset; \{x\})\}$ の CP 性：偽）：和の閉包に $\mathbf{1}_{\mathbb{P}}$ が入る。
- `[X-0019]`（$F_S$ 上の標準球 $B(\mathbf{0}; K, 1/m)$ への `[L-0027]` 境界保存適用：偽）：定数関数 $1/m$ で境界保存条件が破れる。
- `[X-0021]`（$F_S$、可算 clopen 基 $T_1$ 空間 $M$ に対する $C_k(\mathbb{P}, M)$、および $M_0$ 空間の可算積の閉部分空間からの反例構成：不可能）：すべて $M_0 \subseteq \mathrm{Proj.IsM1}$ であり反例になり得ない。
- `[X-0022]`（$C_{\mathcal{I}_{\mathrm{ctbl}}}(2^\omega, \{0, 1\})$ および $C_{\mathcal{I}_{\mathrm{ctbl}}}(2^\omega, 2^\omega)$ からの反例構成：不可能）：$\Gamma(K)$ による近傍族が CP となり両空間とも $M_0 \subseteq \mathrm{Proj.IsM1}$ かつ $\mu$-空間。
- `[X-0023]`（$C_{\mathcal{K}}(X_\Sigma, \mathbb{R})$ の固定 $\varepsilon$ の $\Gamma$-拡大球族 $\mathcal{U}_{\Gamma, \varepsilon}$ の CP 性：偽）：$f_0(x) = \varepsilon \sum_{k=0}^\infty \min(x(k), 1)2^{-k}$ と $w_j = 1^\frown 0^j{}^\frown 1^\frown 0^\omega$ により $f_0 \in \overline{\bigcup_j U_j} \setminus \bigcup_j \overline{U_j}$ となる。
- **再検証厳禁の除外空間**：`X-0006`（Michael 直線・Heath $V$・$0 < |v|$ 蝶ネクタイ）、`X-0009`（$C_p(\mathbb{P})$）、`X-0015`（$X_3$）、`X-0016`（$X_1, X_4$）、`X-0018`（$C_{\mathcal{K}^{(<n)}}$・局所 $C_p$ 型）、`X-0020`（$(B, \tau_B)$ の誤った $\sigma$-離散判定）、`X-0021`, `X-0022`。

## これまでの試行（視点に沿って）

（最小限視点のため過去の経過詳細は省略し、現在の構造的到達点のみ記す。）
- $M_0$ クラスおよび 0 次元（$\{0, 1\}$ 値）の主要候補群は肯定側へ回収された一方、実数値空間 $C_{\mathcal{K}}(X_\Sigma, \mathbb{R})$ では `[L-0057]`（非 $F_\sigma$-距離化可能性）および `[L-0043]`・`[L-0058]`（連続実数値域のレベル境界集積による標準球・$\Gamma$-球の非 CP 性）が現れている。
- `Q-0014.md` によれば、$C_k(\mathbb{P}, \mathbb{R})$ は非 $\sigma$-compact Polish 空間上の典型的未決空間であり（Tamano 2008 による $M_1$ 決着の真偽は未確認）、$\mathcal{I}_{\mathrm{ctbl}}$・$\mathcal{K}_P$ 上の実数値空間についても既知文献結果はない。

## まだ答えの出ていない小さな問い

1. $C_k(\mathbb{P}, \mathbb{R})$、$C_{\mathcal{I}_{\mathrm{ctbl}}}(\mathbb{P}, \mathbb{R})$、$C_{\mathcal{I}_{\mathrm{ctbl}}}(2^\omega, \mathbb{R})$、$C_{\mathcal{K}_P}(\mathbb{P})$ において、`[L-0043]`・`[L-0058]` のレベル境界集積と `[L-0056]`(3) を拡張し、**任意の** $\sigma$-CP 開近傍基（特に $\mathbf{0}$ におけるそれ）の存在を妨げる一般障害は構成できるか？
2. これら非 $M_0$ 関数空間の**非 $M_0$ 閉部分空間**（単調写像・凸集合・$[0, 1]$ 値等の非 0 次元値域・極限条件）の中に、`[L-0005]` で $M_3$ 性を保ちつつ $\neg\mathrm{Proj.IsM1}$ を示す具体空間はあるか？
3. これら非 $M_0$ 実数値空間の非 $F_\sigma$-距離化可能性（`[L-0057]`）は、非 $\mu$-空間性や $\neg\mathrm{Proj.IsM1}$ へ直結するか？

## 参照ファイル

- **閲覧制限（厳守）**：本スロットの証明者が閲覧できるのは以下の 3 ファイルのみである。
  1. `rounds/R05/briefings/P4.md`（本ブリーフィング）
  2. `problem/SPEC.md`（定義・公理系・解釈）
  3. `literature/requests/Q-0014.md`（Heath–Junnila 同値定理、Mizokami $\mu$-空間結果、関数空間の文献状況）

### 証明者の自己点検チェックリスト（R04 改善提案 #5）
草稿提出前に必ず以下の 5 点を点検すること：
1. **部分空間転用の閉性・制限**：$\mathbb{P}$ 上の補題（`[L-0039]` 等）を $2^\omega$ 等の部分空間へ適用する際は、その部分空間が $\mathbb{P}$ で閉であること（例：$2^\omega = K_{\mathbf{1}}$）と基本円筒の制限を 1 行明記する。
2. **clopen 和の補集合開性・添字範囲**：可算個の clopen 集合の和を clopen と述べるときは補集合の開性（互いに素な開分割等）を明記し、「可算」を扱う主張では空・有限添字を含めて証明するか主張にも「（$\mathbb{N}$ 添字）」を明記する。
3. **基本近傍系公理・近傍基還元**：基本近傍系による位相定義では有限交差による閉性（$N(f; K_1 \cup K_2)$ や $B(f; K_1 \cup K_2, \min(\varepsilon_1, \varepsilon_2))$ 等）を明記し、非第一可算性の証明では一般の可算開近傍基 $\{W_n\}$ からの還元ステップを省略しない。
4. **自己完結定義・余剰注記の排除**：引用補題の契約に含まれない不要な括弧注記を書かず、各補題の「主張・仮定」だけで記号（$\mathbb{P}$、積空間位相など）が自己完結するよう記述する。
5. **基本仕様と誠実さ**：`problem/SPEC.md` §2（`Proj.IsM1`, `Proj.IsM3`）との完全一致、添字オフバイワン、公開補題の再証明禁止、外部前提（Baire の範疇定理・選択公理等）の `unverified_premises` 明記を確認する。
</ブリーフィング R05-P4>
