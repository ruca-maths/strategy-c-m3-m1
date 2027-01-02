import Proj.Statements.L0434
import Proj.Lemmas.L0007
import Proj.Lemmas.L0013
import Proj.Lemmas.L0024
import Proj.Lemmas.L0050

/-!
# Proof of Lemma `L-0434`

Formalizes ledger lemma `L-0434`.
Ledger dependencies:
- `Proj.L0007` (`Proj.Lemmas.L0007`)
- `Proj.L0013` (`Proj.Lemmas.L0013`)
- `Proj.L0024` (`Proj.Lemmas.L0024`)
- `Proj.L0050` (`Proj.Lemmas.L0050`)
-/

namespace Proj

namespace Aux.L0434

/-- If all partial unions of an indexed family are closed, the family is CP. -/
lemma isIndexedCP_of_isClosed {X : Type*} [TopologicalSpace X] {ι : Type*} {W : ι → Set X}
    (h : ∀ J : Set ι, IsClosed (⋃ i ∈ J, W i)) : IsIndexedCP W := by
  have h1 : ∀ i, IsClosed (W i) := fun i => by simpa using h {i}
  intro J
  rw [(h J).closure_eq]
  exact Set.iUnion₂_congr fun i _ => (h1 i).closure_eq.symm

/-- The union of closures of any indexed subfamily of a CP family is closed. -/
lemma isClosed_biUnion_closure {X : Type*} [TopologicalSpace X] {𝒪 : Set (Set X)}
    (h𝒪 : IsClosurePreserving 𝒪) {ι : Type*} (S : Set ι) (O : ι → Set X)
    (hO : ∀ i ∈ S, O i ∈ 𝒪) : IsClosed (⋃ i ∈ S, closure (O i)) := by
  have h := h𝒪 (O '' S) (Set.image_subset_iff.mpr hO)
  rw [Set.biUnion_image] at h
  rw [← h]
  exact isClosed_closure

/-- An indexed discrete family (each point has an open neighborhood meeting at most one
member) is locally finite. -/
lemma locallyFinite_of_discrete {X : Type*} [TopologicalSpace X] {ι : Type*} {U : ι → Set X}
    (h : ∀ z : X, ∃ O : Set X, IsOpen O ∧ z ∈ O ∧ {i | (O ∩ U i).Nonempty}.Subsingleton) :
    LocallyFinite U := by
  intro z
  obtain ⟨O, hO, hz, hs⟩ := h z
  refine ⟨O, hO.mem_nhds hz, ?_⟩
  simpa only [Set.inter_comm] using hs.finite

/-- A countable union of closed sets is closed if, for each point outside the union, a tail
of the sequence lies in a closed set missing that point. -/
lemma isClosed_iUnion_of_tail {X : Type*} [TopologicalSpace X] {P : ℕ → Set X}
    (hP : ∀ l, IsClosed (P l))
    (htail : ∀ x ∉ ⋃ l, P l, ∃ (m : ℕ) (Q : Set X), IsClosed Q ∧ x ∉ Q ∧ ∀ l, m ≤ l → P l ⊆ Q) :
    IsClosed (⋃ l, P l) := by
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  intro x hx
  obtain ⟨m, Q, hQ, hxQ, hsub⟩ := htail x hx
  have hfin : IsClosed (⋃ l ∈ {l | l < m}, P l) :=
    (Set.finite_lt_nat m).isClosed_biUnion fun l _ => hP l
  refine ⟨(Q ∪ ⋃ l ∈ {l | l < m}, P l)ᶜ, ?_, (hQ.union hfin).isOpen_compl, ?_⟩
  · intro y hy hyP
    obtain ⟨l, hl⟩ := Set.mem_iUnion.mp hyP
    rcases lt_or_ge l m with h | h
    · exact hy (Or.inr (Set.mem_iUnion₂.mpr ⟨l, h, hl⟩))
    · exact hy (Or.inl (hsub l h hl))
  · rintro (h | h)
    · exact hxQ h
    · obtain ⟨l, _, hl⟩ := Set.mem_iUnion₂.mp h
      exact hx (Set.mem_iUnion.mpr ⟨l, hl⟩)

end Aux.L0434

