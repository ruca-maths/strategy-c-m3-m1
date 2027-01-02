import Proj.Statements.L0188

/-!
# Statement of Lemma `L-0183`

This file states `Proj.L0183.Stmt`, corresponding to ledger lemma `L-0183`,
reusing `Proj.Aux.L0188.AH` and `Proj.Aux.L0188.CCP`.

Let `(X, τ)` (with `X : Type`, per G0 decision; `X = ∅` allowed) be an `M₃`
space (`Proj.IsM3`). Suppose `K : Set X` is closed, `p : X`,
`K \ {p} ⊆ AH X`, and `p ∈ closure (K \ {p})`. Then:
1. `p ∈ AH X`, and
2. if additionally `p ∈ interior K`, then `p ∈ CCP X`.

Ledger dependencies (to be used in the proof file):
`Proj.L0002`, `Proj.L0007`, `Proj.L0024`, `Proj.L0073`, `Proj.L0182`.
-/

namespace Proj

open Aux.L0188 in
/-- Ledger `L-0183`: In an `M₃` space `X : Type`, if `K` is closed,
`K \ {p} ⊆ A_H(X)`, and `p ∈ cl_X(K \ {p})`, then `p ∈ A_H(X)`;
moreover, if `p ∈ int_X(K)`, then `p ∈ C_CP(X)`. -/
abbrev L0183.Stmt : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsM3 X →
    ∀ (K : Set X) (p : X),
      IsClosed K →
      K \ {p} ⊆ AH X →
      p ∈ closure (K \ {p}) →
      p ∈ AH X ∧ (p ∈ interior K → p ∈ CCP X)

/-- Nonvacuity witness: the one-point compactification topology on `Option ℕ`
(points `some k` isolated, neighborhoods of `none` cofinite) is an `M₃` space,
and taking `K = Set.univ`, `p = none` satisfies all hypotheses of `L0183.Stmt`
as well as the additional hypothesis `p ∈ interior K`. -/
example : ∃ (X : Type) (_ : TopologicalSpace X) (K : Set X) (p : X),
    IsM3 X ∧ IsClosed K ∧ K \ {p} ⊆ Aux.L0188.AH X ∧
    p ∈ closure (K \ {p}) ∧ p ∈ interior K := by
  classical
  let : TopologicalSpace (Option ℕ) :=
    { IsOpen := fun U => none ∈ U → Uᶜ.Finite
      isOpen_univ := fun _ => by simp
      isOpen_inter := fun U V hU hV h => by
        rw [Set.compl_inter]
        exact (hU h.1).union (hV h.2)
      isOpen_sUnion := fun s hs h => by
        rcases h with ⟨t, hts, ht⟩
        exact (hs t hts ht).subset (Set.compl_subset_compl.mpr (Set.subset_sUnion_of_mem hts)) }
  have hcl_of_fin : ∀ F : Set (Option ℕ), F.Finite → IsClosed F := fun F hF =>
    isOpen_compl_iff.mp (fun _ => by rwa [compl_compl])
  have hopen_of_not_none : ∀ U : Set (Option ℕ), none ∉ U → IsOpen U :=
    fun _ h h' => (h h').elim
  have hcl_of_open_none : ∀ U : Set (Option ℕ), IsOpen U → none ∈ U → IsClosed U :=
    fun U _ hn => isOpen_compl_iff.mp (hopen_of_not_none Uᶜ (by simp [hn]))
  have hM3 : IsM3 (Option ℕ) := by
    refine ⟨⟨fun x => hcl_of_fin {x} (Set.finite_singleton x)⟩,
      fun U n => if none ∈ U then U else U ∩ (some '' Set.Iio n), ?_, ?_⟩
    · intro U hU
      by_cases hn : none ∈ U
      · refine ⟨fun _ => by simpa [hn] using hU, ?_, ?_⟩
        · simp [hn, Set.iUnion_const]
        · simp [hn, (hcl_of_open_none U hU hn).closure_eq, Set.iUnion_const]
      · have hcln : ∀ n : ℕ, IsClosed (U ∩ (some '' Set.Iio n)) := fun n =>
          hcl_of_fin _ (((Set.finite_Iio n).image some).subset Set.inter_subset_right)
        have hcov : U = ⋃ n : ℕ, (U ∩ (some '' Set.Iio n)) := by
          ext x
          constructor
          · intro hx
            cases x with
            | none => exact (hn hx).elim
            | some k =>
              exact Set.mem_iUnion.mpr ⟨k + 1, hx, k, Nat.lt_succ_self k, rfl⟩
          · intro hx
            rcases Set.mem_iUnion.mp hx with ⟨_, hxU, _⟩
            exact hxU
        refine ⟨fun n => by
            simpa [hn] using hopen_of_not_none (U ∩ (some '' Set.Iio n)) (fun h => hn h.1),
          by simpa [hn] using hcov, ?_⟩
        simp only [hn, ↓reduceIte]
        have hcl_eq : ∀ n : ℕ, closure (U ∩ (some '' Set.Iio n)) = U ∩ (some '' Set.Iio n) :=
          fun n => (hcln n).closure_eq
        simp_rw [hcl_eq]
        exact hcov
    · intro U V _ _ hUV n
      by_cases hnU : none ∈ U
      · have hnV : none ∈ V := hUV hnU
        simpa [hnU, hnV] using hUV
      · by_cases hnV : none ∈ V
        · simp only [hnU, hnV, ↓reduceIte]
          exact Set.inter_subset_left.trans hUV
        · simp only [hnU, hnV, ↓reduceIte]
          exact Set.inter_subset_inter_left _ hUV
  refine ⟨Option ℕ, inferInstance, Set.univ, none, hM3, isClosed_univ, ?_, ?_, ?_⟩
  · intro x hx
    have hxn : x ≠ none := fun h => hx.2 h
    have hopen_x : IsOpen ({x} : Set (Option ℕ)) := hopen_of_not_none _ (by simp [hxn.symm])
    have hcp : IsClosurePreserving ({{x}} : Set (Set (Option ℕ))) := fun 𝒜' h𝒜' => by
      rcases Set.subset_singleton_iff_eq.mp h𝒜' with rfl | rfl <;> simp
    refine ⟨{{x}}, ?_, hcp, ?_, ?_⟩
    · rintro _ rfl; exact hopen_x
    · rintro _ rfl; exact subset_closure rfl
    · intro O _ hxO; exact ⟨{x}, rfl, Set.singleton_subset_iff.mpr hxO⟩
  · rw [mem_closure_iff]
    intro O hO hnO
    have hfin : Oᶜ.Finite := hO hnO
    have hinf : (Set.range (some : ℕ → Option ℕ) \ Oᶜ).Nonempty :=
      ((Set.infinite_range_of_injective (Option.some_injective ℕ)).sdiff hfin).nonempty
    rcases hinf with ⟨y, ⟨k, rfl⟩, hy⟩
    exact ⟨some k, by simpa using hy, trivial, by simp⟩
  · rw [interior_univ]; trivial

end Proj
