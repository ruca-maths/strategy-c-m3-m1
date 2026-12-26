import Proj.Statements.L0392
import Proj.Lemmas.L0050
import Proj.Lemmas.L0270
import Proj.Lemmas.L0390

/-!
# Proof of Lemma `L-0392`

Formalizes ledger lemma `L-0392`
(depends on: `Proj.L0007`, `Proj.L0013`, `Proj.L0024`, `Proj.L0050`, `Proj.L0270`, `Proj.L0390`;
note `Proj.Lemmas.L0050` transitively imports `Proj.Lemmas.L0007`, `Proj.Lemmas.L0013`, and
`Proj.Lemmas.L0024`).
-/

namespace Proj

private lemma isClosurePreserving_mono {X : Type*} [TopologicalSpace X] {𝒜 ℬ : Set (Set X)}
    (hℬ : IsClosurePreserving ℬ) (hsub : 𝒜 ⊆ ℬ) : IsClosurePreserving 𝒜 :=
  fun 𝒜' h𝒜' => hℬ 𝒜' (h𝒜'.trans hsub)

private lemma isClosed_sUnion_of_isClosurePreserving {X : Type*} [TopologicalSpace X]
    {ℬ 𝒜' : Set (Set X)} (hcl : ∀ B ∈ ℬ, IsClosed B) (hcp : IsClosurePreserving ℬ)
    (hsub : 𝒜' ⊆ ℬ) : IsClosed (⋃₀ 𝒜') := by
  have heq : closure (⋃₀ 𝒜') = ⋃₀ 𝒜' := by
    rw [hcp 𝒜' hsub, Set.sUnion_eq_biUnion]
    exact Set.iUnion₂_congr fun A hA => (hcl A (hsub hA)).closure_eq
  exact heq ▸ isClosed_closure

private lemma isClosurePreserving_of_isClosed_sUnion {X : Type*} [TopologicalSpace X]
    {ℬ : Set (Set X)} (hcl : ∀ B ∈ ℬ, IsClosed B)
    (hs : ∀ 𝒜' ⊆ ℬ, IsClosed (⋃₀ 𝒜')) : IsClosurePreserving ℬ := by
  intro 𝒜' hsub
  rw [(hs 𝒜' hsub).closure_eq, Set.sUnion_eq_biUnion]
  exact Set.iUnion₂_congr fun A hA => (hcl A (hsub hA)).closure_eq.symm

/-- Ledger `L-0392`. Depends on `Proj.L0007`, `Proj.L0013`, `Proj.L0024`, `Proj.L0050`,
`Proj.L0270`, `Proj.L0390`. -/
theorem L0392 : L0392.Stmt := by
  intro X _ hM3 M hM ℬ hℬ_cl hℬ_cp
  -- Step 1: ℬ' := insert M ℬ is a closure-preserving family of closed sets.
  let ℬ' : Set (Set X) := insert M ℬ
  have hℬ'_cl : ∀ B ∈ ℬ', IsClosed B := by
    rintro B (rfl | hB)
    · exact hM
    · exact hℬ_cl B hB
  have hℬ'_cp : IsClosurePreserving ℬ' := by
    refine isClosurePreserving_of_isClosed_sUnion hℬ'_cl fun 𝒜' h𝒜' => ?_
    have hdiff : 𝒜' \ {M} ⊆ ℬ := by
      intro A hA
      rcases h𝒜' hA.1 with rfl | hB
      · exact (hA.2 rfl).elim
      · exact hB
    have hcl_diff : IsClosed (⋃₀ (𝒜' \ {M})) :=
      isClosed_sUnion_of_isClosurePreserving hℬ_cl hℬ_cp hdiff
    by_cases hMmem : M ∈ 𝒜'
    · have heq : ⋃₀ 𝒜' = M ∪ ⋃₀ (𝒜' \ {M}) := by
        ext x
        simp only [Set.mem_sUnion, Set.mem_union, Set.mem_sdiff, Set.mem_singleton_iff]
        constructor
        · rintro ⟨A, hA, hx⟩
          by_cases hAM : A = M
          · exact Or.inl (hAM ▸ hx)
          · exact Or.inr ⟨A, ⟨hA, hAM⟩, hx⟩
        · rintro (hx | ⟨A, ⟨hA, _⟩, hx⟩)
          · exact ⟨M, hMmem, hx⟩
          · exact ⟨A, hA, hx⟩
      rw [heq]
      exact hM.union hcl_diff
    · have heq : 𝒜' = 𝒜' \ {M} := by
        ext A
        simp only [Set.mem_sdiff, Set.mem_singleton_iff, iff_self_and]
        rintro hA rfl
        exact hMmem hA
      rw [heq]
      exact hcl_diff
  obtain ⟨ℱstar, _, _, _, ⟨ℱseq, hℱ_eq, hℱ_disc, _⟩, hℱ_cov, _, _, hℱ_adapt⟩ :=
    L0050 X hM3 ℬ' hℬ'_cl hℬ'_cp
  -- Step 2: index set ι, discrete open expansions U, operator G, and open sets N_i.
  let ι : Type := {p : ℕ × Set X // p.2 ∈ ℱseq p.1 ∧ p.2.Nonempty ∧ p.2 ∩ M = ∅}
  let n : ι → ℕ := fun i => i.val.1
  let F : ι → Set X := fun i => i.val.2
  have hF_cl : ∀ i : ι, IsClosed (F i) := fun i => (hℱ_disc (n i)).1 (F i) i.prop.1
  have hU_exists : ∀ k : ℕ, ∃ U_k : ↥(ℱseq k) → Set X,
      (∀ f : ↥(ℱseq k), IsOpen (U_k f)) ∧
      (∀ z : X, ∃ O' : Set X, IsOpen O' ∧ z ∈ O' ∧
        {f : ↥(ℱseq k) | (O' ∩ U_k f).Nonempty}.Subsingleton) ∧
      (∀ f : ↥(ℱseq k), f.val ⊆ U_k f ∧ U_k f ⊆ Set.univ) := by
    intro k
    refine L0024 X hM3 ↥(ℱseq k) Subtype.val (fun _ => Set.univ)
      (fun f => (hℱ_disc k).1 f.val f.prop) ?_ (fun _ => isOpen_univ) (fun _ => Set.subset_univ _)
    intro z
    obtain ⟨O, hO, hzO, hss⟩ := (hℱ_disc k).2 z
    exact ⟨O, hO, hzO, fun f₁ hf₁ f₂ hf₂ => Subtype.ext (hss ⟨f₁.prop, hf₁⟩ ⟨f₂.prop, hf₂⟩)⟩
  choose U_raw hU_open hU_disc hU_sub using hU_exists
  let U : ι → Set X := fun i => U_raw (n i) ⟨F i, i.prop.1⟩
  have hU_isOpen : ∀ i : ι, IsOpen (U i) := fun i => hU_open (n i) ⟨F i, i.prop.1⟩
  have hF_sub_U : ∀ i : ι, F i ⊆ U i := fun i => (hU_sub (n i) ⟨F i, i.prop.1⟩).1
  have hU_lf : ∀ m : ℕ, LocallyFinite (fun i : {i : ι // n i = m} => U i.val) := by
    intro m z
    obtain ⟨O', hO', hzO', hss⟩ := hU_disc m z
    refine ⟨O', hO'.mem_nhds hzO', Set.Subsingleton.finite ?_⟩
    rintro ⟨⟨⟨k₁, F₁⟩, h₁⟩, hk₁⟩ hne₁ ⟨⟨⟨k₂, F₂⟩, h₂⟩, hk₂⟩ hne₂
    change k₁ = m at hk₁
    change k₂ = m at hk₂
    subst k₁
    subst k₂
    have heq : (⟨F₁, h₁.1⟩ : ↥(ℱseq m)) = ⟨F₂, h₂.1⟩ :=
      hss (let ⟨x, hx⟩ := hne₁; ⟨x, hx.2, hx.1⟩) (let ⟨x, hx⟩ := hne₂; ⟨x, hx.2, hx.1⟩)
    have hF_eq : F₁ = F₂ := congrArg Subtype.val heq
    subst hF_eq
    rfl
  obtain ⟨G, hG⟩ := L0007 X hM3
  obtain ⟨_, _, H_mn, hH_mn, _⟩ := L0013 X hM3
  let O_target : ι → Set X := fun i => (U i ∩ G (F i) (n i)) ∩ Mᶜ
  have hO_open : ∀ i : ι, IsOpen (O_target i) := fun i =>
    ((hU_isOpen i).inter (hG.1 (F i) (hF_cl i) (n i)).1).inter hM.isOpen_compl
  have hF_sub_O : ∀ i : ι, F i ⊆ O_target i := by
    intro i x hx
    refine ⟨⟨hF_sub_U i hx, ?_⟩, fun hxM => ?_⟩
    · exact (hG.1 (F i) (hF_cl i) (n i)).2.2 ((hG.1 (F i) (hF_cl i) (n i)).2.1 hx)
    · have : x ∈ F i ∩ M := ⟨hx, hxM⟩
      rw [i.prop.2.2] at this
      exact this
  let N : ι → Set X := fun i => H_mn (F i) (O_target i)ᶜ
  have hN_prop : ∀ i : ι,
      IsOpen (N i) ∧ F i ⊆ N i ∧ closure (N i) ⊆ O_target i := by
    intro i
    have hdisj : Disjoint (F i) (O_target i)ᶜ :=
      Set.disjoint_compl_right_iff_subset.mpr (hF_sub_O i)
    obtain ⟨h1, h2, h3⟩ := hH_mn (F i) (O_target i)ᶜ (hF_cl i) (hO_open i).isClosed_compl hdisj
    exact ⟨h1, h2, by rwa [compl_compl] at h3⟩
  -- Step 3: closure-preserving closed neighborhood base 𝒞 i inside closure (N i).
  have h𝒞_exists : ∀ i : ι, ∃ 𝒞_i : Set (Set X),
      (∀ C ∈ 𝒞_i, IsClosed C) ∧
      IsClosurePreserving 𝒞_i ∧
      (∀ C ∈ 𝒞_i, F i ⊆ interior C) ∧
      (∀ C ∈ 𝒞_i, C ⊆ closure (N i)) ∧
      (∀ O : Set X, IsOpen O → F i ⊆ O → ∃ C ∈ 𝒞_i, C ⊆ O) := by
    intro i
    obtain ⟨𝒞₀, h𝒞₀_cl, h𝒞₀_cp, h𝒞₀_int, h𝒞₀_base⟩ := (L0270 X hM3 (F i) (hF_cl i)).2.2
    refine ⟨{C ∈ 𝒞₀ | C ⊆ closure (N i)},
      fun C hC => h𝒞₀_cl C hC.1,
      isClosurePreserving_mono h𝒞₀_cp (fun _ hC => hC.1),
      fun C hC => h𝒞₀_int C hC.1,
      fun C hC => hC.2,
      fun O hO hFO => ?_⟩
    obtain ⟨C, hC, hsub⟩ := h𝒞₀_base (O ∩ N i) (hO.inter (hN_prop i).1)
      (Set.subset_inter hFO (hN_prop i).2.1)
    exact ⟨C, ⟨hC, hsub.trans (Set.inter_subset_right.trans subset_closure)⟩,
      hsub.trans Set.inter_subset_left⟩
  choose 𝒞 h𝒞_cl h𝒞_cp h𝒞_int h𝒞_subN h𝒞_base using h𝒞_exists
  -- Step 4: define I_B and 𝒲.
  let I_B : Set X → Set ι := fun B => {i : ι | F i ⊆ B}
  let 𝒲 : Set X → Set (Set X) := fun B =>
    {W | ∃ δ : ι → Set X, (∀ i ∈ I_B B, δ i ∈ 𝒞 i) ∧ W = B ∪ ⋃ i ∈ I_B B, δ i}
  -- Step 5 & 6: (ii)
  have h𝒲_ii : ∀ B ∈ ℬ, ∀ W ∈ 𝒲 B,
      B ⊆ W ∧ W ∩ M = B ∩ M ∧ B \ M ⊆ interior W := by
    rintro B hB W ⟨δ, hδ, rfl⟩
    refine ⟨Set.subset_union_left, ?_, ?_⟩
    · ext x
      simp only [Set.mem_inter_iff, Set.mem_union, Set.mem_iUnion, exists_prop]
      constructor
      · rintro ⟨hxB | ⟨i, hi, hxi⟩, hxM⟩
        · exact ⟨hxB, hxM⟩
        · have hxO := (hN_prop i).2.2 (h𝒞_subN i (δ i) (hδ i hi) hxi)
          exact (hxO.2 hxM).elim
      · rintro ⟨hxB, hxM⟩
        exact ⟨Or.inl hxB, hxM⟩
    · rintro x ⟨hxB, hxM⟩
      have hxuniv : x ∈ ⋃₀ ℱstar := by rw [hℱ_cov]; trivial
      obtain ⟨F₀, hF₀, hxF₀⟩ := hxuniv
      have hF₀' : F₀ ∈ ⋃ k : ℕ, ℱseq k := hℱ_eq ▸ hF₀
      obtain ⟨k, hF₀k⟩ := Set.mem_iUnion.mp hF₀'
      have hF₀B : F₀ ⊆ B := (hℱ_adapt F₀ hF₀ B (Or.inr hB)).1 ⟨x, hxF₀, hxB⟩
      have hF₀M : F₀ ∩ M = ∅ := by
        by_contra hne
        have hF₀subM : F₀ ⊆ M := (hℱ_adapt F₀ hF₀ M (Or.inl rfl)).1
          (Set.ne_empty_iff_nonempty.mp hne)
        exact hxM (hF₀subM hxF₀)
      let i : ι := ⟨(k, F₀), hF₀k, ⟨x, hxF₀⟩, hF₀M⟩
      have hi : i ∈ I_B B := hF₀B
      have hxint : x ∈ interior (δ i) := h𝒞_int i (δ i) (hδ i hi) hxF₀
      refine interior_mono ?_ hxint
      exact Set.Subset.trans (Set.subset_biUnion_of_mem (u := δ) hi) Set.subset_union_right
  -- Step 7: (iii)
  have h𝒲_iii : ∀ B ∈ ℬ, ∀ U' : Set X, IsOpen U' → U' ⊆ Mᶜ → B \ M ⊆ U' →
      ∃ W ∈ 𝒲 B, W \ M ⊆ U' := by
    intro B _ U' hU' _ hBMU
    have hchoose : ∀ i : ι, i ∈ I_B B → ∃ C ∈ 𝒞 i, C ⊆ U' := by
      intro i hi
      refine h𝒞_base i U' hU' fun x hx => hBMU ⟨hi hx, fun hxM => ?_⟩
      have : x ∈ F i ∩ M := ⟨hx, hxM⟩
      rw [i.prop.2.2] at this
      exact this
    classical
    let δ : ι → Set X := fun i => if h : i ∈ I_B B then Classical.choose (hchoose i h) else ∅
    have hδ_mem : ∀ i ∈ I_B B, δ i ∈ 𝒞 i := fun i h => by
      dsimp only [δ]; rw [dite_eq_left h]; exact (Classical.choose_spec (hchoose i h)).1
    have hδ_sub : ∀ i ∈ I_B B, δ i ⊆ U' := fun i h => by
      dsimp only [δ]; rw [dite_eq_left h]; exact (Classical.choose_spec (hchoose i h)).2
    refine ⟨B ∪ ⋃ i ∈ I_B B, δ i, ⟨δ, hδ_mem, rfl⟩, ?_⟩
    rintro x ⟨hxB | hxU, hxM⟩
    · exact hBMU ⟨hxB, hxM⟩
    · obtain ⟨i, hi, hxi⟩ := Set.mem_iUnion₂.mp hxU
      exact hδ_sub i hi hxi
  -- Step 8: arbitrary subfamilies of ⋃ B ∈ ℬ, 𝒲 B have closed union, giving closedness and (i).
  have h𝒜'_cl : ∀ 𝒜' ⊆ ⋃ B ∈ ℬ, 𝒲 B, IsClosed (⋃₀ 𝒜') := by
    intro 𝒜' h𝒜'
    have hrep : ∀ W : ↥𝒜', ∃ (B : Set X) (δ : ι → Set X),
        B ∈ ℬ ∧ (∀ i ∈ I_B B, δ i ∈ 𝒞 i) ∧ W.val = B ∪ ⋃ i ∈ I_B B, δ i := by
      intro W
      obtain ⟨B, hB, δ, hδ, hW⟩ := Set.mem_iUnion₂.mp (h𝒜' W.prop)
      exact ⟨B, δ, hB, hδ, hW⟩
    choose B_of δ_of hB_mem hδ_mem hW_eq using hrep
    let K : Set X := ⋃ W : ↥𝒜', B_of W
    have hK_cl : IsClosed K := by
      have heq : K = ⋃₀ (Set.range B_of) := by
        ext x; simp [K]
      rw [heq]
      refine isClosed_sUnion_of_isClosurePreserving hℬ_cl hℬ_cp ?_
      rintro _ ⟨W, rfl⟩
      exact hB_mem W
    let J : Set ι := {i : ι | ∃ W : ↥𝒜', i ∈ I_B (B_of W)}
    let 𝒮 : ι → Set (Set X) := fun i =>
      {C | ∃ W : ↥𝒜', i ∈ I_B (B_of W) ∧ C = δ_of W i}
    let H : ι → Set X := fun i => ⋃₀ 𝒮 i
    have h𝒮_sub : ∀ i : ι, 𝒮 i ⊆ 𝒞 i := by
      rintro i _ ⟨W, hi, rfl⟩
      exact hδ_mem W i hi
    have hH_cl : ∀ i : ι, IsClosed (H i) := fun i =>
      isClosed_sUnion_of_isClosurePreserving (h𝒞_cl i) (h𝒞_cp i) (h𝒮_sub i)
    have hH_sub : ∀ i : ι, H i ⊆ U i ∩ G (F i) (n i) := by
      intro i x hx
      obtain ⟨C, hC, hxC⟩ := hx
      exact ((hN_prop i).2.2 (h𝒞_subN i C (h𝒮_sub i hC) hxC)).1
    have hJ_sub : ∀ i ∈ J, F i ⊆ K := by
      rintro i ⟨W, hi⟩ x hx
      exact Set.mem_iUnion.mpr ⟨W, hi hx⟩
    have hclosed := L0390 X hM3 G hG ι n F U H hF_cl hU_isOpen hH_cl hH_sub hU_lf K hK_cl J hJ_sub
    have heq : ⋃₀ 𝒜' = K ∪ ⋃ i ∈ J, H i := by
      ext x
      constructor
      · rintro ⟨W, hW, hx⟩
        have hWeq := hW_eq ⟨W, hW⟩
        dsimp only at hWeq
        rw [hWeq] at hx
        rcases hx with hxB | hxU
        · exact Or.inl (Set.mem_iUnion.mpr ⟨⟨W, hW⟩, hxB⟩)
        · obtain ⟨i, hi, hxi⟩ := Set.mem_iUnion₂.mp hxU
          exact Or.inr (Set.mem_iUnion₂.mpr ⟨i, ⟨⟨W, hW⟩, hi⟩,
            δ_of ⟨W, hW⟩ i, ⟨⟨W, hW⟩, hi, rfl⟩, hxi⟩)
      · rintro (hxK | hxH)
        · obtain ⟨W, hxB⟩ := Set.mem_iUnion.mp hxK
          exact ⟨W.val, W.prop, by rw [hW_eq W]; exact Or.inl hxB⟩
        · obtain ⟨i, _, C, ⟨W, hi, rfl⟩, hxC⟩ := Set.mem_iUnion₂.mp hxH
          exact ⟨W.val, W.prop, by rw [hW_eq W]; exact Or.inr (Set.mem_iUnion₂.mpr ⟨i, hi, hxC⟩)⟩
    rwa [heq]
  have h𝒲_cl : ∀ B ∈ ℬ, ∀ W ∈ 𝒲 B, IsClosed W := by
    intro B hB W hW
    have hsub : ({W} : Set (Set X)) ⊆ ⋃ B ∈ ℬ, 𝒲 B :=
      Set.singleton_subset_iff.mpr (Set.mem_iUnion₂.mpr ⟨B, hB, hW⟩)
    simpa [Set.sUnion_singleton] using h𝒜'_cl {W} hsub
  have h𝒲_cp : IsClosurePreserving (⋃ B ∈ ℬ, 𝒲 B) := by
    refine isClosurePreserving_of_isClosed_sUnion ?_ h𝒜'_cl
    intro W hW
    obtain ⟨B, hB, hWB⟩ := Set.mem_iUnion₂.mp hW
    exact h𝒲_cl B hB W hWB
  -- Step 9: (iv)
  refine ⟨𝒲, h𝒲_cl, h𝒲_cp, h𝒲_ii, h𝒲_iii, fun B hB => ?_⟩
  have hne : (𝒲 B).Nonempty := by
    obtain ⟨W, hW, _⟩ := h𝒲_iii B hB Mᶜ hM.isOpen_compl Set.Subset.rfl (fun _ h => h.2)
    exact ⟨W, hW⟩
  refine ⟨hne, ?_, ?_, ?_, ?_⟩
  · intro W hW
    exact (h𝒲_cl B hB W hW).preimage continuous_subtypeVal
  · intro W hW
    refine Set.Subset.trans ?_ (interior_maximal
      (Set.preimage_mono interior_subset) (isOpen_interior.preimage continuous_subtypeVal))
    intro x hx
    exact (h𝒲_ii B hB W hW).2.2 ⟨hx, x.prop⟩
  · intro U' hU' hsub
    have hopen : IsOpen ((Subtype.val : ↥Mᶜ → X) '' U') :=
      hM.isOpen_compl.isOpenMap_subtypeVal U' hU'
    have hsubMc : (Subtype.val : ↥Mᶜ → X) '' U' ⊆ Mᶜ := by
      rintro _ ⟨x, _, rfl⟩
      exact x.prop
    have hBM : B \ M ⊆ (Subtype.val : ↥Mᶜ → X) '' U' := by
      rintro x ⟨hxB, hxM⟩
      exact ⟨⟨x, hxM⟩, hsub hxB, rfl⟩
    obtain ⟨W, hW, hWsub⟩ := h𝒲_iii B hB _ hopen hsubMc hBM
    refine ⟨W, hW, fun x hx => ?_⟩
    obtain ⟨y, hy, hyx⟩ := hWsub ⟨hx, x.prop⟩
    exact Subtype.ext hyx ▸ hy
  · ext S
    simp only [Set.mem_image, Set.mem_singleton_iff]
    constructor
    · rintro ⟨W, hW, rfl⟩
      exact (h𝒲_ii B hB W hW).2.1
    · rintro rfl
      obtain ⟨W, hW⟩ := hne
      exact ⟨W, hW, (h𝒲_ii B hB W hW).2.1⟩

end Proj
