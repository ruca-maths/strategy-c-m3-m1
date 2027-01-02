import Proj.Statements.L0126
import Proj.Lemmas.L0022
import Proj.Lemmas.L0027
import Proj.Lemmas.L0029
import Proj.Lemmas.L0037
import Proj.Lemmas.L0107

/-!
# Proof of Lemma `L-0126` (`M₁` Property across a Closed Set with Isolated Complement)

Formalizes ledger lemma `L-0126`. Ledger lemmas used directly: `Proj.L0022`, `Proj.L0027`,
`Proj.L0029`, `Proj.L0037`, and `Proj.L0107`. The subspace closure formula of `L-0004`(1) is
replaced by Mathlib's `closure_subtype`.
-/

namespace Proj

/-- Step 2: a σ-CP quasi-base of closed sets yields an M₃ space, via `Proj.L0029`. -/
private theorem L0126.aux_isM3 {Z : Type} [TopologicalSpace Z] (hT1 : T1Space Z)
    {𝒬 : Set (Set Z)} {Qs : ℕ → Set (Set Z)} (hQbase : Aux.L0107.IsSemiBase 𝒬)
    (hQeq : 𝒬 = ⋃ m, Qs m) (hQcp : ∀ m, IsClosurePreserving (Qs m))
    (hQcl : ∀ Q ∈ 𝒬, IsClosed Q) : IsM3 Z := by
  refine L0029 Z hT1 ⟨fun m => {p | ∃ Q ∈ Qs m, p = (interior Q, Q)}, ?_, ?_, ?_⟩
  · rintro m _ ⟨Q, _, rfl⟩
    exact ⟨isOpen_interior, interior_subset⟩
  · intro z O hO hz
    obtain ⟨Q, hQ, hzQ, hQO⟩ := hQbase z O hO hz
    rw [hQeq] at hQ
    obtain ⟨m, hm⟩ := Set.mem_iUnion.mp hQ
    exact ⟨m, (interior Q, Q), ⟨Q, hm, rfl⟩, hzQ, hQO⟩
  · intro m P' hP' z hz
    have hsub : Prod.snd '' P' ⊆ Qs m := by
      rintro _ ⟨p, hp, rfl⟩
      obtain ⟨Q, hQ, rfl⟩ := hP' hp
      exact hQ
    have h1 : (⋃ p ∈ P', p.1) ⊆ ⋃₀ (Prod.snd '' P') := by
      intro x hx
      obtain ⟨p, hp, hxp⟩ := Set.mem_iUnion₂.mp hx
      refine ⟨p.2, ⟨p, hp, rfl⟩, ?_⟩
      obtain ⟨Q, _, rfl⟩ := hP' hp
      exact interior_subset hxp
    have h2 := closure_mono h1 hz
    rw [hQcp m _ hsub] at h2
    obtain ⟨Q, hQ, hzQ⟩ := Set.mem_iUnion₂.mp h2
    have hQc : IsClosed Q := hQcl Q (hQeq ▸ Set.mem_iUnion.mpr ⟨m, hsub hQ⟩)
    rw [hQc.closure_eq] at hzQ
    obtain ⟨p, hp, rfl⟩ := hQ
    exact Set.mem_iUnion₂.mpr ⟨p, hp, hzQ⟩

