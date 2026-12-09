## 1. 定義の逆翻訳

コード中に定義されている記号を順に展開する。

1. **`Proj.IsClosurePreserving`**（引数：`{X : Type*} [TopologicalSpace X] (𝒜 : Set (Set X))`）
   - **展開した意味**：位相空間 `X` の部分集合族 `𝒜` が「任意の（有限とは限らない）部分族 `𝒜' ⊆ 𝒜` について、`𝒜'` に属する集合すべての和集合 $\bigcup \mathcal{A}'$ の閉包が、`𝒜'` に属する各集合 $A$ の閉包の和集合 $\bigcup_{A \in \mathcal{A}'} \overline{A}$ に等しい」ことを満たす。
   - **注意点**：`𝒜'` は `𝒜` の任意の部分族であり、空族 `∅` や非可算な部分族も含む。この定義は `L0003.Stmt` には使われていない。

2. **`Proj.IsSigmaClosurePreserving`**（引数：`{X : Type*} [TopologicalSpace X] (ℬ : Set (Set X))`）
   - **展開した意味**：位相空間 `X` の部分集合族 `ℬ` に対して、自然数で添字付けられた部分集合族の列 `ℬseq : ℕ → Set (Set X)` が存在し、$\mathcal{B} = \bigcup_{n \in \mathbb{N}} \mathcal{B}\mathrm{seq}(n)$ であり、かつすべての $n \in \mathbb{N}$ について `IsClosurePreserving (ℬseq n)` が成り立つ。
   - **注意点**：列 `ℬseq` は単調である必要はなく、重複や空族を含んでもよい。この定義は `L0003.Stmt` には使われていない。

3. **`Proj.IsOpenBase`**（引数：`{X : Type*} [TopologicalSpace X] (ℬ : Set (Set X))`）
   - **展開した意味**：位相空間 `X` の部分集合族 `ℬ` のすべての要素 $B$ が開集合であり、かつ任意の点 $x \in X$ と $x \in U$ を満たす任意の開集合 $U \subseteq X$ に対して、$x \in B \subseteq U$ を満たす $B \in \mathcal{B}$ が存在する。
   - **注意点**：この定義は `L0003.Stmt` には使われていない。

4. **`Proj.IsM1`**（引数：`(X : Type*) [TopologicalSpace X]`）
   - **展開した意味**：位相空間 `X` が型クラス `T1Space X` と `RegularSpace X` を満たし、かつ `IsOpenBase ℬ` と `IsSigmaClosurePreserving ℬ` をともに満たす部分集合族 `ℬ : Set (Set X)` が存在する。
   - **注意点**：`T1Space` と `RegularSpace` の具体的な展開はこのコード片には書かれていない（Mathlib の型クラス定義に依存する）。この定義は `L0003.Stmt` には使われていない。

5. **`Proj.IsM3`**（引数：`(X : Type*) [TopologicalSpace X]`）
   - **展開した意味**：位相空間 `X` が型クラス `T1Space X` を満たし、かつ写像 `S : Set X → ℕ → Set X` が存在して、次の 2 条件をすべて満たすこと：
     1. 任意の開集合 $U \subseteq X$ に対して：
        - すべての $n \in \mathbb{N}$ について $S(U, n)$ は開集合である。
        - $U = \bigcup_{n \in \mathbb{N}} S(U, n)$ が成り立つ。
        - $U = \bigcup_{n \in \mathbb{N}} \overline{S(U, n)}$ が成り立つ（ここで $\overline{A}$ は `closure A`）。
     2. 任意の開集合 $U, V \subseteq X$ に対して、$U \subseteq V$ ならば、すべての $n \in \mathbb{N}$ について $S(U, n) \subseteq S(V, n)$ が成り立つ。
   - **注意点**：`S` は `X` の開集合だけでなくすべての部分集合 `Set X` を第 1 引数にとる関数として型付けされているが、条件が課されるのは開集合 $U, V$ に対してのみである。また、`IsM3` の時点では $n$ に関する単調性 $S(U, n) \subseteq S(U, n+1)$ は要求されていない。

---

## 2. 主張の逆翻訳

`Proj.L0003.Stmt` の主張を、量化子の順序どおりに字義どおり訳すと次のようになる：

