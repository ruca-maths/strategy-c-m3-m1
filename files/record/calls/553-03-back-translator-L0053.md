## 1. 定義の逆翻訳

### `Proj.IsClosurePreserving`
- **名前**: `Proj.IsClosurePreserving {X : Type*} [TopologicalSpace X] (𝒜 : Set (Set X)) : Prop`
- **展開した意味**: 任意の宇宙レベルの位相空間 $X$ と、その部分集合族 $\mathcal{A} \subseteq \mathcal{P}(X)$ に対して、任意の任意部分族 $\mathcal{A}' \subseteq \mathcal{A}$ について
  $$\overline{\bigcup \mathcal{A}'} = \bigcup_{A \in \mathcal{A}'} \overline{A}$$
  （すなわち、$\mathcal{A}'$ の和集合の閉包が、各 $A \in \mathcal{A}'$ の閉包の和集合に等しい）が成り立つこと。
- **注意点**:
  - $X$ には分離公理（$T_0, T_1, T_2$ 等）は一切課されていない。
  - $\mathcal{A}$ は添字付き族（`I → Set X`）ではなく、部分集合の集合（`Set (Set X)`）である（ただし和集合と閉包のみを用いるため重複の有無は値に影響しない）。

### `Proj.IsSigmaClosurePreserving`
- **名前**: `Proj.IsSigmaClosurePreserving {X : Type*} [TopologicalSpace X] (ℬ : Set (Set X)) : Prop`
- **展開した意味**: 位相空間 $X$ の部分集合族 $\mathcal{B} \subseteq \mathcal{P}(X)$ に対して、自然数全体 $\mathbb{N} = \{0, 1, 2, \dots\}$ で添字付けられた部分集合族の列 $\mathcal{B}_{\mathrm{seq}} : \mathbb{N} \to \mathcal{P}(\mathcal{P}(X))$ が存在して、
  1. $\mathcal{B} = \bigcup_{n \in \mathbb{N}} \mathcal{B}_{\mathrm{seq}}(n)$（各 $B \in \mathcal{B}$ はある $n \in \mathbb{N}$ について $B \in \mathcal{B}_{\mathrm{seq}}(n)$ を満たし、逆も成り立つ）、かつ
  2. すべての $n \in \mathbb{N}$ に対して `Proj.IsClosurePreserving (ℬseq n)`（すなわち各 $\mathcal{B}_{\mathrm{seq}}(n)$ の任意の部分族について、和集合の閉包が閉包の和集合に一致する）
  が成り立つこと。
- **注意点**:
  - 各 $\mathcal{B}_{\mathrm{seq}}(n)$ は空であってもよく、異なる $n$ で同じ集合を含んだり重複したりしてもよい。したがって有限個の `IsClosurePreserving` 族の和も自動的に含まれる。

