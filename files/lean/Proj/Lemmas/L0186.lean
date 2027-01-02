import Proj.Statements.L0186
import Proj.Statements.L0023
import Mathlib.SetTheory.Cardinal.Order
import Mathlib.Data.Nat.Pairing

/-!
# Proof of Lemma `L-0186` (Relatively Dense σ-Closed-Discrete Subsets)

Ledger dependencies: `L-0002` (`M₃ → T₃`), `L-0035` (σ-discrete closed network)
and `L-0050` (σ-discrete closed cover adapted to a closure-preserving closed family).

This file does not import other `Proj.Lemmas` modules. The proofs of `L-0002`, `L-0003`,
`L-0007`, `L-0023`, `L-0035` are copied as private theorems. From `L-0050` only the
cover `{D ∩ K x}` (before the disjointification) is needed; it is built inline.
-/

namespace Proj

/-- Copy of the proof of ledger `L-0002`. -/
private theorem L0186.aux_L0002 :
  ∀ (X : Type) [TopologicalSpace X], IsM3 X → T1Space X ∧ RegularSpace X := by
  intro X _ ⟨hT1, S, hS_open, _⟩
  refine ⟨hT1, ⟨fun {F x} hF hx => ?_⟩⟩
  let W : Set X := Fᶜ
  have hW_open : IsOpen W := hF.isOpen_compl
  have hxW : x ∈ W := hx
  obtain ⟨hS_isOpen, hS_union, hS_closure⟩ := hS_open W hW_open
  have hx_union : x ∈ ⋃ n : ℕ, S W n := hS_union ▸ hxW
  obtain ⟨n, hxn⟩ := Set.mem_iUnion.mp hx_union
  let U : Set X := S W n
  have hU_open : IsOpen U := hS_isOpen n
  have hU_closure : closure U ⊆ W := by
    rw [hS_closure]
    exact Set.subset_iUnion (fun k => closure (S W k)) n
  let V : Set X := (closure U)ᶜ
  have hV_open : IsOpen V := isClosed_closure.isOpen_compl
  have hFV : F ⊆ V := fun _ hyF hyc => (hU_closure hyc) hyF
  have hUV_disj : Disjoint V U :=
    Set.disjoint_left.mpr fun _ hyV hyU => hyV (subset_closure hyU)
  exact Filter.disjoint_of_disjoint_of_mem hUV_disj
    (hV_open.mem_nhdsSet.mpr hFV) (hU_open.mem_nhds hxn)

