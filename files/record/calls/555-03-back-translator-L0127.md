## 1. 定義の逆翻訳

### `Proj.IsClosurePreserving`
- **定義**: `{X : Type*} [TopologicalSpace X] (𝒜 : Set (Set X)) : Prop`
- **展開した意味**: 任意の $X$ の部分集合族 $\mathcal{A}' \subseteq \mathcal{A}$ に対し、$\mathcal{A}'$ の元の和集合の閉包 $\overline{\bigcup \mathcal{A}'}$ が、各元の閉包の和集合 $\bigcup_{A \in \mathcal{A}'} \overline{A}$ に等しい。
- **注意点**: 添字付きの族ではなく `Set (Set X)`（重複のない部分集合族）で定義されている。$\mathcal{A}' = \emptyset$ のときは $\overline{\emptyset} = \emptyset$ により常に成り立つ。

### `Proj.IsSigmaClosurePreserving`
- **定義**: `{X : Type*} [TopologicalSpace X] (ℬ : Set (Set X)) : Prop`
- **展開した意味**: 写像 $\mathcal{B}_{\mathrm{seq}} : \mathbb{N} \to \mathcal{P}(\mathcal{P}(X))$ が存在して、$\mathcal{B} = \bigcup_{n \in \mathbb{N}} \mathcal{B}_{\mathrm{seq}}(n)$ かつ任意の $n \in \mathbb{N}$ に対して `IsClosurePreserving (ℬseq n)` が成り立つ。
- **注意点**: 列 $\mathcal{B}_{\mathrm{seq}}$ に互いに素であることや単調増加であることは要求されていない。$\mathcal{B}_{\mathrm{seq}}(n) = \emptyset$ を許す。

### `Proj.IsOpenBase`
- **定義**: `{X : Type*} [TopologicalSpace X] (ℬ : Set (Set X)) : Prop`
- **展開した意味**: $\mathcal{B}$ のすべての元 $B$ は $X$ の開集合であり、かつ任意の $x \in X$ と任意の開集合 $U \subseteq X$ に対して $x \in U$ ならば、ある $B \in \mathcal{B}$ が存在して $x \in B \subseteq U$ を満たす。
- **注意点**: `IsOpen B` を明示的に要求している。

### `Proj.IsM1`
- **定義**: `(X : Type*) [TopologicalSpace X] : Prop`
- **展開した意味**: 位相空間 $X$ が `T1Space X` かつ `RegularSpace X` を満たし、さらに `IsOpenBase ℬ` かつ `IsSigmaClosurePreserving ℬ` を満たす部分集合族 $\mathcal{B} \subseteq \mathcal{P}(X)$ が存在する。
- **注意点**: `T1Space` と `RegularSpace` は外部（Mathlib）の型クラスであり、提示コード内には展開式がない。両方とも明示的に仮定されている。

### `Proj.IsM3`
- **定義**: `(X : Type*) [TopologicalSpace X] : Prop`
- **展開した意味**: `T1Space X` が成り立ち、かつ写像 $S : \mathcal{P}(X) \to \mathbb{N} \to \mathcal{P}(X)$ が存在して次を満たす：
  1. 任意の開集合 $U \subseteq X$ に対し、すべての $n \in \mathbb{N}$ で $S(U, n)$ は開集合であり、$U = \bigcup_{n \in \mathbb{N}} S(U, n)$ かつ $U = \bigcup_{n \in \mathbb{N}} \overline{S(U, n)}$ が成り立つ。
  2. 任意の開集合 $U, V \subseteq X$ に対し、$U \subseteq V$ ならばすべての $n \in \mathbb{N}$ で $S(U, n) \subseteq S(V, n)$ が成り立つ。
- **注意点**: `RegularSpace X` は直接は課されていない。`S` はすべての `Set X` を引数にとる全域関数だが、条件は `IsOpen U`（および `IsOpen V`）のときにのみ課されている。

### `Proj.Aux.L0107.IsSemiBase`
- **定義**: `{Z : Type*} [TopologicalSpace Z] (𝒬 : Set (Set Z)) : Prop`
- **展開した意味**: 任意の $z \in Z$ と任意の開集合 $U \subseteq Z$ に対して $z \in U$ ならば、ある $Q \in \mathcal{Q}$ が存在して $z \in \operatorname{int}(Q)$（$Q$ の内部）かつ $Q \subseteq U$ を満たす。
- **注意点**: $Q \in \mathcal{Q}$ 自身が開集合であることも閉集合であることも要求されていない。

