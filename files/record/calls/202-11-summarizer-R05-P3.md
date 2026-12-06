<ブリーフィング R05-P3>
## 目標
`problem/SPEC.md` の定義の下で、空間
$$Y_{\mathrm{ctbl}} := C_{\mathcal{I}_{\mathrm{ctbl}}}(\mathbb{P}, \{0, 1\})$$
（$\mathbb{P} := \mathbb{N}^{\mathbb{N}}$、$\mathcal{I}_{\mathrm{ctbl}}(\mathbb{P}) := \{K \in \mathcal{K}(\mathbb{P}) : K\text{ は高々可算}\}$、基本開近傍 $N(f; K) := \{g \in C(\mathbb{P}, \{0, 1\}) : \forall x \in K,\ g(x) = f(x)\}$）が `Proj.IsM1` を満たすか否かを判定・証明すること。

`[L-0048]` により、$Y_{\mathrm{ctbl}}$ はすでに **`Proj.IsM3`（非可算・非 $\sigma$-離散・全点非第一可算・$T_3$）が確定**している。したがって本枠では、次のどちらか一方に決着をつける：
- **(a) $\neg\mathrm{Proj.IsM1}(Y_{\mathrm{ctbl}})$ の証明**：主定理の否定 $(\neg P)$ を確立する（**ZFC 内で成立するか、CH 等の独立性の有無も厳密に点検すること**）。
- **(b) $\mathrm{Proj.IsM1}(Y_{\mathrm{ctbl}})$ の証明**：`[L-0059]`(2) による $M_0 / M_1$ 肯定構成等で決着させ、反例候補から除外する。

`literature/requests/Q-0014.md` の通り、$\mathcal{I}_{\mathrm{ctbl}}$ の記号・定理は Tamano (2022) 等の外部文献で未確認であり、自力で決着すべき対象である。

## 使える結果（状態つき）
以下は公開主張であり、前提として直接参照できる（**再証明厳禁**）。

**形式検証済み**
- **`[L-0005]`**（非形式検証済み／形式検証済み）：`Proj.IsM3` は任意の部分空間へ遺伝する。
- **`[L-0006]`**（非形式検証済み／形式検証済み）：任意の $M_1$ 空間（`Proj.IsM1`）は $M_3$ 空間（`Proj.IsM3`）である。

