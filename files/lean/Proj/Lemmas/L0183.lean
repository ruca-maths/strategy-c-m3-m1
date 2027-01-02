import Proj.Statements.L0183
import Proj.Lemmas.L0002
import Proj.Lemmas.L0007
import Proj.Lemmas.L0024
import Proj.Lemmas.L0073
import Proj.Lemmas.L0182

/-!
# Proof of Lemma `L-0183`

Informal proof: `ledger/proofs/L-0183.md`.

Dependencies:
- `Proj.L0002`
- `Proj.L0007`
- `Proj.L0024`
- `Proj.L0073`
- `Proj.L0182`
-/

namespace Proj

private lemma isClosurePreserving_of_subset {X : Type*} [TopologicalSpace X]
    {𝒜 ℬ : Set (Set X)} (h𝒜 : IsClosurePreserving 𝒜) (h : ℬ ⊆ 𝒜) :
    IsClosurePreserving ℬ :=
  fun ℬ' hℬ' => h𝒜 ℬ' (hℬ'.trans h)

private lemma isOpen_closure_inter_subset_eq {X : Type*} [TopologicalSpace X]
    {W : Set X} (hW : IsOpen W) : closure (interior (closure W)) = closure W :=
  Set.Subset.antisymm
    (closure_minimal interior_subset isClosed_closure)
    (closure_mono (interior_maximal subset_closure hW))

private lemma exists_open_closure_subset {X : Type*} [TopologicalSpace X] [RegularSpace X]
    {p : X} {O : Set X} (hO : IsOpen O) (hp : p ∈ O) :
    ∃ V : Set X, IsOpen V ∧ p ∈ V ∧ closure V ⊆ O := by
  have hnhds : O ∈ nhds p := hO.mem_nhds hp
  obtain ⟨K, ⟨hK_mem, hK_closed⟩, hK_sub⟩ := (closed_nhds_basis p).mem_iff.mp hnhds
  exact ⟨interior K, isOpen_interior, mem_interior_iff_mem_nhds.mpr hK_mem,
    (closure_minimal interior_subset hK_closed).trans hK_sub⟩

