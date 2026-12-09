## 1. 定義の逆翻訳

- **名前**：`Proj.IsClosurePreserving`
  - **展開した意味**：任意の宇宙レベル `Type*` の位相空間 `X` とその部分集合族 `𝒜 : Set (Set X)` に対し、`𝒜` の任意の部分族 `𝒜' ⊆ 𝒜` について、`𝒜'` に属するすべての集合の和集合 `⋃₀ 𝒜'` の閉包 `closure (⋃₀ 𝒜')` が、各 `A ∈ 𝒜'` の閉包 `closure A` の和集合 `⋃ A ∈ 𝒜', closure A` に等しいという性質。
  - **注意点**：`𝒜'` は有限や可算に限らない任意の部分族である。`𝒜' = ∅` のときは両辺とも `∅` になり自動的に成立する。

- **名前**：`Proj.IsSigmaClosurePreserving`
  - **展開した意味**：位相空間 `X` の部分集合族 `ℬ : Set (Set X)` に対し、自然数 `ℕ` で添字付けられた部分集合族の列 `ℬseq : ℕ → Set (Set X)` が存在して、`ℬ = ⋃ n : ℕ, ℬseq n` であり、かつ各 `n : ℕ` について `IsClosurePreserving (ℬseq n)` が成り立つという性質。
  - **注意点**：`ℬseq` が単調増大であることや互いに素であることは要求されていない。また `ℬseq n = ∅` を含んでもよい。

- **名前**：`Proj.IsOpenBase`
  - **展開した意味**：位相空間 `X` の部分集合族 `ℬ : Set (Set X)` に対し、(1) `ℬ` に属するすべての集合 `B` が開集合であり、かつ (2) 任意の点 `x : X` と任意の開集合 `U : Set X` について `x ∈ U` ならば `x ∈ B` かつ `B ⊆ U` を満たす `B ∈ ℬ` が存在する、という性質。
  - **注意点**：`B ∈ ℬ` の開集合性が明示的に課されている。

- **名前**：`Proj.IsM1`
  - **展開した意味**：任意の宇宙レベル `Type*` の位相空間 `X` に対し、型クラス `T1Space X` と `RegularSpace X` の両方が成り立ち、かつ `IsOpenBase ℬ` と `IsSigmaClosurePreserving ℬ` をともに満たす部分集合族 `ℬ : Set (Set X)` が存在する、という性質。
  - **注意点**：`T1Space` と `RegularSpace` の具体的な内容は `Mathlib.Topology.Separation.Regular` の型クラス定義に依存する。

- **名前**：`Proj.Aux.L0107.IsSemiBase`
  - **展開した意味**：任意の宇宙レベル `Type*` の位相空間 `Z` とその部分集合族 `𝒬 : Set (Set Z)` に対し、任意の点 `z : Z` と任意の `Z` の開集合 `U : Set Z` について、もし `z ∈ U` ならば、`𝒬` に属する集合 `Q` が存在して、`z` が `Q` の内部 `interior Q` に属し（`z ∈ interior Q`）、かつ `Q ⊆ U` が成り立つ、という性質。
  - **注意点**：`Q ∈ 𝒬` 自身が開集合であることや閉集合であることは一切要求されていない（任意の部分集合でありうる）。`z ∈ interior Q` から `z ∈ Q` とはなるが、`Q` 自体は開であるとは限らない。

- **名前**：`Proj.Aux.L0107.IsM2`
  - **展開した意味**：任意の宇宙レベル `Type*` の位相空間 `Z` に対し、型クラス `T1Space Z` と `RegularSpace Z` の両方が成り立ち、かつ `Aux.L0107.IsSemiBase ℬ` と `IsSigmaClosurePreserving ℬ` をともに満たす部分集合族 `ℬ : Set (Set Z)` が存在する、という性質。
  - **注意点**：`IsM1` との相違点は、`ℬ` に対する条件が `IsOpenBase ℬ` から `Aux.L0107.IsSemiBase ℬ` に置き換わっている点のみである。

- **名前**：`Proj.L0107.Stmt`
  - **展開した意味**：次の第2節に記す2つの全称命題の連言（`∧`）として定義された命題（`abbrev`）。

---

## 2. 主張の逆翻訳

`Proj.L0107.Stmt` は次の2つの主張の連言（かつ）である：

