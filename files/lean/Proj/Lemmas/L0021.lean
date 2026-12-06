import Proj.Statements.L0021
import Proj.Lemmas.L0002
import Proj.Lemmas.L0007
import Proj.Lemmas.L0013
import Proj.Lemmas.L0020

/-!
# Proof of Lemma `L-0021` (Countable `M₃` Spaces Are `M₁`)

Formalizes ledger lemma `L-0021` (depends on: `Proj.L0002`, `Proj.L0007`,
`Proj.L0013`, `Proj.L0020`).
-/

namespace Proj

private lemma l0021_unif_M {X : Type} [TopologicalSpace X] [T1Space X]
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

private lemma l0021_C_clopen {X : Type} [TopologicalSpace X]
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

private lemma l0021_cp {X : Type} [TopologicalSpace X]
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
      rcases Set.eq_empty_or_nonempty 𝒜' with rfl | ⟨A₀, hA₀⟩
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

/-- Ledger `L-0021`: Every countable M₃ topological space `X : Type` admits a
σ-closure-preserving open base `⋃ n : ℕ, ℬ n` consisting of clopen sets, and
therefore is an M₁ space. -/
theorem L0021 : L0021.Stmt := by
  intro X _ hM3 ⟨f, hf⟩
  classical
  -- Step 1: T₃, normality, closed-set neighborhood operator G
  obtain ⟨hT1, hReg⟩ := L0002 X hM3
  obtain ⟨hNorm, _, _⟩ := L0013 X hM3
  obtain ⟨G, hG_prop, _, hG_inter, hG_unif⟩ := L0007 X hM3
  have hG_anti : ∀ F : Set X, IsClosed F → ∀ m n : ℕ, m ≤ n → G F n ⊆ G F m :=
    fun F hF m n hmn => antitone_nat_of_succ_le (fun k => (hG_prop F hF k).2.2) hmn
  have hG_sub : ∀ F : Set X, IsClosed F → ∀ n : ℕ, F ⊆ G F n :=
    fun F hF n => (hG_prop F hF n).2.1.trans (hG_prop F hF n).2.2
  -- Step 2: Clopen separation from L-0020
  have hClopenSep : ∀ A B : Set X, IsClosed A → IsClosed B → Disjoint A B →
      ∃ L : Set X, IsClopen L ∧ A ⊆ L ∧ L ⊆ Bᶜ :=
    L0020 X ⟨f, hf⟩ (fun C D hC hD hCD => hNorm.normal C D hC hD hCD)
  -- Step 3: Point-dependent separating neighborhoods M y z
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
    l0021_unif_M f hf G hG_anti hG_unif n_fn M (fun _ _ => rfl)
      (fun y z hyz => by
        dsimp only [n_fn]
        split_ifs with h
        · exact absurd h hyz
        · exact le_max_left _ _)
      hM_not_mem_cl
  -- Step 4: Clopen building blocks K(y, n), L(y, z), and h*(n, y)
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
  -- Step 5: Point-finiteness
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
  -- Step 6, 7, 8: Define C*_n(U) and ℬ n, prove clopenness, closure-preservation, open base, IsM1 X
  let C_star : ℕ → Set X → Set X := fun n U => (⋃ y ∈ Uᶜ, h_star n y)ᶜ
  have hC_sub : ∀ n : ℕ, ∀ U : Set X, C_star n U ⊆ U := by
    intro n U x hx
    by_contra hxU
    exact hx (Set.mem_iUnion₂.mpr ⟨x, hxU, hh_mem n x⟩)
  let ℬ : ℕ → Set (Set X) := fun n => {A : Set X | ∃ U : Set X, IsOpen U ∧ A = C_star n U}
  have hℬ_clopen : ∀ n : ℕ, ∀ A ∈ ℬ n, IsClopen A := by
    rintro n A ⟨U, hU, rfl⟩
    exact l0021_C_clopen f hf M hM_unif h_star hh_clopen hh_mem hh_sub_M n U hU
  have hℬ_cp : ∀ n : ℕ, IsClosurePreserving (ℬ n) :=
    fun n => l0021_cp h_star hh_clopen hK_star_fin n
  have hℬ_base : IsOpenBase (⋃ n : ℕ, ℬ n) := by
    refine ⟨fun B hB => ?_, fun x U hU hxU => ?_⟩
    · rcases Set.mem_iUnion.mp hB with ⟨n, hn⟩
      exact (hℬ_clopen n B hn).isOpen
    · obtain ⟨n, hn⟩ := hG_unif Uᶜ hU.isClosed_compl x (fun h => h hxU)
      refine ⟨C_star n U, Set.mem_iUnion.mpr ⟨n, ⟨U, hU, rfl⟩⟩, ?_, hC_sub n U⟩
      intro hx_union
      rcases Set.mem_iUnion₂.mp hx_union with ⟨y, hyU, hxy⟩
      exact hn (subset_closure (Set.mem_iUnion₂.mpr ⟨y, hyU, hh_sub_G n y hxy⟩))
  exact ⟨⟨ℬ, hℬ_clopen, hℬ_cp, hℬ_base⟩,
    ⟨hT1, hReg, ⟨⋃ n : ℕ, ℬ n, hℬ_base, ⟨ℬ, rfl, hℬ_cp⟩⟩⟩⟩

end Proj
