import Proj.Statements.L0216

/-!
# Proof of Lemma `L-0216`

Formalizes ledger lemma `L-0216` (points of `Z₀(X)` lie in `C_CP(X)` and
`A_H(X)` in every `M₁` space; in particular `C_CP(X) = A_H(X) = Set.univ` for
every zero-dimensional `M₁` space and every countable `M₃` space).

To keep `leanchecker` memory usage minimal on 8GB RAM systems, this module is
self-contained (imports only `Proj.Statements.L0216`) and inlines the needed
arguments from `L-0002`, `L-0003`, `L-0006`, `L-0007`, `L-0013`, `L-0020`, and
`L-0021` as `private` helpers.
-/

namespace Proj

/-! ### Inlined helper from `L-0002` (`M₃ → T₃`) -/

private theorem l0216_M3_to_T3 {X : Type} [TopologicalSpace X] (hM3 : IsM3 X) :
    T1Space X ∧ RegularSpace X := by
  obtain ⟨hT1, S, hS_open, _⟩ := hM3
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

/-! ### Inlined helper from `L-0006` (`M₁ → M₃`) -/

private theorem l0216_M1_to_M3 {X : Type} [TopologicalSpace X] (hM1 : IsM1 X) :
    IsM3 X := by
  obtain ⟨hT1, _, ℬ, hBase, ℬseq, hℬeq, hCP⟩ := hM1
  let S : Set X → ℕ → Set X := fun U n => ⋃₀ {B ∈ ℬseq n | closure B ⊆ U}
  refine ⟨hT1, S, ?_, ?_⟩
  · intro U hU
    have hU_sub : U ⊆ ⋃ n : ℕ, S U n := by
      intro x hx
      rcases (hasBasis_opens_closure x).mem_iff.mp (hU.mem_nhds hx) with ⟨W, ⟨hxW, hW⟩, hWU⟩
      rcases hBase.2 x W hW hxW with ⟨B, hBℬ, hxB, hBW⟩
      rw [hℬeq] at hBℬ
      rcases Set.mem_iUnion.mp hBℬ with ⟨n, hBn⟩
      exact Set.mem_iUnion.mpr ⟨n, Set.mem_sUnion.mpr ⟨B, ⟨hBn, (closure_mono hBW).trans hWU⟩, hxB⟩⟩
    have hS_sub : (⋃ n : ℕ, S U n) ⊆ ⋃ n : ℕ, closure (S U n) :=
      Set.iUnion_mono fun _ => subset_closure
    have hcl_sub : (⋃ n : ℕ, closure (S U n)) ⊆ U := by
      intro x hx
      rcases Set.mem_iUnion.mp hx with ⟨n, hxcl⟩
      have hS_cl : closure (S U n) = ⋃ B ∈ {B ∈ ℬseq n | closure B ⊆ U}, closure B :=
        hCP n {B ∈ ℬseq n | closure B ⊆ U} (fun _ hB => hB.1)
      rw [hS_cl] at hxcl
      rcases Set.mem_iUnion₂.mp hxcl with ⟨B, ⟨_, hBU⟩, hxB⟩
      exact hBU hxB
    refine ⟨?_, Set.Subset.antisymm hU_sub (hS_sub.trans hcl_sub),
      Set.Subset.antisymm (hU_sub.trans hS_sub) hcl_sub⟩
    intro n
    refine isOpen_sUnion fun B hB => ?_
    apply hBase.1
    rw [hℬeq]
    exact Set.mem_iUnion.mpr ⟨n, hB.1⟩
  · intro U V _ _ hUV n
    exact Set.sUnion_subset_sUnion fun _ hB => ⟨hB.1, hB.2.trans hUV⟩

/-! ### Inlined helpers from `L-0003` and `L-0007` (operator `G` in `M₃` spaces) -/

