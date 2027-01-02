import Proj.Statements.L0077
import Proj.Lemmas.L0007

/-!
# Proof of Lemma `L-0077` (CP-Family Construction and Sequential Fan Obstruction)

Formalizes ledger lemma `L-0077` (depends on: `Proj.L0007`).
-/

namespace Proj

private theorem L0077_aux_isClosed_sUnion_of_lf {X : Type*} [TopologicalSpace X]
    {𝒦 ℛ : Set (Set X)} (h𝒦 : Aux.L0077.IsLocallyFiniteClosedFamily 𝒦)
    (hℛ : ℛ ⊆ 𝒦) : IsClosed (⋃₀ ℛ) := by
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  intro z hz
  rcases h𝒦.2 z with ⟨Q, hQopen, hzQ, hfin⟩
  let T : Set (Set X) := {K ∈ 𝒦 | (Q ∩ K).Nonempty} ∩ ℛ
  have hTfin : T.Finite := hfin.subset Set.inter_subset_left
  have hTclosed : IsClosed (⋃₀ T) := by
    rw [Set.sUnion_eq_biUnion]
    exact hTfin.isClosed_biUnion fun K hK => h𝒦.1 K hK.1.1
  refine ⟨Q \ ⋃₀ T, ?_, hQopen.sdiff hTclosed, hzQ, ?_⟩
  · intro w hw hwr
    rcases Set.mem_sUnion.mp hwr with ⟨K, hKℛ, hwK⟩
    exact hw.2 (Set.mem_sUnion.mpr ⟨K, ⟨⟨hℛ hKℛ, w, hw.1, hwK⟩, hKℛ⟩, hwK⟩)
  · intro hzT
    rcases Set.mem_sUnion.mp hzT with ⟨K, hKT, hzK⟩
    exact hz (Set.mem_sUnion.mpr ⟨K, hKT.2, hzK⟩)

