import Proj.Statements.L0232
import Mathlib.SetTheory.Cardinal.Order

/-!
# Proof of Lemma `L-0232`

Self-contained proof of `Proj.L0232 : Proj.L0232.Stmt` with `[L-0002]`, `[L-0003]`,
`[L-0007]`, `[L-0023]`, and `[L-0035]` inlined as `private` declarations to avoid
exceeding the Windows 8GB RAM limit in `leanchecker` (see `FT-0031`).
-/

namespace Proj

private def l0232_IsDiscreteClosedFamily {X : Type*} [TopologicalSpace X]
    (ℱ : Set (Set X)) : Prop :=
  (∀ F ∈ ℱ, IsClosed F) ∧
  (∀ z : X, ∃ O : Set X, IsOpen O ∧ z ∈ O ∧ Set.Subsingleton {F ∈ ℱ | (O ∩ F).Nonempty})

private theorem l0232_L0002 :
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

private theorem l0232_L0003 :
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

private theorem l0232_L0007 :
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
  rcases l0232_L0003 X hM3 with ⟨S', hS'_prop, hS'_mono, hS'_inc⟩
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

private theorem l0232_L0023 :
    ∀ (X : Type) [TopologicalSpace X], IsM3 X →
      ∀ 𝒲 : Set (Set X), (∀ W ∈ 𝒲, IsOpen W) → ⋃₀ 𝒲 = Set.univ →
        ∃ ℱseq : ℕ → Set (Set X),
          (∀ n : ℕ, l0232_IsDiscreteClosedFamily (ℱseq n)) ∧
          (⋃ n : ℕ, ⋃₀ ℱseq n) = Set.univ ∧
          (∀ n : ℕ, ∀ F ∈ ℱseq n, ∃ W ∈ 𝒲, F ⊆ W) := by
  intro X _ hM3 𝒲 hW_open hW_cover
  obtain ⟨S', hS_props, hS_mono, _⟩ := l0232_L0003 X hM3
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

private theorem l0232_L0035 :
    ∀ (X : Type) [TopologicalSpace X], IsM3 X →
      ∃ 𝒩seq : ℕ → Set (Set X),
        (∀ r : ℕ, l0232_IsDiscreteClosedFamily (𝒩seq r)) ∧
        (∀ p : X, ∀ U : Set X, IsOpen U → p ∈ U →
          ∃ r : ℕ, ∃ D ∈ 𝒩seq r, p ∈ D ∧ D ⊆ U) := by
  intro X _ hM3
  obtain ⟨hT1, hReg⟩ := l0232_L0002 X hM3
  have : T1Space X := hT1
  have : RegularSpace X := hReg
  obtain ⟨G, hG1, _, _, hG4⟩ := l0232_L0007 X hM3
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
      (∀ k : ℕ, l0232_IsDiscreteClosedFamily (ℱseq k)) ∧
      (⋃ k : ℕ, ⋃₀ ℱseq k) = Set.univ ∧
      (∀ k : ℕ, ∀ F ∈ ℱseq k, ∃ W ∈ 𝒲 m, F ⊆ W) := by
    intro m
    refine l0232_L0023 X hM3 (𝒲 m) ?_ ?_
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

/-- Ledger `L-0232`:
In every `M₃` space `X : Type`, for every closure-preserving family `𝒞` of closed
subsets, `closure (∂(𝒞))` is meager in `X`; if `X` is moreover Baire, then
`closure (∂(𝒞))` is nowhere dense closed and its complement is open and dense.