1. **第1の連言肢**：
   任意の型 `Z : Type`（宇宙レベル 0）およびその上の任意の位相空間構造 `[TopologicalSpace Z]` に対して、もし `Z` が `T1Space Z` かつ `RegularSpace Z` を満たし、さらに
   - 任意の `z : Z` と任意の開集合 `U : Set Z` について `z ∈ U` ならば `z ∈ interior Q` かつ `Q ⊆ U` となる `Q ∈ ℬ` が存在し、かつ
   - ある列 `ℬseq : ℕ → Set (Set Z)` が存在して `ℬ = ⋃ n : ℕ, ℬseq n` であり、各 `n : ℕ` について任意の `𝒜' ⊆ ℬseq n` に対し `closure (⋃₀ 𝒜') = ⋃ A ∈ 𝒜', closure A` が成り立つ
   ような `ℬ : Set (Set Z)` が存在するならば、次の2つがともに成り立つ：
   - **(1a)** `Z` の部分集合族 `𝒬 : Set (Set Z)` が存在して、
     - 任意の `z : Z` と任意の開集合 `U : Set Z` について `z ∈ U` ならば `z ∈ interior Q` かつ `Q ⊆ U` となる `Q ∈ 𝒬` が存在し、
     - ある列 `𝒬seq : ℕ → Set (Set Z)` が存在して `𝒬 = ⋃ n : ℕ, 𝒬seq n` であり、各 `n : ℕ` について任意の `𝒜' ⊆ 𝒬seq n` に対し `closure (⋃₀ 𝒜') = ⋃ A ∈ 𝒜', closure A` が成り立ち、かつ
     - `𝒬` に属するすべての集合 `Q` が `Z` の閉集合（`IsClosed Q`）である。
   - **(1b)** 任意の `Z` の部分集合 `Y : Set Z` に対して、`Y` を部分型 `↥Y`（`{ z : Z // z ∈ Y }`）とみなし `Z` からの誘導（部分空間）位相を入れた位相空間が、`T1Space ↥Y` かつ `RegularSpace ↥Y` を満たし、かつその部分空間位相に関して `Aux.L0107.IsSemiBase ℬ_Y` と `IsSigmaClosurePreserving ℬ_Y` をともに満たす部分集合族 `ℬ_Y : Set (Set ↥Y)` が存在する。

2. **第2の連言肢**：
   任意の型 `X : Type`（宇宙レベル 0）およびその上の任意の位相空間構造 `[TopologicalSpace X]` に対して、もし `X` が `T1Space X` かつ `RegularSpace X` を満たし、さらに
   - `ℬ` のすべての要素 `B` が `X` の開集合であり、
   - 任意の `x : X` と任意の開集合 `U : Set X` について `x ∈ U` ならば `x ∈ B` かつ `B ⊆ U` となる `B ∈ ℬ` が存在し、かつ
   - ある列 `ℬseq : ℕ → Set (Set X)` が存在して `ℬ = ⋃ n : ℕ, ℬseq n` であり、各 `n : ℕ` について任意の `𝒜' ⊆ ℬseq n` に対し `closure (⋃₀ 𝒜') = ⋃ A ∈ 𝒜', closure A` が成り立つ
   ような `ℬ : Set (Set X)` が存在するならば、任意の `X` の部分集合 `Y : Set X` に対して、`Y` を部分型 `↥Y`（`{ x : X // x ∈ Y }`）とみなし `X` からの誘導（部分空間）位相を入れた位相空間が、`T1Space ↥Y` かつ `RegularSpace ↥Y` を満たし、かつその部分空間位相に関して `Aux.L0107.IsSemiBase ℬ_Y` と `IsSigmaClosurePreserving ℬ_Y` をともに満たす部分集合族 `ℬ_Y : Set (Set ↥Y)` が存在する。

---

## 3. Lean 特有の振る舞いの影響

- **宇宙レベルの制限（`Type` vs `Type*`）**：
  `IsClosurePreserving`、`IsSigmaClosurePreserving`、`IsOpenBase`、`IsM1`、`IsSemiBase`、`IsM2` は多相な宇宙レベル `Type*` で定義されているが、`L0107.Stmt` では `(Z : Type)` および `(X : Type)` すなわち宇宙レベル `0`（`Type 0`）のみを全称量化している。`Type 1` 以上の型上の位相空間について `L0107.Stmt` は何も主張していない。
