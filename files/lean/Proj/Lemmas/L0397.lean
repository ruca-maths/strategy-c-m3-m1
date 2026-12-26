import Proj.Statements.L0397
import Proj.Lemmas.L0396
import Proj.Lemmas.L0186
import Proj.Lemmas.L0033

/-!
# Proof of Lemma `L-0397`

Formalizes ledger lemma `L-0397` (`C-R30-08`), the final link of the `(H15)` chain.

Ledger dependencies:
- `[L-0005]` (`aux_subspace_M3`, inlined from `L0395.lean`)
- `[L-0007]` (`Proj.L0007`)
- `[L-0009]` (inlined 4-line proof for regular closed → CP open family)
- `[L-0013]` (via `aux_T`, inlined from `L0395.lean`)
- `[L-0024]` (`Proj.L0024`)
- `[L-0033]` (`Proj.L0033`)
- `[L-0035]` (`Proj.L0035`)
- `[L-0050]` (`Proj.L0050`)
- `[L-0186]` (`Proj.L0186`)
- `[L-0270]` (`Proj.L0270`)
- `[L-0297]` (`aux_open_hasPropP` from `L0395.lean` and `aux_regClosed_hasPropP` below)
- `[L-0390]` (`Proj.L0390`)
- `[L-0391]` (`aux_T`, inlined from `L0395.lean`)
- `[L-0393]` (`Proj.L0393`)
- `[L-0396]` (`Proj.L0396`)
-/

namespace Proj

