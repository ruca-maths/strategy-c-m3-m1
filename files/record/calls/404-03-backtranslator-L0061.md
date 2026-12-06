## 1. 定義の逆翻訳

### `Proj.IsClosurePreserving`
- **展開した意味**：任意の型 `X : Type*` とその上の位相 `[TopologicalSpace X]`、および $X$ の部分集合族 $\mathcal{A} \subseteq \mathcal{P}(X)$ に対し、任意の $\mathcal{A}' \subseteq \mathcal{A}$ について
  $$\overline{\bigcup \mathcal{A}'} = \bigcup_{A \in \mathcal{A}'} \overline{A}$$
  （`closure (⋃₀ 𝒜') = ⋃ A ∈ 𝒜', closure A`）が成り立つこと。
- **注意点**：$\mathcal{A}' = \emptyset$ も含まれる（この場合は両辺とも $\emptyset$ となる）。`closure` は位相空間 `X` における閉包である。

### `Proj.IsSigmaClosurePreserving`
- **展開した意味**：任意の型 `X : Type*` とその上の位相 `[TopologicalSpace X]`、および $\mathcal{B} \subseteq \mathcal{P}(X)$ に対し、写像 $\mathcal{B}_{\mathrm{seq}} : \mathbb{N} \to \mathcal{P}(\mathcal{P}(X))$ が存在して、
  1. $\mathcal{B} = \bigcup_{n \in \mathbb{N}} \mathcal{B}_{\mathrm{seq}}(n)$ であり、かつ
  2. すべての $n \in \mathbb{N}$ に対して $\mathcal{B}_{\mathrm{seq}}(n)$ が `Proj.IsClosurePreserving` を満たすこと。
- **注意点**：$\mathcal{B}_{\mathrm{seq}}(n)$ が $n$ に関して単調増加であることや互いに素であることは要求されていない。$\mathcal{B}_{\mathrm{seq}}(n) = \emptyset$ となる $n$ があってもよい。

### `Proj.IsOpenBase`
- **展開した意味**：任意の型 `X : Type*` とその上の位相 `[TopologicalSpace X]`、および $\mathcal{B} \subseteq \mathcal{P}(X)$ に対し、
  1. すべての $B \in \mathcal{B}$ は $X$ の開集合であり、かつ
  2. すべての $x \in X$ とすべての開集合 $U \subseteq X$（$x \in U$ を満たすもの）に対して、$B \in \mathcal{B}$ が存在し $x \in B \subseteq U$ を満たすこと。
- **注意点**：$\mathcal{B}$ が空集合であっても $X$ が空であれば条件 2 は空虚に満たされる。

### `Proj.IsM1`
- **展開した意味**：任意の型 `X : Type*` とその上の位相 `[TopologicalSpace X]` に対し、
  1. `T1Space X`（Mathlib の $T_1$ 空間型クラス）が成り立ち、
  2. `RegularSpace X`（Mathlib の正則空間型クラス）が成り立ち、かつ
  3. $\mathcal{B} \subseteq \mathcal{P}(X)$ が存在して、`Proj.IsOpenBase ℬ` と `Proj.IsSigmaClosurePreserving ℬ` の両方を満たすこと。
- **注意点**：`T1Space X` と `RegularSpace X` の両方が明示的に連言で要求されている。

### `Proj.IsM3`
- **展開した意味**：任意の型 `X : Type*` とその上の位相 `[TopologicalSpace X]` に対し、
  1. `T1Space X` が成り立ち、かつ
  2. 写像 $S : \mathcal{P}(X) \to \mathbb{N} \to \mathcal{P}(X)$ が存在して、次の 2 条件を満たすこと：
     - すべての開集合 $U \subseteq X$ に対し、
       - すべての $n \in \mathbb{N}$ で $S(U, n)$ は開集合であり、
       - $U = \bigcup_{n \in \mathbb{N}} S(U, n)$ であり、かつ
       - $U = \bigcup_{n \in \mathbb{N}} \overline{S(U, n)}$（閉包は $X$ におけるもの）であること。
     - すべての開集合 $U, V \subseteq X$ に対し、$U \subseteq V$ ならばすべての $n \in \mathbb{N}$ で $S(U, n) \subseteq S(V, n)$ であること。
- **注意点**：$S$ の第 1 引数の型は `Set X` 全体であり、開集合でない集合 $U$ に対する値 $S(U, n)$ には何の条件も課されていない。また $S(U, n)$ について $n$ に関する単調性は要求されていない。第 3 式 $U = \bigcup_{n \in \mathbb{N}} \overline{S(U, n)}$ と第 2 式 $U = \bigcup_{n \in \mathbb{N}} S(U, n)$ を合わせると、すべての $n$ で $S(U, n) \subseteq \overline{S(U, n)} \subseteq U$ となることを意味する。

