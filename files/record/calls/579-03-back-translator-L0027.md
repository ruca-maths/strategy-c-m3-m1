## 1. 定義の逆翻訳

### `Proj.IsClosurePreserving`
- **シグネチャ**: `{X : Type*} [TopologicalSpace X] (𝒜 : Set (Set X)) : Prop`
- **展開した意味**: 任意の宇宙レベルの位相空間 $X$ と、その部分集合の族 $\mathcal{A} \subseteq \mathcal{P}(X)$ に対し、$\mathcal{A}$ の任意の部分族 $\mathcal{A}' \subseteq \mathcal{A}$ をとるとき、$\mathcal{A}'$ に属する集合の和集合 $\bigcup_{A \in \mathcal{A}'} A$（`⋃₀ 𝒜'`）の $X$ における閉包が、$\mathcal{A}'$ に属する各集合 $A$ の $X$ における閉包の和集合 $\bigcup_{A \in \mathcal{A}'} \operatorname{cl}_X(A)$ に等しいこと。
- **注意点**: 部分族 $\mathcal{A}'$ は空族や無限族を含む任意の部分族である。

### `Proj.IsSigmaClosurePreserving`
- **シグネチャ**: `{X : Type*} [TopologicalSpace X] (ℬ : Set (Set X)) : Prop`
- **展開した意味**: 位相空間 $X$ の部分集合の族 $\mathcal{B} \subseteq \mathcal{P}(X)$ に対し、自然数 $\mathbb{N}$ で添字付けられた部分集合族の列 $\mathcal{B}_{\mathrm{seq}} : \mathbb{N} \to \mathcal{P}(\mathcal{P}(X))$ が存在して、
  1. $\mathcal{B} = \bigcup_{n \in \mathbb{N}} \mathcal{B}_{\mathrm{seq}}(n)$ であり、かつ
  2. すべての $n \in \mathbb{N}$ について `Proj.IsClosurePreserving` $(\mathcal{B}_{\mathrm{seq}}(n))$ が成り立つこと。
- **注意点**: 各 $\mathcal{B}_{\mathrm{seq}}(n)$ が互いに素であることは要求されていない。また空であってもよい。

### `Proj.IsOpenBase`
- **シグネチャ**: `{X : Type*} [TopologicalSpace X] (ℬ : Set (Set X)) : Prop`
- **展開した意味**: 位相空間 $X$ の部分集合の族 $\mathcal{B} \subseteq \mathcal{P}(X)$ に対し、次の2つがともに成り立つこと：
  1. $\mathcal{B}$ に属するすべての集合 $B$ は $X$ の開集合である（`IsOpen B`）。
  2. 任意の点 $x \in X$ と任意の $X$ の開集合 $U$ に対し、$x \in U$ ならば、ある $B \in \mathcal{B}$ が存在して $x \in B$ かつ $B \subseteq U$ が成り立つ。
- **注意点**: 全体の和が $X$ になることは第2条件で $U = X$（`Set.univ`）をとれば導かれる。

### `Proj.IsM1`
- **シグネチャ**: `(X : Type*) [TopologicalSpace X] : Prop`
- **展開した意味**: 任意の宇宙レベルの位相空間 $X$ に対し、次の3つの連言が成り立つこと：
  1. $X$ が Mathlib の `T1Space X`（$T_1$ 分離公理を表す型クラス）を満たすこと。
  2. $X$ が Mathlib の `RegularSpace X`（正則空間を表す型クラス）を満たすこと。
  3. ある部分集合族 $\mathcal{B} \subseteq \mathcal{P}(X)$ が存在して、`Proj.IsOpenBase ℬ` かつ `Proj.IsSigmaClosurePreserving ℬ` が成り立つこと。
- **注意点**: ここでは `T1Space X` と `RegularSpace X` の両方が明示的に連言で課されている。

---

## 2. 主張の逆翻訳

### `Proj.L0027.Stmt`
**宇宙レベル 0 の**任意の型 `X : Type`、その上の任意の位相空間構造 `[TopologicalSpace X]`、および $X$ の任意の部分集合 `F : Set X` について、次の3つの命題が**すべて同時に**成り立つ（3つの含意の連言）：

1. **第1の主張**:
   もし `Proj.IsM1 X` が成り立ち、かつ「`Proj.IsOpenBase ℬ` かつ `Proj.IsSigmaClosurePreserving ℬ` であり、さらにすべての $B \in \mathcal{B}$ について
   $$\operatorname{cl}_X(B) \cap F \subseteq \iota\bigl(\operatorname{cl}_F(\iota^{-1}(B))\bigr)$$
   （ここで $\iota : \text{↥}F \to X$ は部分型 $\text{↥}F = \{x : X \mid x \in F\}$ からの標準単射 `Subtype.val`、$\operatorname{cl}_F$ は部分空間位相における閉包）を満たす族 $\mathcal{B} \subseteq \mathcal{P}(X)$ が存在する」ならば、部分型 $\text{↥}F$（部分空間位相を入れたもの）について `Proj.IsM1 (↥F)` が成り立つ。

2. **第2の主張**:
   もし `Proj.IsM1 X` が成り立ち、かつ $F$ が $X$ の開集合（`IsOpen F`）ならば、`Proj.IsM1 (↥F)` が成り立つ。

3. **第3の主張**:
   もし `Proj.IsM1 X` が成り立ち、かつ $F$ が $X$ で稠密（`Dense F`）ならば、`Proj.IsM1 (↥F)` が成り立つ。

---

## 3. Lean 特有の振る舞いの影響

- **宇宙レベルの制限（`Type*` vs `Type`）**:
  `Proj.IsM1` や `Proj.IsOpenBase` などの定義は任意の宇宙レベル `{X : Type*}` で与えられているが、`Proj.L0027.Stmt` の全称量化は `(X : Type)`、すなわち宇宙レベル $0$（`Type 0`）に固定されている。高階宇宙に属する位相空間については直接何も主張していない。
- **部分集合の型へのコアーション（`↥F`）と誘導位相**:
  `F : Set X` に対して `IsM1 (↥F)` と書かれており、部分型 `{x : X // x ∈ F}` に自動変換（`CoeSort`）され、Mathlib の型クラス推論により `Subtype.topologicalSpace`（`Subtype.val` による誘導位相／部分空間位相）が入る。
- **`closure` の働く空間の切り替えと `Subtype.val ''`**:
  式 `closure B ∩ F ⊆ Subtype.val '' closure ((Subtype.val ⁻¹' B) : Set F)` では：
  - 左辺の `closure B` は $X$ 上の位相における閉包であり、`∩ F` は `Set X` における共通部分である。
  - 右辺の `(Subtype.val ⁻¹' B) : Set F` は $\text{↥}F$ の部分集合としての逆像（型注釈 `: Set F` でも `↥F` へのコアーションが働く）、その外側の `closure` は $\text{↥}F$ の部分空間位相における閉包、さらに `Subtype.val ''` はそれを $X$ の部分集合へ押し出した像である。
  - 左辺・右辺ともに `Set X` の要素として比較されている。
- **第1の主張における `ℬ` の二重量化**:
  前件に `IsM1 X`（内部に $\exists \mathcal{B}$ を含む）と、別個の $\exists \mathcal{B}$ が並んでいる。両者の $\mathcal{B}$ が同一である必要はないが、後者の $\mathcal{B}$ は前者の条件に加えて $\operatorname{cl}_X(B) \cap F \subseteq \iota(\operatorname{cl}_F(\iota^{-1}(B)))$ を満たすため、`IsM1 X` の第3条件は論理的には冗長で、実質的に `T1Space X ∧ RegularSpace X` だけが追加情報となっている。

---

## 4. 端点での意味

- **$X = \text{Empty}$（空集合）のとき**:
  - `T1Space Empty` と `RegularSpace Empty` は空虚に成り立ち、$\mathcal{B} = \emptyset$（および定数写像 $\mathcal{B}_{\mathrm{seq}}(n) = \emptyset$）により `IsOpenBase ∅` と `IsSigmaClosurePreserving ∅` が成り立つため、`IsM1 Empty` は真である。
  - 部分集合 $F$ は $\emptyset$ のみであり、`↥∅` も空な型となるため `IsM1 (↥∅)` も真であり、3つの主張はすべて成り立つ。
- **$F = \emptyset$（任意の位相空間 $X$ に対して）のとき**:
  - `↥∅` は空な型であるため、`IsM1 (↥∅)` は（空の空間に関する上記と同じ理由で）常に真となる。
  - したがって3つの含意はすべて結論が真であり、自明に成り立つ（なお第3の主張の前件 `Dense ∅` は $X$ が非空なら偽になるため、二重に空虚に真となる）。
- **$F = \text{Set.univ}$（$X$ 全体）のとき**:
  - `↥Set.univ` は $X$ と位相同型である。
  - 第1の主張では、任意の $B \subseteq X$ に対して $\iota(\operatorname{cl}_{X}(\iota^{-1}(B))) = \operatorname{cl}_X(B) = \operatorname{cl}_X(B) \cap X$ が成り立つため、`IsM1 X` が与える族 $\mathcal{B}$ をそのまま使えば前件が自動的に満たされ、結論 `IsM1 (↥Set.univ)` に帰着する。
  - 第2の主張（`IsOpen Set.univ` は真）および第3の主張（`Dense Set.univ` は真）も同様に `IsM1 X → IsM1 (↥Set.univ)` に帰着する。
- **1点集合 $X = \text{Unit}$ のとき**:
  - $X$ は $T_1$ かつ正則であり、$\mathcal{B} = \{\text{Set.univ}\}$ をとれば `IsOpenBase` かつ `IsSigmaClosurePreserving` となるので `IsM1 Unit` は真である。部分集合は $F = \emptyset$ または $F = \text{Set.univ}$ のみであり、いずれも結論が真となる。

---

## 5. 空虚さ・自明さについての所見

- **仮定の充足可能性**:
  空な空間、1点空間、離散空間、可算基をもつ正則 $T_1$ 空間などは `Proj.IsM1 X` を満たすため、仮定が空虚に偽であるということはない。
- **包含関係 `closure B ∩ F ⊆ Subtype.val '' closure ((Subtype.val ⁻¹' B) : Set F)` の意味**:
  なお逆向きの包含 $\iota(\operatorname{cl}_F(\iota^{-1}(B))) \subseteq \operatorname{cl}_X(B) \cap F$ は任意の部分空間と任意の $B \subseteq X$ に対して常に成り立つ（連続写像 $\iota$ による閉包の保存と $\iota(\text{↥}F) = F$ による）が、本主張の前件が課している向き（`closure B ∩ F ⊆ ...`）は一般の $B, F$ に対しては自明には成り立たない（たとえば $B$ が $F$ と交わらないが $B$ の閉包が $F$ と交わる場合、左辺は非空で右辺は $\emptyset$ になる）。したがって、第1の主張の前件は非自明な制約である。
- **全体として**:
  全体は空虚でも自明でもない非自明な命題である。

---

## 6. 一文での要約

宇宙レベル $0$ の任意の位相空間 $X$ が「$T_1$ かつ正則で $\sigma$-閉包保存開基をもつ」とき、その任意の部分空間 $F$について、(1) 各要素 $B$ が $\operatorname{cl}_X(B) \cap F \subseteq \iota(\operatorname{cl}_F(\iota^{-1}(B)))$ を満たすような $\sigma$-閉包保存開基 $\mathcal{B}$ が $X$ に存在する場合、(2) $F$ が開集合である場合、(3) $F$ が稠密である場合、のそれぞれにおいて $F$（部分空間位相）もまた「$T_1$ かつ正則で $\sigma$-閉包保存開基をもつ」という3つの主張の連言である。
