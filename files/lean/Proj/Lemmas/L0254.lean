import Proj.Statements.L0254
import Proj.Lemmas.L0002
import Proj.Lemmas.L0007
import Proj.Lemmas.L0024
import Proj.Lemmas.L0035
import Proj.Lemmas.L0050
import Proj.Lemmas.L0182
import Proj.Lemmas.L0184

/-!
# Proof of Lemma `L-0254`

Informal proof: `ledger/proofs/L-0254.md`.

Dependencies (used):
- `Proj.L0002` (`M₃ → T₃`)
- `Proj.L0007` (closed-set neighborhood operator `G`)
- `Proj.L0024` (collectionwise normality of `M₃`)
- `Proj.L0035` (σ-discrete closed network)
- `Proj.L0050` (σ-discrete closed cover adapted to a CP closed family)
- `Proj.L0182` (CP closed neighborhood base at a point)
- `Proj.L0184` (imported per ledger dependency list)
-/

namespace Proj

section L0254Aux

private lemma biUnion_closure_subset_closure_sUnion {X : Type*} [TopologicalSpace X]
    (𝒮 : Set (Set X)) :
    (⋃ A ∈ 𝒮, closure A) ⊆ closure (⋃₀ 𝒮) := by
  refine Set.iUnion₂_subset fun A hA => closure_mono ?_
  exact Set.subset_sUnion_of_mem hA

private lemma isClosurePreserving_iUnion_of_discrete {X A : Type*} [TopologicalSpace X]
    (W : A → Set X)
    (hdisc : ∀ z : X, ∃ O : Set X, IsOpen O ∧ z ∈ O ∧ {α : A | (O ∩ W α).Nonempty}.Subsingleton)
    (𝒲 : A → Set (Set X))
    (hcp : ∀ α : A, IsClosurePreserving (𝒲 α))
    (hsub : ∀ α : A, ∀ U ∈ 𝒲 α, U ⊆ W α) :
    IsClosurePreserving (⋃ α : A, 𝒲 α) := by
  intro 𝒮 h𝒮
  refine Set.Subset.antisymm ?_ (biUnion_closure_subset_closure_sUnion 𝒮)
  intro x hx
  rcases hdisc x with ⟨O, hO_open, hxO, hO_sub⟩
  let 𝒮' : Set (Set X) := {U ∈ 𝒮 | (O ∩ U).Nonempty}
  have hx' : x ∈ closure (⋃₀ 𝒮') := by
    rw [mem_closure_iff] at hx ⊢
    intro V hV_open hxV
    rcases hx (V ∩ O) (hV_open.inter hO_open) ⟨hxV, hxO⟩ with ⟨y, ⟨hyV, hyO⟩, U, hU𝒮, hyU⟩
    exact ⟨y, hyV, U, ⟨hU𝒮, ⟨y, hyO, hyU⟩⟩, hyU⟩
  by_cases hne : 𝒮'.Nonempty
  · rcases hne with ⟨U₀, hU₀𝒮, hU₀O⟩
    rcases Set.mem_iUnion.mp (h𝒮 hU₀𝒮) with ⟨α₀, hU₀𝒲⟩
    have hα₀ : (O ∩ W α₀).Nonempty := hU₀O.mono (Set.inter_subset_inter_right O (hsub α₀ U₀ hU₀𝒲))
    have h𝒮'_sub : 𝒮' ⊆ 𝒲 α₀ := by
      intro U ⟨hU𝒮, hUO⟩
      rcases Set.mem_iUnion.mp (h𝒮 hU𝒮) with ⟨α, hU𝒲⟩
      have hα : (O ∩ W α).Nonempty := hUO.mono (Set.inter_subset_inter_right O (hsub α U hU𝒲))
      have heq : α = α₀ := hO_sub hα hα₀
      rwa [← heq]
    have hx'' : x ∈ ⋃ U ∈ 𝒮', closure U := by
      rwa [← hcp α₀ 𝒮' h𝒮'_sub]
    rcases Set.mem_iUnion₂.mp hx'' with ⟨U, hU𝒮', hxU⟩
    exact Set.mem_iUnion₂.mpr ⟨U, hU𝒮'.1, hxU⟩
  · rw [Set.not_nonempty_iff_eq_empty.mp hne] at hx'
    simp at hx'

private lemma closure_inter_of_dense_left {X : Type*} [TopologicalSpace X]
    {W D : Set X} (hW : IsOpen W) (hD : closure D = Set.univ) :
    closure (W ∩ D) = closure W := by
  refine Set.Subset.antisymm (closure_mono Set.inter_subset_left) ?_
  refine closure_minimal (fun x hxW => ?_) isClosed_closure
  rw [mem_closure_iff]
  intro O hO hxO
  have hxD : x ∈ closure D := by rw [hD]; trivial
  rw [mem_closure_iff] at hxD
  rcases hxD (O ∩ W) (hO.inter hW) ⟨hxO, hxW⟩ with ⟨y, ⟨hyO, hyW⟩, hyD⟩
  exact ⟨y, hyO, hyW, hyD⟩

private lemma exists_open_closure_subset_of_regular {X : Type*} [TopologicalSpace X]
    [RegularSpace X] {p : X} {O : Set X} (hO : IsOpen O) (hpO : p ∈ O) :
    ∃ V : Set X, IsOpen V ∧ p ∈ V ∧ closure V ⊆ O := by
  have hnhds : O ∈ nhds p := hO.mem_nhds hpO
  rcases exists_mem_nhds_isClosed_subset hnhds with ⟨F, hF_nhds, hF_cl, hF_sub⟩
  rcases mem_nhds_iff.mp hF_nhds with ⟨V, hVF, hV_open, hpV⟩
  exact ⟨V, hV_open, hpV, (closure_minimal hVF hF_cl).trans hF_sub⟩