private lemma L0397.isClosed_sUnion_of_isCP {X : Type*} [TopologicalSpace X]
    {ℬ 𝒜' : Set (Set X)} (hcl : ∀ B ∈ ℬ, IsClosed B) (hcp : IsClosurePreserving ℬ)
    (hsub : 𝒜' ⊆ ℬ) : IsClosed (⋃₀ 𝒜') := by
  have heq : closure (⋃₀ 𝒜') = ⋃₀ 𝒜' := by
    rw [hcp 𝒜' hsub, Set.sUnion_eq_biUnion]
    exact Set.iUnion₂_congr fun A hA => (hcl A (hsub hA)).closure_eq
  exact heq ▸ isClosed_closure

private lemma L0397.isCP_of_isClosed_sUnion {X : Type*} [TopologicalSpace X]
    {ℬ : Set (Set X)} (hcl : ∀ B ∈ ℬ, IsClosed B)
    (hs : ∀ 𝒜' ⊆ ℬ, IsClosed (⋃₀ 𝒜')) : IsClosurePreserving ℬ := by
  intro 𝒜' hsub
  rw [(hs 𝒜' hsub).closure_eq, Set.sUnion_eq_biUnion]
  exact Set.iUnion₂_congr fun A hA => (hcl A (hsub hA)).closure_eq.symm

/-- Inline of `L-0004` + `L-0005` (from `L0395.lean`): any subspace of an `M₃` space is `M₃`. -/
private lemma L0397.aux_subspace_M3 {X : Type} [TopologicalSpace X] (Y : Set X)
    (hM3 : IsM3 X) : IsM3 Y := by
  rcases hM3 with ⟨hT1, S, hS1, hS2⟩
  let Wtilde : Set X → Set X := fun W => (closure (Y \ W))ᶜ
  have hWopen_tilde : ∀ W : Set X, IsOpen (Wtilde W) := fun _ => isClosed_closure.isOpen_compl
  have hWmono_tilde : ∀ W₁ W₂ : Set X, W₁ ⊆ W₂ → Wtilde W₁ ⊆ Wtilde W₂ := fun _ _ h12 =>
    Set.compl_subset_compl.mpr (closure_mono (Set.sdiff_subset_sdiff_right h12))
  have hWeq_tilde : ∀ W : Set X, W ⊆ Y → IsOpen (Subtype.val ⁻¹' W : Set Y) →
      Wtilde W ∩ Y = W := by
    intro W hWY hWopen
    rw [isOpen_induced_iff] at hWopen
    rcases hWopen with ⟨U, hUopen, hUeq⟩
    ext x
    constructor
    · rintro ⟨hxcl, hxY⟩
      by_contra hxnW
      exact hxcl (subset_closure ⟨hxY, hxnW⟩)
    · intro hxW
      have hxY : x ∈ Y := hWY hxW
      have hsub : Y \ W ⊆ Uᶜ := by
        rintro y ⟨hyY, hynW⟩ hyU
        have hy' : (⟨y, hyY⟩ : Y) ∈ Subtype.val ⁻¹' U := hyU
        rw [hUeq] at hy'
        exact hynW hy'
      have hcl : closure (Y \ W) ⊆ Uᶜ := closure_minimal hsub hUopen.isClosed_compl
      have hxU : (⟨x, hxY⟩ : Y) ∈ Subtype.val ⁻¹' U := by
        rw [hUeq]
        exact hxW
      exact ⟨fun hxcl => hcl hxcl hxU, hxY⟩
  have hcl_sub : ∀ A : Set Y, closure A ⊆ Subtype.val ⁻¹' closure (Subtype.val '' A) := by
    intro A
    exact closure_minimal (fun z hz => subset_closure ⟨z, hz, rfl⟩)
      (isClosed_closure.preimage continuous_subtypeVal)
  refine ⟨inferInstance, fun W n => Subtype.val ⁻¹' S (Wtilde (Subtype.val '' W)) n, ?_, ?_⟩
  · intro W hWopen
    have hWt_open : IsOpen (Wtilde (Subtype.val '' W)) := hWopen_tilde _
    rcases hS1 (Wtilde (Subtype.val '' W)) hWt_open with ⟨hSn_open, hSunion, hScl_union⟩
    have hpre_eq : Subtype.val ⁻¹' (Wtilde (Subtype.val '' W)) = W := by
      have hWeq : Wtilde (Subtype.val '' W) ∩ Y = Subtype.val '' W :=
        hWeq_tilde (Subtype.val '' W) (Subtype.coe_image_subset Y W) (by
          simpa [Subtype.val_injective.preimage_image] using hWopen)
      ext y
      constructor
      · intro hy
        have hy' : y.val ∈ Wtilde (Subtype.val '' W) ∩ Y := ⟨hy, y.property⟩
        rw [hWeq] at hy'
        rcases hy' with ⟨z, hzW, hzy⟩
        exact Subtype.ext hzy ▸ hzW
      · intro hyW
        have hy' : y.val ∈ Subtype.val '' W := ⟨y, hyW, rfl⟩
        rw [← hWeq] at hy'
        exact hy'.1
    have hUnion : W = ⋃ n : ℕ, Subtype.val ⁻¹' S (Wtilde (Subtype.val '' W)) n := by
      rw [← Set.preimage_iUnion, ← hSunion, hpre_eq]
    refine ⟨fun n => (hSn_open n).preimage continuous_subtypeVal, hUnion, ?_⟩
    apply Set.Subset.antisymm
    · intro y hy
      rw [hUnion, Set.mem_iUnion] at hy
      rcases hy with ⟨n, hn⟩
      exact Set.mem_iUnion.mpr ⟨n, subset_closure hn⟩
    · intro y hy
      rw [Set.mem_iUnion] at hy
      rcases hy with ⟨n, hyn⟩
      let S_Wn : Set X := S (Wtilde (Subtype.val '' W)) n
      have hy_cl : y.val ∈ closure S_Wn :=
        closure_mono (Set.image_preimage_subset _ _) (hcl_sub (Subtype.val ⁻¹' S_Wn) hyn)
      have hy_Wt : y.val ∈ Wtilde (Subtype.val '' W) := by
        rw [hScl_union, Set.mem_iUnion]
        exact ⟨n, hy_cl⟩
      rw [← hpre_eq]
      exact hy_Wt
  · intro W₁ W₂ _ _ h12 n
    exact Set.preimage_mono
      (hS2 _ _ (hWopen_tilde _) (hWopen_tilde _) (hWmono_tilde _ _ (Set.image_mono h12)) n)

/-- Inline of the open-subspace case of `L-0297` (from `L0395.lean`). -/
private lemma L0397.aux_open_hasPropP {X : Type} [TopologicalSpace X] {Y : Set X}
    (hY : IsOpen Y) (hP : Aux.L0393.HasPropP X) : Aux.L0393.HasPropP Y := by
  intro O' hO' p hp
  have hpcl : (p : X) ∈ closure (Subtype.val '' O') := closure_subtype.mp hp.1
  have hO : IsOpen (Subtype.val '' O') := hY.isOpenMap_subtypeVal O' hO'
  have hpnot : (p : X) ∉ Subtype.val '' O' := by
    rintro ⟨q, hq, hqp⟩
    exact hp.2 (Subtype.val_injective hqp ▸ hq)
  obtain ⟨ℬ, hcl, hcp, hnb, heq⟩ := hP _ hO p ⟨hpcl, hpnot⟩
  refine ⟨(fun B : Set X => (Subtype.val ⁻¹' B : Set Y)) '' ℬ, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨B, hB, rfl⟩
    exact (hcl B hB).preimage continuous_subtypeVal
  · refine L0397.isCP_of_isClosed_sUnion ?_ ?_
    · rintro _ ⟨B, hB, rfl⟩
      exact (hcl B hB).preimage continuous_subtypeVal
    · intro 𝒜' h𝒜'
      let 𝒜 : Set (Set X) := {B | B ∈ ℬ ∧ (Subtype.val ⁻¹' B : Set Y) ∈ 𝒜'}
      have hunion : ⋃₀ 𝒜' = (Subtype.val ⁻¹' (⋃₀ 𝒜) : Set Y) := by
        ext y
        constructor
        · rintro ⟨A, hA, hy⟩
          obtain ⟨B, hB, rfl⟩ := h𝒜' hA
          exact ⟨B, ⟨hB, hA⟩, hy⟩
        · rintro ⟨B, hB, hy⟩
          exact ⟨_, hB.2, hy⟩
      rw [hunion]
      exact (L0397.isClosed_sUnion_of_isCP hcl hcp (by rintro B ⟨hB, _⟩; exact hB)).preimage
        continuous_subtypeVal
  · intro U hU hpU
    obtain ⟨UX, hUX, hUXU⟩ := isOpen_induced_iff.mp hU
    have hpUX : (p : X) ∈ UX := by
      rw [← hUXU] at hpU
      exact hpU
    obtain ⟨B, hB, hpB, hBsub⟩ := hnb UX hUX hpUX
    refine ⟨_, ⟨B, hB, rfl⟩, hpB, ?_⟩
    intro y hy
    rw [← hUXU]
    exact hBsub hy
  · rintro _ ⟨B, hB, rfl⟩
    ext y
    have himg : Subtype.val '' ((Subtype.val ⁻¹' B : Set Y) ∩ O') =
        B ∩ (Subtype.val '' O') := by
      rw [Set.inter_comm, Set.image_inter_preimage, Set.inter_comm]
    rw [closure_subtype, himg, ← heq B hB]
    rfl

/-- Regular-closed subspace `closure Z` (with `Z` open) inherits property (P). -/
private lemma L0397.aux_clOpen_hasPropP {X : Type} [TopologicalSpace X] {Z : Set X}
    (hZ : IsOpen Z) (hP : Aux.L0393.HasPropP X) : Aux.L0393.HasPropP (closure Z) := by
  intro O' hO' p hp
  obtain ⟨U, hU, hUO'⟩ := isOpen_induced_iff.mp hO'
  let O : Set X := U ∩ Z
  have hO_open : IsOpen O := hU.inter hZ
  have hpclO : (p : X) ∈ closure O := by
    refine mem_closure_iff.mpr fun V hV hpV => ?_
    have hpV' : p ∈ Subtype.val ⁻¹' V := hpV
    obtain ⟨q, hqV, hqO'⟩ := mem_closure_iff.mp hp.1 _ (hV.preimage continuous_subtypeVal) hpV'
    have hqU : (q : X) ∈ U := by rw [← hUO'] at hqO'; exact hqO'
    obtain ⟨z, hzVU, hzZ⟩ := mem_closure_iff.mp q.property (V ∩ U) (hV.inter hU) ⟨hqV, hqU⟩
    exact ⟨z, hzVU.1, hzVU.2, hzZ⟩
  have hpnotO : (p : X) ∉ O := fun hpO =>
    hp.2 (by rw [← hUO']; exact hpO.1)
  obtain ⟨ℬ₀, hcl, hcp, hnb, heq⟩ := hP O hO_open p.val ⟨hpclO, hpnotO⟩
  refine ⟨(fun B : Set X => (Subtype.val ⁻¹' B : Set (closure Z))) '' ℬ₀, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨B, hB, rfl⟩
    exact (hcl B hB).preimage continuous_subtypeVal
  · refine L0397.isCP_of_isClosed_sUnion ?_ ?_
    · rintro _ ⟨B, hB, rfl⟩
      exact (hcl B hB).preimage continuous_subtypeVal
    · intro 𝒜' h𝒜'
      let 𝒜 : Set (Set X) := {B | B ∈ ℬ₀ ∧ (Subtype.val ⁻¹' B : Set (closure Z)) ∈ 𝒜'}
      have hunion : ⋃₀ 𝒜' = (Subtype.val ⁻¹' (⋃₀ 𝒜) : Set (closure Z)) := by
        ext y
        constructor
        · rintro ⟨A, hA, hy⟩
          obtain ⟨B, hB, rfl⟩ := h𝒜' hA
          exact ⟨B, ⟨hB, hA⟩, hy⟩
        · rintro ⟨B, hB, hy⟩
          exact ⟨_, hB.2, hy⟩
      rw [hunion]
      exact (L0397.isClosed_sUnion_of_isCP hcl hcp (by rintro B ⟨hB, _⟩; exact hB)).preimage
        continuous_subtypeVal
  · intro W hW hpW
    obtain ⟨WX, hWX, hWXW⟩ := isOpen_induced_iff.mp hW
    have hpWX : (p : X) ∈ WX := by rw [← hWXW] at hpW; exact hpW
    obtain ⟨B, hB, hpB, hBsub⟩ := hnb WX hWX hpWX
    refine ⟨_, ⟨B, hB, rfl⟩, hpB, ?_⟩
    intro y hy
    rw [← hWXW]
    exact hBsub hy
  · rintro _ ⟨B, hB, rfl⟩
    apply Set.Subset.antisymm
    · intro y hyB
      have hy_cl : (y : X) ∈ closure (B ∩ O) := by rw [← heq B hB]; exact hyB
      refine mem_closure_iff.mpr fun W hW hyW => ?_
      obtain ⟨WX, hWX, hWXW⟩ := isOpen_induced_iff.mp hW
      have hyWX : (y : X) ∈ WX := by rw [← hWXW] at hyW; exact hyW
      obtain ⟨z, hzWX, hzB, hzU, hzZ⟩ := mem_closure_iff.mp hy_cl WX hWX hyWX
      refine ⟨⟨z, subset_closure hzZ⟩, ?_, hzB, ?_⟩
      · rw [← hWXW]; exact hzWX
      · rw [← hUO']; exact hzU
    · exact closure_minimal Set.inter_subset_left ((hcl B hB).preimage continuous_subtypeVal)

/-- Inline of `L-0007` + `L-0013` + `L-0391` (from `L0395.lean`): monotone open expansion
operator `T` for a closed subset `X₁` of an `M₃` space. -/
private lemma L0397.aux_T {X : Type} [TopologicalSpace X] (hM3 : IsM3 X)
    {X₁ : Set X} (hX₁ : IsClosed X₁) :
    ∃ T : Set X → Set X,
      (∀ O : Set X, IsOpen O →
        IsOpen (T O) ∧ T O ⊆ O ∧ T O ∩ X₁ = O ∩ X₁ ∧ closure (T O) \ X₁ ⊆ O) ∧
      (∀ O O' : Set X, IsOpen O → IsOpen O' → O ⊆ O' → T O ⊆ T O') := by
  rcases hM3 with ⟨hT1, S, hS_prop, hS_mono⟩
  let G : Set X → ℕ → Set X := fun F n => (⋃ k ∈ Finset.range (n + 1), closure (S Fᶜ k))ᶜ
  have hG_open : ∀ F : Set X, ∀ n : ℕ, IsOpen (G F n) := fun F n =>
    (isClosed_biUnion_finset fun _ _ => isClosed_closure).isOpen_compl
  have hG_sup : ∀ F : Set X, IsClosed F → ∀ n : ℕ, F ⊆ G F n := by
    intro F hF n
    have hcl_sub : (⋃ k ∈ Finset.range (n + 1), closure (S Fᶜ k)) ⊆ Fᶜ :=
      (Set.iUnion₂_subset fun k _ => Set.subset_iUnion (fun k => closure (S Fᶜ k)) k).trans
        (hS_prop Fᶜ hF.isOpen_compl).2.2.symm.subset
    simpa [G, compl_compl] using Set.compl_subset_compl.mpr hcl_sub
  have hG_anti : ∀ F : Set X, ∀ m n : ℕ, m ≤ n → G F n ⊆ G F m := by
    intro F m n hmn
    refine Set.compl_subset_compl.mpr ?_
    exact Set.biUnion_subset_biUnion_left fun k hk =>
      Finset.mem_range.mpr (lt_of_lt_of_le (Finset.mem_range.mp hk) (Nat.add_le_add_right hmn 1))
  have hG_mono : ∀ F₁ F₂ : Set X, IsClosed F₁ → IsClosed F₂ → F₁ ⊆ F₂ →
      ∀ n : ℕ, G F₁ n ⊆ G F₂ n := by
    intro F₁ F₂ hF₁ hF₂ h12 n
    refine Set.compl_subset_compl.mpr (Set.iUnion₂_mono fun k _ => closure_mono ?_)
    exact hS_mono F₂ᶜ F₁ᶜ hF₂.isOpen_compl hF₁.isOpen_compl (Set.compl_subset_compl.mpr h12) k
  have hG_inter : ∀ F : Set X, IsClosed F → (⋂ n : ℕ, closure (G F n)) ⊆ F := by
    intro F hF
    rcases hS_prop Fᶜ hF.isOpen_compl with ⟨hopen, hU, _⟩
    have heach : ∀ n : ℕ, closure (G F n) ⊆ (S Fᶜ n)ᶜ := fun n =>
      (hopen n).isClosed_compl.closure_subset_iff.mpr <|
        Set.compl_subset_compl.mpr fun x hx =>
          Set.mem_biUnion (Finset.mem_range.mpr (Nat.lt_succ_self n)) (subset_closure hx)
    calc
      (⋂ n : ℕ, closure (G F n)) ⊆ ⋂ n : ℕ, (S Fᶜ n)ᶜ := Set.iInter_mono heach
      _ = (⋃ n : ℕ, S Fᶜ n)ᶜ := (Set.compl_iUnion _).symm
      _ = Fᶜᶜ := by rw [← hU]
      _ = F := compl_compl F
  let H : Set X → Set X → Set X := fun A B => ⋃ n : ℕ, G A n \ closure (G B n)
  have hH_open : ∀ A B : Set X, IsOpen (H A B) := fun A B =>
    isOpen_iUnion fun n => (hG_open A n).inter isClosed_closure.isOpen_compl
  have hH_sup : ∀ A B : Set X, IsClosed A → IsClosed B → Disjoint A B → A ⊆ H A B := by
    intro A B hA hB hAB x hxA
    have hxB : x ∉ B := Set.disjoint_left.mp hAB hxA
    have hx_not : x ∉ ⋂ n : ℕ, closure (G B n) := fun h => hxB (hG_inter B hB h)
    simp only [Set.mem_iInter, not_forall] at hx_not
    rcases hx_not with ⟨n, hxn⟩
    exact Set.mem_iUnion.mpr ⟨n, hG_sup A hA n hxA, hxn⟩
  have hH_disj : ∀ A B : Set X, Disjoint (H A B) (H B A) := by
    intro A B
    rw [Set.disjoint_left]
    intro y hy1 hy2
    rcases Set.mem_iUnion.mp hy1 with ⟨n, hyAn, hyBn⟩
    rcases Set.mem_iUnion.mp hy2 with ⟨m, hyBm, hyAm⟩
    rcases le_total n m with hnm | hmn
    · exact hyBn (subset_closure (hG_anti B n m hnm hyBm))
    · exact hyAm (subset_closure (hG_anti A m n hmn hyAn))
  have hH_cl : ∀ A B : Set X, IsClosed A → IsClosed B → Disjoint A B →
      closure (H A B) ⊆ Bᶜ := by
    intro A B hA hB hAB
    exact ((hH_open B A).isClosed_compl.closure_subset_iff.mpr
      (hH_disj A B).subset_compl_right).trans
      (Set.compl_subset_compl.mpr (hH_sup B A hB hA hAB.symm))
  have hH_mono : ∀ A B A' B' : Set X,
      IsClosed A → IsClosed B → IsClosed A' → IsClosed B' →
      A ⊆ A' → B' ⊆ B → H A B ⊆ H A' B' := by
    intro A B A' B' hA hB hA' hB' hAA' hB'B
    exact Set.iUnion_mono fun n =>
      Set.sdiff_subset_sdiff (hG_mono A A' hA hA' hAA' n)
        (closure_mono (hG_mono B' B hB' hB hB'B n))
  have hpair : ∀ O : Set X, ∀ x ∈ O, Disjoint ({x} : Set X) Oᶜ := fun O x hx =>
    Set.disjoint_singleton_left.mpr fun h => h hx
  let T : Set X → Set X := fun O => ⋃ x ∈ O ∩ X₁, H {x} Oᶜ
  have hTsub : ∀ O : Set X, IsOpen O → T O ⊆ O := by
    intro O hO
    refine Set.iUnion₂_subset fun x hx => ?_
    have hsub : H {x} Oᶜ ⊆ (Oᶜ)ᶜ :=
      subset_closure.trans (hH_cl {x} Oᶜ isClosed_singleton hO.isClosed_compl (hpair O x hx.1))
    rwa [compl_compl] at hsub
  refine ⟨T, fun O hO => ⟨?_, hTsub O hO, ?_, ?_⟩, ?_⟩
  · exact isOpen_biUnion fun x _ => hH_open {x} Oᶜ
  · refine Set.Subset.antisymm (Set.inter_subset_inter_left X₁ (hTsub O hO)) ?_
    intro x hx
    exact ⟨Set.mem_iUnion₂.mpr ⟨x, hx,
      hH_sup {x} Oᶜ isClosed_singleton hO.isClosed_compl (hpair O x hx.1) rfl⟩, hx.2⟩
  · rintro z ⟨hzcl, hzX₁⟩
    by_contra hzO
    have hzMd : Disjoint ({z} : Set X) X₁ := Set.disjoint_singleton_left.mpr hzX₁
    have hzW : z ∈ H {z} X₁ := hH_sup {z} X₁ isClosed_singleton hX₁ hzMd rfl
    have hWopen : IsOpen (H {z} X₁) := hH_open {z} X₁
    have hWT : Disjoint (H {z} X₁) (T O) := by
      refine Set.disjoint_iUnion₂_right.mpr fun x hx => ?_
      refine (hH_disj {z} X₁).mono_right ?_
      exact hH_mono {x} Oᶜ X₁ {z} isClosed_singleton hO.isClosed_compl hX₁ isClosed_singleton
        (Set.singleton_subset_iff.mpr hx.2) (Set.singleton_subset_iff.mpr hzO)
    exact Set.disjoint_left.mp (hWT.closure_right hWopen) hzW hzcl
  · intro O O' hO hO' hOO'
    refine Set.iUnion₂_subset fun x hx => ?_
    have hx' : x ∈ O' ∩ X₁ := ⟨hOO' hx.1, hx.2⟩
    refine Set.Subset.trans ?_ (Set.subset_biUnion_of_mem (u := fun x => H {x} O'ᶜ) hx')
    exact hH_mono {x} Oᶜ {x} O'ᶜ isClosed_singleton hO.isClosed_compl isClosed_singleton
      hO'.isClosed_compl Set.Subset.rfl (Set.compl_subset_compl.mpr hOO')

/-- The union of a discrete closed family is closed. -/
private lemma L0397.isClosed_sUnion_of_discrete {X : Type*} [TopologicalSpace X]
    {ℱ : Set (Set X)} (hdisc : Aux.L0023.IsDiscreteClosedFamily ℱ) : IsClosed (⋃₀ ℱ) := by
  rw [← isOpen_compl_iff]
  refine isOpen_iff_mem_nhds.mpr fun z hz => ?_
  obtain ⟨O, hO, hzO, hsub⟩ := hdisc.2 z
  by_cases hex : ∃ F ∈ ℱ, (O ∩ F).Nonempty
  · rcases hex with ⟨F, hF, hOF⟩
    refine Filter.mem_of_superset ((hO.inter (hdisc.1 F hF).isOpen_compl).mem_nhds
      ⟨hzO, fun hzF => hz ⟨F, hF, hzF⟩⟩) ?_
    rintro x ⟨hxO, hxnF⟩ ⟨F', hF', hxF'⟩
    have hEq : F' = F := hsub ⟨hF', x, hxO, hxF'⟩ ⟨hF, hOF⟩
    exact hxnF (hEq ▸ hxF')
  · refine Filter.mem_of_superset (hO.mem_nhds hzO) ?_
    rintro x hxO ⟨F, hF, hxF⟩
    exact hex ⟨F, hF, x, hxO, hxF⟩

/-- Ledger `L-0397`. -/
theorem L0397 : L0397.Stmt := by
  classical
  intro X _ hM3 hP
  have hT3 : T1Space X ∧ RegularSpace X := L0002 X hM3
  have : T1Space X := hT3.1
  have : RegularSpace X := hT3.2
  -- Part (a)
  have hpartA : ∀ M : Set X, IsClosed M →
      ∃ 𝒬 : Set (Set X),
        (∀ Q ∈ 𝒬, Q = closure (interior Q)) ∧
        IsClosurePreserving 𝒬 ∧
        (∀ Q ∈ 𝒬, M ⊆ interior Q) ∧
        (∀ U : Set X, IsOpen U → M ⊆ U → ∃ Q ∈ 𝒬, Q ⊆ U) := by
    intro M hM
    -- Step 1: CP closed neighborhood base `ℬ` of `M` from `L-0270`(3).
    obtain ⟨ℬ, hℬ_cl, hℬ_cp, hℬ_int, hℬ_base⟩ := (L0270 X hM3 M hM).2.2
    -- Step 2: σ-discrete closed cover `ℱseq` adapted to `ℬ` from `L-0050`.
    obtain ⟨ℱstar, V_L50, -, -, ⟨ℱseq, hℱstar_eq, hℱseq_disc, -⟩, hcov, -, -, hadapt⟩ :=
      L0050 X hM3 ℬ hℬ_cl hℬ_cp
    have hS_cl : ∀ k : ℕ, IsClosed (⋃₀ ℱseq k) := fun k =>
      L0397.isClosed_sUnion_of_discrete (hℱseq_disc k)
    have hcov_seq : (⋃ n : ℕ, ⋃₀ ℱseq n) = Set.univ := by
      ext x
      simp only [Set.mem_iUnion, Set.mem_univ, iff_true]
      have hx : x ∈ ⋃₀ ℱstar := by rw [hcov]; trivial
      rcases hx with ⟨F, hF, hxF⟩
      rw [hℱstar_eq, Set.mem_iUnion] at hF
      rcases hF with ⟨n, hFn⟩
      exact ⟨n, F, hFn, hxF⟩
    let X' : ℕ → Set X := fun n => ⋃₀ ℱseq n \ ⋃ k < n, ⋃₀ ℱseq k
    have hX'_pw : Pairwise (fun i j => Disjoint (X' i) (X' j)) := by
      intro i j hij
      rw [Set.disjoint_left]
      intro x hxi hxj
      rcases lt_or_gt_of_ne hij with hlt | hgt
      · exact hxj.2 (Set.mem_iUnion₂.mpr ⟨i, hlt, hxi.1⟩)
      · exact hxi.2 (Set.mem_iUnion₂.mpr ⟨j, hgt, hxj.1⟩)
    have hX'_cov : (⋃ n : ℕ, X' n) = Set.univ := by
      ext x
      simp only [Set.mem_iUnion, Set.mem_univ, iff_true]
      have hex : ∃ n : ℕ, x ∈ ⋃₀ ℱseq n := by
        have hx : x ∈ ⋃ n : ℕ, ⋃₀ ℱseq n := by rw [hcov_seq]; trivial
        exact Set.mem_iUnion.mp hx
      refine ⟨Nat.find hex, Nat.find_spec hex, ?_⟩
      simp only [Set.mem_iUnion, not_exists]
      exact fun k hk => Nat.find_min hex hk
    have hX'_le_eq : ∀ n : ℕ, (⋃ t ≤ n, X' t) = (⋃ t ≤ n, ⋃₀ ℱseq t) := by
      intro n
      apply Set.Subset.antisymm
      · exact Set.iUnion₂_mono fun t _ => Set.sdiff_subset
      · intro x hx
        rcases Set.mem_iUnion₂.mp hx with ⟨t, ht, hxt⟩
        have hex : ∃ k : ℕ, x ∈ ⋃₀ ℱseq k := ⟨t, hxt⟩
        refine Set.mem_iUnion₂.mpr ⟨Nat.find hex, (Nat.find_min' hex hxt).trans ht,
          Nat.find_spec hex, ?_⟩
        simp only [Set.mem_iUnion, not_exists]
        exact fun k hk => Nat.find_min hex hk
    have hX'_le_cl : ∀ n : ℕ, IsClosed (⋃ t ≤ n, X' t) := by
      intro n
      rw [hX'_le_eq n]
      have heq : (⋃ t ≤ n, ⋃₀ ℱseq t) = (⋃ t ∈ Finset.Iic n, ⋃₀ ℱseq t) := by
        ext x; simp [Finset.mem_Iic]
      rw [heq]
      exact isClosed_biUnion_finset fun t _ => hS_cl t
    let Zseq : ℕ → Set X := fun n => interior (X' n)
    let Z : Set X := ⋃ n : ℕ, Zseq n
    have hZ_open : IsOpen Z := isOpen_iUnion fun _ => isOpen_interior
    let Y : Set X := (closure Z)ᶜ
    have hY_open : IsOpen Y := isClosed_closure.isOpen_compl
    -- Step 3: partition `Xseq` of `↥Y` satisfies hypotheses of `L-0396`.
    let Xseq : ℕ → Set Y := fun n => Subtype.val ⁻¹' X' n
    have hXseq_cov : (⋃ n : ℕ, Xseq n) = Set.univ := by
      rw [← Set.preimage_iUnion, hX'_cov, Set.preimage_univ]
    have hXseq_pw : Pairwise (fun i j => Disjoint (Xseq i) (Xseq j)) := fun _ _ hij =>
      (hX'_pw hij).preimage Subtype.val
    have hXseq_le_cl : ∀ n : ℕ, IsClosed (⋃ t ≤ n, Xseq t) := by
      intro n
      have heq : (⋃ t ≤ n, Xseq t) = Subtype.val ⁻¹' (⋃ t ≤ n, X' t) := by
        ext y; simp [Xseq]
      rw [heq]
      exact (hX'_le_cl n).preimage continuous_subtypeVal
    have hXseq_dense : ∀ n : ℕ, Xseq n ⊆ closure (⋃ t ≤ n, Xseq t)ᶜ := by
      intro n y hy
      by_contra hnot
      rw [mem_closure_iff] at hnot
      push Not at hnot
      obtain ⟨N', hN'_open, hyN', hN'_disj⟩ := hnot
      let N : Set X := Subtype.val '' N'
      have hN_open : IsOpen N := hY_open.isOpenMap_subtypeVal N' hN'_open
      have hK_cl : IsClosed (⋃ k < n, ⋃₀ ℱseq k) := by
        have heq : (⋃ k < n, ⋃₀ ℱseq k) = (⋃ k ∈ Finset.range n, ⋃₀ ℱseq k) := by
          ext x; simp [Finset.mem_range]
        rw [heq]
        exact isClosed_biUnion_finset fun k _ => hS_cl k
      let N₀ : Set X := N \ ⋃ k < n, ⋃₀ ℱseq k
      have hN₀_open : IsOpen N₀ := hN_open.sdiff hK_cl
      have hyN₀ : y.val ∈ N₀ := ⟨⟨y, hyN', rfl⟩, hy.2⟩
      have hN₀_sub : N₀ ⊆ X' n := by
        rintro x ⟨⟨z, hzN', rfl⟩, hxnK⟩
        have hz_le : z ∈ ⋃ t ≤ n, Xseq t := by
          by_contra hzc
          exact Set.eq_empty_iff_forall_notMem.mp hN'_disj z ⟨hzN', hzc⟩
        have hzx : z.val ∈ ⋃ t ≤ n, ⋃₀ ℱseq t := by
          rw [← hX'_le_eq n]
          rcases Set.mem_iUnion₂.mp hz_le with ⟨t, ht, hzt⟩
          exact Set.mem_iUnion₂.mpr ⟨t, ht, hzt⟩
        rcases Set.mem_iUnion₂.mp hzx with ⟨t, ht, hzt⟩
        have hteq : t = n := by
          by_contra hne
          exact hxnK (Set.mem_iUnion₂.mpr ⟨t, lt_of_le_of_ne ht hne, hzt⟩)
        subst hteq
        exact ⟨hzt, hxnK⟩
      have hyZ : y.val ∈ Z :=
        Set.mem_iUnion.mpr ⟨n, interior_maximal hN₀_sub hN₀_open hyN₀⟩
      exact y.property (subset_closure hyZ)
    -- Step 4: `closure Z` is `M₃` with property (P); apply `L-0393` for `M₀ := closure Z \ Z`.
    have hM3_clZ : IsM3 (closure Z) := L0397.aux_subspace_M3 (closure Z) hM3
    have hP_clZ : Aux.L0393.HasPropP (closure Z) := L0397.aux_clOpen_hasPropP hZ_open hP
    let M₀ : Set (closure Z) := Subtype.val ⁻¹' Zᶜ
    have hM₀_cl : IsClosed M₀ := hZ_open.isClosed_compl.preimage continuous_subtypeVal
    have hM₀_dense : Dense M₀ᶜ := by
      intro y
      refine mem_closure_iff.mpr fun W hW hyW => ?_
      obtain ⟨WX, hWX, hWXW⟩ := isOpen_induced_iff.mp hW
      have hyWX : (y : X) ∈ WX := by rw [← hWXW] at hyW; exact hyW
      obtain ⟨z, hzWX, hzZ⟩ := mem_closure_iff.mp y.property WX hWX hyWX
      exact ⟨⟨z, subset_closure hzZ⟩, by rw [← hWXW]; exact hzWX, by simp [M₀, hzZ]⟩
    let M₀_of : Set X → Set (closure Z) := fun B => (Subtype.val ⁻¹' B : Set (closure Z)) ∩ M₀
    let ℬ_M₀ : Set (Set (closure Z)) := M₀_of '' ℬ
    have hℬM₀_sub : ∀ C ∈ ℬ_M₀, C ⊆ M₀ := by
      rintro _ ⟨B, _, rfl⟩
      exact Set.inter_subset_right
    have hℬM₀_cl : ∀ C ∈ ℬ_M₀, IsClosed C := by
      rintro _ ⟨B, hB, rfl⟩
      exact ((hℬ_cl B hB).preimage continuous_subtypeVal).inter hM₀_cl
    have hℬM₀_cp : IsClosurePreserving ℬ_M₀ := by
      refine L0397.isCP_of_isClosed_sUnion hℬM₀_cl ?_
      intro 𝒜' h𝒜'
      let 𝒜 : Set (Set X) := {B | B ∈ ℬ ∧ M₀_of B ∈ 𝒜'}
      have hunion : ⋃₀ 𝒜' = (Subtype.val ⁻¹' (⋃₀ 𝒜) : Set (closure Z)) ∩ M₀ := by
        ext y
        constructor
        · rintro ⟨A, hA, hy⟩
          obtain ⟨B, hB, rfl⟩ := h𝒜' hA
          exact ⟨⟨B, ⟨hB, hA⟩, hy.1⟩, hy.2⟩
        · rintro ⟨⟨B, hB, hyB⟩, hyM⟩
          exact ⟨M₀_of B, hB.2, hyB, hyM⟩
      rw [hunion]
      exact ((L0397.isClosed_sUnion_of_isCP hℬ_cl hℬ_cp
        (by rintro B ⟨hB, _⟩; exact hB)).preimage continuous_subtypeVal).inter hM₀_cl
    obtain ⟨𝒲₀, h𝒲₀_cl, h𝒲₀_cp, h𝒲₀_prop, h𝒲₀_base⟩ :=
      L0393 (closure Z) hM3_clZ hP_clZ M₀ hM₀_cl hM₀_dense ℬ_M₀ hℬM₀_sub hℬM₀_cl hℬM₀_cp
    -- Step 5: `Δ := {(B₁, B₂) ∈ ℬ × ℬ | B₁ ⊆ interior B₂}`, choose `W₁ δ`, define `E δ`.
    let Δ : Set (Set X × Set X) := {δ | δ.1 ∈ ℬ ∧ δ.2 ∈ ℬ ∧ δ.1 ⊆ interior δ.2}
    have hW₁_exists : ∀ δ : Δ, ∃ W ∈ 𝒲₀ (M₀_of δ.val.1),
        W ⊆ Subtype.val ⁻¹' interior δ.val.2 := by
      intro δ
      refine h𝒲₀_base (M₀_of δ.val.1) ⟨δ.val.1, δ.property.1, rfl⟩
        (Subtype.val ⁻¹' interior δ.val.2) (isOpen_interior.preimage continuous_subtypeVal) ?_
      intro y hy
      exact δ.property.2.2 hy.1
    let W₁_of : Δ → Set (closure Z) := fun δ => Classical.choose (hW₁_exists δ)
    have hW₁_mem : ∀ δ : Δ, W₁_of δ ∈ 𝒲₀ (M₀_of δ.val.1) := fun δ =>
      (Classical.choose_spec (hW₁_exists δ)).1
    have hW₁_sub : ∀ δ : Δ, W₁_of δ ⊆ Subtype.val ⁻¹' interior δ.val.2 := fun δ =>
      (Classical.choose_spec (hW₁_exists δ)).2
    have hclZ_emb : Topology.IsClosedEmbedding (Subtype.val : closure Z → X) :=
      isClosed_closure.isClosedEmbedding_subtypeVal
    let E : Δ → Set X := fun δ => (δ.val.1 ∩ closure Z) ∪ (Subtype.val '' W₁_of δ)
    have hE_cl : ∀ δ : Δ, IsClosed (E δ) := fun δ =>
      ((hℬ_cl δ.val.1 δ.property.1).inter isClosed_closure).union
        (hclZ_emb.isClosed_iff_image_isClosed.mp
          (h𝒲₀_cl (M₀_of δ.val.1) ⟨δ.val.1, δ.property.1, rfl⟩ (W₁_of δ) (hW₁_mem δ)))
    have hE_cp : IsClosurePreserving (Set.range E) := by
      refine L0397.isCP_of_isClosed_sUnion (by rintro _ ⟨δ, rfl⟩; exact hE_cl δ) ?_
      intro 𝒜' h𝒜'
      let J : Set Δ := {δ | E δ ∈ 𝒜'}
      have hunion : ⋃₀ 𝒜' =
          (⋃₀ ((fun δ : Δ => δ.val.1) '' J) ∩ closure Z) ∪
          (Subtype.val '' ⋃₀ (W₁_of '' J)) := by
        ext x
        constructor
        · rintro ⟨A, hA, hxA⟩
          obtain ⟨δ, rfl⟩ := h𝒜' hA
          rcases hxA with ⟨hx1, hxcl⟩ | ⟨y, hyW, rfl⟩
          · exact Or.inl ⟨⟨δ.val.1, ⟨δ, hA, rfl⟩, hx1⟩, hxcl⟩
          · exact Or.inr ⟨y, ⟨W₁_of δ, ⟨δ, hA, rfl⟩, hyW⟩, rfl⟩
        · rintro (⟨⟨B, ⟨δ, hδJ, rfl⟩, hxB⟩, hxcl⟩ | ⟨y, ⟨W, ⟨δ, hδJ, rfl⟩, hyW⟩, rfl⟩)
          · exact ⟨E δ, hδJ, Or.inl ⟨hxB, hxcl⟩⟩
          · exact ⟨E δ, hδJ, Or.inr ⟨y, hyW, rfl⟩⟩
      rw [hunion]
      refine IsClosed.union ?_ ?_
      · exact (L0397.isClosed_sUnion_of_isCP hℬ_cl hℬ_cp
          (by rintro _ ⟨δ, _, rfl⟩; exact δ.property.1)).inter isClosed_closure
      · refine hclZ_emb.isClosed_iff_image_isClosed.mp ?_
        refine L0397.isClosed_sUnion_of_isCP ?_ h𝒲₀_cp ?_
        · intro W hW
          rcases Set.mem_iUnion₂.mp hW with ⟨C, hC, hWC⟩
          exact h𝒲₀_cl C hC W hWC
        · rintro _ ⟨δ, _, rfl⟩
          exact Set.mem_iUnion₂.mpr ⟨M₀_of δ.val.1, ⟨δ.val.1, δ.property.1, rfl⟩, hW₁_mem δ⟩
    have hE_sub : ∀ δ : Δ, E δ ⊆ closure Z ∩ interior δ.val.2 := by
      intro δ x hx
      rcases hx with ⟨hx1, hxcl⟩ | ⟨y, hyW, rfl⟩
      · exact ⟨hxcl, δ.property.2.2 hx1⟩
      · exact ⟨y.property, hW₁_sub δ hyW⟩
    have hE_M₀ : ∀ δ : Δ, E δ ∩ Zᶜ = (Subtype.val '' W₁_of δ) ∩ Zᶜ := by
      intro δ
      apply Set.Subset.antisymm
      · rintro x ⟨hxE, hxZc⟩
        rcases hxE with ⟨hx1, hxcl⟩ | hxW
        · refine ⟨⟨⟨x, hxcl⟩, ?_, rfl⟩, hxZc⟩
          exact (h𝒲₀_prop (M₀_of δ.val.1) ⟨δ.val.1, δ.property.1, rfl⟩ (W₁_of δ)
            (hW₁_mem δ)).1 ⟨hx1, hxZc⟩
        · exact ⟨hxW, hxZc⟩
      · rintro x ⟨hxW, hxZc⟩
        exact ⟨Or.inr hxW, hxZc⟩
    -- Step 6: `L-0186` gives σ-closed-discrete `D' k ⊆ closure Z` dense in each `E δ`.
    obtain ⟨D', hD'_prop, hD'_sub, hD'_dense⟩ :=
      L0186 X hM3 (Set.range E) (by rintro _ ⟨δ, rfl⟩; exact hE_cl δ) hE_cp (closure Z)
    let D : ℕ → Set X := fun n => D' n \ ⋃ k < n, D' k
    have hD_pw : Pairwise (fun i j => Disjoint (D i) (D j)) := by
      intro i j hij
      rw [Set.disjoint_left]
      intro x hxi hxj
      rcases lt_or_gt_of_ne hij with hlt | hgt
      · exact hxj.2 (Set.mem_iUnion₂.mpr ⟨i, hlt, hxi.1⟩)
      · exact hxi.2 (Set.mem_iUnion₂.mpr ⟨j, hgt, hxj.1⟩)
    let D_all : Set X := ⋃ n : ℕ, D n
    have hD_eq : D_all = ⋃ n : ℕ, D' n := by
      ext x
      constructor
      · intro hx
        rcases Set.mem_iUnion.mp hx with ⟨n, hn⟩
        exact Set.mem_iUnion.mpr ⟨n, hn.1⟩
      · intro hx
        have hex : ∃ n : ℕ, x ∈ D' n := Set.mem_iUnion.mp hx
        refine Set.mem_iUnion.mpr ⟨Nat.find hex, Nat.find_spec hex, ?_⟩
        simp only [Set.mem_iUnion, not_exists]
        exact fun k hk => Nat.find_min hex hk
    have hE_dense_D : ∀ δ : Δ, closure (E δ ∩ D_all) = E δ := by
      intro δ
      rw [hD_eq, hD'_dense (E δ) ⟨δ, rfl⟩]
      have hsub : E δ ∩ closure Z = E δ :=
        Set.inter_eq_left.mpr fun x hx => (hE_sub δ hx).1
      rw [hsub, (hE_cl δ).closure_eq]
    -- Step 7: `L-0007`, `L-0024`, regularity → open sets `O_of p` for `p ∈ D_all ∩ Z`.
    obtain ⟨G, hG1, hG2, hG3, hG4⟩ := L0007 X hM3
    have hU_exists : ∀ n : ℕ, ∃ U : D n → Set X,
        (∀ p : D n, IsOpen (U p)) ∧
        (∀ z : X, ∃ O' : Set X, IsOpen O' ∧ z ∈ O' ∧
          {p : D n | (O' ∩ U p).Nonempty}.Subsingleton) ∧
        (∀ p : D n, ({p.val} : Set X) ⊆ U p ∧ U p ⊆ Set.univ) := by
      intro n
      refine L0024 X hM3 (D n) (fun p => {p.val}) (fun _ => Set.univ)
        (fun _ => isClosed_singleton) ?_ (fun _ => isOpen_univ) (fun _ => Set.subset_univ _)
      intro z
      by_cases hz : z ∈ D' n
      · have : DiscreteTopology (D' n) := (hD'_prop n).2
        have hopen_s : IsOpen ({(⟨z, hz⟩ : D' n)} : Set (D' n)) := isOpen_discrete _
        obtain ⟨O, hO, hOeq⟩ := isOpen_induced_iff.mp hopen_s
        refine ⟨O, hO, ?_, ?_⟩
        · have : (⟨z, hz⟩ : D' n) ∈ Subtype.val ⁻¹' O := by rw [hOeq]; rfl
          exact this
        · intro p hp q hq
          rcases hp with ⟨_, hpO, rfl⟩
          rcases hq with ⟨_, hqO, rfl⟩
          have hp' : (⟨p.val, p.property.1⟩ : D' n) ∈ Subtype.val ⁻¹' O := hpO
          have hq' : (⟨q.val, q.property.1⟩ : D' n) ∈ Subtype.val ⁻¹' O := hqO
          rw [hOeq] at hp' hq'
          exact Subtype.ext ((congrArg Subtype.val hp').trans (congrArg Subtype.val hq').symm)
      · refine ⟨(D' n)ᶜ, (hD'_prop n).1.isOpen_compl, hz, ?_⟩
        intro p hp
        rcases hp with ⟨_, hpO, rfl⟩
        exact absurd p.property.1 hpO
    let U_n : ∀ n : ℕ, D n → Set X := fun n => Classical.choose (hU_exists n)
    have hU_n_open : ∀ n (p : D n), IsOpen (U_n n p) := fun n =>
      (Classical.choose_spec (hU_exists n)).1
    have hU_n_disc : ∀ n (z : X), ∃ O' : Set X, IsOpen O' ∧ z ∈ O' ∧
        {p : D n | (O' ∩ U_n n p).Nonempty}.Subsingleton := fun n =>
      (Classical.choose_spec (hU_exists n)).2.1
    have hU_n_mem : ∀ n (p : D n), p.val ∈ U_n n p := fun n p =>
      ((Classical.choose_spec (hU_exists n)).2.2 p).1 rfl
    let ι : Type := ↥(D_all ∩ Z)
    let n_of : ι → ℕ := fun p => Classical.choose (Set.mem_iUnion.mp p.property.1)
    have hn_of : ∀ p : ι, p.val ∈ D (n_of p) := fun p =>
      Classical.choose_spec (Set.mem_iUnion.mp p.property.1)
    let m_of : ι → ℕ := fun p => Classical.choose (Set.mem_iUnion.mp p.property.2)
    have hm_of : ∀ p : ι, p.val ∈ Zseq (m_of p) := fun p =>
      Classical.choose_spec (Set.mem_iUnion.mp p.property.2)
    have hp_sUnion : ∀ p : ι, p.val ∈ ⋃₀ ℱseq (m_of p) := fun p =>
      (interior_subset (hm_of p)).1
    let F_of : ι → Set X := fun p => Classical.choose (hp_sUnion p)
    have hF_of_mem : ∀ p : ι, F_of p ∈ ℱseq (m_of p) := fun p =>
      (Classical.choose_spec (hp_sUnion p)).1
    have hF_of_pt : ∀ p : ι, p.val ∈ F_of p := fun p =>
      (Classical.choose_spec (hp_sUnion p)).2
    let V_of : ι → Set X := fun p => F_of p ∩ Zseq (m_of p)
    have hV_of_open : ∀ p : ι, IsOpen (V_of p) := by
      intro p
      refine isOpen_iff_mem_nhds.mpr fun x hx => ?_
      obtain ⟨O, hO, hxO, hsub⟩ := (hℱseq_disc (m_of p)).2 x
      refine Filter.mem_of_superset ((hO.inter isOpen_interior).mem_nhds ⟨hxO, hx.2⟩) ?_
      rintro y ⟨hyO, hyZ⟩
      obtain ⟨F', hF', hyF'⟩ := (interior_subset hyZ).1
      have hEq : F' = F_of p := hsub ⟨hF', y, hyO, hyF'⟩ ⟨hF_of_mem p, x, hxO, hx.1⟩
      exact ⟨hEq ▸ hyF', hyZ⟩
    let U_of : ι → Set X := fun p => U_n (n_of p) ⟨p.val, hn_of p⟩
    have hU_of_open : ∀ p : ι, IsOpen (U_of p) := fun p => hU_n_open (n_of p) ⟨p.val, hn_of p⟩
    have hO_exists : ∀ p : ι, ∃ O : Set X, IsOpen O ∧ p.val ∈ O ∧
        closure O ⊆ U_of p ∩ G {p.val} (n_of p) ∩ V_of p := by
      intro p
      have hW_open : IsOpen (U_of p ∩ G {p.val} (n_of p) ∩ V_of p) :=
        ((hU_of_open p).inter (hG1 {p.val} isClosed_singleton (n_of p)).1).inter (hV_of_open p)
      have hpW : p.val ∈ U_of p ∩ G {p.val} (n_of p) ∩ V_of p := by
        refine ⟨⟨hU_n_mem (n_of p) ⟨p.val, hn_of p⟩, ?_⟩, hF_of_pt p, hm_of p⟩
        exact (hG1 {p.val} isClosed_singleton (n_of p)).2.2
          ((hG1 {p.val} isClosed_singleton (n_of p)).2.1 rfl)
      obtain ⟨K, hK_nhds, hK_cl, hK_sub⟩ :=
        exists_mem_nhds_isClosed_subset (hW_open.mem_nhds hpW)
      exact ⟨interior K, isOpen_interior, mem_interior_iff_mem_nhds.mpr hK_nhds,
        (closure_minimal interior_subset hK_cl).trans hK_sub⟩
    let O_of : ι → Set X := fun p => Classical.choose (hO_exists p)
    have hO_of_open : ∀ p : ι, IsOpen (O_of p) := fun p => (Classical.choose_spec (hO_exists p)).1
    have hO_of_mem : ∀ p : ι, p.val ∈ O_of p := fun p => (Classical.choose_spec (hO_exists p)).2.1
    have hO_of_cl : ∀ p : ι, closure (O_of p) ⊆ U_of p ∩ G {p.val} (n_of p) ∩ V_of p := fun p =>
      (Classical.choose_spec (hO_exists p)).2.2
    -- Locally finite property of `{U_of p : n_of p = m}` for each `m`.
    have hU_lf : ∀ m : ℕ, LocallyFinite (fun p : {p : ι // n_of p = m} => U_of p.val) := by
      intro m z
      obtain ⟨O', hO', hzO', hsub⟩ := hU_n_disc m z
      refine ⟨O', hO'.mem_nhds hzO', ?_⟩
      have hU_eq : ∀ (r : ι) (hr : n_of r = m) (hrm : r.val ∈ D m),
          U_of r = U_n m ⟨r.val, hrm⟩ := fun r hr hrm => by
        cases hr; rfl
      refine Set.Subsingleton.finite fun p hp q hq => ?_
      have hmem_of : ∀ (r : ι), n_of r = m → r.val ∈ D m := fun r hr => by
        cases hr; exact hn_of r
      have hp_mem : p.val.val ∈ D m := hmem_of p.val p.property
      have hq_mem : q.val.val ∈ D m := hmem_of q.val q.property
      have hp' : (⟨p.val.val, hp_mem⟩ : D m) ∈
          {r : D m | (O' ∩ U_n m r).Nonempty} := by
        change (O' ∩ U_n m ⟨p.val.val, hp_mem⟩).Nonempty
        rw [← hU_eq p.val p.property hp_mem, Set.inter_comm]
        exact hp
      have hq' : (⟨q.val.val, hq_mem⟩ : D m) ∈
          {r : D m | (O' ∩ U_n m r).Nonempty} := by
        change (O' ∩ U_n m ⟨q.val.val, hq_mem⟩).Nonempty
        rw [← hU_eq q.val q.property hq_mem, Set.inter_comm]
        exact hq
      have hEq : p.val.val = q.val.val := congrArg (Subtype.val : D m → X) (hsub hp' hq')
      exact Subtype.ext (Subtype.ext hEq)
    -- Step 8: define `R δ` and verify CP closedness, bounds, and regular closedness.
    let R : Δ → Set X := fun δ => E δ ∪ ⋃ (p : ι) (_ : p.val ∈ E δ), closure (O_of p)
    have hR_union_cl : ∀ J : Set Δ, IsClosed (⋃ δ ∈ J, R δ) := by
      intro J
      let K : Set X := ⋃ δ ∈ J, E δ
      have hK_cl : IsClosed K := by
        have heq : K = ⋃₀ (E '' J) := by
          ext x
          simp only [K, Set.mem_iUnion, Set.mem_sUnion, Set.mem_image]
          constructor
          · rintro ⟨δ, hδ, hx⟩; exact ⟨E δ, ⟨δ, hδ, rfl⟩, hx⟩
          · rintro ⟨_, ⟨δ, hδ, rfl⟩, hx⟩; exact ⟨δ, hδ, hx⟩
        rw [heq]
        exact L0397.isClosed_sUnion_of_isCP (by rintro _ ⟨δ, rfl⟩; exact hE_cl δ) hE_cp
          (by rintro _ ⟨δ, _, rfl⟩; exact ⟨δ, rfl⟩)
      let J' : Set ι := {p | p.val ∈ K}
      have heq : (⋃ δ ∈ J, R δ) = K ∪ ⋃ p ∈ J', closure (O_of p) := by
        ext x
        constructor
        · intro hx
          rcases Set.mem_iUnion₂.mp hx with ⟨δ, hδ, hxE | hxO⟩
          · exact Or.inl (Set.mem_iUnion₂.mpr ⟨δ, hδ, hxE⟩)
          · rcases Set.mem_iUnion₂.mp hxO with ⟨p, hpE, hxp⟩
            exact Or.inr (Set.mem_iUnion₂.mpr ⟨p, Set.mem_iUnion₂.mpr ⟨δ, hδ, hpE⟩, hxp⟩)
        · rintro (hxK | hxO)
          · rcases Set.mem_iUnion₂.mp hxK with ⟨δ, hδ, hxE⟩
            exact Set.mem_iUnion₂.mpr ⟨δ, hδ, Or.inl hxE⟩
          · rcases Set.mem_iUnion₂.mp hxO with ⟨p, hpK, hxp⟩
            rcases Set.mem_iUnion₂.mp hpK with ⟨δ, hδ, hpE⟩
            exact Set.mem_iUnion₂.mpr ⟨δ, hδ, Or.inr (Set.mem_iUnion₂.mpr ⟨p, hpE, hxp⟩)⟩
      rw [heq]
      exact L0390 X hM3 G ⟨hG1, hG2, hG3, hG4⟩ ι n_of
        (fun p => {p.val}) U_of (fun p => closure (O_of p))
        (fun _ => isClosed_singleton) hU_of_open (fun _ => isClosed_closure)
        (fun p => (hO_of_cl p).trans Set.inter_subset_left) hU_lf
        K hK_cl J' (fun p hp => Set.singleton_subset_iff.mpr hp)
    have hR_cl : ∀ δ : Δ, IsClosed (R δ) := by
      intro δ
      have h := hR_union_cl {δ}
      simpa using h
    have hR_cp : IsClosurePreserving (Set.range R) := by
      refine L0397.isCP_of_isClosed_sUnion (by rintro _ ⟨δ, rfl⟩; exact hR_cl δ) ?_
      intro 𝒜' h𝒜'
      let J : Set Δ := {δ | R δ ∈ 𝒜'}
      have heq : ⋃₀ 𝒜' = ⋃ δ ∈ J, R δ := by
        ext x
        constructor
        · rintro ⟨A, hA, hx⟩
          obtain ⟨δ, rfl⟩ := h𝒜' hA
          exact Set.mem_iUnion₂.mpr ⟨δ, hA, hx⟩
        · intro hx
          rcases Set.mem_iUnion₂.mp hx with ⟨δ, hδ, hx⟩
          exact ⟨R δ, hδ, hx⟩
      rw [heq]
      exact hR_union_cl J
    have hR_sub : ∀ δ : Δ, R δ ⊆ closure Z ∩ δ.val.2 := by
      intro δ x hx
      rcases hx with hxE | hxO
      · exact ⟨(hE_sub δ hxE).1, interior_subset (hE_sub δ hxE).2⟩
      · rcases Set.mem_iUnion₂.mp hxO with ⟨p, hpE, hxp⟩
        have hxcl_V : x ∈ closure (V_of p) :=
          (hO_of_cl p hxp).2 |> fun hxV => subset_closure hxV
        have hV_Z : V_of p ⊆ Z := fun z hz => Set.mem_iUnion.mpr ⟨m_of p, hz.2⟩
        have hV_B2 : V_of p ⊆ δ.val.2 := by
          have hF_mem : F_of p ∈ ℱstar := by
            rw [hℱstar_eq]
            exact Set.mem_iUnion.mpr ⟨m_of p, hF_of_mem p⟩
          have hne : (F_of p ∩ δ.val.2).Nonempty :=
            ⟨p.val, hF_of_pt p, interior_subset (hE_sub δ hpE).2⟩
          exact Set.inter_subset_left.trans ((hadapt (F_of p) hF_mem δ.val.2 δ.property.2.1).1 hne)
        refine ⟨closure_mono hV_Z hxcl_V, ?_⟩
        exact closure_minimal hV_B2 (hℬ_cl δ.val.2 δ.property.2.1) hxcl_V
    have hR_reg : ∀ δ : Δ, R δ = closure (interior (R δ)) := by
      intro δ
      apply Set.Subset.antisymm
      · intro x hx
        rcases hx with hxE | hxO
        · rw [← hE_dense_D δ] at hxE
          refine closure_minimal ?_ isClosed_closure hxE
          rintro q ⟨hqE, hqD⟩
          by_cases hqZ : q ∈ Z
          · let q' : ι := ⟨q, hqD, hqZ⟩
            have hOq_sub : O_of q' ⊆ R δ := fun z hz =>
              Or.inr (Set.mem_iUnion₂.mpr ⟨q', hqE, subset_closure hz⟩)
            exact subset_closure (interior_maximal hOq_sub (hO_of_open q') (hO_of_mem q'))
          · have hqW : q ∈ Subtype.val '' W₁_of δ := ((hE_M₀ δ).subset ⟨hqE, hqZ⟩).1
            obtain ⟨q', hq'W, rfl⟩ := hqW
            have hq'cl : q' ∈ closure (interior (W₁_of δ)) := by
              have heq := (h𝒲₀_prop (M₀_of δ.val.1) ⟨δ.val.1, δ.property.1, rfl⟩
                (W₁_of δ) (hW₁_mem δ)).2
              have hq'M : q' ∈ M₀ := hqZ
              have : q' ∈ W₁_of δ ∩ M₀ := ⟨hq'W, hq'M⟩
              rw [← heq] at this
              exact this.1
            obtain ⟨N, hN_open, hN_eq⟩ := isOpen_induced_iff.mp (isOpen_interior (s := W₁_of δ))
            have hNZ_sub : N ∩ Z ⊆ interior (R δ) := by
              refine interior_maximal ?_ (hN_open.inter hZ_open)
              rintro z ⟨hzN, hzZ⟩
              have hzI : (⟨z, subset_closure hzZ⟩ : closure Z) ∈ interior (W₁_of δ) := by
                rw [← hN_eq]; exact hzN
              exact Or.inl (Or.inr ⟨⟨z, subset_closure hzZ⟩, interior_subset hzI, rfl⟩)
            refine mem_closure_iff.mpr fun V hV hqV => ?_
            obtain ⟨y, hyV, hyI⟩ := mem_closure_iff.mp hq'cl (Subtype.val ⁻¹' V)
              (hV.preimage continuous_subtypeVal) hqV
            have hyN : (y : X) ∈ N := by rw [← hN_eq] at hyI; exact hyI
            obtain ⟨z, hzVN, hzZ⟩ := mem_closure_iff.mp y.property (V ∩ N) (hV.inter hN_open)
              ⟨hyV, hyN⟩
            exact ⟨z, hzVN.1, hNZ_sub ⟨hzVN.2, hzZ⟩⟩
        · rcases Set.mem_iUnion₂.mp hxO with ⟨p, hpE, hxp⟩
          have hOp_sub : O_of p ⊆ R δ := fun z hz =>
            Or.inr (Set.mem_iUnion₂.mpr ⟨p, hpE, subset_closure hz⟩)
          exact closure_mono (interior_maximal hOp_sub (hO_of_open p)) hxp
      · exact closure_minimal interior_subset (hR_cl δ)
    -- Step 9: apply `L-0396` on open subspace `↥Y` and construct `T` via `aux_T`.
    have hM3_Y : IsM3 Y := L0397.aux_subspace_M3 Y hM3
    have hP_Y : Aux.L0393.HasPropP Y := L0397.aux_open_hasPropP hY_open hP
    let ℬ_Y : Set (Set Y) := (fun B : Set X => (Subtype.val ⁻¹' B : Set Y)) '' ℬ
    have hℬY_cl : ∀ C ∈ ℬ_Y, IsClosed C := by
      rintro _ ⟨B, hB, rfl⟩
      exact (hℬ_cl B hB).preimage continuous_subtypeVal
    have hℬY_cp : IsClosurePreserving ℬ_Y := by
      refine L0397.isCP_of_isClosed_sUnion hℬY_cl ?_
      intro 𝒜' h𝒜'
      let 𝒜 : Set (Set X) := {B | B ∈ ℬ ∧ (Subtype.val ⁻¹' B : Set Y) ∈ 𝒜'}
      have hunion : ⋃₀ 𝒜' = (Subtype.val ⁻¹' (⋃₀ 𝒜) : Set Y) := by
        ext y
        constructor
        · rintro ⟨A, hA, hy⟩
          obtain ⟨B, hB, rfl⟩ := h𝒜' hA
          exact ⟨B, ⟨hB, hA⟩, hy⟩
        · rintro ⟨B, hB, hy⟩
          exact ⟨_, hB.2, hy⟩
      rw [hunion]
      exact (L0397.isClosed_sUnion_of_isCP hℬ_cl hℬ_cp
        (by rintro B ⟨hB, _⟩; exact hB)).preimage continuous_subtypeVal
    obtain ⟨𝒴, h𝒴_reg, h𝒴_cp, h𝒴_int, h𝒴_base⟩ :=
      L0396 Y hM3_Y hP_Y Xseq hXseq_cov hXseq_pw hXseq_le_cl hXseq_dense ℬ_Y hℬY_cl hℬY_cp
    have h𝒴_cl : ∀ C ∈ ℬ_Y, ∀ W ∈ 𝒴 C, IsClosed W := fun C hC W hW =>
      (h𝒴_reg C hC W hW) ▸ isClosed_closure
    obtain ⟨T, hT_prop, hT_mono⟩ := L0397.aux_T hM3 isClosed_closure
    -- Step 10: assemble `𝒬` and verify all four properties.
    let 𝒬 : Set (Set X) :=
      {Q | ∃ (δ : Δ) (W : Set Y),
        W ∈ 𝒴 (Subtype.val ⁻¹' δ.val.1) ∧
        Disjoint (Subtype.val '' W) (closure (T δ.val.1ᶜ)) ∧
        Q = (Subtype.val '' W) ∪ R δ}
    have h𝒬_cl : ∀ Q ∈ 𝒬, IsClosed Q := by
      rintro Q ⟨δ, W, hW, hdisj, rfl⟩
      rw [← isOpen_compl_iff]
      refine isOpen_iff_mem_nhds.mpr fun x hx => ?_
      by_cases hxY : x ∈ Y
      · have hW_cl : IsClosed W := h𝒴_cl _ ⟨δ.val.1, δ.property.1, rfl⟩ W hW
        have hopen1 : IsOpen (Subtype.val '' Wᶜ) :=
          hY_open.isOpenMap_subtypeVal Wᶜ hW_cl.isOpen_compl
        have hmem1 : x ∈ Subtype.val '' Wᶜ :=
          ⟨⟨x, hxY⟩, fun h => hx (Or.inl ⟨⟨x, hxY⟩, h, rfl⟩), rfl⟩
        have hmem2 : x ∈ (R δ)ᶜ := fun h => hx (Or.inr h)
        refine Filter.mem_of_superset
          ((hopen1.inter (hR_cl δ).isOpen_compl).mem_nhds ⟨hmem1, hmem2⟩) ?_
        rintro z ⟨⟨y, hyWc, rfl⟩, hzR⟩ (⟨y', hy'W, hy'eq⟩ | hzR')
        · exact hyWc (Subtype.val_injective hy'eq ▸ hy'W)
        · exact hzR hzR'
      · have hxclZ : x ∈ closure Z := by simpa [Y] using hxY
        have hxnB1 : x ∉ δ.val.1 := fun hx1 => hx (Or.inr (Or.inl (Or.inl ⟨hx1, hxclZ⟩)))
        have hxT : x ∈ T δ.val.1ᶜ := by
          have heq := (hT_prop δ.val.1ᶜ (hℬ_cl δ.val.1 δ.property.1).isOpen_compl).2.2.1
          have : x ∈ δ.val.1ᶜ ∩ closure Z := ⟨hxnB1, hxclZ⟩
          rw [← heq] at this
          exact this.1
        have hopenT : IsOpen (T δ.val.1ᶜ) :=
          (hT_prop δ.val.1ᶜ (hℬ_cl δ.val.1 δ.property.1).isOpen_compl).1
        refine Filter.mem_of_superset
          ((hopenT.inter (hR_cl δ).isOpen_compl).mem_nhds ⟨hxT, fun h => hx (Or.inr h)⟩) ?_
        rintro z ⟨hzT, hzR⟩ (hzW | hzR')
        · exact Set.disjoint_left.mp hdisj hzW (subset_closure hzT)
        · exact hzR hzR'
    refine ⟨𝒬, ?_, ?_, ?_, ?_⟩
    · -- Regular closed
      rintro Q ⟨δ, W, hW, hdisj, hQeq⟩
      have hQ_cl : IsClosed Q := h𝒬_cl Q ⟨δ, W, hW, hdisj, hQeq⟩
      subst hQeq
      apply Set.Subset.antisymm
      · rintro x (⟨y, hyW, rfl⟩ | hxR)
        · have hy_cl : y ∈ closure (interior W) := by
            rw [← h𝒴_reg _ ⟨δ.val.1, δ.property.1, rfl⟩ W hW]; exact hyW
          have hsub : Subtype.val '' interior W ⊆ interior (Subtype.val '' W ∪ R δ) :=
            interior_maximal ((Set.image_mono interior_subset).trans Set.subset_union_left)
              (hY_open.isOpenMap_subtypeVal _ isOpen_interior)
          refine mem_closure_iff.mpr fun U hU hyU => ?_
          obtain ⟨z, hzU, hzI⟩ := mem_closure_iff.mp hy_cl (Subtype.val ⁻¹' U)
            (hU.preimage continuous_subtypeVal) hyU
          exact ⟨z.val, hzU, hsub ⟨z, hzI, rfl⟩⟩
        · rw [hR_reg δ] at hxR
          exact closure_mono (interior_mono Set.subset_union_right) hxR
      · exact closure_minimal interior_subset hQ_cl
    · -- Closure-preserving
      refine L0397.isCP_of_isClosed_sUnion h𝒬_cl ?_
      intro 𝒜' h𝒜'
      let δ_of : 𝒜' → Δ := fun Q => Classical.choose (h𝒜' Q.property)
      let W_of : 𝒜' → Set Y := fun Q => Classical.choose (Classical.choose_spec (h𝒜' Q.property))
      have hW_of_spec : ∀ Q : 𝒜',
          W_of Q ∈ 𝒴 (Subtype.val ⁻¹' (δ_of Q).val.1) ∧
          Disjoint (Subtype.val '' W_of Q) (closure (T (δ_of Q).val.1ᶜ)) ∧
          Q.val = (Subtype.val '' W_of Q) ∪ R (δ_of Q) := fun Q =>
        Classical.choose_spec (Classical.choose_spec (h𝒜' Q.property))
      let K_R : Set X := ⋃ Q : 𝒜', R (δ_of Q)
      have hKR_cl : IsClosed K_R := by
        have heq : K_R = ⋃₀ (Set.range (fun Q : 𝒜' => R (δ_of Q))) := by
          ext x; simp [K_R]
        rw [heq]
        exact L0397.isClosed_sUnion_of_isCP (by rintro _ ⟨δ, rfl⟩; exact hR_cl δ) hR_cp
          (by rintro _ ⟨Q, rfl⟩; exact ⟨δ_of Q, rfl⟩)
      let K₁ : Set X := ⋃ Q : 𝒜', (δ_of Q).val.1
      have hK1_cl : IsClosed K₁ := by
        have heq : K₁ = ⋃₀ (Set.range (fun Q : 𝒜' => (δ_of Q).val.1)) := by
          ext x; simp [K₁]
        rw [heq]
        exact L0397.isClosed_sUnion_of_isCP hℬ_cl hℬ_cp
          (by rintro _ ⟨Q, rfl⟩; exact (δ_of Q).property.1)
      let UW : Set Y := ⋃ Q : 𝒜', W_of Q
      have hUW_cl : IsClosed UW := by
        have heq : UW = ⋃₀ (Set.range W_of) := by
          ext y; simp [UW]
        rw [heq]
        refine L0397.isClosed_sUnion_of_isCP ?_ h𝒴_cp ?_
        · intro W hW
          rcases Set.mem_iUnion₂.mp hW with ⟨C, hC, hWC⟩
          exact h𝒴_cl C hC W hWC
        · rintro _ ⟨Q, rfl⟩
          exact Set.mem_iUnion₂.mpr
            ⟨Subtype.val ⁻¹' (δ_of Q).val.1, ⟨(δ_of Q).val.1, (δ_of Q).property.1, rfl⟩,
              (hW_of_spec Q).1⟩
      rw [← isOpen_compl_iff]
      refine isOpen_iff_mem_nhds.mpr fun x hx => ?_
      by_cases hxY : x ∈ Y
      · have hopen1 : IsOpen (Subtype.val '' UWᶜ) :=
          hY_open.isOpenMap_subtypeVal UWᶜ hUW_cl.isOpen_compl
        have hmem1 : x ∈ Subtype.val '' UWᶜ := by
          refine ⟨⟨x, hxY⟩, fun h => ?_, rfl⟩
          rcases Set.mem_iUnion.mp h with ⟨Q, hQ⟩
          exact hx ⟨Q.val, Q.property, by rw [(hW_of_spec Q).2.2]; exact Or.inl ⟨⟨x, hxY⟩, hQ, rfl⟩⟩
        have hmem2 : x ∈ K_Rᶜ := by
          intro h
          rcases Set.mem_iUnion.mp h with ⟨Q, hQ⟩
          exact hx ⟨Q.val, Q.property, by rw [(hW_of_spec Q).2.2]; exact Or.inr hQ⟩
        refine Filter.mem_of_superset
          ((hopen1.inter hKR_cl.isOpen_compl).mem_nhds ⟨hmem1, hmem2⟩) ?_
        rintro z ⟨⟨y, hyUWc, rfl⟩, hzKR⟩ ⟨A, hA, hzA⟩
        let Q : 𝒜' := ⟨A, hA⟩
        have hQeq : A = (Subtype.val '' W_of Q) ∪ R (δ_of Q) := (hW_of_spec Q).2.2
        rw [hQeq] at hzA
        rcases hzA with ⟨y', hy'W, hy'eq⟩ | hzR
        · exact hyUWc (Set.mem_iUnion.mpr ⟨Q, Subtype.val_injective hy'eq ▸ hy'W⟩)
        · exact hzKR (Set.mem_iUnion.mpr ⟨Q, hzR⟩)
      · have hxclZ : x ∈ closure Z := by simpa [Y] using hxY
        have hxnK1 : x ∉ K₁ := by
          intro h
          rcases Set.mem_iUnion.mp h with ⟨Q, hQ⟩
          exact hx ⟨Q.val, Q.property, by
            rw [(hW_of_spec Q).2.2]; exact Or.inr (Or.inl (Or.inl ⟨hQ, hxclZ⟩))⟩
        have hxT : x ∈ T K₁ᶜ := by
          have heq := (hT_prop K₁ᶜ hK1_cl.isOpen_compl).2.2.1
          have : x ∈ K₁ᶜ ∩ closure Z := ⟨hxnK1, hxclZ⟩
          rw [← heq] at this
          exact this.1
        have hmemR : x ∈ K_Rᶜ := by
          intro h
          rcases Set.mem_iUnion.mp h with ⟨Q, hQ⟩
          exact hx ⟨Q.val, Q.property, by rw [(hW_of_spec Q).2.2]; exact Or.inr hQ⟩
        refine Filter.mem_of_superset
          (((hT_prop K₁ᶜ hK1_cl.isOpen_compl).1.inter hKR_cl.isOpen_compl).mem_nhds ⟨hxT, hmemR⟩) ?_
        rintro z ⟨hzT, hzKR⟩ ⟨A, hA, hzA⟩
        let Q : 𝒜' := ⟨A, hA⟩
        have hQeq : A = (Subtype.val '' W_of Q) ∪ R (δ_of Q) := (hW_of_spec Q).2.2
        rw [hQeq] at hzA
        rcases hzA with hzW | hzR
        · have hsub : K₁ᶜ ⊆ (δ_of Q).val.1ᶜ :=
            Set.compl_subset_compl.mpr (Set.subset_iUnion (fun Q : 𝒜' => (δ_of Q).val.1) Q)
          have hTsub : T K₁ᶜ ⊆ T (δ_of Q).val.1ᶜ :=
            hT_mono K₁ᶜ (δ_of Q).val.1ᶜ hK1_cl.isOpen_compl
              (hℬ_cl (δ_of Q).val.1 (δ_of Q).property.1).isOpen_compl hsub
          exact Set.disjoint_left.mp (hW_of_spec Q).2.1 hzW (subset_closure (hTsub hzT))
        · exact hzKR (Set.mem_iUnion.mpr ⟨Q, hzR⟩)
    · -- `M ⊆ interior Q`
      rintro Q ⟨δ, W, hW, _, rfl⟩
      have hB1_sub : δ.val.1 ⊆ (Subtype.val '' W) ∪ R δ := by
        intro x hx1
        by_cases hxY : x ∈ Y
        · have hmem : (⟨x, hxY⟩ : Y) ∈ interior W :=
            h𝒴_int _ ⟨δ.val.1, δ.property.1, rfl⟩ W hW hx1
          exact Or.inl ⟨⟨x, hxY⟩, interior_subset hmem, rfl⟩
        · have hxclZ : x ∈ closure Z := by simpa [Y] using hxY
          exact Or.inr (Or.inl (Or.inl ⟨hx1, hxclZ⟩))
      exact (hℬ_int δ.val.1 δ.property.1).trans (interior_mono hB1_sub)
    · -- Outer neighborhood base
      intro O hO hMO
      obtain ⟨B₂, hB₂, hB₂O⟩ := hℬ_base O hO hMO
      obtain ⟨B₁, hB₁, hB₁_int⟩ := hℬ_base (interior B₂) isOpen_interior (hℬ_int B₂ hB₂)
      let δ : Δ := ⟨(B₁, B₂), hB₁, hB₂, hB₁_int⟩
      let U : Set Y := Subtype.val ⁻¹' ((interior B₂ ∩ Y) \ closure (T B₁ᶜ))
      have hU_open : IsOpen U :=
        ((isOpen_interior.inter hY_open).sdiff isClosed_closure).preimage continuous_subtypeVal
      have hB1_U : Subtype.val ⁻¹' B₁ ⊆ U := by
        intro y hy1
        refine ⟨⟨hB₁_int hy1, y.property⟩, ?_⟩
        intro hycl
        have hsub := (hT_prop B₁ᶜ (hℬ_cl B₁ hB₁).isOpen_compl).2.2.2
        exact hsub ⟨hycl, y.property⟩ hy1
      obtain ⟨W, hW, hWU⟩ :=
        h𝒴_base (Subtype.val ⁻¹' B₁) ⟨B₁, hB₁, rfl⟩ U hU_open hB1_U
      have hdisj : Disjoint (Subtype.val '' W) (closure (T B₁ᶜ)) := by
        rw [Set.disjoint_left]
        rintro x ⟨y, hyW, rfl⟩ hxcl
        exact (hWU hyW).2 hxcl
      refine ⟨(Subtype.val '' W) ∪ R δ, ⟨δ, W, hW, hdisj, rfl⟩, ?_⟩
      rintro x (⟨y, hyW, rfl⟩ | hxR)
      · exact hB₂O (interior_subset (hWU hyW).1.1)
      · exact hB₂O (hR_sub δ hxR).2
  -- Part (b): take interiors of `𝒬` (inline of `L-0009`).
  have hpartB : ∀ M : Set X, IsClosed M →
      ∃ 𝒱 : Set (Set X),
        (∀ V ∈ 𝒱, IsOpen V) ∧
        IsClosurePreserving 𝒱 ∧
        (∀ V ∈ 𝒱, M ⊆ V) ∧
        (∀ U : Set X, IsOpen U → M ⊆ U → ∃ V ∈ 𝒱, V ⊆ U) := by
    intro M hM
    obtain ⟨𝒬, h𝒬_reg, h𝒬_cp, h𝒬_int, h𝒬_base⟩ := hpartA M hM
    refine ⟨interior '' 𝒬, ?_, ?_, ?_, ?_⟩
    · rintro _ ⟨Q, _, rfl⟩
      exact isOpen_interior
    · intro 𝒜' h𝒜'
      apply Set.Subset.antisymm
      · let ℬ' : Set (Set X) := {Q ∈ 𝒬 | interior Q ∈ 𝒜'}
        have hsub : ⋃₀ 𝒜' ⊆ ⋃₀ ℬ' := by
          rintro x ⟨V, hV, hxV⟩
          obtain ⟨Q, hQ, rfl⟩ := h𝒜' hV
          exact ⟨Q, ⟨hQ, hV⟩, interior_subset hxV⟩
        have hℬ'_sub : ℬ' ⊆ 𝒬 := fun _ h => h.1
        calc
          closure (⋃₀ 𝒜') ⊆ closure (⋃₀ ℬ') := closure_mono hsub
          _ = ⋃ Q ∈ ℬ', closure Q := h𝒬_cp ℬ' hℬ'_sub
          _ = ⋃ Q ∈ ℬ', closure (interior Q) := by
            refine Set.iUnion₂_congr fun Q hQ => ?_
            have hQcl : IsClosed Q := (h𝒬_reg Q hQ.1) ▸ isClosed_closure
            rw [hQcl.closure_eq, ← h𝒬_reg Q hQ.1]
          _ ⊆ ⋃ V ∈ 𝒜', closure V :=
            Set.iUnion₂_subset fun Q hQ =>
              Set.subset_biUnion_of_mem (u := closure) hQ.2
      · exact Set.iUnion₂_subset fun V hV => closure_mono (Set.subset_sUnion_of_mem hV)
    · rintro _ ⟨Q, hQ, rfl⟩
      exact h𝒬_int Q hQ
    · intro U hU hMU
      obtain ⟨Q, hQ, hQU⟩ := h𝒬_base U hU hMU
      exact ⟨interior Q, ⟨Q, hQ, rfl⟩, interior_subset.trans hQU⟩
  -- Part (c): apply `L-0035` and `L-0033`(2).
  have hpartC : IsM1 X := by
    obtain ⟨𝒩seq, h𝒩_disc, h𝒩_net⟩ := L0035 X hM3
    refine (L0033 X).2 hM3 𝒩seq ?_ h𝒩_net ?_
    · intro n
      refine ⟨(h𝒩_disc n).1, fun z => ?_⟩
      obtain ⟨O, hO, hzO, hsub⟩ := (h𝒩_disc n).2 z
      exact ⟨O, hO, hzO, hsub.finite⟩
    · intro D hD
      obtain ⟨n, hDn⟩ := Set.mem_iUnion.mp hD
      obtain ⟨𝒱, h𝒱_open, h𝒱_cp, h𝒱_sup, h𝒱_base⟩ := hpartB D ((h𝒩_disc n).1 D hDn)
      refine ⟨𝒱, h𝒱_open, ⟨fun _ => 𝒱, (Set.iUnion_const 𝒱).symm, fun _ => h𝒱_cp⟩, h𝒱_sup, ?_⟩
      intro W hW hDW
      obtain ⟨V, hV, hVW⟩ := h𝒱_base W hW hDW
      exact ⟨V, hV, h𝒱_sup V hV, hVW⟩
  exact ⟨hpartA, hpartB, hpartC⟩

end Proj