/-- Copy of the proof of ledger `L-0003`. -/
private theorem L0186.aux_L0003 :
  ∀ (X : Type) [TopologicalSpace X], IsM3 X →
    ∃ S' : Set X → ℕ → Set X,
      (∀ U : Set X, IsOpen U →
        (∀ n : ℕ, IsOpen (S' U n)) ∧
        U = (⋃ n : ℕ, S' U n) ∧
        U = (⋃ n : ℕ, closure (S' U n))) ∧
      (∀ U V : Set X, IsOpen U → IsOpen V → U ⊆ V → ∀ n : ℕ, S' U n ⊆ S' V n) ∧
      (∀ U : Set X, IsOpen U → ∀ n : ℕ, S' U n ⊆ S' U (n + 1)) := by
  intro X _ ⟨_, S, hS1, hS2⟩
  let S' : Set X → ℕ → Set X := fun U n => ⋃ k ∈ Finset.range (n + 1), S U k
  refine ⟨S', ?_, ?_, ?_⟩
  · intro U hU
    rcases hS1 U hU with ⟨h_open, h_eq1, h_eq2⟩
    refine ⟨?_, ?_, ?_⟩
    · intro n
      exact isOpen_biUnion fun k _ => h_open k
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
  · intro U V hU hV hUV n
    exact Set.iUnion₂_mono fun k _ => hS2 U V hU hV hUV k
  · intro U _ n
    exact Set.biUnion_subset_biUnion_left (Finset.range_mono (Nat.le_succ (n + 1)))

/-- Copy of the proof of ledger `L-0007`. -/
private theorem L0186.aux_L0007 :
  ∀ (X : Type) [TopologicalSpace X], IsM3 X →
    ∃ G : Set X → ℕ → Set X,
      (∀ F : Set X, IsClosed F → ∀ n : ℕ,
        IsOpen (G F n) ∧ F ⊆ G F (n + 1) ∧ G F (n + 1) ⊆ G F n) ∧
      (∀ F₁ F₂ : Set X, IsClosed F₁ → IsClosed F₂ → F₁ ⊆ F₂ →
        ∀ n : ℕ, G F₁ n ⊆ G F₂ n) ∧
      (∀ F : Set X, IsClosed F →
        F = (⋂ n : ℕ, G F n) ∧
        F = (⋂ n : ℕ, closure (G F n))) ∧
      (∀ F : Set X, IsClosed F → ∀ x : X, x ∉ F →
        ∃ n : ℕ, x ∉ closure (⋃ y ∈ F, G {y} n)) := by
  intro X _ hM3
  have hT1 : T1Space X := hM3.1
  rcases L0186.aux_L0003 X hM3 with ⟨S', hS'_prop, hS'_mono, hS'_inc⟩
  let G : Set X → ℕ → Set X := fun F n => (closure (S' Fᶜ n))ᶜ
  refine ⟨G, ?_, ?_, ?_, ?_⟩
  · intro F hF n
    have h_open : IsOpen (G F n) := isClosed_closure.isOpen_compl
    have h_eq2 : Fᶜ = ⋃ k : ℕ, closure (S' Fᶜ k) :=
      (hS'_prop Fᶜ hF.isOpen_compl).2.2
    have h_sub_succ : F ⊆ G F (n + 1) := by
      have h_cl_sub : closure (S' Fᶜ (n + 1)) ⊆ Fᶜ := by
        calc
          closure (S' Fᶜ (n + 1)) ⊆ ⋃ k : ℕ, closure (S' Fᶜ k) :=
            Set.subset_iUnion (fun k => closure (S' Fᶜ k)) (n + 1)
          _ = Fᶜ := h_eq2.symm
      simpa [G, compl_compl] using Set.compl_subset_compl.mpr h_cl_sub
    have h_anti : G F (n + 1) ⊆ G F n := by
      apply Set.compl_subset_compl.mpr
      exact closure_mono (hS'_inc Fᶜ hF.isOpen_compl n)
    exact ⟨h_open, h_sub_succ, h_anti⟩
  · intro F₁ F₂ hF₁ hF₂ h12 n
    apply Set.compl_subset_compl.mpr
    apply closure_mono
    exact hS'_mono F₂ᶜ F₁ᶜ hF₂.isOpen_compl hF₁.isOpen_compl (Set.compl_subset_compl.mpr h12) n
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
  · intro F hF x hx
    rcases hS'_prop Fᶜ hF.isOpen_compl with ⟨h_open, h_eq1, _⟩
    have hx_compl : x ∈ ⋃ n : ℕ, S' Fᶜ n := by
      rw [← h_eq1]
      exact hx
    rcases Set.mem_iUnion.mp hx_compl with ⟨n, hxS⟩
    refine ⟨n, fun hx_cl => ?_⟩
    rcases mem_closure_iff.mp hx_cl (S' Fᶜ n) (h_open n) hxS with ⟨z, hzS, hzU⟩
    rcases Set.mem_iUnion₂.mp hzU with ⟨y, hyF, hzG⟩
    have h_sub_compl : Fᶜ ⊆ ({y} : Set X)ᶜ :=
      Set.compl_subset_compl.mpr (Set.singleton_subset_iff.mpr hyF)
    have hz_S_y : z ∈ S' {y}ᶜ n :=
      hS'_mono Fᶜ {y}ᶜ hF.isOpen_compl isClosed_singleton.isOpen_compl h_sub_compl n hzS
    exact hzG (subset_closure hz_S_y)

/-- Copy of the proof of ledger `L-0023`. -/
private theorem L0186.aux_L0023 :
  ∀ (X : Type) [TopologicalSpace X], IsM3 X →
    ∀ 𝒲 : Set (Set X), (∀ W ∈ 𝒲, IsOpen W) → ⋃₀ 𝒲 = Set.univ →
      ∃ ℱseq : ℕ → Set (Set X),
        (∀ n : ℕ, Aux.L0023.IsDiscreteClosedFamily (ℱseq n)) ∧
        (⋃ n : ℕ, ⋃₀ ℱseq n) = Set.univ ∧
        (∀ n : ℕ, ∀ F ∈ ℱseq n, ∃ W ∈ 𝒲, F ⊆ W) := by
  intro X _ hM3 𝒲 hW_open hW_cover
  obtain ⟨S', hS_props, hS_mono, _⟩ := L0186.aux_L0003 X hM3
  have hwf : WellFounded (WellOrderingRel : Set X → Set X → Prop) :=
    (inferInstance : IsWellOrder (Set X) WellOrderingRel).wf
  have htrich : ∀ a b : Set X, WellOrderingRel a b ∨ a = b ∨ WellOrderingRel b a := by
    intro a b
    by_cases h1 : WellOrderingRel a b
    · exact Or.inl h1
    · by_cases h2 : WellOrderingRel b a
      · exact Or.inr (Or.inr h2)
      · exact Or.inr (Or.inl
          ((inferInstance : IsWellOrder (Set X) WellOrderingRel).trichotomous a b h1 h2))
  let F : Set X → ℕ → Set X :=
    fun W n => closure (S' W n) \ (⋃ (V ∈ 𝒲) (_ : WellOrderingRel V W), V)
  let ℱseq : ℕ → Set (Set X) := fun n => {A | ∃ W ∈ 𝒲, A = F W n}
  refine ⟨ℱseq, ?_, ?_, ?_⟩
  · intro n
    refine ⟨?_, ?_⟩
    · rintro A ⟨W, _, rfl⟩
      refine isClosed_closure.sdiff ?_
      refine isOpen_biUnion fun V hV => ?_
      exact isOpen_iUnion fun _ => hW_open V hV
    · intro z
      have h_ne : {W ∈ 𝒲 | z ∈ W}.Nonempty := by
        have hz : z ∈ ⋃₀ 𝒲 := hW_cover ▸ Set.mem_univ z
        rcases hz with ⟨W, hW, hzW⟩
        exact ⟨W, hW, hzW⟩
      let W₀ := hwf.min {W ∈ 𝒲 | z ∈ W} h_ne
      have hW₀_mem : W₀ ∈ {W ∈ 𝒲 | z ∈ W} := hwf.min_mem {W ∈ 𝒲 | z ∈ W} h_ne
      have hW₀ : W₀ ∈ 𝒲 := hW₀_mem.1
      have hzW₀ : z ∈ W₀ := hW₀_mem.2
      let C : Set X := closure (⋃ (V ∈ 𝒲) (_ : WellOrderingRel V W₀), S' V n)
      let O : Set X := W₀ \ C
      refine ⟨O, (hW_open W₀ hW₀).sdiff isClosed_closure, ⟨hzW₀, ?_⟩, ?_⟩
      · let U_lt : Set X := ⋃ (V ∈ 𝒲) (_ : WellOrderingRel V W₀), V
        have hU_lt_open : IsOpen U_lt :=
          isOpen_biUnion fun V hV => isOpen_iUnion fun _ => hW_open V hV
        have h_sub_S : (⋃ (V ∈ 𝒲) (_ : WellOrderingRel V W₀), S' V n) ⊆ S' U_lt n := by
          refine Set.iUnion₂_subset fun V hV => Set.iUnion_subset fun hVW => ?_
          refine hS_mono V U_lt (hW_open V hV) hU_lt_open ?_ n
          intro x hx
          exact Set.mem_iUnion.mpr ⟨V, Set.mem_iUnion.mpr ⟨hV, Set.mem_iUnion.mpr ⟨hVW, hx⟩⟩⟩
        have hC_sub : C ⊆ U_lt := by
          have h_cl : closure (S' U_lt n) ⊆ U_lt := by
            have h_eq := (hS_props U_lt hU_lt_open).2.2
            conv_rhs => rw [h_eq]
            exact Set.subset_iUnion (fun m => closure (S' U_lt m)) n
          exact (closure_mono h_sub_S).trans h_cl
        intro hzC
        have hzU : z ∈ U_lt := hC_sub hzC
        simp only [U_lt, Set.mem_iUnion, exists_prop] at hzU
        rcases hzU with ⟨V, hV, hVW₀, hzV⟩
        exact hwf.not_lt_min {W ∈ 𝒲 | z ∈ W} ⟨hV, hzV⟩ hVW₀
      · intro A hA B hB
        rcases hA with ⟨⟨W₁, hW₁, rfl⟩, hOA⟩
        rcases hB with ⟨⟨W₂, hW₂, rfl⟩, hOB⟩
        have h_eq_W₀ : ∀ W ∈ 𝒲, (O ∩ F W n).Nonempty → W = W₀ := by
          intro W hW ⟨y, hyO, hyF⟩
          rcases htrich W W₀ with h_lt | rfl | h_gt
          · exfalso
            have h_sub : S' W n ⊆ ⋃ (V ∈ 𝒲) (_ : WellOrderingRel V W₀), S' V n :=
              (Set.subset_iUnion (fun (_ : WellOrderingRel W W₀) => S' W n) h_lt).trans
                (Set.subset_biUnion_of_mem
                  (u := fun V => ⋃ (_ : WellOrderingRel V W₀), S' V n) hW)
            have hF_sub_C : F W n ⊆ C :=
              Set.sdiff_subset.trans (closure_mono h_sub)
            exact hyO.2 (hF_sub_C hyF)
          · rfl
          · exfalso
            have hy_not : y ∉ ⋃ (V ∈ 𝒲) (_ : WellOrderingRel V W), V := hyF.2
            apply hy_not
            simp only [Set.mem_iUnion, exists_prop]
            exact ⟨W₀, hW₀, h_gt, hyO.1⟩
        rw [h_eq_W₀ W₁ hW₁ hOA, h_eq_W₀ W₂ hW₂ hOB]
  · refine Set.eq_univ_iff_forall.mpr fun x => ?_
    have h_ne : {W ∈ 𝒲 | x ∈ W}.Nonempty := by
      have hx : x ∈ ⋃₀ 𝒲 := hW_cover ▸ Set.mem_univ x
      rcases hx with ⟨W, hW, hxW⟩
      exact ⟨W, hW, hxW⟩
    let W₀ := hwf.min {W ∈ 𝒲 | x ∈ W} h_ne
    have hW₀_mem : W₀ ∈ {W ∈ 𝒲 | x ∈ W} := hwf.min_mem {W ∈ 𝒲 | x ∈ W} h_ne
    have hW₀ : W₀ ∈ 𝒲 := hW₀_mem.1
    have hxW₀ : x ∈ W₀ := hW₀_mem.2
    have hx_eq : W₀ = ⋃ n : ℕ, S' W₀ n := (hS_props W₀ (hW_open W₀ hW₀)).2.1
    rw [hx_eq, Set.mem_iUnion] at hxW₀
    rcases hxW₀ with ⟨n, hxn⟩
    refine Set.mem_iUnion.mpr
      ⟨n, Set.mem_sUnion.mpr ⟨F W₀ n, ⟨W₀, hW₀, rfl⟩, subset_closure hxn, ?_⟩⟩
    simp only [Set.mem_iUnion, exists_prop]
    rintro ⟨V, hV, hVW₀, hxV⟩
    exact hwf.not_lt_min {W ∈ 𝒲 | x ∈ W} ⟨hV, hxV⟩ hVW₀
  · rintro n A ⟨W, hW, rfl⟩
    refine ⟨W, hW, Set.sdiff_subset.trans ?_⟩
    have h_eq := (hS_props W (hW_open W hW)).2.2
    conv_rhs => rw [h_eq]
    exact Set.subset_iUnion (fun m => closure (S' W m)) n

/-- Copy of the proof of ledger `L-0035`. -/
private theorem L0186.aux_L0035 :
  ∀ (X : Type) [TopologicalSpace X], IsM3 X →
    ∃ 𝒩seq : ℕ → Set (Set X),
      (∀ r : ℕ, Aux.L0023.IsDiscreteClosedFamily (𝒩seq r)) ∧
      (∀ p : X, ∀ U : Set X, IsOpen U → p ∈ U →
        ∃ r : ℕ, ∃ D ∈ 𝒩seq r, p ∈ D ∧ D ⊆ U) := by
  intro X _ hM3
  obtain ⟨hT1, hReg⟩ := L0186.aux_L0002 X hM3
  have : T1Space X := hT1
  have : RegularSpace X := hReg
  obtain ⟨G, hG1, _, _, hG4⟩ := L0186.aux_L0007 X hM3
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
    refine L0186.aux_L0023 X hM3 (𝒲 m) ?_ ?_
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

/-- A set every point of the space has a neighbourhood meeting at most one point of
is closed and discrete (in a T₁ space). -/
private lemma L0186.aux_closedDiscrete {X : Type*} [TopologicalSpace X] [T1Space X]
    (D : Set X) (h : ∀ z : X, ∃ O : Set X, IsOpen O ∧ z ∈ O ∧ (O ∩ D).Subsingleton) :
    IsClosed D ∧ DiscreteTopology D := by
  refine ⟨?_, ?_⟩
  · rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
    intro z hz
    obtain ⟨O, hO, hzO, hsub⟩ := h z
    by_cases hne : (O ∩ D).Nonempty
    · obtain ⟨p, hp⟩ := hne
      refine ⟨O \ {p}, ?_, hO.sdiff isClosed_singleton, hzO, ?_⟩
      · intro y hy hyD
        exact hy.2 (hsub ⟨hy.1, hyD⟩ hp)
      · intro hzp
        exact hz (Set.mem_singleton_iff.mp hzp ▸ hp.2)
    · exact ⟨O, fun y hy hyD => hne ⟨y, hy, hyD⟩, hO, hzO⟩
  · rw [discreteTopology_subtype_iff']
    intro y hy
    obtain ⟨O, hO, hyO, hsub⟩ := h y
    refine ⟨O, hO, Set.Subset.antisymm ?_ ?_⟩
    · intro w hw
      exact hsub hw ⟨hyO, hy⟩
    · rintro w rfl
      exact ⟨hyO, hy⟩

/-- Ledger `L-0186`. Depends on `L-0002`, `L-0035`, `L-0050`. -/
theorem L0186 : L0186.Stmt := by
  classical
  intro X _ hM3 ℬ hℬ_cl hℬ_cp S
  obtain ⟨hT1, _⟩ := L0186.aux_L0002 X hM3
  have : T1Space X := hT1
  obtain ⟨𝒩, h𝒩_disc, h𝒩_net⟩ := L0186.aux_L0035 X hM3
  -- The cover adapted to `ℬ` (from the proof of `L-0050`).
  let U : X → Set X := fun x => (⋃₀ {B ∈ ℬ | x ∉ B})ᶜ
  let K : X → Set X := fun x => ⋂₀ {B ∈ ℬ | x ∈ B}
  have hU_open : ∀ x : X, IsOpen (U x) := by
    intro x
    have hsub : {B ∈ ℬ | x ∉ B} ⊆ ℬ := fun _ hB => hB.1
    have : IsClosed (⋃₀ {B ∈ ℬ | x ∉ B}) := by
      rw [← closure_eq_iff_isClosed, hℬ_cp _ hsub, Set.sUnion_eq_biUnion]
      exact Set.iUnion₂_congr fun B hB => (hℬ_cl B (hsub hB)).closure_eq
    exact this.isOpen_compl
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
  let M : Set X → Set X := fun D => {x ∈ D | D ⊆ U x}
  have hK_eq : ∀ D : Set X, ∀ x ∈ M D, ∀ x' ∈ M D, K x = K x' := by
    intro D x ⟨hxD, hDUx⟩ x' ⟨hx'D, hDUx'⟩
    have hset : {B ∈ ℬ | x ∈ B} = {B ∈ ℬ | x' ∈ B} := by
      ext B
      exact ⟨fun ⟨hB, hxB⟩ => ⟨hB, hU_sub_imp x' x (hDUx' hxD) B hB hxB⟩,
             fun ⟨hB, hx'B⟩ => ⟨hB, hU_sub_imp x x' (hDUx hx'D) B hB hx'B⟩⟩
    exact congrArg Set.sInter hset
  let ℱ : ℕ → Set (Set X) := fun r => {F | ∃ D ∈ 𝒩 r, ∃ x ∈ M D, F = D ∩ K x}
  have hℱ_adapt : ∀ r : ℕ, ∀ F ∈ ℱ r, ∀ B ∈ ℬ, (F ∩ B).Nonempty → F ⊆ B := by
    rintro r F ⟨D, _, x, ⟨_, hDU⟩, rfl⟩ B hB ⟨y, hyF, hyB⟩ w hw
    have hxB : x ∈ B := hU_sub_imp x y (hDU hyF.1) B hB hyB
    exact hw.2 B ⟨hB, hxB⟩
  have hℱ_disc : ∀ r : ℕ, ∀ z : X, ∃ O : Set X, IsOpen O ∧ z ∈ O ∧
      Set.Subsingleton {F ∈ ℱ r | (O ∩ F).Nonempty} := by
    intro r z
    obtain ⟨O, hO_open, hzO, hO_sub⟩ := (h𝒩_disc r).2 z
    refine ⟨O, hO_open, hzO, ?_⟩
    rintro F₁ ⟨⟨D₁, hD₁, x₁, hx₁, rfl⟩, ⟨y₁, hy₁O, hy₁D₁, _⟩⟩
           F₂ ⟨⟨D₂, hD₂, x₂, hx₂, rfl⟩, ⟨y₂, hy₂O, hy₂D₂, _⟩⟩
    have hD_eq : D₁ = D₂ := hO_sub ⟨hD₁, y₁, hy₁O, hy₁D₁⟩ ⟨hD₂, y₂, hy₂O, hy₂D₂⟩
    subst hD_eq
    rw [hK_eq D₁ x₁ hx₁ x₂ hx₂]
  have hℱ_cover : ∀ x : X, ∃ r : ℕ, ∃ F ∈ ℱ r, x ∈ F := by
    intro x
    obtain ⟨r, D, hD, hxD, hDU⟩ := h𝒩_net x (U x) (hU_open x) (hU_mem x)
    exact ⟨r, D ∩ K x, ⟨D, hD, x, ⟨hxD, hDU⟩, rfl⟩, hxD, hK_mem x⟩
  -- Representative points.
  let ℋ : ℕ → ℕ → Set (Set X) := fun m r =>
    {H | (∃ F ∈ ℱ m, ∃ N ∈ 𝒩 r, H = F ∩ N) ∧ (H ∩ S).Nonempty}
  let E : ℕ → ℕ → Set X := fun m r => {p | ∃ H : Set X, ∃ h : H ∈ ℋ m r, p = h.2.choose}
  have hE_sub : ∀ m r : ℕ, E m r ⊆ S := by
    rintro m r p ⟨H, h, rfl⟩
    exact h.2.choose_spec.2
  have hE_loc : ∀ m r : ℕ, ∀ z : X, ∃ O : Set X, IsOpen O ∧ z ∈ O ∧
      (O ∩ E m r).Subsingleton := by
    intro m r z
    obtain ⟨O₁, hO₁, hzO₁, h₁⟩ := hℱ_disc m z
    obtain ⟨O₂, hO₂, hzO₂, h₂⟩ := (h𝒩_disc r).2 z
    refine ⟨O₁ ∩ O₂, hO₁.inter hO₂, ⟨hzO₁, hzO₂⟩, ?_⟩
    rintro p ⟨hpO, H, h, hp⟩ q ⟨hqO, H', h', hq⟩
    have hpH : p ∈ H := by rw [hp]; exact h.2.choose_spec.1
    have hqH : q ∈ H' := by rw [hq]; exact h'.2.choose_spec.1
    have hHH : H = H' := by
      obtain ⟨F, hF, N, hN, hHeq⟩ := h.1
      obtain ⟨F', hF', N', hN', hHeq'⟩ := h'.1
      rw [hHeq] at hpH
      rw [hHeq'] at hqH
      have hFF : F = F' := h₁ ⟨hF, p, hpO.1, hpH.1⟩ ⟨hF', q, hqO.1, hqH.1⟩
      have hNN : N = N' := h₂ ⟨hN, p, hpO.2, hpH.2⟩ ⟨hN', q, hqO.2, hqH.2⟩
      rw [hHeq, hHeq', hFF, hNN]
    subst hHH
    rw [hp, hq]
  refine ⟨fun k => E (Nat.unpair k).1 (Nat.unpair k).2, ?_, ?_, ?_⟩
  · intro k
    exact L0186.aux_closedDiscrete _ (hE_loc _ _)
  · exact Set.iUnion_subset fun k => hE_sub _ _
  · intro B hB
    refine Set.Subset.antisymm
      (closure_mono (Set.inter_subset_inter_right _ (Set.iUnion_subset fun k => hE_sub _ _)))
      (closure_minimal ?_ isClosed_closure)
    rintro x ⟨hxB, hxS⟩
    rw [mem_closure_iff]
    intro O hO hxO
    obtain ⟨m, F, hF, hxF⟩ := hℱ_cover x
    obtain ⟨r, N, hN, hxN, hNO⟩ := h𝒩_net x O hO hxO
    have hH : F ∩ N ∈ ℋ m r := ⟨⟨F, hF, N, hN, rfl⟩, x, ⟨hxF, hxN⟩, hxS⟩
    have hp : hH.2.choose ∈ F ∩ N := hH.2.choose_spec.1
    have hpB : hH.2.choose ∈ B := hℱ_adapt m F hF B hB ⟨x, hxF, hxB⟩ hp.1
    refine ⟨hH.2.choose, hNO hp.2, hpB, Set.mem_iUnion.mpr ⟨Nat.pair m r, ?_⟩⟩
    rw [Nat.unpair_pair]
    exact ⟨F ∩ N, hH, rfl⟩

end Proj