**非形式検証済み（形式: 未着手）**
- **`[L-0039]`**（非形式検証済み／未着手）：$\mathbb{P} = \mathbb{N}^{\mathbb{N}}$ において、(1) 基本円筒 $[s]$（$s \in \mathbb{N}^{<\mathbb{N}}$）は clopen な可算開基をなし、$[s] \cap [t] \neq \emptyset$ なら一方が他方を含む；(2)（clopen 分離）閉 $F \subseteq$ 開 $W \implies \exists$ clopen $V,\ F \subseteq V \subseteq W$；(3) $K \subseteq \mathbb{P}$ がコンパクト $\iff K$ は閉かつ $\exists b \in \mathbb{N}^{\mathbb{N}},\ K \subseteq K_b := \prod_i \{0, \dots, b(i)\}$。
- **`[L-0040]`**（非形式検証済み／未着手）：$\mathbb{P}$ のコンパクトイデアル $\mathcal{K}$ に対し、$C_{\mathcal{K}}(\mathbb{P}, \mathbb{R})$ は $T_3$・非可算・非 $\sigma$-離散・$\mathbf{0}$ 非第一可算であり、対写像 $(\varphi, \Phi)$ の存在から `Proj.IsM3` が導かれる。
- **`[L-0042]`**（非形式検証済み／未着手）：(1) $\mathcal{I}_{\mathrm{ctbl}}(\mathbb{P})$ は単元集合を含み有限合併・閉集合交わりで閉じ、$C_{\mathcal{I}_{\mathrm{ctbl}}}(\mathbb{P}, \mathbb{R})$ は $\tau_p \subsetneq \tau_{\mathcal{I}_{\mathrm{ctbl}}} \subsetneq \tau_k$ を満たす有効な $T_3$ 位相空間である；(2) 累積最大値箱型写像 $\varphi$ は $\mathcal{I}_{\mathrm{ctbl}}$ 内に閉じない（$\varphi(\{\mathbf{1}\}) = 2^\omega \notin \mathcal{I}_{\mathrm{ctbl}}$）。
- **`[L-0048]`**（非形式検証済み／未着手；未検証前提：点列コンパクト性・Cantor 対角線論法・König の補題・可算選択）：(1) $C_{\mathcal{I}_{\mathrm{ctbl}}}(\mathbb{P}, \mathbb{R})$ は `Proj.IsM3`・非可算・非 $\sigma$-離散・全点非第一可算な $T_3$ 空間；(2) 閉レトラクト埋め込み $C_{\mathcal{I}_{\mathrm{ctbl}}}(2^\omega, \{0, 1\}) \hookrightarrow Y_{\mathrm{ctbl}}$ が成り立ち、$Y_{\mathrm{ctbl}}$ は $C_{\mathcal{I}_{\mathrm{ctbl}}}(\mathbb{P}, \mathbb{R})$ の閉部分空間として `Proj.IsM3` を満たす（離散 $\{0, 1\}$ 上の $\mathcal{I}_{\mathrm{ctbl}}$-開位相と部分空間位相は一致）。
- **`[L-0055]`**（非形式検証済み／未着手）：$X_\Sigma \in \{2^\omega, \mathbb{P}\}$ 上の $\Gamma(K) := K \cup \{s^\frown 0^\omega : s \in \Sigma^{<\mathbb{N}},\ [s] \cap K \neq \emptyset\}$ は、(1) $K \subseteq \Gamma(K) \subseteq K \cup Q_0(\Sigma)$ かつコンパクト、(2) $\Gamma(\Gamma(K)) = \Gamma(K)$、(3) $\mathcal{I}_{\mathrm{ctbl}}(2^\omega), \mathcal{I}_{\mathrm{ctbl}}(\mathbb{P})$ 内で閉じる。
- **`[L-0056]`**（非形式検証済み／未着手）：(1) $C_{\mathcal{K}}(X_\Sigma, \{0, 1\})$ は $T_3$ で各 $N(f; K)$ は clopen、各 $A \in \mathrm{CO}(X_\Sigma)$ に対し $T_A(B) := B \triangle A$ は同相写像；(2) $\mathbb{R}$ 値空間の閉包公式と並進同相；(3) 位相空間の族 $\mathcal{A}$ が CP $\iff \forall y,\ y \notin \overline{\bigcup \{A \in \mathcal{A} : y \notin \overline{A}\}}$。
- **`[L-0059]`**（非形式検証済み／未着手；$\mathbf{0} = \emptyset \in \mathrm{CO}(\mathbb{P})$ と同一視）：$\mathcal{F}_{\mathrm{cyl}} := \{\bigcup_{i=1}^r [s_i] : r \in \mathbb{N},\ s_i \in \mathbb{N}^{<\mathbb{N}}\}$ とおく。
  1. $\mathcal{F}_{\mathrm{cyl}}$ は可算かつ $Y_{\mathrm{ctbl}}$ で稠密である。
  2. $\emptyset$ が $N(\emptyset; L)$（$L \in \mathcal{I}_{\mathrm{ctbl}}(\mathbb{P})$）型の $\sigma$-CP 近傍基 $\mathcal{U} = \bigcup_{n \in \mathbb{N}} \mathcal{U}_n$ を持つならば、$\bigcup_{A \in \mathcal{F}_{\mathrm{cyl}}, n \in \mathbb{N}} T_A(\mathcal{U}_n)$ は $Y_{\mathrm{ctbl}}$ の $\sigma$-CP clopen 開基をなし、$Y_{\mathrm{ctbl}}$ は $M_0$ 空間（よって `Proj.IsM1` かつ `Proj.IsM3`）となる。
  3. 一般に、$\emptyset$ が任意の開集合からなる $\sigma$-CP 開近傍基 $\mathcal{U} = \bigcup_{n \in \mathbb{N}} \mathcal{U}_n$ を持つならば、各 $(n, W) \in \mathbb{N} \times \mathrm{CO}(\mathbb{P})$ に $K_{n, W} \in \mathcal{I}_{\mathrm{ctbl}}(\mathbb{P})$ が存在し、任意の $K \in \mathcal{I}_{\mathrm{ctbl}}(\mathbb{P})$ に対しある $n \in \mathbb{N}$ と $L \in \mathcal{I}_{\mathrm{ctbl}}(\mathbb{P})$ が存在して
     $$\forall W \in \mathrm{CO}(\mathbb{P}),\quad (W \cap K \neq \emptyset \implies W \cap K_{n, W} \cap L \neq \emptyset)$$
     が成り立つ。