Dependencies: none (self-contained; `[L-0002]`, `[L-0003]`, `[L-0007]`, `[L-0023]`,
`[L-0035]` inlined privately). -/
theorem L0232 : L0232.Stmt := by
  intro X _ hM3 𝒞 hclosed hCP
  let B : Set X := closure (Aux.L0232.boundaryUnion 𝒞)
  let W : Set X := interior B
  -- Step 2: For each x : X, define V x := (⋃₀ {Q ∈ 𝒞 | x ∉ Q})ᶜ
  let 𝒞' : X → Set (Set X) := fun x => {Q ∈ 𝒞 | x ∉ Q}
  let V : X → Set X := fun x => (⋃₀ 𝒞' x)ᶜ
  have hV_open : ∀ x : X, IsOpen (V x) := fun x => by
    have hcl : IsClosed (⋃₀ 𝒞' x) := by
      rw [← closure_eq_iff_isClosed, hCP (𝒞' x) (fun _ h => h.1)]
      ext y
      simp only [Set.mem_iUnion, Set.mem_sUnion, exists_prop]
      refine ⟨?_, ?_⟩
      · rintro ⟨Q, hQ, hy⟩
        rw [(hclosed Q hQ.1).closure_eq] at hy
        exact ⟨Q, hQ, hy⟩
      · rintro ⟨Q, hQ, hy⟩
        exact ⟨Q, hQ, subset_closure hy⟩
    exact hcl.isOpen_compl
  have hV_mem : ∀ x : X, x ∈ V x := fun x hx => by
    rcases Set.mem_sUnion.mp hx with ⟨Q, hQ, hxQ⟩
    exact hQ.2 hxQ
  have hV_hit : ∀ x : X, ∀ Q ∈ 𝒞, (Q ∩ V x).Nonempty → x ∈ Q := by
    intro x Q hQ ⟨y, hyQ, hyV⟩
    by_contra hxQ
    exact hyV (Set.mem_sUnion.mpr ⟨Q, ⟨hQ, hxQ⟩, hyQ⟩)
  -- Step 3: σ-discrete closed network from L-0035
  obtain ⟨𝒩seq, h𝒩_disc, h𝒩_net⟩ := l0232_L0035 X hM3
  let A : ℕ → Set X := fun k => {x ∈ W | ∃ N ∈ 𝒩seq k, x ∈ N ∧ N ⊆ V x}
  let E : ℕ → Set X := fun k => closure (A k)
  have hW_sub_A : W ⊆ ⋃ k : ℕ, A k := fun x hxW => by
    obtain ⟨k, N, hN, hxN, hNV⟩ := h𝒩_net x (V x) (hV_open x) (hV_mem x)
    exact Set.mem_iUnion.mpr ⟨k, hxW, N, hN, hxN, hNV⟩
  -- Step 4: interior (W ∩ E k) = ∅ for every k
  have h_int_empty : ∀ k : ℕ, interior (W ∩ E k) = ∅ := by
    intro k
    by_contra hne
    obtain ⟨z, hzI⟩ := Set.ne_empty_iff_nonempty.mp hne
    let I : Set X := interior (W ∩ E k)
    have hI_open : IsOpen I := isOpen_interior
    have hI_sub : I ⊆ W ∩ E k := interior_subset
    -- (i) I ∩ A k is nonempty
    have hzE : z ∈ closure (A k) := (hI_sub hzI).2
    obtain ⟨x₀, hx₀I, hx₀A⟩ := mem_closure_iff.mp hzE I hI_open hzI
    -- (ii) Pick N₀ ∈ 𝒩seq k and discrete open neighborhood O₀ of x₀
    obtain ⟨N₀, hN₀_mem, hx₀_N₀, hN₀_sub⟩ := hx₀A.2
    have hN₀_cl : IsClosed N₀ := (h𝒩_disc k).1 N₀ hN₀_mem
    obtain ⟨O₀, hO₀_open, hx₀_O₀, hO₀_sub⟩ := (h𝒩_disc k).2 x₀
    let O : Set X := I ∩ O₀
    have hO_open : IsOpen O := hI_open.inter hO₀_open
    have hx₀_O : x₀ ∈ O := ⟨hx₀I, hx₀_O₀⟩
    -- (iii) Every y ∈ A k ∩ O satisfies y ∈ N₀ ⊆ V y
    have hAO_sub_N₀_and_V : ∀ y ∈ A k ∩ O, y ∈ N₀ ∧ N₀ ⊆ V y := by
      intro y ⟨hyA, hyI, hyO₀⟩
      obtain ⟨N, hN_mem, hyN, hNV⟩ := hyA.2
      have hN_eq : N = N₀ :=
        hO₀_sub ⟨hN_mem, y, hyO₀, hyN⟩ ⟨hN₀_mem, x₀, hx₀_O₀, hx₀_N₀⟩
      subst hN_eq
      exact ⟨hyN, hNV⟩
    -- (iv) O ⊆ closure (A k ∩ O) and O ⊆ N₀
    have hO_sub_clAO : O ⊆ closure (A k ∩ O) := by
      intro w hwO
      rw [mem_closure_iff]
      intro U hU hwU
      have hwE : w ∈ closure (A k) := (hI_sub hwO.1).2
      obtain ⟨y, ⟨hyU, hyO⟩, hyA⟩ := mem_closure_iff.mp hwE (U ∩ O) (hU.inter hO_open) ⟨hwU, hwO⟩
      exact ⟨y, hyU, hyA, hyO⟩
    have hO_sub_N₀ : O ⊆ N₀ :=
      hO_sub_clAO.trans (closure_minimal (fun y hy => (hAO_sub_N₀_and_V y hy).1) hN₀_cl)
    -- (v) If x₀ ∈ Q ∈ 𝒞, then O ⊆ interior Q
    have hO_sub_int : ∀ Q ∈ 𝒞, x₀ ∈ Q → O ⊆ interior Q := by
      intro Q hQ hx₀Q
      have hAO_sub_Q : A k ∩ O ⊆ Q := fun y hy => by
        have hO_sub_Vy : O ⊆ V y := hO_sub_N₀.trans (hAO_sub_N₀_and_V y hy).2
        exact hV_hit y Q hQ ⟨x₀, hx₀Q, hO_sub_Vy hx₀_O⟩
      have hO_sub_Q : O ⊆ Q :=
        hO_sub_clAO.trans (closure_minimal hAO_sub_Q (hclosed Q hQ))
      exact interior_maximal hO_sub_Q hO_open
    -- (vi) Open neighborhood O ∩ V x₀ of x₀ is disjoint from boundaryUnion 𝒞
    have hx₀_notB : x₀ ∉ B := by
      intro hx₀B
      obtain ⟨w, ⟨hwO, hwVx₀⟩, hw_bd⟩ :=
        mem_closure_iff.mp hx₀B (O ∩ V x₀) (hO_open.inter (hV_open x₀)) ⟨hx₀_O, hV_mem x₀⟩
      rcases Set.mem_iUnion₂.mp hw_bd with ⟨Q, hQ, hwQ, hw_nint⟩
      have hx₀Q : x₀ ∈ Q := hV_hit x₀ Q hQ ⟨w, hwQ, hwVx₀⟩
      exact hw_nint (hO_sub_int Q hQ hx₀Q hwO)
    -- (vii) Contradiction with x₀ ∈ O ⊆ I ⊆ W ⊆ B
    exact hx₀_notB (interior_subset (hI_sub hx₀I).1)
  -- Step 5: Construct the sequence K : ℕ → Set X of nowhere dense closed sets
  let K : ℕ → Set X
    | 0 => B \ W
    | k + 1 => closure (W ∩ E k)
  have hK_ndc : ∀ m : ℕ, Aux.L0232.IsNowhereDenseClosed (K m) := by
    intro m
    cases m with
    | zero =>
      refine ⟨(isClosed_closure.sdiff isOpen_interior).closure_eq, ?_⟩
      apply Set.eq_empty_of_forall_notMem
      intro x hx
      have hxB : x ∈ B := (interior_subset hx).1
      have hx_notW : x ∉ W := (interior_subset hx).2
      have hsub : interior (B \ W) ⊆ W := interior_mono Set.sdiff_subset
      exact hx_notW (hsub hx)
    | succ k =>
      refine ⟨closure_closure, ?_⟩
      apply Set.eq_empty_of_forall_notMem
      intro x hx
      let G : Set X := interior (closure (W ∩ E k))
      have hG_open : IsOpen G := isOpen_interior
      have hx_cl : x ∈ closure (W ∩ E k) := interior_subset hx
      have hx_clW : x ∈ closure W := closure_mono Set.inter_subset_left hx_cl
      obtain ⟨y, hyG, hyW⟩ := mem_closure_iff.mp hx_clW G hG_open hx
      have hG_sub_E : G ⊆ E k :=
        interior_subset.trans (closure_minimal Set.inter_subset_right isClosed_closure)
      have hy_int : y ∈ interior (W ∩ E k) :=
        interior_maximal (t := G ∩ W) (s := W ∩ E k)
          (fun z hz => ⟨hz.2, hG_sub_E hz.1⟩) (hG_open.inter isOpen_interior) ⟨hyG, hyW⟩
      rw [h_int_empty k] at hy_int
      exact hy_int
  have hB_sub_K : B ⊆ ⋃ m : ℕ, K m := fun x hxB => by
    by_cases hxW : x ∈ W
    · obtain ⟨k, hk⟩ := Set.mem_iUnion.mp (hW_sub_A hxW)
      exact Set.mem_iUnion.mpr ⟨k + 1, subset_closure ⟨hxW, subset_closure hk⟩⟩
    · exact Set.mem_iUnion.mpr ⟨0, hxB, hxW⟩
  refine ⟨⟨K, hK_ndc, hB_sub_K⟩, fun hBaire => ?_⟩
  -- Step 6: Baire space case
  have hD : ∀ m : ℕ, IsOpen (K m)ᶜ ∧ Dense (K m)ᶜ := fun m => by
    have hKcl : IsClosed (K m) := closure_eq_iff_isClosed.mp (hK_ndc m).1
    refine ⟨hKcl.isOpen_compl, ?_⟩
    intro x
    rw [mem_closure_iff]
    intro U hU hxU
    by_contra h
    have hU_sub : U ⊆ K m := fun y hyU => by
      by_contra hyK
      exact h ⟨y, hyU, hyK⟩
    have hx_int : x ∈ interior (K m) := interior_maximal hU_sub hU hxU
    rw [(hK_ndc m).2] at hx_int
    exact hx_int
  have hdense_inter : Dense (⋂ m : ℕ, (K m)ᶜ) := hBaire (fun m => (K m)ᶜ) hD
  have hinter_sub : (⋂ m : ℕ, (K m)ᶜ) ⊆ Bᶜ := fun x hx hxB => by
    obtain ⟨m, hm⟩ := Set.mem_iUnion.mp (hB_sub_K hxB)
    exact (Set.mem_iInter.mp hx m) hm
  have hBc_dense : Dense Bᶜ := hdense_inter.mono hinter_sub
  have hBc_open : IsOpen Bᶜ := isClosed_closure.isOpen_compl
  have hB_int_empty : interior B = ∅ := by
    apply Set.eq_empty_of_forall_notMem
    intro x hx
    obtain ⟨y, hy_int, hy_compl⟩ :=
      mem_closure_iff.mp (hBc_dense x) (interior B) isOpen_interior hx
    exact hy_compl (interior_subset hy_int)
  exact ⟨⟨closure_closure, hB_int_empty⟩, hBc_open, hBc_dense⟩

end Proj
