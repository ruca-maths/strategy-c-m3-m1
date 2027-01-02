import Proj.Statements.L0281
import Proj.Lemmas.L0002
import Proj.Lemmas.L0004
import Proj.Lemmas.L0005
import Proj.Lemmas.L0007
import Proj.Lemmas.L0013
import Proj.Lemmas.L0024
import Proj.Lemmas.L0053
import Proj.Lemmas.L0146
import Proj.Lemmas.L0186
import Proj.Lemmas.L0270
import Proj.Lemmas.L0280

/-!
# Proof of Lemma `L-0281`

Informal proof: `ledger/proofs/L-0281.md`, with self-contained helper lemmas
matching `L-0166`(1), `L-0183`/`L-0184`(1), and `L-0151`(1) / `L-0179`(1).

Formally-verified dependencies:
`Proj.L0002`, `Proj.L0004`, `Proj.L0005`, `Proj.L0007`, `Proj.L0013`,
`Proj.L0024`, `Proj.L0053`, `Proj.L0146`, `Proj.L0186`, `Proj.L0270`, `Proj.L0280`.
-/

namespace Proj

open Aux.L0188 Aux.L0281

section Helpers

/-- Helper: if `S` is a closed discrete subset of a `T₁` space `X`, then
`fun a : S => ({a.1} : Set X)` is a discrete indexed family of closed sets. -/
private lemma discrete_singletons_of_isClosed_discrete
    {X : Type} [TopologicalSpace X] [T1Space X]
    {D : Set X} (hDcl : IsClosed D) (hDdisc : DiscreteTopology D) :
    (∀ a : ↥D, IsClosed ({a.1} : Set X)) ∧
    (∀ z : X, ∃ O : Set X, IsOpen O ∧ z ∈ O ∧
      {a : ↥D | (O ∩ {a.1}).Nonempty}.Subsingleton) := by
  refine ⟨fun _ => isClosed_singleton, fun z => ?_⟩
  by_cases hz : z ∈ D
  · have hopen_sub : IsOpen ({(⟨z, hz⟩ : ↥D)} : Set ↥D) := isOpen_discrete _
    rcases isOpen_induced_iff.mp hopen_sub with ⟨O, hOopen, hOeq⟩
    refine ⟨O, hOopen, ?_, ?_⟩
    · have : (⟨z, hz⟩ : ↥D) ∈ Subtype.val ⁻¹' O := by rw [hOeq]; rfl
      exact this
    · intro a ha b hb
      have ha' : a ∈ Subtype.val ⁻¹' O := by
        rcases ha with ⟨x, hxO, rfl⟩; exact hxO
      have hb' : b ∈ Subtype.val ⁻¹' O := by
        rcases hb with ⟨x, hxO, rfl⟩; exact hxO
      rw [hOeq] at ha' hb'
      exact ha'.trans hb'.symm
  · refine ⟨Dᶜ, hDcl.isOpen_compl, hz, ?_⟩
    intro a ha
    rcases ha with ⟨x, hxD, rfl⟩
    exact (hxD a.2).elim

/-- Helper: a subset `E` of a closed discrete set `D` is closed and discrete. -/
private lemma isClosed_discrete_of_subset
    {X : Type} [TopologicalSpace X]
    {D E : Set X} (hDcl : IsClosed D) (hDdisc : DiscreteTopology D) (hED : E ⊆ D) :
    IsClosed E ∧ DiscreteTopology E := by
  have hEcl : IsClosed E := by
    rw [← closure_subset_iff_isClosed]
    intro z hz
    have hzD : z ∈ D := hDcl.closure_eq ▸ closure_mono hED hz
    have hopen_sub : IsOpen ({(⟨z, hzD⟩ : ↥D)} : Set ↥D) := isOpen_discrete _
    rcases isOpen_induced_iff.mp hopen_sub with ⟨O, hOopen, hOeq⟩
    have hzO : z ∈ O := by
      have : (⟨z, hzD⟩ : ↥D) ∈ Subtype.val ⁻¹' O := by rw [hOeq]; rfl
      exact this
    rcases mem_closure_iff.mp hz O hOopen hzO with ⟨w, hwO, hwE⟩
    have hw_eq : (⟨w, hED hwE⟩ : ↥D) = ⟨z, hzD⟩ := by
      have : (⟨w, hED hwE⟩ : ↥D) ∈ Subtype.val ⁻¹' O := hwO
      rwa [hOeq] at this
    have : w = z := congrArg Subtype.val hw_eq
    exact this ▸ hwE
  refine ⟨hEcl, ?_⟩
  rw [discreteTopology_iff_forall_isOpen]
  intro s
  let t : Set ↥D := (Set.inclusion hED) '' s
  have ht : IsOpen t := isOpen_discrete t
  have hpre : (Set.inclusion hED) ⁻¹' t = s := Set.preimage_image_eq s (Set.inclusion_injective hED)
  rw [← hpre]
  exact ht.preimage (continuous_inclusion hED)

/-- Helper: if `ℋ : ι → Set X` is a discrete family of sets in `X`, `C : ι → Set X`
satisfies `∀ i, C i ⊆ ℋ i`, and `x ∈ closure (⋃ i, C i)`, then there exists `i₀`
such that `x ∈ closure (C i₀)`. -/
private lemma exists_mem_closure_of_discrete
    {X : Type} [TopologicalSpace X] {ι : Type*}
    {ℋ C : ι → Set X}
    (hCH : ∀ i, C i ⊆ ℋ i)
    {x : X}
    (hdisc : ∃ O : Set X, IsOpen O ∧ x ∈ O ∧ {i : ι | (O ∩ ℋ i).Nonempty}.Subsingleton)
    (hx : x ∈ closure (⋃ i, C i)) :
    ∃ i₀, x ∈ closure (C i₀) := by
  rcases hdisc with ⟨O, hOopen, hxO, hsub⟩
  rcases mem_closure_iff.mp hx O hOopen hxO with ⟨w, hwO, hwU⟩
  rcases Set.mem_iUnion.mp hwU with ⟨i₀, hwC⟩
  refine ⟨i₀, mem_closure_iff.mpr ?_⟩
  intro U hUopen hxU
  rcases mem_closure_iff.mp hx (U ∩ O) (hUopen.inter hOopen) ⟨hxU, hxO⟩ with ⟨y, ⟨hyU, hyO⟩, hyUnion⟩
  rcases Set.mem_iUnion.mp hyUnion with ⟨j, hyC⟩
  have hi₀_mem : i₀ ∈ {i : ι | (O ∩ ℋ i).Nonempty} := ⟨w, hwO, hCH i₀ hwC⟩
  have hj_mem : j ∈ {i : ι | (O ∩ ℋ i).Nonempty} := ⟨y, hyO, hCH j hyC⟩
  have hj_eq : j = i₀ := hsub hj_mem hi₀_mem
  exact ⟨y, hyU, hj_eq ▸ hyC⟩