### `Proj.Aux.L0061.IsM0`
- **展開した意味**：任意の型 `X : Type*` とその上の位相 `[TopologicalSpace X]` に対し、
  1. `T1Space X` が成り立ち、
  2. `RegularSpace X` が成り立ち、かつ
  3. $\mathcal{B} \subseteq \mathcal{P}(X)$ が存在して、
     - `Proj.IsOpenBase ℬ`、
     - `Proj.IsSigmaClosurePreserving ℬ`、および
     - すべての $B \in \mathcal{B}$ に対して `IsClopen B`（$B$ は $X$ において開かつ閉である）
     を満たすこと。
- **注意点**：`Proj.IsM1 X` の定義における $\mathcal{B}$ の存在条件に `∀ B ∈ ℬ, IsClopen B` を追加した条件である。したがって `Aux.L0061.IsM0 X` が成り立てば `IsM1 X` も直ちに従う。

---

## 2. 主張の逆翻訳

### `Proj.Aux.L0061.IsM0`
上の「1. 定義の逆翻訳」の `Proj.Aux.L0061.IsM0` のとおり、型 `X : Type*` とその上の位相 `[TopologicalSpace X]` に関する命題として、
> 「`X` は `T1Space X` かつ `RegularSpace X` を満たし、さらにすべての元が開かつ閉（`IsClopen`）であって開基（`IsOpenBase`）をなし、ある列 $\mathcal{B}_{\mathrm{seq}} : \mathbb{N} \to \mathcal{P}(\mathcal{P}(X))$ の和集合 $\bigcup_{n \in \mathbb{N}} \mathcal{B}_{\mathrm{seq}}(n)$ として書けて各 $\mathcal{B}_{\mathrm{seq}}(n)$ が任意の空でない・空を含む部分族の和集合の閉包と閉包の和集合を一致させる（`IsClosurePreserving`）ような部分集合族 $\mathcal{B} \subseteq \mathcal{P}(X)$ が存在する。」

### `Proj.L0061.Stmt`
量化子の順序どおりに字義どおりに訳すと、次のとおりである：

> 宇宙レベル $0$ の任意の型 `X : Type` および `X` 上の任意の位相 `[TopologicalSpace X]` に対して、もし `X` が `Proj.Aux.L0061.IsM0 X` を満たすならば、`X` の**任意の**部分集合 `F : Set X` に対して（`F` に部分型 `↥F` 上の部分空間位相を入れた位相空間として）、次の 3 つが同時に成り立つ：
> 1. `Proj.Aux.L0061.IsM0 F`（部分空間 `↥F` が `T1Space` かつ `RegularSpace` を満たし、開かつ閉集合のみからなる可算個の閉包保存族の和である開基を持つ）、
> 2. `Proj.IsM1 F`（部分空間 `↥F` が `T1Space` かつ `RegularSpace` を満たし、可算個の閉包保存族の和である開基を持つ）、かつ
> 3. `Proj.IsM3 F`（部分空間 `↥F` が `T1Space` を満たし、開集合 $U \subseteq F$ に対し開集合の列 $S(U, n) \subseteq F$ を $U = \bigcup_{n \in \mathbb{N}} S(U, n) = \bigcup_{n \in \mathbb{N}} \overline{S(U, n)}^{F}$ かつ開集合の包含 $U \subseteq V$ について単調 $S(U, n) \subseteq S(V, n)$ となるように割り当てる関数 $S : \mathcal{P}(F) \to \mathbb{N} \to \mathcal{P}(F)$ が存在する）。

---

## 3. Lean 特有の振る舞いの影響

1. **`F : Set X` に対する型強制と部分空間位相**：
   `L0061.Stmt` では `F : Set X` と宣言されているが、`Aux.L0061.IsM0 F`、`IsM1 F`、`IsM3 F` は第 1 引数に型（`Type*`）を要求するため、Lean の `CoeSort` により部分型 `↥F`（`{ x : X // x ∈ F }`）へ自動的に型強制される。さらに第 2 引数の暗黙の型クラス引数 `[TopologicalSpace ↥F]` は、Mathlib のインスタンス（部分空間位相 / 誘導位相）により自動的に供給される。したがって結論の閉包 `closure`、開集合 `IsOpen`、開かつ閉 `IsClopen`、`T1Space`、`RegularSpace` はすべて $X$ ではなく部分空間 `↥F` 上の位相に関するものになる。
2. **`F : Set X` に追加の仮定がないこと**：
   `IsClosed F` や `IsOpen F` や `F.Nonempty` といった仮定は一切存在しない。開集合でも閉集合でもない任意の部分集合 $F \subseteq X$ に対して主張されている。
3. **宇宙レベルの制限**：
   `IsM0`、`IsM1`、`IsM3` はいずれも `{X : Type*}` または `(X : Type*)`（任意の宇宙レベル）で定義されているが、`L0061.Stmt` は `∀ (X : Type)` と明示的に書かれているため、`Type 0` に属する位相空間のみを対象としている。
