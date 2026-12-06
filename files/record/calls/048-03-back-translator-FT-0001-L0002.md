## 1. 定義の逆翻訳

- **名前**: `Proj.IsClosurePreserving`
  - **展開した意味**: 任意の宇宙の型 `X` とその上の位相構造 `[TopologicalSpace X]`、および `X` の部分集合族 `𝒜 : Set (Set X)` に対して、「`𝒜` の任意の部分族 `𝒜' ⊆ 𝒜` について、`𝒜'` の元の和集合 $\bigcup \mathcal{A}'$ の閉包は、`𝒜'` の各元 $A \in \mathcal{A}'$ の閉包 $\overline{A}$ の和集合に等しい」という命題：
    $$\forall \mathcal{A}' \subseteq \mathcal{A},\quad \overline{\bigcup_{A \in \mathcal{A}'} A} = \bigcup_{A \in \mathcal{A}'} \overline{A}$$
  - **注意点**: `𝒜'` は有限部分族に限らず、空族を含む**任意の**部分族について等号が要求されている。また、現在の主張 `L0002.Stmt` には直接出現しない。

- **名前**: `Proj.IsSigmaClosurePreserving`
  - **展開した意味**: 任意の宇宙の型 `X`、位相構造 `[TopologicalSpace X]`、部分集合族 `ℬ : Set (Set X)` に対して、「自然数で添字づけられた部分集合族の列 `ℬseq : ℕ → Set (Set X)` が存在し、`ℬ = ⋃ n : ℕ, ℬseq n` であり、かつすべての `n : ℕ` について `IsClosurePreserving (ℬseq n)` が成り立つ」という命題。
  - **注意点**: `ℬseq n` 同士は互いに素である必要はなく、空の族を含んでもよい。これも `L0002.Stmt` には直接出現しない。

- **名前**: `Proj.IsOpenBase`
  - **展開した意味**: 任意の宇宙の型 `X`、位相構造 `[TopologicalSpace X]`、部分集合族 `ℬ : Set (Set X)` に対して、「`ℬ` のすべての元 `B` は開集合であり、かつ任意の点 `x : X` と `x` を含む任意の開集合 `U` に対して、`x ∈ B` かつ `B ⊆ U` を満たす `B ∈ ℬ` が存在する」という命題。
  - **注意点**: `L0002.Stmt` には直接出現しない。

- **名前**: `Proj.IsM1`
  - **展開した意味**: 任意の宇宙の型 `X` と位相構造 `[TopologicalSpace X]` に対して、「`T1Space X` が成り立ち、`RegularSpace X` が成り立ち、かつ `IsOpenBase ℬ` と `IsSigmaClosurePreserving ℬ` の両方を満たす部分集合族 `ℬ : Set (Set X)` が存在する」という命題。
  - **注意点**: `T1Space` と `RegularSpace` の具体的な定義本体はこのコードスニペット内には記載されていない（外部の型クラスを参照している）。`IsM1` 自体は `L0002.Stmt` に直接出現しない。

- **名前**: `Proj.IsM3`
  - **展開した意味**: 任意の宇宙の型 `X` と位相構造 `[TopologicalSpace X]` に対して、以下の連言が成り立つという命題：
    1. `T1Space X` が成り立つ。
    2. 関数 `S : Set X → ℕ → Set X` が存在して、次の 2 条件を満たす：
       - **(a)** `X` の任意の開集合 `U`（`IsOpen U`）について、
         - すべての自然数 `n : ℕ` に対して `S U n` は開集合である（`IsOpen (S U n)`）。
         - `U = ⋃ n : ℕ, S U n` である。
         - `U = ⋃ n : ℕ, closure (S U n)` である。
       - **(b)** `X` の任意の開集合 `U, V`（`IsOpen U`, `IsOpen V`）について、`U ⊆ V` ならば、すべての `n : ℕ` に対して `S U n ⊆ S V n` である。
  - **注意点**:
    - `S` は開集合の集まりのみではなく `Set X` 全体（すべての部分集合）を第 1 引数にとる全域関数として宣言されているが、開集合でない `U` に対しては条件が一切課されていない。
    - `S U n` が `n` に関して増大列（`S U n ⊆ S U (n+1)`）であるという条件は書かれていない。
    - `U = ⋃ n, S U n` かつ `U = ⋃ n, closure (S U n)` より、開集合 `U` に対しては各 `n` で `S U n ⊆ closure (S U n) ⊆ U` となることが従う。

## 2. 主張の逆翻訳

`L0002.Stmt` は、量化子の順序どおり字義どおりに訳すと次のとおりである：

> 宇宙レベル `0` に属する任意の型 `X : Type` と、その上の任意の位相空間構造 `[TopologicalSpace X]` に対して、もし `Proj.IsM3 X` が成り立つならば、`T1Space X` かつ `RegularSpace X` が成り立つ。

`Proj.IsM3` を展開して書き下すと次のようになる：