- **`[L-0060]`**（非形式検証済み／未着手；未検証前提：Baire の範疇定理）：$Y_0, Y_1 \subseteq \mathbb{P}$ が非可算で $Y_0$ が非空基本円筒 $[t_0]$ で稠密なら、任意の割当 $z \in Y_0 \cup Y_1 \mapsto L_z \in \mathcal{I}_{\mathrm{ctbl}}(\mathbb{P})$ に対し、$x \notin L_y$ かつ $y \notin L_x$ を満たす $x \in Y_0,\ y \in Y_1$ が存在する。

## 関係する行き止まり
- **`[X-0021]`**：$F_S = C_k(\mathbb{P}, S)$、可算 clopen 基を持つ $T_1$ 空間 $M$ に対する $C_k(\mathbb{P}, M)$、および $M_0$ 空間の可算積の部分空間に $\neg\mathrm{Proj.IsM1}$ 反例が存在するという主張は偽である。すべて $M_0 \subseteq \mathrm{Proj.IsM1}$ となるため除外された。
- **`[X-0022]`**：$C_{\mathcal{I}_{\mathrm{ctbl}}}(2^\omega, \{0, 1\})$ とその可算積 $C_{\mathcal{I}_{\mathrm{ctbl}}}(2^\omega, 2^\omega)$ が $\neg\mathrm{Proj.IsM1}$（または非 $\mu$-空間）という主張は偽である。$\mathrm{CO}(2^\omega)$ の可算性と $\{N(\emptyset; \Gamma(K))\}$ の CP 性により $M_0$ かつ $\mu$-空間となる。
- **`[X-0023]`（再試行厳禁）**：
  - $Y_{\mathrm{ctbl}}$ において有限重み $w(s) = \max(\{|s|\} \cup \{s(i)\})$、$\mu(s) = \max\{s(i)\}$、または辞書順最小点 $\alpha(W)$ の代表元選択で $\mathcal{I}_{\mathrm{ctbl}}(\mathbb{P})$ に閉じる $\mathbf{0}$-CP 近傍族を作る試みは偽である。$W_l = [(l-1, 0)] \cup [y|_l]$（$y(i) = i$）および $W_j = [(0, j)] \cup [(1)]$ の族に対し、選ばれる代表元列が閉離散列となりコンパクト集合に収まらない。
  - $C_{\mathcal{K}}(X_\Sigma, \mathbb{R})$ 上の $\Gamma$-球族 $\{B(\mathbf{0}; \Gamma(K), \varepsilon)\}$ の CP 性も偽である（`[L-0058]`）。

