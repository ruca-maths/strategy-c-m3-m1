import Proj.Statements.L0396
import Proj.Lemmas.L0395
import Proj.Lemmas.L0392

/-!
# Proof of Lemma `L-0396`

Formalizes ledger lemma `L-0396` (`C-R30-07`).

Ledger dependencies: `[L-0391]`, `[L-0392]`, `[L-0395]`.

The needed closure-preserving helpers and the monotone open expansion operator `T`
from `L-0391` are copied as `private` helpers from `Proj.Lemmas.L0395`.
-/

namespace Proj

private lemma L0396.isClosed_sUnion_of_isCP {X : Type*} [TopologicalSpace X]
    {ℬ 𝒜' : Set (Set X)} (hcl : ∀ B ∈ ℬ, IsClosed B) (hcp : IsClosurePreserving ℬ)
    (hsub : 𝒜' ⊆ ℬ) : IsClosed (⋃₀ 𝒜') := by
  have heq : closure (⋃₀ 𝒜') = ⋃₀ 𝒜' := by
    rw [hcp 𝒜' hsub, Set.sUnion_eq_biUnion]
    exact Set.iUnion₂_congr fun A hA => (hcl A (hsub hA)).closure_eq
  exact heq ▸ isClosed_closure

private lemma L0396.isCP_of_isClosed_sUnion {X : Type*} [TopologicalSpace X]
    {ℬ : Set (Set X)} (hcl : ∀ B ∈ ℬ, IsClosed B)
    (hs : ∀ 𝒜' ⊆ ℬ, IsClosed (⋃₀ 𝒜')) : IsClosurePreserving ℬ := by
  intro 𝒜' hsub
  rw [(hs 𝒜' hsub).closure_eq, Set.sUnion_eq_biUnion]
  exact Set.iUnion₂_congr fun A hA => (hcl A (hsub hA)).closure_eq.symm

/-- Inline of `L-0007` + `L-0013` + `L-0391`: monotone open expansion operator `T` for a
closed subset `X₁` of an `M₃` space (copied from `Proj.Lemmas.L0395`). -/
private lemma L0396.aux_T {X : Type} [TopologicalSpace X] (hM3 : IsM3 X)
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

/-- Bundled closure-preserving family of closed subsets. -/
private structure L0396.Level (X : Type) [TopologicalSpace X] where
  fam : Set (Set X)
  cl : ∀ W ∈ fam, IsClosed W
  cp : IsClosurePreserving fam

/-- Ledger `L-0396`. -/
theorem L0396 : L0396.Stmt := by
  intro X _ hM3 hP Xseq hcov hdisj hXle_cl hX_dense ℬ hℬ_cl hℬ_cp
  -- Cumulative sets `X_{≤ n}` and `X_{< n}` (`0`-indexed).
  let Xle : ℕ → Set X := fun n => ⋃ t ≤ n, Xseq t
  let Xlt : ℕ → Set X := fun n => ⋃ t < n, Xseq t
  have hXlt_zero : Xlt 0 = ∅ := by
    ext x
    simp [Xlt]
  have hXlt_succ : ∀ n : ℕ, Xlt (n + 1) = Xle n := by
    intro n
    ext x
    simp only [Xlt, Xle, Set.mem_iUnion, Nat.lt_succ_iff]
  have hXlt_sub_Xle : ∀ n : ℕ, Xlt n ⊆ Xle n := by
    intro n x hx
    simp only [Xlt, Xle, Set.mem_iUnion] at hx ⊢
    rcases hx with ⟨t, ht, hxt⟩
    exact ⟨t, le_of_lt ht, hxt⟩
  have hXle_mono : ∀ {i j : ℕ}, i ≤ j → Xle i ⊆ Xle j := by
    intro i j hij x hx
    simp only [Xle, Set.mem_iUnion] at hx ⊢
    rcases hx with ⟨t, ht, hxt⟩
    exact ⟨t, ht.trans hij, hxt⟩
  have hXle_sub_Xlt : ∀ {i j : ℕ}, i < j → Xle i ⊆ Xlt j := by
    intro i j hij x hx
    simp only [Xle, Xlt, Set.mem_iUnion] at hx ⊢
    rcases hx with ⟨t, ht, hxt⟩
    exact ⟨t, lt_of_le_of_lt ht hij, hxt⟩
  have hXlt_cl : ∀ n : ℕ, IsClosed (Xlt n) := by
    intro n
    cases n with
    | zero => simp [hXlt_zero]
    | succ k => rw [hXlt_succ]; exact hXle_cl k
  have hXle_sdiff_Xlt : ∀ n : ℕ, Xle n \ Xlt n = Xseq n := by
    intro n
    ext x
    constructor
    · rintro ⟨hxle, hxnot⟩
      simp only [Xle, Set.mem_iUnion] at hxle
      rcases hxle with ⟨t, ht, hxt⟩
      rcases lt_or_eq_of_le ht with hlt | rfl
      · exact absurd (Set.mem_iUnion₂.mpr ⟨t, hlt, hxt⟩) hxnot
      · exact hxt
    · intro hxn
      refine ⟨Set.mem_iUnion₂.mpr ⟨n, le_rfl, hxn⟩, ?_⟩
      intro hxlt
      simp only [Xlt, Set.mem_iUnion] at hxlt
      rcases hxlt with ⟨t, ht, hxt⟩
      exact Set.disjoint_left.mp (hdisj (Nat.ne_of_lt ht)) hxt hxn
  have hmem_Xle_of_mem : ∀ {n : ℕ} {x : X}, x ∈ Xseq n → x ∈ Xle n := fun {_ _} hx =>
    Set.mem_iUnion₂.mpr ⟨_, le_rfl, hx⟩
  -- Step 1: Apply `L-0392` with `M = ∅` to get level `0`.
  obtain ⟨W0, hW0_cl, hW0_cp, hW0_2, hW0_3, _⟩ :=
    L0392 X hM3 ∅ isClosed_empty ℬ hℬ_cl hℬ_cp
  let lvl0 : L0396.Level X :=
    { fam := ⋃ B ∈ ℬ, W0 B
      cl := by
        intro W hW
        rcases Set.mem_iUnion₂.mp hW with ⟨B, hB, hWB⟩
        exact hW0_cl B hB W hWB
      cp := hW0_cp }
  -- Step 2: Inductive construction of `(lvl n, step n)` using `L-0395`.
  have hstep_ex : ∀ (n : ℕ) (L : L0396.Level X),
      ∃ s : Set X → Set (Set X),
        (∀ W ∈ L.fam, ∀ W' ∈ s W, IsClosed W') ∧
        IsClosurePreserving (⋃ W ∈ L.fam, s W) ∧
        (∀ W ∈ L.fam, ∀ W' ∈ s W,
          W ⊆ W' ∧ W' ∩ Xlt n = W ∩ Xlt n ∧
          closure (interior W') ∩ Xseq n = W' ∩ Xseq n) ∧
        (∀ W ∈ L.fam, ∀ O : Set X, IsOpen O → W \ Xlt n ⊆ O →
          ∃ W' ∈ s W, W' \ Xlt n ⊆ O) := by
    intro n L
    have hdense : Xle n \ Xlt n ⊆ closure (Xle n)ᶜ := by
      rw [hXle_sdiff_Xlt n]
      exact hX_dense n
    obtain ⟨s, hs_cl, hs_cp, hs_2, hs_3⟩ :=
      L0395 X hM3 hP (Xlt n) (Xle n) (hXlt_sub_Xle n) (hXlt_cl n) (hXle_cl n) hdense
        L.fam L.cl L.cp
    refine ⟨s, hs_cl, hs_cp, ?_, hs_3⟩
    intro W hW W' hW'
    have h2 := hs_2 W hW W' hW'
    refine ⟨h2.1, h2.2.1, ?_⟩
    simpa [hXle_sdiff_Xlt n] using h2.2.2
  let stepOf : (n : ℕ) → L0396.Level X → Set X → Set (Set X) :=
    fun n L => Classical.choose (hstep_ex n L)
  have hstepOf : ∀ (n : ℕ) (L : L0396.Level X),
      (∀ W ∈ L.fam, ∀ W' ∈ stepOf n L W, IsClosed W') ∧
      IsClosurePreserving (⋃ W ∈ L.fam, stepOf n L W) ∧
      (∀ W ∈ L.fam, ∀ W' ∈ stepOf n L W,
        W ⊆ W' ∧ W' ∩ Xlt n = W ∩ Xlt n ∧
        closure (interior W') ∩ Xseq n = W' ∩ Xseq n) ∧
      (∀ W ∈ L.fam, ∀ O : Set X, IsOpen O → W \ Xlt n ⊆ O →
        ∃ W' ∈ stepOf n L W, W' \ Xlt n ⊆ O) :=
    fun n L => Classical.choose_spec (hstep_ex n L)
  let nextLevel : (n : ℕ) → L0396.Level X → L0396.Level X := fun n L =>
    { fam := ⋃ W ∈ L.fam, stepOf n L W
      cl := by
        intro W' hW'
        rcases Set.mem_iUnion₂.mp hW' with ⟨W, hW, hWW'⟩
        exact (hstepOf n L).1 W hW W' hWW'
      cp := (hstepOf n L).2.1 }
  let lvl : ℕ → L0396.Level X := fun n =>
    Nat.rec lvl0 (fun k L => nextLevel k L) n
  let step : ℕ → Set X → Set (Set X) := fun n => stepOf n (lvl n)
  have hstep_sub : ∀ n W, W ∈ (lvl n).fam → ∀ W' ∈ step n W, W ⊆ W' := fun n W hW W' hW' =>
    ((hstepOf n (lvl n)).2.2.1 W hW W' hW').1
  have hstep_trace : ∀ n W, W ∈ (lvl n).fam → ∀ W' ∈ step n W,
      W' ∩ Xlt n = W ∩ Xlt n := fun n W hW W' hW' =>
    ((hstepOf n (lvl n)).2.2.1 W hW W' hW').2.1
  have hstep_reg : ∀ n W, W ∈ (lvl n).fam → ∀ W' ∈ step n W,
      closure (interior W') ∩ Xseq n = W' ∩ Xseq n := fun n W hW W' hW' =>
    ((hstepOf n (lvl n)).2.2.1 W hW W' hW').2.2
  have hstep_nbhd : ∀ n W, W ∈ (lvl n).fam → ∀ O : Set X, IsOpen O → W \ Xlt n ⊆ O →
      ∃ W' ∈ step n W, W' \ Xlt n ⊆ O := fun n W hW O hO hsub =>
    (hstepOf n (lvl n)).2.2.2 W hW O hO hsub
  have hstep_mem : ∀ n W, W ∈ (lvl n).fam → ∀ W' ∈ step n W, W' ∈ (lvl (n + 1)).fam :=
    fun n W hW W' hW' => Set.mem_iUnion₂.mpr ⟨W, hW, hW'⟩
  -- Step 3: Monotone open expansion operator `T i` for `X_{≤ i}`.
  let T : ℕ → Set X → Set X := fun i => Classical.choose (L0396.aux_T hM3 (hXle_cl i))
  have hT_spec : ∀ i : ℕ,
      (∀ O : Set X, IsOpen O →
        IsOpen (T i O) ∧ T i O ⊆ O ∧ T i O ∩ Xle i = O ∩ Xle i ∧ closure (T i O) \ Xle i ⊆ O) ∧
      (∀ O O' : Set X, IsOpen O → IsOpen O' → O ⊆ O' → T i O ⊆ T i O') :=
    fun i => Classical.choose_spec (L0396.aux_T hM3 (hXle_cl i))
  have hT_open : ∀ i O, IsOpen O → IsOpen (T i O) := fun i O hO => ((hT_spec i).1 O hO).1
  have hT_sub : ∀ i O, IsOpen O → T i O ⊆ O := fun i O hO => ((hT_spec i).1 O hO).2.1
  have hT_inter : ∀ i O, IsOpen O → T i O ∩ Xle i = O ∩ Xle i :=
    fun i O hO => ((hT_spec i).1 O hO).2.2.1
  have hT_cl : ∀ i O, IsOpen O → closure (T i O) \ Xle i ⊆ O :=
    fun i O hO => ((hT_spec i).1 O hO).2.2.2
  have hT_mono : ∀ i O O', IsOpen O → IsOpen O' → O ⊆ O' → T i O ⊆ T i O' :=
    fun i O O' hO hO' hOO' => (hT_spec i).2 O O' hO hO' hOO'
  -- Step 4: Valid chains and the sets `K δ k := ⋃ i < k, closure (T i (δ (i + 1))ᶜ)`.
  let K : (ℕ → Set X) → ℕ → Set X := fun δ k =>
    ⋃ i ∈ Finset.range k, closure (T i (δ (i + 1))ᶜ)
  have hK_cl : ∀ δ k, IsClosed (K δ k) := fun δ k =>
    isClosed_biUnion_finset fun _ _ => isClosed_closure
  have hK_congr : ∀ δ₁ δ₂ k, (∀ j ≤ k, δ₁ j = δ₂ j) → K δ₁ k = K δ₂ k := by
    intro δ₁ δ₂ k h
    refine Set.iUnion₂_congr fun i hi => ?_
    rw [h (i + 1) (Nat.succ_le_of_lt (Finset.mem_range.mp hi))]
  let IsChain : Set X → (ℕ → Set X) → Prop := fun B δ =>
    δ 0 ∈ W0 B ∧
    (∀ m : ℕ, δ (m + 1) ∈ step m (δ m)) ∧
    (∀ k : ℕ, (δ (k + 2) ∩ K δ (k + 1)) \ Xle k = ∅)
  have hchain_lvl : ∀ {B δ}, B ∈ ℬ → IsChain B δ → ∀ m : ℕ, δ m ∈ (lvl m).fam := by
    intro B δ hB hch m
    induction m with
    | zero => exact Set.mem_iUnion₂.mpr ⟨B, hB, hch.1⟩
    | succ k ih => exact hstep_mem k (δ k) ih (δ (k + 1)) (hch.2.1 k)
  have hchain_mono : ∀ {B δ}, B ∈ ℬ → IsChain B δ → ∀ {i j : ℕ}, i ≤ j → δ i ⊆ δ j := by
    intro B δ hB hch i j hij
    induction j with
    | zero =>
      have : i = 0 := Nat.eq_zero_of_le_zero hij
      subst this
      exact Set.Subset.rfl
    | succ k ih =>
      rcases Nat.of_le_succ hij with hle | rfl
      · exact (ih hle).trans (hstep_sub k (δ k) (hchain_lvl hB hch k) (δ (k + 1)) (hch.2.1 k))
      · exact Set.Subset.rfl
  -- Key disjointness (informal Step 4): `δ m ∩ T i (δ (i + 1))ᶜ = ∅` for all `m, i : ℕ`.
  have hchain_disj : ∀ {B δ}, B ∈ ℬ → IsChain B δ → ∀ i m : ℕ,
      Disjoint (δ m) (T i (δ (i + 1))ᶜ) := by
    intro B δ hB hch i m
    induction m with
    | zero =>
      rw [Set.disjoint_left]
      intro x hx0 hxT
      have hopen : IsOpen (δ (i + 1))ᶜ := ((lvl (i + 1)).cl _ (hchain_lvl hB hch (i + 1))).isOpen_compl
      have hxnot : x ∈ (δ (i + 1))ᶜ := hT_sub i _ hopen hxT
      exact hxnot (hchain_mono hB hch (Nat.zero_le (i + 1)) hx0)
    | succ m ih =>
      by_cases hle : m + 1 ≤ i + 1
      · rw [Set.disjoint_left]
        intro x hxm hxT
        have hopen : IsOpen (δ (i + 1))ᶜ := ((lvl (i + 1)).cl _ (hchain_lvl hB hch (i + 1))).isOpen_compl
        have hxnot : x ∈ (δ (i + 1))ᶜ := hT_sub i _ hopen hxT
        exact hxnot (hchain_mono hB hch hle hxm)
      · have hgt : i + 1 < m + 1 := Nat.lt_of_not_ge hle
        have hm_pos : 1 ≤ m := by omega
        obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le' hm_pos
        have hik : i < k + 1 := by omega
        rw [Set.disjoint_left]
        intro x hx hxT
        by_cases hxX : x ∈ Xle k
        · have hx_lt : x ∈ Xlt (k + 1) := hXlt_succ k ▸ hxX
          have htr := hstep_trace (k + 1) (δ (k + 1)) (hchain_lvl hB hch (k + 1))
            (δ (k + 2)) (hch.2.1 (k + 1))
          have hx_prev : x ∈ δ (k + 1) := ((htr ▸ ⟨hx, hx_lt⟩) : x ∈ δ (k + 1) ∩ Xlt (k + 1)).1
          exact Set.disjoint_left.mp ih hx_prev hxT
        · have hxK : x ∈ K δ (k + 1) :=
            Set.mem_iUnion₂.mpr ⟨i, Finset.mem_range.mpr hik, subset_closure hxT⟩
          have hx_mem : x ∈ (δ (k + 2) ∩ K δ (k + 1)) \ Xle k := ⟨⟨hx, hxK⟩, hxX⟩
          rw [hch.2.2 k] at hx_mem
          exact hx_mem
  -- Define the assignment `𝒲`.
  let 𝒲 : Set X → Set (Set X) := fun B =>
    {S | ∃ δ : ℕ → Set X, IsChain B δ ∧ S = ⋃ m : ℕ, δ m}
  -- Step 5 & Step 8: Every subfamily of `⋃ B ∈ ℬ, 𝒲 B` has closed union.
  have hS_closed : ∀ 𝒜' ⊆ ⋃ B ∈ ℬ, 𝒲 B, IsClosed (⋃₀ 𝒜') := by
    intro 𝒜' h𝒜'
    rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
    intro p hp
    have hp_cov : p ∈ ⋃ n : ℕ, Xseq n := hcov.symm ▸ Set.mem_univ p
    rcases Set.mem_iUnion.mp hp_cov with ⟨n, hpn⟩
    let sub : Set (Set X) :=
      {W | ∃ A ∈ 𝒜', ∃ B ∈ ℬ, ∃ δ : ℕ → Set X,
        IsChain B δ ∧ A = ⋃ m : ℕ, δ m ∧ W = δ (n + 1)}
    let Wstar : Set X := ⋃₀ sub
    have hsub_lvl : sub ⊆ (lvl (n + 1)).fam := by
      rintro W ⟨_, _, B, hB, δ, hch, _, rfl⟩
      exact hchain_lvl hB hch (n + 1)
    have hWstar_cl : IsClosed Wstar :=
      L0396.isClosed_sUnion_of_isCP (lvl (n + 1)).cl (lvl (n + 1)).cp hsub_lvl
    have hp_not_Wstar : p ∉ Wstar := by
      rintro ⟨W, ⟨A, hA, _, _, δ, _, hAeq, rfl⟩, hpW⟩
      exact hp ⟨A, hA, hAeq ▸ Set.mem_iUnion.mpr ⟨n + 1, hpW⟩⟩
    have hp_T : p ∈ T n Wstarᶜ := by
      have heq := hT_inter n Wstarᶜ hWstar_cl.isOpen_compl
      have : p ∈ Wstarᶜ ∩ Xle n := ⟨hp_not_Wstar, hmem_Xle_of_mem hpn⟩
      exact (heq ▸ this).1
    have hT_sub_compl : T n Wstarᶜ ⊆ (⋃₀ 𝒜')ᶜ := by
      intro x hxT ⟨A, hA, hxA⟩
      obtain ⟨B, hB, δ, hch, hAeq⟩ := Set.mem_iUnion₂.mp (h𝒜' hA)
      rcases Set.mem_iUnion.mp (hAeq ▸ hxA) with ⟨m, hxm⟩
      have hsub_W : δ (n + 1) ⊆ Wstar :=
        Set.subset_sUnion_of_mem ⟨A, hA, B, hB, δ, hch, hAeq, rfl⟩
      have hcl_d : IsClosed (δ (n + 1)) := (lvl (n + 1)).cl _ (hchain_lvl hB hch (n + 1))
      have hxT_d : x ∈ T n (δ (n + 1))ᶜ :=
        hT_mono n Wstarᶜ (δ (n + 1))ᶜ hWstar_cl.isOpen_compl hcl_d.isOpen_compl
          (Set.compl_subset_compl.mpr hsub_W) hxT
      exact Set.disjoint_left.mp (hchain_disj hB hch n m) hxm hxT_d
    exact Filter.mem_of_superset ((hT_open n Wstarᶜ hWstar_cl.isOpen_compl).mem_nhds hp_T)
      hT_sub_compl
  have hW_cl : ∀ B ∈ ℬ, ∀ W ∈ 𝒲 B, IsClosed W := by
    intro B hB W hW
    have hsub : ({W} : Set (Set X)) ⊆ ⋃ B ∈ ℬ, 𝒲 B :=
      Set.singleton_subset_iff.mpr (Set.mem_iUnion₂.mpr ⟨B, hB, hW⟩)
    simpa [Set.sUnion_singleton] using hS_closed {W} hsub
  refine ⟨𝒲, ?_, ?_, ?_, ?_⟩
  · -- (i-a) Every member is regular closed (Step 6).
    intro B hB W hW
    obtain ⟨δ, hch, rfl⟩ := hW
    have hclW : IsClosed (⋃ m : ℕ, δ m) := hW_cl B hB _ ⟨δ, hch, rfl⟩
    refine Set.Subset.antisymm ?_ (closure_minimal interior_subset hclW)
    intro x hx
    rcases Set.mem_iUnion.mp hx with ⟨m, hxm⟩
    have hx_cov : x ∈ ⋃ n : ℕ, Xseq n := hcov.symm ▸ Set.mem_univ x
    rcases Set.mem_iUnion.mp hx_cov with ⟨n, hxn⟩
    have hx_n1 : x ∈ δ (n + 1) := by
      by_cases hle : m ≤ n + 1
      · exact hchain_mono hB hch hle hxm
      · have htrace : ∀ d : ℕ, δ (n + 1 + d) ∩ Xle n = δ (n + 1) ∩ Xle n := by
          intro d
          induction d with
          | zero => rfl
          | succ d ih =>
            have hsub_lt : Xle n ⊆ Xlt (n + 1 + d) := hXle_sub_Xlt (by omega)
            have htr := hstep_trace (n + 1 + d) (δ (n + 1 + d))
              (hchain_lvl hB hch (n + 1 + d)) (δ (n + 1 + d + 1)) (hch.2.1 (n + 1 + d))
            have hstep_eq : δ (n + 1 + d + 1) ∩ Xle n = δ (n + 1 + d) ∩ Xle n := by
              ext y
              constructor
              · rintro ⟨hy1, hy2⟩
                exact ⟨((htr ▸ ⟨hy1, hsub_lt hy2⟩) : y ∈ δ (n + 1 + d) ∩ Xlt (n + 1 + d)).1, hy2⟩
              · rintro ⟨hy1, hy2⟩
                exact ⟨((htr.symm ▸ ⟨hy1, hsub_lt hy2⟩) : y ∈ δ (n + 1 + d + 1) ∩ Xlt (n + 1 + d)).1, hy2⟩
            simpa [Nat.add_assoc] using hstep_eq.trans ih
        have hmeq : n + 1 + (m - (n + 1)) = m := by omega
        have hx_mem : x ∈ δ (n + 1 + (m - (n + 1))) ∩ Xle n :=
          ⟨hmeq.symm ▸ hxm, hmem_Xle_of_mem hxn⟩
        exact (htrace (m - (n + 1)) ▸ hx_mem).1
    have hx_cl : x ∈ closure (interior (δ (n + 1))) :=
      ((hstep_reg n (δ n) (hchain_lvl hB hch n) (δ (n + 1)) (hch.2.1 n)).symm.subset
        ⟨hx_n1, hxn⟩).1
    exact closure_mono (interior_mono (Set.subset_iUnion δ (n + 1))) hx_cl
  · -- (i-b) Closure-preserving (Step 8).
    refine L0396.isCP_of_isClosed_sUnion ?_ hS_closed
    intro W hW
    rcases Set.mem_iUnion₂.mp hW with ⟨B, hB, hWB⟩
    exact hW_cl B hB W hWB
  · -- (ii) `B ⊆ interior W` (Step 7).
    intro B hB W hW
    obtain ⟨δ, hch, rfl⟩ := hW
    have hB_int : B ⊆ interior (δ 0) := by
      simpa using (hW0_2 B hB (δ 0) hch.1).2.2
    exact hB_int.trans (interior_mono (Set.subset_iUnion δ 0))
  · -- (iii) Neighborhood property (Step 9).
    intro B hB U hU hBU
    let GoodPrefix : ℕ → (ℕ → Set X) → Prop := fun m f =>
      f 0 ∈ W0 B ∧
      (∀ j < m, f (j + 1) ∈ step j (f j)) ∧
      (∀ j ≤ m, f j ⊆ U) ∧
      (∀ k, k + 2 ≤ m → (f (k + 2) ∩ K f (k + 1)) \ Xle k = ∅)
    have hpref_lvl : ∀ m f, GoodPrefix m f → ∀ j ≤ m, f j ∈ (lvl j).fam := by
      intro m f hf j hj
      induction j with
      | zero => exact Set.mem_iUnion₂.mpr ⟨B, hB, hf.1⟩
      | succ j ih =>
        have hlt : j < m := Nat.lt_of_succ_le hj
        exact hstep_mem j (f j) (ih (le_of_lt hlt)) (f (j + 1)) (hf.2.1 j hlt)
    have hpref_step : ∀ m f, GoodPrefix m f →
        ∃ w : Set X, GoodPrefix (m + 1) (Function.update f (m + 1) w) := by
      intro m f hf
      have hmk : ∀ w : Set X,
          w ∈ step m (f m) →
          w ⊆ U →
          (∀ k, k + 2 = m + 1 → (w ∩ K f (k + 1)) \ Xle k = ∅) →
          GoodPrefix (m + 1) (Function.update f (m + 1) w) := by
        intro w hw_step hw_U hw_C
        let g := Function.update f (m + 1) w
        change GoodPrefix (m + 1) g
        have hg_eq : ∀ j ≤ m, g j = f j := fun j hj =>
          Function.update_of_ne (Nat.ne_of_lt (Nat.lt_succ_of_le hj)) w f
        have hg_top : g (m + 1) = w := Function.update_self (m + 1) w f
        refine ⟨by rw [hg_eq 0 (Nat.zero_le m)]; exact hf.1, ?_, ?_, ?_⟩
        · intro j hj
          rcases Nat.lt_succ_iff_lt_or_eq.mp hj with hlt | heq
          · rw [hg_eq j (le_of_lt hlt), hg_eq (j + 1) (Nat.succ_le_of_lt hlt)]
            exact hf.2.1 j hlt
          · rw [heq, hg_eq m le_rfl, hg_top]
            exact hw_step
        · intro j hj
          rcases Nat.of_le_succ hj with hle | heq
          · rw [hg_eq j hle]; exact hf.2.2.1 j hle
          · rw [heq, hg_top]; exact hw_U
        · intro k hk
          rcases Nat.of_le_succ hk with hle | heq
          · have hKeq : K g (k + 1) = K f (k + 1) :=
              hK_congr g f (k + 1) fun j hj => hg_eq j (by omega)
            rw [hg_eq (k + 2) hle, hKeq]
            exact hf.2.2.2 k hle
          · have hKeq : K g (k + 1) = K f (k + 1) :=
              hK_congr g f (k + 1) fun j hj => hg_eq j (by omega)
            have hg_k2 : g (k + 2) = w := by rw [heq, hg_top]
            rw [hg_k2, hKeq]
            exact hw_C k heq
      cases m with
      | zero =>
        have hf0_sub : f 0 \ Xlt 0 ⊆ U := by
          rw [hXlt_zero, Set.sdiff_empty]
          exact hf.2.2.1 0 le_rfl
        obtain ⟨w, hw_step, hw_sub⟩ := hstep_nbhd 0 (f 0) (hpref_lvl 0 f hf 0 le_rfl) U hU hf0_sub
        rw [hXlt_zero, Set.sdiff_empty] at hw_sub
        exact ⟨w, hmk w hw_step hw_sub (fun k hk => by omega)⟩
      | succ k =>
        let O : Set X := U \ K f (k + 1)
        have hO_open : IsOpen O := hU.sdiff (hK_cl f (k + 1))
        have hsub_O : f (k + 1) \ Xlt (k + 1) ⊆ O := by
          rintro x ⟨hxf, hxnot⟩
          rw [hXlt_succ] at hxnot
          refine ⟨hf.2.2.1 (k + 1) le_rfl hxf, ?_⟩
          intro hxK
          rcases Set.mem_iUnion₂.mp hxK with ⟨i, hi, hxcl⟩
          have hi_lt : i < k + 1 := Finset.mem_range.mp hi
          have hx_not_i : x ∉ Xle i := fun h => hxnot (hXle_mono (by omega) h)
          have hcl_fi : IsClosed (f (i + 1)) :=
            (lvl (i + 1)).cl _ (hpref_lvl (k + 1) f hf (i + 1) (by omega))
          have hx_not_fi : x ∉ f (i + 1) :=
            hT_cl i (f (i + 1))ᶜ hcl_fi.isOpen_compl ⟨hxcl, hx_not_i⟩
          rcases Nat.lt_succ_iff_lt_or_eq.mp hi_lt with hik | rfl
          · cases k with
            | zero => omega
            | succ k' =>
              have hx_K' : x ∈ K f (k' + 1) :=
                Set.mem_iUnion₂.mpr ⟨i, Finset.mem_range.mpr hik, hxcl⟩
              have hx_not_k' : x ∉ Xle k' := fun h => hxnot (hXle_mono (Nat.le_succ k') h)
              have hx_mem : x ∈ (f (k' + 2) ∩ K f (k' + 1)) \ Xle k' := ⟨⟨hxf, hx_K'⟩, hx_not_k'⟩
              rw [hf.2.2.2 k' le_rfl] at hx_mem
              exact hx_mem
          · exact hx_not_fi hxf
        obtain ⟨w, hw_step, hw_sub⟩ :=
          hstep_nbhd (k + 1) (f (k + 1)) (hpref_lvl (k + 1) f hf (k + 1) le_rfl) O hO_open hsub_O
        have hw_U : w ⊆ U := by
          intro x hxw
          by_cases hx_lt : x ∈ Xlt (k + 1)
          · have htr := hstep_trace (k + 1) (f (k + 1))
              (hpref_lvl (k + 1) f hf (k + 1) le_rfl) w hw_step
            have hx_f : x ∈ f (k + 1) := ((htr ▸ ⟨hxw, hx_lt⟩) : x ∈ f (k + 1) ∩ Xlt (k + 1)).1
            exact hf.2.2.1 (k + 1) le_rfl hx_f
          · exact (hw_sub ⟨hxw, hx_lt⟩).1
        have hw_C : ∀ k', k' + 2 = k + 2 → (w ∩ K f (k' + 1)) \ Xle k' = ∅ := by
          intro k' hk'
          have hk_eq : k' = k := by omega
          subst hk_eq
          ext x
          simp only [Set.mem_empty_iff_false, iff_false]
          rintro ⟨⟨hxw, hxK⟩, hxnot⟩
          have hx_not_lt : x ∉ Xlt (k' + 1) := by rwa [hXlt_succ]
          exact (hw_sub ⟨hxw, hx_not_lt⟩).2 hxK
        exact ⟨w, hmk w hw_step hw_U hw_C⟩
    have hw0_ex : ∃ w₀ ∈ W0 B, w₀ ⊆ U := by
      simpa [Set.sdiff_empty] using hW0_3 B hB U hU (by simp) (by simpa using hBU)
    let w₀ : Set X := Classical.choose hw0_ex
    have hw₀ : w₀ ∈ W0 B ∧ w₀ ⊆ U := Classical.choose_spec hw0_ex
    let seq : (m : ℕ) → {f : ℕ → Set X // GoodPrefix m f} :=
      Nat.rec
        ⟨fun _ => w₀, hw₀.1, (fun _ hj => absurd hj (Nat.not_lt_zero _)),
          (fun _ _ => hw₀.2), (fun _ hk => absurd hk (Nat.not_le_of_gt (Nat.succ_pos _)))⟩
        (fun m s =>
          let ex := hpref_step m s.val s.property
          ⟨Function.update s.val (m + 1) (Classical.choose ex), Classical.choose_spec ex⟩)
    have hstab : ∀ {m n j : ℕ}, j ≤ m → m ≤ n → (seq n).val j = (seq m).val j := by
      intro m n j hjm hmn
      induction n with
      | zero =>
        have : m = 0 := Nat.eq_zero_of_le_zero hmn
        subst this
        rfl
      | succ n ih =>
        rcases Nat.of_le_succ hmn with hle | rfl
        · have hne : j ≠ n + 1 := by omega
          calc
            (seq (n + 1)).val j
                = Function.update (seq n).val (n + 1)
                    (Classical.choose (hpref_step n (seq n).val (seq n).property)) j := rfl
            _ = (seq n).val j := Function.update_of_ne hne _ _
            _ = (seq m).val j := ih hle
        · rfl
    let δ : ℕ → Set X := fun j => (seq j).val j
    have hseq_eq : ∀ {m j : ℕ}, j ≤ m → (seq m).val j = δ j := fun hj => hstab le_rfl hj
    have hch : IsChain B δ := by
      refine ⟨(seq 0).property.1, ?_, ?_⟩
      · intro m
        have hstep := (seq (m + 1)).property.2.1 m (Nat.lt_succ_self m)
        rwa [hseq_eq (Nat.le_succ m), hseq_eq le_rfl] at hstep
      · intro k
        have hC := (seq (k + 2)).property.2.2.2 k le_rfl
        have hKeq : K (seq (k + 2)).val (k + 1) = K δ (k + 1) :=
          hK_congr _ _ (k + 1) fun j hj => hseq_eq (by omega)
        rwa [hseq_eq le_rfl, hKeq] at hC
    refine ⟨⋃ m : ℕ, δ m, ⟨δ, hch, rfl⟩, Set.iUnion_subset fun m => ?_⟩
    have hsub := (seq m).property.2.2.1 m le_rfl
    rwa [hseq_eq le_rfl] at hsub

end Proj