> 宇宙レベル `0` に属する任意の型 `X : Type` とその上の任意の位相構造に対して、もし `T1Space X` が成り立ち、かつある写像 $S : \mathcal{P}(X) \to \mathbb{N} \to \mathcal{P}(X)$ が存在して、
> - 任意の開集合 $U \subseteq X$ に対して、すべての $n \in \mathbb{N}$ で $S(U, n)$ は開集合であり、$U = \bigcup_{n \in \mathbb{N}} S(U, n)$ かつ $U = \bigcup_{n \in \mathbb{N}} \overline{S(U, n)}$ であり、
> - 任意の開集合 $U, V \subseteq X$ に対して、$U \subseteq V$ ならばすべての $n \in \mathbb{N}$ で $S(U, n) \subseteq S(V, n)$ である
>
> ならば、`T1Space X` かつ `RegularSpace X` が成り立つ。

（注：末尾の `example` は、`X = Empty`（空型）とその上の標準位相インスタンスに対して `IsM3 Empty` が成り立つことの具体的な構成を与えている。）

## 3. Lean 特有の振る舞いの影響

- **宇宙レベルの制限（`Type` vs `Type*`）**: `IsM3`（および `IsM1`, `IsOpenBase` 等）は任意の宇宙レベルの型 `{X : Type*}` に対して定義されているが、`L0002.Stmt` の全称量化は `∀ (X : Type)` すなわち宇宙レベル `0`（`Type 0`）の型のみに限定されている。より高い宇宙の型についてはこの主張は直接述べていない。
- **外部型クラス `T1Space` と `RegularSpace`**: これらは Lean（Mathlib 由来とみられる）の型クラスを命題として用いているが、与えられたコード片の中にそれらの定義は含まれていない。そのため、たとえば `RegularSpace` が T0/T1 を含意するか否かや、開近傍・閉集合の分離のどの同値形式をとっているかは、このコード単体からは読み取れない（なお、`T1Space X` 自体は前件 `IsM3 X` にも明示的に含まれている）。
- **全域関数 `S : Set X → ℕ → Set X` の表現**: Lean では開集合のみの部分型 `{U : Set X // IsOpen U}` 上の関数ではなく `Set X` 上の全域関数として書かれ、`IsOpen` の仮定を後ろに付けている。開集合でない部分集合には任意の値（例えば `∅`）を割り当てられるため、通常の「開集合族から開集合列への単調写像」という意図に対して余分な制約にはなっていない。
- **`ℕ` の範囲**: Lean の `ℕ` は `0` から始まる自然数であり、`⋃ n : ℕ, ...` は $n = 0, 1, 2, \dots$ にわたる可算無限和を意味する。
- **名前と未参照定義**: `IsM1`, `IsOpenBase`, `IsClosurePreserving`, `IsSigmaClosurePreserving` が同じ `namespace Proj` に定義されているが、`L0002.Stmt` の文面には一切登場しない。

## 4. 端点での意味

- **空空間 `X = Empty`（0 点空間）**: コード内の `example` が示しているとおり、`U = ∅` のみが部分集合であり、`S := fun _ _ => ∅` とおくことで `IsM3 Empty` が成り立つ。結論 `T1Space Empty ∧ RegularSpace Empty` も（通常の空空間の性質どおりであれば）空虚な全称命題として成立することが期待される。
- **1 点空間（例：`Unit`）**: 開集合は `∅` と `Set.univ` のみであり、`S ∅ n = ∅`、`S Set.univ n = Set.univ` とおけば `IsM3` の条件はすべて満たされる。
- **開集合 `U = ∅` での条件**: `IsOpen ∅` に対して `∅ = ⋃ n : ℕ, closure (S ∅ n)` が要求されるため、すべての `n : ℕ` について `closure (S ∅ n) = ∅` すなわち `S ∅ n = ∅` が強制される。
- **開集合 `U = Set.univ` での条件**: `IsOpen Set.univ` に対し `Set.univ = ⋃ n : ℕ, S Set.univ n` かつ `Set.univ = ⋃ n : ℕ, closure (S Set.univ n)` となり、単調性より任意の開集合 `V` と `n` で `S V n ⊆ S Set.univ n` となる。
- **非開集合 `U` での振る舞い**: `¬ IsOpen U` である集合 `U` に対して、`S U n` は任意でよく、開であることも `U` に含まれることも単調性も要求されない。

## 5. 空虚さ・自明さについての所見

- **前件が空虚でないこと**: コード末尾の `example` により、`X = Empty` に対して `IsM3 X` が実際に成り立つことが証明されている。したがって、`L0002.Stmt` の仮定が常に偽であり主張が空虚に真になる、ということはない（ただしこの `example` だけでは非空な空間で `IsM3 X` が成り立つ例があるかまでは示していない）。
- **結論の前半が自明であること**: `IsM3 X` の定義の第 1 連言枝が `T1Space X` そのものであるため、`L0002.Stmt` の結論 `T1Space X ∧ RegularSpace X` のうち `T1Space X` の部分は仮定から直ちに従う冗長な主張となっている。
- **実質的な内容**: したがって、実質的に非自明な主張は「`Type 0` の位相空間 `X` について `IsM3 X → RegularSpace X` が成り立つ」という点にある。

## 6. 一文での要約

`Type 0` に属する任意の位相空間 $X$ が $T_1$ 空間であり、かつ各開集合 $U$ にその閉包の和も元の $U$ に一致するような開集合列 $\{S(U, n)\}_{n \in \mathbb{N}}$ を包含関係に関して単調に割り当てられるならば、$X$ は $T_1$ 空間かつ正則空間（`RegularSpace`）である。