/-- Ledger `L-0434`: Let `Z : Type` be an `M₃` space with property (E), `ℬ` a
closure-preserving family of closed sets of `Z`, and `A : Type` any index type with sets
`B α ∈ ℬ` (repetitions allowed) and open sets `H α ⊇ B α`. Then there is an indexed
closure-preserving family `W : A → Set Z` of regular closed sets such that
`B α ⊆ interior (W α)` and `W α ⊆ H α` for every `α : A`. -/
theorem L0434 : L0434.Stmt := by
  classical
  intro Z _ hM3 hE ℬ hℬ_cl hℬ_cp A B H hB hH hBH
  -- Step 1: tiles from `L-0050` (empty tiles are harmless and need not be removed).
  obtain ⟨ℱ, _, _, _, ⟨𝒯, hℱ𝒯, h𝒯_disc, _⟩, hcover, _, _, hadapt⟩ :=
    Proj.L0050 Z hM3 ℬ hℬ_cl hℬ_cp
  have hT_cl : ∀ l (T : ↥(𝒯 l)), IsClosed T.val := fun l T => (h𝒯_disc l).1 T.val T.property
  -- Step 2: discrete open expansions `U l T` from `L-0024`.
  have hU_ex : ∀ l : ℕ, ∃ U : ↥(𝒯 l) → Set Z, (∀ T, IsOpen (U T)) ∧
      (∀ z : Z, ∃ O' : Set Z, IsOpen O' ∧ z ∈ O' ∧ {T | (O' ∩ U T).Nonempty}.Subsingleton) ∧
      (∀ T, T.val ⊆ U T ∧ U T ⊆ Set.univ) := by
    intro l
    refine Proj.L0024 Z hM3 (↥(𝒯 l)) (fun T => T.val) (fun _ => Set.univ) (hT_cl l) ?_
      (fun _ => isOpen_univ) (fun _ => Set.subset_univ _)
    intro z
    obtain ⟨O, hO, hz, hs⟩ := (h𝒯_disc l).2 z
    exact ⟨O, hO, hz, fun T₁ h₁ T₂ h₂ =>
      Subtype.ext (hs ⟨T₁.property, h₁⟩ ⟨T₂.property, h₂⟩)⟩
  choose U hU_open hU_disc hU_sub using hU_ex
  -- Step 3: fixed CP outer bases of closed sets.
  choose! 𝒪 h𝒪 using hE
  -- Step 4: `G`, `H'` and the choice of `O α l T`.
  obtain ⟨G, hG1, hG2, hG3, _⟩ := Proj.L0007 Z hM3
  have hG_self : ∀ F, IsClosed F → ∀ n, F ⊆ G F n := fun F hF n =>
    (hG1 F hF n).2.1.trans (hG1 F hF n).2.2
  have hG_anti : ∀ F, IsClosed F → Antitone (G F) := fun F hF =>
    antitone_nat_of_succ_le fun n => (hG1 F hF n).2.2
  have : NormalSpace Z := (Proj.L0013 Z hM3).1
  have hH'_ex : ∀ α, ∃ H' : Set Z, IsOpen H' ∧ B α ⊆ H' ∧ closure H' ⊆ H α := fun α =>
    normal_exists_closure_subset (hℬ_cl _ (hB α)) (hH α) (hBH α)
  choose H' hH'_open hBH' hH'H using hH'_ex
  have hO_ex : ∀ α l (T : ↥(𝒯 l)), T.val ⊆ B α →
      ∃ O ∈ 𝒪 T.val, T.val ⊆ O ∧ O ⊆ U l T ∩ G T.val l ∩ H' α := by
    intro α l T hTB
    exact (h𝒪 T.val (hT_cl l T)).2.2.2 _
      (((hU_open l T).inter (hG1 _ (hT_cl l T) l).1).inter (hH'_open α))
      (Set.subset_inter (Set.subset_inter (hU_sub l T).1 (hG_self _ (hT_cl l T) l))
        (hTB.trans (hBH' α)))
  choose! O hO_mem hTO hO_sub using hO_ex
  -- Step 5: `W α`, and the open set `V α` inside it.
  let W : A → Set Z := fun α => ⋃ (l : ℕ) (T : ↥(𝒯 l)) (_ : T.val ⊆ B α), closure (O α l T)
  let V : A → Set Z := fun α => ⋃ (l : ℕ) (T : ↥(𝒯 l)) (_ : T.val ⊆ B α), O α l T
  have hV_open : ∀ α, IsOpen (V α) := fun α =>
    isOpen_iUnion fun l => isOpen_iUnion fun T => isOpen_iUnion fun h =>
      (h𝒪 T.val (hT_cl l T)).1 _ (hO_mem α l T h)
  have hVW : ∀ α, V α ⊆ W α := fun α =>
    Set.iUnion_mono fun l => Set.iUnion_mono fun T => Set.iUnion_mono fun _ => subset_closure
  have hWV : ∀ α, W α ⊆ closure (V α) := fun α =>
    Set.iUnion_subset fun l => Set.iUnion_subset fun T => Set.iUnion_subset fun h =>
      closure_mono fun _ hy => Set.mem_iUnion.mpr ⟨l, Set.mem_iUnion₂.mpr ⟨T, h, hy⟩⟩
  -- Step 6: `B α ⊆ V α` and `W α ⊆ H α`.
  have hBV : ∀ α, B α ⊆ V α := by
    intro α x hx
    obtain ⟨T, hT, hxT⟩ : x ∈ ⋃₀ ℱ := hcover ▸ Set.mem_univ x
    have hTB : T ⊆ B α := (hadapt T hT (B α) (hB α)).1 ⟨x, hxT, hx⟩
    rw [hℱ𝒯] at hT
    obtain ⟨l, hl⟩ := Set.mem_iUnion.mp hT
    exact Set.mem_iUnion.mpr ⟨l, Set.mem_iUnion₂.mpr ⟨⟨T, hl⟩, hTB, hTO α l ⟨T, hl⟩ hTB hxT⟩⟩
  have hWH : ∀ α, W α ⊆ H α := fun α =>
    Set.iUnion_subset fun l => Set.iUnion_subset fun T => Set.iUnion_subset fun h =>
      (closure_mono ((hO_sub α l T h).trans Set.inter_subset_right)).trans (hH'H α)
  -- Steps 7-10: all partial unions are closed.
  have hW_closed : ∀ J : Set A, IsClosed (⋃ α ∈ J, W α) := by
    intro J
    let P : ℕ → Set Z := fun l =>
      ⋃ T : ↥(𝒯 l), ⋃ α ∈ {α | α ∈ J ∧ T.val ⊆ B α}, closure (O α l T)
    have hWP : (⋃ α ∈ J, W α) = ⋃ l, P l := by
      ext x
      simp only [W, P, Set.mem_iUnion, Set.mem_ofPred_eq, exists_prop]
      constructor
      · rintro ⟨α, hα, l, T, h, hx⟩
        exact ⟨l, T, α, ⟨hα, h⟩, hx⟩
      · rintro ⟨l, T, α, ⟨hα, h⟩, hx⟩
        exact ⟨α, hα, l, T, h, hx⟩
    have hK_cl : IsClosed (⋃ α ∈ J, B α) := by
      have h := Aux.L0434.isClosed_biUnion_closure hℬ_cp J B fun α _ => hB α
      rwa [Set.iUnion₂_congr fun α _ => (hℬ_cl _ (hB α)).closure_eq] at h
    rw [hWP]
    refine Aux.L0434.isClosed_iUnion_of_tail ?_ ?_
    · -- Step 9: each level is a locally finite union of closed sets.
      intro l
      refine ((Aux.L0434.locallyFinite_of_discrete (hU_disc l)).closure.subset
        fun T => ?_).isClosed_iUnion fun T => ?_
      · exact Set.iUnion₂_subset fun α hα => closure_mono
          ((hO_sub α l T hα.2).trans (Set.inter_subset_left.trans Set.inter_subset_left))
      · exact Aux.L0434.isClosed_biUnion_closure (h𝒪 T.val (hT_cl l T)).2.1 _ _
          fun α hα => hO_mem α l T hα.2
    · -- Steps 7 and 8: the tail lies in `closure (G K m)`.
      intro x hx
      have hxK : x ∉ ⋃ α ∈ J, B α := fun h => hx <| hWP ▸
        Set.iUnion₂_mono (fun α _ => (hBV α).trans (hVW α)) h
      rw [(hG3 _ hK_cl).2, Set.mem_iInter, not_forall] at hxK
      obtain ⟨m, hm⟩ := hxK
      refine ⟨m, _, isClosed_closure, hm, fun l hl => ?_⟩
      refine Set.iUnion_subset fun T => Set.iUnion₂_subset fun α hα => closure_mono ?_
      have hTK : T.val ⊆ ⋃ α ∈ J, B α := fun y hy =>
        Set.mem_iUnion₂.mpr ⟨α, hα.1, hα.2 hy⟩
      exact ((hO_sub α l T hα.2).trans
        (Set.inter_subset_left.trans Set.inter_subset_right)).trans
        ((hG2 _ _ (hT_cl l T) hK_cl hTK l).trans (hG_anti _ hK_cl hl))
  have hW1 : ∀ α, IsClosed (W α) := fun α => by simpa using hW_closed {α}
  have hVint : ∀ α, V α ⊆ interior (W α) := fun α => interior_maximal (hVW α) (hV_open α)
  -- Step 11: regular closedness, and conclusion.
  exact ⟨W, fun α => ((hWV α).trans (closure_mono (hVint α))).antisymm
      (closure_minimal interior_subset (hW1 α)),
    Aux.L0434.isIndexedCP_of_isClosed hW_closed,
    fun α => ⟨(hBV α).trans (hVint α), hWH α⟩⟩

end Proj