4. **`ℕ` の添字と数列の非単調性・非排反性**：
   `IsSigmaClosurePreserving` および `IsM3` で用いられる `ℕ` は $0$ を含む自然数 $\{0, 1, 2, \dots\}$ である。`ℬseq : ℕ → Set (Set X)` に単調性や排反性はなく、`S : Set X → ℕ → Set X` も開集合以外での振る舞いに制限がない。
5. **Mathlib 型クラスの意味の依存**：
   `T1Space`、`RegularSpace`、`IsClopen`、`closure`、`IsOpen` は `Mathlib.Topology.Separation.Regular` およびその推移的インポート先の定義に依存している。特に `RegularSpace` 単体に $T_1$ 性が含まれないため、`IsM0` と `IsM1` では `T1Space` と `RegularSpace` の両方が書かれている。

---

## 4. 端点での意味

- **`X = Empty`（空空間）のとき**：
  コード末尾の `example` が示しているように、`X = Empty`、$\mathcal{B} = \emptyset$、$\mathcal{B}_{\mathrm{seq}}(n) = \emptyset$ とおけば `Aux.L0061.IsM0 Empty` が成り立つ（`T1Space`・`RegularSpace` の全称条件および `IsOpenBase`・`IsClopen` の条件は空虚に真となり、`IsClosurePreserving` は $\mathcal{A}' = \emptyset$ のみとなって両辺が $\emptyset$ で一致する）。唯一の部分集合は $F = \emptyset$ であり、`↥F` も空な型となるため、`IsM0 F ∧ IsM1 F ∧ IsM3 F`（$S(U, n) = \emptyset$ ととれる）も成り立つ。
- **`F = ∅`（任意の空間 $X$ の空部分集合）のとき**：
  部分空間 `↥(∅ : Set X)` は空な型となり、上の `X = Empty` の場合と同様に、`IsM0 F ∧ IsM1 F ∧ IsM3 F` は $X$ の性質によらず常に成り立つ。
- **`F = Set.univ`（$X$ 全体）のとき**：
  `↥(Set.univ : Set X)` は $X$ と同相であるため、仮定 `Aux.L0061.IsM0 X` から `Aux.L0061.IsM0 F` および `IsM1 F` はそのまま従う。一方、`IsM3 F` は仮定の直接的な言い換えではない。
- **`F = {x}`（一点集合）のとき**：
  `↥{x}` は一点型であり、部分空間位相では $\emptyset$ と全体集合のみが開（かつ閉）となるため、$\mathcal{B} = \{\text{Set.univ}\}$、$\mathcal{B}_{\mathrm{seq}}(n) = \mathcal{B}$、$S(U, n) = U$ ととることで `IsM0 F ∧ IsM1 F ∧ IsM3 F` が成り立つ。
- **`IsM3` において $U = \emptyset$ のとき**：
  $\emptyset = \bigcup_{n \in \mathbb{N}} S(\emptyset, n)$ より、すべての $n \in \mathbb{N}$ について $S(\emptyset, n) = \emptyset$ となる。

---

## 5. 空虚さ・自明さについての所見

- **仮定の非空虚性**：
  コード内の `example` が `X = Empty` によって `Aux.L0061.IsM0 X` の構成例を与えているため、`L0061.Stmt` の前提は空虚ではない（偽を仮定して自明に真になっているわけではない）。
- **結論の冗長性**：
  `L0061.Stmt` の結論 `Aux.L0061.IsM0 F ∧ IsM1 F ∧ IsM3 F` のうち、`Aux.L0061.IsM0 F` を展開すると `IsM1 F` の構成要素がすべて含まれており、さらに `∀ B ∈ ℬ, IsClopen B` が加わっている。したがって `IsM1 F` は `Aux.L0061.IsM0 F` から論理的に即座に従い、主張としては冗長である。
- **一般性（非自明性）**：
  `F : Set X` には閉性や開性などの制限が一切なく、`X` のすべての部分集合にわたって量化されている。また `X` は宇宙レベル 0（`Type`）に制限されているものの、非空かつ無限の位相空間も対象に含まれており、主張全体として自明に真になる構造にはなっていない。

---

## 6. 一文での要約

`Proj.Aux.L0061.IsM0` は「$T_1$ かつ正則であって、開かつ閉集合のみからなり可算個の閉包保存族の和として表される開基を持つ位相空間」という性質を定義し、`Proj.L0061.Stmt` は「`Type 0` に属する位相空間 $X$ が `Aux.L0061.IsM0` を満たすならば、$X$ の（開・閉などの条件を問わない）任意の部分集合 $F$ に部分空間位相を入れた空間もまた `Aux.L0061.IsM0`、`Proj.IsM1`、および `Proj.IsM3` をすべて満たす」と主張している。