## 1. 定義の逆翻訳

### `Proj.Aux.L0084.IsZeroDimSeparable`
- **展開した意味**：任意の宇宙レベルの型 `X` とその上の位相構造 `[TopologicalSpace X]` に対し、次の2条件がともに成り立つという命題：
  1. `TopologicalSpace.SeparableSpace X`（`X` が可算な稠密部分集合を持つこと。空集合も可算とみなされる）。
  2. ある族 $\mathcal{B} \subseteq \mathcal{P}(X)$（`ℬ : Set (Set X)`）が存在して、次の3つをすべて満たす：
     - `IsOpenBase ℬ`（**未確認**：`IsOpenBase` の定義本体は提示されたコード内に含まれておらず、`Proj.Defs` 等で定義されていると思われる。ファイル末尾の `example` において `IsOpenBase ∅` の証明として `⟨fun _ h => h.elim, fun x => x.elim⟩` が与えられていることから、2つの条件の連言または2フィールドの構造体であることが読み取れるが、正確な論理式はこのコードだけからは特定できない）。
     - `ℬ.Countable`（$\mathcal{B}$ は可算集合であり、有限集合および空集合を含む）。
     - $\forall B \in \mathcal{B},\ \text{IsClopen } B$（$\mathcal{B}$ に属するすべての集合 $B$ は開かつ閉である）。
- **注意点**：`IsOpenBase` の実際の定義がこのコード中に現れないため、それが数学的な「開基底」と同値であるか（たとえば空集合の扱いや開集合の表示方法など）をコードのみから検証することはできない。また `SeparableSpace X` は空空間でも `∅` を稠密可算部分集合として満たされる。

### `Proj.Aux.L0084.IsCompactFamily`
- **展開した意味**：位相空間 `X` の部分集合の族 $\mathcal{K} \subseteq \mathcal{P}(X)$（`𝒦 : Set (Set X)`）に対し、次の5条件の連言が成り立つという命題：
  1. すべての $K \in \mathcal{K}$ は `X` においてコンパクトである（`IsCompact K`）。
  2. $\emptyset \in \mathcal{K}$。
  3. すべての $x \in X$ に対し、単元集合 $\{x\} \in \mathcal{K}$。
  4. 任意の族 $S \subseteq \mathcal{P}(X)$ に対し、$S$ が有限集合（`S.Finite`）かつ $S \subseteq \mathcal{K}$ ならば、和集合 $\bigcup_{A \in S} A$（`⋃₀ S`）は $\mathcal{K}$ に属する。
  5. 任意の $K \in \mathcal{K}$ と任意の閉集合 $F \subseteq X$（`IsClosed F`）に対し、共通部分 $K \cap F$ は $\mathcal{K}$ に属する。
- **注意点**：第5条件は「$K$ の任意の閉部分集合」ではなく「全体空間 $X$ の閉集合 $F$ との交わり $K \cap F$」で閉じていることを要求している（一般の非 Hausdorff 空間では両者は一致しない場合があるが、`L0084.Stmt` では `MetricSpace X` が仮定されるためコンパクト集合は閉となり一致する）。また第2条件 $\emptyset \in \mathcal{K}$ は第4条件で $S = \emptyset$ とおけば従うため冗長である。

### `Proj.Aux.L0084.ballOn`
- **展開した意味**：位相空間 `X` 上の実数値連続関数 `f : C(X, ℝ)`、部分集合 `K : Set X`、および実数 `ε : ℝ` に対し、集合
  $$\{ g \in C(X, \mathbb{R}) \mid \forall x \in K,\ |g(x) - f(x)| < \varepsilon \}$$
  を返す関数（型は `Set C(X, ℝ)`）。
- **注意点**：定義自体には $K \in \mathcal{K}$ や $0 < \varepsilon$ の制約がない。$K = \emptyset$ のときは $\varepsilon$ の符号に関わらず全空間 `Set.univ` になり、$K \neq \emptyset$ かつ $\varepsilon \le 0$ のときは空集合 $\emptyset$ になる。不等号は厳密（` < `）である。

### `Proj.Aux.L0084.IsCKTopology`
- **展開した意味**：位相空間 `X`、部分集合族 $\mathcal{K} \subseteq \mathcal{P}(X)$、および $C(X, \mathbb{R})$ 上の位相構造 `τ : TopologicalSpace C(X, ℝ)` に対し、すべての $U \subseteq C(X, \mathbb{R})$ について次が同値になるという命題：
  $$U \text{ が位相 } \tau \text{ で開集合である} \iff \forall f \in U,\ \exists K \in \mathcal{K},\ \exists \varepsilon \in \mathbb{R},\ \bigl(0 < \varepsilon \land \text{ballOn } f\ K\ \varepsilon \subseteq U\bigr).$$
