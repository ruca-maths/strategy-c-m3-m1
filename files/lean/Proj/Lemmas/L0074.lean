import Proj.Statements.L0074
import Proj.Lemmas.L0002
import Proj.Lemmas.L0007
import Proj.Lemmas.L0013
import Proj.Lemmas.L0024
import Proj.Lemmas.L0053
import Proj.Lemmas.L0073

/-!
# Proof of Lemma `L-0074` (CP Open Family for CP Closed Family Interiors)

Formalizes ledger lemma `L-0074`
(depends on: `Proj.L0002`, `Proj.L0007`, `Proj.L0013`, `Proj.L0024`, `Proj.L0053`, `Proj.L0073`).
-/

namespace Proj

section L0074Helpers

/-- Stage 1 (steps 1–3): Given a closed discrete sequence `D : ℕ → Set X` in an M₃ space,
construct for each `n : ℕ` a discrete open expansion `V n : D n → Set X` of the singletons
`{{p} : p ∈ D n}` using `L0002` (`T1Space`) and `L0024` (collectionwise normality). -/
private lemma L0074_discrete_open_expansion {X : Type} [TopologicalSpace X] (hM3 : IsM3 X)
    (D : ℕ → Set X) (hD : ∀ n : ℕ, IsClosed (D n) ∧ DiscreteTopology (D n)) :
    ∃ V : (n : ℕ) → D n → Set X,
      (∀ (n : ℕ) (p : D n), IsOpen (V n p) ∧ p.val ∈ V n p) ∧
      (∀ (n : ℕ) (z : X), ∃ O : Set X, IsOpen O ∧ z ∈ O ∧
        {p : D n | (O ∩ V n p).Nonempty}.Subsingleton) := by
  have : T1Space X := (Proj.L0002 X hM3).1
  have hexp : ∀ n : ℕ, ∃ Vn : D n → Set X,
      (∀ p : D n, IsOpen (Vn p) ∧ p.val ∈ Vn p) ∧
      (∀ z : X, ∃ O : Set X, IsOpen O ∧ z ∈ O ∧
        {p : D n | (O ∩ Vn p).Nonempty}.Subsingleton) := by
    intro n
    have hdisc : ∀ z : X, ∃ O : Set X, IsOpen O ∧ z ∈ O ∧
        {p : D n | (O ∩ ({p.val} : Set X)).Nonempty}.Subsingleton := by
      intro z
      by_cases hz : z ∈ D n
      · have : DiscreteTopology (D n) := (hD n).2
        have hopen_sub : IsOpen ({⟨z, hz⟩} : Set (D n)) := isOpen_discrete _
        rw [isOpen_induced_iff] at hopen_sub
        obtain ⟨O, hO_open, hO_eq⟩ := hopen_sub
        have hzO : z ∈ O := by
          have : (⟨z, hz⟩ : D n) ∈ Subtype.val ⁻¹' O := by
            rw [hO_eq]; rfl
          exact this
        refine ⟨O, hO_open, hzO, ?_⟩
        intro p₁ hp₁ p₂ hp₂
        have hp_eq : ∀ p : D n, (O ∩ ({p.val} : Set X)).Nonempty → p = ⟨z, hz⟩ := by
          rintro p ⟨w, hwO, rfl⟩
          have : p ∈ Subtype.val ⁻¹' O := hwO
          rw [hO_eq] at this
          exact this
        exact (hp_eq p₁ hp₁).trans (hp_eq p₂ hp₂).symm
      · refine ⟨(D n)ᶜ, (hD n).1.isOpen_compl, hz, ?_⟩
        intro p₁ hp₁
        exfalso
        obtain ⟨w, hwO, rfl⟩ := hp₁
        exact hwO p₁.property
    obtain ⟨Vn, hVn_open, hVn_disc, hVn_sub⟩ :=
      Proj.L0024 X hM3 (D n) (fun p => {p.val}) (fun _ => Set.univ)
        (fun _ => isClosed_singleton) hdisc (fun _ => isOpen_univ) (fun _ _ _ => trivial)
    exact ⟨Vn, fun p => ⟨hVn_open p, (hVn_sub p).1 rfl⟩, hVn_disc⟩
  choose V hV_mem hV_disc using hexp
  exact ⟨V, hV_mem, hV_disc⟩