- **`Set` から型への暗黙の型強制（`CoeSort`）と誘導位相の型クラス解決**：
  `∀ Y : Set Z, Aux.L0107.IsM2 Y` および `∀ Y : Set X, Aux.L0107.IsM2 Y` において、`Y` は `Set Z`（または `Set X`）の元であるが、`IsM2` の第1引数は `Type*` 型を要求するため、Lean によりサブタイプ `↥Y`（`{ z : Z // z ∈ Y }`）への暗黙の型強制が入る。同時に `[TopologicalSpace ↥Y]` には `Subtype.instTopologicalSpace`（包含写像による誘導位相＝部分空間位相）が型クラス推論により補われる。したがって結論における `interior`、`closure`、`IsOpen`、`T1Space`、`RegularSpace` はすべて全体空間ではなく部分空間 `↥Y` の相対位相に関するものになる。
- **空集合・空族での和集合**：
  `IsSigmaClosurePreserving` の `⋃ n : ℕ, ℬseq n` では一部の `n`（あるいはすべて）で `ℬseq n = ∅` となることが許される。また `IsClosurePreserving` 内の `⋃₀ 𝒜'` と `⋃ A ∈ 𝒜', closure A` は `𝒜' = ∅` のときともに `∅` になり自動的に等しい。
- **`T1Space` と `RegularSpace` の並置**：
  Mathlib の `RegularSpace` は単独では $T_1$ を含まないため、`IsM1` と `IsM2` の双方で `T1Space` と `RegularSpace` が明示的に連言で課されている。
- **算術演算**：
  自然数の減算や除算など、切り捨てやゼロ除算の影響を受ける演算は式中に現れない。

---

## 4. 端点での意味

- **空空間（`Z = Empty` や `X = Empty`）または `Y = ∅` のとき**：
  `T1Space`、`RegularSpace`、および点に関する全称量化を含む `IsSemiBase`・`IsOpenBase` はすべて空虚に真となる。集合族を `∅`（列 `ℬseq _ := ∅`）ととれば `IsSigmaClosurePreserving ∅` および `∀ Q ∈ ∅, IsClosed Q` も真になるため、仮定も結論（`IsM2 ↥∅` を含む）もともに成り立つ。
- **1点空間（`Z = Unit` 等）または単元集合 `Y = {x}` のとき**：
  開集合は `∅` と `Set.univ` のみであり、`T1Space` と `RegularSpace` は成り立つ。`𝒬 = {Set.univ}`（あるいは `ℬ = {Set.univ}`）とすれば、`interior Set.univ = Set.univ` かつ `IsClosed Set.univ` であり、部分族は `∅` と `{Set.univ}` のみなので `IsClosurePreserving` も成立し、すべての結論が成り立つ。
- **`Y = Set.univ` のとき**：
  `↥(Set.univ)` は元の空間と同相である。第2の連言肢を `Y = Set.univ` に適用すると（同相を介した）`IsM1 X → IsM2 X` になるが、任意の開集合 `B` は `interior B = B` を満たすため `IsOpenBase ℬ` から `IsSemiBase ℬ` が直ちに従い、この特殊ケースは定義から容易に成り立つ。

---

## 5. 空虚さ・自明さについての所見

- **空虚ではない**：
  空空間、1点空間、あるいは任意の有限離散空間は `IsM1` と `IsM2` の仮定を満たすため、仮定が常に偽になるという意味での空虚さはない。
- **全体としては自明ではない**：
  `Y = ∅`、1点集合、あるいは `Y = Set.univ` における第2連言肢は容易だが、一般の空間と任意の部分集合 `Y` に対しては、
  - (1a) 一般の（閉とは限らない）集合からなる `IsSemiBase` かつ `IsSigmaClosurePreserving` な族の存在から、すべて閉集合からなる同様の族の存在を導くこと、
  - (1b) および第2連言肢において、全体空間上の条件が任意の部分空間 `↥Y`（誘導位相）へ遺伝すること（`T1Space` と `RegularSpace` の遺伝はさておき、閉包保存性と `interior` に関する族の性質の部分空間への移送）
  を主張しており、定義展開だけで直ちに真になる自明な命題ではない。

---

## 6. 一文での要約

宇宙レベル 0 の位相空間について、`T1Space`・`RegularSpace` かつ $\sigma$-閉包保存的な（各点とその開近傍の間に、その点を内部に含む要素を持つ）集合族を備えた空間（`IsM2`）では、その集合族をすべて閉集合からなるものに取り替えられるとともに任意の部分空間も再び同じ性質（`IsM2`）を満たし、さらに `T1Space`・`RegularSpace` かつ $\sigma$-閉包保存的な開基を備えた空間（`IsM1`）の任意の部分空間もその性質（`IsM2`）を満たす、という主張である。
