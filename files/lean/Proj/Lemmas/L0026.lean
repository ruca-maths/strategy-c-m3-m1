import Proj.Statements.L0026

/-!
# Proof of Lemma `L-0026`

Three closure-preserving permanence laws:
(a) locally finite gluing,
(b) boundary-controlled stratified gluing along `G(F, n)`,
(c) products of closure-preserving families.
-/

namespace Proj

private lemma isClosed_biUnion_finset' {X ι : Type*} [TopologicalSpace X]
    (s : Finset ι) (f : ι → Set X) (hf : ∀ i ∈ s, IsClosed (f i)) :
    IsClosed (⋃ i ∈ s, f i) := by
  classical
  induction s using Finset.induction with
  | empty => simp
  | insert a s ha ih =>
    simp only [Finset.mem_insert, Set.iUnion_iUnion_eq_or_left]
    exact (hf a (Finset.mem_insert_self a s)).union
      (ih fun i hi => hf i (Finset.mem_insert_of_mem hi))

private lemma closure_biUnion_finset' {X ι : Type*} [TopologicalSpace X]
    (s : Finset ι) (f : ι → Set X) :
    closure (⋃ i ∈ s, f i) = ⋃ i ∈ s, closure (f i) := by
  classical
  induction s using Finset.induction with
  | empty => simp
  | insert a s ha ih =>
    simp only [Finset.mem_insert, Set.iUnion_iUnion_eq_or_left, closure_union, ih]

private lemma cp_locally_finite_gluing :
    ∀ (X : Type) [TopologicalSpace X] (ι : Type) (W : ι → Set X) (𝒞 : ι → Set (Set X)),
      (∀ z : X, ∃ Q : Set X, IsOpen Q ∧ z ∈ Q ∧ {i | (Q ∩ W i).Nonempty}.Finite) →
      (∀ i, IsClosurePreserving (𝒞 i)) →
      (∀ i, ∀ C ∈ 𝒞 i, C ⊆ W i) →
      IsClosurePreserving (⋃ i, 𝒞 i) := by
  intro X _ ι W 𝒞 hLF hCP hsub 𝒜 h𝒜
  apply Set.Subset.antisymm
  · intro z hz
    rcases hLF z with ⟨Q, hQopen, hzQ, hfin⟩
    let Jfin : Finset ι := hfin.toFinset
    have hzloc : z ∈ ⋃ i ∈ Jfin, closure (⋃₀ (𝒜 ∩ 𝒞 i)) := by
      by_contra hnot
      let K : Set X := ⋃ i ∈ Jfin, closure (⋃₀ (𝒜 ∩ 𝒞 i))
      have hKclosed : IsClosed K :=
        isClosed_biUnion_finset' Jfin _ fun _ _ => isClosed_closure
      have hUopen : IsOpen (Q \ K) := hQopen.sdiff hKclosed
      have hne : ((Q \ K) ∩ ⋃₀ 𝒜).Nonempty :=
        (mem_closure_iff.mp hz) (Q \ K) hUopen ⟨hzQ, hnot⟩
      rcases hne with ⟨x, ⟨hxQ, hxnK⟩, C, hC𝒜, hxC⟩
      rcases Set.mem_iUnion.mp (h𝒜 hC𝒜) with ⟨i, hCi⟩
      have hiJ : i ∈ Jfin := by
        rw [Set.Finite.mem_toFinset]
        exact ⟨x, hxQ, hsub i C hCi hxC⟩
      have hxK : x ∈ K :=
        Set.mem_biUnion hiJ (subset_closure ⟨C, ⟨hC𝒜, hCi⟩, hxC⟩)
      exact hxnK hxK
    simp only [Set.mem_iUnion, exists_prop] at hzloc
    rcases hzloc with ⟨i, _, hzi⟩
    rw [hCP i (𝒜 ∩ 𝒞 i) Set.inter_subset_right] at hzi
    simp only [Set.mem_iUnion, exists_prop] at hzi
    rcases hzi with ⟨C, ⟨hC𝒜, _⟩, hzC⟩
    exact Set.mem_biUnion hC𝒜 hzC
  · exact Set.iUnion₂_subset fun C hC => closure_mono (Set.subset_sUnion_of_mem hC)

