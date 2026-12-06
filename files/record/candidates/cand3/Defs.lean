import Mathlib.Topology.Separation.Regular

/-!
# Defs: M₁ 空間と M₃ 空間（層状空間）の定義

`SPEC.md` 第2節および第10節（G0 決定）に基づく、`MainStatement` の定式化に必要な最小限の定義群。
T₁ 空間および正則空間には Mathlib の `T1Space`・`RegularSpace` を用い、
閉包保存族・σ-閉包保存族・開基・M₁ 空間・M₃ 空間を以下に定義する。
-/

namespace Proj

/-- SPEC §2.2: 部分集合族 `𝒜 : Set (Set X)` が閉包保存（closure-preserving）であるとは、
任意の部分族 `𝒜' ⊆ 𝒜` に対して `closure (⋃₀ 𝒜') = ⋃ A ∈ 𝒜', closure A` が成り立つことである。 -/
def IsClosurePreserving {X : Type*} [TopologicalSpace X] (𝒜 : Set (Set X)) : Prop :=
  ∀ 𝒜' ⊆ 𝒜, closure (⋃₀ 𝒜') = ⋃ A ∈ 𝒜', closure A

/-- SPEC §2.3, §3 A7: 部分集合族 `ℬ : Set (Set X)` が σ-閉包保存（σ-closure-preserving）
であるとは、`ℕ` 添字の族の列 `ℬₙ : ℕ → Set (Set X)` が存在して、`ℬ = ⋃ n, ℬₙ n` かつ
すべての `n : ℕ` に対して `IsClosurePreserving (ℬₙ n)` が成り立つことである。 -/
def IsSigmaClosurePreserving {X : Type*} [TopologicalSpace X] (ℬ : Set (Set X)) : Prop :=
  ∃ ℬₙ : ℕ → Set (Set X), ℬ = (⋃ n, ℬₙ n) ∧ ∀ n : ℕ, IsClosurePreserving (ℬₙ n)

/-- SPEC §2.4: 部分集合族 `ℬ : Set (Set X)` が開基（open base）であるとは、
(i) すべての `B ∈ ℬ` が開集合であり、かつ
(ii) 任意の `x : X` と `x ∈ U` を満たす任意の開集合 `U : Set X` に対して、
`x ∈ B ∧ B ⊆ U` を満たす `B ∈ ℬ` が存在することである。 -/
def IsOpenBase {X : Type*} [TopologicalSpace X] (ℬ : Set (Set X)) : Prop :=
  (∀ B ∈ ℬ, IsOpen B) ∧
  (∀ x : X, ∀ U : Set X, IsOpen U → x ∈ U → ∃ B ∈ ℬ, x ∈ B ∧ B ⊆ U)

/-- SPEC §2.1, §2.4: 位相空間 `X` が M₁ 空間であるとは、
`X` が T₃ 空間（T₁ 空間 `T1Space X` かつ正則空間 `RegularSpace X`）であり、
かつ σ-閉包保存な開基 `ℬ : Set (Set X)` を持つことである。 -/
def IsM1 (X : Type*) [TopologicalSpace X] : Prop :=
  T1Space X ∧ RegularSpace X ∧
    ∃ ℬ : Set (Set X), IsOpenBase ℬ ∧ IsSigmaClosurePreserving ℬ

/-- SPEC §2.6, §3 A3–A5: 位相空間 `X` が M₃ 空間（層状空間, stratifiable space）であるとは、
`X` が T₁ 空間（`T1Space X`）であり、かつ各開集合 `U` に開集合列 `S U : ℕ → Set X` を
対応させる写像 `S : Set X → ℕ → Set X` が存在して、
(i) 任意の開集合 `U` に対して `U = (⋃ n, S U n)` かつ `U = (⋃ n, closure (S U n))`、および
(ii) 任意の開集合 `U, V` に対して `U ⊆ V → ∀ n, S U n ⊆ S V n`
を満たすことである。 -/
def IsM3 (X : Type*) [TopologicalSpace X] : Prop :=
  T1Space X ∧
    ∃ S : Set X → ℕ → Set X,
      (∀ U : Set X, IsOpen U → ∀ n : ℕ, IsOpen (S U n)) ∧
      (∀ U : Set X, IsOpen U → U = (⋃ n, S U n) ∧ U = (⋃ n, closure (S U n))) ∧
      (∀ U V : Set X, IsOpen U → IsOpen V → U ⊆ V → ∀ n : ℕ, S U n ⊆ S V n)

end Proj