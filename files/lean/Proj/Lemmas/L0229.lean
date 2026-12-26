import Mathlib.Topology.UrysohnsLemma
import Proj.Statements.L0229

/-!
# Proof of Lemma `L-0229`

Formalizes ledger lemma `L-0229` (existence of a continuous function `f : X → [0, 1]`
in an `M₃` space with `f ⁻¹' {0} = {x}`, `f '' Oᶜ ⊆ {1}`, and
`f '' D n ⊆ [2^(-n), 1]` for all `n : ℕ`).

To keep `leanchecker` memory usage minimal on 8GB RAM systems, this module is
self-contained (imports only `Proj.Statements.L0229` and
`Mathlib.Topology.UrysohnsLemma`) and inlines the needed arguments from `L-0003`,
`L-0007`, and `L-0013` as `private` helpers.
-/

namespace Proj

/-! ### Inlined helpers from `L-0003` and `L-0007` (operator `G` in `M₃` spaces) -/

private theorem l0229_monotone_strat {X : Type} [TopologicalSpace X] (hM3 : IsM3 X) :
    ∃ S' : Set X → ℕ → Set X,
      (∀ U : Set X, IsOpen U →
        (∀ n : ℕ, IsOpen (S' U n)) ∧
        U = (⋃ n : ℕ, S' U n) ∧
        U = (⋃ n : ℕ, closure (S' U n))) ∧
      (∀ U : Set X, IsOpen U → ∀ n : ℕ, S' U n ⊆ S' U (n + 1)) := by
  obtain ⟨_, S, hS1, _⟩ := hM3
  let S' : Set X → ℕ → Set X := fun U n => ⋃ k ∈ Finset.range (n + 1), S U k
  refine ⟨S', ?_, ?_⟩
  · intro U hU
    rcases hS1 U hU with ⟨h_open, h_eq1, h_eq2⟩
    refine ⟨fun n => isOpen_biUnion fun k _ => h_open k, ?_, ?_⟩
    · apply Set.Subset.antisymm
      · calc
          U = ⋃ n : ℕ, S U n := h_eq1
          _ ⊆ ⋃ n : ℕ, S' U n :=
            Set.iUnion_mono fun n =>
              Set.subset_biUnion_of_mem (u := fun k => S U k)
                (Finset.mem_range.mpr (Nat.lt_succ_self n))
      · refine Set.iUnion_subset fun n => Set.iUnion₂_subset fun k _ => ?_
        calc
          S U k ⊆ ⋃ m : ℕ, S U m := Set.subset_iUnion (fun m => S U m) k
          _ = U := h_eq1.symm
    · apply Set.Subset.antisymm
      · calc
          U = ⋃ n : ℕ, closure (S U n) := h_eq2
          _ ⊆ ⋃ n : ℕ, closure (S' U n) :=
            Set.iUnion_mono fun n => closure_mono <|
              Set.subset_biUnion_of_mem (u := fun k => S U k)
                (Finset.mem_range.mpr (Nat.lt_succ_self n))
      · refine Set.iUnion_subset fun n => ?_
        have h_closed : IsClosed (⋃ k ∈ Finset.range (n + 1), closure (S U k)) :=
          (Finset.range (n + 1)).finite_toSet.isClosed_biUnion fun _ _ => isClosed_closure
        have h_sub_closed : S' U n ⊆ ⋃ k ∈ Finset.range (n + 1), closure (S U k) :=
          Set.iUnion₂_mono fun k _ => subset_closure
        refine (h_closed.closure_subset_iff.mpr h_sub_closed).trans ?_
        refine Set.iUnion₂_subset fun k _ => ?_
        calc
          closure (S U k) ⊆ ⋃ m : ℕ, closure (S U m) :=
            Set.subset_iUnion (fun m => closure (S U m)) k
          _ = U := h_eq2.symm
  · intro U _ n
    exact Set.biUnion_subset_biUnion_left (Finset.range_mono (Nat.le_succ (n + 1)))

private theorem l0229_G_operator {X : Type} [TopologicalSpace X] (hM3 : IsM3 X) :
    ∃ G : Set X → ℕ → Set X,
      (∀ F : Set X, IsClosed F → ∀ n : ℕ,
        IsOpen (G F n) ∧ F ⊆ G F (n + 1) ∧ G F (n + 1) ⊆ G F n) ∧
      (∀ F : Set X, IsClosed F →
        F = (⋂ n : ℕ, G F n) ∧ F = (⋂ n : ℕ, closure (G F n))) := by
  obtain ⟨S', hS'_prop, hS'_inc⟩ := l0229_monotone_strat hM3
  let G : Set X → ℕ → Set X := fun F n => (closure (S' Fᶜ n))ᶜ
  refine ⟨G, ?_, ?_⟩
  · intro F hF n
    have h_open : IsOpen (G F n) := isClosed_closure.isOpen_compl
    have h_eq2 : Fᶜ = ⋃ k : ℕ, closure (S' Fᶜ k) := (hS'_prop Fᶜ hF.isOpen_compl).2.2
    have h_sub_succ : F ⊆ G F (n + 1) := by
      have h_cl_sub : closure (S' Fᶜ (n + 1)) ⊆ Fᶜ := by
        calc
          closure (S' Fᶜ (n + 1)) ⊆ ⋃ k : ℕ, closure (S' Fᶜ k) :=
            Set.subset_iUnion (fun k => closure (S' Fᶜ k)) (n + 1)
          _ = Fᶜ := h_eq2.symm
      simpa [G, compl_compl] using Set.compl_subset_compl.mpr h_cl_sub
    have h_anti : G F (n + 1) ⊆ G F n :=
      Set.compl_subset_compl.mpr (closure_mono (hS'_inc Fᶜ hF.isOpen_compl n))
    exact ⟨h_open, h_sub_succ, h_anti⟩
  · intro F hF
    rcases hS'_prop Fᶜ hF.isOpen_compl with ⟨h_open, h_eq1, h_eq2⟩
    have h_sub_G : F ⊆ ⋂ n : ℕ, G F n := by
      refine Set.subset_iInter fun n => ?_
      have h_cl_sub : closure (S' Fᶜ n) ⊆ Fᶜ := by
        calc
          closure (S' Fᶜ n) ⊆ ⋃ k : ℕ, closure (S' Fᶜ k) :=
            Set.subset_iUnion (fun k => closure (S' Fᶜ k)) n
          _ = Fᶜ := h_eq2.symm
      simpa [G, compl_compl] using Set.compl_subset_compl.mpr h_cl_sub
    have h_G_sub_cl : (⋂ n : ℕ, G F n) ⊆ ⋂ n : ℕ, closure (G F n) :=
      Set.iInter_mono fun _ => subset_closure
    have h_cl_sub_F : (⋂ n : ℕ, closure (G F n)) ⊆ F := by
      have h_each : ∀ n : ℕ, closure (G F n) ⊆ (S' Fᶜ n)ᶜ := fun n =>
        (h_open n).isClosed_compl.closure_subset_iff.mpr
          (Set.compl_subset_compl.mpr subset_closure)
      calc
        (⋂ n : ℕ, closure (G F n)) ⊆ ⋂ n : ℕ, (S' Fᶜ n)ᶜ := Set.iInter_mono h_each
        _ = (⋃ n : ℕ, S' Fᶜ n)ᶜ := (Set.compl_iUnion (fun n => S' Fᶜ n)).symm
        _ = (Fᶜ)ᶜ := by rw [← h_eq1]
        _ = F := compl_compl F
    exact ⟨Set.Subset.antisymm h_sub_G (h_G_sub_cl.trans h_cl_sub_F),
      Set.Subset.antisymm (h_sub_G.trans h_G_sub_cl) h_cl_sub_F⟩

/-! ### Inlined helper from `L-0013` (normality of `M₃` spaces from `G`) -/

private theorem l0229_normal_of_G {X : Type} [TopologicalSpace X]
    (G : Set X → ℕ → Set X)
    (hG_prop : ∀ F : Set X, IsClosed F → ∀ n : ℕ,
      IsOpen (G F n) ∧ F ⊆ G F (n + 1) ∧ G F (n + 1) ⊆ G F n)
    (hG_inter : ∀ F : Set X, IsClosed F →
      F = (⋂ n : ℕ, G F n) ∧ F = (⋂ n : ℕ, closure (G F n))) :
    NormalSpace X := by
  refine ⟨fun A B hA hB hAB => ?_⟩
  have hG_anti : ∀ F : Set X, IsClosed F → ∀ m n : ℕ, m ≤ n → G F n ⊆ G F m :=
    fun F hF m n hmn => antitone_nat_of_succ_le (fun k => (hG_prop F hF k).2.2) hmn
  let H : Set X → Set X → Set X := fun C D => ⋃ n : ℕ, G C n \ closure (G D n)
  have hH_open : ∀ C D : Set X, IsClosed C → IsClosed D → IsOpen (H C D) := fun C D hC hD =>
    isOpen_iUnion fun n => (hG_prop C hC n).1.inter isClosed_closure.isOpen_compl
  have hH_sub : ∀ C D : Set X, IsClosed C → IsClosed D → Disjoint C D → C ⊆ H C D := by
    intro C D hC hD hCD x hxC
    have hxD : x ∉ D := Set.disjoint_left.mp hCD hxC
    have hx_inter : x ∉ ⋂ n : ℕ, closure (G D n) := by
      rw [← (hG_inter D hD).2]
      exact hxD
    simp only [Set.mem_iInter, not_forall] at hx_inter
    rcases hx_inter with ⟨n, hxn⟩
    have hxC_n : x ∈ G C n := (hG_prop C hC n).2.2 ((hG_prop C hC n).2.1 hxC)
    exact Set.mem_iUnion.mpr ⟨n, hxC_n, hxn⟩
  have hH_disj : Disjoint (H A B) (H B A) := by
    rw [Set.disjoint_left]
    intro y hy1 hy2
    rcases Set.mem_iUnion.mp hy1 with ⟨n, hyAn, hyBn⟩
    rcases Set.mem_iUnion.mp hy2 with ⟨m, hyBm, hyAm⟩
    rcases le_total n m with hnm | hmn
    · exact hyBn (subset_closure (hG_anti B hB n m hnm hyBm))
    · exact hyAm (subset_closure (hG_anti A hA m n hmn hyAn))
  exact ⟨H A B, H B A, hH_open A B hA hB, hH_open B A hB hA,
    hH_sub A B hA hB hAB, hH_sub B A hB hA hAB.symm, hH_disj⟩

/-! ### Main Theorem (`L-0229`) -/

/-- Ledger `L-0229`:
In every `M₃` space `X : Type`, given `x ∈ O` open and closed sets `D n` with
`x ∉ D n`, there exists a continuous `f : X → ℝ` into `[0, 1]` such that
`f ⁻¹' {0} = {x}`, `f '' Oᶜ ⊆ {1}`, and `∀ n : ℕ, f '' D n ⊆ [2^(-n), 1]`. -/
theorem L0229 : L0229.Stmt := by
  intro X _ hM3 x O hO hxO D hD hxD
  have : T1Space X := hM3.1
  obtain ⟨G, hG_prop, hG_inter⟩ := l0229_G_operator hM3
  have : NormalSpace X := l0229_normal_of_G G hG_prop hG_inter
  have hG_sub : ∀ F : Set X, IsClosed F → ∀ n : ℕ, F ⊆ G F n :=
    fun F hF n => (hG_prop F hF n).2.1.trans (hG_prop F hF n).2.2
  -- Shrinking open neighborhoods of `x` avoiding `D 0, ..., D k` and contained in `O ∩ G {x} k`.
  let U : ℕ → Set X := fun k => O ∩ G {x} k ∩ ⋂ j ∈ Finset.range (k + 1), (D j)ᶜ
  have hU_open : ∀ k : ℕ, IsOpen (U k) := fun k =>
    (hO.inter (hG_prop {x} isClosed_singleton k).1).inter
      (isOpen_biInter_finset fun j _ => (hD j).isOpen_compl)
  have hxU : ∀ k : ℕ, x ∈ U k := fun k =>
    ⟨⟨hxO, hG_sub {x} isClosed_singleton k rfl⟩,
      Set.mem_iInter₂.mpr fun j _ => hxD j⟩
  have hU_sep : ∀ y : X, y ≠ x → ∃ k : ℕ, y ∉ U k := by
    intro y hyx
    by_contra hall
    push Not at hall
    have hy_inter : y ∈ ⋂ k : ℕ, G {x} k :=
      Set.mem_iInter.mpr fun k => (hall k).1.2
    rw [← (hG_inter {x} isClosed_singleton).1] at hy_inter
    exact hyx hy_inter
  -- Urysohn separating functions `f_k : C(X, ℝ)` with `f_k x = 0` and `f_k = 1` outside `U k`.
  have hfk_ex : ∀ k : ℕ, ∃ fk : C(X, ℝ),
      fk x = 0 ∧ (∀ y : X, y ∉ U k → fk y = 1) ∧ ∀ y : X, fk y ∈ Set.Icc (0 : ℝ) 1 := by
    intro k
    have hdisj : Disjoint ({x} : Set X) (U k)ᶜ :=
      Set.disjoint_compl_right_iff_subset.mpr (Set.singleton_subset_iff.mpr (hxU k))
    obtain ⟨fk, h0, h1, hmem⟩ :=
      exists_continuous_zero_one_of_isClosed isClosed_singleton (hU_open k).isClosed_compl hdisj
    exact ⟨fk, h0 rfl, fun y hy => h1 hy, hmem⟩
  choose fk hfk_zero hfk_one hfk_mem using hfk_ex
  -- Dyadic weights `w k = (1 / 2) ^ (k + 1)` summing to `1`.
  let w : ℕ → ℝ := fun k => (1 / 2 : ℝ) ^ (k + 1)
  have hw_nonneg : ∀ k : ℕ, 0 ≤ w k := fun k => by positivity
  have hw_pos : ∀ k : ℕ, 0 < w k := fun k => by positivity
  have hw_hasSum : HasSum w 1 := by
    have h := hasSum_geometric_two.mul_left (1 / 2 : ℝ)
    convert h using 1
    · funext k
      simp [w, pow_succ']
    · norm_num
  have hw_summable : Summable w := hw_hasSum.summable
  let g : ℕ → X → ℝ := fun k y => w k * fk k y
  have hg_nonneg : ∀ k y, 0 ≤ g k y := fun k y =>
    mul_nonneg (hw_nonneg k) (hfk_mem k y).1
  have hg_le : ∀ k y, g k y ≤ w k := fun k y => by
    calc
      w k * fk k y ≤ w k * 1 := mul_le_mul_of_nonneg_left (hfk_mem k y).2 (hw_nonneg k)
      _ = w k := mul_one _
  have hg_norm_le : ∀ k y, ‖g k y‖ ≤ w k := fun k y => by
    rw [Real.norm_of_nonneg (hg_nonneg k y)]
    exact hg_le k y
  have hg_summable : ∀ y : X, Summable (fun k => g k y) := fun y =>
    Summable.of_nonneg_of_le (fun k => hg_nonneg k y) (fun k => hg_le k y) hw_summable
  let f : X → ℝ := fun y => ∑' k : ℕ, g k y
  have hf_cont : Continuous f :=
    continuous_tsum (fun k => continuous_const.mul (fk k).continuous) hw_summable hg_norm_le
  have hf_mem : ∀ y : X, f y ∈ Set.Icc (0 : ℝ) 1 := fun y =>
    ⟨tsum_nonneg (fun k => hg_nonneg k y),
      calc
        ∑' k : ℕ, g k y ≤ ∑' k : ℕ, w k :=
          (hg_summable y).tsum_le_tsum (fun k => hg_le k y) hw_summable
        _ = 1 := hw_hasSum.tsum_eq⟩
  have hf_preimage : f ⁻¹' {(0 : ℝ)} = {x} := by
    ext y
    simp only [Set.mem_preimage, Set.mem_singleton_iff]
    constructor
    · intro hy0
      by_contra hyx
      obtain ⟨k₀, hk₀⟩ := hU_sep y hyx
      have hg_k₀ : g k₀ y = w k₀ := by simp [g, hfk_one k₀ y hk₀]
      have hpos : 0 < f y :=
        lt_of_lt_of_le (hg_k₀ ▸ hw_pos k₀)
          ((hg_summable y).le_tsum k₀ (fun k _ => hg_nonneg k y))
      linarith
    · rintro rfl
      simp [f, g, hfk_zero]
  have hf_compl_O : f '' Oᶜ ⊆ {(1 : ℝ)} := by
    rintro _ ⟨y, hyO, rfl⟩
    have hg_eq : ∀ k : ℕ, g k y = w k := fun k => by
      have hyU : y ∉ U k := fun h => hyO h.1.1
      simp [g, hfk_one k y hyU]
    simp [f, hg_eq, hw_hasSum.tsum_eq]
  have hf_D : ∀ n : ℕ, f '' D n ⊆ Set.Icc ((2 : ℝ) ^ (-(n : ℤ))) 1 := by
    intro n
    rintro _ ⟨y, hyD, rfl⟩
    refine ⟨?_, (hf_mem y).2⟩
    have htail_eq : ∀ j : ℕ, g (j + n) y = w (j + n) := by
      intro j
      have hyU : y ∉ U (j + n) := fun h =>
        (Set.mem_iInter₂.mp h.2 n (Finset.mem_range.mpr (by omega))) hyD
      simp [g, hfk_one (j + n) y hyU]
    have htail_hasSum : HasSum (fun j : ℕ => w (j + n)) ((2 : ℝ) ^ (-(n : ℤ))) := by
      have h := hw_hasSum.mul_left ((1 / 2 : ℝ) ^ n)
      convert h using 1
      · funext j
        simp only [w]
        rw [← pow_add, show n + (j + 1) = j + n + 1 by omega]
      · simp [zpow_neg, zpow_natCast, inv_pow]
    have hsplit : (∑ k ∈ Finset.range n, g k y) + ∑' j : ℕ, g (j + n) y = f y :=
      (hg_summable y).sum_add_tsum_nat_add n
    have hsum_nonneg : 0 ≤ ∑ k ∈ Finset.range n, g k y :=
      Finset.sum_nonneg fun k _ => hg_nonneg k y
    have htail_val : ∑' j : ℕ, g (j + n) y = (2 : ℝ) ^ (-(n : ℤ)) := by
      simp_rw [htail_eq]
      exact htail_hasSum.tsum_eq
    linarith
  exact ⟨f, hf_cont, hf_mem, hf_preimage, hf_compl_O, hf_D⟩

end Proj