### `Proj.Aux.L0107.IsM2`
- **定義**: `(Z : Type*) [TopologicalSpace Z] : Prop`
- **展開した意味**: 位相空間 $Z$ が `T1Space Z` かつ `RegularSpace Z` を満たし、さらに `IsSemiBase ℬ` かつ `IsSigmaClosurePreserving ℬ` を満たす部分集合族 $\mathcal{B} \subseteq \mathcal{P}(Z)$ が存在する。
- **注意点**: `IsM1` との違いは `IsOpenBase ℬ` が `IsSemiBase ℬ` に置き換わっている点だけである。

---

## 2. 主張の逆翻訳

`Proj.L0127.Stmt` は、次の 4 つの命題（前半 2 つと、後半の連言 2 つ）の連言 $P_1 \land P_2 \land (P_3 \land P_4)$ である。

1. **($P_1$)** 宇宙 `Type`（すなわち `Type 0`）に属する任意の型 $X$ とその上の任意の位相空間構造に対して、もし $X$ が `Aux.L0107.IsM2 X`（すなわち `T1Space X`、かつ `RegularSpace X`、かつ `IsSemiBase` かつ `IsSigmaClosurePreserving` な $\mathcal{B} \subseteq \mathcal{P}(X)$ の存在）を満たすならば、$X$ は `IsM3 X`（すなわち `T1Space X`、かつ上記条件 1, 2 を満たす写像 $S : \mathcal{P}(X) \to \mathbb{N} \to \mathcal{P}(X)$ の存在）を満たす。
2. **($P_2$)** 宇宙 `Type` に属する任意の型 $X$ とその上の任意の位相空間構造に対して、もし `T1Space X` かつ `RegularSpace X` が成り立つならば、次の 2 つは同値である：
   - `IsM1 X`（`T1Space X` かつ `RegularSpace X` かつ `IsOpenBase` かつ `IsSigmaClosurePreserving` な $\mathcal{B} \subseteq \mathcal{P}(X)$ が存在する）。
   - ある部分集合族 $\mathcal{W} \subseteq \mathcal{P}(X)$ が存在して、`IsSigmaClosurePreserving 𝒲` かつ `Aux.L0107.IsSemiBase 𝒲` であり、さらにすべての $W \in \mathcal{W}$ に対して $\overline{\operatorname{int}(W)} = W$ が成り立つ。
3. **($P_3$)** 次の 2 つの存在命題は同値である：
   - （左辺）宇宙 `Type` に属するある型 $X$ とその上の位相空間構造が存在して、`Aux.L0107.IsM2 X` が成り立ち、かつ「`IsSigmaClosurePreserving 𝒲` かつ `Aux.L0107.IsSemiBase 𝒲` かつすべての $W \in \mathcal{W}$ に対して $\overline{\operatorname{int}(W)} = W$ を満たす $\mathcal{W} \subseteq \mathcal{P}(X)$」は存在しない。
   - （右辺）宇宙 `Type` に属するある型 $X$ とその上の位相空間構造が存在して、`Aux.L0107.IsM2 X` が成り立ち、かつ `IsM1 X` が成り立たない。
4. **($P_4$)** 宇宙 `Type` に属する任意の型 $X$ とその上の任意の位相空間構造に対して、もし `Aux.L0107.IsM2 X` が成り立ち、かつ `IsM1 X` が成り立たないならば、`IsM3 X` かつ `¬ IsM1 X` が成り立つ。

---

## 3. Lean 特有の振る舞いの影響

- **宇宙レベルの制限（`Type` vs `Type*`）**: 各定義（`IsM1`, `IsM2`, `IsM3` 等）は任意の宇宙 `Type*` に対して定義されているが、`L0127.Stmt` 内のすべての空間の量化は `X : Type`（すなわち `Type 0`）に制限されている。高次宇宙 `Type u`（$u \ge 1$）の位相空間については何も主張していない。
- **束縛子の記法差**: $P_1, P_2, P_4$ では `[TopologicalSpace X]`（型クラス推論用暗黙引数）、$P_3$ の両辺では `(_ : TopologicalSpace X)`（無名明示引数）が使われているが、いずれも「$X$ 上のすべての（またはある）位相構造」を意味する点で差はない。
- **`Set (Set X)` と `ℕ` による可算表現**: `IsSigmaClosurePreserving` は添字集合を `ℕ`（$0$ 以上の自然数）として `ℬ = ⋃ n : ℕ, ℬseq n` と書かれており、各 $\mathcal{B}_{\mathrm{seq}}(n)$ は重複のない集合族 `Set (Set X)` である。
- **外部型クラスへの依存**: `T1Space` と `RegularSpace` は Mathlib の定義を参照しており、提示されたコードだけではそれらの正確な公理（例えば `RegularSpace` が $T_0$ や $T_1$ を含むか否か等）は決定できない。ただし `IsM1` と `IsM2` には両方が明示的に含まれており、`IsM3` には `T1Space` のみが含まれている。