/-- Helper: for any closure-preserving family `𝒲`, `closure '' 𝒲` is closure-preserving. -/
private lemma isClosurePreserving_image_closure
    {X : Type} [TopologicalSpace X] {𝒲 : Set (Set X)} (hcp : IsClosurePreserving 𝒲) :
    IsClosurePreserving (closure '' 𝒲) := by
  intro 𝒜' h𝒜'
  let 𝒮 : Set (Set X) := {W ∈ 𝒲 | closure W ∈ 𝒜'}
  have h𝒮 : 𝒮 ⊆ 𝒲 := fun _ h => h.1
  have h1 : ⋃₀ 𝒮 ⊆ ⋃₀ 𝒜' := by
    rintro x ⟨W, hW, hx⟩
    exact ⟨closure W, hW.2, subset_closure hx⟩
  have h2 : ⋃₀ 𝒜' ⊆ closure (⋃₀ 𝒮) := by
    rintro x ⟨A, hA, hx⟩
    rcases h𝒜' hA with ⟨W, hW, rfl⟩
    exact closure_mono (Set.subset_sUnion_of_mem (show W ∈ 𝒮 from ⟨hW, hA⟩)) hx
  have hcl_eq : closure (⋃₀ 𝒜') = closure (⋃₀ 𝒮) :=
    Set.Subset.antisymm (closure_minimal h2 isClosed_closure) (closure_mono h1)
  rw [hcl_eq, hcp 𝒮 h𝒮]
  ext x
  simp only [Set.mem_iUnion, 𝒮, Set.mem_ofPred_eq]
  constructor
  · rintro ⟨W, ⟨hW, hclW⟩, hx⟩
    exact ⟨closure W, hclW, by simpa [closure_closure] using hx⟩
  · rintro ⟨A, hA, hx⟩
    rcases h𝒜' hA with ⟨W, hW, rfl⟩
    exact ⟨W, ⟨hW, hA⟩, by simpa [closure_closure] using hx⟩

/-- Helper: adding `∅` preserves `IsClosurePreserving`. -/
private lemma isClosurePreserving_insert_empty
    {X : Type} [TopologicalSpace X] {𝒪 : Set (Set X)} (hcp : IsClosurePreserving 𝒪) :
    IsClosurePreserving (insert ∅ 𝒪) := by
  intro 𝒜' h𝒜'
  let 𝒜₀ : Set (Set X) := 𝒜' \ {∅}
  have h𝒜₀ : 𝒜₀ ⊆ 𝒪 := fun A h => (h𝒜' h.1).resolve_left h.2
  have hunion : ⋃₀ 𝒜' = ⋃₀ 𝒜₀ := by
    ext x; constructor
    · rintro ⟨A, hA, hx⟩
      have hne : A ≠ ∅ := fun h => by subst h; exact hx
      exact ⟨A, ⟨hA, hne⟩, hx⟩
    · rintro ⟨A, hA, hx⟩
      exact ⟨A, hA.1, hx⟩
  rw [hunion, hcp 𝒜₀ h𝒜₀]
  ext x; simp only [Set.mem_iUnion, 𝒜₀, Set.mem_diff, Set.mem_singleton_iff]
  constructor
  · rintro ⟨A, ⟨hA, _⟩, hx⟩; exact ⟨A, hA, hx⟩
  · rintro ⟨A, hA, hx⟩
    refine ⟨A, ⟨hA, ?_⟩, hx⟩
    rintro rfl; simp at hx

/-- Helper: for any closed CP family `ℬ`, `⋃₀ ℬ'` is closed for every `ℬ' ⊆ ℬ`. -/
private lemma isClosed_sUnion_of_cp_closed
    {X : Type} [TopologicalSpace X] {ℬ : Set (Set X)}
    (hcl : ∀ B ∈ ℬ, IsClosed B) (hcp : IsClosurePreserving ℬ)
    {ℬ' : Set (Set X)} (hℬ' : ℬ' ⊆ ℬ) :
    IsClosed (⋃₀ ℬ') := by
  rw [← closure_eq_iff_isClosed, hcp ℬ' hℬ']
  ext x; simp only [Set.mem_iUnion, Set.mem_sUnion]
  constructor
  · rintro ⟨B, hB, hx⟩
    exact ⟨B, hB, (hcl B (hℬ' hB)).closure_eq ▸ hx⟩
  · rintro ⟨B, hB, hx⟩
    exact ⟨B, hB, subset_closure hx⟩

/-- Helper: for a family `ℬ` of closed sets, `IsClosurePreserving ℬ` iff
for all `ℬ' ⊆ ℬ`, `IsClosed (⋃₀ ℬ')`. -/
private lemma isClosurePreserving_of_isClosed_sUnion
    {X : Type} [TopologicalSpace X] {ℬ : Set (Set X)}
    (hcl : ∀ B ∈ ℬ, IsClosed B)
    (hsU : ∀ ℬ' ⊆ ℬ, IsClosed (⋃₀ ℬ')) :
    IsClosurePreserving ℬ := by
  intro ℬ' hℬ'
  rw [(hsU ℬ' hℬ').closure_eq]
  ext x; simp only [Set.mem_sUnion, Set.mem_iUnion]
  constructor
  · rintro ⟨B, hB, hx⟩
    exact ⟨B, hB, subset_closure hx⟩
  · rintro ⟨B, hB, hx⟩
    exact ⟨B, hB, (hcl B (hℬ' hB)).closure_eq ▸ hx⟩

/-- Helper matching `L-0166`(1): outside a closed set `E` with `Eᶜ ⊆ CCP X`,
the members of a closed CP family `ℬ` disjoint from `E` can be locally
approximated by an open CP family `𝒪` (`interior B ⊆ U ⊆ O`). -/
private lemma l0166_1
    {X : Type} [TopologicalSpace X] (hM3 : IsM3 X)
    {E : Set X} (hE : IsClosed E) (hEccp : Eᶜ ⊆ CCP X)
    {ℬ : Set (Set X)} (hℬcl : ∀ B ∈ ℬ, IsClosed B) (hℬcp : IsClosurePreserving ℬ) :
    ∃ 𝒪 : Set (Set X),
      (∀ U ∈ 𝒪, IsOpen U) ∧ IsClosurePreserving 𝒪 ∧
      ∀ B ∈ ℬ, Disjoint B E → ∀ O : Set X, IsOpen O → B ⊆ O →
        ∃ U ∈ 𝒪, interior B ⊆ U ∧ U ⊆ O := by
  haveI : T1Space X := (Proj.L0002 X hM3).1
  let Y : Set X := Eᶜ
  have hYopen : IsOpen Y := hE.isOpen_compl
  have hM3Y : IsM3 ↥Y := Proj.L0005 X Y hM3
  haveI : T1Space ↥Y := (Proj.L0002 ↥Y hM3Y).1
  -- Subspace closure formula from L-0004
  have hsubcl : ∀ A : Set X, A ⊆ Y →
      Subtype.val '' closure ((Subtype.val ⁻¹' A) : Set ↥Y) = closure A ∩ Y :=
    (Proj.L0004 X Y).1
  -- Choose CP open neighborhood base 𝒰 x for each x ∈ Y
  have h𝒰_ex : ∀ x : ↥Y, ∃ 𝒰 : Set (Set X),
      (∀ U ∈ 𝒰, IsOpen U) ∧ IsClosurePreserving 𝒰 ∧
      (∀ U ∈ 𝒰, x.1 ∈ U) ∧
      ∀ O : Set X, IsOpen O → x.1 ∈ O → ∃ U ∈ 𝒰, U ⊆ O :=
    fun x => hEccp x.2
  choose 𝒰 h𝒰_open h𝒰_cp h𝒰_mem h𝒰_base using h𝒰_ex
  -- Pull back disjoint members of ℬ to ↥Y
  let ℬ_Y : Set (Set ↥Y) := (fun B => Subtype.val ⁻¹' B) '' {B ∈ ℬ | Disjoint B E}
  have hℬY_cl : ∀ T ∈ ℬ_Y, IsClosed T := by
    rintro _ ⟨B, ⟨hB, _⟩, rfl⟩
    exact (hℬcl B hB).preimage continuous_subtype_val
  have hℬY_cp : IsClosurePreserving ℬ_Y := by
    apply isClosurePreserving_of_isClosed_sUnion hℬY_cl
    intro 𝒯' h𝒯'
    let ℬ' : Set (Set X) := {B ∈ ℬ | Disjoint B E ∧ Subtype.val ⁻¹' B ∈ 𝒯'}
    have hℬ'sub : ℬ' ⊆ ℬ := fun _ h => h.1
    have hclX : IsClosed (⋃₀ ℬ') := isClosed_sUnion_of_cp_closed hℬcl hℬcp hℬ'sub
    have heq : ⋃₀ 𝒯' = Subtype.val ⁻¹' (⋃₀ ℬ') := by
      ext y; constructor
      · rintro ⟨T, hT, hy⟩
        rcases h𝒯' hT with ⟨B, ⟨hB, hdisj⟩, rfl⟩
        exact ⟨B, ⟨hB, hdisj, hT⟩, hy⟩
      · rintro ⟨B, ⟨_, _, hT⟩, hy⟩
        exact ⟨Subtype.val ⁻¹' B, hT, hy⟩
    rw [heq]
    exact hclX.preimage continuous_subtype_val
  -- Apply L-0186 on ↥Y to ℬ_Y and Set.univ
  rcases Proj.L0186 ↥Y hM3Y ℬ_Y hℬY_cl hℬY_cp Set.univ with ⟨D, hD, _, hDdense⟩
  -- For each n, obtain discrete open neighborhoods V n a of a.1 in ↥Y
  have hV_ex : ∀ n : ℕ, ∃ V : ↥(D n) → Set ↥Y,
      (∀ a, IsOpen (V a)) ∧
      (∀ z : ↥Y, ∃ O : Set ↥Y, IsOpen O ∧ z ∈ O ∧
        {a : ↥(D n) | (O ∩ V a).Nonempty}.Subsingleton) ∧
      (∀ a, a.1 ∈ V a) := by
    intro n
    have ⟨hFcl, hFdisc⟩ := discrete_singletons_of_isClosed_discrete (hD n).1 (hD n).2
    rcases Proj.L0024 ↥Y hM3Y ↥(D n) (fun a => {a.1}) (fun _ => Set.univ)
      hFcl hFdisc (fun _ => isOpen_univ) (fun _ _ _ => trivial) with
      ⟨V, hVopen, hVdisc, hVsub⟩
    exact ⟨V, hVopen, hVdisc, fun a => (hVsub a).1 rfl⟩
  choose V hV_open hV_disc hV_mem using hV_ex
  -- Closed-set neighborhood operator G on X (L-0007) and monotone normality H on X (L-0013)
  rcases Proj.L0007 X hM3 with ⟨G, hG1, hG2, hG3, hG4⟩
  rcases (Proj.L0013 X hM3).2.2 with ⟨H, hH1, hH2⟩
  -- Define 𝒲
  let 𝒲 : Set (Set X) :=
    {W | ∃ B ∈ ℬ, Disjoint B E ∧
      ∃ φ : ∀ (n : ℕ) (a : ↥(D n)), a.1.1 ∈ B → Set X,
        (∀ n a ha, φ n a ha ∈ 𝒰 a.1 ∧
          φ n a ha ⊆ H B E ∩ G {a.1.1} n ∩ (Subtype.val '' V n a)) ∧
        W = ⋃ (n : ℕ) (a : ↥(D n)) (ha : a.1.1 ∈ B), φ n a ha}
  have h𝒲_open : ∀ W ∈ 𝒲, IsOpen W := by
    rintro W ⟨B, _, _, φ, hφ, rfl⟩
    refine isOpen_iUnion fun n => isOpen_iUnion fun a => isOpen_iUnion fun ha => ?_
    exact h𝒰_open a.1 (φ n a ha) (hφ n a ha).1
  -- Key property: if W is witnessed by B, then B ⊆ closure W
  have hB_sub_clW : ∀ (B : Set X) (hB : B ∈ ℬ) (hdisj : Disjoint B E)
      (φ : ∀ (n : ℕ) (a : ↥(D n)), a.1.1 ∈ B → Set X),
      (∀ n a ha, φ n a ha ∈ 𝒰 a.1) →
      B ⊆ closure (⋃ (n : ℕ) (a : ↥(D n)) (ha : a.1.1 ∈ B), φ n a ha) := by
    intro B hB hdisj φ hφ x hxB
    have hxY : x ∈ Y := Set.disjoint_left.mp hdisj hxB
    have hT_mem : (Subtype.val ⁻¹' B : Set ↥Y) ∈ ℬ_Y := ⟨B, ⟨hB, hdisj⟩, rfl⟩
    have hcl_eq : closure (Subtype.val ⁻¹' B ∩ ⋃ n, D n : Set ↥Y) = Subtype.val ⁻¹' B := by
      have := hDdense _ hT_mem
      simpa [(hℬY_cl _ hT_mem).closure_eq] using this
    have hx_sub : (⟨x, hxY⟩ : ↥Y) ∈ closure (Subtype.val ⁻¹' B ∩ ⋃ n, D n : Set ↥Y) := by
      rw [hcl_eq]; exact hxB
    have hsub_in_Y :
        (Subtype.val '' (Subtype.val ⁻¹' B ∩ ⋃ n, D n) : Set X) ⊆
        ⋃ (n : ℕ) (a : ↥(D n)) (ha : a.1.1 ∈ B), φ n a ha := by
      rintro z ⟨y, ⟨hyB, hyD⟩, rfl⟩
      rcases Set.mem_iUnion.mp hyD with ⟨n, hyDn⟩
      exact Set.mem_iUnion.mpr ⟨n, Set.mem_iUnion.mpr ⟨⟨y, hyDn⟩, Set.mem_iUnion.mpr ⟨hyB,
        h𝒰_mem y (φ n ⟨y, hyDn⟩ hyB) (hφ n ⟨y, hyDn⟩ hyB)⟩⟩⟩
    have hcl_im : x ∈ Subtype.val '' closure (Subtype.val ⁻¹' B ∩ ⋃ n, D n : Set ↥Y) :=
      ⟨⟨x, hxY⟩, hx_sub, rfl⟩
    have hpre_eq : (Subtype.val ⁻¹' (Subtype.val '' (Subtype.val ⁻¹' B ∩ ⋃ n, D n)) : Set ↥Y) =
        Subtype.val ⁻¹' B ∩ ⋃ n, D n :=
      Set.preimage_image_eq _ Subtype.val_injective
    have hsub_Y : Subtype.val '' (Subtype.val ⁻¹' B ∩ ⋃ n, D n : Set ↥Y) ⊆ Y := by
      rintro _ ⟨y, _, rfl⟩; exact y.2
    have h := hsubcl _ hsub_Y
    rw [hpre_eq] at h
    have hx_cl : x ∈ closure (Subtype.val '' (Subtype.val ⁻¹' B ∩ ⋃ n, D n : Set ↥Y)) := by
      have : x ∈ closure (Subtype.val '' (Subtype.val ⁻¹' B ∩ ⋃ n, D n : Set ↥Y)) ∩ Y :=
        h ▸ hcl_im
      exact this.1
    exact closure_mono hsub_in_Y hx_cl
  -- Helper: G is antitone in n
  have hG_anti : ∀ (F : Set X), IsClosed F → ∀ {m n : ℕ}, m ≤ n → G F n ⊆ G F m := by
    intro F hF m n hmn
    induction hmn with
    | refl => exact Set.Subset.rfl
    | step _ ih => exact (hG1 F hF _).2.2.trans ih
  -- Step 4: 𝒲 is CP in X
  have h𝒲_cp : IsClosurePreserving 𝒲 := by
    intro 𝒲' h𝒲'
    refine Set.Subset.antisymm ?_ ?_
    · intro x hx
      by_cases hempty : 𝒲' = ∅
      · subst hempty; simp at hx
      have hrep : ∀ W : ↥𝒲', ∃ B ∈ ℬ, Disjoint B E ∧
          ∃ φ : ∀ (n : ℕ) (a : ↥(D n)), a.1.1 ∈ B → Set X,
            (∀ n a ha, φ n a ha ∈ 𝒰 a.1 ∧
              φ n a ha ⊆ H B E ∩ G {a.1.1} n ∩ (Subtype.val '' V n a)) ∧
            W.1 = ⋃ (n : ℕ) (a : ↥(D n)) (ha : a.1.1 ∈ B), φ n a ha :=
        fun W => h𝒲' W.2
      choose BW hBW_mem hBW_disj φW hφW hW_eq using hrep
      let F : Set X := ⋃₀ {B | ∃ W : ↥𝒲', B = BW W}
      have hFsub : {B | ∃ W : ↥𝒲', B = BW W} ⊆ ℬ := by
        rintro _ ⟨W, rfl⟩; exact hBW_mem W
      have hFcl : IsClosed F := isClosed_sUnion_of_cp_closed hℬcl hℬcp hFsub
      have hFdisj : Disjoint F E := by
        rw [Set.disjoint_left]
        rintro z ⟨B, ⟨W, rfl⟩, hzB⟩
        exact Set.disjoint_left.mp (hBW_disj W) hzB
      by_cases hxF : x ∈ F
      · rcases hxF with ⟨B, ⟨W, rfl⟩, hxB⟩
        refine Set.mem_iUnion₂.mpr ⟨W.1, W.2, ?_⟩
        rw [hW_eq W]
        exact hB_sub_clW (BW W) (hBW_mem W) (hBW_disj W) (φW W)
          (fun n a ha => (hφW W n a ha).1) hxB
      · -- Case 4b: x ∉ F. First show x ∈ Y = Eᶜ.
        have hxY : x ∈ Y := by
          have hunion_sub : ⋃₀ 𝒲' ⊆ H F E := by
            rintro z ⟨W, hW, hzW⟩
            let w : ↥𝒲' := ⟨W, hW⟩
            change z ∈ w.1 at hzW
            rw [hW_eq w] at hzW
            rcases Set.mem_iUnion.mp hzW with ⟨n, hzW⟩
            rcases Set.mem_iUnion.mp hzW with ⟨a, hzW⟩
            rcases Set.mem_iUnion.mp hzW with ⟨ha, hzφ⟩
            have hHsub : H (BW w) E ⊆ H F E :=
              hH2 (BW w) E F E (hℬcl _ (hBW_mem w)) hE (hBW_disj w)
                hFcl hE hFdisj (Set.subset_sUnion_of_mem ⟨w, rfl⟩) Set.Subset.rfl
            exact hHsub ((hφW w n a ha).2 hzφ).1.1
          exact (hH1 F E hFcl hE hFdisj).2.2 (closure_mono hunion_sub hx)
        -- Obtain n₀ from L-0007(4)
        rcases hG4 F hFcl x hxF with ⟨n₀, hn₀⟩
        let A_ge : Set X :=
          ⋃ (W : ↥𝒲') (n : ℕ) (_ : n₀ ≤ n) (a : ↥(D n)) (ha : a.1.1 ∈ BW W), φW W n a ha
        let A_lt : Set X :=
          ⋃ n ∈ Finset.range n₀,
            ⋃ (a : ↥(D n)),
              ⋃ (W : ↥𝒲') (ha : a.1.1 ∈ BW W), φW W n a ha
        have hdecomp : ⋃₀ 𝒲' ⊆ A_ge ∪ A_lt := by
          rintro z ⟨W, hW, hzW⟩
          let w : ↥𝒲' := ⟨W, hW⟩
          change z ∈ w.1 at hzW
          rw [hW_eq w] at hzW
          rcases Set.mem_iUnion.mp hzW with ⟨n, hzW⟩
          rcases Set.mem_iUnion.mp hzW with ⟨a, hzW⟩
          rcases Set.mem_iUnion.mp hzW with ⟨ha, hzφ⟩
          by_cases hle : n₀ ≤ n
          · left
            exact Set.mem_iUnion.mpr ⟨w, Set.mem_iUnion.mpr ⟨n, Set.mem_iUnion.mpr ⟨hle,
              Set.mem_iUnion.mpr ⟨a, Set.mem_iUnion.mpr ⟨ha, hzφ⟩⟩⟩⟩⟩
          · right
            have hlt : n ∈ Finset.range n₀ := Finset.mem_range.mpr (Nat.lt_of_not_ge hle)
            exact Set.mem_biUnion hlt (Set.mem_iUnion.mpr ⟨a,
              Set.mem_iUnion.mpr ⟨w, Set.mem_iUnion.mpr ⟨ha, hzφ⟩⟩⟩)
        have hAge_sub : A_ge ⊆ ⋃ y ∈ F, G {y} n₀ := by
          rintro z hz
          rcases Set.mem_iUnion.mp hz with ⟨w, hz⟩
          rcases Set.mem_iUnion.mp hz with ⟨n, hz⟩
          rcases Set.mem_iUnion.mp hz with ⟨hle, hz⟩
          rcases Set.mem_iUnion.mp hz with ⟨a, hz⟩
          rcases Set.mem_iUnion.mp hz with ⟨ha, hzφ⟩
          have haF : a.1.1 ∈ F := Set.subset_sUnion_of_mem (show BW w ∈ {B | ∃ W : ↥𝒲', B = BW W} from ⟨w, rfl⟩) ha
          have hzG : z ∈ G {a.1.1} n := ((hφW w n a ha).2 hzφ).1.2
          have hzGn₀ : z ∈ G {a.1.1} n₀ := hG_anti {a.1.1} isClosed_singleton hle hzG
          exact Set.mem_biUnion haF hzGn₀
        have hx_not_ge : x ∉ closure A_ge := fun h => hn₀ (closure_mono hAge_sub h)
        have hx_union : x ∈ closure A_ge ∪ closure A_lt := by
          rw [← closure_union]
          exact closure_mono hdecomp hx
        have hx_lt : x ∈ closure A_lt := hx_union.resolve_left hx_not_ge
        -- Finite union of closures
        have hcl_fin : closure A_lt =
            ⋃ n ∈ Finset.range n₀,
              closure (⋃ (a : ↥(D n)), ⋃ (W : ↥𝒲') (ha : a.1.1 ∈ BW W), φW W n a ha) := by
          exact (Finset.closure_biUnion _ _).trans rfl
        rw [hcl_fin] at hx_lt
        rcases Set.mem_iUnion₂.mp hx_lt with ⟨n, _, hx_n⟩
        -- Discreteness of V n in ↥Y (hence in X since Y is open)
        rcases hV_disc n ⟨x, hxY⟩ with ⟨O_sub, hOsub_open, hxOsub, hOsub_disc⟩
        have hOx_open : IsOpen (Subtype.val '' O_sub) :=
          hYopen.isOpenMap_subtypeVal O_sub hOsub_open
        have hx_Ox : x ∈ Subtype.val '' O_sub := ⟨⟨x, hxY⟩, hxOsub, rfl⟩
        have hOx_disc : {a : ↥(D n) | (Subtype.val '' O_sub ∩ Subtype.val '' V n a).Nonempty}.Subsingleton := by
          intro a ha b hb
          apply hOsub_disc
          · rcases ha with ⟨z, ⟨y₁, hy₁, rfl⟩, ⟨y₂, hy₂, hyeq⟩⟩
            have : y₁ = y₂ := Subtype.val_injective hyeq.symm
            exact ⟨y₁, hy₁, this ▸ hy₂⟩
          · rcases hb with ⟨z, ⟨y₁, hy₁, rfl⟩, ⟨y₂, hy₂, hyeq⟩⟩
            have : y₁ = y₂ := Subtype.val_injective hyeq.symm
            exact ⟨y₁, hy₁, this ▸ hy₂⟩
        let C_n : ↥(D n) → Set X := fun a => ⋃ (W : ↥𝒲') (ha : a.1.1 ∈ BW W), φW W n a ha
        have hCn_sub : ∀ a : ↥(D n), C_n a ⊆ Subtype.val '' V n a := by
          intro a z hz
          rcases Set.mem_iUnion.mp hz with ⟨w, hz⟩
          rcases Set.mem_iUnion.mp hz with ⟨ha, hzφ⟩
          exact ((hφW w n a ha).2 hzφ).2
        rcases exists_mem_closure_of_discrete hCn_sub ⟨_, hOx_open, hx_Ox, hOx_disc⟩ hx_n with
          ⟨a₀, hx_a₀⟩
        -- Use CP property of 𝒰 a₀.1
        let 𝒮₀ : Set (Set X) := {U | ∃ (w : ↥𝒲') (ha : a₀.1.1 ∈ BW w), U = φW w n a₀ ha}
        have h𝒮₀_sub : 𝒮₀ ⊆ 𝒰 a₀.1 := by
          rintro _ ⟨w, ha, rfl⟩; exact (hφW w n a₀ ha).1
        have h𝒮₀_eq : C_n a₀ = ⋃₀ 𝒮₀ := by
          ext z; simp only [C_n, 𝒮₀, Set.mem_iUnion, Set.mem_sUnion, Set.mem_ofPred_eq]
          constructor
          · rintro ⟨w, ha, hz⟩; exact ⟨φW w n a₀ ha, ⟨w, ha, rfl⟩, hz⟩
          · rintro ⟨_, ⟨w, ha, rfl⟩, hz⟩; exact ⟨w, ha, hz⟩
        rw [h𝒮₀_eq, h𝒰_cp a₀.1 𝒮₀ h𝒮₀_sub] at hx_a₀
        rcases Set.mem_iUnion₂.mp hx_a₀ with ⟨U, ⟨w, ha, rfl⟩, hxU⟩
        refine Set.mem_iUnion₂.mpr ⟨w.1, w.2, ?_⟩
        rw [hW_eq w]
        exact closure_mono (fun z hz =>
          Set.mem_iUnion.mpr ⟨n, Set.mem_iUnion.mpr ⟨a₀, Set.mem_iUnion.mpr ⟨ha, hz⟩⟩⟩) hxU
    · intro x hx
      rcases Set.mem_iUnion₂.mp hx with ⟨W, hW, hxW⟩
      exact closure_mono (Set.subset_sUnion_of_mem hW) hxW
  -- Step 5: pass to regular closed interiors via L-0053(a)
  have hcl𝒲_cp : IsClosurePreserving (closure '' 𝒲) := isClosurePreserving_image_closure h𝒲_cp
  have hcl𝒲_reg : ∀ K ∈ (closure '' 𝒲), IsClosed K ∧ closure (interior K) = K := by
    rintro _ ⟨W, hW, rfl⟩
    refine ⟨isClosed_closure, Set.Subset.antisymm ?_ ?_⟩
    · exact closure_minimal interior_subset isClosed_closure
    · exact closure_mono (subset_interior_iff_isOpen.mpr (h𝒲_open W hW) |>.trans
        (interior_mono subset_closure))
  have ⟨hO₀_cp, hO₀_open⟩ := (Proj.L0053 X).1 (closure '' 𝒲) hcl𝒲_cp hcl𝒲_reg
  let 𝒪 : Set (Set X) := insert ∅ (interior '' (closure '' 𝒲))
  refine ⟨𝒪, ?_, isClosurePreserving_insert_empty hO₀_cp, ?_⟩
  · rintro U (rfl | hU)
    · exact isOpen_empty
    · exact hO₀_open U hU
  · intro B hB hdisj O hOopen hBO
    let C : Set X := Oᶜ ∪ E
    have hCcl : IsClosed C := hOopen.isClosed_compl.union hE
    have hBCdisj : Disjoint B C := by
      rw [Set.disjoint_left]
      rintro z hzB (hzO | hzE)
      · exact hzO (hBO hzB)
      · exact Set.disjoint_left.mp hdisj hzB hzE
    let O₁ : Set X := H B C
    have ⟨hO₁open, hBO₁, hclO₁⟩ := hH1 B C (hℬcl B hB) hCcl hBCdisj
    have hO₁_sub_EB : O₁ ⊆ H B E :=
      hH2 B C B E (hℬcl B hB) hCcl hBCdisj (hℬcl B hB) hE hdisj Set.Subset.rfl Set.subset_union_right
    have hclO₁_sub_O : closure O₁ ⊆ O := by
      intro z hz
      have : z ∉ Oᶜ ∪ E := hclO₁ hz
      exact by_contra fun h => this (Or.inl h)
    have hφ_ex : ∀ (n : ℕ) (a : ↥(D n)) (_ : a.1.1 ∈ B),
        ∃ U ∈ 𝒰 a.1, U ⊆ O₁ ∩ G {a.1.1} n ∩ (Subtype.val '' V n a) := by
      intro n a ha
      have hopen : IsOpen (O₁ ∩ G {a.1.1} n ∩ (Subtype.val '' V n a)) :=
        (hO₁open.inter (hG1 {a.1.1} isClosed_singleton n).1).inter
          (hYopen.isOpenMap_subtypeVal (V n a) (hV_open n a))
      have haG : a.1.1 ∈ G {a.1.1} n := by
        have := (hG3 {a.1.1} isClosed_singleton).1
        exact Set.mem_iInter.mp (this ▸ rfl) n
      have hmem : a.1.1 ∈ O₁ ∩ G {a.1.1} n ∩ (Subtype.val '' V n a) :=
        ⟨⟨hBO₁ ha, haG⟩, ⟨a.1, hV_mem n a, rfl⟩⟩
      exact h𝒰_base a.1 _ hopen hmem
    choose φ hφ_mem hφ_sub using hφ_ex
    let W : Set X := ⋃ (n : ℕ) (a : ↥(D n)) (ha : a.1.1 ∈ B), φ n a ha
    have hW_mem : W ∈ 𝒲 := ⟨B, hB, hdisj, φ, fun n a ha =>
      ⟨hφ_mem n a ha, (hφ_sub n a ha).trans fun z ⟨⟨hzO₁, hzG⟩, hzV⟩ => ⟨⟨hO₁_sub_EB hzO₁, hzG⟩, hzV⟩⟩,
      rfl⟩
    have hW_sub_O₁ : W ⊆ O₁ := by
      intro z hz
      rcases Set.mem_iUnion.mp hz with ⟨n, hz⟩
      rcases Set.mem_iUnion.mp hz with ⟨a, hz⟩
      rcases Set.mem_iUnion.mp hz with ⟨ha, hzφ⟩
      exact (hφ_sub n a ha hzφ).1.1
    have hB_sub_clW : B ⊆ closure W :=
      hB_sub_clW B hB hdisj φ (fun n a ha => hφ_mem n a ha)
    refine ⟨interior (closure W), Or.inr ⟨closure W, ⟨W, hW_mem, rfl⟩, rfl⟩, ?_, ?_⟩
    · exact interior_mono hB_sub_clW
    · exact interior_subset.trans ((closure_mono hW_sub_O₁).trans hclO₁_sub_O)

/-- Helper matching `L-0151`(1) / `L-0179`(1): if `E` is closed and `Eᶜ ⊆ CCP X`,
then `IX Eᶜ` holds. -/
private lemma ix_compl_of_isClosed_subset_ccp
    {X : Type} [TopologicalSpace X] (hM3 : IsM3 X)
    {E : Set X} (hE : IsClosed E) (hEccp : Eᶜ ⊆ CCP X) :
    IX Eᶜ := by
  haveI : T1Space X := (Proj.L0002 X hM3).1
  rcases (Proj.L0146 X hM3).2.2 with ⟨𝒬, hsemi, ⟨𝒬seq, h𝒬eq, h𝒬cp⟩, h𝒬cl⟩
  have hstep : ∀ k : ℕ, ∃ 𝒪 : Set (Set X),
      (∀ U ∈ 𝒪, IsOpen U) ∧ IsClosurePreserving 𝒪 ∧
      ∀ B ∈ 𝒬seq k, Disjoint B E → ∀ O : Set X, IsOpen O → B ⊆ O →
        ∃ U ∈ 𝒪, interior B ⊆ U ∧ U ⊆ O := by
    intro k
    have hk_cl : ∀ B ∈ 𝒬seq k, IsClosed B := fun B hB => h𝒬cl B (h𝒬eq ▸ Set.mem_iUnion.mpr ⟨k, hB⟩)
    exact l0166_1 hM3 hE hEccp hk_cl (h𝒬cp k)
  choose 𝒪seq h𝒪open h𝒪cp h𝒪approx using hstep
  refine ⟨𝒪seq, h𝒪open, h𝒪cp, ?_⟩
  intro x hxE O hOopen hxO
  have hO'open : IsOpen (O ∩ Eᶜ) := hOopen.inter hE.isOpen_compl
  rcases hsemi x (O ∩ Eᶜ) hO'open ⟨hxO, hxE⟩ with ⟨Q, hQ, hxintQ, hQsub⟩
  rw [h𝒬eq] at hQ
  rcases Set.mem_iUnion.mp hQ with ⟨k, hQk⟩
  have hdisj : Disjoint Q E := by
    rw [Set.disjoint_left]
    intro z hzQ hzE
    exact (hQsub hzQ).2 hzE
  rcases h𝒪approx k Q hQk hdisj (O ∩ Eᶜ) hO'open hQsub with ⟨U, hU, hsub1, hsub2⟩
  exact ⟨U, Set.mem_iUnion.mpr ⟨k, hU⟩, hsub1 hxintQ, hsub2.trans Set.inter_subset_left⟩

/-- Helper: in a regular space, every open neighborhood `O` of `p` contains
`closure V` for some open neighborhood `V` of `p`. -/
private lemma exists_isOpen_closure_subset'
    {X : Type} [TopologicalSpace X] [RegularSpace X]
    {O : Set X} {p : X} (hO : IsOpen O) (hp : p ∈ O) :
    ∃ V : Set X, IsOpen V ∧ p ∈ V ∧ closure V ⊆ O := by
  rcases (closed_nhds_basis p).mem_iff.mp (hO.mem_nhds hp) with ⟨K, ⟨hKnhds, hKcl⟩, hKO⟩
  rcases mem_nhds_iff.mp hKnhds with ⟨V, hVK, hVopen, hpV⟩
  exact ⟨V, hVopen, hpV, (closure_minimal hVK hKcl).trans hKO⟩

/-- Helper matching `L-0183` / `L-0184`(1): `interior (AH X) ⊆ CCP X` in any `M₃` space. -/
private lemma interior_ah_subset_ccp
    {X : Type} [TopologicalSpace X] (hM3 : IsM3 X) :
    interior (AH X) ⊆ CCP X := by
  have ⟨hT1, hReg⟩ := Proj.L0002 X hM3
  haveI : T1Space X := hT1
  haveI : RegularSpace X := hReg
  intro p hpint_ah
  by_cases hiso : IsOpen ({p} : Set X)
  · -- Isolated point: `{{p}}` is a CP open neighborhood base of `p`.
    refine ⟨{{p}}, fun _ h => by rwa [Set.mem_singleton_iff.mp h], ?_, ?_, ?_⟩
    · intro 𝒜' h𝒜'
      rcases Set.subset_singleton_iff_eq.mp h𝒜' with rfl | rfl <;> simp
    · rintro _ rfl; rfl
    · exact fun O _ hpO => ⟨{p}, rfl, Set.singleton_subset_iff.mpr hpO⟩
  · -- Non-isolated point: `p ∈ closure {p}ᶜ`.
    have hp_acc : p ∈ closure ({p}ᶜ : Set X) := by
      rw [mem_closure_iff]
      intro O hOopen hpO
      by_contra h
      push Not at h
      have : O = {p} := Set.Subset.antisymm
        (fun x hxO => by_contra fun hxp => Set.eq_empty_iff_forall_notMem.mp h x ⟨hxO, hxp⟩)
        (Set.singleton_subset_iff.mpr hpO)
      exact hiso (this ▸ hOopen)
    -- By regularity, pick open V with p ∈ V ⊆ closure V ⊆ interior (AH X).
    rcases exists_isOpen_closure_subset' isOpen_interior hpint_ah with
      ⟨V, hVopen, hpV, hclV_sub⟩
    let K : Set X := closure V
    have hKcl : IsClosed K := isClosed_closure
    have hKsub : K ⊆ AH X := hclV_sub.trans interior_subset
    have hpintK : p ∈ interior K := subset_interior_iff_isOpen.mpr hVopen |>.trans
      (interior_mono subset_closure) |>.trans Set.Subset.rfl hpV
    have hp_clK : p ∈ closure (K \ {p}) := by
      rw [mem_closure_iff]
      intro W hWopen hpW
      rcases mem_closure_iff.mp hp_acc (W ∩ V) (hWopen.inter hVopen) ⟨hpW, hpV⟩ with
        ⟨y, ⟨hyW, hyV⟩, hyp⟩
      exact ⟨y, hyW, subset_closure hyV, hyp⟩
    -- L-0270(3) on {p}: single CP closed neighborhood base ℬ of p.
    rcases (Proj.L0270 X hM3 {p} isClosed_singleton).2.2 with
      ⟨ℬ, hℬcl, hℬcp, hℬint, hℬbase⟩
    -- 𝒯 := (· ∩ K) '' ℬ is a closed CP family.
    let 𝒯 : Set (Set X) := (fun B => B ∩ K) '' ℬ
    have h𝒯cl : ∀ T ∈ 𝒯, IsClosed T := by
      rintro _ ⟨B, hB, rfl⟩; exact (hℬcl B hB).inter hKcl
    have h𝒯cp : IsClosurePreserving 𝒯 := by
      apply isClosurePreserving_of_isClosed_sUnion h𝒯cl
      intro 𝒯' h𝒯'
      let ℬ' : Set (Set X) := {B ∈ ℬ | B ∩ K ∈ 𝒯'}
      have heq : ⋃₀ 𝒯' = (⋃₀ ℬ') ∩ K := by
        ext z; constructor
        · rintro ⟨T, hT, hz⟩
          rcases h𝒯' hT with ⟨B, hB, rfl⟩
          exact ⟨⟨B, ⟨hB, hT⟩, hz.1⟩, hz.2⟩
        · rintro ⟨⟨B, ⟨_, hT⟩, hzB⟩, hzK⟩
          exact ⟨B ∩ K, hT, hzB, hzK⟩
      rw [heq]
      exact (isClosed_sUnion_of_cp_closed hℬcl hℬcp (show ℬ' ⊆ ℬ from fun _ h => h.1)).inter hKcl
    -- L-0186 on 𝒯 and Set.univ: simultaneously dense σ-closed-discrete sequence D.
    rcases Proj.L0186 X hM3 𝒯 h𝒯cl h𝒯cp Set.univ with ⟨D, hD, _, hDdense⟩
    let Dtot : Set X := ⋃ r : ℕ, D r
    have hTB_dense : ∀ B ∈ ℬ, B ∩ K ⊆ closure ((Dtot \ {p}) ∩ (B ∩ K)) := by
      intro B hB
      have hcl_eq : closure (B ∩ K ∩ Dtot) = B ∩ K := by
        have h := hDdense (B ∩ K) ⟨B, hB, rfl⟩
        rw [Set.inter_univ, ((hℬcl B hB).inter hKcl).closure_eq] at h
        exact h
      have hsub_diff : (B ∩ K) \ {p} ⊆ closure ((Dtot \ {p}) ∩ (B ∩ K)) := by
        intro y ⟨hyBK, hyp⟩
        rw [mem_closure_iff]
        intro W hWopen hyW
        have hy_cl : y ∈ closure (B ∩ K ∩ Dtot) := by rwa [hcl_eq]
        rcases mem_closure_iff.mp hy_cl (W ∩ {p}ᶜ)
          (hWopen.inter isClosed_singleton.isOpen_compl) ⟨hyW, hyp⟩ with
          ⟨w, ⟨hwW, hwp⟩, ⟨hwBK, hwD⟩⟩
        exact ⟨w, hwW, ⟨hwD, hwp⟩, hwBK⟩
      have hp_cl_diff : p ∈ closure ((B ∩ K) \ {p}) := by
        rw [mem_closure_iff]
        intro W hWopen hpW
        have hpintB : p ∈ interior B := hℬint B hB rfl
        rcases mem_closure_iff.mp hp_clK (W ∩ interior B)
          (hWopen.inter isOpen_interior) ⟨hpW, hpintB⟩ with
          ⟨w, ⟨hwW, hwintB⟩, ⟨hwK, hwp⟩⟩
        exact ⟨w, hwW, ⟨interior_subset hwintB, hwK⟩, hwp⟩
      intro y hyBK
      by_cases hyp : y = p
      · subst hyp
        exact closure_minimal hsub_diff isClosed_closure hp_cl_diff
      · exact hsub_diff ⟨hyBK, hyp⟩
    -- Stratified discrete open neighborhoods H r a ⊆ G {a.1} r
    rcases Proj.L0007 X hM3 with ⟨G, hG1, hG2, hG3, _⟩
    let E : ℕ → Set X := fun r => (D r ∩ K) \ {p}
    have hE_cl_disc : ∀ r : ℕ, IsClosed (E r) ∧ DiscreteTopology (E r) :=
      fun r => isClosed_discrete_of_subset (hD r).1 (hD r).2 (fun _ h => h.1.1)
    have hH_ex : ∀ r : ℕ, ∃ H : ↥(E r) → Set X,
        (∀ a, IsOpen (H a)) ∧
        (∀ z : X, ∃ O : Set X, IsOpen O ∧ z ∈ O ∧
          {a : ↥(E r) | (O ∩ H a).Nonempty}.Subsingleton) ∧
        (∀ a, a.1 ∈ H a ∧ H a ⊆ G {a.1} r) := by
      intro r
      have ⟨hFcl, hFdisc⟩ := discrete_singletons_of_isClosed_discrete (hE_cl_disc r).1 (hE_cl_disc r).2
      have hGopen : ∀ a : ↥(E r), IsOpen (G {a.1} r) :=
        fun a => (hG1 {a.1} isClosed_singleton r).1
      have hGsub : ∀ a : ↥(E r), ({a.1} : Set X) ⊆ G {a.1} r := fun a => by
        rw [Set.singleton_subset_iff]
        exact Set.mem_iInter.mp ((hG3 {a.1} isClosed_singleton).1 ▸ rfl) r
      rcases Proj.L0024 X hM3 ↥(E r) (fun a => {a.1}) (fun a => G {a.1} r)
        hFcl hFdisc hGopen hGsub with ⟨H, hHopen, hHdisc, hHsub⟩
      exact ⟨H, hHopen, hHdisc, fun a => ⟨(hHsub a).1 rfl, (hHsub a).2⟩⟩
    choose H hH_open hH_disc hH_sub using hH_ex
    -- Choose CP open witness family 𝒲 a for each a ∈ K
    have h𝒲_ex : ∀ a : X, a ∈ K → ∃ 𝒲 : Set (Set X),
        (∀ W ∈ 𝒲, IsOpen W) ∧ IsClosurePreserving 𝒲 ∧
        (∀ W ∈ 𝒲, a ∈ closure W) ∧
        ∀ O : Set X, IsOpen O → a ∈ O → ∃ W ∈ 𝒲, W ⊆ O :=
      fun a ha => hKsub ha
    choose 𝒲 h𝒲_open h𝒲_cp h𝒲_cl h𝒲_base using h𝒲_ex
    -- Define 𝒰
    let 𝒰 : Set (Set X) :=
      {W | ∃ B ∈ ℬ,
        ∃ φ : ∀ (r : ℕ) (a : ↥(E r)), a.1 ∈ B → Set X,
          (∀ r a ha, φ r a ha ∈ 𝒲 a.1 a.2.1.2 ∧ φ r a ha ⊆ H r a) ∧
          W = ⋃ (r : ℕ) (a : ↥(E r)) (ha : a.1 ∈ B), φ r a ha}
    have h𝒰_open : ∀ W ∈ 𝒰, IsOpen W := by
      rintro W ⟨_, _, φ, hφ, rfl⟩
      refine isOpen_iUnion fun r => isOpen_iUnion fun a => isOpen_iUnion fun ha => ?_
      exact h𝒲_open a.1 a.2.1.2 (φ r a ha) (hφ r a ha).1
    have hBK_sub_clW : ∀ (B : Set X) (hB : B ∈ ℬ)
        (φ : ∀ (r : ℕ) (a : ↥(E r)), a.1 ∈ B → Set X),
        (∀ r a ha, φ r a ha ∈ 𝒲 a.1 a.2.1.2) →
        B ∩ K ⊆ closure (⋃ (r : ℕ) (a : ↥(E r)) (ha : a.1 ∈ B), φ r a ha) := by
      intro B hB φ hφ
      refine (hTB_dense B hB).trans (closure_minimal ?_ isClosed_closure)
      rintro z ⟨⟨hzD, hzp⟩, ⟨hzB, hzK⟩⟩
      rcases Set.mem_iUnion.mp hzD with ⟨r, hzDr⟩
      have hzE : z ∈ E r := ⟨⟨hzDr, hzK⟩, hzp⟩
      have hzcl : z ∈ closure (φ r ⟨z, hzE⟩ hzB) :=
        h𝒲_cl z hzK (φ r ⟨z, hzE⟩ hzB) (hφ r ⟨z, hzE⟩ hzB)
      exact closure_mono (fun w hw =>
        Set.mem_iUnion.mpr ⟨r, Set.mem_iUnion.mpr ⟨⟨z, hzE⟩, Set.mem_iUnion.mpr ⟨hzB, hw⟩⟩⟩) hzcl
    -- Helper: G is antitone in n
    have hG_anti : ∀ (F : Set X), IsClosed F → ∀ {m n : ℕ}, m ≤ n → G F n ⊆ G F m := by
      intro F hF m n hmn
      induction hmn with
      | refl => exact Set.Subset.rfl
      | step _ ih => exact (hG1 F hF _).2.2.trans ih
    -- 𝒰 is closure-preserving
    have h𝒰_cp : IsClosurePreserving 𝒰 := by
      intro 𝒮 h𝒮
      refine Set.Subset.antisymm ?_ ?_
      · intro x hx
        have hrep : ∀ W : ↥𝒮, ∃ B ∈ ℬ,
            ∃ φ : ∀ (r : ℕ) (a : ↥(E r)), a.1 ∈ B → Set X,
              (∀ r a ha, φ r a ha ∈ 𝒲 a.1 a.2.1.2 ∧ φ r a ha ⊆ H r a) ∧
              W.1 = ⋃ (r : ℕ) (a : ↥(E r)) (ha : a.1 ∈ B), φ r a ha :=
          fun W => h𝒮 W.2
        choose BW hBW_mem φW hφW hW_eq using hrep
        let F : Set X := ⋃₀ {T | ∃ W : ↥𝒮, T = BW W ∩ K}
        have hFsub : {T | ∃ W : ↥𝒮, T = BW W ∩ K} ⊆ 𝒯 := by
          rintro _ ⟨W, rfl⟩; exact ⟨BW W, hBW_mem W, rfl⟩
        have hFcl : IsClosed F := isClosed_sUnion_of_cp_closed h𝒯cl h𝒯cp hFsub
        by_cases hxF : x ∈ F
        · rcases hxF with ⟨_, ⟨W, rfl⟩, hxBK⟩
          refine Set.mem_iUnion₂.mpr ⟨W.1, W.2, ?_⟩
          rw [hW_eq W]
          exact hBK_sub_clW (BW W) (hBW_mem W) (φW W) (fun r a ha => (hφW W r a ha).1) hxBK
        · have hx_n : ∃ n : ℕ, x ∉ closure (G F n) := by
            have : x ∉ ⋂ n : ℕ, closure (G F n) := (hG3 F hFcl).2 ▸ hxF
            simpa [Set.mem_iInter] using this
          rcases hx_n with ⟨n, hn⟩
          let A_ge : Set X :=
            ⋃ (W : ↥𝒮) (r : ℕ) (_ : n ≤ r) (a : ↥(E r)) (ha : a.1 ∈ BW W), φW W r a ha
          let A_lt : Set X :=
            ⋃ r ∈ Finset.range n,
              ⋃ (a : ↥(E r)),
                ⋃ (W : ↥𝒮) (ha : a.1 ∈ BW W), φW W r a ha
          have hdecomp : ⋃₀ 𝒮 ⊆ A_ge ∪ A_lt := by
            rintro z ⟨W, hW, hzW⟩
            let w : ↥𝒮 := ⟨W, hW⟩
            change z ∈ w.1 at hzW
            rw [hW_eq w] at hzW
            rcases Set.mem_iUnion.mp hzW with ⟨r, hzW⟩
            rcases Set.mem_iUnion.mp hzW with ⟨a, hzW⟩
            rcases Set.mem_iUnion.mp hzW with ⟨ha, hzφ⟩
            by_cases hle : n ≤ r
            · left
              exact Set.mem_iUnion.mpr ⟨w, Set.mem_iUnion.mpr ⟨r, Set.mem_iUnion.mpr ⟨hle,
                Set.mem_iUnion.mpr ⟨a, Set.mem_iUnion.mpr ⟨ha, hzφ⟩⟩⟩⟩⟩
            · right
              have hlt : r ∈ Finset.range n := Finset.mem_range.mpr (Nat.lt_of_not_ge hle)
              exact Set.mem_biUnion hlt (Set.mem_iUnion.mpr ⟨a,
                Set.mem_iUnion.mpr ⟨w, Set.mem_iUnion.mpr ⟨ha, hzφ⟩⟩⟩)
          have hAge_sub : A_ge ⊆ G F n := by
            rintro z hz
            rcases Set.mem_iUnion.mp hz with ⟨w, hz⟩
            rcases Set.mem_iUnion.mp hz with ⟨r, hz⟩
            rcases Set.mem_iUnion.mp hz with ⟨hle, hz⟩
            rcases Set.mem_iUnion.mp hz with ⟨a, hz⟩
            rcases Set.mem_iUnion.mp hz with ⟨ha, hzφ⟩
            have haF : ({a.1} : Set X) ⊆ F :=
              Set.singleton_subset_iff.mpr
                (Set.subset_sUnion_of_mem
                  (show BW w ∩ K ∈ {T | ∃ W : ↥𝒮, T = BW W ∩ K} from ⟨w, rfl⟩)
                  ⟨ha, a.2.1.2⟩)
            have hz1 : z ∈ G {a.1} r := (hH_sub r a).2 ((hφW w r a ha).2 hzφ)
            have hz2 : z ∈ G F r := hG2 {a.1} F isClosed_singleton hFcl haF r hz1
            exact hG_anti F hFcl hle hz2
          have hx_not_ge : x ∉ closure A_ge := fun h => hn (closure_mono hAge_sub h)
          have hx_lt : x ∈ closure A_lt := by
            have : x ∈ closure A_ge ∪ closure A_lt := by
              rw [← closure_union]; exact closure_mono hdecomp hx
            exact this.resolve_left hx_not_ge
          rw [Finset.closure_biUnion] at hx_lt
          rcases Set.mem_iUnion₂.mp hx_lt with ⟨r, _, hx_r⟩
          let C_r : ↥(E r) → Set X := fun a => ⋃ (W : ↥𝒮) (ha : a.1 ∈ BW W), φW W r a ha
          have hCr_sub : ∀ a : ↥(E r), C_r a ⊆ H r a := by
            intro a z hz
            rcases Set.mem_iUnion.mp hz with ⟨w, hz⟩
            rcases Set.mem_iUnion.mp hz with ⟨ha, hzφ⟩
            exact (hφW w r a ha).2 hzφ
          rcases exists_mem_closure_of_discrete hCr_sub (hH_disc r x) hx_r with ⟨a₀, hx_a₀⟩
          let 𝒮₀ : Set (Set X) := {U | ∃ (w : ↥𝒮) (ha : a₀.1 ∈ BW w), U = φW w r a₀ ha}
          have h𝒮₀_sub : 𝒮₀ ⊆ 𝒲 a₀.1 a₀.2.1.2 := by
            rintro _ ⟨w, ha, rfl⟩; exact (hφW w r a₀ ha).1
          have h𝒮₀_eq : C_r a₀ = ⋃₀ 𝒮₀ := by
            ext z; simp only [C_r, 𝒮₀, Set.mem_iUnion, Set.mem_sUnion, Set.mem_ofPred_eq]
            constructor
            · rintro ⟨w, ha, hz⟩; exact ⟨φW w r a₀ ha, ⟨w, ha, rfl⟩, hz⟩
            · rintro ⟨_, ⟨w, ha, rfl⟩, hz⟩; exact ⟨w, ha, hz⟩
          rw [h𝒮₀_eq, h𝒲_cp a₀.1 a₀.2.1.2 𝒮₀ h𝒮₀_sub] at hx_a₀
          rcases Set.mem_iUnion₂.mp hx_a₀ with ⟨U, ⟨w, ha, rfl⟩, hxU⟩
          refine Set.mem_iUnion₂.mpr ⟨w.1, w.2, ?_⟩
          rw [hW_eq w]
          exact closure_mono (fun z hz =>
            Set.mem_iUnion.mpr ⟨r, Set.mem_iUnion.mpr ⟨a₀, Set.mem_iUnion.mpr ⟨ha, hz⟩⟩⟩) hxU
      · intro x hx
        rcases Set.mem_iUnion₂.mp hx with ⟨W, hW, hxW⟩
        exact closure_mono (Set.subset_sUnion_of_mem hW) hxW
    -- Pass to 𝒰' := interior '' (closure '' 𝒰)
    let 𝒰' : Set (Set X) := interior '' (closure '' 𝒰)
    have hcl𝒰_cp : IsClosurePreserving (closure '' 𝒰) := isClosurePreserving_image_closure h𝒰_cp
    have hcl𝒰_reg : ∀ S ∈ (closure '' 𝒰), IsClosed S ∧ closure (interior S) = S := by
      rintro _ ⟨W, hW, rfl⟩
      refine ⟨isClosed_closure, Set.Subset.antisymm (closure_minimal interior_subset isClosed_closure) ?_⟩
      exact closure_mono (subset_interior_iff_isOpen.mpr (h𝒰_open W hW) |>.trans
        (interior_mono subset_closure))
    have ⟨h𝒰'_cp, h𝒰'_open⟩ := (Proj.L0053 X).1 (closure '' 𝒰) hcl𝒰_cp hcl𝒰_reg
    refine ⟨𝒰', h𝒰'_open, h𝒰'_cp, ?_, ?_⟩
    · rintro _ ⟨_, ⟨W, ⟨B, hB, φ, hφ, rfl⟩, rfl⟩, rfl⟩
      have hp_intBK : p ∈ interior (B ∩ K) := by
        rw [interior_inter]
        exact ⟨hℬint B hB rfl, hpintK⟩
      exact interior_mono (hBK_sub_clW B hB φ (fun r a ha => (hφ r a ha).1)) hp_intBK
    · intro O hOopen hpO
      rcases exists_isOpen_closure_subset' hOopen hpO with
        ⟨V₀, hV₀open, hpV₀, hclV₀_sub⟩
      rcases hℬbase V₀ hV₀open (Set.singleton_subset_iff.mpr hpV₀) with ⟨B, hB, hBV₀⟩
      have hφ_ex : ∀ (r : ℕ) (a : ↥(E r)) (_ : a.1 ∈ B),
          ∃ W ∈ 𝒲 a.1 a.2.1.2, W ⊆ V₀ ∩ H r a := by
        intro r a ha
        exact h𝒲_base a.1 a.2.1.2 (V₀ ∩ H r a) (hV₀open.inter (hH_open r a))
          ⟨hBV₀ ha, (hH_sub r a).1⟩
      choose φ hφ_mem hφ_sub using hφ_ex
      let W : Set X := ⋃ (r : ℕ) (a : ↥(E r)) (ha : a.1 ∈ B), φ r a ha
      have hW_mem : W ∈ 𝒰 :=
        ⟨B, hB, φ, fun r a ha => ⟨hφ_mem r a ha, (hφ_sub r a ha).trans Set.inter_subset_right⟩, rfl⟩
      have hW_sub_V₀ : W ⊆ V₀ := by
        intro z hz
        rcases Set.mem_iUnion.mp hz with ⟨r, hz⟩
        rcases Set.mem_iUnion.mp hz with ⟨a, hz⟩
        rcases Set.mem_iUnion.mp hz with ⟨ha, hzφ⟩
        exact (hφ_sub r a ha hzφ).1
      exact ⟨interior (closure W), ⟨closure W, ⟨W, hW_mem, rfl⟩, rfl⟩,
        interior_subset.trans ((closure_mono hW_sub_V₀).trans hclV₀_sub)⟩

/-- Helper: `CCP X ⊆ AH X` directly from the definitions. -/
private lemma ccp_subset_ah {X : Type} [TopologicalSpace X] : CCP X ⊆ AH X := by
  rintro a ⟨𝒲, hopen, hcp, hmem, hbase⟩
  exact ⟨𝒲, hopen, hcp, fun W hW => subset_closure (hmem W hW), hbase⟩

end Helpers

/-- Ledger `L-0281`. Dependencies: `Proj.L0002`, `Proj.L0004`, `Proj.L0005`,
`Proj.L0007`, `Proj.L0013`, `Proj.L0024`, `Proj.L0053`, `Proj.L0146`,
`Proj.L0186`, `Proj.L0270`, `Proj.L0280`. -/
theorem L0281 : L0281.Stmt := by
  intro X _ hM3
  have ⟨hT1, hReg⟩ := Proj.L0002 X hM3
  have hsub1 : CCP X ⊆ AH X := ccp_subset_ah
  have hsub2 : interior (AH X) ⊆ CCP X := interior_ah_subset_ccp hM3
  have hM1_to_CCP : IsM1 X → CCP X = Set.univ := by
    rintro ⟨_, _, ℬ, ⟨hℬopen, hℬbase⟩, ⟨ℬseq, hℬeq, hℬcp⟩⟩
    ext p; simp only [Set.mem_univ, iff_true]
    exact Proj.L0280 X hM3 p ℬseq
      (fun n C hC => hℬopen C (hℬeq ▸ Set.mem_iUnion.mpr ⟨n, hC⟩))
      hℬcp
      (fun O hO hpO => hℬeq ▸ hℬbase p O hO hpO)
  have hCCP_to_KH : CCP X = Set.univ → KH X = ∅ := by
    intro h
    have hAH : AH X = Set.univ := Set.eq_univ_of_subset hsub1 h
    simp [KH, hAH]
  have hKH_to_M1 : KH X = ∅ → IsM1 X := by
    intro h
    have hAH : AH X = Set.univ := by
      rw [← Set.compl_empty, ← h]; simp [KH]
    have hCCP : (∅ : Set X)ᶜ ⊆ CCP X := by
      rw [Set.compl_empty]
      exact (by rw [hAH, interior_univ] : (Set.univ : Set X) = interior (AH X)) ▸ hsub2
    rcases ix_compl_of_isClosed_subset_ccp hM3 isClosed_empty hCCP with
      ⟨ℬseq, hℬopen, hℬcp, hℬbase⟩
    refine ⟨hT1, hReg, ⋃ n : ℕ, ℬseq n, ⟨?_, ?_⟩, ⟨ℬseq, rfl, hℬcp⟩⟩
    · intro B hB
      rcases Set.mem_iUnion.mp hB with ⟨n, hBn⟩
      exact hℬopen n B hBn
    · intro x U hU hxU
      exact hℬbase x (by simp) U hU hxU
  have hRX_eq : RX X = closure (KH X) := by
    -- First show closure (ENotCP X) = closure (KH X)
    have hcl_eq : closure (ENotCP X) = closure (KH X) := by
      refine Set.Subset.antisymm ?_ (closure_mono (Set.compl_subset_compl.mpr hsub1))
      have hENot_sub : ENotCP X ⊆ closure (KH X) := by
        intro x hx
        by_contra hxn
        have hxint : x ∈ interior (AH X) := by
          have : x ∈ (closure (KH X))ᶜ := hxn
          rwa [← interior_compl, show (KH X)ᶜ = AH X by simp [KH]] at this
        exact hx (hsub2 hxint)
      exact closure_minimal hENot_sub isClosed_closure
    refine Set.Subset.antisymm ?_ ?_
    · -- RX X ⊆ closure (KH X)
      have hEccp : (closure (ENotCP X))ᶜ ⊆ CCP X := by
        intro x hx
        by_contra hxn
        exact hx (subset_closure hxn)
      have hIX : IX (closure (ENotCP X))ᶜ :=
        ix_compl_of_isClosed_subset_ccp hM3 isClosed_closure hEccp
      have hsub : (closure (ENotCP X))ᶜ ⊆ ⋃₀ {W : Set X | IsOpen W ∧ IX W} :=
        Set.subset_sUnion_of_mem ⟨isClosed_closure.isOpen_compl, hIX⟩
      have : RX X ⊆ closure (ENotCP X) := by
        simpa [RX] using Set.compl_subset_compl.mpr hsub
      exact hcl_eq ▸ this
    · -- closure (KH X) ⊆ RX X
      have hRX_cl : IsClosed (RX X) :=
        (isOpen_sUnion (s := {W : Set X | IsOpen W ∧ IX W}) fun _ hW => hW.1).isClosed_compl
      refine closure_minimal ?_ hRX_cl
      intro x hxKH hxU
      rcases Set.mem_sUnion.mp hxU with ⟨W, ⟨hWopen, ⟨ℬseq, hℬopen, hℬcp, hℬbase⟩⟩, hxW⟩
      have hxCCP : x ∈ CCP X :=
        Proj.L0280 X hM3 x ℬseq hℬopen hℬcp (hℬbase x hxW)
      exact hxKH (hsub1 hxCCP)
  exact ⟨⟨⟨hM1_to_CCP, fun h => hKH_to_M1 (hCCP_to_KH h)⟩,
    ⟨hCCP_to_KH, fun h => hM1_to_CCP (hKH_to_M1 h)⟩⟩, hRX_eq⟩

end Proj