theorem L0183 : L0183.Stmt := by
  intro X _ hM3 K p hK_closed hK_sub hp_cl
  -- Step 0: Extract T₁, Regular, G, and CP closed neighborhood base ℬ at p.
  obtain ⟨hT1, hReg⟩ := L0002 X hM3
  haveI : T1Space X := hT1
  haveI : RegularSpace X := hReg
  obtain ⟨G, hG1, _, _, hG4⟩ := L0007 X hM3
  have hG_sub : ∀ F : Set X, IsClosed F → ∀ n : ℕ, F ⊆ G F n := fun F hF n =>
    (hG1 F hF n).2.1.trans (hG1 F hF n).2.2
  have hG_anti : ∀ F : Set X, IsClosed F → ∀ {m n : ℕ}, m ≤ n → G F n ⊆ G F m := by
    intro F hF m n hmn
    induction hmn with
    | refl => exact Set.Subset.rfl
    | step _ ih => exact (hG1 F hF _).2.2.trans ih
  obtain ⟨ℬ, hℬ_cl, hℬ_cp, hℬ_int, hℬ_base⟩ := L0182 X hM3 p
  have hpK : p ∈ K := closure_minimal Set.diff_subset hK_closed hp_cl
  -- Step 1: Form 𝒯 = {B ∩ K | B ∈ ℬ} and get adapted σ-closed-discrete sequence D.
  let 𝒯 : Set (Set X) := (fun B => B ∩ K) '' ℬ
  have h𝒯_cl : ∀ T ∈ 𝒯, IsClosed T := by
    rintro _ ⟨B, hB, rfl⟩
    exact (hℬ_cl B hB).inter hK_closed
  have h𝒯_cp : IsClosurePreserving 𝒯 := by
    intro 𝒯' h𝒯'
    let ℬ' : Set (Set X) := {B ∈ ℬ | B ∩ K ∈ 𝒯'}
    have hℬ'_sub : ℬ' ⊆ ℬ := fun _ h => h.1
    have hsU_eq : ⋃₀ 𝒯' = (⋃₀ ℬ') ∩ K := by
      ext x
      constructor
      · rintro ⟨T, hT, hxT⟩
        obtain ⟨B, hB, rfl⟩ := h𝒯' hT
        exact ⟨⟨B, ⟨hB, hT⟩, hxT.1⟩, hxT.2⟩
      · rintro ⟨⟨B, ⟨_, hBK⟩, hxB⟩, hxK⟩
        exact ⟨B ∩ K, hBK, hxB, hxK⟩
    have hℬ'_cl : IsClosed (⋃₀ ℬ') := by
      rw [← closure_eq_iff_isClosed, hℬ_cp ℬ' hℬ'_sub]
      ext x
      simp only [Set.mem_iUnion, Set.mem_sUnion, exists_prop]
      constructor
      · rintro ⟨B, hB, hx⟩
        exact ⟨B, hB, (hℬ_cl B hB.1).closure_eq ▸ hx⟩
      · rintro ⟨B, hB, hx⟩
        exact ⟨B, hB, subset_closure hx⟩
    have h𝒯'_cl : IsClosed (⋃₀ 𝒯') := hsU_eq ▸ hℬ'_cl.inter hK_closed
    rw [h𝒯'_cl.closure_eq]
    ext x
    simp only [Set.mem_sUnion, Set.mem_iUnion, exists_prop]
    constructor
    · rintro ⟨T, hT, hxT⟩
      exact ⟨T, hT, subset_closure hxT⟩
    · rintro ⟨T, hT, hxT⟩
      exact ⟨T, hT, (h𝒯_cl T (h𝒯' hT)).closure_eq ▸ hxT⟩
  obtain ⟨D, hD_cd, _, hD_adapt⟩ := L0073 X hM3 𝒯 h𝒯_cl h𝒯_cp
  -- For each B ∈ ℬ, closure (((⋃ r, D r) \ {p}) ∩ (B ∩ K)) = B ∩ K.
  have hD_adapt_diff : ∀ B ∈ ℬ, closure (((⋃ r : ℕ, D r) \ {p}) ∩ (B ∩ K)) = B ∩ K := by
    intro B hB
    have hBK_cl : IsClosed (B ∩ K) := (hℬ_cl B hB).inter hK_closed
    apply Set.Subset.antisymm
    · exact closure_minimal Set.inter_subset_right hBK_cl
    · have h1 : B ∩ K ⊆ closure ((B ∩ K) \ {p}) := by
        intro x hx
        by_cases hxp : x = p
        · subst x
          rw [mem_closure_iff]
          intro U hU hpU
          have hopen : IsOpen (U ∩ interior B) := hU.inter isOpen_interior
          have hmem : p ∈ U ∩ interior B := ⟨hpU, hℬ_int B hB⟩
          obtain ⟨y, ⟨hyU, hyB⟩, hyK, hyp⟩ := mem_closure_iff.mp hp_cl _ hopen hmem
          exact ⟨y, hyU, ⟨interior_subset hyB, hyK⟩, hyp⟩
        · exact subset_closure ⟨hx, hxp⟩
      have h2 : (B ∩ K) \ {p} ⊆ closure (((⋃ r : ℕ, D r) \ {p}) ∩ (B ∩ K)) := by
        intro y hy
        rw [mem_closure_iff]
        intro W hW hyW
        have hWp_open : IsOpen (W \ {p}) := hW.sdiff isClosed_singleton
        have hyWp : y ∈ W \ {p} := ⟨hyW, hy.2⟩
        have hy_ad : y ∈ closure ((B ∩ K) ∩ (⋃ r : ℕ, D r)) := by
          rw [hD_adapt (B ∩ K) ⟨B, hB, rfl⟩]
          exact hy.1
        obtain ⟨z, ⟨hzW, hzp⟩, hzBK, hzD⟩ := mem_closure_iff.mp hy_ad _ hWp_open hyWp
        exact ⟨z, hzW, ⟨hzD, hzp⟩, hzBK⟩
      exact h1.trans (closure_minimal h2 isClosed_closure)
  -- Step 2: E r = (D r ∩ K) \ {p}, discrete open expansion H r, and CP open families 𝒲r r.
  let E : ℕ → Set X := fun r => (D r ∩ K) \ {p}
  have hD_iso : ∀ r : ℕ, ∀ z ∈ D r, ∃ O : Set X, IsOpen O ∧ O ∩ D r = {z} := by
    intro r z hz
    have hDisc : DiscreteTopology ↥(D r) := (hD_cd r).2
    have hopen_sub : IsOpen ({(⟨z, hz⟩ : ↥(D r))} : Set ↥(D r)) := isOpen_discrete _
    rw [isOpen_induced_iff] at hopen_sub
    obtain ⟨O, hO_open, hO_eq⟩ := hopen_sub
    refine ⟨O, hO_open, ?_⟩
    ext x
    constructor
    · rintro ⟨hxO, hxD⟩
      have : (⟨x, hxD⟩ : ↥(D r)) ∈ (Subtype.val : ↥(D r) → X) ⁻¹' O := hxO
      rw [hO_eq, Set.mem_singleton_iff] at this
      exact congrArg Subtype.val this
    · intro hx
      rw [Set.mem_singleton_iff] at hx
      subst x
      have : (⟨z, hz⟩ : ↥(D r)) ∈ (Subtype.val : ↥(D r) → X) ⁻¹' O := by
        rw [hO_eq]; rfl
      exact ⟨this, hz⟩
  have hE_sub_D : ∀ r : ℕ, E r ⊆ D r := fun _ => Set.diff_subset.trans Set.inter_subset_left
  have hE_cl : ∀ r : ℕ, IsClosed (E r) := by
    intro r
    rw [← closure_eq_iff_isClosed]
    apply Set.Subset.antisymm _ subset_closure
    intro z hz
    have hzD : z ∈ D r := closure_minimal (hE_sub_D r) (hD_cd r).1 hz
    obtain ⟨O, hO_open, hO_eq⟩ := hD_iso r z hzD
    have hzO : z ∈ O := by
      have : z ∈ O ∩ D r := hO_eq ▸ Set.mem_singleton z
      exact this.1
    obtain ⟨y, hyO, hyE⟩ := mem_closure_iff.mp hz O hO_open hzO
    have hyz : y = z := Set.mem_singleton_iff.mp (hO_eq ▸ ⟨hyO, hyE.1.1⟩)
    exact hyz ▸ hyE
  have hE_sub : ∀ r : ℕ, ∀ a : ↥(E r), a.val ∈ K \ {p} :=
    fun _ a => ⟨a.property.1.2, a.property.2⟩
  have hH_ex : ∀ r : ℕ, ∃ H : ↥(E r) → Set X,
      (∀ a : ↥(E r), IsOpen (H a)) ∧
      (∀ z : X, ∃ O' : Set X, IsOpen O' ∧ z ∈ O' ∧ {a : ↥(E r) | (O' ∩ H a).Nonempty}.Subsingleton) ∧
      (∀ a : ↥(E r), a.val ∈ H a ∧ H a ⊆ G {a.val} r) := by
    intro r
    have hdisc : ∀ z : X, ∃ O : Set X, IsOpen O ∧ z ∈ O ∧
        {a : ↥(E r) | (O ∩ ({a.val} : Set X)).Nonempty}.Subsingleton := by
      intro z
      by_cases hz : z ∈ E r
      · obtain ⟨O, hO_open, hO_eq⟩ := hD_iso r z hz.1.1
        have hzO : z ∈ O := by
          have : z ∈ O ∩ D r := hO_eq ▸ Set.mem_singleton z
          exact this.1
        refine ⟨O, hO_open, hzO, ?_⟩
        rintro a ⟨x, hxO, hxa⟩ b ⟨y, hyO, hyb⟩
        rw [Set.mem_singleton_iff] at hxa hyb
        subst hxa; subst hyb
        have ha : a.val = z := Set.mem_singleton_iff.mp (hO_eq ▸ ⟨hxO, a.property.1.1⟩)
        have hb : b.val = z := Set.mem_singleton_iff.mp (hO_eq ▸ ⟨hyO, b.property.1.1⟩)
        exact Subtype.ext (ha.trans hb.symm)
      · refine ⟨(E r)ᶜ, (hE_cl r).isOpen_compl, hz, ?_⟩
        rintro a ⟨x, hxO, hxa⟩
        rw [Set.mem_singleton_iff] at hxa
        exact (hxO (hxa ▸ a.property)).elim
    obtain ⟨H, hH_open, hH_disc, hH_sub⟩ :=
      L0024 X hM3 ↥(E r) (fun a => {a.val}) (fun a => G {a.val} r)
        (fun _ => isClosed_singleton) hdisc
        (fun a => (hG1 {a.val} isClosed_singleton r).1)
        (fun a => hG_sub {a.val} isClosed_singleton r)
    exact ⟨H, hH_open, hH_disc, fun a => ⟨(hH_sub a).1 rfl, (hH_sub a).2⟩⟩
  choose H hH_open hH_disc hH_sub using hH_ex
  -- Choose witness CP open family 𝒲of a for each a ∈ K \ {p}.
  have hAH_ex : ∀ a : ↥(K \ {p}), ∃ 𝒲 : Set (Set X),
      (∀ W ∈ 𝒲, IsOpen W) ∧ IsClosurePreserving 𝒲 ∧
      (∀ W ∈ 𝒲, a.val ∈ closure W) ∧
      (∀ O : Set X, IsOpen O → a.val ∈ O → ∃ W ∈ 𝒲, W ⊆ O) :=
    fun a => hK_sub a.property
  choose 𝒲of h𝒲of_open h𝒲of_cp h𝒲of_cl h𝒲of_base using hAH_ex
  let 𝒲ra : (r : ℕ) → ↥(E r) → Set (Set X) :=
    fun r a => {W ∈ 𝒲of ⟨a.val, hE_sub r a⟩ | W ⊆ H r a}
  have h𝒲ra_open : ∀ r a, ∀ W ∈ 𝒲ra r a, IsOpen W :=
    fun r a W hW => h𝒲of_open ⟨a.val, hE_sub r a⟩ W hW.1
  have h𝒲ra_cl : ∀ r a, ∀ W ∈ 𝒲ra r a, a.val ∈ closure W :=
    fun r a W hW => h𝒲of_cl ⟨a.val, hE_sub r a⟩ W hW.1
  have h𝒲ra_base : ∀ r (a : ↥(E r)) (O : Set X), IsOpen O → a.val ∈ O →
      ∃ W ∈ 𝒲ra r a, W ⊆ O := by
    intro r a O hO haO
    obtain ⟨W, hW_mem, hW_sub⟩ :=
      h𝒲of_base ⟨a.val, hE_sub r a⟩ (O ∩ H r a) (hO.inter (hH_open r a)) ⟨haO, (hH_sub r a).1⟩
    exact ⟨W, ⟨hW_mem, hW_sub.trans Set.inter_subset_right⟩, hW_sub.trans Set.inter_subset_left⟩
  have h𝒲ra_nonempty : ∀ r (a : ↥(E r)), (𝒲ra r a).Nonempty := by
    intro r a
    obtain ⟨W, hW, _⟩ := h𝒲ra_base r a Set.univ isOpen_univ trivial
    exact ⟨W, hW⟩
  let 𝒲r : ℕ → Set (Set X) := fun r => ⋃ a : ↥(E r), 𝒲ra r a
  have h𝒲r_cp : ∀ r : ℕ, IsClosurePreserving (𝒲r r) := by
    intro r 𝒮 h𝒮
    apply Set.Subset.antisymm _ (fun x hx => by
      rcases Set.mem_iUnion₂.mp hx with ⟨W, hW, hxW⟩
      exact closure_mono (Set.subset_sUnion_of_mem hW) hxW)
    intro x hx
    obtain ⟨O', hO'_open, hxO', hO'_ss⟩ := hH_disc r x
    obtain ⟨y, hyO', hyS⟩ := mem_closure_iff.mp hx O' hO'_open hxO'
    obtain ⟨W₀, hW₀S, hyW₀⟩ := Set.mem_sUnion.mp hyS
    obtain ⟨a₀, hW₀a₀⟩ := Set.mem_iUnion.mp (h𝒮 hW₀S)
    have ha₀_ne : (O' ∩ H r a₀).Nonempty := ⟨y, hyO', hW₀a₀.2 hyW₀⟩
    have hx_sub : x ∈ closure (⋃₀ (𝒮 ∩ 𝒲ra r a₀)) := by
      rw [mem_closure_iff]
      intro V hV hxV
      obtain ⟨z, ⟨hzV, hzO'⟩, hzS⟩ :=
        mem_closure_iff.mp hx (V ∩ O') (hV.inter hO'_open) ⟨hxV, hxO'⟩
      obtain ⟨W, hWS, hzW⟩ := Set.mem_sUnion.mp hzS
      obtain ⟨a, hWa⟩ := Set.mem_iUnion.mp (h𝒮 hWS)
      have ha_eq : a = a₀ := hO'_ss ⟨z, hzO', hWa.2 hzW⟩ ha₀_ne
      subst ha_eq
      exact ⟨z, hzV, W, ⟨hWS, hWa⟩, hzW⟩
    have hsub_of : 𝒮 ∩ 𝒲ra r a₀ ⊆ 𝒲of ⟨a₀.val, hE_sub r a₀⟩ :=
      fun _ h => h.2.1
    rw [h𝒲of_cp ⟨a₀.val, hE_sub r a₀⟩ (𝒮 ∩ 𝒲ra r a₀) hsub_of] at hx_sub
    obtain ⟨W, hW, hxW⟩ := Set.mem_iUnion₂.mp hx_sub
    exact Set.mem_iUnion₂.mpr ⟨W, hW.1, hxW⟩
  -- Step 3: All-choice open family 𝒰.
  let 𝒰 : Set (Set X) :=
    {W : Set X | ∃ B ∈ ℬ, ∃ φ : (r : ℕ) → ↥(E r) → Set X,
      (∀ r (a : ↥(E r)), φ r a ∈ 𝒲ra r a) ∧
      W = ⋃ (r : ℕ) (a : ↥(E r)) (_ : a.val ∈ B), φ r a}
  have h𝒰_open : ∀ W ∈ 𝒰, IsOpen W := by
    rintro W ⟨B, _, φ, hφ, rfl⟩
    refine isOpen_iUnion fun r => isOpen_iUnion fun a => isOpen_iUnion fun _ => ?_
    exact h𝒲ra_open r a _ (hφ r a)
  have h𝒰_cl_sup : ∀ B ∈ ℬ, ∀ φ : (r : ℕ) → ↥(E r) → Set X,
      (∀ r (a : ↥(E r)), φ r a ∈ 𝒲ra r a) →
      B ∩ K ⊆ closure (⋃ (r : ℕ) (a : ↥(E r)) (_ : a.val ∈ B), φ r a) := by
    intro B hB φ hφ
    rw [← hD_adapt_diff B hB]
    refine closure_minimal ?_ isClosed_closure
    rintro x ⟨⟨hxD, hxp⟩, hxB, hxK⟩
    obtain ⟨r, hxr⟩ := Set.mem_iUnion.mp hxD
    let a : ↥(E r) := ⟨x, ⟨hxr, hxK⟩, hxp⟩
    have hsub : φ r a ⊆ ⋃ (r' : ℕ) (a' : ↥(E r')) (_ : a'.val ∈ B), φ r' a' :=
      fun z hz => Set.mem_iUnion.mpr ⟨r, Set.mem_iUnion.mpr ⟨a, Set.mem_iUnion.mpr ⟨hxB, hz⟩⟩⟩
    exact closure_mono hsub (h𝒲ra_cl r a _ (hφ r a))
  have h𝒰_cl_p : ∀ W ∈ 𝒰, p ∈ closure W := by
    rintro W ⟨B, hB, φ, hφ, rfl⟩
    exact h𝒰_cl_sup B hB φ hφ ⟨interior_subset (hℬ_int B hB), hpK⟩
  have h𝒰_refine : ∀ B ∈ ℬ, ∀ O : Set X, IsOpen O → B ∩ K ⊆ O → ∃ W ∈ 𝒰, W ⊆ O := by
    intro B hB O hO hBKO
    have hpick : ∀ r (a : ↥(E r)), ∃ U ∈ 𝒲ra r a, a.val ∈ B → U ⊆ O := by
      intro r a
      by_cases haB : a.val ∈ B
      · obtain ⟨U, hU, hUO⟩ := h𝒲ra_base r a O hO (hBKO ⟨haB, a.property.1.2⟩)
        exact ⟨U, hU, fun _ => hUO⟩
      · obtain ⟨U, hU⟩ := h𝒲ra_nonempty r a
        exact ⟨U, hU, fun h => (haB h).elim⟩
    choose φ hφ_mem hφ_sub using hpick
    refine ⟨⋃ (r : ℕ) (a : ↥(E r)) (_ : a.val ∈ B), φ r a, ⟨B, hB, φ, hφ_mem, rfl⟩, ?_⟩
    rintro x hx
    obtain ⟨r, hx1⟩ := Set.mem_iUnion.mp hx
    obtain ⟨a, hx2⟩ := Set.mem_iUnion.mp hx1
    obtain ⟨haB, hx3⟩ := Set.mem_iUnion.mp hx2
    exact hφ_sub r a haB hx3
  -- Step 4: 𝒰 is closure-preserving.
  have h𝒰_cp : IsClosurePreserving 𝒰 := by
    intro 𝒮 h𝒮
    apply Set.Subset.antisymm _ (fun x hx => by
      rcases Set.mem_iUnion₂.mp hx with ⟨W, hW, hxW⟩
      exact closure_mono (Set.subset_sUnion_of_mem hW) hxW)
    intro x hx
    have hwit : ∀ W : ↥𝒮, ∃ B ∈ ℬ, ∃ φ : (r : ℕ) → ↥(E r) → Set X,
        (∀ r (a : ↥(E r)), φ r a ∈ 𝒲ra r a) ∧
        W.val = ⋃ (r : ℕ) (a : ↥(E r)) (_ : a.val ∈ B), φ r a :=
      fun W => h𝒮 W.property
    choose Bw hBw_mem φw hφw_mem hW_eq using hwit
    let F : Set X := ⋃ W : ↥𝒮, Bw W ∩ K
    have hF_cl : IsClosed F := by
      let 𝒯' : Set (Set X) := (fun W : ↥𝒮 => Bw W ∩ K) '' Set.univ
      have h𝒯'_sub : 𝒯' ⊆ 𝒯 := by
        rintro _ ⟨W, _, rfl⟩
        exact ⟨Bw W, hBw_mem W, rfl⟩
      have hF_eq : F = ⋃₀ 𝒯' := by
        ext z
        simp [F, 𝒯']
      rw [← closure_eq_iff_isClosed, hF_eq, h𝒯_cp 𝒯' h𝒯'_sub]
      ext z
      simp only [Set.mem_iUnion, Set.mem_sUnion, exists_prop]
      constructor
      · rintro ⟨T, hT, hzT⟩
        exact ⟨T, hT, (h𝒯_cl T (h𝒯'_sub hT)).closure_eq ▸ hzT⟩
      · rintro ⟨T, hT, hzT⟩
        exact ⟨T, hT, subset_closure hzT⟩
    by_cases hxF : x ∈ F
    · obtain ⟨W, hxW⟩ := Set.mem_iUnion.mp hxF
      refine Set.mem_iUnion₂.mpr ⟨W.val, W.property, ?_⟩
      rw [hW_eq W]
      exact h𝒰_cl_sup (Bw W) (hBw_mem W) (φw W) (hφw_mem W) hxW
    · obtain ⟨n, hn⟩ := hG4 F hF_cl x hxF
      let Ur : ℕ → Set X := fun r => ⋃ (W : ↥𝒮) (a : ↥(E r)) (_ : a.val ∈ Bw W), φw W r a
      let Utail : Set X := ⋃ (r : ℕ) (_ : n ≤ r), Ur r
      have hUtail_sub : Utail ⊆ ⋃ y ∈ F, G {y} n := by
        rintro z hz
        obtain ⟨r, hz1⟩ := Set.mem_iUnion.mp hz
        obtain ⟨hnr, hz2⟩ := Set.mem_iUnion.mp hz1
        obtain ⟨W, hz3⟩ := Set.mem_iUnion.mp hz2
        obtain ⟨a, hz4⟩ := Set.mem_iUnion.mp hz3
        obtain ⟨haB, hz5⟩ := Set.mem_iUnion.mp hz4
        have haF : a.val ∈ F := Set.mem_iUnion.mpr ⟨W, haB, a.property.1.2⟩
        have hzG : z ∈ G {a.val} n :=
          hG_anti {a.val} isClosed_singleton hnr ((hH_sub r a).2 ((hφw_mem W r a).2 hz5))
        exact Set.mem_iUnion₂.mpr ⟨a.val, haF, hzG⟩
      have hcov : ⋃₀ 𝒮 ⊆ (⋃ r ∈ Finset.range n, Ur r) ∪ Utail := by
        rintro z ⟨W, hWS, hzW⟩
        have hzW' : z ∈ (⟨W, hWS⟩ : ↥𝒮).val := hzW
        rw [hW_eq ⟨W, hWS⟩] at hzW'
        obtain ⟨r, hz1⟩ := Set.mem_iUnion.mp hzW'
        obtain ⟨a, hz2⟩ := Set.mem_iUnion.mp hz1
        obtain ⟨haB, hz3⟩ := Set.mem_iUnion.mp hz2
        have hzUr : z ∈ Ur r :=
          Set.mem_iUnion.mpr ⟨⟨W, hWS⟩, Set.mem_iUnion.mpr ⟨a, Set.mem_iUnion.mpr ⟨haB, hz3⟩⟩⟩
        by_cases hrn : r < n
        · left
          exact Set.mem_iUnion₂.mpr ⟨r, Finset.mem_range.mpr hrn, hzUr⟩
        · right
          exact Set.mem_iUnion₂.mpr ⟨r, Nat.le_of_not_lt hrn, hzUr⟩
      have hx_cov : x ∈ (⋃ r ∈ Finset.range n, closure (Ur r)) ∪ closure Utail := by
        have h := closure_mono hcov hx
        rw [closure_union] at h
        have hfin : closure (⋃ r ∈ Finset.range n, Ur r) =
            ⋃ r ∈ Finset.range n, closure (Ur r) := by
          simpa only [Finset.mem_coe] using (Finset.range n).finite_toSet.closure_biUnion Ur
        rwa [hfin] at h
      have hx_fin : x ∈ ⋃ r ∈ Finset.range n, closure (Ur r) :=
        hx_cov.resolve_right (fun h => hn (closure_mono hUtail_sub h))
      obtain ⟨r, _, hxr⟩ := Set.mem_iUnion₂.mp hx_fin
      let 𝒮r : Set (Set X) := {U | ∃ (W : ↥𝒮) (a : ↥(E r)), a.val ∈ Bw W ∧ U = φw W r a}
      have h𝒮r_sub : 𝒮r ⊆ 𝒲r r := by
        rintro _ ⟨W, a, _, rfl⟩
        exact Set.mem_iUnion.mpr ⟨a, hφw_mem W r a⟩
      have hUr_eq : Ur r = ⋃₀ 𝒮r := by
        ext z
        simp only [Ur, 𝒮r, Set.mem_iUnion, Set.mem_sUnion, Set.mem_setOf_eq, exists_prop]
        constructor
        · rintro ⟨W, a, haB, hz⟩
          exact ⟨φw W r a, ⟨W, a, haB, rfl⟩, hz⟩
        · rintro ⟨_, ⟨W, a, haB, rfl⟩, hz⟩
          exact ⟨W, a, haB, hz⟩
      rw [hUr_eq, h𝒲r_cp r 𝒮r h𝒮r_sub] at hxr
      obtain ⟨U, ⟨W, a, haB, rfl⟩, hxU⟩ := Set.mem_iUnion₂.mp hxr
      have hsub : φw W r a ⊆ W.val := by
        rw [hW_eq W]
        exact fun z hz => Set.mem_iUnion.mpr ⟨r, Set.mem_iUnion.mpr ⟨a, Set.mem_iUnion.mpr ⟨haB, hz⟩⟩⟩
      exact Set.mem_iUnion₂.mpr ⟨W.val, W.property, closure_mono hsub hxU⟩
  -- Step 5: Conclude p ∈ AH X and (p ∈ interior K → p ∈ CCP X).
  refine ⟨⟨𝒰, h𝒰_open, h𝒰_cp, h𝒰_cl_p, ?_⟩, ?_⟩
  · intro O hO hpO
    obtain ⟨B, hB, hBO⟩ := hℬ_base O hO hpO
    exact h𝒰_refine B hB O hO (Set.inter_subset_left.trans hBO)
  · intro hp_intK
    let 𝒰' : Set (Set X) := (fun W => interior (closure W)) '' 𝒰
    refine ⟨𝒰', ?_, ?_, ?_, ?_⟩
    · rintro _ ⟨W, _, rfl⟩
      exact isOpen_interior
    · intro 𝒮' h𝒮'
      let 𝒮 : Set (Set X) := {W ∈ 𝒰 | interior (closure W) ∈ 𝒮'}
      have h𝒮_sub : 𝒮 ⊆ 𝒰 := fun _ h => h.1
      have hsU_lo : ⋃₀ 𝒮 ⊆ ⋃₀ 𝒮' := by
        rintro x ⟨W, hW, hxW⟩
        exact ⟨interior (closure W), hW.2,
          interior_maximal subset_closure (h𝒰_open W hW.1) hxW⟩
      have hsU_hi : ⋃₀ 𝒮' ⊆ closure (⋃₀ 𝒮) := by
        rintro x ⟨U, hU, hxU⟩
        obtain ⟨W, hW, rfl⟩ := h𝒮' hU
        have hWS : W ∈ 𝒮 := ⟨hW, hU⟩
        exact closure_mono (Set.subset_sUnion_of_mem hWS) (interior_subset hxU)
      have hcl_eq : closure (⋃₀ 𝒮') = closure (⋃₀ 𝒮) :=
        Set.Subset.antisymm (closure_minimal hsU_hi isClosed_closure) (closure_mono hsU_lo)
      rw [hcl_eq, h𝒰_cp 𝒮 h𝒮_sub]
      ext x
      simp only [Set.mem_iUnion, exists_prop]
      constructor
      · rintro ⟨W, hW, hxW⟩
        exact ⟨interior (closure W), hW.2,
          (isOpen_closure_inter_subset_eq (h𝒰_open W hW.1)).symm ▸ hxW⟩
      · rintro ⟨U, hU, hxU⟩
        obtain ⟨W, hW, rfl⟩ := h𝒮' hU
        exact ⟨W, ⟨hW, hU⟩,
          (isOpen_closure_inter_subset_eq (h𝒰_open W hW)) ▸ hxU⟩
    · rintro _ ⟨W, ⟨B, hB, φ, hφ, rfl⟩, rfl⟩
      have hsub : B ∩ K ⊆ closure (⋃ (r : ℕ) (a : ↥(E r)) (_ : a.val ∈ B), φ r a) :=
        h𝒰_cl_sup B hB φ hφ
      have hp_intBK : p ∈ interior (B ∩ K) := by
        rw [interior_inter]
        exact ⟨hℬ_int B hB, hp_intK⟩
      exact interior_mono hsub hp_intBK
    · intro O hO hpO
      obtain ⟨V, hV_open, hpV, hV_cl⟩ := exists_open_closure_subset hO hpO
      obtain ⟨B, hB, hBV⟩ := hℬ_base V hV_open hpV
      obtain ⟨W, hW, hWV⟩ := h𝒰_refine B hB V hV_open (Set.inter_subset_left.trans hBV)
      exact ⟨interior (closure W), ⟨W, hW, rfl⟩,
        interior_subset.trans ((closure_mono hWV).trans hV_cl)⟩

end Proj