/-- Step 4: singletons of points of a closed discrete set form a CP family. -/
private theorem L0126.aux_iso_cp {Z : Type} [TopologicalSpace Z] {I J : Set Z}
    (hI : IsClosed I) (hd : DiscreteTopology ↥I) (hJ : J ⊆ I) :
    IsClosurePreserving {C : Set Z | ∃ y ∈ J, C = {y}} := by
  intro 𝒜 h𝒜
  have hsub : ⋃₀ 𝒜 ⊆ I := by
    rintro x ⟨A, hA, hxA⟩
    obtain ⟨y, hy, rfl⟩ := h𝒜 hA
    rw [Set.mem_singleton_iff.mp hxA]
    exact hJ hy
  have hcl : IsClosed (⋃₀ 𝒜) := by
    have h := hI.isClosedMap_subtypeVal _
      (isClosed_discrete ((Subtype.val ⁻¹' (⋃₀ 𝒜)) : Set I))
    rwa [Subtype.image_preimage_coe, Set.inter_eq_right.mpr hsub] at h
  apply Set.Subset.antisymm
  · rw [hcl.closure_eq, Set.sUnion_eq_biUnion]
    exact Set.iUnion₂_mono fun A _ => subset_closure
  · exact Set.iUnion₂_subset fun A hA => closure_mono (Set.subset_sUnion_of_mem hA)

/-- Steps 6 and 7: for the extension operator `κ` of `Proj.L0037`, a point of `F` in the
closure of `κ V` lies in the closure of `V`. -/
private theorem L0126.aux_closure {Z : Type} [TopologicalSpace Z] {F : Set Z}
    {κ : Set Z → Set Z}
    (hκo : ∀ V ∈ {V : Set Z | ∃ U : Set Z, IsOpen U ∧ V = U ∩ F}, IsOpen (κ V))
    (hκF : ∀ V ∈ {V : Set Z | ∃ U : Set Z, IsOpen U ∧ V = U ∩ F}, κ V ∩ F = V)
    (hκd : ∀ V₁ ∈ {V : Set Z | ∃ U : Set Z, IsOpen U ∧ V = U ∩ F},
      ∀ V₂ ∈ {V : Set Z | ∃ U : Set Z, IsOpen U ∧ V = U ∩ F},
        V₁ ∩ V₂ = ∅ → κ V₁ ∩ κ V₂ = ∅)
    {V : Set Z} (hV : ∃ U : Set Z, IsOpen U ∧ V = U ∩ F) {z : Z} (hzF : z ∈ F)
    (hz : z ∈ closure (κ V)) : z ∈ closure V := by
  by_contra hzV
  have hD : ∃ U : Set Z, IsOpen U ∧ (closure V)ᶜ ∩ F = U ∩ F :=
    ⟨_, isClosed_closure.isOpen_compl, rfl⟩
  have hVD : V ∩ ((closure V)ᶜ ∩ F) = ∅ :=
    Set.eq_empty_of_forall_notMem fun x hx => hx.2.1 (subset_closure hx.1)
  have hzD : z ∈ κ ((closure V)ᶜ ∩ F) := by
    have h : z ∈ κ ((closure V)ᶜ ∩ F) ∩ F := by
      rw [hκF _ hD]
      exact ⟨hzV, hzF⟩
    exact h.1
  obtain ⟨x, hxD, hxV⟩ := mem_closure_iff.mp hz _ (hκo _ hD) hzD
  have hx : x ∈ κ V ∩ κ ((closure V)ᶜ ∩ F) := ⟨hxV, hxD⟩
  rw [hκd _ hV _ hD hVD] at hx
  exact hx

/-- The image in `Z` of an open subset of `↥F` is a trace on `F` of an open set of `Z`. -/
private theorem L0126.aux_trace {Z : Type} [TopologicalSpace Z] {F : Set Z} {U : Set ↥F}
    (hU : IsOpen U) : ∃ O : Set Z, IsOpen O ∧ Subtype.val '' U = O ∩ F := by
  obtain ⟨O, hO, rfl⟩ := isOpen_induced_iff.mp hU
  exact ⟨O, hO, by rw [Subtype.image_preimage_coe, Set.inter_comm]⟩

/-- Steps 2 and 4 to 7: the implication (1) ⟹ (2), without the `IsM1 Z` clause. -/
private theorem L0126.aux_forward {Z : Type} [TopologicalSpace Z] (hZ : Aux.L0107.IsM2 Z)
    {F : Set Z} (hF : IsClosed F) (hiso : ∀ y ∈ Fᶜ, IsOpen ({y} : Set Z))
    (h1 : IsM1 (↥F)) :
    ∃ 𝒞 : Set (Set Z), IsOpenBase 𝒞 ∧ IsSigmaClosurePreserving 𝒞 ∧
      ∀ C ∈ 𝒞, closure C ∩ F ⊆ Subtype.val '' closure ((Subtype.val ⁻¹' C) : Set F) := by
  have hT1 : T1Space Z := hZ.1
  obtain ⟨𝒬, hQbase, ⟨Qs, hQeq, hQcp⟩, hQcl⟩ := (L0107.1 Z hZ).1
  have hM3 : IsM3 Z := L0126.aux_isM3 hT1 hQbase hQeq hQcp hQcl
  obtain ⟨Is, hIs, hIeq⟩ := (L0022 Z hM3).2.1
  obtain ⟨κ, hκo, hκF, hκd, hκm⟩ := L0037 Z hM3 F hF
  obtain ⟨-, -, 𝒰, ⟨hUo, hUb⟩, Us, hUeq, hUcp⟩ := h1
  have hUso : ∀ n, ∀ U ∈ Us n, IsOpen U := fun n U hU =>
    hUo U (hUeq ▸ Set.mem_iUnion.mpr ⟨n, hU⟩)
  have hsubκ : ∀ U : Set ↥F, IsOpen U → Subtype.val '' U ⊆ κ (Subtype.val '' U) := by
    intro U hU x hx
    rw [← hκF _ (L0126.aux_trace hU)] at hx
    exact hx.1
  -- the two kinds of families
  let g : ℕ ⊕ ℕ × ℕ → Set (Set Z) := Sum.elim
    (fun k => {C | ∃ y ∈ Is k ∩ Fᶜ, C = {y}})
    (fun p => {C | ∃ Q ∈ Qs p.1, ∃ U ∈ Us p.2, Subtype.val '' U ⊆ interior Q ∧
      C = interior Q ∩ κ (Subtype.val '' U)})
  have hgcp : ∀ i, IsClosurePreserving (g i) := by
    rintro (k | ⟨m, n⟩)
    · exact L0126.aux_iso_cp (hIs k).1 (hIs k).2 Set.inter_subset_left
    · intro 𝒜 h𝒜
      apply Set.Subset.antisymm
      · intro z hz
        by_cases hzF : z ∈ F
        · let 𝒱 : Set (Set ↥F) := {U | U ∈ Us n ∧
            ∃ C ∈ 𝒜, Subtype.val '' U ⊆ C ∧ C ⊆ κ (Subtype.val '' U)}
          have h𝒱o : IsOpen (⋃₀ 𝒱) := isOpen_sUnion fun U hU => hUso n U hU.1
          have hsub : ⋃₀ 𝒜 ⊆ κ (Subtype.val '' ⋃₀ 𝒱) := by
            rintro x ⟨C, hC, hxC⟩
            obtain ⟨Q, hQ, U, hU, hUQ, rfl⟩ := h𝒜 hC
            have hU𝒱 : U ∈ 𝒱 := ⟨hU, _, hC,
              Set.subset_inter hUQ (hsubκ U (hUso n U hU)), Set.inter_subset_right⟩
            exact hκm _ (L0126.aux_trace (hUso n U hU)) _ (L0126.aux_trace h𝒱o)
              (Set.image_mono (Set.subset_sUnion_of_mem hU𝒱)) hxC.2
          have h2 : z ∈ closure (Subtype.val '' ⋃₀ 𝒱) :=
            L0126.aux_closure hκo hκF hκd (L0126.aux_trace h𝒱o) hzF (closure_mono hsub hz)
          have h3 : (⟨z, hzF⟩ : ↥F) ∈ closure (⋃₀ 𝒱) := closure_subtype.mpr h2
          rw [hUcp n 𝒱 fun U hU => hU.1] at h3
          obtain ⟨U, ⟨_, C, hC, hUC, _⟩, hzU⟩ := Set.mem_iUnion₂.mp h3
          exact Set.mem_iUnion₂.mpr ⟨C, hC, closure_mono hUC (closure_subtype.mp hzU)⟩
        · obtain ⟨x, hxz, C, hC, hxC⟩ := mem_closure_iff.mp hz {z} (hiso z hzF) rfl
          rw [Set.mem_singleton_iff.mp hxz] at hxC
          exact Set.mem_iUnion₂.mpr ⟨C, hC, subset_closure hxC⟩
      · exact Set.iUnion₂_subset fun A hA => closure_mono (Set.subset_sUnion_of_mem hA)
  refine ⟨⋃ i, g i, ⟨?_, ?_⟩, ?_, ?_⟩
  · intro C hC
    obtain ⟨k | ⟨m, n⟩, hi⟩ := Set.mem_iUnion.mp hC
    · obtain ⟨y, hy, rfl⟩ := hi
      exact hiso y hy.2
    · obtain ⟨Q, _, U, hU, _, rfl⟩ := hi
      exact isOpen_interior.inter (hκo _ (L0126.aux_trace (hUso n U hU)))
  · intro p O hO hp
    by_cases hpF : p ∈ F
    · obtain ⟨Q, hQ, hpQ, hQO⟩ := hQbase p O hO hp
      obtain ⟨U, hU, hpU, hUQ⟩ := hUb ⟨p, hpF⟩ (Subtype.val ⁻¹' interior Q)
        (isOpen_interior.preimage continuous_subtypeVal) hpQ
      have hUop := hUo U hU
      rw [hQeq] at hQ
      rw [hUeq] at hU
      obtain ⟨m, hm⟩ := Set.mem_iUnion.mp hQ
      obtain ⟨n, hn⟩ := Set.mem_iUnion.mp hU
      exact ⟨interior Q ∩ κ (Subtype.val '' U),
        Set.mem_iUnion.mpr ⟨Sum.inr (m, n), Q, hm, U, hn, Set.image_subset_iff.mpr hUQ, rfl⟩,
        ⟨hpQ, hsubκ U hUop ⟨_, hpU, rfl⟩⟩,
        fun x hx => hQO (interior_subset hx.1)⟩
    · have hpI : p ∈ Aux.L0022.isolatedPoints Z := hiso p hpF
      rw [hIeq] at hpI
      obtain ⟨k, hk⟩ := Set.mem_iUnion.mp hpI
      exact ⟨{p}, Set.mem_iUnion.mpr ⟨Sum.inl k, p, ⟨hk, hpF⟩, rfl⟩, rfl,
        Set.singleton_subset_iff.mpr hp⟩
  · obtain ⟨e, he⟩ := exists_surjective_nat (ℕ ⊕ ℕ × ℕ)
    exact ⟨fun n => g (e n), (he.iUnion_comp g).symm, fun n => hgcp (e n)⟩
  · rintro C hC z ⟨hzC, hzF⟩
    obtain ⟨k | ⟨m, n⟩, hi⟩ := Set.mem_iUnion.mp hC
    · obtain ⟨y, hy, rfl⟩ := hi
      rw [isClosed_singleton.closure_eq] at hzC
      rw [Set.mem_singleton_iff.mp hzC] at hzF
      exact absurd hzF hy.2
    · obtain ⟨Q, _, U, hU, hUQ, rfl⟩ := hi
      have hUop := hUso n U hU
      have h2 : z ∈ closure (Subtype.val '' U) :=
        L0126.aux_closure hκo hκF hκd (L0126.aux_trace hUop) hzF
          (closure_mono Set.inter_subset_right hzC)
      have h3 : (⟨z, hzF⟩ : ↥F) ∈ closure U := closure_subtype.mpr h2
      exact ⟨⟨z, hzF⟩, closure_mono (Set.image_subset_iff.mp
        (Set.subset_inter hUQ (hsubκ U hUop))) h3, rfl⟩

/-- Ledger `L-0126`. Uses `Proj.L0027` for (2) ⟹ (1), and `Proj.L0107`, `Proj.L0029`,
`Proj.L0022`, `Proj.L0037` for (1) ⟹ (2). -/
theorem L0126 : L0126.Stmt := by
  intro Z _ hZ F hF hiso
  constructor
  · intro h1
    obtain ⟨𝒞, hb, hcp, hbd⟩ := L0126.aux_forward hZ hF hiso h1
    exact ⟨⟨hZ.1, hZ.2.1, 𝒞, hb, hcp⟩, 𝒞, hb, hcp, hbd⟩
  · rintro ⟨hM1, h⟩
    exact (L0027 Z F).1 hM1 h

end Proj
