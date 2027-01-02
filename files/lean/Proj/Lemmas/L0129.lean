import Proj.Statements.L0129
import Proj.Lemmas.L0054
import Proj.Lemmas.L0075
import Proj.Lemmas.L0105
import Proj.Lemmas.L0107

/-!
# Proof of Lemma `L-0129` (Transitive Open Neighborhood Assignments and Compact Sets)

Formalizes ledger lemma `L-0129`. Ledger dependencies used directly: `Proj.L0054`,
`Proj.L0075`, `Proj.L0105`, and `Proj.L0107`.
-/

namespace Proj

/-- The union of a subfamily of a closure-preserving family of closed sets is closed. -/
private lemma isClosed_sUnion_of_cp {X : Type*} [TopologicalSpace X] {ℱ 𝒢 : Set (Set X)}
    (hcp : IsClosurePreserving ℱ) (hcl : ∀ B ∈ ℱ, IsClosed B) (h𝒢 : 𝒢 ⊆ ℱ) :
    IsClosed (⋃₀ 𝒢) := by
  rw [← closure_subset_iff_isClosed, hcp 𝒢 h𝒢]
  refine Set.iUnion₂_subset fun B hB => ?_
  rw [(hcl B (h𝒢 hB)).closure_eq]
  exact Set.subset_sUnion_of_mem hB