private theorem L0077_aux_part1 {X : Type*} [TopologicalSpace X]
    {G : Set X → ℕ → Set X} (hG : Aux.L0077.IsClosedLayerMap G)
    {M : Set X} (hM : IsClosed M)
    {ℱ : ℕ → Set (Set X)}
    (hℱ : ∀ n : ℕ, (∀ F ∈ ℱ n, IsClosed F) ∧ IsClosurePreserving (ℱ n))
    (hℱ_sub : ∀ n : ℕ, ∀ F ∈ ℱ n, F ⊆ G M n) :
    let ℬ : Set (Set X) :=
      {B : Set X | ∃ Fseq : ℕ → Set X,
        (∀ n : ℕ, Fseq n ∈ ℱ n) ∧ B = M ∪ ⋃ n : ℕ, Fseq n}
    (∀ B ∈ ℬ, IsClosed B) ∧ IsClosurePreserving ℬ := by
  intro ℬ
  have hG_anti : ∀ {n m : ℕ}, n ≤ m → G M m ⊆ G M n := by
    intro n m hnm
    induction hnm with
    | refl => exact Set.Subset.rfl
    | @step k _ ih => exact (hG.1 M hM k).2.2.trans ih
  have hclosure_lt : ∀ (A : ℕ → Set X) (n₀ : ℕ),
      closure (⋃ n < n₀, A n) ⊆ ⋃ n < n₀, closure (A n) := by
    intro A n₀
    induction n₀ with
    | zero => simp
    | succ k ih =>
      have hEq : (⋃ n < k + 1, A n) = (⋃ n < k, A n) ∪ A k := by
        ext x
        simp only [Set.mem_iUnion, Set.mem_union]
        constructor
        · rintro ⟨n, hn, hx⟩
          rcases Nat.lt_succ_iff_lt_or_eq.mp hn with hlt | rfl
          · exact Or.inl ⟨n, hlt, hx⟩
          · exact Or.inr hx
        · rintro (⟨n, hlt, hx⟩ | hx)
          · exact ⟨n, Nat.lt_succ_of_lt hlt, hx⟩
          · exact ⟨k, Nat.lt_succ_self k, hx⟩
      rw [hEq, closure_union]
      intro x hx
      simp only [Set.mem_iUnion]
      rcases hx with hx | hx
      · rcases Set.mem_iUnion.mp (ih hx) with ⟨n, hn⟩
        rcases Set.mem_iUnion.mp hn with ⟨hlt, hxn⟩
        exact ⟨n, Nat.lt_succ_of_lt hlt, hxn⟩
      · exact ⟨k, Nat.lt_succ_self k, hx⟩
  have h_sub : ∀ ℬ' ⊆ ℬ, closure (⋃₀ ℬ') ⊆ ⋃₀ ℬ' := by
    intro ℬ' hℬ' z hz
    by_cases hempty : ℬ' = ∅
    · subst hempty
      simp at hz
    · rcases Set.ne_empty_iff_nonempty.mp hempty with ⟨B₀, hB₀⟩
      by_cases hzM : z ∈ M
      · rcases hℬ' hB₀ with ⟨Fseq₀, _, hB₀eq⟩
        exact Set.mem_sUnion.mpr ⟨B₀, hB₀, by rw [hB₀eq]; exact Or.inl hzM⟩
      · have hne : z ∉ ⋂ n : ℕ, closure (G M n) := by
          rwa [← (hG.2.2.1 M hM).2]
        classical
        rcases not_forall.mp (mt Set.mem_iInter.mpr hne) with ⟨n₀, hn₀⟩
        let F : Set X → ℕ → Set X := fun B n =>
          if h : B ∈ ℬ then (Classical.choose h) n else ∅
        have hFmem : ∀ B ∈ ℬ', ∀ n : ℕ, F B n ∈ ℱ n := by
          intro B hB n
          have hB' : B ∈ ℬ := hℬ' hB
          simp only [F, hB', ↓reduceDIte]
          exact (Classical.choose_spec hB').1 n
        have hBeq : ∀ B ∈ ℬ', B = M ∪ ⋃ n : ℕ, F B n := by
          intro B hB
          have hB' : B ∈ ℬ := hℬ' hB
          simp only [F, hB', ↓reduceDIte]
          exact (Classical.choose_spec hB').2
        have hdecomp : ⋃₀ ℬ' ⊆ (⋃ n < n₀, ⋃ B ∈ ℬ', F B n) ∪ G M n₀ := by
          intro x hx
          rcases Set.mem_sUnion.mp hx with ⟨B, hB, hxB⟩
          rw [hBeq B hB] at hxB
          rcases hxB with hxM | hxU
          · exact Or.inr ((hG.1 M hM n₀).2.2 ((hG.1 M hM n₀).2.1 hxM))
          · rcases Set.mem_iUnion.mp hxU with ⟨n, hxn⟩
            by_cases hlt : n < n₀
            · exact Or.inl (Set.mem_iUnion.mpr ⟨n, Set.mem_iUnion.mpr ⟨hlt,
                Set.mem_iUnion.mpr ⟨B, Set.mem_iUnion.mpr ⟨hB, hxn⟩⟩⟩⟩)
            · exact Or.inr (hG_anti (Nat.le_of_not_lt hlt) (hℱ_sub n _ (hFmem B hB n) hxn))
        have hz' : z ∈ closure (⋃ n < n₀, ⋃ B ∈ ℬ', F B n) ∪ closure (G M n₀) := by
          rw [← closure_union]
          exact closure_mono hdecomp hz
        have hzlt : z ∈ closure (⋃ n < n₀, ⋃ B ∈ ℬ', F B n) :=
          hz'.resolve_right hn₀
        rcases Set.mem_iUnion.mp (hclosure_lt (fun n => ⋃ B ∈ ℬ', F B n) n₀ hzlt) with ⟨n, hn⟩
        rcases Set.mem_iUnion.mp hn with ⟨_, hzn⟩
        let 𝒜' : Set (Set X) := (fun B => F B n) '' ℬ'
        have h𝒜'sub : 𝒜' ⊆ ℱ n := by
          rintro _ ⟨B, hB, rfl⟩
          exact hFmem B hB n
        have hsUnion : ⋃₀ 𝒜' = ⋃ B ∈ ℬ', F B n := by
          ext x
          simp [𝒜']
        rw [← hsUnion, (hℱ n).2 𝒜' h𝒜'sub] at hzn
        rcases Set.mem_iUnion.mp hzn with ⟨A, hA⟩
        rcases Set.mem_iUnion.mp hA with ⟨hAmem, hzA⟩
        rcases hAmem with ⟨B, hB, rfl⟩
        rw [((hℱ n).1 (F B n) (hFmem B hB n)).closure_eq] at hzA
        exact Set.mem_sUnion.mpr ⟨B, hB, by
          rw [hBeq B hB]
          exact Or.inr (Set.mem_iUnion.mpr ⟨n, hzA⟩)⟩
  refine ⟨?_, ?_⟩
  · intro B hB
    exact isClosed_of_closure_subset (by
      have h := h_sub {B} (Set.singleton_subset_iff.mpr hB)
      simpa only [Set.sUnion_singleton] using h)
  · intro ℬ' hℬ'
    apply Set.Subset.antisymm
    · intro z hz
      rcases Set.mem_sUnion.mp (h_sub ℬ' hℬ' hz) with ⟨B, hB, hzB⟩
      exact Set.mem_iUnion.mpr ⟨B, Set.mem_iUnion.mpr ⟨hB, subset_closure hzB⟩⟩
    · intro z hz
      rcases Set.mem_iUnion.mp hz with ⟨B, hB⟩
      rcases Set.mem_iUnion.mp hB with ⟨hBℬ', hzB⟩
      exact closure_mono (Set.subset_sUnion_of_mem hBℬ') hzB

private theorem L0077_aux_part2 {X : Type*} [TopologicalSpace X]
    {p : X} {𝒦 : ℕ → Set (Set X)}
    (h𝒦 : ∀ n : ℕ, Aux.L0077.IsLocallyFiniteClosedFamily (𝒦 n))
    (happrox : Aux.L0077.ApproximatesOpenNhds p (fun n => Aux.L0077.unionFamily (𝒦 n))) :
    Aux.L0077.HasCountableOpenNhdBase p := by
  let 𝒦p : ℕ → Set (Set X) := fun n => {K ∈ 𝒦 n | p ∈ K}
  have h𝒦p_fin : ∀ n : ℕ, (𝒦p n).Finite := by
    intro n
    rcases (h𝒦 n).2 p with ⟨Q, _, hpQ, hfin⟩
    exact hfin.subset fun K hK => ⟨hK.1, p, hpQ, hK.2⟩
  let 𝒰 : Set (Set X) :=
    ⋃ n : ℕ, {U : Set X | ∃ 𝒮 ⊆ 𝒦p n, U = interior (⋃₀ 𝒮) ∧ p ∈ U}
  refine ⟨𝒰, ?_, ?_, ?_⟩
  · apply Set.countable_iUnion
    intro n
    have hpow : (Set.powerset (𝒦p n)).Finite := (h𝒦p_fin n).powerset
    refine (hpow.image (fun 𝒮 => interior (⋃₀ 𝒮))).countable.mono ?_
    rintro U ⟨𝒮, h𝒮, rfl, _⟩
    exact ⟨𝒮, h𝒮, rfl⟩
  · intro U hU
    rcases Set.mem_iUnion.mp hU with ⟨n, 𝒮, _, rfl, hpU⟩
    exact ⟨isOpen_interior, hpU⟩
  · intro V hVopen hpV
    rcases happrox V hVopen hpV with ⟨Fseq, hFmem, hpU, hFsub⟩
    rcases Set.mem_iUnion.mp hpU with ⟨n, hp_int⟩
    have hFn_sub : Fseq n ⊆ V := (Set.subset_iUnion Fseq n).trans hFsub
    rcases hFmem n with ⟨𝒦', h𝒦'sub, hFneq⟩
    let 𝒮 : Set (Set X) := {K ∈ 𝒦' | p ∈ K}
    let ℛ : Set (Set X) := {K ∈ 𝒦' | p ∉ K}
    have h𝒮_sub : 𝒮 ⊆ 𝒦p n := fun K hK => ⟨h𝒦'sub hK.1, hK.2⟩
    have hℛ_sub : ℛ ⊆ 𝒦 n := fun K hK => h𝒦'sub hK.1
    have hCclosed : IsClosed (⋃₀ ℛ) := L0077_aux_isClosed_sUnion_of_lf (h𝒦 n) hℛ_sub
    have hpC : p ∉ ⋃₀ ℛ := by
      intro hp
      rcases Set.mem_sUnion.mp hp with ⟨K, hKℛ, hpK⟩
      exact hKℛ.2 hpK
    let W : Set X := interior (Fseq n) \ ⋃₀ ℛ
    have hWopen : IsOpen W := isOpen_interior.sdiff hCclosed
    have hWsub : W ⊆ ⋃₀ 𝒮 := by
      intro w hw
      have hwF : w ∈ Fseq n := interior_subset hw.1
      rw [hFneq] at hwF
      rcases Set.mem_sUnion.mp hwF with ⟨K, hK𝒦', hwK⟩
      by_cases hpK : p ∈ K
      · exact Set.mem_sUnion.mpr ⟨K, ⟨hK𝒦', hpK⟩, hwK⟩
      · exact (hw.2 (Set.mem_sUnion.mpr ⟨K, ⟨hK𝒦', hpK⟩, hwK⟩)).elim
    have hW_int : W ⊆ interior (⋃₀ 𝒮) := interior_maximal hWsub hWopen
    refine ⟨interior (⋃₀ 𝒮), ?_, ?_⟩
    · exact Set.mem_iUnion.mpr ⟨n, 𝒮, h𝒮_sub, rfl, hW_int ⟨hp_int, hpC⟩⟩
    · refine interior_subset.trans ?_
      have hsub : ⋃₀ 𝒮 ⊆ ⋃₀ 𝒦' := by
        intro x hx
        rcases Set.mem_sUnion.mp hx with ⟨K, hK, hxK⟩
        exact Set.mem_sUnion.mpr ⟨K, hK.1, hxK⟩
      exact hsub.trans (hFneq ▸ hFn_sub)

private theorem L0077_aux_seqFan_isM3 : IsM3 Aux.L0077.SeqFan := by
  classical
  have hT1 : T1Space Aux.L0077.SeqFan := by
    refine ⟨fun x => ?_⟩
    rw [← isOpen_compl_iff]
    intro h0
    cases x with
    | none => exact (h0 rfl).elim
    | some p =>
      rcases p with ⟨k, m⟩
      let f : ℕ → Aux.L0077.PosNat := fun k' =>
        if k' = k then ⟨m.val + 1, Nat.succ_le_succ (Nat.zero_le _)⟩ else ⟨1, le_rfl⟩
      refine ⟨f, ?_⟩
      intro y hy hyeq
      subst hyeq
      change (f k).val ≤ m.val at hy
      simp only [f, ↓reduceIte] at hy
      omega
  let S : Set Aux.L0077.SeqFan → ℕ → Set Aux.L0077.SeqFan := fun U n =>
    if Aux.L0077.SeqFan.zero ∈ U then U
    else U ∩ {x | match x with
      | none => False
      | some (k, m) => k ≤ n ∧ m.val ≤ n}
  refine ⟨hT1, S, ?_, ?_⟩
  · intro U hU
    by_cases h0 : Aux.L0077.SeqFan.zero ∈ U
    · have hS : ∀ n, S U n = U := fun n => by simp only [S, h0, ↓reduceIte]
      have hUcl : IsClosed U := by
        rw [← isOpen_compl_iff]
        intro h0c
        exact (h0c h0).elim
      refine ⟨fun n => by rw [hS n]; exact hU, ?_, ?_⟩
      · simp_rw [hS]
        exact (Set.iUnion_const U).symm
      · simp_rw [hS, hUcl.closure_eq]
        exact (Set.iUnion_const U).symm
    · have hS : ∀ n, S U n = U ∩ {x | match x with
          | none => False
          | some (k, m) => k ≤ n ∧ m.val ≤ n} := fun n => by simp only [S, h0, ↓reduceIte]
      have hSopen : ∀ n, IsOpen (S U n) := by
        intro n h0S
        rw [hS n] at h0S
        exact (h0 h0S.1).elim
      have hSfin : ∀ n, (S U n).Finite := by
        intro n
        let g : ℕ × ℕ → Aux.L0077.SeqFan := fun p =>
          if h : 1 ≤ p.2 then some (p.1, ⟨p.2, h⟩) else none
        refine (((Set.finite_Iic n).prod (Set.finite_Iic n)).image g).subset ?_
        intro x hx
        rw [hS n] at hx
        cases x with
        | none => exact hx.2.elim
        | some p =>
          rcases p with ⟨k, m⟩
          refine ⟨(k, m.val), ⟨hx.2.1, hx.2.2⟩, ?_⟩
          simp only [g, m.property, ↓reduceDIte]
          rfl
      have hScl : ∀ n, closure (S U n) = S U n := fun n => (hSfin n).isClosed.closure_eq
      have hUeq : U = ⋃ n : ℕ, S U n := by
        ext x
        constructor
        · intro hx
          cases x with
          | none => exact (h0 hx).elim
          | some p =>
            rcases p with ⟨k, m⟩
            refine Set.mem_iUnion.mpr ⟨max k m.val, ?_⟩
            rw [hS (max k m.val)]
            exact ⟨hx, le_max_left _ _, le_max_right _ _⟩
        · intro hx
          rcases Set.mem_iUnion.mp hx with ⟨n, hxn⟩
          rw [hS n] at hxn
          exact hxn.1
      refine ⟨hSopen, hUeq, ?_⟩
      simpa only [hScl] using hUeq
  · intro U V _ _ hUV n
    by_cases h0U : Aux.L0077.SeqFan.zero ∈ U
    · have h0V : Aux.L0077.SeqFan.zero ∈ V := hUV h0U
      simp only [S, h0U, h0V, ↓reduceIte]
      exact hUV
    · by_cases h0V : Aux.L0077.SeqFan.zero ∈ V
      · simp only [S, h0U, h0V, ↓reduceIte]
        exact Set.inter_subset_left.trans hUV
      · simp only [S, h0U, h0V, ↓reduceIte]
        exact Set.inter_subset_inter_left _ hUV

private theorem L0077_aux_seqFan_not_firstCountable :
    ¬ Aux.L0077.HasCountableOpenNhdBase Aux.L0077.SeqFan.zero := by
  rintro ⟨𝒰, hcount, hopen, hbase⟩
  have hne : 𝒰.Nonempty := by
    rcases hbase Set.univ isOpen_univ trivial with ⟨U, hU, _⟩
    exact ⟨U, hU⟩
  rcases hcount.exists_eq_range hne with ⟨W, hWrange⟩
  have hWmem : ∀ r : ℕ, W r ∈ 𝒰 := fun r => hWrange ▸ Set.mem_range_self r
  have hf_ex : ∀ r : ℕ, ∃ f : ℕ → Aux.L0077.PosNat, Aux.L0077.SeqFan.basicNhd f ⊆ W r :=
    fun r => (hopen (W r) (hWmem r)).1 (hopen (W r) (hWmem r)).2
  choose f hf using hf_ex
  let g : ℕ → Aux.L0077.PosNat :=
    fun k => ⟨(f k k).val + 1, Nat.succ_le_succ (Nat.zero_le _)⟩
  have hg_open : IsOpen (Aux.L0077.SeqFan.basicNhd g) := fun _ => ⟨g, Set.Subset.rfl⟩
  have hg_mem : Aux.L0077.SeqFan.zero ∈ Aux.L0077.SeqFan.basicNhd g := trivial
  rcases hbase (Aux.L0077.SeqFan.basicNhd g) hg_open hg_mem with ⟨U, hU𝒰, hUsub⟩
  rw [hWrange] at hU𝒰
  rcases hU𝒰 with ⟨r, rfl⟩
  have hleaf_in : Aux.L0077.SeqFan.leaf r (f r r) ∈ Aux.L0077.SeqFan.basicNhd (f r) := by
    change (f r r).val ≤ (f r r).val
    exact le_rfl
  have hleaf_g : Aux.L0077.SeqFan.leaf r (f r r) ∈ Aux.L0077.SeqFan.basicNhd g :=
    hUsub (hf r hleaf_in)
  change (f r r).val + 1 ≤ (f r r).val at hleaf_g
  omega

/-- Ledger `L-0077`: CP-family construction from `G M n`, necessity of a countable
open neighborhood base for locally finite arbitrary-union constructions at `{p}`,
and the sequential fan `S_ω` obstruction. -/
theorem L0077 : L0077.Stmt := by
  refine ⟨?_, L0077_aux_seqFan_isM3, L0077_aux_seqFan_not_firstCountable, ?_⟩
  · intro X _ _ G hG M hM
    exact ⟨fun ℱ hℱ hℱ_sub => L0077_aux_part1 hG hM hℱ hℱ_sub,
      fun p _ 𝒦 h𝒦 happrox => L0077_aux_part2 h𝒦 happrox⟩
  · intro 𝒦 h𝒦 happrox
    exact L0077_aux_seqFan_not_firstCountable (L0077_aux_part2 h𝒦 happrox)

end Proj