private theorem l0216_monotone_strat {X : Type} [TopologicalSpace X] (hM3 : IsM3 X) :
    ∃ S' : Set X → ℕ → Set X,
      (∀ U : Set X, IsOpen U →
        (∀ n : ℕ, IsOpen (S' U n)) ∧
        U = (⋃ n : ℕ, S' U n) ∧
        U = (⋃ n : ℕ, closure (S' U n))) ∧
      (∀ U V : Set X, IsOpen U → IsOpen V → U ⊆ V → ∀ n : ℕ, S' U n ⊆ S' V n) ∧
      (∀ U : Set X, IsOpen U → ∀ n : ℕ, S' U n ⊆ S' U (n + 1)) := by
  obtain ⟨_, S, hS1, hS2⟩ := hM3
  let S' : Set X → ℕ → Set X := fun U n => ⋃ k ∈ Finset.range (n + 1), S U k
  refine ⟨S', ?_, ?_, ?_⟩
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
  · intro U V hU hV hUV n
    exact Set.iUnion₂_mono fun k _ => hS2 U V hU hV hUV k
  · intro U _ n
    exact Set.biUnion_subset_biUnion_left (Finset.range_mono (Nat.le_succ (n + 1)))

private theorem l0216_G_operator {X : Type} [TopologicalSpace X] (hM3 : IsM3 X) :
    ∃ G : Set X → ℕ → Set X,
      (∀ F : Set X, IsClosed F → ∀ n : ℕ,
        IsOpen (G F n) ∧ F ⊆ G F (n + 1) ∧ G F (n + 1) ⊆ G F n) ∧
      (∀ F₁ F₂ : Set X, IsClosed F₁ → IsClosed F₂ → F₁ ⊆ F₂ → ∀ n : ℕ, G F₁ n ⊆ G F₂ n) ∧
      (∀ F : Set X, IsClosed F →
        F = (⋂ n : ℕ, G F n) ∧ F = (⋂ n : ℕ, closure (G F n))) ∧
      (∀ F : Set X, IsClosed F → ∀ x : X, x ∉ F →
        ∃ n : ℕ, x ∉ closure (⋃ y ∈ F, G {y} n)) := by
  have hT1 : T1Space X := hM3.1
  obtain ⟨S', hS'_prop, hS'_mono, hS'_inc⟩ := l0216_monotone_strat hM3
  let G : Set X → ℕ → Set X := fun F n => (closure (S' Fᶜ n))ᶜ
  refine ⟨G, ?_, ?_, ?_, ?_⟩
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

/-! ### Inlined helper from `L-0013` (normality of `M₃` spaces from `G`) -/

private theorem l0216_normal_of_G {X : Type} [TopologicalSpace X]
    (G : Set X → ℕ → Set X)
    (hG_prop : ∀ F : Set X, IsClosed F → ∀ n : ℕ,
      IsOpen (G F n) ∧ F ⊆ G F (n + 1) ∧ G F (n + 1) ⊆ G F n)
    (hG_inter : ∀ F : Set X, IsClosed F →
      F = (⋂ n : ℕ, G F n) ∧ F = (⋂ n : ℕ, closure (G F n)))
    (A B : Set X) (hA : IsClosed A) (hB : IsClosed B) (hAB : Disjoint A B) :
    ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ A ⊆ U ∧ B ⊆ V ∧ Disjoint U V := by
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

/-! ### Inlined helper from `L-0020` (clopen separation in countable normal spaces) -/

private theorem l0216_clopen_sep {X : Type} [TopologicalSpace X]
    (hct : ∃ f : X → ℕ, Function.Injective f)
    (hnorm : ∀ A B : Set X, IsClosed A → IsClosed B → Disjoint A B →
      ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ A ⊆ U ∧ B ⊆ V ∧ Disjoint U V)
    (A B : Set X) (hA : IsClosed A) (hB : IsClosed B) (hAB : Disjoint A B) :
    ∃ L : Set X, IsClopen L ∧ A ⊆ L ∧ L ⊆ Bᶜ := by
  obtain ⟨f, hf⟩ := hct
  classical
  have hsep : ∀ C V : Set X, IsClosed C → IsOpen V → C ⊆ V →
      ∃ U : Set X, IsOpen U ∧ C ⊆ U ∧ closure U ⊆ V := by
    intro C V hC hV hCV
    obtain ⟨U, W, hU, hW, hCU, hVW, hUW⟩ :=
      hnorm C Vᶜ hC hV.isClosed_compl (Set.disjoint_left.mpr fun _ hx hnx => hnx (hCV hx))
    refine ⟨U, hU, hCU, ?_⟩
    have hcl : closure U ⊆ Wᶜ := closure_minimal hUW.subset_compl_right hW.isClosed_compl
    exact hcl.trans fun _ hx => by_contra fun hnx => hx (hVW hnx)
  let State := { p : Set X × Set X // IsClosed p.1 ∧ IsOpen p.2 ∧ p.1 ⊆ p.2 }
  let step (k : ℕ) (s : State) : State :=
    if h : ∃ y : X, f y = k then
      let y := Classical.choose h
      let hU_ex := hsep s.val.1 s.val.2 s.property.1 s.property.2.1 s.property.2.2
      let U := Classical.choose hU_ex
      let hU := Classical.choose_spec hU_ex
      let hW_ex := hsep (closure U) s.val.2 isClosed_closure s.property.2.1 hU.2.2
      let W := Classical.choose hW_ex
      let hW := Classical.choose_spec hW_ex
      if hy : y ∈ closure U then
        ⟨(closure W, s.val.2), isClosed_closure, s.property.2.1, hW.2.2⟩
      else
        ⟨(s.val.1, U), s.property.1, hU.1, hU.2.1⟩
    else s
  have hstep_mono : ∀ (k : ℕ) (s : State),
      s.val.1 ⊆ (step k s).val.1 ∧ (step k s).val.2 ⊆ s.val.2 := by
    intro k s
    dsimp only [step]
    split_ifs with h hy
    · refine ⟨?_, Set.Subset.rfl⟩
      have hU := Classical.choose_spec
        (hsep s.val.1 s.val.2 s.property.1 s.property.2.1 s.property.2.2)
      have hW := Classical.choose_spec
        (hsep (closure (Classical.choose
          (hsep s.val.1 s.val.2 s.property.1 s.property.2.1 s.property.2.2)))
          s.val.2 isClosed_closure s.property.2.1 hU.2.2)
      exact hU.2.1.trans (subset_closure.trans (hW.2.1.trans subset_closure))
    · refine ⟨Set.Subset.rfl, ?_⟩
      have hU := Classical.choose_spec
        (hsep s.val.1 s.val.2 s.property.1 s.property.2.1 s.property.2.2)
      exact hU.2.2.trans' subset_closure
    · exact ⟨Set.Subset.rfl, Set.Subset.rfl⟩
  have hstep_decide : ∀ (k : ℕ) (s : State) (x : X), f x = k →
      (∃ W : Set X, IsOpen W ∧ x ∈ W ∧ W ⊆ (step k s).val.1) ∨
        x ∉ closure (step k s).val.2 := by
    intro k s x hfx
    dsimp only [step]
    split_ifs with hex hy
    · have hy_eq : Classical.choose hex = x := hf ((Classical.choose_spec hex).trans hfx.symm)
      left
      set hU_ex := hsep s.val.1 s.val.2 s.property.1 s.property.2.1 s.property.2.2
      set U := Classical.choose hU_ex
      set hU := Classical.choose_spec hU_ex
      set hW_ex := hsep (closure U) s.val.2 isClosed_closure s.property.2.1 hU.2.2
      set W := Classical.choose hW_ex
      set hW := Classical.choose_spec hW_ex
      refine ⟨W, hW.1, ?_, subset_closure⟩
      rw [← hy_eq]
      exact hW.2.1 hy
    · have hy_eq : Classical.choose hex = x := hf ((Classical.choose_spec hex).trans hfx.symm)
      right
      rw [← hy_eq]
      exact hy
    · exact absurd ⟨x, hfx⟩ hex
  let seq : ℕ → State := Nat.rec
    ⟨(A, Bᶜ), hA, hB.isOpen_compl, hAB.subset_compl_right⟩
    (fun k s => step k s)
  have hseq_mono : ∀ {m n : ℕ}, m ≤ n →
      (seq m).val.1 ⊆ (seq n).val.1 ∧ (seq n).val.2 ⊆ (seq m).val.2 := by
    intro m n hmn
    induction hmn with
    | refl => exact ⟨Set.Subset.rfl, Set.Subset.rfl⟩
    | @step n _ ih =>
      obtain ⟨h1, h2⟩ := hstep_mono n (seq n)
      exact ⟨ih.1.trans h1, h2.trans ih.2⟩
  let L : Set X := ⋃ k : ℕ, (seq k).val.1
  have hL_sub_V : ∀ m : ℕ, L ⊆ (seq m).val.2 := by
    intro m x hx
    rw [Set.mem_iUnion] at hx
    obtain ⟨k, hk⟩ := hx
    have h1 := (hseq_mono (le_max_left k m)).1 hk
    have h2 := (seq (max k m)).property.2.2 h1
    exact (hseq_mono (le_max_right k m)).2 h2
  refine ⟨L, ⟨?_, ?_⟩, fun x hx => Set.mem_iUnion.mpr ⟨0, hx⟩, hL_sub_V 0⟩
  · rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
    intro x hx
    refine ⟨(closure (seq (f x + 1)).val.2)ᶜ, ?_, isClosed_closure.isOpen_compl, ?_⟩
    · intro y hy hyL
      exact hy (subset_closure (hL_sub_V (f x + 1) hyL))
    · rcases hstep_decide (f x) (seq (f x)) x rfl with ⟨W, _, hxW, hWsub⟩ | hnot
      · exfalso
        exact hx (Set.mem_iUnion.mpr ⟨f x + 1, hWsub hxW⟩)
      · exact hnot
  · rw [isOpen_iff_forall_mem_open]
    intro x hx
    rcases hstep_decide (f x) (seq (f x)) x rfl with ⟨W, hWopen, hxW, hWsub⟩ | hnot
    · refine ⟨W, fun y hyW => Set.mem_iUnion.mpr ⟨f x + 1, hWsub hyW⟩, hWopen, hxW⟩
    · exfalso
      exact hnot (subset_closure (hL_sub_V (f x + 1) hx))

/-! ### Inlined helpers from `L-0021` (countable `M₃` spaces admit a clopen σ-CP base) -/

private theorem l0216_unif_M {X : Type} [TopologicalSpace X] [T1Space X]
    (f : X → ℕ) (hf : Function.Injective f)
    (G : Set X → ℕ → Set X)
    (hG_anti : ∀ F : Set X, IsClosed F → ∀ m n : ℕ, m ≤ n → G F n ⊆ G F m)
    (hG_unif : ∀ F : Set X, IsClosed F → ∀ x : X, x ∉ F →
      ∃ n : ℕ, x ∉ closure (⋃ y ∈ F, G {y} n))
    (n_fn : X → X → ℕ) (M : X → X → Set X)
    (hM_eq : ∀ y z, M y z = G {y} (n_fn y z))
    (hM_n_ge : ∀ y z, y ≠ z → f y ≤ n_fn y z)
    (hM_not_mem_cl : ∀ y z : X, y ≠ z → z ∉ closure (M y z))
    (F : Set X) (z : X) (hF : IsClosed F) (hzF : z ∉ F) :
    z ∉ closure (⋃ y ∈ F, M y z) := by
  obtain ⟨N, hN⟩ := hG_unif F hF z hzF
  let F₁ : Set X := {y ∈ F | f y < N}
  let F₂ : Set X := {y ∈ F | N ≤ f y}
  have hF_eq : (⋃ y ∈ F, M y z) = (⋃ y ∈ F₁, M y z) ∪ (⋃ y ∈ F₂, M y z) := by
    ext x
    simp only [Set.mem_union, Set.mem_iUnion, exists_prop, F₁, F₂, Set.mem_ofPred_eq]
    constructor
    · rintro ⟨y, hyF, hyx⟩
      rcases lt_or_ge (f y) N with hlt | hge
      · left; exact ⟨y, ⟨hyF, hlt⟩, hyx⟩
      · right; exact ⟨y, ⟨hyF, hge⟩, hyx⟩
    · rintro (⟨y, ⟨hyF, _⟩, hyx⟩ | ⟨y, ⟨hyF, _⟩, hyx⟩) <;> exact ⟨y, hyF, hyx⟩
  have hF₁_fin : F₁.Finite := by
    have hsub : F₁ ⊆ f ⁻¹' ↑(Finset.range N) := fun y hy => by
      simp only [Set.mem_preimage, Finset.mem_coe, Finset.mem_range]
      exact hy.2
    exact ((Finset.finite_toSet (Finset.range N)).preimage hf.injOn).subset hsub
  have hz₁ : z ∉ closure (⋃ y ∈ F₁, M y z) := by
    have hcl_closed : IsClosed (⋃ y ∈ F₁, closure (M y z)) :=
      hF₁_fin.isClosed_biUnion (fun _ _ => isClosed_closure)
    have hcl_sub : closure (⋃ y ∈ F₁, M y z) ⊆ ⋃ y ∈ F₁, closure (M y z) :=
      closure_minimal (Set.iUnion₂_mono fun _ _ => subset_closure) hcl_closed
    intro hz
    rcases Set.mem_iUnion₂.mp (hcl_sub hz) with ⟨y, hyF₁, hyz_cl⟩
    exact hM_not_mem_cl y z (fun h => hzF (h ▸ hyF₁.1)) hyz_cl
  have hz₂ : z ∉ closure (⋃ y ∈ F₂, M y z) := by
    have hsub : (⋃ y ∈ F₂, M y z) ⊆ (⋃ y ∈ F, G {y} N) := by
      refine Set.iUnion₂_subset fun y hyF₂ => ?_
      have hyz : y ≠ z := fun h => hzF (h ▸ hyF₂.1)
      have hle : N ≤ n_fn y z := hyF₂.2.trans (hM_n_ge y z hyz)
      rw [hM_eq y z]
      exact (hG_anti {y} isClosed_singleton N (n_fn y z) hle).trans
        (Set.subset_iUnion₂ (s := fun y _ => G {y} N) y hyF₂.1)
    exact fun hz => hN (closure_mono hsub hz)
  rw [hF_eq, closure_union]
  rintro (hz | hz)
  · exact hz₁ hz
  · exact hz₂ hz

private theorem l0216_C_clopen {X : Type} [TopologicalSpace X]
    (f : X → ℕ) (hf : Function.Injective f)
    (M : X → X → Set X)
    (hM_unif : ∀ (F : Set X) (z : X), IsClosed F → z ∉ F →
      z ∉ closure (⋃ y ∈ F, M y z))
    (h_star : ℕ → X → Set X)
    (hh_clopen : ∀ n : ℕ, ∀ y : X, IsClopen (h_star n y))
    (hh_mem : ∀ n : ℕ, ∀ y : X, y ∈ h_star n y)
    (hh_sub_M : ∀ n : ℕ, ∀ y z : X, f z < f y → h_star n y ⊆ M y z)
    (n : ℕ) (U : Set X) (hU : IsOpen U) :
    IsClopen (⋃ y ∈ Uᶜ, h_star n y)ᶜ := by
  let C := (⋃ y ∈ Uᶜ, h_star n y)ᶜ
  have hC_sub : C ⊆ U := by
    intro x hx
    by_contra hxU
    exact hx (Set.mem_iUnion₂.mpr ⟨x, hxU, hh_mem n x⟩)
  refine ⟨(isOpen_biUnion fun y _ => (hh_clopen n y).isOpen).isClosed_compl, ?_⟩
  rw [isOpen_iff_forall_mem_open]
  intro z hz
  have hzU : z ∈ U := hC_sub hz
  let F : Set X := Uᶜ
  have hF : IsClosed F := hU.isClosed_compl
  have hzF : z ∉ F := fun h => h hzU
  let F₁ : Set X := {y ∈ F | f y ≤ f z}
  let F₂ : Set X := {y ∈ F | f z < f y}
  have hF_eq : (⋃ y ∈ F, h_star n y) = (⋃ y ∈ F₁, h_star n y) ∪ (⋃ y ∈ F₂, h_star n y) := by
    ext x
    simp only [Set.mem_union, Set.mem_iUnion, exists_prop, F₁, F₂, Set.mem_ofPred_eq]
    constructor
    · rintro ⟨y, hyF, hyx⟩
      rcases le_or_gt (f y) (f z) with hle | hgt
      · left; exact ⟨y, ⟨hyF, hle⟩, hyx⟩
      · right; exact ⟨y, ⟨hyF, hgt⟩, hyx⟩
    · rintro (⟨y, ⟨hyF, _⟩, hyx⟩ | ⟨y, ⟨hyF, _⟩, hyx⟩) <;> exact ⟨y, hyF, hyx⟩
  have hF₁_fin : F₁.Finite := by
    have hsub : F₁ ⊆ f ⁻¹' ↑(Finset.range (f z + 1)) := fun y hy => by
      simp only [Set.mem_preimage, Finset.mem_coe, Finset.mem_range, Nat.lt_succ_iff]
      exact hy.2
    exact ((Finset.finite_toSet (Finset.range (f z + 1))).preimage hf.injOn).subset hsub
  have hz₁ : z ∉ closure (⋃ y ∈ F₁, h_star n y) := by
    have hclosed₁ : IsClosed (⋃ y ∈ F₁, h_star n y) :=
      hF₁_fin.isClosed_biUnion (fun y _ => (hh_clopen n y).isClosed)
    rw [hclosed₁.closure_eq]
    intro hmem
    rcases Set.mem_iUnion₂.mp hmem with ⟨y, hyF₁, hzy⟩
    exact hz (Set.mem_iUnion₂.mpr ⟨y, hyF₁.1, hzy⟩)
  have hz₂ : z ∉ closure (⋃ y ∈ F₂, h_star n y) := by
    have hsub : (⋃ y ∈ F₂, h_star n y) ⊆ (⋃ y ∈ F, M y z) :=
      Set.iUnion₂_subset fun y hyF₂ =>
        (hh_sub_M n y z hyF₂.2).trans (Set.subset_iUnion₂ (s := fun y _ => M y z) y hyF₂.1)
    exact fun hmem => hM_unif F z hF hzF (closure_mono hsub hmem)
  have hz_not_cl : z ∉ closure (⋃ y ∈ F, h_star n y) := by
    rw [hF_eq, closure_union]
    rintro (h | h)
    · exact hz₁ h
    · exact hz₂ h
  refine ⟨(closure (⋃ y ∈ F, h_star n y))ᶜ, ?_, isClosed_closure.isOpen_compl, hz_not_cl⟩
  intro w hw hw_union
  exact hw (subset_closure hw_union)

private theorem l0216_cp {X : Type} [TopologicalSpace X]
    (h_star : ℕ → X → Set X)
    (hh_clopen : ∀ n : ℕ, ∀ y : X, IsClopen (h_star n y))
    (hK_star_fin : ∀ n : ℕ, ∀ z : X, ({y : X | z ∈ h_star n y}).Finite)
    (n : ℕ) :
    IsClosurePreserving {A : Set X | ∃ U : Set X, IsOpen U ∧ A = (⋃ y ∈ Uᶜ, h_star n y)ᶜ} := by
  intro 𝒜' h𝒜'
  apply Set.Subset.antisymm
  · have hclosed : IsClosed (⋃₀ 𝒜') := by
      rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
      intro z hz
      rcases Set.eq_empty_or_nonempty 𝒜' with rfl | ⟨_, _⟩
      · exact ⟨Set.univ, fun _ _ ⟨_, hA, _⟩ => hA, isOpen_univ, Set.mem_univ z⟩
      · let V : Set X := ⋂ y ∈ ({y : X | z ∈ h_star n y} : Set X), h_star n y
        have hV_open : IsOpen V :=
          (hK_star_fin n z).isOpen_biInter (fun y _ => (hh_clopen n y).isOpen)
        have hzV : z ∈ V := Set.mem_iInter₂.mpr fun _ hy => hy
        have hV_sub : V ⊆ (⋃₀ 𝒜')ᶜ := by
          intro w hwV ⟨A, hA, hwA⟩
          have hzA : z ∉ A := fun h => hz ⟨A, hA, h⟩
          obtain ⟨U, _, rfl⟩ := h𝒜' hA
          have hz_u : z ∈ ⋃ y ∈ Uᶜ, h_star n y := by
            by_contra hnot
            exact hzA hnot
          rcases Set.mem_iUnion₂.mp hz_u with ⟨y, hyU, hzy⟩
          have hw_hy : w ∈ h_star n y := Set.mem_iInter₂.mp hwV y hzy
          exact hwA (Set.mem_iUnion₂.mpr ⟨y, hyU, hw_hy⟩)
        exact ⟨V, hV_sub, hV_open, hzV⟩
    rw [hclosed.closure_eq]
    intro x ⟨A, hA, hxA⟩
    exact Set.mem_iUnion₂.mpr ⟨A, hA, subset_closure hxA⟩
  · exact Set.iUnion₂_subset fun A hA => closure_mono (Set.subset_sUnion_of_mem hA)

private theorem l0216_countable_M3_M1_and_Z0 {X : Type} [TopologicalSpace X]
    (hM3 : IsM3 X) (hct : ∃ f : X → ℕ, Function.Injective f) :
    IsM1 X ∧ Aux.L0216.Z₀ X = Set.univ := by
  obtain ⟨f, hf⟩ := hct
  classical
  obtain ⟨hT1, hReg⟩ := l0216_M3_to_T3 hM3
  obtain ⟨G, hG_prop, _, hG_inter, hG_unif⟩ := l0216_G_operator hM3
  have hG_anti : ∀ F : Set X, IsClosed F → ∀ m n : ℕ, m ≤ n → G F n ⊆ G F m :=
    fun F hF m n hmn => antitone_nat_of_succ_le (fun k => (hG_prop F hF k).2.2) hmn
  have hG_sub : ∀ F : Set X, IsClosed F → ∀ n : ℕ, F ⊆ G F n :=
    fun F hF n => (hG_prop F hF n).2.1.trans (hG_prop F hF n).2.2
  have hClopenSep : ∀ A B : Set X, IsClosed A → IsClosed B → Disjoint A B →
      ∃ L : Set X, IsClopen L ∧ A ⊆ L ∧ L ⊆ Bᶜ :=
    l0216_clopen_sep ⟨f, hf⟩ (l0216_normal_of_G G hG_prop hG_inter)
  have hm0_ex : ∀ y z : X, y ≠ z → ∃ m : ℕ, z ∉ closure (G {y} m) := by
    intro y z hyz
    have hzc : z ∉ ({y} : Set X) := fun h => hyz h.symm
    rw [(hG_inter {y} isClosed_singleton).2] at hzc
    simpa [Set.mem_iInter] using hzc
  let n_fn : X → X → ℕ := fun y z =>
    if h : y = z then 0 else max (f y) (Nat.find (hm0_ex y z h))
  let M : X → X → Set X := fun y z => G {y} (n_fn y z)
  have hM_open : ∀ y z : X, IsOpen (M y z) := fun y z =>
    (hG_prop {y} isClosed_singleton (n_fn y z)).1
  have hM_mem : ∀ y z : X, y ∈ M y z := fun y z =>
    hG_sub {y} isClosed_singleton (n_fn y z) rfl
  have hM_not_mem_cl : ∀ y z : X, y ≠ z → z ∉ closure (M y z) := by
    intro y z hyz hz_cl
    let m₀ := Nat.find (hm0_ex y z hyz)
    have hm₀_spec : z ∉ closure (G {y} m₀) := Nat.find_spec (hm0_ex y z hyz)
    have hle : m₀ ≤ n_fn y z := by
      dsimp only [n_fn]
      split_ifs with h
      · exact absurd h hyz
      · exact le_max_right _ _
    exact hm₀_spec (closure_mono (hG_anti {y} isClosed_singleton m₀ (n_fn y z) hle) hz_cl)
  have hM_unif : ∀ (F : Set X) (z : X), IsClosed F → z ∉ F →
      z ∉ closure (⋃ y ∈ F, M y z) :=
    l0216_unif_M f hf G hG_anti hG_unif n_fn M (fun _ _ => rfl)
      (fun y z hyz => by
        dsimp only [n_fn]
        split_ifs with h
        · exact absurd h hyz
        · exact le_max_left _ _)
      hM_not_mem_cl
  have hK_ex : ∀ y : X, ∀ n : ℕ, ∃ K : Set X, IsClopen K ∧ {y} ⊆ K ∧ K ⊆ G {y} n := by
    intro y n
    have hdisj : Disjoint ({y} : Set X) (G {y} n)ᶜ :=
      Set.disjoint_compl_right_iff_subset.mpr
        (Set.singleton_subset_iff.mpr (hG_sub {y} isClosed_singleton n rfl))
    have hGc : IsClosed (G {y} n)ᶜ := (hG_prop {y} isClosed_singleton n).1.isClosed_compl
    obtain ⟨K, hK_clopen, hyK, hKG⟩ := hClopenSep {y} (G {y} n)ᶜ isClosed_singleton hGc hdisj
    exact ⟨K, hK_clopen, hyK, by simpa only [compl_compl] using hKG⟩
  let K : X → ℕ → Set X := fun y n => Classical.choose (hK_ex y n)
  have hK_spec : ∀ y : X, ∀ n : ℕ, IsClopen (K y n) ∧ {y} ⊆ K y n ∧ K y n ⊆ G {y} n :=
    fun y n => Classical.choose_spec (hK_ex y n)
  have hL_ex : ∀ y z : X, y ≠ z →
      ∃ L : Set X, IsClopen L ∧ (M y z)ᶜ ⊆ L ∧ L ⊆ ({y} : Set X)ᶜ := by
    intro y z _
    have hdisj : Disjoint (M y z)ᶜ ({y} : Set X) :=
      Set.disjoint_compl_left_iff_subset.mpr (Set.singleton_subset_iff.mpr (hM_mem y z))
    exact hClopenSep (M y z)ᶜ {y} (hM_open y z).isClosed_compl isClosed_singleton hdisj
  let L : X → X → Set X := fun y z =>
    if h : y = z then ∅ else Classical.choose (hL_ex y z h)
  have hL_spec : ∀ y z : X, y ≠ z →
      IsClopen (L y z) ∧ (M y z)ᶜ ⊆ L y z ∧ L y z ⊆ ({y} : Set X)ᶜ := by
    intro y z hyz
    dsimp only [L]
    split_ifs with h
    · exact absurd h hyz
    · exact Classical.choose_spec (hL_ex y z h)
  let h_star : ℕ → X → Set X := fun n y => K y n \ ⋃ (z : X) (_ : f z < f y), L y z
  have hh_clopen : ∀ n : ℕ, ∀ y : X, IsClopen (h_star n y) := by
    intro n y
    have hfin : ({z : X | f z < f y}).Finite := by
      have hsub : {z : X | f z < f y} ⊆ f ⁻¹' ↑(Finset.range (f y)) := fun z hz => by
        simp only [Set.mem_preimage, Finset.mem_coe, Finset.mem_range]
        exact hz
      exact ((Finset.finite_toSet (Finset.range (f y))).preimage hf.injOn).subset hsub
    have hU_closed : IsClosed (⋃ (z : X) (_ : f z < f y), L y z) :=
      hfin.isClosed_biUnion fun z hz => (hL_spec y z (fun h => by simp [h] at hz)).1.isClosed
    have hU_open : IsOpen (⋃ (z : X) (_ : f z < f y), L y z) :=
      isOpen_iUnion fun z => isOpen_iUnion fun hz =>
        (hL_spec y z (fun h => by simp [h] at hz)).1.isOpen
    exact ⟨(hK_spec y n).1.isClosed.inter hU_open.isClosed_compl,
      (hK_spec y n).1.isOpen.inter hU_closed.isOpen_compl⟩
  have hh_mem : ∀ n : ℕ, ∀ y : X, y ∈ h_star n y := by
    intro n y
    refine ⟨(hK_spec y n).2.1 rfl, ?_⟩
    simp only [Set.mem_iUnion, exists_prop, not_exists, not_and]
    intro z hlt hyL
    exact (hL_spec y z (fun h => by simp [h] at hlt)).2.2 hyL rfl
  have hh_sub_G : ∀ n : ℕ, ∀ y : X, h_star n y ⊆ G {y} n :=
    fun n y _ hx => (hK_spec y n).2.2 hx.1
  have hh_sub_M : ∀ n : ℕ, ∀ y z : X, f z < f y → h_star n y ⊆ M y z := by
    intro n y z hlt x hx
    have hyz : y ≠ z := fun h => by simp [h] at hlt
    by_contra hxM
    exact hx.2 (Set.mem_iUnion₂.mpr ⟨z, hlt, (hL_spec y z hyz).2.1 hxM⟩)
  let K_star : ℕ → X → Set X := fun n z => {y : X | z ∈ h_star n y}
  have hK_star_fin : ∀ n : ℕ, ∀ z : X, (K_star n z).Finite := by
    intro n z
    have hsub : K_star n z ⊆ f ⁻¹' ↑(Finset.range (f z + 1)) := by
      intro y hy
      simp only [Set.mem_preimage, Finset.mem_coe, Finset.mem_range, Nat.lt_succ_iff]
      by_contra hnot
      have hlt : f z < f y := Nat.lt_of_not_ge hnot
      have hyz : y ≠ z := fun h => by simp [h] at hlt
      exact hM_not_mem_cl y z hyz (subset_closure (hh_sub_M n y z hlt hy))
    exact ((Finset.finite_toSet (Finset.range (f z + 1))).preimage hf.injOn).subset hsub
  let C_star : ℕ → Set X → Set X := fun n U => (⋃ y ∈ Uᶜ, h_star n y)ᶜ
  have hC_sub : ∀ n : ℕ, ∀ U : Set X, C_star n U ⊆ U := by
    intro n U x hx
    by_contra hxU
    exact hx (Set.mem_iUnion₂.mpr ⟨x, hxU, hh_mem n x⟩)
  let ℬ : ℕ → Set (Set X) := fun n => {A : Set X | ∃ U : Set X, IsOpen U ∧ A = C_star n U}
  have hℬ_clopen : ∀ n : ℕ, ∀ A ∈ ℬ n, IsClopen A := by
    rintro n A ⟨U, hU, rfl⟩
    exact l0216_C_clopen f hf M hM_unif h_star hh_clopen hh_mem hh_sub_M n U hU
  have hℬ_cp : ∀ n : ℕ, IsClosurePreserving (ℬ n) :=
    fun n => l0216_cp h_star hh_clopen hK_star_fin n
  have hℬ_base : IsOpenBase (⋃ n : ℕ, ℬ n) := by
    refine ⟨fun B hB => ?_, fun x U hU hxU => ?_⟩
    · rcases Set.mem_iUnion.mp hB with ⟨n, hn⟩
      exact (hℬ_clopen n B hn).isOpen
    · obtain ⟨n, hn⟩ := hG_unif Uᶜ hU.isClosed_compl x (fun h => h hxU)
      refine ⟨C_star n U, Set.mem_iUnion.mpr ⟨n, ⟨U, hU, rfl⟩⟩, ?_, hC_sub n U⟩
      intro hx_union
      rcases Set.mem_iUnion₂.mp hx_union with ⟨y, hyU, hxy⟩
      exact hn (subset_closure (Set.mem_iUnion₂.mpr ⟨y, hyU, hh_sub_G n y hxy⟩))
  refine ⟨⟨hT1, hReg, ⟨⋃ n : ℕ, ℬ n, hℬ_base, ⟨ℬ, rfl, hℬ_cp⟩⟩⟩, ?_⟩
  refine Set.eq_univ_of_forall fun x O hO hxO => ?_
  obtain ⟨B, hB, hxB, hBO⟩ := hℬ_base.2 x O hO hxO
  obtain ⟨n, hn⟩ := Set.mem_iUnion.mp hB
  have hcl : IsClopen B := hℬ_clopen n B hn
  exact ⟨B, hcl.isOpen, hcl.isClosed.isOpen_compl, hxB, hBO⟩

/-! ### Clopen closure identity -/

private theorem l0216_closure_inter_clopen {X : Type} [TopologicalSpace X]
    {S H : Set X} (hH_open : IsOpen H) (hH_closed : IsClosed H) :
    closure (S ∩ H) = closure S ∩ H := by
  apply Set.Subset.antisymm
  · exact Set.subset_inter (closure_mono Set.inter_subset_left)
      ((closure_mono Set.inter_subset_right).trans hH_closed.closure_eq.subset)
  · intro z ⟨hzS, hzH⟩
    rw [mem_closure_iff]
    intro O hO hzO
    rcases mem_closure_iff.mp hzS (O ∩ H) (hO.inter hH_open) ⟨hzO, hzH⟩ with
      ⟨w, ⟨hwO, hwH⟩, hwS⟩
    exact ⟨w, hwO, hwS, hwH⟩

/-! ### Main Theorem (`L-0216`) -/

/-- Ledger `L-0216`: `Z₀ X ⊆ C_CP X ⊆ A_H X` in every `M₁` space `X : Type`,
and `C_CP X = A_H X = Set.univ` for every zero-dimensional `M₁` space and every
countable `M₃` space. -/
theorem L0216 : L0216.Stmt := by
  intro X _
  have hpart1 : IsM1 X →
      Aux.L0216.Z₀ X ⊆ Aux.L0216.C_CP X ∧
      Aux.L0216.C_CP X ⊆ Aux.L0216.A_H X ∧
      Aux.L0216.Z₀ X ∩ Aux.L0216.E_notCP X = ∅ ∧
      Aux.L0216.Z₀ X ∩ Aux.L0216.K_H X = ∅ := by
    intro hM1
    have hM3 : IsM3 X := l0216_M1_to_M3 hM1
    obtain ⟨hT1, _, ℬ, hBase, ℬseq, hℬeq, hCP⟩ := hM1
    obtain ⟨G, hG_prop, _, hG_inter, _⟩ := l0216_G_operator hM3
    have hG_sub : ∀ F : Set X, IsClosed F → ∀ n : ℕ, F ⊆ G F n :=
      fun F hF n => (hG_prop F hF n).2.1.trans (hG_prop F hF n).2.2
    have hZC : Aux.L0216.Z₀ X ⊆ Aux.L0216.C_CP X := by
      intro x hxZ
      classical
      let ClopenNhds := { H : Set X // IsOpen H ∧ IsOpen Hᶜ ∧ x ∈ H }
      have h0_ex := hxZ (G {x} 0) (hG_prop {x} isClosed_singleton 0).1
        (hG_sub {x} isClosed_singleton 0 rfl)
      let H0 : ClopenNhds :=
        ⟨Classical.choose h0_ex, (Classical.choose_spec h0_ex).1,
          (Classical.choose_spec h0_ex).2.1, (Classical.choose_spec h0_ex).2.2.1⟩
      have hstep_ex : ∀ (n : ℕ) (Hn : ClopenNhds),
          ∃ K : Set X, IsOpen K ∧ IsOpen Kᶜ ∧ x ∈ K ∧ K ⊆ Hn.val ∩ G {x} (n + 1) :=
        fun n Hn => hxZ (Hn.val ∩ G {x} (n + 1))
          (Hn.property.1.inter (hG_prop {x} isClosed_singleton (n + 1)).1)
          ⟨Hn.property.2.2, hG_sub {x} isClosed_singleton (n + 1) rfl⟩
      let Hstep (n : ℕ) (Hn : ClopenNhds) : ClopenNhds :=
        ⟨Classical.choose (hstep_ex n Hn),
          (Classical.choose_spec (hstep_ex n Hn)).1,
          (Classical.choose_spec (hstep_ex n Hn)).2.1,
          (Classical.choose_spec (hstep_ex n Hn)).2.2.1⟩
      let Hseq : ℕ → ClopenNhds := Nat.rec H0 Hstep
      let H : ℕ → Set X := fun n => (Hseq n).val
      have hH_open : ∀ n : ℕ, IsOpen (H n) := fun n => (Hseq n).property.1
      have hH_closed : ∀ n : ℕ, IsClosed (H n) :=
        fun n => isOpen_compl_iff.mp (Hseq n).property.2.1
      have hH_mem : ∀ n : ℕ, x ∈ H n := fun n => (Hseq n).property.2.2
      have hH_sub_G : ∀ n : ℕ, H n ⊆ G {x} n := by
        intro n
        cases n with
        | zero => exact (Classical.choose_spec h0_ex).2.2.2
        | succ n =>
          exact (Classical.choose_spec (hstep_ex n (Hseq n))).2.2.2.trans Set.inter_subset_right
      have hH_succ : ∀ n : ℕ, H (n + 1) ⊆ H n :=
        fun n => (Classical.choose_spec (hstep_ex n (Hseq n))).2.2.2.trans Set.inter_subset_left
      have hH_anti : ∀ {m n : ℕ}, m ≤ n → H n ⊆ H m :=
        fun hmn => antitone_nat_of_succ_le hH_succ hmn
      have hH_inter_sep : ∀ y : X, y ≠ x → ∃ N : ℕ, y ∉ H N := by
        intro y hyx
        by_contra hall
        push Not at hall
        have hy_inter : y ∈ ⋂ n : ℕ, closure (G {x} n) :=
          Set.mem_iInter.mpr fun n => subset_closure (hH_sub_G n (hall n))
        rw [← (hG_inter {x} isClosed_singleton).2] at hy_inter
        exact hyx hy_inter
      let 𝒰_n : ℕ → Set (Set X) := fun n => {U : Set X | ∃ B ∈ ℬseq n, x ∈ B ∧ U = B ∩ H n}
      let 𝒰 : Set (Set X) := ⋃ n : ℕ, 𝒰_n n
      refine ⟨𝒰, ?_, ?_, ?_, ?_⟩
      · intro U hU
        obtain ⟨n, B, hBn, _, rfl⟩ := Set.mem_iUnion.mp hU
        exact (hBase.1 B (hℬeq ▸ Set.mem_iUnion.mpr ⟨n, hBn⟩)).inter (hH_open n)
      · intro 𝒮 h𝒮
        apply Set.Subset.antisymm
        · intro y hy
          by_contra hy_not
          rcases Set.eq_empty_or_nonempty 𝒮 with rfl | ⟨U₀, hU₀⟩
          · simp at hy
          · have hx_in : x ∈ ⋃ U ∈ 𝒮, closure U := by
              obtain ⟨n₀, B₀, _, hxB₀, rfl⟩ := Set.mem_iUnion.mp (h𝒮 hU₀)
              exact Set.mem_iUnion₂.mpr ⟨B₀ ∩ H n₀, hU₀, subset_closure ⟨hxB₀, hH_mem n₀⟩⟩
            have hyx : y ≠ x := fun h => hy_not (h ▸ hx_in)
            obtain ⟨N, hyHN⟩ := hH_inter_sep y hyx
            let 𝒮_n : ℕ → Set (Set X) := fun n => 𝒮 ∩ 𝒰_n n
            have hS_sub : ⋃₀ 𝒮 ⊆ (⋃ n ∈ Finset.range N, ⋃₀ 𝒮_n n) ∪ H N := by
              intro z ⟨U, hUS, hzU⟩
              obtain ⟨n, hUn⟩ := Set.mem_iUnion.mp (h𝒮 hUS)
              rcases lt_or_ge n N with hlt | hge
              · left
                exact Set.mem_iUnion₂.mpr ⟨n, Finset.mem_range.mpr hlt, ⟨U, ⟨hUS, hUn⟩, hzU⟩⟩
              · right
                obtain ⟨B, _, _, rfl⟩ := hUn
                exact hH_anti hge hzU.2
            have hfin_closed : IsClosed (⋃ n ∈ Finset.range N, closure (⋃₀ 𝒮_n n)) :=
              (Finset.range N).finite_toSet.isClosed_biUnion fun _ _ => isClosed_closure
            have hcl_sub : closure (⋃₀ 𝒮) ⊆ (⋃ n ∈ Finset.range N, closure (⋃₀ 𝒮_n n)) ∪ H N :=
              closure_minimal
                (hS_sub.trans (Set.union_subset_union_left _
                  (Set.iUnion₂_mono fun _ _ => subset_closure)))
                (hfin_closed.union (hH_closed N))
            rcases hcl_sub hy with hy_fin | hyH
            · obtain ⟨n, _, hyn⟩ := Set.mem_iUnion₂.mp hy_fin
              let ℬ'_n : Set (Set X) := {B ∈ ℬseq n | x ∈ B ∧ B ∩ H n ∈ 𝒮_n n}
              have hSn_eq : ⋃₀ 𝒮_n n = (⋃₀ ℬ'_n) ∩ H n := by
                ext z
                constructor
                · rintro ⟨U, ⟨hUS, B, hBn, hxB, rfl⟩, hzB, hzH⟩
                  exact ⟨⟨B, ⟨hBn, hxB, ⟨hUS, ⟨B, hBn, hxB, rfl⟩⟩⟩, hzB⟩, hzH⟩
                · rintro ⟨⟨B, ⟨_, _, hmem⟩, hzB⟩, hzH⟩
                  exact ⟨B ∩ H n, hmem, hzB, hzH⟩
              rw [hSn_eq, l0216_closure_inter_clopen (hH_open n) (hH_closed n),
                hCP n ℬ'_n (fun _ hB => hB.1)] at hyn
              rcases hyn with ⟨hyB_union, hyHn⟩
              obtain ⟨B, hB', hyB_cl⟩ := Set.mem_iUnion₂.mp hyB_union
              have hyBH : y ∈ closure (B ∩ H n) := by
                rw [l0216_closure_inter_clopen (hH_open n) (hH_closed n)]
                exact ⟨hyB_cl, hyHn⟩
              exact hy_not (Set.mem_iUnion₂.mpr ⟨B ∩ H n, hB'.2.2.1, hyBH⟩)
            · exact hyHN hyH
        · exact Set.iUnion₂_subset fun U hU => closure_mono (Set.subset_sUnion_of_mem hU)
      · intro U hU
        obtain ⟨n, B, _, hxB, rfl⟩ := Set.mem_iUnion.mp hU
        exact ⟨hxB, hH_mem n⟩
      · intro O hO hxO
        obtain ⟨B, hBℬ, hxB, hBO⟩ := hBase.2 x O hO hxO
        rw [hℬeq] at hBℬ
        obtain ⟨n, hBn⟩ := Set.mem_iUnion.mp hBℬ
        exact ⟨B ∩ H n, Set.mem_iUnion.mpr ⟨n, B, hBn, hxB, rfl⟩,
          Set.inter_subset_left.trans hBO⟩
    have hCA : Aux.L0216.C_CP X ⊆ Aux.L0216.A_H X := by
      rintro a ⟨𝒰, hopen, hcp, hmem, hbase⟩
      exact ⟨𝒰, hopen, hcp, fun U hU => subset_closure (hmem U hU), hbase⟩
    refine ⟨hZC, hCA, ?_, ?_⟩
    · exact Set.eq_empty_of_forall_notMem fun x ⟨hxZ, hxE⟩ => hxE (hZC hxZ)
    · exact Set.eq_empty_of_forall_notMem fun x ⟨hxZ, hxK⟩ => hxK (hCA (hZC hxZ))
  have hpart2 : IsM1 X → Aux.L0216.Z₀ X = Set.univ →
      Aux.L0216.C_CP X = Set.univ ∧ Aux.L0216.A_H X = Set.univ := by
    intro hM1 hZ
    obtain ⟨hZC, hCA, _, _⟩ := hpart1 hM1
    exact ⟨Set.eq_univ_of_univ_subset (hZ ▸ hZC),
      Set.eq_univ_of_univ_subset (hZ ▸ hZC.trans hCA)⟩
  have hpart3 : IsM3 X → (∃ f : X → ℕ, Function.Injective f) →
      Aux.L0216.C_CP X = Set.univ ∧ Aux.L0216.A_H X = Set.univ := by
    intro hM3 hct
    obtain ⟨hM1, hZ⟩ := l0216_countable_M3_M1_and_Z0 hM3 hct
    exact hpart2 hM1 hZ
  exact ⟨hpart1, hpart2, hpart3⟩

end Proj
