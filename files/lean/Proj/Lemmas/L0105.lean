import Proj.Statements.L0105

/-!
# Proof of Lemma `L-0105` (Characterization of σ-CP and 1-CP Closed Neighborhood Bases)

Formalizes ledger lemma `L-0105` (depends on: none).
-/

namespace Proj

private def W_of {X : Type*} (M : Set X) (ℱ : Set (Set X)) (z : X) : Set X :=
  Mᶜ \ ⋃₀ {B ∈ ℱ | z ∉ B}

private lemma W_of_isTransitiveOpenNbhdAssignment {X : Type*} [TopologicalSpace X]
    {M : Set X} (hM : IsClosed M) {ℱ : Set (Set X)}
    (hcp : IsClosurePreserving ℱ) (hclosed : ∀ B ∈ ℱ, IsClosed B) :
    Aux.L0105.IsTransitiveOpenNbhdAssignment M (W_of M ℱ) := by
  constructor
  · intro z hzM
    refine ⟨?_, ?_, ?_⟩
    · have hsub : {B ∈ ℱ | z ∉ B} ⊆ ℱ := fun _ hB => hB.1
      have hcl_eq : closure (⋃₀ {B ∈ ℱ | z ∉ B}) = ⋃₀ {B ∈ ℱ | z ∉ B} := by
        rw [hcp _ hsub]
        ext x
        simp only [Set.mem_iUnion, Set.mem_sUnion, exists_prop]
        constructor
        · rintro ⟨B, hB, hx⟩
          rw [(hclosed B hB.1).closure_eq] at hx
          exact ⟨B, hB, hx⟩
        · rintro ⟨B, hB, hx⟩
          exact ⟨B, hB, subset_closure hx⟩
      have hU_closed : IsClosed (⋃₀ {B ∈ ℱ | z ∉ B}) :=
        closure_eq_iff_isClosed.mp hcl_eq
      exact hM.isOpen_compl.sdiff hU_closed
    · refine ⟨hzM, ?_⟩
      rintro ⟨B, hB, hzB⟩
      exact hB.2 hzB
    · exact Set.sdiff_subset
  · intro z z' _ _ hz' x hx
    refine ⟨hx.1, ?_⟩
    rintro ⟨B, hB, hxB⟩
    have hz'B : z' ∉ B := fun h => hz'.2 ⟨B, hB, h⟩
    exact hx.2 ⟨B, ⟨hB.1, hz'B⟩, hxB⟩

private lemma W_of_sep {X : Type*} [TopologicalSpace X]
    {M : Set X} {ℱ : Set (Set X)} {K B : Set X}
    (hB : B ∈ ℱ) (hMB : M ⊆ interior B) (hBK : B ⊆ Kᶜ) :
    M ∩ closure (⋃ z ∈ K, W_of M ℱ z) = ∅ := by
  have hsub : (⋃ z ∈ K, W_of M ℱ z) ⊆ (interior B)ᶜ := by
    intro x hx hxint
    simp only [Set.mem_iUnion, exists_prop] at hx
    rcases hx with ⟨z, hzK, hxW⟩
    have hzB : z ∉ B := fun h => hBK h hzK
    exact hxW.2 ⟨B, ⟨hB, hzB⟩, interior_subset hxint⟩
  have hcl : closure (⋃ z ∈ K, W_of M ℱ z) ⊆ (interior B)ᶜ :=
    closure_minimal hsub isOpen_interior.isClosed_compl
  rw [Set.eq_empty_iff_forall_notMem]
  rintro x ⟨hxM, hxcl⟩
  exact hcl hxcl (hMB hxM)

private def B_of {X : Type*} [TopologicalSpace X] (M : Set X) (W : X → Set X) : Set (Set X) :=
  {B : Set X | ∃ K : Set X, IsClosed K ∧ K ⊆ Mᶜ ∧
    M ∩ closure (⋃ z ∈ K, W z) = ∅ ∧ B = (⋃ z ∈ K, W z)ᶜ}

private lemma B_of_closed {X : Type*} [TopologicalSpace X]
    {M : Set X} {W : X → Set X}
    (hW : Aux.L0105.IsTransitiveOpenNbhdAssignment M W) :
    ∀ B ∈ B_of M W, IsClosed B := by
  rintro B ⟨K, _, hKM, _, rfl⟩
  rw [isClosed_compl_iff]
  exact isOpen_biUnion fun z hz => (hW.1 z (hKM hz)).1

private lemma B_of_interior {X : Type*} [TopologicalSpace X]
    {M : Set X} {W : X → Set X} :
    ∀ B ∈ B_of M W, M ⊆ interior B := by
  rintro B ⟨K, _, _, hsep, rfl⟩
  have hsub : (closure (⋃ z ∈ K, W z))ᶜ ⊆ (⋃ z ∈ K, W z)ᶜ :=
    Set.compl_subset_compl.mpr subset_closure
  have hinter : (closure (⋃ z ∈ K, W z))ᶜ ⊆ interior (⋃ z ∈ K, W z)ᶜ :=
    interior_maximal hsub isClosed_closure.isOpen_compl
  intro x hxM
  apply hinter
  intro hxcl
  have hxmem : x ∈ M ∩ closure (⋃ z ∈ K, W z) := ⟨hxM, hxcl⟩
  rw [hsep] at hxmem
  exact hxmem