/-- Steps 2-4: the assignments obtained from a σ-CP quasi-base of closed sets. -/
private lemma exists_separating_of_closed_semiBase {X : Type*} [TopologicalSpace X]
    {𝒬 : Set (Set X)} (hbase : Aux.L0107.IsSemiBase 𝒬) (hσ : IsSigmaClosurePreserving 𝒬)
    (hcl : ∀ Q ∈ 𝒬, IsClosed Q) :
    ∃ V : ℕ → X → Set X, Aux.L0129.IsSeparatingNbhdSeq V := by
  obtain ⟨s, rfl, hs⟩ := hσ
  have hcl' : ∀ n, ∀ Q ∈ s n, IsClosed Q := fun n Q hQ => hcl Q (Set.mem_iUnion.mpr ⟨n, hQ⟩)
  refine ⟨fun n z => ⋂ j ∈ Set.Iic n, (⋃₀ {Q ∈ s j | z ∉ Q})ᶜ, ?_, ?_, ?_⟩
  · intro n z
    refine ⟨(Set.finite_Iic n).isOpen_biInter fun j _ =>
      (isClosed_sUnion_of_cp (hs j) (hcl' j) (Set.sep_subset _ _)).isOpen_compl, ?_⟩
    refine Set.mem_iInter₂.mpr fun j _ => ?_
    rintro ⟨Q, hQ, hz⟩
    exact hQ.2 hz
  · intro n z z'
    refine ⟨Set.biInter_subset_biInter_left (Set.Iic_subset_Iic.mpr n.le_succ), ?_⟩
    intro hz' x hx
    refine Set.mem_iInter₂.mpr fun j hj => ?_
    rintro ⟨Q, hQ, hxQ⟩
    refine Set.mem_iInter₂.mp hx j hj ⟨Q, ⟨hQ.1, fun hzQ => ?_⟩, hxQ⟩
    exact Set.mem_iInter₂.mp hz' j hj ⟨Q, hQ, hzQ⟩
  · intro K hK p hp
    obtain ⟨Q, hQ, hpQ, hQK⟩ := hbase p Kᶜ hK.isOpen_compl hp
    obtain ⟨n, hn⟩ := Set.mem_iUnion.mp hQ
    refine ⟨n, fun hpc => ?_⟩
    obtain ⟨x, hxQ, hx⟩ := mem_closure_iff.mp hpc _ isOpen_interior hpQ
    obtain ⟨z, hz, hxz⟩ := Set.mem_iUnion₂.mp hx
    exact Set.mem_iInter₂.mp hxz n (Set.mem_Iic.mpr le_rfl)
      ⟨Q, ⟨hn, fun hzQ => hQK hzQ hz⟩, interior_subset hxQ⟩

/-- Step 5: a σ-CP quasi-base obtained from the assignments. -/
private lemma exists_semiBase_of_separating {X : Type*} [TopologicalSpace X]
    {V : ℕ → X → Set X} (hV : Aux.L0129.IsSeparatingNbhdSeq V) :
    ∃ ℬ : Set (Set X), Aux.L0107.IsSemiBase ℬ ∧ IsSigmaClosurePreserving ℬ := by
  obtain ⟨hnhd, htr, hsep⟩ := hV
  refine ⟨⋃ n, {Q | ∃ K : Set X, IsClosed K ∧ Q = (⋃ z ∈ K, V n z)ᶜ}, ?_, _, rfl, ?_⟩
  · intro p U hU hp
    obtain ⟨n, hn⟩ := hsep Uᶜ hU.isClosed_compl p (fun h => h hp)
    refine ⟨_, Set.mem_iUnion.mpr ⟨n, Uᶜ, hU.isClosed_compl, rfl⟩, ?_, ?_⟩
    · rwa [interior_compl]
    · intro x hx
      by_contra hxU
      exact hx (Set.mem_iUnion₂.mpr ⟨x, hxU, (hnhd n x).2⟩)
  · intro n 𝒬' h𝒬'
    refine Set.Subset.antisymm ?_
      (Set.iUnion₂_subset fun Q hQ => closure_mono (Set.subset_sUnion_of_mem hQ))
    intro x hx
    by_contra hxn
    obtain ⟨y, hyV, Q, hQ, hyQ⟩ :=
      mem_closure_iff.mp hx (V n x) (hnhd n x).1 (hnhd n x).2
    have hxQ : x ∉ Q := fun h => hxn (Set.mem_iUnion₂.mpr ⟨Q, hQ, subset_closure h⟩)
    obtain ⟨K, _, rfl⟩ := h𝒬' hQ
    obtain ⟨z, hz, hxz⟩ := Set.mem_iUnion₂.mp (not_not.mp hxQ)
    exact hyQ (Set.mem_iUnion₂.mpr ⟨z, hz, (htr n z x).2 hxz hyV⟩)

/-- Step 6: restricting the assignments to the complement of a compact closed set `M` gives
condition (B) of `L-0105`. -/
private lemma isSigmaNbhdAssignment_of_separating {X : Type*} [TopologicalSpace X]
    {M : Set X} (hM : IsCompact M) (hMc : IsClosed M) {V : ℕ → X → Set X}
    (hV : Aux.L0129.IsSeparatingNbhdSeq V) :
    Aux.L0105.IsSigmaNbhdAssignment M (fun n z => V n z ∩ Mᶜ) := by
  obtain ⟨hnhd, htr, hsep⟩ := hV
  refine ⟨fun n => ⟨fun z hz => ⟨(hnhd n z).1.inter hMc.isOpen_compl, ⟨(hnhd n z).2, hz⟩,
    Set.inter_subset_right⟩, fun z z' _ _ hz' =>
      Set.inter_subset_inter_left _ ((htr n z z').2 hz'.1)⟩, ?_⟩
  intro K hK hKM
  have hanti : Antitone fun n => closure (⋃ z ∈ K, V n z) :=
    antitone_nat_of_succ_le fun n =>
      closure_mono (Set.iUnion₂_mono fun z _ => (htr n z z).1)
  have hmono : Monotone fun n => (closure (⋃ z ∈ K, V n z))ᶜ :=
    fun _ _ h => Set.compl_subset_compl.mpr (hanti h)
  obtain ⟨N, hN⟩ := hM.elim_directed_cover (fun n => (closure (⋃ z ∈ K, V n z))ᶜ)
    (fun _ => isClosed_closure.isOpen_compl)
    (fun p hp => Set.mem_iUnion.mpr (hsep K hK p fun h => hKM h hp)) hmono.directed_le
  refine ⟨N, Set.eq_empty_iff_forall_notMem.mpr ?_⟩
  rintro x ⟨hxM, hx⟩
  exact hN hxM (closure_mono (Set.iUnion₂_mono fun z _ => Set.inter_subset_left) hx)

/-- The σ-CP closed neighborhood bases of `L-0105` are those of `L-0075`. -/
private lemma isSigmaCPClosedNbhdBase_of_L0105 {X : Type*} [TopologicalSpace X] {M : Set X}
    {ℬ : Set (Set X)} (h : Aux.L0105.IsSigmaCPClosedNbhdBase M ℬ) :
    Aux.L0075.IsSigmaCPClosedNbhdBase M ℬ := by
  obtain ⟨⟨s, rfl, hs⟩, h1, h2⟩ := h
  refine ⟨fun B hB => ?_, ⟨s, rfl, fun n => (hs n).1⟩, h1, h2⟩
  obtain ⟨n, hn⟩ := Set.mem_iUnion.mp hB
  exact (hs n).2 B hn

/-- Ledger `L-0129`. Depends on `Proj.L0107` for (1), `Proj.L0105` for (2)(a), and
`Proj.L0075` and `Proj.L0054` for (2)(b). -/
theorem L0129 : L0129.Stmt := by
  intro X _
  have hex : Aux.L0107.IsM2 X → ∃ V : ℕ → X → Set X, Aux.L0129.IsSeparatingNbhdSeq V := by
    intro h
    obtain ⟨𝒬, hb, hσ, hcl⟩ := (L0107.1 X h).1
    exact exists_separating_of_closed_semiBase hb hσ hcl
  refine ⟨fun h1 hr => ⟨hex, fun ⟨V, hV⟩ => ⟨h1, hr, exists_semiBase_of_separating hV⟩⟩, ?_⟩
  intro hM2 M hM
  have hMc : IsClosed M := by
    have := hM2.1
    have := hM2.2.1
    exact hM.isClosed
  have hcb : ∃ ℬ : Set (Set X), Aux.L0105.IsSigmaCPClosedNbhdBase M ℬ := by
    obtain ⟨V, hV⟩ := hex hM2
    exact (L0105 X M hMc).1.mpr ⟨_, isSigmaNbhdAssignment_of_separating hM hMc hV⟩
  have hb : IsM3 X → (∀ p : X, ∃ 𝒰 : Set (Set X), Aux.L0074.IsCPOpenNbhdBase p 𝒰) →
      ∃ 𝒪 : Set (Set X), Aux.L0075.IsSigmaCPOpenOuterBase M 𝒪 := by
    intro hM3 hp
    obtain ⟨ℬ, hℬ⟩ := hcb
    exact (L0075 X hM3 hp M hMc).2 ⟨ℬ, isSigmaCPClosedNbhdBase_of_L0105 hℬ⟩
  refine ⟨⟨hMc, fun V hV => isSigmaNbhdAssignment_of_separating hM hMc hV, hcb⟩, hb, ?_⟩
  intro hM3 hfc
  refine hb hM3 fun p => ?_
  obtain ⟨𝒰, h1, h2, h3⟩ := L0054 X hfc p
  exact ⟨𝒰, fun U hU => (h1 U hU).1, h3, fun U hU => (h1 U hU).2, h2⟩

end Proj