- **注意点**：これは位相 `τ` を新たに構成するのではなく、与えられた位相 `τ` が満たすべき特徴づけ述語である。この述語を満たす `τ` が存在すればその開集合系は一意に定まるが、任意の $(X, \mathcal{K})$ に対してそのような位相 `τ` が実際に存在するかどうかは、この定義自体には含まれていない。

### `Proj.Aux.L0084.Kr`
- **展開した意味**：位相空間 `X` 上の実数値連続関数の集合 $U \subseteq C(X, \mathbb{R})$ と実数 $r \in \mathbb{R}$ に対し、集合
  $$\{ x \in X \mid \forall g \in U,\ |g(x)| \le r \}$$
  を返す関数（型は `Set X`）。
- **注意点**：不等号は非厳密（`≤`）である。`[TopologicalSpace X]` は型 `C(X, ℝ)` を形成するために引数に取られているが、述語条件の本体には直接現れない。$U = \emptyset$ のときは $r$ の値に関わらず $X$ 全体（`Set.univ`）になる。

---

## 2. 主張の逆翻訳

### `Proj.L0084.Stmt`
1. 任意の宇宙レベル $0$ の型 `X : Type` および `X` 上の任意の距離空間構造 `[MetricSpace X]` に対して、
2. もし（その距離が誘導する位相について）`Aux.L0084.IsZeroDimSeparable X` が成り立つならば、
3. 任意の `X` の部分集合の族 `𝒦 : Set (Set X)` に対して、
4. もし `Aux.L0084.IsCompactFamily 𝒦` が成り立つならば、
5. 任意の $C(X, \mathbb{R})$ 上の位相構造 `τ : TopologicalSpace C(X, ℝ)` に対して、
6. もし `Aux.L0084.IsCKTopology 𝒦 τ` が成り立つならば、
7. 任意の集合 `U : Set C(X, ℝ)` に対して、
8. もし `U` が位相 `τ` において開集合であり（`IsOpen[τ] U`）、かつ定値 $0$ 関数 `ContinuousMap.const X (0 : ℝ)` が `U` に属するならば、
9. 任意の実数 `r : ℝ` に対して、
10. もし $0 < r$ ならば、以下の3つの命題の連言が成り立つ：
    - **(1)** $\{ x \in X \mid \forall g \in U,\ |g(x)| \le r \} \in \mathcal{K}$。
    - **(2)** すべての $K \in \mathcal{K}$ に対し、もし $U \subseteq \{ g \in C(X, \mathbb{R}) \mid \forall x \in K,\ |g(x) - 0| < r \}$ ならば、$K \subseteq \{ x \in X \mid \forall g \in U,\ |g(x)| \le r \}$。
    - **(3)** 位相 `τ` に関する `U` の閉包 `@closure C(X, ℝ) τ U` に属するすべての $f$ と、$\{ x \in X \mid \forall g \in U,\ |g(x)| \le r \}$ に属するすべての $x$ に対し、$|f(x)| \le r$。

---

## 3. Lean 特有の振る舞いの影響

- **宇宙レベルの固定**：`Aux.L0084.*` の諸定義は `{X : Type*}` と宇宙多相だが、`L0084.Stmt` は `X : Type`（宇宙レベル $0$）に固定されている。
- **距離空間からの位相の誘導**：`[MetricSpace X]` から型クラス合成により標準の `TopologicalSpace X` が生成され、それが `IsZeroDimSeparable`、`IsCompactFamily`、`IsCKTopology`、および `C(X, ℝ)` の連続性に一貫して渡されている。
- **明示的な位相の指定**：`C(X, ℝ)` に対して暗黙の位相インスタンスを使わず、`IsOpen[τ] U` および `@closure C(X, ℝ) τ U` のように全称量化された位相 `τ` を明示的に指定している。
- **未提示の外部定義への依存**：`IsZeroDimSeparable` が `Proj.Defs` 等から来ていると思われる `IsOpenBase` に依存しているため、このファイル単体では `IsZeroDimSeparable` の正確な数学的強さを確定できない。
- **数値演算**：実数 `ℝ` 上の絶対値と不等号のみが用いられており、自然数の切り捨て減算やゼロ除算の影響はない。

---

## 4. 端点での意味

- **$X = \emptyset$（空型 `Empty`）のとき**：
  $X$ の任意の部分集合は $\emptyset$ であり、`C(Empty, ℝ)` は定値 $0$ 関数ただ1元からなる一元集合となる。このとき `Kr U r = ∅` であり、$\emptyset \in \mathcal{K}$ より (1) が成り立つ。また $K \in \mathcal{K}$ も $K = \emptyset$ のみであり、$x \in \emptyset$ に対して (2)・(3) とも空虚に成り立つ。