---

## 4. 端点での意味

- **空空間（$X$ が空の型）**: `X` が空のとき、全称命題（$x \in U$ など）は空虚に真となり、`ℬ = ∅`（あるいは `{∅}`）および `S U n = ∅` により `IsM1 X`、`IsM2 X`、`IsM3 X`、および $\mathcal{W} = \emptyset$ による特徴づけがすべて成り立つ。したがって空空間は $P_1, P_2, P_4$ を満たし、$P_3$ の反例候補にはならない。
- **1 点空間（$|X| = 1$）**: 全体集合 $\{X\}$ のみからなる族で `IsOpenBase`、`IsSemiBase`、`IsSigmaClosurePreserving`、および $\overline{\operatorname{int}(X)} = X$ が成り立ち、同様にすべて成立する。
- **開集合 $U = \emptyset$**: `IsOpenBase` や `IsSemiBase` では `x ∈ U` が偽となるため条件は空虚に真となる。`IsM3` では `U = ∅` は開集合なので、$\emptyset = \bigcup_{n \in \mathbb{N}} S(\emptyset, n)$ からすべての $n \in \mathbb{N}$ で $S(\emptyset, n) = \emptyset$ が強制される（このとき $\overline{S(\emptyset, n)} = \emptyset$ および単調性 $\emptyset \subseteq S(V, n)$ も自動成立する）。
- **族が空集合（$\mathcal{B} = \emptyset$ または $\mathcal{W} = \emptyset$）**: $X$ が非空のとき、全体集合（開集合で非空）に対して点が含まれないため `IsOpenBase` も `IsSemiBase` も成り立たない。

---

## 5. 空虚さ・自明さについての所見

1. **存在主張の欠如（$P_3, P_4$ の重要な注意点）**:
   $P_3$ は「ある種の条件を満たす空間が存在すること」と「`IsM2` かつ `¬ IsM1` な空間が存在すること」の**同値性（`↔`）**を述べているだけであり、そのような空間が**実際に存在すること**は主張していない。$P_4$ も全称含意 `IsM2 X → ¬ IsM1 X → ...` であり、前件を満たす空間の存在を主張していない。
2. **$P_2$ のもとでの $P_3$ の純論理的自明性**:
   `Aux.L0107.IsM2 X` は定義上 `T1Space X` と `RegularSpace X` を含むため、$P_2$ が成り立てば、`IsM2 X` を満たすすべての $X : \mathrm{Type}$ に対して「`IsM1 X`」と「`∃ 𝒲, IsSigmaClosurePreserving 𝒲 ∧ IsSemiBase 𝒲 ∧ ∀ W ∈ 𝒲, closure (interior W) = W`」は同値であり、その否定同士も同値になる。したがって、**$P_3$ は $P_2$ から位相幾何学の知識を一切使わず純粋な論理だけで導かれる**。仮にすべての `IsM2` 空間が `IsM1` 空間であったとしても、$P_3$ の両辺がともに偽となるため $P_3$ は自明に真になる。
3. **$P_1$ のもとでの $P_4$ の冗長性・弱さ**:
   $P_4$ の結論 `IsM3 X ∧ ¬ IsM1 X` のうち、`¬ IsM1 X` は仮定と全く同じ命題の繰り返しであり論理的に冗長である。残りの結論 `IsM3 X` はすでに $P_1$（`IsM2 X → IsM3 X`）によって仮定 `¬ IsM1 X` なしで主張されている。したがって **$P_4$ は $P_1$ から純粋な命題論理だけで導かれ（$P_1$ より真に弱い）**、もし `IsM2 X → IsM1 X` が常に成り立つなら $P_4$ は空虚に真となる。
4. **全体の論理的同値性**:
   以上の結果、`Proj.L0127.Stmt` 全体（$P_1 \land P_2 \land (P_3 \land P_4)$）は、論理的には単に最初の 2 つの連言 $P_1 \land P_2$ と完全に同値である。

---

## 6. 一文での要約

`Type 0` 上のすべての位相空間について「`IsM2` ならば `IsM3`（$P_1$）」および「`T1Space` かつ `RegularSpace` のもとで `IsM1` と『各元が自身の内部の閉包に等しい $\sigma$-閉包保存半基の存在』が同値（$P_2$）」を主張し、さらにそれらから純論理的に従う 2 つの条件（$P_2$ と同値の変換による存在文の同値 $P_3$、および $P_1$ に `¬ IsM1 X` の仮定と結論を冗長に付けた含意 $P_4$）を連言で並べた命題であり、反例空間の存在自体は主張していない。