> 宇宙レベル 0 の任意の型 `X : Type` およびその上の任意の位相構造 `[TopologicalSpace X]` に対して、もし `IsM3 X` が成り立つならば（すなわち `X` が `T1Space X` を満たし、かつ任意の開集合 $U$ に対して各 $S(U, n)$ が開かつ $U = \bigcup_{n \in \mathbb{N}} S(U, n) = \bigcup_{n \in \mathbb{N}} \overline{S(U, n)}$ であり、開集合の包含 $U \subseteq V$ に対して各 $n$ で $S(U, n) \subseteq S(V, n)$ となる写像 $S : \mathrm{Set}\,X \to \mathbb{N} \to \mathrm{Set}\,X$ が存在するならば）、ある写像 $S' : \mathrm{Set}\,X \to \mathbb{N} \to \mathrm{Set}\,X$ が存在して、以下をすべて満たす：
> 1. 任意の $U \subseteq X$ について、$U$ が開集合ならば、すべての $n \in \mathbb{N}$ に対して $S'(U, n)$ は開集合であり、$U = \bigcup_{n \in \mathbb{N}} S'(U, n)$ かつ $U = \bigcup_{n \in \mathbb{N}} \overline{S'(U, n)}$ である。
> 2. 任意の $U, V \subseteq X$ について、$U$ と $V$ がともに開集合かつ $U \subseteq V$ ならば、すべての $n \in \mathbb{N}$ に対して $S'(U, n) \subseteq S'(V, n)$ である。
> 3. 任意の $U \subseteq X$ について、$U$ が開集合ならば、すべての $n \in \mathbb{N}$ に対して $S'(U, n) \subseteq S'(U, n + 1)$ である。

---

## 3. Lean 特有の振る舞いの影響

- **宇宙レベルの違い**：`IsM1` や `IsM3` などは `{X : Type*}`（任意の宇宙レベル）で定義されているのに対し、`L0003.Stmt` の量化子は `∀ (X : Type)` となっており、宇宙レベル $0$ の型に制限されている。
- **自然数 `ℕ` の範囲**：`ℕ` は $0$ を含む自然数（$0, 1, 2, \dots$）であり、結論の条件 3 は $n = 0$ から始まるすべての添字について $S'(U, n) \subseteq S'(U, n + 1)$ を要求する。
- **関数の定義域（全域性）**：`S` と `S'` の型はどちらも `Set X → ℕ → Set X` であり、開集合に制限された部分型ではない。条件はすべて `IsOpen U`（および `IsOpen V`）を前提としているため、開集合でない $U$ に対する $S'(U, n)$ の値は制約を受けない（任意でよい）。
- **暗黙の型クラス**：`IsM3 X` は `T1Space X` を仮定しているが、その具体的な意味（一点集合が閉集合であること等）はコード中では展開されず、Mathlib の型クラスに委ねられている。なお、`L0003.Stmt` の結論自体には `T1Space X` は再掲されていない（仮定から `X` 上で既に成立しているため、`S'` の性質のみを述べている）。
- **切り捨て減算・ゼロ除算等**：このコード中の定義・主張には算術演算は `+ 1` のみであり、自然数の切り捨て減算やゼロ除算の影響はない。
- **等式の冗長性に関する構造**：$S'(U, n) \subseteq \overline{S'(U, n)}$ は位相空間の一般的性質であるため、条件 1 の $U = \bigcup_{n \in \mathbb{N}} S'(U, n)$ が成り立つもとでは、$U = \bigcup_{n \in \mathbb{N}} \overline{S'(U, n)}$ は実質的に「すべての $n \in \mathbb{N}$ で $\overline{S'(U, n)} \subseteq U$」に相当するが、コードでは両方の等式がそのまま並置されている。

---

## 4. 端点での意味

- **$X$ が空集合型 `Empty` の場合**：コード末尾の `example` で証明されているとおり、`Empty` に標準位相を入れた空間は `S _ _ = ∅` とおくことで `IsM3` を満たす。このとき開集合は $U = \emptyset$ のみであり、`S' _ _ = ∅` とおけば結論の 3 条件もすべて成り立つ。
- **$U = \emptyset$ の場合**（任意の位相空間 $X$ で）：$\emptyset$ は開集合であり、$\emptyset = \bigcup_{n \in \mathbb{N}} S'(\emptyset, n)$ よりすべての $n \in \mathbb{N}$ で $S'(\emptyset, n) = \emptyset$ が強制される。その場合、$\overline{\emptyset} = \emptyset$、$S'(\emptyset, n) \subseteq S'(V, n)$、$S'(\emptyset, n) \subseteq S'(\emptyset, n + 1)$ はすべて自動的に成立する。
- **$U = X$ の場合**：$X$ 全体は開集合なので、$X = \bigcup_{n \in \mathbb{N}} S'(X, n)$ かつ各 $n$ で $S'(X, n) \subseteq S'(X, n + 1)$ となる（ただし単調増大であっても有限番目で $X$ に到達する必要はない）。
- **$n = 0$ の場合**：$S'(U, 0)$ は開集合で $S'(U, 0) \subseteq S'(U, 1)$ を満たし、空集合であっても構わない。

---

## 5. 空虚さ・自明さについての所見

- **空虚ではない**：コード中の `example` が `∃ (X : Type) (_ : TopologicalSpace X), IsM3 X` を `Empty` によって具体的に構成・証明しているため、`L0003.Stmt` の前件 `IsM3 X` が偽で常に空虚に真になることはない（少なくとも $X = \mathrm{Empty}$ の場合に前件が満たされる）。
- **結論が自明かどうか**：仮定 `IsM3 X` の定義では $S(U, n)$ の $n$ に関する単調性は課されていない。もし単純に $S'(U, n) = U$ と置こうとしても、開かつ閉でない開集合 $U$（$\overline{U} \neq U$）が存在する空間では $U = \bigcup_{n} \overline{S'(U, n)}$ に反するため、恒等的な置き換えによって自明に成り立つわけではない。したがって、`IsM3` の条件を満たす表現 $S$ から、さらに $n$ に関して単調増加な表現 $S'$ を取れるかどうかを問う非自明な主張である。
- **未使用の定義**：`IsClosurePreserving`, `IsSigmaClosurePreserving`, `IsOpenBase`, `IsM1` は同一名前空間 `Proj` 内に定義されているが、`L0003.Stmt` の文面には一切登場しない。

---

## 6. 一文での要約

任意の `Type` 上の位相空間 `X` が `T1Space` であり、各開集合 $U$ に対して包含に関して単調で開集合の列による和集合と閉包の和集合がともに $U$ に一致する表現 $S : \mathrm{Set}\,X \to \mathbb{N} \to \mathrm{Set}\,X$ を持つ（`IsM3 X`）ならば、それらの性質を保ったままさらに $n \in \mathbb{N}$ に関しても包含単調増大（$S'(U, n) \subseteq S'(U, n+1)$）な表現 $S'$ が存在する、という主張である。