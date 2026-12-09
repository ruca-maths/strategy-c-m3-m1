import Proj.Statements.L0035
import Proj.Lemmas.L0002
import Proj.Lemmas.L0007
import Proj.Lemmas.L0023
import Mathlib.Data.Nat.Pairing

/-!
# Proof of Lemma `L-0035` (σ-Discrete Closed Network in `M₃` Spaces)

Formalizes ledger lemma `L-0035`
(depends on: `Proj.L0002`, `Proj.L0007`, `Proj.L0023`).
-/

namespace Proj

/-- Ledger `L-0035`: Every M₃ topological space `X : Type` admits a σ-discrete
closed network `𝒩seq : ℕ → Set (Set X)`. -/
theorem L0035 : L0035.Stmt := by
  intro X _ hM3
  obtain ⟨hT1, hReg⟩ := Proj.L0002 X hM3
  have : T1Space X := hT1
  have : RegularSpace X := hReg
  obtain ⟨G, hG1, _, _, hG4⟩ := Proj.L0007 X hM3
  let g : ℕ → X → Set X := fun n x => G {x} n
  have hg_open : ∀ n : ℕ, ∀ x : X, IsOpen (g n x) :=
    fun n x => (hG1 {x} isClosed_singleton n).1
  have hg_mem : ∀ n : ℕ, ∀ x : X, x ∈ g n x := fun n x =>
    (hG1 {x} isClosed_singleton n).2.2 ((hG1 {x} isClosed_singleton n).2.1 rfl)
  have hg_anti : ∀ x : X, ∀ {m n : ℕ}, n ≤ m → g m x ⊆ g n x := by
    intro x m n hnm
    induction hnm with
    | refl => exact Set.Subset.rfl
    | @step k _ ih => exact (hG1 {x} isClosed_singleton k).2.2.trans ih
  have hC : ∀ (p : X) (y x : ℕ → X),
      (∀ n : ℕ, p ∈ g n (y n) ∧ y n ∈ g n (x n)) →
      Filter.Tendsto x Filter.atTop (nhds p) := by
    intro p y x hyx
    rw [tendsto_nhds]
    intro W hW_open hpW
    rw [Filter.mem_atTop_sets]
    let F : Set X := Wᶜ
    have hF_closed : IsClosed F := hW_open.isClosed_compl
    have hpF : p ∉ F := fun h => h hpW
    obtain ⟨N, hN⟩ := hG4 F hF_closed p hpF
    let H : Set X := closure (⋃ z ∈ F, G {z} N)
    have hH_closed : IsClosed H := isClosed_closure
    obtain ⟨M, hM⟩ := hG4 H hH_closed p hN
    refine ⟨max N M, fun n hn => ?_⟩
    by_contra hxnW
    have hxnF : x n ∈ F := hxnW
    have hyn_mem : y n ∈ g N (x n) :=
      hg_anti (x n) (le_trans (le_max_left N M) hn) (hyx n).2
    have hynH : y n ∈ H :=
      subset_closure (Set.mem_biUnion hxnF hyn_mem)
    have hp_mem : p ∈ g M (y n) :=
      hg_anti (y n) (le_trans (le_max_right N M) hn) (hyx n).1
    exact hM (subset_closure (Set.mem_biUnion hynH hp_mem))
  have hB : ∀ (p : X) (x : ℕ → X),
      (∀ n : ℕ, p ∈ g n (x n)) →
      Filter.Tendsto x Filter.atTop (nhds p) := by
    intro p x hpx
    exact hC p x x (fun n => ⟨hpx n, hg_mem n (x n)⟩)
  let 𝒲 : ℕ → Set (Set X) := fun m => Set.range (g m)
  have hL23 : ∀ m : ℕ, ∃ ℱseq : ℕ → Set (Set X),
      (∀ k : ℕ, Aux.L0023.IsDiscreteClosedFamily (ℱseq k)) ∧
      (⋃ k : ℕ, ⋃₀ ℱseq k) = Set.univ ∧
      (∀ k : ℕ, ∀ F ∈ ℱseq k, ∃ W ∈ 𝒲 m, F ⊆ W) := by
    intro m
    refine Proj.L0023 X hM3 (𝒲 m) ?_ ?_
    · rintro W ⟨y, rfl⟩
      exact hg_open m y
    · exact Set.eq_univ_iff_forall.mpr fun x => ⟨g m x, ⟨x, rfl⟩, hg_mem m x⟩
  choose ℱseq hℱ_disc hℱ_cover hℱ_ref using hL23
  have h_rep : ∀ (m k : ℕ) (F : Set X), F ∈ ℱseq m k → ∃ y : X, F ⊆ g m y := by
    intro m k F hF
    obtain ⟨W, ⟨y, rfl⟩, hFW⟩ := hℱ_ref m k F hF
    exact ⟨y, hFW⟩
  let D_of : ∀ (n m k : ℕ) (F : Set X), F ∈ ℱseq m k → Set X :=
    fun n m k F hF => closure (F ∩ {x : X | Classical.choose (h_rep m k F hF) ∈ g n x})
  let 𝒩tilde : ℕ → ℕ → ℕ → Set (Set X) :=
    fun n m k => {D | ∃ (F : Set X) (hF : F ∈ ℱseq m k), D = D_of n m k F hF ∧ D.Nonempty}
  let 𝒩seq : ℕ → Set (Set X) := fun r =>
    let p1 := Nat.unpair r
    let p2 := Nat.unpair p1.1
    𝒩tilde p2.1 p2.2 p1.2
  refine ⟨𝒩seq, ?_, ?_⟩
  · intro r
    dsimp only [𝒩seq]
    set p1 := Nat.unpair r
    set p2 := Nat.unpair p1.1
    refine ⟨?_, ?_⟩
    · rintro D ⟨F, hF, rfl, _⟩
      exact isClosed_closure
    · intro z
      obtain ⟨O, hO_open, hzO, hO_sub⟩ := (hℱ_disc p2.2 p1.2).2 z
      refine ⟨O, hO_open, hzO, ?_⟩
      rintro D₁ ⟨⟨F₁, hF₁, rfl, _⟩, ⟨w₁, hw₁O, hw₁D⟩⟩
        D₂ ⟨⟨F₂, hF₂, rfl, _⟩, ⟨w₂, hw₂O, hw₂D⟩⟩
      have hD₁_sub : D_of p2.1 p2.2 p1.2 F₁ hF₁ ⊆ F₁ :=
        closure_minimal Set.inter_subset_left ((hℱ_disc p2.2 p1.2).1 F₁ hF₁)
      have hD₂_sub : D_of p2.1 p2.2 p1.2 F₂ hF₂ ⊆ F₂ :=
        closure_minimal Set.inter_subset_left ((hℱ_disc p2.2 p1.2).1 F₂ hF₂)
      have hF_eq : F₁ = F₂ :=
        hO_sub ⟨hF₁, ⟨w₁, hw₁O, hD₁_sub hw₁D⟩⟩ ⟨hF₂, ⟨w₂, hw₂O, hD₂_sub hw₂D⟩⟩
      subst hF_eq
      rfl
  · intro p U hU_open hpU
    have hdisj : Disjoint (nhdsSet Uᶜ) (nhds p) :=
      hReg.regular hU_open.isClosed_compl (fun h => h hpU)
    obtain ⟨s, hs, t, ht, hst⟩ := Filter.disjoint_iff.mp hdisj
    obtain ⟨V, hVt, hV_open, hpV⟩ := mem_nhds_iff.mp ht
    have hUc_int : Uᶜ ⊆ interior s := subset_interior_iff_mem_nhdsSet.mpr hs
    have hclV_sub_U : closure V ⊆ U := by
      have hV_sub_compl : V ⊆ (interior s)ᶜ := fun x hxV hxs =>
        Set.disjoint_left.mp hst (interior_subset hxs) (hVt hxV)
      have hclV_sub_compl : closure V ⊆ (interior s)ᶜ :=
        closure_minimal hV_sub_compl isOpen_interior.isClosed_compl
      intro x hxclV
      by_contra hxU
      exact hclV_sub_compl hxclV (hUc_int hxU)
    have h_cover_p : ∀ m : ℕ, ∃ k : ℕ, ∃ F ∈ ℱseq m k, p ∈ F := by
      intro m
      have hp_univ : p ∈ ⋃ k : ℕ, ⋃₀ ℱseq m k := (hℱ_cover m).symm ▸ Set.mem_univ p
      obtain ⟨k, hk⟩ := Set.mem_iUnion.mp hp_univ
      obtain ⟨F, hF, hpF⟩ := Set.mem_sUnion.mp hk
      exact ⟨k, F, hF, hpF⟩
    choose k_seq F_seq hF_mem hpF_seq using h_cover_p
    let y_seq : ℕ → X := fun m => Classical.choose (h_rep m (k_seq m) (F_seq m) (hF_mem m))
    have hpy_seq : ∀ m : ℕ, p ∈ g m (y_seq m) := fun m =>
      Classical.choose_spec (h_rep m (k_seq m) (F_seq m) (hF_mem m)) (hpF_seq m)
    have hy_tendsto : Filter.Tendsto y_seq Filter.atTop (nhds p) := hB p y_seq hpy_seq
    have hm_exists : ∀ n : ℕ, ∃ m : ℕ, n ≤ m ∧ y_seq m ∈ g n p := by
      intro n
      have h_ev : ∀ᶠ m in Filter.atTop, y_seq m ∈ g n p :=
        (tendsto_nhds.mp hy_tendsto) (g n p) (hg_open n p) (hg_mem n p)
      obtain ⟨N, hN⟩ := Filter.eventually_atTop.mp h_ev
      exact ⟨max n N, le_max_left n N, hN (max n N) (le_max_right n N)⟩
    choose m_seq hm_ge hym_mem using hm_exists
    let D_seq : ℕ → Set X :=
      fun n => D_of n (m_seq n) (k_seq (m_seq n)) (F_seq (m_seq n)) (hF_mem (m_seq n))
    have hpD : ∀ n : ℕ, p ∈ D_seq n := fun n =>
      subset_closure ⟨hpF_seq (m_seq n), hym_mem n⟩
    have hD_mem_tilde : ∀ n : ℕ, D_seq n ∈ 𝒩tilde n (m_seq n) (k_seq (m_seq n)) := fun n =>
      ⟨F_seq (m_seq n), hF_mem (m_seq n), rfl, ⟨p, hpD n⟩⟩
    have h_exists_sub : ∃ n : ℕ, D_seq n ⊆ U := by
      by_contra h_all
      push Not at h_all
      have hx_exists : ∀ n : ℕ, ∃ x : X,
          x ∈ F_seq (m_seq n) ∧ y_seq (m_seq n) ∈ g n x ∧ x ∉ V := by
        intro n
        by_contra h_none
        push Not at h_none
        have h_sub_V : F_seq (m_seq n) ∩ {x : X | y_seq (m_seq n) ∈ g n x} ⊆ V :=
          fun x ⟨hx1, hx2⟩ => h_none x hx1 hx2
        exact h_all n ((closure_mono h_sub_V).trans hclV_sub_U)
      choose x_seq hxF hxy hxV using hx_exists
      have hx_tendsto : Filter.Tendsto x_seq Filter.atTop (nhds p) := by
        refine hC p (fun n => y_seq (m_seq n)) x_seq (fun n => ⟨?_, hxy n⟩)
        exact hg_anti (y_seq (m_seq n)) (hm_ge n) (hpy_seq (m_seq n))
      have h_ev : ∀ᶠ n in Filter.atTop, x_seq n ∈ V :=
        (tendsto_nhds.mp hx_tendsto) V hV_open hpV
      obtain ⟨N, hN⟩ := Filter.eventually_atTop.mp h_ev
      exact hxV N (hN N le_rfl)
    obtain ⟨n, hnU⟩ := h_exists_sub
    refine ⟨Nat.pair (Nat.pair n (m_seq n)) (k_seq (m_seq n)), D_seq n, ?_, hpD n, hnU⟩
    dsimp only [𝒩seq]
    rw [Nat.unpair_pair, Nat.unpair_pair]
    exact hD_mem_tilde n

end Proj