private lemma cp_stratified_gluing :
    ∀ (X : Type) [TopologicalSpace X], IsM3 X →
      ∀ F : Set X, IsClosed F → ∀ G : Set X → ℕ → Set X,
      ((∀ K : Set X, IsClosed K → ∀ n : ℕ,
          IsOpen (G K n) ∧ K ⊆ G K (n + 1) ∧ G K (n + 1) ⊆ G K n) ∧
        (∀ K L : Set X, IsClosed K → IsClosed L → K ⊆ L → ∀ n : ℕ, G K n ⊆ G L n) ∧
        (∀ K : Set X, IsClosed K →
          K = (⋂ n : ℕ, G K n) ∧ K = (⋂ n : ℕ, closure (G K n))) ∧
        (∀ K : Set X, IsClosed K → ∀ x : X, x ∉ K →
          ∃ n : ℕ, x ∉ closure (⋃ y ∈ K, G {y} n))) →
      ∀ 𝒞 : ℕ → Set (Set X), (∀ n, IsClosurePreserving (𝒞 n)) →
      (∀ n, ∀ U ∈ 𝒞 n, IsOpen U ∧ U ⊆ G F n) →
      let 𝒪 : Set (Set X) := {O | ∃ C : ℕ → Set X,
        (∀ n, C n ∈ 𝒞 n) ∧ F ⊆ (⋃ n, C n) ∧ O = (⋃ n, C n)}
      IsClosurePreserving 𝒪 ∧ ∀ O ∈ 𝒪, IsOpen O := by
  intro X _ _ F hF G hG 𝒞 hCP hU 𝒪
  refine ⟨?_, ?_⟩
  · intro 𝒪' h𝒪'
    apply Set.Subset.antisymm
    · intro z hz
      rcases Set.eq_empty_or_nonempty 𝒪' with rfl | ⟨O₀, hO₀⟩
      · simp at hz
      by_cases hzF : z ∈ F
      · rcases h𝒪' hO₀ with ⟨_, _, hFO₀, rfl⟩
        exact Set.mem_biUnion hO₀ (subset_closure (hFO₀ hzF))
      · have hFcl : F = ⋂ n : ℕ, closure (G F n) := (hG.2.2.1 F hF).2
        have hnotall : ¬ ∀ n : ℕ, z ∈ closure (G F n) := by
          intro hall
          apply hzF
          rw [hFcl]
          exact Set.mem_iInter.mpr hall
        rcases Classical.not_forall.mp hnotall with ⟨m, hzGm⟩
        have hGanti : ∀ k n : ℕ, k ≤ n → G F n ⊆ G F k := by
          intro k n hkn
          induction hkn with
          | refl => exact Set.Subset.rfl
          | step _ ih => exact Set.Subset.trans (hG.1 F hF _).2.2 ih
        let rep : (O : Set X) → O ∈ 𝒪' → (ℕ → Set X) :=
          fun O hO => Classical.choose (h𝒪' hO)
        have hrep : ∀ (O : Set X) (hO : O ∈ 𝒪'),
            (∀ n, rep O hO n ∈ 𝒞 n) ∧ F ⊆ (⋃ n, rep O hO n) ∧ O = (⋃ n, rep O hO n) :=
          fun O hO => Classical.choose_spec (h𝒪' hO)
        let 𝒜 : ℕ → Set (Set X) :=
          fun n => {U : Set X | ∃ (O : Set X) (hO : O ∈ 𝒪'), U = rep O hO n}
        have h𝒜sub : ∀ n, 𝒜 n ⊆ 𝒞 n := by
          rintro n U ⟨O, hO, rfl⟩
          exact (hrep O hO).1 n
        have hcover : ⋃₀ 𝒪' ⊆ (⋃ n ∈ Finset.range m, ⋃₀ (𝒜 n)) ∪ G F m := by
          rintro x ⟨O, hO, hxO⟩
          rw [(hrep O hO).2.2] at hxO
          rcases Set.mem_iUnion.mp hxO with ⟨n, hxn⟩
          by_cases hnm : n < m
          · left
            refine Set.mem_biUnion (Finset.mem_range.mpr hnm) ?_
            exact ⟨rep O hO n, ⟨O, hO, rfl⟩, hxn⟩
          · right
            have hmn : m ≤ n := Nat.le_of_not_lt hnm
            exact hGanti m n hmn ((hU n (rep O hO n) ((hrep O hO).1 n)).2 hxn)
        have hz2 : z ∈ closure ((⋃ n ∈ Finset.range m, ⋃₀ (𝒜 n)) ∪ G F m) :=
          closure_mono hcover hz
        rw [closure_union] at hz2
        have hzfin : z ∈ closure (⋃ n ∈ Finset.range m, ⋃₀ (𝒜 n)) :=
          hz2.resolve_right hzGm
        rw [closure_biUnion_finset'] at hzfin
        simp only [Set.mem_iUnion, exists_prop] at hzfin
        rcases hzfin with ⟨n, _, hzn⟩
        rw [hCP n (𝒜 n) (h𝒜sub n)] at hzn
        simp only [Set.mem_iUnion, exists_prop] at hzn
        rcases hzn with ⟨U, ⟨O, hO, rfl⟩, hzU⟩
        have hUO : rep O hO n ⊆ O := by
          intro x hx
          rw [(hrep O hO).2.2]
          exact Set.mem_iUnion.mpr ⟨n, hx⟩
        exact Set.mem_biUnion hO (closure_mono hUO hzU)
    · exact Set.iUnion₂_subset fun O hO => closure_mono (Set.subset_sUnion_of_mem hO)
  · rintro O ⟨C, hC, _, rfl⟩
    exact isOpen_iUnion fun n => (hU n (C n) (hC n)).1

private lemma cp_prod :
    ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y]
      (𝒜 : Set (Set X)) (ℬ : Set (Set Y)),
      IsClosurePreserving 𝒜 → IsClosurePreserving ℬ →
      IsClosurePreserving {P : Set (X × Y) | ∃ A ∈ 𝒜, ∃ B ∈ ℬ, P = Set.prod A B} := by
  intro X Y _ _ 𝒜 ℬ hCP𝒜 hCPℬ 𝒬 h𝒬
  apply Set.Subset.antisymm
  · rintro ⟨z₁, z₂⟩ hz
    let 𝒜₀ : Set (Set X) := {A ∈ 𝒜 | z₁ ∉ closure A}
    have hz₁not : z₁ ∉ closure (⋃₀ 𝒜₀) := by
      rw [hCP𝒜 𝒜₀ (fun _ h => h.1)]
      simp only [Set.mem_iUnion, exists_prop, not_exists, not_and]
      intro A hA
      exact hA.2
    let O₁ : Set X := (closure (⋃₀ 𝒜₀))ᶜ
    have hO₁open : IsOpen O₁ := isClosed_closure.isOpen_compl
    have hz₁O₁ : z₁ ∈ O₁ := hz₁not
    let ℬ₁ : Set (Set Y) := {B ∈ ℬ | ∃ A ∈ 𝒜, z₁ ∈ closure A ∧ Set.prod A B ∈ 𝒬}
    have hz₂cl : z₂ ∈ closure (⋃₀ ℬ₁) := by
      rw [mem_closure_iff]
      intro O₂ hO₂open hz₂O₂
      have hne : ((O₁ ×ˢ O₂) ∩ ⋃₀ 𝒬).Nonempty :=
        (mem_closure_iff.mp hz) (O₁ ×ˢ O₂) (hO₁open.prod hO₂open) ⟨hz₁O₁, hz₂O₂⟩
      rcases hne with ⟨⟨x, y⟩, ⟨hxO₁, hyO₂⟩, P, hP𝒬, hxyP⟩
      rcases h𝒬 hP𝒬 with ⟨A, hA𝒜, B, hBℬ, rfl⟩
      have hz₁A : z₁ ∈ closure A := by
        by_contra hnot
        have hA₀ : A ∈ 𝒜₀ := ⟨hA𝒜, hnot⟩
        exact hxO₁ (subset_closure ⟨A, hA₀, hxyP.1⟩)
      exact ⟨y, hyO₂, B, ⟨hBℬ, A, hA𝒜, hz₁A, hP𝒬⟩, hxyP.2⟩
    rw [hCPℬ ℬ₁ (fun _ h => h.1)] at hz₂cl
    simp only [Set.mem_iUnion, exists_prop] at hz₂cl
    rcases hz₂cl with ⟨B, ⟨_, A, _, hz₁A, hAB𝒬⟩, hz₂B⟩
    refine Set.mem_biUnion hAB𝒬 ?_
    change (z₁, z₂) ∈ closure (A ×ˢ B)
    rw [closure_prod_eq]
    exact ⟨hz₁A, hz₂B⟩
  · exact Set.iUnion₂_subset fun P hP => closure_mono (Set.subset_sUnion_of_mem hP)

/-- Ledger `L-0026`: Local gluing, stratified gluing along `G(F, n)`, and products of
closure-preserving families. -/
theorem L0026 : L0026.Stmt :=
  ⟨cp_locally_finite_gluing, cp_stratified_gluing, cp_prod⟩

end Proj