private lemma G_anti {X : Type*} [TopologicalSpace X]
    {G : Set X → ℕ → Set X}
    (hG1 : ∀ F : Set X, IsClosed F → ∀ n : ℕ,
      IsOpen (G F n) ∧ F ⊆ G F (n + 1) ∧ G F (n + 1) ⊆ G F n)
    {F : Set X} (hF : IsClosed F) {n k : ℕ} (hle : n ≤ k) :
    G F k ⊆ G F n := by
  induction hle with
  | refl => exact Set.Subset.rfl
  | step _ ih => exact (hG1 F hF _).2.2.trans ih

private lemma isClosurePreserving_interior_closure {X : Type*} [TopologicalSpace X]
    {𝒰 : Set (Set X)} (hopen : ∀ U ∈ 𝒰, IsOpen U) (hcp : IsClosurePreserving 𝒰) :
    IsClosurePreserving ((fun U => interior (closure U)) '' 𝒰) := by
  have hcl_eq : ∀ U ∈ 𝒰, closure (interior (closure U)) = closure U := by
    intro U hU
    refine Set.Subset.antisymm ?_ ?_
    · exact (closure_mono interior_subset).trans (by simp)
    · exact closure_mono (interior_maximal subset_closure (hopen U hU))
  intro 𝒜' h𝒜'
  let 𝒰' : Set (Set X) := {U ∈ 𝒰 | interior (closure U) ∈ 𝒜'}
  have h𝒜'_eq : 𝒜' = (fun U => interior (closure U)) '' 𝒰' := by
    ext V
    constructor
    · intro hV
      rcases h𝒜' hV with ⟨U, hU, rfl⟩
      exact ⟨U, ⟨hU, hV⟩, rfl⟩
    · rintro ⟨U, ⟨_, hV⟩, rfl⟩
      exact hV
  have hsUnion_sub1 : ⋃₀ 𝒰' ⊆ ⋃₀ 𝒜' := by
    intro x hx
    rcases Set.mem_sUnion.mp hx with ⟨U, hU', hxU⟩
    refine Set.mem_sUnion.mpr ⟨interior (closure U), hU'.2, ?_⟩
    exact interior_maximal subset_closure (hopen U hU'.1) hxU
  have hsUnion_sub2 : ⋃₀ 𝒜' ⊆ closure (⋃₀ 𝒰') := by
    intro x hx
    rcases Set.mem_sUnion.mp hx with ⟨V, hV, hxV⟩
    rcases h𝒜' hV with ⟨U, hU, rfl⟩
    have hxcl : x ∈ closure U := interior_subset hxV
    exact closure_mono (Set.subset_sUnion_of_mem (⟨hU, hV⟩ : U ∈ 𝒰')) hxcl
  calc closure (⋃₀ 𝒜')
      = closure (⋃₀ 𝒰') := Set.Subset.antisymm
          ((closure_mono hsUnion_sub2).trans (by simp))
          (closure_mono hsUnion_sub1)
    _ = ⋃ U ∈ 𝒰', closure U := hcp 𝒰' (fun U hU => hU.1)
    _ = ⋃ V ∈ 𝒜', closure V := by
          ext x
          simp only [Set.mem_iUnion, exists_prop]
          constructor
          · rintro ⟨U, hU', hxU⟩
            exact ⟨interior (closure U), hU'.2, by rwa [hcl_eq U hU'.1]⟩
          · rintro ⟨V, hV, hxV⟩
            rcases h𝒜' hV with ⟨U, hU, rfl⟩
            exact ⟨U, ⟨hU, hV⟩, by rwa [← hcl_eq U hU]⟩

private lemma isClosurePreserving_closure_of_open {X : Type*} [TopologicalSpace X]
    {𝒲 : Set (Set X)} (hcp : IsClosurePreserving 𝒲) :
    IsClosurePreserving ((fun W => closure W) '' 𝒲) := by
  intro 𝒮 h𝒮
  let 𝒲' : Set (Set X) := {W ∈ 𝒲 | closure W ∈ 𝒮}
  have hs1 : ⋃₀ 𝒲' ⊆ ⋃₀ 𝒮 := by
    intro x hx
    rcases Set.mem_sUnion.mp hx with ⟨W, hW', hxW⟩
    exact Set.mem_sUnion.mpr ⟨closure W, hW'.2, subset_closure hxW⟩
  have hs2 : ⋃₀ 𝒮 ⊆ closure (⋃₀ 𝒲') := by
    intro x hx
    rcases Set.mem_sUnion.mp hx with ⟨T, hT, hxT⟩
    rcases h𝒮 hT with ⟨W, hW, rfl⟩
    exact closure_mono (Set.subset_sUnion_of_mem (⟨hW, hT⟩ : W ∈ 𝒲')) hxT
  calc closure (⋃₀ 𝒮)
      = closure (⋃₀ 𝒲') := Set.Subset.antisymm
          ((closure_mono hs2).trans (by simp))
          (closure_mono hs1)
    _ = ⋃ W ∈ 𝒲', closure W := hcp 𝒲' (fun W hW => hW.1)
    _ = ⋃ T ∈ 𝒮, closure T := by
          ext x
          simp only [Set.mem_iUnion, exists_prop]
          constructor
          · rintro ⟨W, hW', hxW⟩
            exact ⟨closure W, hW'.2, by rwa [closure_closure]⟩
          · rintro ⟨T, hT, hxT⟩
            rcases h𝒮 hT with ⟨W, hW, rfl⟩
            exact ⟨W, ⟨hW, hT⟩, by rwa [← closure_closure (s := W)]⟩

private lemma closure_biUnion_range {X : Type*} [TopologicalSpace X]
    (Uk : ℕ → Set X) (m : ℕ) :
    closure (⋃ k ∈ Finset.range m, Uk k) = ⋃ k ∈ Finset.range m, closure (Uk k) := by
  induction m with
  | zero => simp
  | succ m ih =>
    have h1 : (⋃ k ∈ Finset.range (m + 1), Uk k) = (⋃ k ∈ Finset.range m, Uk k) ∪ Uk m := by
      ext z; simp [Finset.mem_range, Nat.lt_succ_iff, le_iff_lt_or_eq, or_and_right, exists_or]
    have h2 : (⋃ k ∈ Finset.range (m + 1), closure (Uk k)) =
        (⋃ k ∈ Finset.range m, closure (Uk k)) ∪ closure (Uk m) := by
      ext z; simp [Finset.mem_range, Nat.lt_succ_iff, le_iff_lt_or_eq, or_and_right, exists_or]
    rw [h1, closure_union, ih, h2]

private lemma discrete_singleton_of_pair {X : Type*} [TopologicalSpace X]
    {ℱ 𝒩 : Set (Set X)} {D : Set X}
    (hℱ : Aux.L0023.IsDiscreteClosedFamily ℱ)
    (h𝒩 : Aux.L0023.IsDiscreteClosedFamily 𝒩)
    (d : {q : Set X × Set X // q.1 ∈ ℱ ∧ q.2 ∈ 𝒩 ∧ (q.1 ∩ q.2 ∩ D).Nonempty} → X)
    (hd : ∀ i, d i ∈ i.val.1 ∩ i.val.2 ∩ D) :
    ∀ z : X, ∃ O : Set X, IsOpen O ∧ z ∈ O ∧
      {i | (O ∩ {d i}).Nonempty}.Subsingleton := by
  intro z
  rcases hℱ.2 z with ⟨O₁, hO₁_open, hzO₁, hO₁_sub⟩
  rcases h𝒩.2 z with ⟨O₂, hO₂_open, hzO₂, hO₂_sub⟩
  refine ⟨O₁ ∩ O₂, hO₁_open.inter hO₂_open, ⟨hzO₁, hzO₂⟩, ?_⟩
  intro i₁ hi₁ i₂ hi₂
  rcases hi₁ with ⟨y₁, ⟨hy₁O₁, hy₁O₂⟩, hy₁eq⟩
  rcases hi₂ with ⟨y₂, ⟨hy₂O₁, hy₂O₂⟩, hy₂eq⟩
  rw [Set.mem_singleton_iff] at hy₁eq hy₂eq
  have h1F : (O₁ ∩ i₁.val.1).Nonempty := ⟨d i₁, hy₁eq ▸ hy₁O₁, (hd i₁).1.1⟩
  have h2F : (O₁ ∩ i₂.val.1).Nonempty := ⟨d i₂, hy₂eq ▸ hy₂O₁, (hd i₂).1.1⟩
  have h1N : (O₂ ∩ i₁.val.2).Nonempty := ⟨d i₁, hy₁eq ▸ hy₁O₂, (hd i₁).1.2⟩
  have h2N : (O₂ ∩ i₂.val.2).Nonempty := ⟨d i₂, hy₂eq ▸ hy₂O₂, (hd i₂).1.2⟩
  have heqF : i₁.val.1 = i₂.val.1 := hO₁_sub ⟨i₁.property.1, h1F⟩ ⟨i₂.property.1, h2F⟩
  have heqN : i₁.val.2 = i₂.val.2 := hO₂_sub ⟨i₁.property.2.1, h1N⟩ ⟨i₂.property.2.1, h2N⟩
  exact Subtype.ext (Prod.ext heqF heqN)

private lemma part1 {X : Type} [TopologicalSpace X] (hM3 : IsM3 X)
    (D : Set X) (hD : D ⊆ Aux.L0188.AH X)
    (p : X) (𝒯 : Set (Set X))
    (h𝒯_cl : ∀ T ∈ 𝒯, IsClosed T)
    (h𝒯_cp : IsClosurePreserving 𝒯)
    (h𝒯_trace : ∀ T ∈ 𝒯, T = closure (T ∩ D))
    (h𝒯_mem : ∀ T ∈ 𝒯, p ∈ T)
    (h𝒯_base : ∀ O : Set X, IsOpen O → p ∈ O → ∃ T ∈ 𝒯, T ⊆ O) :
    p ∈ Aux.L0188.AH X ∧ ((∀ T ∈ 𝒯, p ∈ interior T) → p ∈ Aux.L0188.CCP X) := by
  have ⟨hT1, hReg⟩ := Proj.L0002 X hM3
  have : T1Space X := hT1
  have : RegularSpace X := hReg
  -- Step 2: σ-discrete closed cover ℱ* adapted to 𝒯, and σ-discrete closed network 𝒩.
  rcases Proj.L0050 X hM3 𝒯 h𝒯_cl h𝒯_cp with
    ⟨ℱstar, _, _, _, ⟨ℱseq, hℱ_eq, hℱ_disc, _⟩, hℱ_cover, _, _, hℱ_adapt⟩
  rcases Proj.L0035 X hM3 with ⟨𝒩seq, h𝒩_disc, h𝒩_net⟩
  -- Closed-set neighborhood operator G from L-0007.
  rcases Proj.L0007 X hM3 with ⟨G, hG1, _, _, hG4⟩
  -- Index types for intersections F ∩ N meeting D, indexed via Nat.unpair.
  let I : ℕ → Type := fun k =>
    {q : Set X × Set X //
      q.1 ∈ ℱseq (Nat.unpair k).1 ∧ q.2 ∈ 𝒩seq (Nat.unpair k).2 ∧ (q.1 ∩ q.2 ∩ D).Nonempty}
  -- Choose d k i ∈ F ∩ N ∩ D for each k and i.
  let d : (k : ℕ) → I k → X := fun k i => Classical.choose i.property.2.2
  have hd_mem : ∀ (k : ℕ) (i : I k), d k i ∈ i.val.1 ∩ i.val.2 ∩ D :=
    fun k i => Classical.choose_spec i.property.2.2
  -- Step 3: Discrete open expansion H k i with d k i ∈ H k i ⊆ G {d k i} k via L-0024.
  have hH_exists : ∀ k : ℕ, ∃ H : I k → Set X,
      (∀ i : I k, IsOpen (H i)) ∧
      (∀ z : X, ∃ O : Set X, IsOpen O ∧ z ∈ O ∧ {i : I k | (O ∩ H i).Nonempty}.Subsingleton) ∧
      (∀ i : I k, {d k i} ⊆ H i ∧ H i ⊆ G {d k i} k) := by
    intro k
    refine Proj.L0024 X hM3 (I k) (fun i => {d k i}) (fun i => G {d k i} k) ?_ ?_ ?_ ?_
    · intro i; exact isClosed_singleton
    · exact discrete_singleton_of_pair (hℱ_disc (Nat.unpair k).1) (h𝒩_disc (Nat.unpair k).2)
        (d k) (hd_mem k)
    · intro i
      exact (hG1 {d k i} isClosed_singleton k).1
    · intro i
      exact (hG1 {d k i} isClosed_singleton k).2.1.trans
        (hG1 {d k i} isClosed_singleton k).2.2
  choose H hH_open hH_disc hH_bound using hH_exists
  -- For each k, i, choose a witness CP open family 𝒲raw k i for d k i ∈ AH X.
  have h𝒲raw_exists : ∀ (k : ℕ) (i : I k),
      ∃ 𝒲 : Set (Set X),
        (∀ W ∈ 𝒲, IsOpen W) ∧
        IsClosurePreserving 𝒲 ∧
        (∀ W ∈ 𝒲, d k i ∈ closure W) ∧
        (∀ O : Set X, IsOpen O → d k i ∈ O → ∃ W ∈ 𝒲, W ⊆ O) :=
    fun k i => hD (hd_mem k i).2
  choose 𝒲raw h𝒲raw_open h𝒲raw_cp h𝒲raw_cl h𝒲raw_ref using h𝒲raw_exists
  let 𝒲 : (k : ℕ) → I k → Set (Set X) := fun k i => {W ∈ 𝒲raw k i | W ⊆ H k i}
  have h𝒲_open : ∀ k i W, W ∈ 𝒲 k i → IsOpen W := fun k i W hW => h𝒲raw_open k i W hW.1
  have h𝒲_cp : ∀ k i, IsClosurePreserving (𝒲 k i) :=
    fun k i 𝒮 h𝒮 => h𝒲raw_cp k i 𝒮 (fun W hW => (h𝒮 hW).1)
  have h𝒲_cl : ∀ k i W, W ∈ 𝒲 k i → d k i ∈ closure W := fun k i W hW => h𝒲raw_cl k i W hW.1
  have h𝒲_ref : ∀ k i O, IsOpen O → d k i ∈ O → ∃ W ∈ 𝒲 k i, W ⊆ O := by
    intro k i O hO hdO
    have hdH : d k i ∈ H k i := (hH_bound k i).1 rfl
    rcases h𝒲raw_ref k i (O ∩ H k i) (hO.inter (hH_open k i)) ⟨hdO, hdH⟩ with ⟨W, hW, hWsub⟩
    exact ⟨W, ⟨hW, hWsub.trans Set.inter_subset_right⟩, hWsub.trans Set.inter_subset_left⟩
  have h𝒲k_cp : ∀ k : ℕ, IsClosurePreserving (⋃ i : I k, 𝒲 k i) :=
    fun k => isClosurePreserving_iUnion_of_discrete (H k) (hH_disc k) (𝒲 k) (h𝒲_cp k)
      (fun i W hW => hW.2)
  -- Definition of mkU and 𝒰.
  let Valid (T : Set X) (ψ : (k : ℕ) → (i : I k) → d k i ∈ T → Set X) : Prop :=
    ∀ k i h, ψ k i h ∈ 𝒲 k i
  let mkU (T : Set X) (ψ : (k : ℕ) → (i : I k) → d k i ∈ T → Set X) : Set X :=
    ⋃ (k : ℕ) (i : I k) (h : d k i ∈ T), ψ k i h
  let 𝒰 : Set (Set X) :=
    {U : Set X | ∃ T ∈ 𝒯, ∃ ψ, Valid T ψ ∧ U = mkU T ψ}
  -- Basic properties of mkU and 𝒰.
  have h𝒰_open : ∀ U ∈ 𝒰, IsOpen U := by
    rintro U ⟨T, _, ψ, hψ, rfl⟩
    exact isOpen_iUnion fun k => isOpen_iUnion fun i => isOpen_iUnion fun h =>
      h𝒲_open k i _ (hψ k i h)
  have hT_sub_cl : ∀ T ∈ 𝒯, ∀ ψ, Valid T ψ → T ⊆ closure (mkU T ψ) := by
    intro T hT ψ hψ
    refine (h𝒯_trace T hT).subset.trans (closure_minimal ?_ isClosed_closure)
    rintro x ⟨hxT, hxD⟩
    rw [mem_closure_iff]
    intro O hO hxO
    have hxℱ : x ∈ ⋃₀ ℱstar := by rw [hℱ_cover]; trivial
    rcases Set.mem_sUnion.mp hxℱ with ⟨F, hF_star, hxF⟩
    have hFT : F ⊆ T := (hℱ_adapt F hF_star T hT).1 ⟨x, hxF, hxT⟩
    rw [hℱ_eq] at hF_star
    rcases Set.mem_iUnion.mp hF_star with ⟨m, hFm⟩
    rcases h𝒩_net x O hO hxO with ⟨r, N, hNr, hxN, hNO⟩
    let k : ℕ := Nat.pair m r
    have hkm : (Nat.unpair k).1 = m := by simp [k]
    have hkr : (Nat.unpair k).2 = r := by simp [k]
    let i : I k := ⟨(F, N), ⟨hkm.symm ▸ hFm, hkr.symm ▸ hNr, ⟨x, ⟨hxF, hxN⟩, hxD⟩⟩⟩
    have hdiT : d k i ∈ T := hFT (hd_mem k i).1.1
    have hdiO : d k i ∈ O := hNO (hd_mem k i).1.2
    have hdi_cl : d k i ∈ closure (ψ k i hdiT) := h𝒲_cl k i _ (hψ k i hdiT)
    rw [mem_closure_iff] at hdi_cl
    rcases hdi_cl O hO hdiO with ⟨y, hyO, hyψ⟩
    exact ⟨y, hyO, Set.mem_iUnion.mpr ⟨k, Set.mem_iUnion.mpr ⟨i, Set.mem_iUnion.mpr ⟨hdiT, hyψ⟩⟩⟩⟩
  have h𝒰_cl : ∀ U ∈ 𝒰, p ∈ closure U := by
    rintro U ⟨T, hT, ψ, hψ, rfl⟩
    exact hT_sub_cl T hT ψ hψ (h𝒯_mem T hT)
  have h𝒰_ref : ∀ O : Set X, IsOpen O → p ∈ O → ∃ U ∈ 𝒰, U ⊆ O := by
    intro O hO hpO
    rcases h𝒯_base O hO hpO with ⟨T, hT, hTO⟩
    have hch : ∀ (k : ℕ) (i : I k) (h : d k i ∈ T), ∃ W ∈ 𝒲 k i, W ⊆ O :=
      fun k i h => h𝒲_ref k i O hO (hTO h)
    let ψ : (k : ℕ) → (i : I k) → d k i ∈ T → Set X :=
      fun k i h => Classical.choose (hch k i h)
    have hψ_spec : ∀ k i h, ψ k i h ∈ 𝒲 k i ∧ ψ k i h ⊆ O :=
      fun k i h => Classical.choose_spec (hch k i h)
    refine ⟨mkU T ψ, ⟨T, hT, ψ, fun k i h => (hψ_spec k i h).1, rfl⟩, ?_⟩
    exact Set.iUnion_subset fun k => Set.iUnion_subset fun i => Set.iUnion_subset fun h =>
      (hψ_spec k i h).2
  -- Step 4: Closure-preserving property of 𝒰.
  have h𝒰_cp : IsClosurePreserving 𝒰 := by
    intro 𝒮 h𝒮
    refine Set.Subset.antisymm ?_ (biUnion_closure_subset_closure_sUnion 𝒮)
    -- Choose a witness (T_U, ψ_U) for each U ∈ 𝒮.
    let TW : ↥𝒮 → Set X := fun U => Classical.choose (h𝒮 U.property)
    have hTW_mem : ∀ U : ↥𝒮, TW U ∈ 𝒯 := fun U => (Classical.choose_spec (h𝒮 U.property)).1
    let ψW : (U : ↥𝒮) → (k : ℕ) → (i : I k) → d k i ∈ TW U → Set X :=
      fun U => Classical.choose (Classical.choose_spec (h𝒮 U.property)).2
    have hψW_spec : ∀ U : ↥𝒮, Valid (TW U) (ψW U) ∧ U.val = mkU (TW U) (ψW U) :=
      fun U => Classical.choose_spec (Classical.choose_spec (h𝒮 U.property)).2
    let 𝒯𝒮 : Set (Set X) := {T ∈ 𝒯 | ∃ U : ↥𝒮, T = TW U}
    let F : Set X := ⋃₀ 𝒯𝒮
    have hF_cl : IsClosed F := by
      rw [← closure_eq_iff_isClosed]
      calc closure (⋃₀ 𝒯𝒮)
          = ⋃ T ∈ 𝒯𝒮, closure T := h𝒯_cp 𝒯𝒮 (fun T hT => hT.1)
        _ = ⋃ T ∈ 𝒯𝒮, T := by
              refine Set.iUnion₂_congr fun T hT => (h𝒯_cl T hT.1).closure_eq
        _ = ⋃₀ 𝒯𝒮 := (Set.sUnion_eq_biUnion).symm
    have hF_sub : F ⊆ ⋃ U ∈ 𝒮, closure U := by
      intro y hy
      rcases Set.mem_sUnion.mp hy with ⟨T, ⟨hT, U, rfl⟩, hyT⟩
      have hUcl : y ∈ closure U.val := by
        rw [(hψW_spec U).2]
        exact hT_sub_cl (TW U) (hTW_mem U) (ψW U) (hψW_spec U).1 hyT
      exact Set.mem_iUnion₂.mpr ⟨U.val, U.property, hUcl⟩
    intro x hx
    by_cases hxF : x ∈ F
    · exact hF_sub hxF
    · rcases hG4 F hF_cl x hxF with ⟨n, hn⟩
      let Uk : ℕ → Set X := fun k =>
        ⋃ (U : ↥𝒮) (i : I k) (h : d k i ∈ TW U), ψW U k i h
      have hsUnion_sub : ⋃₀ 𝒮 ⊆ (⋃ k ∈ Finset.range n, Uk k) ∪ (⋃ y ∈ F, G {y} n) := by
        intro z hz
        rcases Set.mem_sUnion.mp hz with ⟨U, hU𝒮, hzU⟩
        let U' : ↥𝒮 := ⟨U, hU𝒮⟩
        have hzU' : z ∈ mkU (TW U') (ψW U') := (hψW_spec U').2 ▸ hzU
        rcases Set.mem_iUnion.mp hzU' with ⟨k, hzU'⟩
        rcases Set.mem_iUnion.mp hzU' with ⟨i, hzU'⟩
        rcases Set.mem_iUnion.mp hzU' with ⟨hdi, hzψ⟩
        by_cases hkn : k < n
        · left
          refine Set.mem_iUnion₂.mpr ⟨k, Finset.mem_range.mpr hkn, ?_⟩
          exact Set.mem_iUnion.mpr ⟨U', Set.mem_iUnion.mpr ⟨i, Set.mem_iUnion.mpr ⟨hdi, hzψ⟩⟩⟩
        · right
          have hnk : n ≤ k := Nat.le_of_not_lt hkn
          have hdiF : d k i ∈ F :=
            Set.mem_sUnion.mpr ⟨TW U', ⟨hTW_mem U', U', rfl⟩, hdi⟩
          have hzH : z ∈ H k i := ((hψW_spec U').1 k i hdi).2 hzψ
          have hzGk : z ∈ G {d k i} k := (hH_bound k i).2 hzH
          have hzGn : z ∈ G {d k i} n := G_anti hG1 isClosed_singleton hnk hzGk
          exact Set.mem_iUnion₂.mpr ⟨d k i, hdiF, hzGn⟩
      have hx_union : x ∈ closure (⋃ k ∈ Finset.range n, Uk k) ∪ closure (⋃ y ∈ F, G {y} n) := by
        rw [← closure_union]
        exact closure_mono hsUnion_sub hx
      rcases hx_union with hx_low | hx_high
      · have hx_fin : x ∈ ⋃ k ∈ Finset.range n, closure (Uk k) := by
          rwa [closure_biUnion_range Uk n] at hx_low
        rcases Set.mem_iUnion₂.mp hx_fin with ⟨k, _, hxk⟩
        let 𝒮k : Set (Set X) :=
          {V : Set X | ∃ (U : ↥𝒮) (i : I k) (h : d k i ∈ TW U), V = ψW U k i h}
        have h𝒮k_sub : 𝒮k ⊆ ⋃ i : I k, 𝒲 k i := by
          rintro V ⟨U, i, h, rfl⟩
          exact Set.mem_iUnion.mpr ⟨i, (hψW_spec U).1 k i h⟩
        have hUk_eq : Uk k = ⋃₀ 𝒮k := by
          ext z
          simp only [Uk, 𝒮k, Set.mem_iUnion, Set.mem_sUnion, Set.mem_ofPred_eq]
          constructor
          · rintro ⟨U, i, h, hz⟩; exact ⟨ψW U k i h, ⟨U, i, h, rfl⟩, hz⟩
          · rintro ⟨_, ⟨U, i, h, rfl⟩, hz⟩; exact ⟨U, i, h, hz⟩
        rw [hUk_eq, h𝒲k_cp k 𝒮k h𝒮k_sub] at hxk
        rcases Set.mem_iUnion₂.mp hxk with ⟨V, ⟨U, i, h, rfl⟩, hxV⟩
        have hVsub : ψW U k i h ⊆ U.val := by
          rw [(hψW_spec U).2]
          intro z hz
          exact Set.mem_iUnion.mpr ⟨k, Set.mem_iUnion.mpr ⟨i, Set.mem_iUnion.mpr ⟨h, hz⟩⟩⟩
        exact Set.mem_iUnion₂.mpr ⟨U.val, U.property, closure_mono hVsub hxV⟩
      · exact (hn hx_high).elim
  refine ⟨⟨𝒰, h𝒰_open, h𝒰_cp, h𝒰_cl, h𝒰_ref⟩, ?_⟩
  intro h𝒯_int
  refine ⟨(fun U => interior (closure U)) '' 𝒰, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨U, _, rfl⟩; exact isOpen_interior
  · exact isClosurePreserving_interior_closure h𝒰_open h𝒰_cp
  · rintro _ ⟨U, ⟨T, hT, ψ, hψ, rfl⟩, rfl⟩
    exact interior_mono (hT_sub_cl T hT ψ hψ) (h𝒯_int T hT)
  · intro O hO hpO
    rcases exists_open_closure_subset_of_regular hO hpO with ⟨V, hV_open, hpV, hV_sub⟩
    rcases h𝒰_ref V hV_open hpV with ⟨U, hU, hUV⟩
    exact ⟨interior (closure U), ⟨U, hU, rfl⟩,
      interior_subset.trans ((closure_mono hUV).trans hV_sub)⟩

end L0254Aux

/-- Ledger `L-0254`: `D`-trace closure-preserving restoration theorem, complete
characterization of `A_H`, `C_CP`, and `E_¬CP` under dense `D ⊆ A_H(X)`, and
recovery of `L-0183` in an `M₃` space `X : Type`. -/
theorem L0254 : L0254.Stmt := by
  intro X _ hM3
  have ⟨_, hReg⟩ := Proj.L0002 X hM3
  have : RegularSpace X := hReg
  refine ⟨?_, ?_, ?_⟩
  -- Part (1)
  · intro D hD p 𝒯 h𝒯_cl h𝒯_cp h𝒯_trace h𝒯_mem h𝒯_base
    exact part1 hM3 D hD p 𝒯 h𝒯_cl h𝒯_cp h𝒯_trace h𝒯_mem h𝒯_base
  -- Part (2)
  · intro D hD hdense p
    refine ⟨?_, ?_, ?_⟩
    -- (2a)
    · constructor
      · rintro ⟨𝒲, h𝒲_open, h𝒲_cp, h𝒲_cl, h𝒲_ref⟩
        refine ⟨𝒲, ?_, h𝒲_ref, ?_, ?_⟩
        · intro W hW
          rw [closure_inter_of_dense_left (h𝒲_open W hW) hdense]
          exact h𝒲_cl W hW
        · rintro _ ⟨W, _, rfl⟩; exact isClosed_closure
        · have heq : (fun W => closure (W ∩ D)) '' 𝒲 = (fun W => closure W) '' 𝒲 := by
            ext T
            constructor
            · rintro ⟨W, hW, rfl⟩
              exact ⟨W, hW, (closure_inter_of_dense_left (h𝒲_open W hW) hdense).symm⟩
            · rintro ⟨W, hW, rfl⟩
              exact ⟨W, hW, closure_inter_of_dense_left (h𝒲_open W hW) hdense⟩
          rw [heq]
          exact isClosurePreserving_closure_of_open h𝒲_cp
      · rintro ⟨𝒜, h𝒜_cl, h𝒜_ref, h𝒯_cl, h𝒯_cp⟩
        refine (part1 hM3 D hD p ((fun A => closure (A ∩ D)) '' 𝒜)
          h𝒯_cl h𝒯_cp ?_ ?_ ?_).1
        · rintro _ ⟨A, _, rfl⟩
          refine Set.Subset.antisymm ?_ ?_
          · exact closure_mono (fun x hx => ⟨subset_closure hx, hx.2⟩)
          · exact (closure_mono Set.inter_subset_left).trans (by simp)
        · rintro _ ⟨A, hA, rfl⟩; exact h𝒜_cl A hA
        · intro O hO hpO
          rcases exists_open_closure_subset_of_regular hO hpO with ⟨V, hV_open, hpV, hV_sub⟩
          rcases h𝒜_ref V hV_open hpV with ⟨A, hA, hAV⟩
          exact ⟨closure (A ∩ D), ⟨A, hA, rfl⟩,
            (closure_mono (Set.inter_subset_left.trans hAV)).trans hV_sub⟩
    -- (2b)
    · constructor
      · rintro ⟨𝒲, h𝒲_open, h𝒲_cp, h𝒲_mem, h𝒲_ref⟩
        refine ⟨𝒲, ?_, h𝒲_ref, ?_, ?_⟩
        · intro W hW
          rw [closure_inter_of_dense_left (h𝒲_open W hW) hdense]
          exact interior_maximal subset_closure (h𝒲_open W hW) (h𝒲_mem W hW)
        · rintro _ ⟨W, _, rfl⟩; exact isClosed_closure
        · have heq : (fun W => closure (W ∩ D)) '' 𝒲 = (fun W => closure W) '' 𝒲 := by
            ext T
            constructor
            · rintro ⟨W, hW, rfl⟩
              exact ⟨W, hW, (closure_inter_of_dense_left (h𝒲_open W hW) hdense).symm⟩
            · rintro ⟨W, hW, rfl⟩
              exact ⟨W, hW, closure_inter_of_dense_left (h𝒲_open W hW) hdense⟩
          rw [heq]
          exact isClosurePreserving_closure_of_open h𝒲_cp
      · rintro ⟨𝒜, h𝒜_int, h𝒜_ref, h𝒯_cl, h𝒯_cp⟩
        refine (part1 hM3 D hD p ((fun A => closure (A ∩ D)) '' 𝒜)
          h𝒯_cl h𝒯_cp ?_ ?_ ?_).2 ?_
        · rintro _ ⟨A, _, rfl⟩
          refine Set.Subset.antisymm ?_ ?_
          · exact closure_mono (fun x hx => ⟨subset_closure hx, hx.2⟩)
          · exact (closure_mono Set.inter_subset_left).trans (by simp)
        · rintro _ ⟨A, hA, rfl⟩; exact interior_subset (h𝒜_int A hA)
        · intro O hO hpO
          rcases exists_open_closure_subset_of_regular hO hpO with ⟨V, hV_open, hpV, hV_sub⟩
          rcases h𝒜_ref V hV_open hpV with ⟨A, hA, hAV⟩
          exact ⟨closure (A ∩ D), ⟨A, hA, rfl⟩,
            (closure_mono (Set.inter_subset_left.trans hAV)).trans hV_sub⟩
        · rintro _ ⟨A, hA, rfl⟩; exact h𝒜_int A hA
    -- (2c)
    · intro hpE
      have hnotCCP : p ∉ Aux.L0188.CCP X := hpE
      have h1 : ∀ ℬ : Set (Set X),
          (∀ B ∈ ℬ, IsClosed B) →
          (∀ B ∈ ℬ, p ∈ interior B) →
          (∀ O : Set X, IsOpen O → p ∈ O → ∃ B ∈ ℬ, B ⊆ O) →
          ¬ IsClosurePreserving ((fun B => closure (B ∩ D)) '' ℬ) := by
        intro ℬ hℬ_cl hℬ_int hℬ_ref hℬ_cp
        apply hnotCCP
        refine (part1 hM3 D hD p ((fun B => closure (B ∩ D)) '' ℬ) ?_ hℬ_cp ?_ ?_ ?_).2 ?_
        · rintro _ ⟨B, _, rfl⟩; exact isClosed_closure
        · rintro _ ⟨B, _, rfl⟩
          refine Set.Subset.antisymm ?_ ?_
          · exact closure_mono (fun x hx => ⟨subset_closure hx, hx.2⟩)
          · exact (closure_mono Set.inter_subset_left).trans (by simp)
        · rintro _ ⟨B, hB, rfl⟩
          have hsub : interior B ⊆ closure (B ∩ D) := by
            calc interior B ⊆ closure (interior B) := subset_closure
              _ = closure (interior B ∩ D) :=
                    (closure_inter_of_dense_left isOpen_interior hdense).symm
              _ ⊆ closure (B ∩ D) := closure_mono (Set.inter_subset_inter_left D interior_subset)
          exact hsub (hℬ_int B hB)
        · intro O hO hpO
          rcases exists_open_closure_subset_of_regular hO hpO with ⟨V, hV_open, hpV, hV_sub⟩
          rcases hℬ_ref V hV_open hpV with ⟨B, hB, hBV⟩
          exact ⟨closure (B ∩ D), ⟨B, hB, rfl⟩,
            (closure_mono (Set.inter_subset_left.trans hBV)).trans hV_sub⟩
        · rintro _ ⟨B, hB, rfl⟩
          have hsub : interior B ⊆ closure (B ∩ D) := by
            calc interior B ⊆ closure (interior B) := subset_closure
              _ = closure (interior B ∩ D) :=
                    (closure_inter_of_dense_left isOpen_interior hdense).symm
              _ ⊆ closure (B ∩ D) := closure_mono (Set.inter_subset_inter_left D interior_subset)
          exact interior_maximal hsub isOpen_interior (hℬ_int B hB)
      refine ⟨h1, ?_⟩
      rintro ⟨ℬ, hℬ_cl, hℬ_reg, hℬ_cp, hℬ_int, hℬ_ref⟩
      apply h1 ℬ hℬ_cl hℬ_int hℬ_ref
      have hreg_eq : ∀ B ∈ ℬ, closure (B ∩ D) = B := by
        intro B hB
        refine Set.Subset.antisymm
          ((closure_mono Set.inter_subset_left).trans (hℬ_cl B hB).closure_eq.subset) ?_
        calc B = closure (interior B) := hℬ_reg B hB
          _ = closure (interior B ∩ D) := (closure_inter_of_dense_left isOpen_interior hdense).symm
          _ ⊆ closure (B ∩ D) := closure_mono (Set.inter_subset_inter_left D interior_subset)
      have heq : (fun B => closure (B ∩ D)) '' ℬ = ℬ := by
        ext T
        constructor
        · rintro ⟨B, hB, rfl⟩
          dsimp only
          rw [hreg_eq B hB]
          exact hB
        · intro hT
          exact ⟨T, hT, hreg_eq T hT⟩
      rwa [heq]
  -- Part (3)
  · intro K p hK_cl hK_sub hp_cl
    rcases Proj.L0182 X hM3 p with ⟨ℬ, hℬ_cl, hℬ_cp, hℬ_int, hℬ_ref⟩
    let D : Set X := K \ {p}
    let 𝒯 : Set (Set X) := (fun B => B ∩ K) '' ℬ
    have h𝒯_cl : ∀ T ∈ 𝒯, IsClosed T := by
      rintro _ ⟨B, hB, rfl⟩
      exact (hℬ_cl B hB).inter hK_cl
    have h𝒯_cp : IsClosurePreserving 𝒯 := by
      intro 𝒮 h𝒮
      refine Set.Subset.antisymm ?_ (biUnion_closure_subset_closure_sUnion 𝒮)
      let ℬ' : Set (Set X) := {B ∈ ℬ | B ∩ K ∈ 𝒮}
      have hs_eq : ⋃₀ 𝒮 = (⋃₀ ℬ') ∩ K := by
        ext x
        simp only [Set.mem_sUnion, Set.mem_inter_iff]
        constructor
        · rintro ⟨T, hT, hxT⟩
          rcases h𝒮 hT with ⟨B, hB, rfl⟩
          exact ⟨⟨B, ⟨hB, hT⟩, hxT.1⟩, hxT.2⟩
        · rintro ⟨⟨B, ⟨_, hT⟩, hxB⟩, hxK⟩
          exact ⟨B ∩ K, hT, hxB, hxK⟩
      intro x hx
      rw [hs_eq] at hx
      have hx1 : x ∈ closure (⋃₀ ℬ') := closure_mono Set.inter_subset_left hx
      have hx2 : x ∈ K := hK_cl.closure_eq ▸ closure_mono Set.inter_subset_right hx
      rw [hℬ_cp ℬ' (fun B hB => hB.1)] at hx1
      rcases Set.mem_iUnion₂.mp hx1 with ⟨B, hB', hxB⟩
      rw [(hℬ_cl B hB'.1).closure_eq] at hxB
      exact Set.mem_iUnion₂.mpr ⟨B ∩ K, hB'.2, subset_closure ⟨hxB, hx2⟩⟩
    have h𝒯_trace : ∀ T ∈ 𝒯, T = closure (T ∩ D) := by
      rintro _ ⟨B, hB, rfl⟩
      refine Set.Subset.antisymm ?_
        ((closure_mono Set.inter_subset_left).trans ((hℬ_cl B hB).inter hK_cl).closure_eq.subset)
      intro x ⟨hxB, hxK⟩
      by_cases hxp : x = p
      · subst hxp
        rw [mem_closure_iff]
        intro O hO hxO
        rw [mem_closure_iff] at hp_cl
        rcases hp_cl (O ∩ interior B) (hO.inter isOpen_interior) ⟨hxO, hℬ_int B hB⟩ with
          ⟨y, ⟨hyO, hyiB⟩, hyK, hyne⟩
        exact ⟨y, hyO, ⟨interior_subset hyiB, hyK⟩, hyK, hyne⟩
      · exact subset_closure ⟨⟨hxB, hxK⟩, hxK, hxp⟩
    have hpK : p ∈ K := hK_cl.closure_eq ▸ closure_mono Set.sdiff_subset hp_cl
    have h𝒯_mem : ∀ T ∈ 𝒯, p ∈ T := by
      rintro _ ⟨B, hB, rfl⟩
      exact ⟨interior_subset (hℬ_int B hB), hpK⟩
    have h𝒯_base : ∀ O : Set X, IsOpen O → p ∈ O → ∃ T ∈ 𝒯, T ⊆ O := by
      intro O hO hpO
      rcases hℬ_ref O hO hpO with ⟨B, hB, hBO⟩
      exact ⟨B ∩ K, ⟨B, hB, rfl⟩, Set.inter_subset_left.trans hBO⟩
    refine ⟨(part1 hM3 D hK_sub p 𝒯 h𝒯_cl h𝒯_cp h𝒯_trace h𝒯_mem h𝒯_base).1, ?_⟩
    intro hp_intK
    refine (part1 hM3 D hK_sub p 𝒯 h𝒯_cl h𝒯_cp h𝒯_trace h𝒯_mem h𝒯_base).2 ?_
    rintro _ ⟨B, hB, rfl⟩
    rw [interior_inter]
    exact ⟨hℬ_int B hB, hp_intK⟩

end Proj