/-- Auxiliary predicate defining the open family `𝒲` in steps 4–5 of `L-0074`. -/
private def L0074_IsGood {X : Type*} [TopologicalSpace X]
    (ℬ : Set (Set X)) (𝒰 : X → Set (Set X)) (G : Set X → ℕ → Set X)
    (D : ℕ → Set X) (V : (n : ℕ) → D n → Set X) (B W : Set X) : Prop :=
  B ∈ ℬ ∧ ∃ U : (n : ℕ) → (p : D n) → p.val ∈ B → Set X,
    (∀ (n : ℕ) (p : D n) (hp : p.val ∈ B),
      U n p hp ∈ 𝒰 p.val ∧ U n p hp ⊆ G {p.val} n ∩ V n p) ∧
    W = ⋃ (n : ℕ) (p : D n) (hp : p.val ∈ B), U n p hp

/-- Helper: monotonicity of `G F` in the natural-number index from `L0007`(1). -/
private lemma L0074_G_anti {X : Type*} [TopologicalSpace X]
    (G : Set X → ℕ → Set X)
    (hG1 : ∀ F : Set X, IsClosed F → ∀ n : ℕ,
      IsOpen (G F n) ∧ F ⊆ G F (n + 1) ∧ G F (n + 1) ⊆ G F n)
    {F : Set X} (hF : IsClosed F) {m n : ℕ} (hmn : m ≤ n) :
    G F n ⊆ G F m := by
  induction n with
  | zero =>
    have : m = 0 := Nat.eq_zero_of_le_zero hmn
    subst this
    exact Set.Subset.rfl
  | succ n ih =>
    rcases Nat.of_le_succ hmn with h | rfl
    · exact (hG1 F hF n).2.2.trans (ih h)
    · exact Set.Subset.rfl

/-- Helper: closure of a finite union indexed by `Finset.range n₀` equals the union of closures. -/
private lemma L0074_closure_biUnion_range {X : Type*} [TopologicalSpace X]
    (f : ℕ → Set X) (n₀ : ℕ) :
    closure (⋃ n ∈ Finset.range n₀, f n) = ⋃ n ∈ Finset.range n₀, closure (f n) := by
  induction n₀ with
  | zero => simp
  | succ n₀ ih =>
    have h1 : (⋃ n ∈ Finset.range (n₀ + 1), f n) = f n₀ ∪ ⋃ n ∈ Finset.range n₀, f n := by
      ext x; simp [Finset.range_add_one]
    have h2 : (⋃ n ∈ Finset.range (n₀ + 1), closure (f n)) =
        closure (f n₀) ∪ ⋃ n ∈ Finset.range n₀, closure (f n) := by
      ext x; simp [Finset.range_add_one]
    rw [h1, h2, closure_union, ih]

