import Proj.Statements.L0050
import Proj.Lemmas.L0007
import Proj.Lemmas.L0013
import Proj.Lemmas.L0024
import Proj.Lemmas.L0035
import Mathlib.Data.Nat.Pairing

/-!
# Proof of Lemma `L-0050`

Formalizes ledger lemma `L-0050`
(depends on: `Proj.L0007`, `Proj.L0013`, `Proj.L0024`, `Proj.L0035`).
-/

namespace Proj

namespace Aux.L0050

/-- In a discrete closed family, the union of all members is closed. -/
lemma isClosed_sUnion_of_isDiscreteClosedFamily {X : Type*} [TopologicalSpace X]
    {ℱ : Set (Set X)} (hℱ : Aux.L0023.IsDiscreteClosedFamily ℱ) :
    IsClosed (⋃₀ ℱ) := by
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  intro z hz
  obtain ⟨O, hO_open, hzO, hO_sub⟩ := hℱ.2 z
  by_cases hne : ∃ F ∈ ℱ, (O ∩ F).Nonempty
  · obtain ⟨F₀, hF₀, hOF₀⟩ := hne
    have hzF₀ : z ∉ F₀ := fun h => hz ⟨F₀, hF₀, h⟩
    refine ⟨O ∩ F₀ᶜ, ?_, hO_open.inter (hℱ.1 F₀ hF₀).isOpen_compl, hzO, hzF₀⟩
    intro y ⟨hyO, hyF₀⟩ ⟨F, hF, hyF⟩
    have hEq : F = F₀ := hO_sub ⟨hF, ⟨y, hyO, hyF⟩⟩ ⟨hF₀, hOF₀⟩
    exact hyF₀ (hEq ▸ hyF)
  · push Not at hne
    refine ⟨O, ?_, hO_open, hzO⟩
    intro y hyO ⟨F, hF, hyF⟩
    exact Set.eq_empty_iff_forall_notMem.mp (hne F hF) y ⟨hyO, hyF⟩

end Aux.L0050