## これまでの試行（視点に沿って）
（視点：部分成功重視）
1. **得られた部分結果**：R04 で $2^\omega$ 版が `M_0` として除外された（`[X-0022]`）一方、$\mathbb{P}$ 版 $Y_{\mathrm{ctbl}}$ に対して `[L-0059]` と `[L-0060]` が確立された。`[L-0059]`(2) により $\mathbf{0}$ での基本近傍型 $N(\emptyset; L)$ の $\sigma$-CP 族構成だけで大域 $M_0$ 性が従い、`[L-0059]`(3) により一般の $\sigma$-CP 開近傍基の存在が $K_{n, W}, L \in \mathcal{I}_{\mathrm{ctbl}}(\mathbb{P})$ の交差条件へ還元された。また `[L-0060]` により、Sierpiński 型の集合論的障害を $\mathbb{P}$ の閉性と完備性で回避して 2 元自由対を得るところまでは成功している。
2. **目標に足りない点**：
   - **否定側**：`[L-0059]`(3) を単元集合 $\{x\}$ に適用し $\mathbb{P} = \bigcup_{n \in \mathbb{N}} \{x : n(\{x\}) = n\}$ へ Baire の範疇定理を使うと、ある $n^*, s_0$ で各 $[s_0^\frown j]$ 上の $Y_j := A_{n^*} \cap [s_0^\frown j]$ が非可算かつ稠密となる所までは進む。しかし `[L-0060]` は 2 点対のみを保証するため、$[L-0059](3)$ を破る無限自由列や適切なコンパクト集合 $K \in \mathcal{I}_{\mathrm{ctbl}}(\mathbb{P})$ への拡張が未完である。
   - **肯定側**：$2^\omega$ と異なり $\mathrm{CO}(\mathbb{P})$ は非可算であり、`[X-0023]` の単純代表元は非コンパクト化する。$\mathbb{N}$ 添字分割等で $\mathcal{I}_{\mathrm{ctbl}}(\mathbb{P})$ 内に閉じる `[L-0059]`(2) の近傍族構成の可否も未判定である。

## まだ答えの出ていない小さな問い
1. `[L-0059]`(3) の $K \in \mathcal{I}_{\mathrm{ctbl}}(\mathbb{P})$ として収束列や有限 CB 階数コンパクト集合等をとり、`[L-0060]`（あるいは無限列版・樹状版）と結合したとき、ZFC 内で矛盾を導けるか？
2. 2 元より大きい自由集合を構成する際、CH 等の集合論的独立性が関与するか、それとも $\mathbb{P}$ の閉性・コンパクト性（`[L-0039]`(3)）により ZFC 内で障害を回避できるか？
3. 逆に、$\mathrm{CO}(\mathbb{P})$ の複雑さに応じた層 $n \in \mathbb{N}$ ごとに有限代表元等を割り当て、`[L-0059]`(2) の $N(\emptyset; L)$ 型 $\sigma$-CP 近傍基を構成することは不可能か？

## 参照ファイル
- `rounds/R05/briefings/P3.md`（本ブリーフィング）
- `problem/SPEC.md`
- `literature/requests/Q-0014.md`
（※出典記録：`ledger/proofs/L-0048.md`, `L-0055.md`, `L-0056.md`, `L-0059.md`, `L-0060.md`）

**証明者の自己点検チェックリスト（R04 改善提案 #5）**
- **閲覧制限**：証明者が閲覧してよいのは `rounds/R05/briefings/P3.md`、`problem/SPEC.md`、`literature/requests/Q-0014.md` のみとする。
1. **部分空間転用の明記**：$\mathbb{P}$ 向け補題（`[L-0039]` 等）を $2^\omega$ 等の部分空間へ使う際は、閉性（$2^\omega = K_{\mathbf{1}}$ 等）と基本円筒の制限を 1 行明記したか。
2. **clopen 性・添字範囲**：無限個の clopen 集合の和を clopen と述べるときは補集合の開性（互いに素な開分割等）を明記したか。「可算」を扱う主張では空・有限添字を含めるか主張にも「（$\mathbb{N}$ 添字）」と明記したか。
3. **位相定義と近傍基還元**：基本近傍系定義（$N(f; K_1 \cup K_2)$ 等の有限合併閉性）や非第一可算性での一般の可算開近傍基 $\{W_n\}$ からの還元を省略していないか。
4. **自己完結記述と余剰注記排除**：引用補題の契約に含まれない不要な括弧注記を書いていないか。各補題の主張・仮定だけで全記号が自己完結しているか。定義照合・オフバイワン・未検証前提の明記も確認すること。
</ブリーフィング R05-P3>
