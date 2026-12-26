import Proj.Defs

/-!
# Statement of Lemma `L-0232` (Boundary Union of a Closed Closure-Preserving Family in `M₃` Spaces)

This file defines the auxiliary predicates in `Proj.Aux.L0232` and states `Proj.L0232.Stmt`,
corresponding to ledger lemma `L-0232`:
Let `(X, τ)` be any `M₃` space (`SPEC.md` §2.6 / `Proj.IsM3`, `X = ∅` allowed,
no Baire assumption), and let `𝒞 : Set (Set X)` be any closure-preserving family
of closed subsets of `X` (the three degenerate endpoints `𝒞 = ∅`,
`X = ∅ ∧ 𝒞 = {∅}`, and `X ≠ ∅ ∧ 𝒞 = {∅}` are all allowed).
Putting `∂(𝒞) := ⋃ Q ∈ 𝒞, (Q \ interior Q)`:
1. `closure (∂(𝒞))` is meager in `X` (contained in a countable union of nowhere
   dense closed subsets of `X`).
2. Moreover, if `X` is a Baire space (every countable intersection of dense open
   subsets is dense), then `closure (∂(𝒞))` is nowhere dense closed in `X` and
   `(closure (∂(𝒞)))ᶜ` is dense and open in `X`.
-/

namespace Proj

namespace Aux.L0232

/-- A subset `K : Set X` is *nowhere dense closed* (疎閉集合) if `closure K = K`
and `interior K = ∅`. -/
def IsNowhereDenseClosed {X : Type*} [TopologicalSpace X] (K : Set X) : Prop :=
  closure K = K ∧ interior K = ∅

/-- A subset `M : Set X` is *meager* (第一類集合) in `X` if there exists a sequence
`K : ℕ → Set X` of nowhere dense closed subsets such that `M ⊆ ⋃ m : ℕ, K m`.
(In the empty space, every subset is vacuously meager with `K m = ∅`.) -/
def IsMeager {X : Type*} [TopologicalSpace X] (M : Set X) : Prop :=
  ∃ K : ℕ → Set X, (∀ m : ℕ, IsNowhereDenseClosed (K m)) ∧ M ⊆ ⋃ m : ℕ, K m