- **$U = C(X, \mathbb{R})$（全空間 `Set.univ`）のとき**：
  $r > 0$ に対し定値関数 $g(x) \equiv r + 1$ が $U$ に含まれるため、すべての $x \in X$ で $|g(x)| = r + 1 > r$ となり、`Kr Set.univ r = ∅` となる。$\emptyset \in \mathcal{K}$ により (1) は成立し、(2) の前件は $K = \emptyset$ のときのみ成立（結論 $\emptyset \subseteq \emptyset$ は真）、(3) は $x \in \emptyset$ について空虚に真となる。
- **$K = \emptyset$ のとき（結論 (2)）**：
  `ballOn (const 0) ∅ r = Set.univ` であるため、$U \subseteq \text{ballOn } (\text{const } 0)\ \emptyset\ r$ は任意の $U$ に対して真となり、結論は $\emptyset \subseteq \text{Kr } U\ r$（自明に真）となる。
- **一元空間 $X = \{\ast\}$ のとき**：
  `C(X, ℝ)` は実数上の定値関数のみからなり、$\mathcal{K} = \{\emptyset, \{\ast\}\}$ ととれば、$U \subseteq \{c \mid |c| \le r\}$ のとき $\text{Kr } U\ r = \{\ast\}$、そうでないとき $\text{Kr } U\ r = \emptyset$ となり、いずれにせよ $\mathcal{K}$ に属する。

---

## 5. 空虚さ・自明さについての所見

- **全体としての非空虚性**：
  コード末尾の `example` において、`X = Empty`、`𝒦 = Set.univ`、`τ = ⊤`、`U = Set.univ`、`r = 1` を与えることで `L0084.Stmt` の全仮定が同時に満たされることが機械的に示されている。したがって前提は矛盾しておらず、命題全体が空虚になるわけではない。ただし、`Empty` 以外の（非空な）空間や一般の `𝒦` に対して `IsCKTopology 𝒦 τ` を満たす位相 `τ` が存在することは、このコード内では証明されていない（もし特定の $(X, \mathcal{K})$ でそのような `τ` が存在しない場合、その組については含意が空虚に真になる）。
- **結論 (2) の論理的自明性**：
  結論の3連言のうち第2項
  $$\forall K \in \mathcal{K},\ U \subseteq \text{ballOn } (\text{const } 0)\ K\ r \implies K \subseteq \text{Kr } U\ r$$
  は、定義を展開すると
  $$\bigl(\forall g \in U,\ \forall x \in K,\ |g(x) - 0| < r\bigr) \implies \bigl(\forall x \in K,\ \forall g \in U,\ |g(x)| \le r\bigr)$$
  であり、単に量化子の順序を入れ替えて $|a - 0| < r$ から $|a| \le r$ を導くだけの純粋に論理的・初等的な事実である。したがって `X` の距離・位相構造、`IsZeroDimSeparable`、`IsCompactFamily`、`IsCKTopology`、`U` の開性、`0 ∈ U`、`0 < r` のいずれも必要とせずに無条件で成り立つ。
- **結論 (3) の性質**：
  結論第3項は、`IsCompactFamily` の $\{x\} \in \mathcal{K}$ と `IsCKTopology` の逆向き（各点 $f$ の周りに `ballOn f K ε` を取れれば開集合）を用いると、各 $x \in \text{Kr } U\ r$ に対して $\{f \mid |f(x)| > r\}$ が `τ`-開集合となることと結びついており、これも `IsZeroDimSeparable` や距離構造を直接には要しない部分である。本質的に距離構造や零次元可分性等の仮定が効いてくるのは主として結論 (1)（$\text{Kr } U\ r \in \mathcal{K}$）である。

---

## 6. 一文での要約

外部定義 `IsOpenBase` に依存する零次元可分距離空間 `X` と、空・単元集合を含み有限和および閉集合との交わりで閉じたコンパクト集合族 `𝒦`、および `𝒦` 上の一様近傍で開集合が特徴づけられる $C(X, \mathbb{R})$ 上の位相 `τ` について、定値 $0$ 関数の任意の `τ`-開近傍 $U$ と $r > 0$ から定まる集合 $K_r(U) = \{x \in X \mid \forall g \in U,\ |g(x)| \le r\}$ が $\mathcal{K}$ に属すること、$U \subseteq B(0; K, r)$ なら $K \subseteq K_r(U)$ であること（これは論理的に自明）、および $U$ の `τ`-閉包の元が $K_r(U)$ 上で $r$ 以下に抑えられることを主張している。