/-- Stage 2 (steps 4–5): The family `𝒲` consists of open sets, satisfies `B ⊆ closure W`
for its witnessing `B`, and is closure-preserving. -/
private lemma L0074_W_cp_open {X : Type} [TopologicalSpace X] [T1Space X]
    (ℬ : Set (Set X)) (hℬ_cl : ∀ B ∈ ℬ, IsClosed B) (hℬ_cp : IsClosurePreserving ℬ)
    (𝒰 : X → Set (Set X)) (h𝒰 : ∀ p : X, Aux.L0074.IsCPOpenNbhdBase p (𝒰 p))
    (G : Set X → ℕ → Set X)
    (hG1 : ∀ F : Set X, IsClosed F → ∀ n : ℕ,
      IsOpen (G F n) ∧ F ⊆ G F (n + 1) ∧ G F (n + 1) ⊆ G F n)
    (hG4 : ∀ F : Set X, IsClosed F → ∀ x : X, x ∉ F →
      ∃ n : ℕ, x ∉ closure (⋃ y ∈ F, G {y} n))
    (D : ℕ → Set X)
    (hD_ℬ : ∀ B ∈ ℬ, closure (B ∩ (⋃ n : ℕ, D n)) = B)
    (V : (n : ℕ) → D n → Set X)
    (hV_disc : ∀ (n : ℕ) (z : X), ∃ O : Set X, IsOpen O ∧ z ∈ O ∧
      {p : D n | (O ∩ V n p).Nonempty}.Subsingleton) :
    let 𝒲 : Set (Set X) := {W | ∃ B, L0074_IsGood ℬ 𝒰 G D V B W}
    (∀ W ∈ 𝒲, IsOpen W) ∧
    IsClosurePreserving 𝒲 := by
  intro 𝒲
  have hB_sub_clW : ∀ {B W : Set X}, L0074_IsGood ℬ 𝒰 G D V B W → B ⊆ closure W := by
    intro B W ⟨hB, U, hU, hW⟩
    have hsub : B ∩ (⋃ n : ℕ, D n) ⊆ W := by
      rintro x ⟨hxB, hxD⟩
      rw [Set.mem_iUnion] at hxD
      obtain ⟨n, hn⟩ := hxD
      rw [hW]
      refine Set.mem_iUnion.mpr ⟨n, Set.mem_iUnion.mpr ⟨⟨x, hn⟩, Set.mem_iUnion.mpr ⟨hxB, ?_⟩⟩⟩
      exact (h𝒰 x).2.2.1 _ (hU n ⟨x, hn⟩ hxB).1
    rw [← hD_ℬ B hB]
    exact closure_mono hsub
  have hW_open : ∀ W ∈ 𝒲, IsOpen W := by
    rintro W ⟨B, _, U, hU, rfl⟩
    refine isOpen_iUnion fun n => isOpen_iUnion fun p => isOpen_iUnion fun hp => ?_
    exact (h𝒰 p.val).1 _ (hU n p hp).1
  refine ⟨hW_open, ?_⟩
  intro 𝒲' h𝒲'
  apply Set.Subset.antisymm
  · intro x hx
    choose Bw hBw_good using fun w : 𝒲' => h𝒲' w.property
    let F : Set X := ⋃ w : 𝒲', Bw w
    by_cases hxF : x ∈ F
    · rw [Set.mem_iUnion] at hxF
      obtain ⟨w, hxw⟩ := hxF
      exact Set.mem_biUnion w.property (hB_sub_clW (hBw_good w) hxw)
    · have hF_cl : IsClosed F := by
        rw [← closure_eq_iff_isClosed]
        have hrange_sub : Set.range Bw ⊆ ℬ := by
          rintro _ ⟨w, rfl⟩
          exact (hBw_good w).1
        have hF_eq : F = ⋃₀ Set.range Bw := by
          ext y; simp [F]
        rw [hF_eq, hℬ_cp (Set.range Bw) hrange_sub]
        ext y
        simp only [Set.mem_iUnion, Set.mem_sUnion, Set.mem_range]
        constructor
        · rintro ⟨_, ⟨w, rfl⟩, hy⟩
          rw [(hℬ_cl (Bw w) (hBw_good w).1).closure_eq] at hy
          exact ⟨Bw w, ⟨w, rfl⟩, hy⟩
        · rintro ⟨_, ⟨w, rfl⟩, hy⟩
          refine ⟨Bw w, ⟨w, rfl⟩, ?_⟩
          rw [(hℬ_cl (Bw w) (hBw_good w).1).closure_eq]
          exact hy
      obtain ⟨n₀, hn₀⟩ := hG4 F hF_cl x hxF
      choose Uw hUw_spec hUw_eq using fun w : 𝒲' => (hBw_good w).2
      let A_ge : Set X :=
        ⋃ (w : 𝒲') (n : ℕ) (_ : n₀ ≤ n) (p : D n) (hp : p.val ∈ Bw w), Uw w n p hp
      let A_lt : ℕ → Set X := fun n =>
        ⋃ (w : 𝒲') (p : D n) (hp : p.val ∈ Bw w), Uw w n p hp
      have hcov : ⋃₀ 𝒲' ⊆ A_ge ∪ ⋃ n ∈ Finset.range n₀, A_lt n := by
        rintro z ⟨W, hW, hzW⟩
        let w : 𝒲' := ⟨W, hW⟩
        have hz' : z ∈ ⋃ (n : ℕ) (p : D n) (hp : p.val ∈ Bw w), Uw w n p hp := by
          rw [← hUw_eq w]; exact hzW
        simp only [Set.mem_iUnion] at hz'
        obtain ⟨n, p, hp, hzp⟩ := hz'
        rcases le_or_gt n₀ n with hle | hlt
        · left
          simp only [A_ge, Set.mem_iUnion]
          exact ⟨w, n, hle, p, hp, hzp⟩
        · right
          simp only [A_lt, Set.mem_iUnion, Finset.mem_range]
          exact ⟨n, hlt, w, p, hp, hzp⟩
      have hx_not_ge : x ∉ closure A_ge := by
        intro hx_ge
        apply hn₀
        refine closure_mono ?_ hx_ge
        intro z hz
        simp only [A_ge, Set.mem_iUnion] at hz
        obtain ⟨w, n, hle, p, hp, hzp⟩ := hz
        have h1 : z ∈ G {p.val} n := ((hUw_spec w n p hp).2 hzp).1
        have h2 : z ∈ G {p.val} n₀ :=
          L0074_G_anti G hG1 isClosed_singleton hle h1
        have hpF : p.val ∈ F := Set.mem_iUnion.mpr ⟨w, hp⟩
        exact Set.mem_biUnion hpF h2
      have hx_fin : x ∈ closure (⋃ n ∈ Finset.range n₀, A_lt n) := by
        have := closure_mono hcov hx
        rw [closure_union] at this
        exact this.resolve_left hx_not_ge
      rw [L0074_closure_biUnion_range] at hx_fin
      simp only [Set.mem_iUnion] at hx_fin
      obtain ⟨n, _, hx_n⟩ := hx_fin
      let C : D n → Set X := fun p => ⋃ (w : 𝒲') (hp : p.val ∈ Bw w), Uw w n p hp
      have hAlt_eq : A_lt n = ⋃ p : D n, C p := by
        ext z; simp only [A_lt, C, Set.mem_iUnion]
        exact ⟨fun ⟨w, p, hp, hz⟩ => ⟨p, w, hp, hz⟩,
          fun ⟨p, w, hp, hz⟩ => ⟨w, p, hp, hz⟩⟩
      rw [hAlt_eq] at hx_n
      have hC_sub_V : ∀ p : D n, C p ⊆ V n p := by
        intro p z hz
        simp only [C, Set.mem_iUnion] at hz
        obtain ⟨w, hp, hzp⟩ := hz
        exact ((hUw_spec w n p hp).2 hzp).2
      have hx_p : ∃ p₀ : D n, x ∈ closure (C p₀) := by
        obtain ⟨O, hO_open, hxO, hO_sub⟩ := hV_disc n x
        obtain ⟨z₀, hz₀O, hz₀C⟩ := mem_closure_iff.mp hx_n O hO_open hxO
        simp only [Set.mem_iUnion] at hz₀C
        obtain ⟨p₀, hp₀z₀⟩ := hz₀C
        refine ⟨p₀, ?_⟩
        by_contra hx_not_p₀
        have hO'_open : IsOpen (O ∩ (closure (C p₀))ᶜ) :=
          hO_open.inter isClosed_closure.isOpen_compl
        have hxO' : x ∈ O ∩ (closure (C p₀))ᶜ := ⟨hxO, hx_not_p₀⟩
        obtain ⟨z₁, ⟨hz₁O, hz₁_not⟩, hz₁C⟩ := mem_closure_iff.mp hx_n _ hO'_open hxO'
        simp only [Set.mem_iUnion] at hz₁C
        obtain ⟨p₁, hp₁z₁⟩ := hz₁C
        have hp_eq : p₁ = p₀ :=
          hO_sub ⟨z₁, hz₁O, hC_sub_V p₁ hp₁z₁⟩ ⟨z₀, hz₀O, hC_sub_V p₀ hp₀z₀⟩
        subst hp_eq
        exact hz₁_not (subset_closure hp₁z₁)
      obtain ⟨p₀, hx_p₀⟩ := hx_p
      let 𝒮 : Set (Set X) := {S | ∃ (w : 𝒲') (hp : p₀.val ∈ Bw w), S = Uw w n p₀ hp}
      have h𝒮_sub : 𝒮 ⊆ 𝒰 p₀.val := by
        rintro S ⟨w, hp, rfl⟩
        exact (hUw_spec w n p₀ hp).1
      have hC_eq_sUnion : C p₀ = ⋃₀ 𝒮 := by
        ext z
        simp only [C, 𝒮, Set.mem_iUnion, Set.mem_sUnion, Set.mem_ofPred_eq]
        exact ⟨fun ⟨w, hp, hz⟩ => ⟨Uw w n p₀ hp, ⟨w, hp, rfl⟩, hz⟩,
          fun ⟨_, ⟨w, hp, rfl⟩, hz⟩ => ⟨w, hp, hz⟩⟩
      rw [hC_eq_sUnion, (h𝒰 p₀.val).2.1 𝒮 h𝒮_sub] at hx_p₀
      simp only [Set.mem_iUnion] at hx_p₀
      obtain ⟨S, ⟨w, hp, rfl⟩, hxS⟩ := hx_p₀
      have hU_sub_W : Uw w n p₀ hp ⊆ w.val := by
        intro z hz
        have hmem : z ∈ ⋃ (m : ℕ) (q : D m) (hq : q.val ∈ Bw w), Uw w m q hq :=
          Set.mem_iUnion.mpr ⟨n, Set.mem_iUnion.mpr ⟨p₀, Set.mem_iUnion.mpr ⟨hp, hz⟩⟩⟩
        simpa [hUw_eq w] using hmem
      exact Set.mem_biUnion w.property (closure_mono hU_sub_W hxS)
  · exact Set.iUnion₂_subset fun W hW => closure_mono (Set.subset_sUnion_of_mem hW)

/-- Stage 3 (steps 6–7): If `𝒲` is a CP family of open sets, then `closure '' 𝒲` is a CP
family of regular closed sets, so `𝒪 := interior '' (closure '' 𝒲)` is a CP family of open
sets by `L0053`(a). -/
private lemma L0074_O_cp_open {X : Type} [TopologicalSpace X]
    (𝒲 : Set (Set X)) (h𝒲_open : ∀ W ∈ 𝒲, IsOpen W) (h𝒲_cp : IsClosurePreserving 𝒲) :
    let 𝒪 : Set (Set X) := interior '' (closure '' 𝒲)
    (∀ U ∈ 𝒪, IsOpen U) ∧ IsClosurePreserving 𝒪 := by
  intro 𝒪
  have hcl_reg : ∀ A ∈ closure '' 𝒲, IsClosed A ∧ closure (interior A) = A := by
    rintro _ ⟨W, hW, rfl⟩
    refine ⟨isClosed_closure, Set.Subset.antisymm ?_ ?_⟩
    · calc closure (interior (closure W))
          ⊆ closure (closure W) := closure_mono interior_subset
        _ = closure W := closure_closure
    · exact closure_mono (interior_maximal subset_closure (h𝒲_open W hW))
  have hcl_cp : IsClosurePreserving (closure '' 𝒲) := by
    intro 𝒜' h𝒜'
    let 𝒲' : Set (Set X) := {W ∈ 𝒲 | closure W ∈ 𝒜'}
    have h𝒜'_eq : 𝒜' = closure '' 𝒲' := by
      ext A
      constructor
      · intro hA
        obtain ⟨W, hW, rfl⟩ := h𝒜' hA
        exact ⟨W, ⟨hW, hA⟩, rfl⟩
      · rintro ⟨W, ⟨_, hA⟩, rfl⟩
        exact hA
    have hsub1 : ⋃₀ 𝒲' ⊆ ⋃₀ 𝒜' := by
      intro x ⟨W, hW, hxW⟩
      exact ⟨closure W, hW.2, subset_closure hxW⟩
    have hsub2 : ⋃₀ 𝒜' ⊆ closure (⋃₀ 𝒲') := by
      rw [h𝒜'_eq]
      rintro x ⟨_, ⟨W, hW, rfl⟩, hx⟩
      exact closure_mono (Set.subset_sUnion_of_mem hW) hx
    have hcl_eq : closure (⋃₀ 𝒜') = closure (⋃₀ 𝒲') :=
      Set.Subset.antisymm (by simpa [closure_closure] using closure_mono hsub2) (closure_mono hsub1)
    rw [hcl_eq, h𝒲_cp 𝒲' (fun _ h => h.1)]
    ext x
    simp only [Set.mem_iUnion]
    constructor
    · rintro ⟨W, hW, hx⟩
      refine ⟨closure W, hW.2, ?_⟩
      simpa [closure_closure] using hx
    · rintro ⟨A, hA, hx⟩
      obtain ⟨W, hW, rfl⟩ := h𝒜' hA
      exact ⟨W, ⟨hW, hA⟩, by simpa [closure_closure] using hx⟩
  have hres := (Proj.L0053 X).1 (closure '' 𝒲) hcl_cp hcl_reg
  exact ⟨hres.2, hres.1⟩

end L0074Helpers

/-- Ledger `L-0074`: In an M₃ space `X : Type` where every point `p : X` admits a
CP open neighborhood base, for every CP family `ℬ` of closed sets there exists a
CP family `𝒪` of open sets such that whenever `B ∈ ℬ`, `IsOpen O`, and `B ⊆ O`,
there exists `U ∈ 𝒪` with `interior B ⊆ U ∧ U ⊆ O`. -/
theorem L0074 : L0074.Stmt := by
  intro X _ hM3 hBase ℬ hℬ_cl hℬ_cp
  have : T1Space X := (Proj.L0002 X hM3).1
  choose 𝒰 h𝒰 using hBase
  obtain ⟨G, hG1, _, _, hG4⟩ := Proj.L0007 X hM3
  obtain ⟨_, _, H, hH1, _⟩ := Proj.L0013 X hM3
  obtain ⟨D, hD_cl_disc, _, hD_ℬ⟩ := Proj.L0073 X hM3 ℬ hℬ_cl hℬ_cp
  obtain ⟨V, hV_mem, hV_disc⟩ := L0074_discrete_open_expansion hM3 D hD_cl_disc
  let 𝒲 : Set (Set X) := {W | ∃ B, L0074_IsGood ℬ 𝒰 G D V B W}
  obtain ⟨h𝒲_open, h𝒲_cp⟩ :=
    L0074_W_cp_open ℬ hℬ_cl hℬ_cp 𝒰 h𝒰 G hG1 hG4 D hD_ℬ V hV_disc
  let 𝒪 : Set (Set X) := interior '' (closure '' 𝒲)
  obtain ⟨h𝒪_open, h𝒪_cp⟩ := L0074_O_cp_open 𝒲 h𝒲_open h𝒲_cp
  refine ⟨𝒪, h𝒪_open, h𝒪_cp, ?_⟩
  intro B hB O hO hBO
  have hdisj : Disjoint B Oᶜ := Set.disjoint_compl_right_iff_subset.mpr hBO
  let O₁ : Set X := H B Oᶜ
  obtain ⟨hO₁_open, hBO₁, hO₁_cl⟩ := hH1 B Oᶜ (hℬ_cl B hB) hO.isClosed_compl hdisj
  rw [compl_compl] at hO₁_cl
  have hchoose : ∀ (n : ℕ) (p : D n) (_ : p.val ∈ B),
      ∃ U ∈ 𝒰 p.val, U ⊆ O₁ ∩ (G {p.val} n ∩ V n p) := by
    intro n p hp
    have hopen : IsOpen (O₁ ∩ (G {p.val} n ∩ V n p)) :=
      hO₁_open.inter ((hG1 {p.val} isClosed_singleton n).1.inter (hV_mem n p).1)
    have hmem_G : p.val ∈ G {p.val} n := by
      have hG := hG1 {p.val} isClosed_singleton n
      exact hG.2.2 (hG.2.1 rfl)
    exact (h𝒰 p.val).2.2.2 _ hopen ⟨hBO₁ hp, hmem_G, (hV_mem n p).2⟩
  choose U hU_mem hU_sub using hchoose
  let W : Set X := ⋃ (n : ℕ) (p : D n) (hp : p.val ∈ B), U n p hp
  have hW_mem : W ∈ 𝒲 :=
    ⟨B, hB, U, fun n p hp => ⟨hU_mem n p hp, fun z hz => (hU_sub n p hp hz).2⟩, rfl⟩
  have hB_sub_clW : B ⊆ closure W := by
    have hsub : B ∩ (⋃ n : ℕ, D n) ⊆ W := by
      rintro x ⟨hxB, hxD⟩
      rw [Set.mem_iUnion] at hxD
      obtain ⟨n, hn⟩ := hxD
      exact Set.mem_iUnion.mpr ⟨n, Set.mem_iUnion.mpr ⟨⟨x, hn⟩,
        Set.mem_iUnion.mpr ⟨hxB, (h𝒰 x).2.2.1 _ (hU_mem n ⟨x, hn⟩ hxB)⟩⟩⟩
    rw [← hD_ℬ B hB]
    exact closure_mono hsub
  have hW_sub_O₁ : W ⊆ O₁ := by
    intro z hz
    simp only [W, Set.mem_iUnion] at hz
    obtain ⟨n, p, hp, hzp⟩ := hz
    exact (hU_sub n p hp hzp).1
  refine ⟨interior (closure W), ⟨closure W, ⟨W, hW_mem, rfl⟩, rfl⟩, ?_, ?_⟩
  · exact interior_mono hB_sub_clW
  · exact interior_subset.trans ((closure_mono hW_sub_O₁).trans hO₁_cl)

end Proj
