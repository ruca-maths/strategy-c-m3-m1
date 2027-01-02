import Proj.Statements.L0106
import Proj.Lemmas.L0002
import Proj.Lemmas.L0013
import Proj.Lemmas.L0035
import Proj.Lemmas.L0054
import Proj.Lemmas.L0075
import Proj.Lemmas.L0076
import Proj.Lemmas.L0105

/-!
# Proof of Lemma `L-0106` (General Obstruction Criterion for `L-0076`(2))

Formalizes ledger lemma `L-0106` (depends on: `Proj.L0002`, `Proj.L0013`, `Proj.L0035`,
`Proj.L0054`, `Proj.L0075`, `Proj.L0076`, `Proj.L0105`).
-/

namespace Proj

/-- The closures of the members of a closure-preserving family form a closure-preserving
family. -/
private lemma isClosurePreserving_closures {X : Type*} [TopologicalSpace X]
    {𝒜 : Set (Set X)} (h : IsClosurePreserving 𝒜) :
    IsClosurePreserving {B : Set X | ∃ U ∈ 𝒜, B = closure U} := by
  intro 𝒜' h𝒜'
  apply Set.Subset.antisymm
  · have hsub : ⋃₀ 𝒜' ⊆ closure (⋃₀ {U ∈ 𝒜 | closure U ∈ 𝒜'}) := by
      rintro x ⟨B, hB, hxB⟩
      obtain ⟨U, hU, rfl⟩ := h𝒜' hB
      have hUmem : U ∈ {U ∈ 𝒜 | closure U ∈ 𝒜'} := ⟨hU, hB⟩
      exact closure_mono (Set.subset_sUnion_of_mem hUmem) hxB
    intro x hx
    have hx' := closure_minimal hsub isClosed_closure hx
    rw [h _ (Set.sep_subset _ _)] at hx'
    obtain ⟨U, hU, hxU⟩ := Set.mem_iUnion₂.mp hx'
    exact Set.mem_iUnion₂.mpr ⟨closure U, hU.2, subset_closure hxU⟩
  · exact Set.iUnion₂_subset fun A hA => closure_mono (Set.subset_sUnion_of_mem hA)

/-- A point with a countably generated neighborhood filter has a CP open neighborhood
base. -/
private lemma exists_cpOpenNbhdBase_of_isCountablyGenerated {X : Type*} [TopologicalSpace X]
    {p : X} (h : (nhds p).IsCountablyGenerated) :
    ∃ 𝒰 : Set (Set X), Aux.L0074.IsCPOpenNbhdBase p 𝒰 := by
  obtain ⟨V, hV⟩ := (nhds p).exists_antitone_basis
  have hanti : Antitone fun n => interior (V n) := fun m n hmn => interior_mono (hV.2 hmn)
  refine ⟨Set.range fun n => interior (V n), ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨n, rfl⟩
    exact isOpen_interior
  · intro 𝒜' h𝒜'
    apply Set.Subset.antisymm
    · intro x hx
      by_cases hall : ∀ n, x ∈ closure (interior (V n))
      · obtain ⟨y, A, hA, -⟩ := closure_nonempty_iff.mp ⟨x, hx⟩
        obtain ⟨n, rfl⟩ := h𝒜' hA
        exact Set.mem_iUnion₂.mpr ⟨_, hA, hall n⟩
      · push Not at hall
        obtain ⟨m, hm⟩ := hall
        have hfin : ({A ∈ 𝒜' | ∃ n < m, interior (V n) = A}).Finite :=
          ((Set.finite_lt_nat m).image fun n => interior (V n)).subset
            fun A hA => hA.2
        have hsub : ⋃₀ 𝒜' ⊆
            (⋃ A ∈ {A ∈ 𝒜' | ∃ n < m, interior (V n) = A}, A) ∪ interior (V m) := by
          rintro y ⟨A, hA, hy⟩
          obtain ⟨n, rfl⟩ := h𝒜' hA
          rcases lt_or_ge n m with hn | hn
          · exact Or.inl (Set.mem_iUnion₂.mpr ⟨_, ⟨hA, n, hn, rfl⟩, hy⟩)
          · exact Or.inr (hanti hn hy)
        have hx' := closure_mono hsub hx
        rw [closure_union, hfin.closure_biUnion] at hx'
        rcases hx' with hx' | hx'
        · obtain ⟨A, hA, hxA⟩ := Set.mem_iUnion₂.mp hx'
          exact Set.mem_iUnion₂.mpr ⟨A, hA.1, hxA⟩
        · exact absurd hx' hm
    · exact Set.iUnion₂_subset fun A hA => closure_mono (Set.subset_sUnion_of_mem hA)
  · rintro _ ⟨n, rfl⟩
    exact mem_interior_iff_mem_nhds.mpr (hV.1.mem_of_mem trivial)
  · intro O hO hp
    obtain ⟨n, -, hn⟩ := hV.1.mem_iff.mp (hO.mem_nhds hp)
    exact ⟨_, ⟨n, rfl⟩, interior_subset.trans hn⟩

/-- The two definitions of a σ-CP closed neighborhood base agree. -/
private lemma sigmaCPClosedNbhdBase_iff {X : Type*} [TopologicalSpace X]
    {M : Set X} {ℬ : Set (Set X)} :
    Aux.L0075.IsSigmaCPClosedNbhdBase M ℬ ↔ Aux.L0105.IsSigmaCPClosedNbhdBase M ℬ := by
  constructor
  · rintro ⟨hcl, ⟨ℬseq, heq, hcp⟩, hint, hbase⟩
    exact ⟨⟨ℬseq, heq, fun n => ⟨hcp n, fun B hB =>
      hcl B (heq ▸ Set.mem_iUnion.mpr ⟨n, hB⟩)⟩⟩, hint, hbase⟩
  · rintro ⟨⟨ℬseq, heq, hcp⟩, hint, hbase⟩
    refine ⟨fun B hB => ?_, ⟨ℬseq, heq, fun n => (hcp n).1⟩, hint, hbase⟩
    rw [heq] at hB
    obtain ⟨n, hn⟩ := Set.mem_iUnion.mp hB
    exact (hcp n).2 B hn

/-- `L-0105`, σ-version, with the definition of `Aux.L0075`. -/
private lemma exists_sigmaCPClosedNbhdBase_iff (X : Type) [TopologicalSpace X] (M : Set X)
    (hM : IsClosed M) :
    (∃ ℬ : Set (Set X), Aux.L0075.IsSigmaCPClosedNbhdBase M ℬ) ↔
      (∃ W : ℕ → X → Set X, Aux.L0105.IsSigmaNbhdAssignment M W) :=
  (exists_congr fun _ => sigmaCPClosedNbhdBase_iff).trans (L0105 X M hM).1

/-- In a normal space, the closures of a σ-CP open outer base of a closed set form a σ-CP
closed neighborhood base. -/
private lemma exists_closed_of_open {X : Type*} [TopologicalSpace X] [NormalSpace X]
    {M : Set X} (hM : IsClosed M)
    (h : ∃ 𝒪 : Set (Set X), Aux.L0075.IsSigmaCPOpenOuterBase M 𝒪) :
    ∃ ℬ : Set (Set X), Aux.L0075.IsSigmaCPClosedNbhdBase M ℬ := by
  obtain ⟨𝒪, hop, ⟨𝒪seq, heq, hcp⟩, hsub, hbase⟩ := h
  refine ⟨{B : Set X | ∃ U ∈ 𝒪, B = closure U}, ?_,
    ⟨fun n => {B : Set X | ∃ U ∈ 𝒪seq n, B = closure U}, ?_,
      fun n => isClosurePreserving_closures (hcp n)⟩, ?_, ?_⟩
  · rintro _ ⟨U, -, rfl⟩
    exact isClosed_closure
  · ext B
    simp only [heq, Set.mem_iUnion, Set.mem_ofPred_eq]
    constructor
    · rintro ⟨U, ⟨n, hU⟩, rfl⟩
      exact ⟨n, U, hU, rfl⟩
    · rintro ⟨n, U, hU, rfl⟩
      exact ⟨U, ⟨n, hU⟩, rfl⟩
  · rintro _ ⟨U, hU, rfl⟩
    exact (hsub U hU).trans (interior_maximal subset_closure (hop U hU))
  · intro O hO hMO
    obtain ⟨V, hV, hMV, hVO⟩ := normal_exists_closure_subset hM hO hMO
    obtain ⟨U, hU, hUV⟩ := hbase V hV hMV
    exact ⟨closure U, ⟨U, hU, rfl⟩, (closure_mono hUV).trans hVO⟩

/-- The empty set has a σ-CP closed neighborhood base. -/
private lemma exists_sigmaCPClosedNbhdBase_empty {X : Type*} [TopologicalSpace X] :
    ∃ ℬ : Set (Set X), Aux.L0075.IsSigmaCPClosedNbhdBase (∅ : Set X) ℬ := by
  refine ⟨{∅}, ?_, ⟨fun _ => {∅}, (Set.iUnion_const _).symm, fun _ 𝒜' h𝒜' => ?_⟩,
    fun _ _ => Set.empty_subset _, fun O _ _ => ⟨∅, rfl, Set.empty_subset _⟩⟩
  · rintro B rfl
    exact isClosed_empty
  · rcases Set.subset_singleton_iff_eq.mp h𝒜' with rfl | rfl <;> simp

/-- Ledger `L-0106`. Depends on `Proj.L0002`, `Proj.L0013`, `Proj.L0035`, `Proj.L0054`,
`Proj.L0075`, `Proj.L0076`, `Proj.L0105`. -/
theorem L0106 : L0106.Stmt := by
  intro X _
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro _ _ p
    have key : ∀ 𝒰 : Set (Set X), Aux.L0074.IsCPOpenNbhdBase p 𝒰 →
        Aux.L0105.IsOneCPClosedNbhdBase {p} {B : Set X | ∃ U ∈ 𝒰, B = closure U} ∧
        (∀ U ∈ 𝒰, closure U = closure (interior (closure U))) ∧
        (∃ W : X → Set X, Aux.L0105.IsTransitiveOpenNbhdAssignment {p} W ∧
          ∀ K : Set X, IsClosed K → K ⊆ {p}ᶜ → p ∉ closure (⋃ z ∈ K, W z)) := by
      rintro 𝒰 ⟨hop, hcp, hmem, hbase⟩
      have hone : Aux.L0105.IsOneCPClosedNbhdBase {p}
          {B : Set X | ∃ U ∈ 𝒰, B = closure U} := by
        refine ⟨isClosurePreserving_closures hcp, ?_, ?_, ?_⟩
        · rintro _ ⟨U, -, rfl⟩
          exact isClosed_closure
        · rintro _ ⟨U, hU, rfl⟩
          exact Set.singleton_subset_iff.mpr
            (interior_maximal subset_closure (hop U hU) (hmem U hU))
        · intro O hO hpO
          obtain ⟨C, ⟨hC, hCcl⟩, hCO⟩ := (closed_nhds_basis p).mem_iff.mp
            (hO.mem_nhds (Set.singleton_subset_iff.mp hpO))
          obtain ⟨U, hU, hUC⟩ := hbase (interior C) isOpen_interior
            (mem_interior_iff_mem_nhds.mpr hC)
          exact ⟨closure U, ⟨U, hU, rfl⟩,
            (closure_minimal (hUC.trans interior_subset) hCcl).trans hCO⟩
      refine ⟨hone, fun U hU => ?_, ?_⟩
      · exact Set.Subset.antisymm
          (closure_mono (interior_maximal subset_closure (hop U hU)))
          (closure_minimal interior_subset isClosed_closure)
      · obtain ⟨W, hW, hsep⟩ := (L0105 X {p} isClosed_singleton).2.mp ⟨_, hone⟩
        refine ⟨W, hW, fun K hK hKp hp => ?_⟩
        have hmem' : p ∈ ({p} : Set X) ∩ closure (⋃ z ∈ K, W z) := ⟨rfl, hp⟩
        rw [hsep K hK hKp] at hmem'
        exact hmem'
    refine ⟨key, ?_⟩
    rintro hall ⟨𝒰, h𝒰⟩
    obtain ⟨-, -, W, hW, hsep⟩ := key 𝒰 h𝒰
    obtain ⟨K, hK, hKp, hp⟩ := hall W hW
    exact hsep K hK hKp hp
  · intro h M hM hO
    have : NormalSpace X := h.elim (fun h => h.2) fun h => (L0013 X h).1
    exact exists_closed_of_open hM hO
  · intro hM3 hcp M hM
    have : NormalSpace X := (L0013 X hM3).1
    exact ⟨⟨exists_closed_of_open hM, (L0075 X hM3 hcp M hM).2⟩,
      exists_sigmaCPClosedNbhdBase_iff X M hM⟩
  · intro hM3 hnotM1
    rcases (L0076 X).2 hM3 hnotM1 with ⟨⟨p, hp⟩, hnfc⟩ | h
    · exact Or.inl ⟨⟨p, hp, fun hc =>
        hp (exists_cpOpenNbhdBase_of_isCountablyGenerated hc)⟩, hnfc⟩
    · right
      intro 𝒩seq hdisc hnet
      obtain ⟨r, N, hN, hnd, hno⟩ := h 𝒩seq hdisc hnet
      refine ⟨r, N, hN, ((hdisc r).1 N hN).frontier_eq.symm, hnd, ?_, ?_⟩
      · rw [← Set.ne_empty_iff_nonempty]
        intro hempty
        apply hno
        rw [hempty]
        exact exists_sigmaCPClosedNbhdBase_empty
      · intro W hW
        by_contra hcon
        apply hno
        refine (exists_sigmaCPClosedNbhdBase_iff X _ hnd.1).mpr ⟨W, hW, fun K hK hKM => ?_⟩
        by_contra hnone
        exact hcon ⟨K, hK, hKM, fun n =>
          Set.ne_empty_iff_nonempty.mp fun hn => hnone ⟨n, hn⟩⟩

end Proj