/-- Ledger `L-0050`: Given an M₃ space `X : Type` and a closure-preserving family `ℬ`
of closed sets, there exist a σ-discrete closed cover `ℱstar` and an open expansion `V`
adapted to `ℬ`. -/
theorem L0050 : L0050.Stmt := by
  classical
  intro X _ hM3 ℬ hℬ_cl hℬ_cp
  -- Helper: any subfamily of the closed CP family `ℬ` has a closed union.
  have hℬ'_cl : ∀ ℬ' ⊆ ℬ, IsClosed (⋃₀ ℬ') := by
    intro ℬ' hℬ'
    rw [← closure_eq_iff_isClosed, hℬ_cp ℬ' hℬ', Set.sUnion_eq_biUnion]
    exact Set.iUnion₂_congr fun B hB => (hℬ_cl B (hℬ' hB)).closure_eq
  -- Step 2: σ-discrete closed network `𝒩seq` from `L-0035`.
  obtain ⟨𝒩seq, h𝒩_disc, h𝒩_net⟩ := Proj.L0035 X hM3
  -- Step 3: `U x` (open) and `K x` (closed) containing `x`.
  let U : X → Set X := fun x => (⋃₀ {B ∈ ℬ | x ∉ B})ᶜ
  let K : X → Set X := fun x => ⋂₀ {B ∈ ℬ | x ∈ B}
  have hU_open : ∀ x : X, IsOpen (U x) := fun x =>
    (hℬ'_cl {B ∈ ℬ | x ∉ B} (fun _ hB => hB.1)).isOpen_compl
  have hU_mem : ∀ x : X, x ∈ U x := by
    intro x ⟨B, ⟨_, hxB⟩, hxB'⟩
    exact hxB hxB'
  have hU_sub_imp : ∀ x y : X, y ∈ U x → ∀ B ∈ ℬ, y ∈ B → x ∈ B := by
    intro x y hyU B hB hyB
    by_contra hxB
    exact hyU ⟨B, ⟨hB, hxB⟩, hyB⟩
  have hK_closed : ∀ x : X, IsClosed (K x) := fun x =>
    isClosed_sInter fun B hB => hℬ_cl B hB.1
  have hK_mem : ∀ x : X, x ∈ K x := fun x _ hB => hB.2
  have hK_sub : ∀ x : X, ∀ B ∈ ℬ, x ∈ B → K x ⊆ B :=
    fun _ B hB hxB _ hy => hy B ⟨hB, hxB⟩
  -- Step 4: `M D` and equality of `K` on `M D`.
  let M : Set X → Set X := fun D => {x ∈ D | D ⊆ U x}
  have hK_eq : ∀ D : Set X, ∀ x ∈ M D, ∀ x' ∈ M D, K x = K x' := by
    intro D x ⟨hxD, hDUx⟩ x' ⟨hx'D, hDUx'⟩
    have hset : {B ∈ ℬ | x ∈ B} = {B ∈ ℬ | x' ∈ B} := by
      ext B
      exact ⟨fun ⟨hB, hxB⟩ => ⟨hB, hU_sub_imp x' x (hDUx' hxD) B hB hxB⟩,
             fun ⟨hB, hx'B⟩ => ⟨hB, hU_sub_imp x x' (hDUx hx'D) B hB hx'B⟩⟩
    exact congrArg Set.sInter hset
  -- Step 5: Discrete closed families `ℱ r`.
  let ℱ : ℕ → Set (Set X) := fun r =>
    {F | ∃ D ∈ 𝒩seq r, ∃ x ∈ M D, F = D ∩ K x}
  have hℱ_disc : ∀ r : ℕ, Aux.L0023.IsDiscreteClosedFamily (ℱ r) := by
    intro r
    refine ⟨?_, ?_⟩
    · rintro F ⟨D, hD, x, _, rfl⟩
      exact ((h𝒩_disc r).1 D hD).inter (hK_closed x)
    · intro z
      obtain ⟨O, hO_open, hzO, hO_sub⟩ := (h𝒩_disc r).2 z
      refine ⟨O, hO_open, hzO, ?_⟩
      rintro F₁ ⟨⟨D₁, hD₁, x₁, hx₁, rfl⟩, ⟨y₁, hy₁O, hy₁D₁, _⟩⟩
             F₂ ⟨⟨D₂, hD₂, x₂, hx₂, rfl⟩, ⟨y₂, hy₂O, hy₂D₂, _⟩⟩
      have hD_eq : D₁ = D₂ := hO_sub ⟨hD₁, y₁, hy₁O, hy₁D₁⟩ ⟨hD₂, y₂, hy₂O, hy₂D₂⟩
      subst hD_eq
      rw [hK_eq D₁ x₁ hx₁ x₂ hx₂]
  -- Step 6: `⋃ r, ⋃₀ ℱ r = Set.univ`.
  have hℱ_cover : ∀ x : X, ∃ r : ℕ, x ∈ ⋃₀ ℱ r := by
    intro x
    obtain ⟨r, D, hD, hxD, hDU⟩ := h𝒩_net x (U x) (hU_open x) (hU_mem x)
    refine ⟨r, D ∩ K x, ⟨D, hD, x, ⟨hxD, hDU⟩, rfl⟩, hxD, hK_mem x⟩
  -- Step 7: `C n` and `H n`.
  let C : ℕ → Set X := fun n => ⋃₀ ℱ n
  let H : ℕ → Set X := fun n => ⋃ k < n, C k
  have hC_closed : ∀ n : ℕ, IsClosed (C n) :=
    fun n => Aux.L0050.isClosed_sUnion_of_isDiscreteClosedFamily (hℱ_disc n)
  have hH_closed : ∀ n : ℕ, IsClosed (H n) :=
    fun n => (Set.finite_lt_nat n).isClosed_biUnion fun k _ => hC_closed k
  have hC_sub_H : ∀ k n : ℕ, k < n → C k ⊆ H n :=
    fun k n hkn x hx => Set.mem_iUnion₂.mpr ⟨k, hkn, hx⟩
  -- Step 8: `G` from `L-0007`, `sep` from `L-0013`, and recursive `W n m`.
  obtain ⟨G, hG_open_sub, _, hG_inter, _⟩ := Proj.L0007 X hM3
  obtain ⟨_, _, sep, hsep, _⟩ := Proj.L0013 X hM3
  let W : ℕ → ℕ → Set X := fun n =>
    Nat.rec Set.univ (fun m Wm => sep (H n) (Wm ∩ G (H n) (m + 1))ᶜ)
  have hW_props : ∀ n m : ℕ, IsOpen (W n m) ∧ H n ⊆ W n m := by
    intro n m
    induction m with
    | zero => exact ⟨isOpen_univ, Set.subset_univ _⟩
    | succ m ih =>
      have hG_m := hG_open_sub (H n) (hH_closed n) m
      have hG_succ := (hG_open_sub (H n) (hH_closed n) (m + 1)).1
      have hB_cl : IsClosed (W n m ∩ G (H n) (m + 1))ᶜ :=
        (ih.1.inter hG_succ).isClosed_compl
      have hdisj : Disjoint (H n) (W n m ∩ G (H n) (m + 1))ᶜ :=
        Set.disjoint_compl_right_iff_subset.mpr (Set.subset_inter ih.2 hG_m.2.1)
      have hs := hsep (H n) (W n m ∩ G (H n) (m + 1))ᶜ (hH_closed n) hB_cl hdisj
      exact ⟨hs.1, hs.2.1⟩
  have hW_cl_sub : ∀ n m : ℕ, closure (W n (m + 1)) ⊆ W n m ∩ G (H n) (m + 1) := by
    intro n m
    have hG_m := hG_open_sub (H n) (hH_closed n) m
    have hG_succ := (hG_open_sub (H n) (hH_closed n) (m + 1)).1
    have hB_cl : IsClosed (W n m ∩ G (H n) (m + 1))ᶜ :=
      ((hW_props n m).1.inter hG_succ).isClosed_compl
    have hdisj : Disjoint (H n) (W n m ∩ G (H n) (m + 1))ᶜ :=
      Set.disjoint_compl_right_iff_subset.mpr (Set.subset_inter (hW_props n m).2 hG_m.2.1)
    have hs := hsep (H n) (W n m ∩ G (H n) (m + 1))ᶜ (hH_closed n) hB_cl hdisj
    rw [compl_compl] at hs
    exact hs.2.2
  have hW_anti : ∀ n : ℕ, Antitone (W n) := fun n =>
    antitone_nat_of_succ_le fun m x hx =>
      (hW_cl_sub n m (subset_closure hx)).1
  have hW_inter : ∀ n : ℕ, H n = ⋂ m : ℕ, W n m := by
    intro n
    apply Set.Subset.antisymm
    · exact Set.subset_iInter fun m => (hW_props n m).2
    · rw [(hG_inter (H n) (hH_closed n)).1]
      intro x hx
      rw [Set.mem_iInter] at hx ⊢
      intro m
      cases m with
      | zero =>
        exact (hG_open_sub (H n) (hH_closed n) 0).2.2
          (hW_cl_sub n 0 (subset_closure (hx 1))).2
      | succ m =>
        exact (hW_cl_sub n m (subset_closure (hx (m + 1)))).2
  -- Step 9: `Wprev` and `L n m`.
  let Wprev : ℕ → ℕ → Set X := fun n m =>
    match m with
    | 0 => Set.univ
    | m + 1 => W n m
  let L : ℕ → ℕ → Set X := fun n m => closure (W n m) \ W n (m + 1)
  have hWprev_open : ∀ n m : ℕ, IsOpen (Wprev n m) := by
    intro n m; cases m with
    | zero => exact isOpen_univ
    | succ m => exact (hW_props n m).1
  have hL_closed : ∀ n m : ℕ, IsClosed (L n m) := fun n m =>
    isClosed_closure.inter (hW_props n (m + 1)).1.isClosed_compl
  have hL_sub_Hc : ∀ n m : ℕ, L n m ⊆ (H n)ᶜ := fun n m _ hx hxH =>
    hx.2 ((hW_props n (m + 1)).2 hxH)
  have hL_sub_Wprev : ∀ n m : ℕ, L n m ⊆ Wprev n m := by
    intro n m x hx
    cases m with
    | zero => trivial
    | succ m => exact (hW_cl_sub n m hx.1).1
  -- Step 10: `⋃ m, L n m = (H n)ᶜ`.
  have hL_cover : ∀ n : ℕ, ∀ x : X, x ∉ H n → ∃ m : ℕ, x ∈ L n m := by
    intro n x hx
    have hex : ∃ k : ℕ, x ∉ W n k := by
      by_contra h
      push Not at h
      exact hx ((hW_inter n).symm ▸ Set.mem_iInter.mpr h)
    have hk₀_ex : ∃ k : ℕ, x ∉ W n k := hex
    letI : DecidablePred (fun k : ℕ => x ∉ W n k) := Classical.decPred _
    let k₀ := Nat.find hk₀_ex
    have hk₀_not : x ∉ W n k₀ := Nat.find_spec hk₀_ex
    cases hk₀ : k₀ with
    | zero =>
      rw [hk₀] at hk₀_not
      exact (hk₀_not trivial).elim
    | succ m =>
      have hm_lt : m < k₀ := by omega
      have hm_mem : x ∈ W n m := by
        by_contra h
        exact Nat.find_min hk₀_ex hm_lt h
      rw [hk₀] at hk₀_not
      exact ⟨m, subset_closure hm_mem, hk₀_not⟩
  -- Step 11: `Ftilde`, `ℱstar_nm`, `ℱstar`, and `ℱseq`.
  let Ftilde : ℕ → ℕ → Set (Set X) := fun n m =>
    {S | ∃ F ∈ ℱ n, S = F ∩ L n m ∧ S.Nonempty}
  let ℱstar_nm : ℕ → ℕ → Set (Set X) := fun n m =>
    Ftilde n m \ ⋃ k < m, Ftilde n k
  let ℱstar : Set (Set X) := ⋃ n : ℕ, ⋃ m : ℕ, ℱstar_nm n m
  let ℱseq : ℕ → Set (Set X) := fun k => ℱstar_nm (Nat.unpair k).1 (Nat.unpair k).2
  have hℱstar_eq_seq : ℱstar = ⋃ k : ℕ, ℱseq k := by
    ext S
    simp only [ℱstar, ℱseq, Set.mem_iUnion]
    constructor
    · rintro ⟨n, m, hS⟩
      exact ⟨Nat.pair n m, by simpa [Nat.unpair_pair] using hS⟩
    · rintro ⟨k, hS⟩
      exact ⟨(Nat.unpair k).1, (Nat.unpair k).2, hS⟩
  have hℱstar_nm_disc : ∀ n m : ℕ, Aux.L0023.IsDiscreteClosedFamily (ℱstar_nm n m) := by
    intro n m
    refine ⟨?_, ?_⟩
    · rintro S ⟨⟨F, hF, rfl, _⟩, _⟩
      exact ((hℱ_disc n).1 F hF).inter (hL_closed n m)
    · intro z
      obtain ⟨O, hO_open, hzO, hO_sub⟩ := (hℱ_disc n).2 z
      refine ⟨O, hO_open, hzO, ?_⟩
      rintro S₁ ⟨⟨⟨F₁, hF₁, rfl, _⟩, _⟩, ⟨y₁, hy₁O, hy₁F₁, _⟩⟩
             S₂ ⟨⟨⟨F₂, hF₂, rfl, _⟩, _⟩, ⟨y₂, hy₂O, hy₂F₂, _⟩⟩
      have hF_eq : F₁ = F₂ := hO_sub ⟨hF₁, y₁, hy₁O, hy₁F₁⟩ ⟨hF₂, y₂, hy₂O, hy₂F₂⟩
      rw [hF_eq]
  have hℱstar_cover : ⋃₀ ℱstar = Set.univ := by
    ext x
    simp only [Set.mem_univ, iff_true]
    have hcov := hℱ_cover x
    let n₀ := Nat.find hcov
    have hxC : x ∈ C n₀ := Nat.find_spec hcov
    have hx_notH : x ∉ H n₀ := by
      intro hxH
      obtain ⟨k, hkn, hxCk⟩ := Set.mem_iUnion₂.mp hxH
      exact Nat.find_min hcov hkn hxCk
    obtain ⟨m, hxL⟩ := hL_cover n₀ x hx_notH
    obtain ⟨F, hF, hxF⟩ := hxC
    let S : Set X := F ∩ L n₀ m
    have hSm : ∃ k : ℕ, S ∈ Ftilde n₀ k := ⟨m, F, hF, rfl, ⟨x, hxF, hxL⟩⟩
    let k₀ := Nat.find hSm
    have hSk₀ : S ∈ Ftilde n₀ k₀ := Nat.find_spec hSm
    have hS_star : S ∈ ℱstar_nm n₀ k₀ := by
      refine ⟨hSk₀, ?_⟩
      intro hmem
      obtain ⟨k, hkk₀, hSk⟩ := Set.mem_iUnion₂.mp hmem
      exact Nat.find_min hSm hkk₀ hSk
    exact ⟨S, Set.mem_iUnion.mpr ⟨n₀, Set.mem_iUnion.mpr ⟨k₀, hS_star⟩⟩, hxF, hxL⟩
  -- Step 12: Uniqueness of `(n, m)` and existence of adapted point `x` for each `S ∈ ℱstar`.
  have huniq : ∀ n₁ m₁ n₂ m₂ : ℕ, ∀ S : Set X,
      S ∈ ℱstar_nm n₁ m₁ → S ∈ ℱstar_nm n₂ m₂ → n₁ = n₂ ∧ m₁ = m₂ := by
    intro n₁ m₁ n₂ m₂ S h₁ h₂
    have hn_eq : n₁ = n₂ := by
      by_contra hne
      rcases lt_or_gt_of_ne hne with hlt | hgt
      · obtain ⟨⟨F₁, hF₁, hSF₁, y, hyS⟩, _⟩ := h₁
        obtain ⟨⟨F₂, _, hSF₂, _⟩, _⟩ := h₂
        have hyH : y ∈ H n₂ := hC_sub_H n₁ n₂ hlt ⟨F₁, hF₁, (hSF₁ ▸ hyS).1⟩
        have hyHc : y ∈ (H n₂)ᶜ := hL_sub_Hc n₂ m₂ (hSF₂ ▸ hyS).2
        exact hyHc hyH
      · obtain ⟨⟨F₂, hF₂, hSF₂, y, hyS⟩, _⟩ := h₂
        obtain ⟨⟨F₁, _, hSF₁, _⟩, _⟩ := h₁
        have hyH : y ∈ H n₁ := hC_sub_H n₂ n₁ hgt ⟨F₂, hF₂, (hSF₂ ▸ hyS).1⟩
        have hyHc : y ∈ (H n₁)ᶜ := hL_sub_Hc n₁ m₁ (hSF₁ ▸ hyS).2
        exact hyHc hyH
    subst hn_eq
    refine ⟨rfl, ?_⟩
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · exact h₂.2 (Set.mem_iUnion₂.mpr ⟨m₁, hlt, h₁.1⟩)
    · exact h₁.2 (Set.mem_iUnion₂.mpr ⟨m₂, hgt, h₂.1⟩)
  have hx_exists : ∀ S ∈ ℱstar, ∃ x : X, S ⊆ U x ∧ S ⊆ K x := by
    intro S hS
    obtain ⟨n, hS⟩ := Set.mem_iUnion.mp hS
    obtain ⟨m, hS⟩ := Set.mem_iUnion.mp hS
    obtain ⟨⟨F, ⟨D, _, x, ⟨_, hDU⟩, rfl⟩, rfl, _⟩, _⟩ := hS
    exact ⟨x,
      fun y hy => hDU hy.1.1,
      fun y hy => hy.1.2⟩
  have hS_ne : ∀ S ∈ ℱstar, S.Nonempty := by
    intro S hS
    obtain ⟨n, hS⟩ := Set.mem_iUnion.mp hS
    obtain ⟨m, ⟨⟨_, _, _, hne⟩, _⟩⟩ := Set.mem_iUnion.mp hS
    exact hne
  -- Helper open set `UOf S` (equals `U h.choose` for `S ∈ ℱstar`).
  let UOf : Set X → Set X := fun S =>
    if h : ∃ x : X, S ⊆ U x ∧ S ⊆ K x then U h.choose else Set.univ
  have hUOf_open : ∀ S : Set X, IsOpen (UOf S) := by
    intro S; dsimp only [UOf]; split_ifs with h
    · exact hU_open h.choose
    · exact isOpen_univ
  have hUOf_sup : ∀ S ∈ ℱstar, S ⊆ UOf S := by
    intro S hS
    have h := hx_exists S hS
    simpa only [UOf, dite_eq_left h] using h.choose_spec.1
  -- Step 13: Apply `L-0024` to each `ℱstar_nm n m`.
  have hL24_nm : ∀ n m : ℕ, ∃ Vnm : ↥(ℱstar_nm n m) → Set X,
      (∀ α, IsOpen (Vnm α)) ∧
      (∀ z : X, ∃ O' : Set X, IsOpen O' ∧ z ∈ O' ∧
        {α : ↥(ℱstar_nm n m) | (O' ∩ Vnm α).Nonempty}.Subsingleton) ∧
      (∀ α, α.val ⊆ Vnm α ∧ Vnm α ⊆ UOf α.val ∩ Wprev n m ∩ (H n)ᶜ) := by
    intro n m
    apply Proj.L0024 X hM3 (↥(ℱstar_nm n m))
      (fun α => α.val) (fun α => UOf α.val ∩ Wprev n m ∩ (H n)ᶜ)
    · intro α; exact (hℱstar_nm_disc n m).1 α.val α.property
    · intro z
      obtain ⟨O, hO_open, hzO, hO_sub⟩ := (hℱstar_nm_disc n m).2 z
      refine ⟨O, hO_open, hzO, fun α₁ h₁ α₂ h₂ =>
        Subtype.ext (hO_sub ⟨α₁.property, h₁⟩ ⟨α₂.property, h₂⟩)⟩
    · intro α
      exact ((hUOf_open α.val).inter (hWprev_open n m)).inter (hH_closed n).isOpen_compl
    · intro α
      have hα_star : α.val ∈ ℱstar :=
        Set.mem_iUnion.mpr ⟨n, Set.mem_iUnion.mpr ⟨m, α.property⟩⟩
      obtain ⟨⟨_, _, hSF, _⟩, _⟩ := α.property
      refine Set.subset_inter (Set.subset_inter (hUOf_sup α.val hα_star) ?_) ?_
      · exact fun y hy => hL_sub_Wprev n m (hSF ▸ hy).2
      · exact fun y hy => hL_sub_Hc n m (hSF ▸ hy).2
  choose V_nm hVnm_open hVnm_disc hVnm_sub using hL24_nm
  let V : Set X → Set X := fun S =>
    if h : ∃ p : ℕ × ℕ, S ∈ ℱstar_nm p.1 p.2 then
      V_nm h.choose.1 h.choose.2 ⟨S, h.choose_spec⟩
    else ∅
  have hV_eq : ∀ n m : ℕ, ∀ S : Set X, ∀ hS : S ∈ ℱstar_nm n m,
      V S = V_nm n m ⟨S, hS⟩ := by
    intro n m S hS
    have hex : ∃ p : ℕ × ℕ, S ∈ ℱstar_nm p.1 p.2 := ⟨(n, m), hS⟩
    have hp_eq : hex.choose = (n, m) := by
      have ⟨h1, h2⟩ := huniq hex.choose.1 hex.choose.2 n m S hex.choose_spec hS
      exact Prod.ext h1 h2
    change (if h : ∃ p : ℕ × ℕ, S ∈ ℱstar_nm p.1 p.2 then
      V_nm h.choose.1 h.choose.2 ⟨S, h.choose_spec⟩ else ∅) = V_nm n m ⟨S, hS⟩
    rw [dite_eq_left hex]
    have hcast : ∀ (p q : ℕ × ℕ) (h : p = q)
        (hp : S ∈ ℱstar_nm p.1 p.2) (hq : S ∈ ℱstar_nm q.1 q.2),
        V_nm p.1 p.2 ⟨S, hp⟩ = V_nm q.1 q.2 ⟨S, hq⟩ := by
      rintro p _ rfl hp hq; rfl
    exact hcast hex.choose (n, m) hp_eq hex.choose_spec hS
  -- Assemble the final witness.
  refine ⟨ℱstar, V, ?_, ?_, ⟨ℱseq, hℱstar_eq_seq, ?_, ?_⟩, hℱstar_cover, ?_, ?_, ?_⟩
  -- Closedness of members of `ℱstar`.
  · intro F hF
    obtain ⟨n, hF⟩ := Set.mem_iUnion.mp hF
    obtain ⟨m, hF⟩ := Set.mem_iUnion.mp hF
    exact (hℱstar_nm_disc n m).1 F hF
  -- Openness of `V F` for `F ∈ ℱstar`.
  · intro F hF
    obtain ⟨n, hF⟩ := Set.mem_iUnion.mp hF
    obtain ⟨m, hF⟩ := Set.mem_iUnion.mp hF
    rw [hV_eq n m F hF]
    exact hVnm_open n m ⟨F, hF⟩
  -- Discreteness of `ℱseq k`.
  · intro k
    exact hℱstar_nm_disc (Nat.unpair k).1 (Nat.unpair k).2
  -- Indexed discreteness of `V '' ℱseq k`.
  · intro k z
    obtain ⟨O', hO'_open, hzO', hO'_sub⟩ := hVnm_disc (Nat.unpair k).1 (Nat.unpair k).2 z
    refine ⟨O', hO'_open, hzO', ?_⟩
    rintro F₁ ⟨hF₁, h₁⟩ F₂ ⟨hF₂, h₂⟩
    rw [hV_eq _ _ F₁ hF₁] at h₁
    rw [hV_eq _ _ F₂ hF₂] at h₂
    exact congrArg Subtype.val
      (hO'_sub (show (O' ∩ V_nm _ _ ⟨F₁, hF₁⟩).Nonempty from h₁)
               (show (O' ∩ V_nm _ _ ⟨F₂, hF₂⟩).Nonempty from h₂))
  -- `F ⊆ V F` for all `F ∈ ℱstar`.
  · intro F hF
    obtain ⟨n, hF⟩ := Set.mem_iUnion.mp hF
    obtain ⟨m, hF⟩ := Set.mem_iUnion.mp hF
    rw [hV_eq n m F hF]
    exact (hVnm_sub n m ⟨F, hF⟩).1
  -- Step 14: Point-finiteness `{F ∈ ℱstar | x ∈ V F}.Finite`.
  · intro x
    obtain ⟨n₀, hxC⟩ := hℱ_cover x
    have hM_exists : ∀ n : ℕ, ∃ M : ℕ, ∀ m : ℕ, M < m →
        ∀ F ∈ ℱstar_nm n m, x ∉ V F := by
      intro n
      by_cases hxH : x ∈ H n
      · refine ⟨0, fun m _ F hF hxV => ?_⟩
        rw [hV_eq n m F hF] at hxV
        exact ((hVnm_sub n m ⟨F, hF⟩).2 hxV).2 hxH
      · have hex : ∃ k : ℕ, x ∉ W n k :=
          Classical.byContradiction fun h =>
            hxH ((hW_inter n).symm ▸ Set.mem_iInter.mpr fun k =>
              Classical.byContradiction fun hk => h ⟨k, hk⟩)
        obtain ⟨k, hxk⟩ := hex
        refine ⟨k, fun m hkm F hF hxV => ?_⟩
        rw [hV_eq n m F hF] at hxV
        have hxWprev : x ∈ Wprev n m := ((hVnm_sub n m ⟨F, hF⟩).2 hxV).1.2
        cases m with
        | zero => omega
        | succ m' =>
          have hle : k ≤ m' := Nat.lt_succ_iff.mp hkm
          exact hxk (hW_anti n hle hxWprev)
    choose Mbound hMbound using hM_exists
    let Mmax : ℕ := (Finset.range (n₀ + 1)).sup Mbound
    let idx : Finset (ℕ × ℕ) := Finset.range (n₀ + 1) ×ˢ Finset.range (Mmax + 1)
    have hfin_each : ∀ p : ℕ × ℕ, {F ∈ ℱstar_nm p.1 p.2 | x ∈ V F}.Finite := by
      intro ⟨n, m⟩
      apply Set.Subsingleton.finite
      obtain ⟨O', _, hxO', hO'_sub⟩ := hVnm_disc n m x
      rintro F₁ ⟨hF₁, hx₁⟩ F₂ ⟨hF₂, hx₂⟩
      rw [hV_eq n m F₁ hF₁] at hx₁
      rw [hV_eq n m F₂ hF₂] at hx₂
      exact congrArg Subtype.val
        (hO'_sub ⟨x, hxO', hx₁⟩ ⟨x, hxO', hx₂⟩)
    apply (idx.finite_toSet.biUnion fun p _ => hfin_each p).subset
    rintro F ⟨hF, hxV⟩
    obtain ⟨n, hF⟩ := Set.mem_iUnion.mp hF
    obtain ⟨m, hF⟩ := Set.mem_iUnion.mp hF
    have hn_le : n ≤ n₀ := by
      by_contra hgt
      push Not at hgt
      have hxH : x ∈ H n := hC_sub_H n₀ n hgt hxC
      rw [hV_eq n m F hF] at hxV
      exact ((hVnm_sub n m ⟨F, hF⟩).2 hxV).2 hxH
    have hn_mem : n ∈ Finset.range (n₀ + 1) := Finset.mem_range.mpr (Nat.lt_succ_of_le hn_le)
    have hm_le : m ≤ Mmax := by
      by_contra hgt
      push Not at hgt
      have hlt : Mbound n < m := lt_of_le_of_lt (Finset.le_sup hn_mem) hgt
      exact hMbound n m hlt F hF hxV
    have hm_mem : m ∈ Finset.range (Mmax + 1) := Finset.mem_range.mpr (Nat.lt_succ_of_le hm_le)
    exact Set.mem_iUnion₂.mpr ⟨(n, m), Finset.mem_product.mpr ⟨hn_mem, hm_mem⟩, ⟨hF, hxV⟩⟩
  -- Step 15: Adaptation to `ℬ`.
  · intro F hF B hB
    have hhex := hx_exists F hF
    set xF := hhex.choose
    have hFU : F ⊆ U xF := hhex.choose_spec.1
    have hFK : F ⊆ K xF := hhex.choose_spec.2
    have hVU : V F ⊆ U xF := by
      obtain ⟨n, hF'⟩ := Set.mem_iUnion.mp hF
      obtain ⟨m, hF'⟩ := Set.mem_iUnion.mp hF'
      rw [hV_eq n m F hF']
      have hsub := ((hVnm_sub n m ⟨F, hF'⟩).2).trans
        (fun y hy => hy.1.1)
      simpa only [UOf, dite_eq_left hhex] using hsub
    refine ⟨?_, ?_⟩
    · rintro ⟨y, hyF, hyB⟩
      have hxB : xF ∈ B := hU_sub_imp xF y (hFU hyF) B hB hyB
      exact hFK.trans (hK_sub xF B hB hxB)
    · intro hdisj
      have hx_notB : xF ∉ B := by
        intro hxB
        obtain ⟨y, hyF⟩ := hS_ne F hF
        exact Set.eq_empty_iff_forall_notMem.mp hdisj y ⟨hyF, hK_sub xF B hB hxB (hFK hyF)⟩
      apply Set.eq_empty_iff_forall_notMem.mpr
      rintro y ⟨hyV, hyB⟩
      exact hVU hyV ⟨B, ⟨hB, hx_notB⟩, hyB⟩

end Proj