### `Proj.Aux.L0053.IsCPOuterBase`
- **名前**: `Proj.Aux.L0053.IsCPOuterBase {X : Type*} [TopologicalSpace X] (S : Set X) (𝒪 : Set (Set X)) : Prop`
- **展開した意味**: 位相空間 $X$、その部分集合 $S \subseteq X$、および部分集合族 $\mathcal{O} \subseteq \mathcal{P}(X)$ に対して、次の 3 条件の連言が成り立つこと：
  1. `Proj.IsClosurePreserving 𝒪`：任意の $\mathcal{O}' \subseteq \mathcal{O}$ について $\overline{\bigcup \mathcal{O}'} = \bigcup_{O \in \mathcal{O}'} \overline{O}$。
  2. すべての $O \in \mathcal{O}$ について、$O$ は $X$ の開集合であり、かつ $S \subseteq O$。
  3. $X$ の任意の開集合 $W$ について、もし $S \subseteq W$ ならば、ある $O \in \mathcal{O}$ が存在して $S \subseteq O$ かつ $O \subseteq W$ が成り立つ。
- **注意点**:
  - 条件 3 は「各点 $x \in S$ と $x \in W$ に対する近傍基」ではなく、**集合 $S$ 全体を含む開集合 $W$** に対して $S \subseteq O \subseteq W$ となる $O \in \mathcal{O}$ の存在を要求している（すなわち $S$ の集合としての開近傍基）。
  - 条件 2 により $\mathcal{O}$ のすべての元が $S$ を含むことが要求されているため、条件 3 の中の `S ⊆ O` は論理的に重複している。

### `Proj.Aux.L0053.IsSigmaCPOuterBase`
- **名前**: `Proj.Aux.L0053.IsSigmaCPOuterBase {X : Type*} [TopologicalSpace X] (S : Set X) (𝒪 : Set (Set X)) : Prop`
- **展開した意味**: 位相空間 $X$、その部分集合 $S \subseteq X$、および部分集合族 $\mathcal{O} \subseteq \mathcal{P}(X)$ に対して、次の 3 条件の連言が成り立つこと：
  1. `Proj.IsSigmaClosurePreserving 𝒪`：ある列 $\mathcal{O}_{\mathrm{seq}} : \mathbb{N} \to \mathcal{P}(\mathcal{P}(X))$ が存在して $\mathcal{O} = \bigcup_{n \in \mathbb{N}} \mathcal{O}_{\mathrm{seq}}(n)$ かつ各 $\mathcal{O}_{\mathrm{seq}}(n)$ が `IsClosurePreserving` である。
  2. すべての $O \in \mathcal{O}$ について、$O$ は $X$ の開集合であり、かつ $S \subseteq O$。
  3. $X$ の任意の開集合 $W$ について、もし $S \subseteq W$ ならば、ある $O \in \mathcal{O}$ が存在して $S \subseteq O$ かつ $O \subseteq W$ が成り立つ。
- **注意点**: `IsCPOuterBase` の第 1 条件のみを `IsClosurePreserving 𝒪` から `IsSigmaClosurePreserving 𝒪` に弱めたものであり、第 2・第 3 条件（特に $S$ 全体を含む開集合のみからなる近傍基である点）は同一である。

---

## 2. 主張の逆翻訳

### `Proj.L0053.Stmt`

宇宙レベル `0` に属する任意の型 $X : \mathrm{Type}$ と、$X$ 上の任意の位相空間構造に対して、次の 2 つの命題の連言が成り立つ：

1. **（第 1 の主張）** $X$ の部分集合からなる任意の族 $\mathcal{W} \subseteq \mathcal{P}(X)$ に対して、
   - もし $\mathcal{W}$ が `Proj.IsClosurePreserving` を満たし（任意の $\mathcal{W}' \subseteq \mathcal{W}$ に対して $\overline{\bigcup \mathcal{W}'} = \bigcup_{W \in \mathcal{W}'} \overline{W}$）、かつ
   - 任意の $W \in \mathcal{W}$ に対して $W$ が閉集合であって $\overline{\operatorname{int}(W)} = W$ を満たす
   ならば、像集合 $\operatorname{int}''\mathcal{W} := \{\operatorname{int}(W) \mid W \in \mathcal{W}\}$ について、
   - $\operatorname{int}''\mathcal{W}$ は `Proj.IsClosurePreserving` を満たし、かつ
   - 任意の $U \in \operatorname{int}''\mathcal{W}$ に対して $U$ は開集合である。

2. **（第 2 の主張）** $X$ の任意の閉集合 $H \subseteq X$ に対して、$M := H \setminus \operatorname{int}(H) = \{x \in X \mid x \in H \land x \notin \operatorname{int}(H)\}$ とおくと、次の 3 つの命題の連言が成り立つ：
   1. $M$ は閉集合であり、かつ $\operatorname{int}(M) = \emptyset$ である。
   2. もし `Proj.Aux.L0053.IsCPOuterBase M 𝒪` を満たす $\mathcal{O} \subseteq \mathcal{P}(X)$ が存在するならば、`Proj.Aux.L0053.IsCPOuterBase H 𝒪H` を満たす $\mathcal{O}_H \subseteq \mathcal{P}(X)$ が存在する。
   3. もし `Proj.Aux.L0053.IsSigmaCPOuterBase M 𝒪` を満たす $\mathcal{O} \subseteq \mathcal{P}(X)$ が存在するならば、`Proj.Aux.L0053.IsSigmaCPOuterBase H 𝒪H` を満たす $\mathcal{O}_H \subseteq \mathcal{P}(X)$ が存在する。

---

## 3. Lean 特有の振る舞いの影響

1. **宇宙レベルの違い（`Type` vs `Type*`）**:
   - `IsClosurePreserving`、`IsSigmaClosurePreserving`、`IsCPOuterBase`、`IsSigmaCPOuterBase` は宇宙多相 `{X : Type*}` で定義されているが、`L0053.Stmt` の外側の量化子は `∀ (X : Type)` であり、宇宙レベル `0`（`Type 0`）の位相空間のみを量化している。
2. **暗黙の仮定の不在**:
   - `[TopologicalSpace X]` 以外の型クラス（`T0Space`, `T1Space`, `T2Space`, `RegularSpace`, `NormalSpace`, `SecondCountableTopology` 等）は一切仮定されていない。
3. **`interior '' 𝒲`（集合の像）**:
   - `interior '' 𝒲` は `{U : Set X | ∃ W ∈ 𝒲, interior W = U}` であり、異なる $W_1, W_2 \in \mathcal{W}$ が同じ内部をもつ場合は 1 つの元 $U$ に潰れる。
4. **`let M : Set X := H \ interior H`**:
   - 集合差 `\` により定義されている。`IsClosed H` が仮定されているため数学的には $H$ の境界 $\partial H = \overline{H} \setminus \operatorname{int}(H)$ に一致するが、コード上は `frontier H` ではなく `H \ interior H` として書かれている。
5. **型強制・数値演算**:
   - 自然数 `ℕ` は `IsSigmaClosurePreserving` の添字としてのみ使われており、切り捨て減算やゼロ除算などの影響はない。

---

## 4. 端点での意味

1. **$X = \emptyset$（空型 `Empty`）のとき**:
   - $\mathcal{P}(X) = \{\emptyset\}$ であり、$\mathcal{W}$ は $\emptyset$ または $\{\emptyset\}$ のみ。$\operatorname{int}(\emptyset) = \emptyset, \overline{\emptyset} = \emptyset$ より第 1 の主張は成り立つ。
   - 第 2 の主張では $H = \emptyset, M = \emptyset$ であり、$\mathcal{O} = \{\emptyset\}, \mathcal{O}_H = \{\emptyset\}$ によりすべての条件が成り立つ。
2. **$\mathcal{W} = \emptyset$ のとき（第 1 の主張）**:
   - `IsClosurePreserving ∅` および `∀ W ∈ ∅, ...` が成立し、`interior '' ∅ = ∅` に対して結論も成り立つ。
3. **$S = \emptyset$ のとき（`IsCPOuterBase ∅ 𝒪`, `IsSigmaCPOuterBase ∅ 𝒪`）**:
   - $W = \emptyset$ は開集合かつ $\emptyset \subseteq \emptyset$ であるため、条件 3 により $\exists O \in \mathcal{O}, O \subseteq \emptyset$、すなわち $\emptyset \in \mathcal{O}$ が強制される。逆に $\mathcal{O} = \{\emptyset\}$ は常に `IsCPOuterBase ∅ {∅}` および `IsSigmaCPOuterBase ∅ {∅}` を満たす。
4. **$S = X$ のとき（`IsCPOuterBase X 𝒪`, `IsSigmaCPOuterBase X 𝒪`）**:
   - 条件 2 により $\mathcal{O}$ のすべての元は $X$ に等しく、$W = X$ が開集合であることから条件 3 により $X \in \mathcal{O}$ が強制される。よって $\mathcal{O} = \{X\}$ のみが唯一の解であり、常に成り立つ。
5. **$H$ が開かつ閉集合（clopen）のとき（第 2 の主張）**:
   - $\operatorname{int}(H) = H$ となるため $M = H \setminus H = \emptyset$ となる。このとき `IsCPOuterBase ∅ {∅}` と `IsSigmaCPOuterBase ∅ {∅}` が常に成立するため、前件が真となり、結論として「任意の開かつ閉集合 $H$ は `IsCPOuterBase` および `IsSigmaCPOuterBase` をもつ」ことが主張される（実際 $\mathcal{O}_H = \{H\}$ がそれを満たす）。
6. **$\mathcal{O} = \emptyset$ の可否**:
   - 任意の $X$ と $S \subseteq X$ に対し、全体集合 $W = X$ は開集合で $S \subseteq X$ を満たすため、`IsCPOuterBase S 𝒪`（および `IsSigmaCPOuterBase S 𝒪`）の条件 3 により $\mathcal{O}$ は必ず空でない。

---

## 5. 空虚さ・自明さについての所見

1. **空虚さについて**:
   - `L0053.Stmt` の仮定は空虚ではない（たとえば一点空間や任意の離散空間、あるいは $H$ が開かつ閉であるような空間で前件が満たされる）。
   - `IsCPOuterBase S 𝒪` および `IsSigmaCPOuterBase S 𝒪` も、たとえば $S$ が開集合である場合（$\mathcal{O} = \{S\}$）や $S = \emptyset, X$ の場合に満たされるため空虚ではない。
2. **定義・仮定・結論内の冗長性・自明な部分**:
   - `IsCPOuterBase` / `IsSigmaCPOuterBase` において、条件 3 の `∃ O ∈ 𝒪, S ⊆ O ∧ O ⊆ W` に含まれる `S ⊆ O` は、条件 2 の `∀ O ∈ 𝒪, IsOpen O ∧ S ⊆ O` から自明に従うため冗長である。
   - 第 1 の主張の仮定 `∀ W ∈ 𝒲, IsClosed W ∧ closure (interior W) = W` において、`closure (interior W)` は閉包であるため常に閉集合であり、したがって `closure (interior W) = W` から `IsClosed W` は自動的に従う。
   - 第 1 の主張の結論の後半 `∀ U ∈ (interior '' 𝒲), IsOpen U` は、任意の集合の内部 `interior W` が常に開集合であるため、仮定なしに自明に真である。
   - 第 2 の主張の結論の第 1 項目 `(IsClosed M ∧ interior M = ∅)` は、`IsClosed H` から標準的に従う（$M = H \cap (\operatorname{int} H)^c$ は閉集合の共通部分なので閉であり、$U \subseteq M$ が開ならば $U \subseteq H$ より $U \subseteq \operatorname{int}(H)$ となるため $U = \emptyset$）。
3. **文字通りの定義の差異に関する注意**:
   - `IsCPOuterBase S 𝒪` は「$S$ を含むすべての開集合 $W$ の内側に $S$ を含む開集合 $O \in \mathcal{O}$ がとれる」という、$S$ 全体の外近傍基を表す条件であり、点ごとの近傍条件（$\forall x \in S, \forall W \text{ open}, x \in W \to \exists O \in \mathcal{O}, x \in O \subseteq W$）とは意味が異なる。たとえば $S$ が開集合であれば $\mathcal{O} = \{S\}$ で常に条件を満たす。

---

## 6. 一文での要約

宇宙レベル `0` の任意の位相空間 $X$ において、(1) 各元が自身の内部の閉包に一致する閉集合からなる closure-preserving 族 $\mathcal{W}$ の内部像 $\{\operatorname{int}(W) \mid W \in \mathcal{W}\}$ が開集合からなる closure-preserving 族になること、および (2) 任意の閉集合 $H$ について $M := H \setminus \operatorname{int}(H)$ が内点をもたない閉集合であり、かつ $M$ が $S \subseteq O$ を満たす開集合からなる closure-preserving（または $\sigma$-closure-preserving）な集合近傍基をもつならば $H$ も同様の集合近傍基をもつこと、を主張する命題。