/-- A topological space `X` is a *Baire space* (Baire 空間) if for every sequence
`D : ℕ → Set X` of dense open subsets, `⋂ n : ℕ, D n` is dense in `X`.
(The empty space is vacuously Baire.) -/
def IsBaire (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ D : ℕ → Set X, (∀ n : ℕ, IsOpen (D n) ∧ Dense (D n)) → Dense (⋂ n : ℕ, D n)

/-- The union of the boundaries `Q \ interior Q` over all members `Q ∈ 𝒞`:
`∂(𝒞) := ⋃ Q ∈ 𝒞, (Q \ interior Q)`. -/
def boundaryUnion {X : Type*} [TopologicalSpace X] (𝒞 : Set (Set X)) : Set X :=
  ⋃ Q ∈ 𝒞, (Q \ interior Q)

end Aux.L0232

/-- Ledger `L-0232`:
For every `M₃` space `X : Type` (no Baire assumption; `X = ∅` allowed) and every
closure-preserving family `𝒞 : Set (Set X)` of closed subsets (including the three
degenerate endpoints `𝒞 = ∅`, `X = ∅ ∧ 𝒞 = {∅}`, `X ≠ ∅ ∧ 𝒞 = {∅}`):
1. `closure (∂(𝒞))` is meager in `X`;
2. if `X` is Baire, then `closure (∂(𝒞))` is nowhere dense closed in `X` and its
   complement `(closure (∂(𝒞)))ᶜ` is open and dense in `X`. -/
abbrev L0232.Stmt : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsM3 X →
    ∀ (𝒞 : Set (Set X)),
      (∀ Q ∈ 𝒞, IsClosed Q) →
      IsClosurePreserving 𝒞 →
      Aux.L0232.IsMeager (closure (Aux.L0232.boundaryUnion 𝒞)) ∧
      (Aux.L0232.IsBaire X →
        Aux.L0232.IsNowhereDenseClosed (closure (Aux.L0232.boundaryUnion 𝒞)) ∧
        IsOpen (closure (Aux.L0232.boundaryUnion 𝒞))ᶜ ∧
        Dense (closure (Aux.L0232.boundaryUnion 𝒞))ᶜ)

/-- Nonvacuity witness (degenerate endpoints `𝒞 = ∅` and `X = Empty ∧ 𝒞 = {∅}`):
the empty space satisfies `IsM3`, `IsBaire`, and both closed CP family hypotheses. -/
example : ∃ (X : Type) (_ : TopologicalSpace X),
    IsEmpty X ∧ IsM3 X ∧ Aux.L0232.IsBaire X ∧
    (∀ 𝒞 ∈ ({∅, {∅}} : Set (Set (Set X))),
      (∀ Q ∈ 𝒞, IsClosed Q) ∧ IsClosurePreserving 𝒞) := by
  refine ⟨Empty, inferInstance, inferInstance, ?_, ?_, ?_⟩
  · refine ⟨inferInstance, fun _ _ => ∅, fun U _ => ?_, fun _ _ _ _ _ _ => Set.Subset.rfl⟩
    have hU : U = ∅ := Set.eq_empty_of_forall_notMem fun x => x.elim
    subst hU
    exact ⟨fun _ => isOpen_empty, by simp, by simp⟩
  · intro _ _ x; exact x.elim
  · intro 𝒞 h𝒞
    rcases h𝒞 with rfl | rfl
    · exact ⟨fun _ h => h.elim, fun 𝒜' h𝒜' => by
        have h : 𝒜' = ∅ := Set.subset_empty_iff.mp h𝒜'
        subst h; simp⟩
    · exact ⟨fun Q hQ => by rw [Set.mem_singleton_iff.mp hQ]; exact isClosed_empty,
        fun 𝒜' h𝒜' => by
          rcases Set.subset_singleton_iff_eq.mp h𝒜' with rfl | rfl <;> simp⟩

/-- Nonvacuity witness (degenerate endpoint `X ≠ ∅ ∧ 𝒞 = {∅}`):
the one-point discrete space `Unit` with `𝒞 = {∅}` satisfies all hypotheses of
`L0232.Stmt`, including `IsBaire`. -/
example : ∃ (X : Type) (_ : TopologicalSpace X),
    Nonempty X ∧ IsM3 X ∧ Aux.L0232.IsBaire X ∧
    ∃ (𝒞 : Set (Set X)), 𝒞 = {∅} ∧ (∀ Q ∈ 𝒞, IsClosed Q) ∧ IsClosurePreserving 𝒞 := by
  let : TopologicalSpace Unit := ⊥
  have hcl : ∀ s : Set Unit, IsClosed s := fun s => isClosed_discrete s
  refine ⟨Unit, inferInstance, ⟨()⟩, ?_, ?_, {∅}, rfl, ?_, ?_⟩
  · refine ⟨⟨fun _ => hcl _⟩, fun U _ => U, fun U hU => ?_, fun _ _ _ _ h _ => h⟩
    exact ⟨fun _ => hU, (Set.iUnion_const U).symm,
      by dsimp only; rw [(hcl U).closure_eq, Set.iUnion_const]⟩
  · intro D hD
    have hmem : ∀ n : ℕ, () ∈ D n := fun n => by
      have hd := (hD n).2 ()
      rw [closure_eq_iff_isClosed.mpr (hcl (D n))] at hd
      exact hd
    exact dense_iff_closure_eq.mpr (Set.eq_univ_of_forall fun x =>
      subset_closure (by cases x; exact Set.mem_iInter.mpr hmem))
  · intro Q hQ; rw [Set.mem_singleton_iff.mp hQ]; exact isClosed_empty
  · intro 𝒜' h𝒜'
    rcases Set.subset_singleton_iff_eq.mp h𝒜' with rfl | rfl <;> simp

/-- Nonvacuity witness (nondegenerate with nonempty boundary `∂(𝒞) = {none}`):
the convergent sequence space `Option ℕ` with `𝒞 = {{none}}` satisfies `IsM3`,
`IsBaire`, closedness, and `IsClosurePreserving`, and has `(boundaryUnion 𝒞).Nonempty`. -/
example : ∃ (X : Type) (_ : TopologicalSpace X),
    IsM3 X ∧ Aux.L0232.IsBaire X ∧
    ∃ (𝒞 : Set (Set X)),
      (∀ Q ∈ 𝒞, IsClosed Q) ∧ IsClosurePreserving 𝒞 ∧
      (Aux.L0232.boundaryUnion 𝒞).Nonempty := by
  let τ : TopologicalSpace (Option ℕ) :=
    { IsOpen := fun U => none ∈ U → Uᶜ.Finite
      isOpen_univ := fun _ => by simp
      isOpen_inter := fun s t hs ht hmem => by
        rw [Set.compl_inter]
        exact (hs hmem.1).union (ht hmem.2)
      isOpen_sUnion := fun S hS ⟨U, hUS, hmem⟩ =>
        (hS U hUS hmem).subset (Set.compl_subset_compl.mpr (Set.subset_sUnion_of_mem hUS)) }
  classical
  let : TopologicalSpace (Option ℕ) := τ
  have hcl_fin : ∀ F : Set (Option ℕ), F.Finite → IsClosed F := fun F hF =>
    ⟨fun _ => by rwa [compl_compl]⟩
  have hopen_of_notMem : ∀ U : Set (Option ℕ), none ∉ U → IsOpen U :=
    fun _ hU hmem => (hU hmem).elim
  have hT1 : T1Space (Option ℕ) := ⟨fun x => hcl_fin {x} (Set.finite_singleton x)⟩
  let S : Set (Option ℕ) → ℕ → Set (Option ℕ) := fun U n =>
    if none ∈ U ∧ ∀ m : ℕ, n ≤ m → some m ∈ U then U
    else U ∩ {x : Option ℕ | ∃ m : ℕ, m ≤ n ∧ x = some m}
  have hS_fin : ∀ U n, (U ∩ {x : Option ℕ | ∃ m : ℕ, m ≤ n ∧ x = some m}).Finite := fun U n => by
    refine ((Set.finite_Iic n).image (some : ℕ → Option ℕ)).subset ?_
    rintro _ ⟨_, m, hm, rfl⟩
    exact ⟨m, hm, rfl⟩
  have hS_open : ∀ U, IsOpen U → ∀ n, IsOpen (S U n) := fun U hU n => by
    dsimp only [S]
    split_ifs
    · exact hU
    · exact hopen_of_notMem _ (by rintro ⟨_, m, _, h⟩; exact Option.some_ne_none m h.symm)
  have hS_cl_sub : ∀ U n, closure (S U n) ⊆ U := fun U n => by
    dsimp only [S]
    split_ifs with h
    · have hUc : IsOpen Uᶜ := hopen_of_notMem _ (by simpa using h.1)
      have hUcl : IsClosed U := ⟨hUc⟩
      rw [hUcl.closure_eq]
    · rw [(hcl_fin _ (hS_fin U n)).closure_eq]
      exact Set.inter_subset_left
  have hS_union : ∀ U, IsOpen U → U = ⋃ n : ℕ, S U n := fun U hU => by
    apply Set.Subset.antisymm
    · intro x hx
      cases x with
      | none =>
        have hfin : (Option.some ⁻¹' Uᶜ).Finite :=
          (hU hx).preimage (Option.some_injective ℕ).injOn
        obtain ⟨N, hN⟩ := hfin.bddAbove
        refine Set.mem_iUnion.mpr ⟨N + 1, ?_⟩
        dsimp only [S]
        have hcond : none ∈ U ∧ ∀ m : ℕ, N + 1 ≤ m → some m ∈ U := by
          refine ⟨hx, fun m hm => by_contra fun hnot => ?_⟩
          have hle : m ≤ N := hN hnot
          omega
        rw [ite_eq_left hcond]
        exact hx
      | some m =>
        refine Set.mem_iUnion.mpr ⟨m, ?_⟩
        dsimp only [S]
        split_ifs
        · exact hx
        · exact ⟨hx, m, le_rfl, rfl⟩
    · refine Set.iUnion_subset fun n => ?_
      dsimp only [S]
      split_ifs
      · exact Set.Subset.rfl
      · exact Set.inter_subset_left
  have hM3 : IsM3 (Option ℕ) := by
    refine ⟨hT1, S, fun U hU => ⟨hS_open U hU, hS_union U hU, ?_⟩, ?_⟩
    · apply Set.Subset.antisymm
      · exact (hS_union U hU).subset.trans (Set.iUnion_mono fun _ => subset_closure)
      · exact Set.iUnion_subset fun n => hS_cl_sub U n
    · intro U V _ _ hUV n
      dsimp only [S]
      by_cases hU' : none ∈ U ∧ ∀ m : ℕ, n ≤ m → some m ∈ U
      · rw [ite_eq_left hU', ite_eq_left ⟨hUV hU'.1, fun m hm => hUV (hU'.2 m hm)⟩]
        exact hUV
      · rw [ite_eq_right hU']
        split_ifs
        · exact Set.inter_subset_left.trans hUV
        · exact Set.inter_subset_inter_left _ hUV
  have hBaire : Aux.L0232.IsBaire (Option ℕ) := by
    intro D hD
    have hsome : ∀ m : ℕ, ∀ n : ℕ, some m ∈ D n := fun m n => by
      have hne : (({some m} : Set (Option ℕ)) ∩ D n).Nonempty :=
        (hD n).2.inter_open_nonempty {some m} (hopen_of_notMem _ (by simp))
          (Set.singleton_nonempty _)
      obtain ⟨x, hx1, hx2⟩ := hne
      rw [Set.mem_singleton_iff.mp hx1] at hx2
      exact hx2
    intro x
    rw [mem_closure_iff]
    intro O hO hxO
    cases x with
    | some m =>
      exact ⟨some m, hxO, Set.mem_iInter.mpr (hsome m)⟩
    | none =>
      have hfin : (Option.some ⁻¹' Oᶜ).Finite :=
        (hO hxO).preimage (Option.some_injective ℕ).injOn
      obtain ⟨N, hN⟩ := hfin.bddAbove
      refine ⟨some (N + 1), by_contra fun hnot => ?_, Set.mem_iInter.mpr (hsome (N + 1))⟩
      have hle : N + 1 ≤ N := hN hnot
      omega
  have hnone_cl : IsClosed ({none} : Set (Option ℕ)) := hcl_fin {none} (Set.finite_singleton none)
  have hnone_int : interior ({none} : Set (Option ℕ)) = ∅ := by
    apply Set.eq_empty_of_forall_notMem
    intro x hx
    have hsub : interior ({none} : Set (Option ℕ)) ⊆ {none} := interior_subset
    have hx_eq : x = none := Set.mem_singleton_iff.mp (hsub hx)
    subst hx_eq
    have hopen : IsOpen (interior ({none} : Set (Option ℕ))) := isOpen_interior
    have hfin : (Option.some ⁻¹' (interior ({none} : Set (Option ℕ)))ᶜ).Finite :=
      (hopen hx).preimage (Option.some_injective ℕ).injOn
    obtain ⟨N, hN⟩ := hfin.bddAbove
    have hnot : some (N + 1) ∉ interior ({none} : Set (Option ℕ)) := fun h =>
      Option.some_ne_none _ (Set.mem_singleton_iff.mp (hsub h))
    have hle : N + 1 ≤ N := hN hnot
    omega
  refine ⟨Option ℕ, τ, hM3, hBaire, {{none}}, ?_, ?_, ?_⟩
  · intro Q hQ; rw [Set.mem_singleton_iff.mp hQ]; exact hnone_cl
  · intro 𝒜' h𝒜'
    rcases Set.subset_singleton_iff_eq.mp h𝒜' with rfl | rfl <;> simp
  · refine ⟨none, ?_⟩
    exact Set.mem_biUnion (Set.mem_singleton _) ⟨Set.mem_singleton _, by simp [hnone_int]⟩

end Proj