private lemma B_of_cp {X : Type*} [TopologicalSpace X]
    {M : Set X} {W : X → Set X}
    (hW : Aux.L0105.IsTransitiveOpenNbhdAssignment M W) :
    IsClosurePreserving (B_of M W) := by
  intro ℬ' hℬ'
  apply Set.Subset.antisymm
  · intro x hx
    by_cases hne : ℬ'.Nonempty
    · by_cases hxM : x ∈ M
      · rcases hne with ⟨B₀, hB₀⟩
        exact Set.mem_biUnion hB₀
          (subset_closure (interior_subset (B_of_interior B₀ (hℬ' hB₀) hxM)))
      · by_contra hnot
        have hdisj : Disjoint (W x) (⋃₀ ℬ') := by
          rw [Set.disjoint_left]
          rintro y hyWx ⟨B, hB, hyB⟩
          have hxnotB : x ∉ B := fun hxB => hnot (Set.mem_biUnion hB (subset_closure hxB))
          rcases hℬ' hB with ⟨K, _, hKM, _, rfl⟩
          simp only [Set.mem_compl_iff, not_not, Set.mem_iUnion, exists_prop] at hxnotB
          rcases hxnotB with ⟨z, hzK, hxz⟩
          have hyWz : y ∈ W z := hW.2 z x (hKM hzK) hxM hxz hyWx
          exact hyB (Set.mem_biUnion hzK hyWz)
        have hWx_open : IsOpen (W x) := (hW.1 x hxM).1
        have hxWx : x ∈ W x := (hW.1 x hxM).2.1
        rcases (mem_closure_iff.mp hx) (W x) hWx_open hxWx with ⟨y, hyWx, hyU⟩
        exact Set.disjoint_left.mp hdisj hyWx hyU
    · rw [Set.not_nonempty_iff_eq_empty] at hne
      subst hne
      simp at hx
  · intro x hx
    simp only [Set.mem_iUnion, exists_prop] at hx
    rcases hx with ⟨B, hB, hxB⟩
    exact closure_mono (Set.subset_sUnion_of_mem hB) hxB

private lemma B_of_nbhd_of_open {X : Type*} [TopologicalSpace X]
    {M : Set X} {W : X → Set X}
    (hW : Aux.L0105.IsTransitiveOpenNbhdAssignment M W)
    {O : Set X} (hO : IsOpen O) (hMO : M ⊆ O)
    (hsep : M ∩ closure (⋃ z ∈ Oᶜ, W z) = ∅) :
    (⋃ z ∈ Oᶜ, W z)ᶜ ∈ B_of M W ∧ (⋃ z ∈ Oᶜ, W z)ᶜ ⊆ O := by
  refine ⟨⟨Oᶜ, hO.isClosed_compl, Set.compl_subset_compl.mpr hMO, hsep, rfl⟩, ?_⟩
  intro x hx
  by_contra hxO
  exact hx (Set.mem_biUnion hxO (hW.1 x (fun hxM => hxO (hMO hxM))).2.1)

/-- Ledger `L-0105`: For any topological space `(X, τ)` (`X : Type`) and any closed
set `M : Set X`, `M` admits a σ-CP closed neighborhood base iff `M` admits a
sequence of transitive open neighborhood assignments on `X \ M` satisfying the
closed-set separation condition; moreover, `M` admits a 1-CP closed neighborhood
base iff `M` admits a single transitive open neighborhood assignment on `X \ M`
satisfying the closed-set separation condition. -/
theorem L0105 : L0105.Stmt := by
  intro X _ M hM
  constructor
  · constructor
    · rintro ⟨ℬ, ⟨ℬseq, rfl, hseq⟩, hint, hbase⟩
      refine ⟨fun n => W_of M (ℬseq n), ?_, ?_⟩
      · intro n
        exact W_of_isTransitiveOpenNbhdAssignment hM (hseq n).1 (hseq n).2
      · intro K hK hKM
        obtain ⟨B, hB, hBK⟩ := hbase Kᶜ hK.isOpen_compl (Set.subset_compl_comm.mp hKM)
        obtain ⟨n, hnB⟩ := Set.mem_iUnion.mp hB
        refine ⟨n, W_of_sep hnB (hint B hB) hBK⟩
    · rintro ⟨W, hW_trans, hW_sep⟩
      refine ⟨⋃ n : ℕ, B_of M (W n), ?_, ?_, ?_⟩
      · refine ⟨fun n => B_of M (W n), rfl, fun n => ?_⟩
        exact ⟨B_of_cp (hW_trans n), B_of_closed (hW_trans n)⟩
      · intro B hB
        obtain ⟨n, hnB⟩ := Set.mem_iUnion.mp hB
        exact B_of_interior B hnB
      · intro O hO hMO
        obtain ⟨n, hsep⟩ := hW_sep Oᶜ hO.isClosed_compl (Set.compl_subset_compl.mpr hMO)
        obtain ⟨hmem, hsub⟩ := B_of_nbhd_of_open (hW_trans n) hO hMO hsep
        exact ⟨(⋃ z ∈ Oᶜ, W n z)ᶜ, Set.mem_iUnion.mpr ⟨n, hmem⟩, hsub⟩
  · constructor
    · rintro ⟨ℬ, hcp, hclosed, hint, hbase⟩
      refine ⟨W_of M ℬ, W_of_isTransitiveOpenNbhdAssignment hM hcp hclosed, ?_⟩
      intro K hK hKM
      obtain ⟨B, hB, hBK⟩ := hbase Kᶜ hK.isOpen_compl (Set.subset_compl_comm.mp hKM)
      exact W_of_sep hB (hint B hB) hBK
    · rintro ⟨W, hW_trans, hW_sep⟩
      refine ⟨B_of M W, B_of_cp hW_trans, B_of_closed hW_trans, B_of_interior, ?_⟩
      intro O hO hMO
      have hsep := hW_sep Oᶜ hO.isClosed_compl (Set.compl_subset_compl.mpr hMO)
      exact ⟨(⋃ z ∈ Oᶜ, W z)ᶜ, B_of_nbhd_of_open hW_trans hO hMO hsep⟩

end Proj
