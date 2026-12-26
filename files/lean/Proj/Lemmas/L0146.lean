import Proj.Statements.L0146

/-!
# Proof of Lemma `L-0146` (`M₃ ⇒ M₂`)

Formalizes ledger lemma `L-0146` in a self-contained single module importing
only `Proj.Statements.L0146` (no other `Proj.Lemmas.*` imports) so that
`leanchecker` stays within the 8GB RAM budget.

## Inlined Dependencies

To avoid importing other `Proj.Lemmas.*` modules, the required helper results
are inlined as `private` declarations inside this file:
- `L0146.aux_L0002`: every `M₃` space is `T₃` (`T1Space X ∧ RegularSpace X`).
- `L0146.aux_strat`: monotone stratification `S'` (from `L-0003` / `L-0025`).
- `L0146.aux_L0007`: closed-set neighborhood operator `G : Set X → ℕ → Set X`
  in `M₃` spaces.
- `L0146.aux_monotone_normal`, `L0146.WellOrdPart`,
  `L0146.aux_exists_wellOrder`, `L0146.aux_L0025_part_a`: paracompactness of
  `M₃` spaces (locally finite open refinement of every open cover).
- `L0146.aux_g_condB`: g-function `g n x := G {x} n` and Heath–Hodel
  Condition (B) (from `L-0034`).
- `L-0129`(1)(⇐): direct construction of a closed `σ`-CP quasi-base `𝒬` from
  a decreasing transitive open neighborhood assignment sequence `V`.
-/

namespace Proj

/-- Helper: Every `M₃` space is `T₃` (inlined from `L-0002`). -/
private theorem L0146.aux_L0002 (X : Type) [TopologicalSpace X] (hM3 : IsM3 X) :
    T1Space X ∧ RegularSpace X := by
  rcases hM3 with ⟨hT1, S, hS_open, _⟩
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

/-- Helper: Monotone stratification map `S'` for an `M₃` space (inlined from `L-0003`). -/
private theorem L0146.aux_strat (X : Type) [TopologicalSpace X] (hM3 : IsM3 X) :
    ∃ S' : Set X → ℕ → Set X,
      (∀ U : Set X, IsOpen U →
        (∀ n : ℕ, IsOpen (S' U n)) ∧
        U = (⋃ n : ℕ, S' U n) ∧
        U = (⋃ n : ℕ, closure (S' U n))) ∧
      (∀ U V : Set X, IsOpen U → IsOpen V → U ⊆ V → ∀ n : ℕ, S' U n ⊆ S' V n) ∧
      (∀ U : Set X, IsOpen U → ∀ n : ℕ, S' U n ⊆ S' U (n + 1)) := by
  rcases hM3 with ⟨_, S, hS1, hS2⟩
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

/-- Helper: Closed-set neighborhood operator `G` in `M₃` spaces (inlined from `L-0007`). -/
private theorem L0146.aux_L0007 (X : Type) [TopologicalSpace X] (hM3 : IsM3 X) :
    ∃ G : Set X → ℕ → Set X,
      (∀ F : Set X, IsClosed F → ∀ n : ℕ,
        IsOpen (G F n) ∧ F ⊆ G F (n + 1) ∧ G F (n + 1) ⊆ G F n) ∧
      (∀ F : Set X, IsClosed F → ∀ x : X, x ∉ F →
        ∃ n : ℕ, x ∉ closure (⋃ y ∈ F, G {y} n)) := by
  have hT1 : T1Space X := hM3.1
  rcases L0146.aux_strat X hM3 with ⟨S', hS'_prop, hS'_mono, hS'_inc⟩
  let G : Set X → ℕ → Set X := fun F n => (closure (S' Fᶜ n))ᶜ
  refine ⟨G, ?_, ?_⟩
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

/-- Helper: Monotone normality operator `H` from a monotone stratification `S'`
(inlined from `L-0025`). -/
private theorem L0146.aux_monotone_normal (X : Type) [TopologicalSpace X]
    (S' : Set X → ℕ → Set X)
    (hS_props : ∀ U : Set X, IsOpen U →
      (∀ n : ℕ, IsOpen (S' U n)) ∧
      U = (⋃ n : ℕ, S' U n) ∧
      U = (⋃ n : ℕ, closure (S' U n)))
    (hS_mono_set : ∀ U V : Set X, IsOpen U → IsOpen V → U ⊆ V → ∀ n : ℕ, S' U n ⊆ S' V n)
    (hS_mono_nat : ∀ U : Set X, IsOpen U → ∀ n : ℕ, S' U n ⊆ S' U (n + 1)) :
    ∃ H : Set X → Set X → Set X,
      (∀ A B : Set X, IsClosed A → IsClosed B → Disjoint A B →
        IsOpen (H A B) ∧ A ⊆ H A B ∧ closure (H A B) ⊆ Bᶜ) ∧
      (∀ A B A' B' : Set X,
        IsClosed A → IsClosed B → Disjoint A B →
        IsClosed A' → IsClosed B' → Disjoint A' B' →
        A ⊆ A' → B' ⊆ B → H A B ⊆ H A' B') := by
  let G : Set X → ℕ → Set X := fun F n => (closure (S' Fᶜ n))ᶜ
  have hG_open : ∀ F n, IsOpen (G F n) := fun _ _ => isClosed_closure.isOpen_compl
  have hG_sub : ∀ F, IsClosed F → ∀ n, F ⊆ G F n := by
    intro F hF n
    have h_cl_sub : closure (S' Fᶜ n) ⊆ Fᶜ := by
      calc
        closure (S' Fᶜ n) ⊆ ⋃ k : ℕ, closure (S' Fᶜ k) :=
          Set.subset_iUnion (fun k => closure (S' Fᶜ k)) n
        _ = Fᶜ := (hS_props Fᶜ hF.isOpen_compl).2.2.symm
    simpa [G, compl_compl] using Set.compl_subset_compl.mpr h_cl_sub
  have hG_anti : ∀ F, IsClosed F → ∀ m n, m ≤ n → G F n ⊆ G F m := by
    intro F hF m n hmn
    exact antitone_nat_of_succ_le
      (fun k => Set.compl_subset_compl.mpr (closure_mono (hS_mono_nat Fᶜ hF.isOpen_compl k))) hmn
  have hG_mono : ∀ F₁ F₂, IsClosed F₁ → IsClosed F₂ → F₁ ⊆ F₂ → ∀ n, G F₁ n ⊆ G F₂ n := by
    intro F₁ F₂ hF₁ hF₂ h12 n
    apply Set.compl_subset_compl.mpr
    apply closure_mono
    exact hS_mono_set F₂ᶜ F₁ᶜ hF₂.isOpen_compl hF₁.isOpen_compl
      (Set.compl_subset_compl.mpr h12) n
  have hG_cl_inter : ∀ F, IsClosed F → (⋂ n : ℕ, closure (G F n)) ⊆ F := by
    intro F hF
    rcases hS_props Fᶜ hF.isOpen_compl with ⟨h_open, h_eq1, _⟩
    have h_each : ∀ n : ℕ, closure (G F n) ⊆ (S' Fᶜ n)ᶜ := fun n =>
      (h_open n).isClosed_compl.closure_subset_iff.mpr
        (Set.compl_subset_compl.mpr subset_closure)
    calc
      (⋂ n : ℕ, closure (G F n)) ⊆ ⋂ n : ℕ, (S' Fᶜ n)ᶜ := Set.iInter_mono h_each
      _ = (⋃ n : ℕ, S' Fᶜ n)ᶜ := (Set.compl_iUnion (fun n => S' Fᶜ n)).symm
      _ = (Fᶜ)ᶜ := by rw [← h_eq1]
      _ = F := compl_compl F
  let H : Set X → Set X → Set X := fun A B => ⋃ n : ℕ, G A n \ closure (G B n)
  have hH_open : ∀ A B : Set X, IsOpen (H A B) := fun A B =>
    isOpen_iUnion fun n => (hG_open A n).inter isClosed_closure.isOpen_compl
  have hH_sub : ∀ A B : Set X, IsClosed A → IsClosed B → Disjoint A B → A ⊆ H A B := by
    intro A B hA hB hAB x hxA
    have hxB : x ∉ B := Set.disjoint_left.mp hAB hxA
    have hx_inter : x ∉ ⋂ n : ℕ, closure (G B n) := fun h => hxB (hG_cl_inter B hB h)
    simp only [Set.mem_iInter, not_forall] at hx_inter
    rcases hx_inter with ⟨n, hxn⟩
    exact Set.mem_iUnion.mpr ⟨n, hG_sub A hA n hxA, hxn⟩
  have hH_disj : ∀ A B : Set X, IsClosed A → IsClosed B → Disjoint (H A B) (H B A) := by
    intro A B hA hB
    rw [Set.disjoint_left]
    intro y hy1 hy2
    rcases Set.mem_iUnion.mp hy1 with ⟨n, hyAn, hyBn⟩
    rcases Set.mem_iUnion.mp hy2 with ⟨m, hyBm, hyAm⟩
    rcases le_total n m with hnm | hmn
    · exact hyBn (subset_closure (hG_anti B hB n m hnm hyBm))
    · exact hyAm (subset_closure (hG_anti A hA m n hmn hyAn))
  have hH_cl : ∀ A B : Set X, IsClosed A → IsClosed B → Disjoint A B →
      closure (H A B) ⊆ Bᶜ := by
    intro A B hA hB hAB
    have h_sub_compl : H A B ⊆ (H B A)ᶜ := (hH_disj A B hA hB).subset_compl_right
    have h_cl_sub : closure (H A B) ⊆ (H B A)ᶜ :=
      (hH_open B A).isClosed_compl.closure_subset_iff.mpr h_sub_compl
    exact h_cl_sub.trans (Set.compl_subset_compl.mpr (hH_sub B A hB hA hAB.symm))
  refine ⟨H, ?_, ?_⟩
  · intro A B hA hB hAB
    exact ⟨hH_open A B, hH_sub A B hA hB hAB, hH_cl A B hA hB hAB⟩
  · intro A B A' B' hA hB _ hA' hB' _ hAA' hB'B
    refine Set.iUnion_mono fun n => Set.sdiff_subset_sdiff ?_ ?_
    · exact hG_mono A A' hA hA' hAA' n
    · exact closure_mono (hG_mono B' B hB' hB hB'B n)

/-- Helper structure: a reflexive well-ordering on a subset of `ι`, ordered by initial segment. -/
private structure L0146.WellOrdPart (ι : Type*) where
  rel : Set (ι × ι)
  dom_mem : ∀ x y, (x, y) ∈ rel → (x, x) ∈ rel ∧ (y, y) ∈ rel
  antisymm : ∀ x y, (x, y) ∈ rel → (y, x) ∈ rel → x = y
  trans : ∀ x y z, (x, y) ∈ rel → (y, z) ∈ rel → (x, z) ∈ rel
  has_min : ∀ S : Set ι, S.Nonempty → (∀ x ∈ S, (x, x) ∈ rel) →
    ∃ m ∈ S, ∀ x ∈ S, (m, x) ∈ rel

private instance L0146.WellOrdPart.instPartialOrder (ι : Type*) :
    PartialOrder (L0146.WellOrdPart ι) where
  le A B := A.rel ⊆ B.rel ∧ ∀ x y, (x, y) ∈ B.rel → (y, y) ∈ A.rel → (x, y) ∈ A.rel
  le_refl A := ⟨Set.Subset.rfl, fun _ _ h _ => h⟩
  le_trans A B C hAB hBC :=
    ⟨hAB.1.trans hBC.1, fun x y hxy hyA => hAB.2 x y (hBC.2 x y hxy (hAB.1 hyA)) hyA⟩
  le_antisymm A B hAB hBA := by
    cases A; cases B
    simp only [L0146.WellOrdPart.mk.injEq]
    exact Set.Subset.antisymm hAB.1 hBA.1

/-- Helper: Every type admits a well-founded trichotomous relation (inlined from `L-0025`). -/
private theorem L0146.aux_exists_wellOrder (ι : Type*) :
    ∃ r : ι → ι → Prop, WellFounded r ∧ ∀ a b : ι, r a b ∨ a = b ∨ r b a := by
  classical
  have htotal : ∀ (A : L0146.WellOrdPart ι) (x y : ι),
      (x, x) ∈ A.rel → (y, y) ∈ A.rel → (x, y) ∈ A.rel ∨ (y, x) ∈ A.rel := by
    intro A x y hx hy
    have hne : ({x, y} : Set ι).Nonempty := ⟨x, by simp⟩
    have hsub : ∀ z ∈ ({x, y} : Set ι), (z, z) ∈ A.rel := by
      rintro z (rfl | rfl) <;> assumption
    obtain ⟨m, hm_mem, hm_min⟩ := A.has_min {x, y} hne hsub
    rcases hm_mem with rfl | rfl
    · exact Or.inl (hm_min y (by simp))
    · exact Or.inr (hm_min x (by simp))
  have hchain : ∀ c : Set (L0146.WellOrdPart ι), IsChain (· ≤ ·) c → BddAbove c := by
    intro c hc
    let U : Set (ι × ι) := ⋃ A ∈ c, A.rel
    let Upart : L0146.WellOrdPart ι :=
      { rel := U
        dom_mem := fun x y hxy => by
          rcases Set.mem_iUnion₂.mp hxy with ⟨A, hAc, hxyA⟩
          have h := A.dom_mem x y hxyA
          exact ⟨Set.mem_iUnion₂.mpr ⟨A, hAc, h.1⟩, Set.mem_iUnion₂.mpr ⟨A, hAc, h.2⟩⟩
        antisymm := fun x y hxy hyx => by
          rcases Set.mem_iUnion₂.mp hxy with ⟨A, hAc, hxyA⟩
          rcases Set.mem_iUnion₂.mp hyx with ⟨B, hBc, hyxB⟩
          rcases hc.total hAc hBc with hAB | hBA
          · exact B.antisymm x y (hAB.1 hxyA) hyxB
          · exact A.antisymm x y hxyA (hBA.1 hyxB)
        trans := fun x y z hxy hyz => by
          rcases Set.mem_iUnion₂.mp hxy with ⟨A, hAc, hxyA⟩
          rcases Set.mem_iUnion₂.mp hyz with ⟨B, hBc, hyzB⟩
          rcases hc.total hAc hBc with hAB | hBA
          · exact Set.mem_iUnion₂.mpr ⟨B, hBc, B.trans x y z (hAB.1 hxyA) hyzB⟩
          · exact Set.mem_iUnion₂.mpr ⟨A, hAc, A.trans x y z hxyA (hBA.1 hyzB)⟩
        has_min := fun S hSne hSsub => by
          rcases hSne with ⟨x₀, hx₀⟩
          rcases Set.mem_iUnion₂.mp (hSsub x₀ hx₀) with ⟨A₀, hA₀c, hx₀A₀⟩
          let S₀ : Set ι := {x ∈ S | (x, x) ∈ A₀.rel}
          have hS₀ne : S₀.Nonempty := ⟨x₀, hx₀, hx₀A₀⟩
          obtain ⟨m, ⟨hmS, hmA₀⟩, hm_min⟩ := A₀.has_min S₀ hS₀ne (fun _ hx => hx.2)
          refine ⟨m, hmS, fun x hxS => ?_⟩
          rcases Set.mem_iUnion₂.mp (hSsub x hxS) with ⟨A₁, hA₁c, hxA₁⟩
          rcases hc.total hA₁c hA₀c with h10 | h01
          · exact Set.mem_iUnion₂.mpr ⟨A₀, hA₀c, hm_min x ⟨hxS, h10.1 hxA₁⟩⟩
          · rcases htotal A₁ m x (h01.1 hmA₀) hxA₁ with hmx | hxm
            · exact Set.mem_iUnion₂.mpr ⟨A₁, hA₁c, hmx⟩
            · have hxm₀ : (x, m) ∈ A₀.rel := h01.2 x m hxm hmA₀
              have hxx₀ : (x, x) ∈ A₀.rel := (A₀.dom_mem x m hxm₀).1
              exact Set.mem_iUnion₂.mpr ⟨A₀, hA₀c, hm_min x ⟨hxS, hxx₀⟩⟩ }
    refine ⟨Upart, fun A hAc => ?_⟩
    refine ⟨Set.subset_biUnion_of_mem hAc, fun x y hxyU hyA => ?_⟩
    rcases Set.mem_iUnion₂.mp hxyU with ⟨B, hBc, hxyB⟩
    rcases hc.total hBc hAc with hBA | hAB
    · exact hBA.1 hxyB
    · exact hAB.2 x y hxyB hyA
  obtain ⟨M, hM_max⟩ := zorn_le hchain
  have hM_all : ∀ z : ι, (z, z) ∈ M.rel := by
    intro z
    by_contra hz
    let M'rel : Set (ι × ι) := M.rel ∪ {p : ι × ι | p.2 = z ∧ ((p.1, p.1) ∈ M.rel ∨ p.1 = z)}
    have hM'mem : ∀ a b, (a, b) ∈ M'rel ↔ (a, b) ∈ M.rel ∨ (b = z ∧ ((a, a) ∈ M.rel ∨ a = z)) :=
      fun _ _ => Iff.rfl
    let M' : L0146.WellOrdPart ι :=
      { rel := M'rel
        dom_mem := fun x y hxy => by
          rcases (hM'mem x y).mp hxy with hxy | ⟨hyz, hx | hxz⟩
          · have h := M.dom_mem x y hxy
            exact ⟨Or.inl h.1, Or.inl h.2⟩
          · rw [hyz]; exact ⟨Or.inl hx, Or.inr ⟨rfl, Or.inr rfl⟩⟩
          · rw [hxz, hyz]; exact ⟨Or.inr ⟨rfl, Or.inr rfl⟩, Or.inr ⟨rfl, Or.inr rfl⟩⟩
        antisymm := fun x y hxy hyx => by
          rcases (hM'mem x y).mp hxy with hxy | ⟨hyz, hx | hxz⟩
          · rcases (hM'mem y x).mp hyx with hyx | ⟨hxz, _⟩
            · exact M.antisymm x y hxy hyx
            · rw [hxz] at hxy; exact absurd (M.dom_mem z y hxy).1 hz
          · rcases (hM'mem y x).mp hyx with hyx | ⟨hxz, hy | hyz'⟩
            · rw [hyz] at hyx; exact absurd (M.dom_mem z x hyx).1 hz
            · rw [hxz] at hx; exact absurd hx hz
            · exact hxz.trans hyz.symm
          · rcases (hM'mem y x).mp hyx with hyx | ⟨hxz', _⟩
            · rw [hyz] at hyx; exact absurd (M.dom_mem z x hyx).1 hz
            · exact hxz.trans hyz.symm
        trans := fun x y w hxy hyw => by
          rcases (hM'mem x y).mp hxy with hxy | ⟨hyz, hx | hxz⟩
          · rcases (hM'mem y w).mp hyw with hyw | ⟨hwz, _⟩
            · exact Or.inl (M.trans x y w hxy hyw)
            · exact Or.inr ⟨hwz, Or.inl (M.dom_mem x y hxy).1⟩
          · rcases (hM'mem y w).mp hyw with hyw | ⟨hwz, _⟩
            · rw [hyz] at hyw; exact absurd (M.dom_mem z w hyw).1 hz
            · exact Or.inr ⟨hwz, Or.inl hx⟩
          · rcases (hM'mem y w).mp hyw with hyw | ⟨hwz, _⟩
            · rw [hyz] at hyw; exact absurd (M.dom_mem z w hyw).1 hz
            · exact Or.inr ⟨hwz, Or.inr hxz⟩
        has_min := fun S hSne hSsub => by
          by_cases hSM : (S ∩ {x | (x, x) ∈ M.rel}).Nonempty
          · obtain ⟨m, ⟨hmS, hmM⟩, hm_min⟩ :=
              M.has_min (S ∩ {x | (x, x) ∈ M.rel}) hSM (fun _ hx => hx.2)
            refine ⟨m, hmS, fun x hxS => ?_⟩
            rcases (hM'mem x x).mp (hSsub x hxS) with hxM | ⟨hxz, _⟩
            · exact Or.inl (hm_min x ⟨hxS, hxM⟩)
            · exact Or.inr ⟨hxz, Or.inl hmM⟩
          · rcases hSne with ⟨x₀, hx₀⟩
            have hx₀_eq : x₀ = z := by
              rcases (hM'mem x₀ x₀).mp (hSsub x₀ hx₀) with hx₀M | ⟨h, _⟩
              · exact absurd ⟨x₀, hx₀, hx₀M⟩ hSM
              · exact h
            refine ⟨x₀, hx₀, fun x hxS => ?_⟩
            have hx_eq : x = z := by
              rcases (hM'mem x x).mp (hSsub x hxS) with hxM | ⟨h, _⟩
              · exact absurd ⟨x, hxS, hxM⟩ hSM
              · exact h
            exact Or.inr ⟨hx_eq, Or.inr hx₀_eq⟩ }
    have hle : M ≤ M' := by
      refine ⟨Set.subset_union_left, fun x y hxy hyM => ?_⟩
      rcases (hM'mem x y).mp hxy with h | ⟨hyz, _⟩
      · exact h
      · rw [hyz] at hyM; exact absurd hyM hz
    have hge : M' ≤ M := hM_max hle
    exact hz (hge.1 (Or.inr ⟨rfl, Or.inr rfl⟩))
  let r : ι → ι → Prop := fun x y => (x, y) ∈ M.rel ∧ x ≠ y
  have hwf : WellFounded r := by
    refine WellFounded.intro fun a => ?_
    by_contra ha
    let S : Set ι := {x | ¬ Acc r x}
    have hSne : S.Nonempty := ⟨a, ha⟩
    obtain ⟨m, hmS, hm_min⟩ := M.has_min S hSne (fun x _ => hM_all x)
    apply hmS
    refine Acc.intro m fun x hxm => ?_
    by_contra hx
    exact hxm.2 (M.antisymm x m hxm.1 (hm_min x hx))
  have htrich : ∀ a b : ι, r a b ∨ a = b ∨ r b a := by
    intro a b
    by_cases hab : a = b
    · exact Or.inr (Or.inl hab)
    · rcases htotal M a b (hM_all a) (hM_all b) with h | h
      · exact Or.inl ⟨h, hab⟩
      · exact Or.inr (Or.inr ⟨h, Ne.symm hab⟩)
  exact ⟨r, hwf, htrich⟩

/-- Helper: Part (a) of `L-0025` (Paracompactness of `M₃` spaces). -/
private theorem L0146.aux_L0025_part_a (X : Type) [TopologicalSpace X] (hM3 : IsM3 X)
    (𝒲 : Set (Set X)) (h𝒲_open : ∀ W ∈ 𝒲, IsOpen W) (h𝒲_cov : ⋃₀ 𝒲 = Set.univ) :
    ∃ 𝒪 : Set (Set X),
      (∀ O ∈ 𝒪, IsOpen O) ∧
      ⋃₀ 𝒪 = Set.univ ∧
      (∀ O ∈ 𝒪, ∃ W ∈ 𝒲, O ⊆ W) ∧
      (∀ z : X, ∃ Q : Set X, IsOpen Q ∧ z ∈ Q ∧ {O ∈ 𝒪 | (Q ∩ O).Nonempty}.Finite) := by
  classical
  obtain ⟨S', hS_props, hS_mono_set, hS_mono_nat⟩ := L0146.aux_strat X hM3
  have hS_open : ∀ U, IsOpen U → ∀ n, IsOpen (S' U n) := fun U hU => (hS_props U hU).1
  have hS_union : ∀ U, IsOpen U → U = ⋃ n, S' U n := fun U hU => (hS_props U hU).2.1
  have hS_cl_union : ∀ U, IsOpen U → U = ⋃ n, closure (S' U n) := fun U hU => (hS_props U hU).2.2
  have hS_cl_sub : ∀ U, IsOpen U → ∀ n, closure (S' U n) ⊆ U := by
    intro U hU n
    exact (Set.subset_iUnion (fun m => closure (S' U m)) n).trans (hS_cl_union U hU).symm.subset
  have hS_mono_le : ∀ U, IsOpen U → ∀ {m n}, m ≤ n → S' U m ⊆ S' U n := by
    intro U hU m n hmn
    induction hmn with
    | refl => exact Set.Subset.rfl
    | step _ ih => exact ih.trans (hS_mono_nat U hU _)
  have hS_cl_iUnion_sub : ∀ {κ : Type} (U : κ → Set X),
      (∀ i, IsOpen (U i)) → ∀ n, closure (⋃ i, S' (U i) n) ⊆ ⋃ i, U i := by
    intro κ U hU n
    have hV_open : IsOpen (⋃ i, U i) := isOpen_iUnion hU
    have hsub : (⋃ i, S' (U i) n) ⊆ S' (⋃ i, U i) n := by
      refine Set.iUnion_subset fun i => ?_
      exact hS_mono_set (U i) (⋃ j, U j) (hU i) hV_open (Set.subset_iUnion U i) n
    exact (closure_mono hsub).trans (hS_cl_sub _ hV_open n)
  obtain ⟨H, hH_sep, hH_mono⟩ :=
    L0146.aux_monotone_normal X S' hS_props hS_mono_set hS_mono_nat
  let ι := {W : Set X // W ∈ 𝒲}
  obtain ⟨r, hwf, htrich⟩ := L0146.aux_exists_wellOrder ι
  let F : ι → ℕ → Set X := fun α n =>
    closure (S' α.val n) \ ⋃ (β : ι) (_ : r β α), β.val
  have hF_closed : ∀ α n, IsClosed (F α n) := by
    intro α n
    refine isClosed_closure.sdiff ?_
    exact isOpen_iUnion fun β => isOpen_iUnion fun _ => h𝒲_open β.val β.property
  have hF_sub : ∀ α n, F α n ⊆ α.val := by
    intro α n
    exact Set.sdiff_subset.trans (hS_cl_sub α.val (h𝒲_open α.val α.property) n)
  have hF_disj : ∀ n {α β : ι}, α ≠ β → Disjoint (F α n) (F β n) := by
    intro n α β hne
    rw [Set.disjoint_left]
    intro x hxα hxβ
    rcases htrich α β with hlt | heq | hgt
    · have hx : x ∈ ⋃ (γ : ι) (_ : r γ β), γ.val :=
        Set.mem_iUnion₂.mpr ⟨α, hlt, hF_sub α n hxα⟩
      exact hxβ.2 hx
    · exact hne heq
    · have hx : x ∈ ⋃ (γ : ι) (_ : r γ α), γ.val :=
        Set.mem_iUnion₂.mpr ⟨β, hgt, hF_sub β n hxβ⟩
      exact hxα.2 hx
  have hex_min : ∀ x : X, ∃ α₀ : ι, x ∈ α₀.val ∧ ∀ β : ι, r β α₀ → x ∉ β.val := by
    intro x
    have hne : {α : ι | x ∈ α.val}.Nonempty := by
      have hx : x ∈ ⋃₀ 𝒲 := by rw [h𝒲_cov]; trivial
      rcases Set.mem_sUnion.mp hx with ⟨W, hW, hxW⟩
      exact ⟨⟨W, hW⟩, hxW⟩
    refine ⟨hwf.min _ hne, hwf.min_mem _ hne, fun β hlt hxβ => ?_⟩
    exact hwf.not_lt_min _ hxβ hlt
  have hF_cov : ∀ x : X, ∃ n : ℕ, ∃ α : ι, x ∈ F α n := by
    intro x
    obtain ⟨α₀, hxα₀, hmin⟩ := hex_min x
    have hx_cl : x ∈ ⋃ n, closure (S' α₀.val n) := by
      rw [← hS_cl_union α₀.val (h𝒲_open α₀.val α₀.property)]
      exact hxα₀
    rcases Set.mem_iUnion.mp hx_cl with ⟨n, hxn⟩
    refine ⟨n, α₀, hxn, ?_⟩
    intro hx_union
    rcases Set.mem_iUnion₂.mp hx_union with ⟨β, hlt, hxβ⟩
    exact hmin β hlt hxβ
  have hF_disc : ∀ n : ℕ, ∀ z : X, ∃ P : Set X, IsOpen P ∧ z ∈ P ∧
      ∃ γ₀ : ι, ∀ α : ι, α ≠ γ₀ → Disjoint P (F α n) := by
    intro n z
    obtain ⟨γ₀, hzγ₀, hmin⟩ := hex_min z
    let P : Set X := γ₀.val \ closure (⋃ (β : ι) (_ : r β γ₀), S' β.val n)
    refine ⟨P, (h𝒲_open γ₀.val γ₀.property).sdiff isClosed_closure, ?_, γ₀, ?_⟩
    · refine ⟨hzγ₀, ?_⟩
      intro hz_cl
      have hsub : closure (⋃ (β : {β : ι // r β γ₀}), S' β.val.val n) ⊆
          ⋃ (β : {β : ι // r β γ₀}), β.val.val :=
        hS_cl_iUnion_sub (fun β : {β : ι // r β γ₀} => β.val.val)
          (fun β => h𝒲_open β.val.val β.val.property) n
      have heq_u : (⋃ (β : ι) (_ : r β γ₀), S' β.val n) =
          ⋃ (β : {β : ι // r β γ₀}), S' β.val.val n := by
        ext y; simp
      rw [heq_u] at hz_cl
      rcases Set.mem_iUnion.mp (hsub hz_cl) with ⟨⟨β, hlt⟩, hzβ⟩
      exact hmin β hlt hzβ
    · intro α hne
      rw [Set.disjoint_left]
      intro x hxP hxF
      rcases htrich α γ₀ with hlt | heq | hgt
      · have hsub : closure (S' α.val n) ⊆ closure (⋃ (β : ι) (_ : r β γ₀), S' β.val n) :=
          closure_mono (Set.subset_iUnion₂_of_subset α hlt Set.Subset.rfl)
        exact hxP.2 (hsub hxF.1)
      · exact hne heq
      · have hx : x ∈ ⋃ (β : ι) (_ : r β α), β.val :=
          Set.mem_iUnion₂.mpr ⟨γ₀, hgt, hxP.1⟩
        exact hxF.2 hx
  have hF_union_closed : ∀ (n : ℕ) (B : Set ι), IsClosed (⋃ α ∈ B, F α n) := by
    intro n B
    rw [← isOpen_compl_iff]
    rw [isOpen_iff_forall_mem_open]
    intro z hz
    obtain ⟨P, hP_open, hzP, γ₀, hP_disj⟩ := hF_disc n z
    by_cases hγ₀ : γ₀ ∈ B
    · refine ⟨P \ F γ₀ n, ?_, hP_open.sdiff (hF_closed γ₀ n), hzP, ?_⟩
      · intro x hx hxU
        rcases Set.mem_iUnion₂.mp hxU with ⟨α, hαB, hxF⟩
        by_cases hαγ : α = γ₀
        · subst hαγ; exact hx.2 hxF
        · exact Set.disjoint_left.mp (hP_disj α hαγ) hx.1 hxF
      · intro hzF
        exact hz (Set.mem_iUnion₂.mpr ⟨γ₀, hγ₀, hzF⟩)
    · refine ⟨P, ?_, hP_open, hzP⟩
      intro x hxP hxU
      rcases Set.mem_iUnion₂.mp hxU with ⟨α, hαB, hxF⟩
      have hαγ : α ≠ γ₀ := fun h => hγ₀ (h ▸ hαB)
      exact Set.disjoint_left.mp (hP_disj α hαγ) hxP hxF
  let H' : Set X → Set X → Set X := fun C D => H C D \ closure (H D C)
  have hH'_open : ∀ C D, IsClosed C → IsClosed D → Disjoint C D → IsOpen (H' C D) := by
    intro C D hC hD hCD
    exact (hH_sep C D hC hD hCD).1.sdiff isClosed_closure
  have hH'_sub : ∀ C D, IsClosed C → IsClosed D → Disjoint C D → C ⊆ H' C D := by
    intro C D hC hD hCD x hx
    refine ⟨(hH_sep C D hC hD hCD).2.1 hx, ?_⟩
    have hcl := (hH_sep D C hD hC hCD.symm).2.2
    intro hxcl
    exact hcl hxcl hx
  have hH'_disj : ∀ C₁ D₁ C₂ D₂,
      IsClosed C₁ → IsClosed D₁ → Disjoint C₁ D₁ →
      IsClosed C₂ → IsClosed D₂ → Disjoint C₂ D₂ →
      C₁ ⊆ D₂ → C₂ ⊆ D₁ → Disjoint (H' C₁ D₁) (H' C₂ D₂) := by
    intro C₁ D₁ C₂ D₂ hC₁ hD₁ h1 hC₂ hD₂ h2 h12 h21
    rw [Set.disjoint_left]
    intro x hx1 hx2
    have hmono : H C₁ D₁ ⊆ H D₂ C₂ :=
      hH_mono C₁ D₁ D₂ C₂ hC₁ hD₁ h1 hD₂ hC₂ h2.symm h12 h21
    exact hx2.2 (subset_closure (hmono hx1.1))
  let E_compl : ℕ → ι → Set X := fun n α => ⋃ β ∈ ({α}ᶜ : Set ι), F β n
  have hE_compl_closed : ∀ n α, IsClosed (E_compl n α) := fun n α => hF_union_closed n {α}ᶜ
  have hF_disj_compl : ∀ n α, Disjoint (F α n) (E_compl n α) := by
    intro n α
    rw [Set.disjoint_left]
    intro x hxF hxE
    rcases Set.mem_iUnion₂.mp hxE with ⟨β, hβα, hxβ⟩
    have hne : α ≠ β := fun h => hβα (by simp [h])
    exact Set.disjoint_left.mp (hF_disj n hne) hxF hxβ
  let V_sep : ℕ → ι → Set X := fun n α => α.val ∩ H' (F α n) (E_compl n α)
  have hV_sep_open : ∀ n α, IsOpen (V_sep n α) := by
    intro n α
    exact (h𝒲_open α.val α.property).inter
      (hH'_open _ _ (hF_closed α n) (hE_compl_closed n α) (hF_disj_compl n α))
  have hF_sub_V_sep : ∀ n α, F α n ⊆ V_sep n α := by
    intro n α
    exact Set.subset_inter (hF_sub α n)
      (hH'_sub _ _ (hF_closed α n) (hE_compl_closed n α) (hF_disj_compl n α))
  have hV_sep_disj : ∀ n {α β : ι}, α ≠ β → Disjoint (V_sep n α) (V_sep n β) := by
    intro n α β hne
    have h12 : F α n ⊆ E_compl n β :=
      Set.subset_iUnion₂_of_subset α (by simp [hne]) Set.Subset.rfl
    have h21 : F β n ⊆ E_compl n α :=
      Set.subset_iUnion₂_of_subset β (by simp [hne.symm]) Set.Subset.rfl
    have hd := hH'_disj _ _ _ _
      (hF_closed α n) (hE_compl_closed n α) (hF_disj_compl n α)
      (hF_closed β n) (hE_compl_closed n β) (hF_disj_compl n β)
      h12 h21
    exact hd.mono Set.inter_subset_right Set.inter_subset_right
  let E : ℕ → Set X := fun n => ⋃ α ∈ (Set.univ : Set ι), F α n
  have hE_closed : ∀ n, IsClosed (E n) := fun n => hF_union_closed n Set.univ
  let V_star : ℕ → Set X := fun n => ⋃ α : ι, V_sep n α
  have hV_star_open : ∀ n, IsOpen (V_star n) := fun n => isOpen_iUnion (hV_sep_open n)
  have hE_disj_V_star : ∀ n, Disjoint (E n) (V_star n)ᶜ := by
    intro n
    rw [Set.disjoint_compl_right_iff_subset]
    refine Set.iUnion₂_subset fun α _ => ?_
    exact (hF_sub_V_sep n α).trans (Set.subset_iUnion (V_sep n) α)
  let G_star : ℕ → Set X := fun n => H (E n) (V_star n)ᶜ
  have hG_star_open : ∀ n, IsOpen (G_star n) :=
    fun n => (hH_sep _ _ (hE_closed n) (hV_star_open n).isClosed_compl (hE_disj_V_star n)).1
  have hE_sub_G_star : ∀ n, E n ⊆ G_star n :=
    fun n => (hH_sep _ _ (hE_closed n) (hV_star_open n).isClosed_compl (hE_disj_V_star n)).2.1
  have hcl_G_star_sub : ∀ n, closure (G_star n) ⊆ V_star n := by
    intro n
    have h := (hH_sep _ _ (hE_closed n) (hV_star_open n).isClosed_compl (hE_disj_V_star n)).2.2
    simpa [compl_compl] using h
  let U : ℕ → ι → Set X := fun n α => V_sep n α ∩ G_star n
  have hU_open : ∀ n α, IsOpen (U n α) := fun n α => (hV_sep_open n α).inter (hG_star_open n)
  have hF_sub_U : ∀ n α, F α n ⊆ U n α := by
    intro n α
    refine Set.subset_inter (hF_sub_V_sep n α) ?_
    exact (Set.subset_iUnion₂_of_subset α (Set.mem_univ α) Set.Subset.rfl).trans (hE_sub_G_star n)
  have hU_sub : ∀ n α, U n α ⊆ α.val :=
    fun n α => Set.inter_subset_left.trans Set.inter_subset_left
  have hU_disc : ∀ n : ℕ, ∀ z : X, ∃ Q : Set X, IsOpen Q ∧ z ∈ Q ∧
      {α : ι | (Q ∩ U n α).Nonempty}.Subsingleton := by
    intro n z
    by_cases hz : z ∈ V_star n
    · rcases Set.mem_iUnion.mp hz with ⟨α₀, hzα₀⟩
      refine ⟨V_sep n α₀, hV_sep_open n α₀, hzα₀, ?_⟩
      intro α₁ hα₁ α₂ hα₂
      have h1 : α₁ = α₀ := by
        by_contra hne
        rcases hα₁ with ⟨x, hx1, hx2⟩
        exact Set.disjoint_left.mp (hV_sep_disj n (Ne.symm hne)) hx1 hx2.1
      have h2 : α₂ = α₀ := by
        by_contra hne
        rcases hα₂ with ⟨x, hx1, hx2⟩
        exact Set.disjoint_left.mp (hV_sep_disj n (Ne.symm hne)) hx1 hx2.1
      rw [h1, h2]
    · have hz_ncl : z ∉ closure (G_star n) := fun h => hz (hcl_G_star_sub n h)
      refine ⟨(closure (G_star n))ᶜ, isClosed_closure.isOpen_compl, hz_ncl, ?_⟩
      intro α₁ hα₁
      rcases hα₁ with ⟨x, hx1, hx2⟩
      exact absurd (subset_closure hx2.2) hx1
  let G : ℕ → Set X := fun n => ⋃ α : ι, U n α
  have hG_open : ∀ n, IsOpen (G n) := fun n => isOpen_iUnion (hU_open n)
  have hG_cov : ∀ x : X, ∃ n : ℕ, x ∈ G n := by
    intro x
    obtain ⟨n, α, hxF⟩ := hF_cov x
    exact ⟨n, Set.mem_iUnion.mpr ⟨α, hF_sub_U n α hxF⟩⟩
  let V : ℕ → Set X := fun n => G n \ ⋃ k ∈ Finset.range n, closure (S' (G k) n)
  have hV_open : ∀ n, IsOpen (V n) := by
    intro n
    refine (hG_open n).sdiff ?_
    exact isClosed_biUnion_finset fun k _ => isClosed_closure
  have hV_sub_G : ∀ n, V n ⊆ G n := fun _ => Set.sdiff_subset
  have hV_cov : ∀ x : X, ∃ n : ℕ, x ∈ V n := by
    intro x
    let n₀ := Nat.find (hG_cov x)
    have hn₀ : x ∈ G n₀ := Nat.find_spec (hG_cov x)
    refine ⟨n₀, hn₀, ?_⟩
    intro hx_union
    rcases Set.mem_iUnion₂.mp hx_union with ⟨k, hk_mem, hxk⟩
    have hk_lt : k < n₀ := Finset.mem_range.mp hk_mem
    have hxk_G : x ∈ G k := hS_cl_sub (G k) (hG_open k) n₀ hxk
    exact Nat.find_min (hG_cov x) hk_lt hxk_G
  have hV_lf : ∀ z : X, ∃ S_z : Set X, ∃ N : ℕ, IsOpen S_z ∧ z ∈ S_z ∧
      ∀ n : ℕ, N ≤ n → Disjoint S_z (V n) := by
    intro z
    obtain ⟨k, hzk⟩ := hG_cov z
    have hz_u : z ∈ ⋃ m, S' (G k) m := by
      rw [← hS_union (G k) (hG_open k)]
      exact hzk
    rcases Set.mem_iUnion.mp hz_u with ⟨m, hzm⟩
    refine ⟨S' (G k) m, max (k + 1) m, hS_open (G k) (hG_open k) m, hzm, ?_⟩
    intro n hn
    rw [Set.disjoint_left]
    intro x hxS hxV
    have hkn : k < n := lt_of_lt_of_le (Nat.lt_succ_self k) ((le_max_left _ _).trans hn)
    have hmn : m ≤ n := (le_max_right _ _).trans hn
    have hxcl : x ∈ closure (S' (G k) n) :=
      subset_closure (hS_mono_le (G k) (hG_open k) hmn hxS)
    exact hxV.2 (Set.mem_iUnion₂.mpr ⟨k, Finset.mem_range.mpr hkn, hxcl⟩)
  let 𝒪 : Set (Set X) := {O : Set X | ∃ (n : ℕ) (α : ι), O = V n ∩ U n α}
  refine ⟨𝒪, ?_, ?_, ?_, ?_⟩
  · rintro O ⟨n, α, rfl⟩
    exact (hV_open n).inter (hU_open n α)
  · ext x
    simp only [Set.mem_sUnion, Set.mem_univ, iff_true]
    obtain ⟨n, hxV⟩ := hV_cov x
    rcases Set.mem_iUnion.mp (hV_sub_G n hxV) with ⟨α, hxU⟩
    exact ⟨V n ∩ U n α, ⟨n, α, rfl⟩, hxV, hxU⟩
  · rintro O ⟨n, α, rfl⟩
    exact ⟨α.val, α.property, Set.inter_subset_right.trans (hU_sub n α)⟩
  · intro z
    obtain ⟨S_z, N, hS_z_open, hzS_z, hS_z_disj⟩ := hV_lf z
    choose Qn hQn_open hQn_mem hQn_sub using fun n : ℕ => hU_disc n z
    let Q : Set X := S_z ∩ ⋂ n ∈ Finset.range N, Qn n
    refine ⟨Q, hS_z_open.inter (isOpen_biInter_finset fun n _ => hQn_open n),
      ⟨hzS_z, Set.mem_iInter₂.mpr fun n _ => hQn_mem n⟩, ?_⟩
    have hsub : {O ∈ 𝒪 | (Q ∩ O).Nonempty} ⊆
        ⋃ n ∈ Finset.range N,
          (fun α : ι => V n ∩ U n α) '' {α : ι | (Qn n ∩ U n α).Nonempty} := by
      rintro O ⟨⟨n, α, rfl⟩, ⟨x, hxQ, hxV, hxU⟩⟩
      have hn_lt : n < N := by
        by_contra hge
        push Not at hge
        exact Set.disjoint_left.mp (hS_z_disj n hge) hxQ.1 hxV
      refine Set.mem_iUnion₂.mpr ⟨n, Finset.mem_range.mpr hn_lt, ?_⟩
      refine ⟨α, ⟨x, ?_, hxU⟩, rfl⟩
      exact Set.mem_iInter₂.mp hxQ.2 n (Finset.mem_range.mpr hn_lt)
    refine Set.Finite.subset ?_ hsub
    exact (Finset.finite_toSet (Finset.range N)).biUnion fun n _ =>
      (hQn_sub n).finite.image _

/-- Helper: Heath–Hodel Condition (B) for `g n x := G {x} n` (inlined from `L-0034`). -/
private theorem L0146.aux_g_condB (X : Type) [TopologicalSpace X] (hT1 : T1Space X)
    (G : Set X → ℕ → Set X)
    (hG_prop : ∀ F : Set X, IsClosed F → ∀ n : ℕ,
      IsOpen (G F n) ∧ F ⊆ G F (n + 1) ∧ G F (n + 1) ⊆ G F n)
    (hG_cp : ∀ F : Set X, IsClosed F → ∀ x : X, x ∉ F →
      ∃ n : ℕ, x ∉ closure (⋃ y ∈ F, G {y} n)) :
    let g : ℕ → X → Set X := fun n x => G {x} n
    (∀ n : ℕ, ∀ x : X, IsOpen (g n x) ∧ x ∈ g n x) ∧
    (∀ x : X, ∀ m n : ℕ, m ≤ n → g n x ⊆ g m x) ∧
    (∀ p : X, ∀ x : ℕ → X, (∀ n : ℕ, p ∈ g n (x n)) →
      ∀ W : Set X, IsOpen W → p ∈ W → ∃ K : ℕ, ∀ n : ℕ, K ≤ n → x n ∈ W) := by
  let g : ℕ → X → Set X := fun n x => G {x} n
  have h1 : ∀ n : ℕ, ∀ x : X, IsOpen (g n x) ∧ x ∈ g (n + 1) x ∧ g (n + 1) x ⊆ g n x := by
    intro n x
    rcases hG_prop {x} isClosed_singleton n with ⟨h_open, h_sub, h_anti⟩
    exact ⟨h_open, h_sub (Set.mem_singleton x), h_anti⟩
  have hg_mem : ∀ n : ℕ, ∀ x : X, IsOpen (g n x) ∧ x ∈ g n x := fun n x =>
    ⟨(h1 n x).1, (h1 n x).2.2 (h1 n x).2.1⟩
  have hg_anti : ∀ z : X, ∀ m n : ℕ, m ≤ n → g n z ⊆ g m z := by
    intro z m n hmn
    exact antitone_nat_of_succ_le (fun k => (h1 k z).2.2) hmn
  have hcondB : ∀ p : X, ∀ x : ℕ → X,
      (∀ n : ℕ, p ∈ g n (x n)) →
      ∀ W : Set X, IsOpen W → p ∈ W → ∃ K : ℕ, ∀ n : ℕ, K ≤ n → x n ∈ W := by
    intro p x hpx W hW hpW
    let F : Set X := Wᶜ
    have hF : IsClosed F := hW.isClosed_compl
    have hpF : p ∉ F := by simp [F, hpW]
    rcases hG_cp F hF p hpF with ⟨N, hpN⟩
    let H : Set X := closure (⋃ z ∈ F, G {z} N)
    have hH : IsClosed H := isClosed_closure
    rcases hG_cp H hH p hpN with ⟨M, hpM⟩
    refine ⟨max N M, fun n hn => ?_⟩
    by_contra hxnW
    have hxnF : x n ∈ F := hxnW
    have hN : N ≤ n := le_trans (le_max_left N M) hn
    have hM : M ≤ n := le_trans (le_max_right N M) hn
    have hxn_gN : p ∈ G {x n} N := hg_anti (x n) N n hN (hpx n)
    have hxn_H : x n ∈ H := by
      have : x n ∈ G {x n} N := (hg_mem N (x n)).2
      exact subset_closure (Set.mem_biUnion hxnF this)
    have hp_gM : p ∈ G {x n} M := hg_anti (x n) M n hM (hpx n)
    exact hpM (subset_closure (Set.mem_biUnion hxn_H hp_gM))
  exact ⟨hg_mem, hg_anti, hcondB⟩

/-- Helper: For a fixed `n : ℕ`, construct a transitive open neighborhood assignment
`Wn : X → Set X` satisfying `Wn x ⊆ g3 n x` (steps 3–6 of `L-0146`). -/
private theorem L0146.aux_exists_W (X : Type) [TopologicalSpace X] (hM3 : IsM3 X)
    (g : ℕ → X → Set X)
    (hg_mem : ∀ n : ℕ, ∀ x : X, IsOpen (g n x) ∧ x ∈ g n x)
    (hg_condB : ∀ p : X, ∀ x : ℕ → X, (∀ n : ℕ, p ∈ g n (x n)) →
      ∀ W : Set X, IsOpen W → p ∈ W → ∃ K : ℕ, ∀ n : ℕ, K ≤ n → x n ∈ W)
    (n : ℕ) :
    ∃ Wn : X → Set X,
      (∀ x : X, IsOpen (Wn x) ∧ x ∈ Wn x) ∧
      (∀ x x' : X, x' ∈ Wn x → Wn x' ⊆ Wn x) ∧
      (∀ x : X, Wn x ⊆ {w : X | ∃ y y' : X, y ∈ g n x ∧ y' ∈ g n y ∧ w ∈ g n y'}) := by
  classical
  let U : X → Set X := g n
  let A : ℕ → Set X := fun m => {p : X | ∀ y : X, p ∈ g m y → y ∈ U p}
  -- Step 3: X = ⋃ m, A m
  have hA_cov : ∀ p : X, ∃ m : ℕ, p ∈ A m := by
    intro p
    by_contra hp
    push Not at hp
    have hex : ∀ m : ℕ, ∃ y : X, p ∈ g m y ∧ y ∉ U p := by
      intro m
      have hm : ¬ ∀ y : X, p ∈ g m y → y ∈ U p := hp m
      push Not at hm
      exact hm
    choose y hy_mem hy_not using hex
    obtain ⟨K, hK⟩ := hg_condB p y hy_mem (U p) (hg_mem n p).1 (hg_mem n p).2
    exact hy_not K (hK K le_rfl)
  -- Step 4: F m := closure (A m), H m := ⋃ j < m, F j, and locally finite open refinements
  let F : ℕ → Set X := fun m => closure (A m)
  let H : ℕ → Set X := fun m => ⋃ j ∈ Finset.range m, F j
  have hH_closed : ∀ m : ℕ, IsClosed (H m) := fun m =>
    isClosed_biUnion_finset fun _ _ => isClosed_closure
  have hF_cov : ∀ x : X, ∃ m : ℕ, x ∈ F m := by
    intro x
    obtain ⟨m, hxm⟩ := hA_cov x
    exact ⟨m, subset_closure hxm⟩
  have hex_ref : ∀ m : ℕ,
      ∃ 𝒪m : Set (Set X),
        (∀ O ∈ 𝒪m, IsOpen O) ∧
        ⋃₀ 𝒪m = Set.univ ∧
        (∀ O ∈ 𝒪m, ∃ y : X, O ⊆ g m y ∩ U y) ∧
        (∀ z : X, ∃ Q : Set X, IsOpen Q ∧ z ∈ Q ∧ {O ∈ 𝒪m | (Q ∩ O).Nonempty}.Finite) := by
    intro m
    let 𝒲m : Set (Set X) := {W : Set X | ∃ y : X, W = g m y ∩ U y}
    have h𝒲m_open : ∀ W ∈ 𝒲m, IsOpen W := by
      rintro W ⟨y, rfl⟩
      exact (hg_mem m y).1.inter (hg_mem n y).1
    have h𝒲m_cov : ⋃₀ 𝒲m = Set.univ := by
      ext x
      simp only [Set.mem_sUnion, Set.mem_univ, iff_true]
      exact ⟨g m x ∩ U x, ⟨x, rfl⟩, (hg_mem m x).2, (hg_mem n x).2⟩
    obtain ⟨𝒪m, h1, h2, h3, h4⟩ := L0146.aux_L0025_part_a X hM3 𝒲m h𝒲m_open h𝒲m_cov
    refine ⟨𝒪m, h1, h2, ?_, h4⟩
    intro O hO
    obtain ⟨W, ⟨y, rfl⟩, hOW⟩ := h3 O hO
    exact ⟨y, hOW⟩
  choose 𝒪 h𝒪_open h𝒪_cov h𝒪_ref h𝒪_lf using hex_ref
  -- Step 5: Point-finite open cover 𝒯_all = ⋃ m, 𝒯 m
  let 𝒯 : ℕ → Set (Set X) := fun m =>
    {T : Set X | ∃ O ∈ 𝒪 m, O.Nonempty ∧ (O ∩ (F m \ H m)).Nonempty ∧ T = O \ H m}
  let 𝒯_all : Set (Set X) := ⋃ m : ℕ, 𝒯 m
  have h𝒯_open : ∀ T ∈ 𝒯_all, IsOpen T := by
    intro T hT
    rcases Set.mem_iUnion.mp hT with ⟨m, O, hO, _, _, rfl⟩
    exact (h𝒪_open m O hO).sdiff (hH_closed m)
  have h𝒯_cov_min : ∀ x : X,
      let mx := Nat.find (hF_cov x)
      ∃ O ∈ 𝒪 mx, O \ H mx ∈ 𝒯_all ∧ x ∈ O \ H mx := by
    intro x
    let mx := Nat.find (hF_cov x)
    have hxF : x ∈ F mx := Nat.find_spec (hF_cov x)
    have hx_nH : x ∉ H mx := by
      intro hxH
      rcases Set.mem_iUnion₂.mp hxH with ⟨j, hj, hxj⟩
      exact Nat.find_min (hF_cov x) (Finset.mem_range.mp hj) hxj
    have hx_u : x ∈ ⋃₀ 𝒪 mx := by rw [h𝒪_cov mx]; trivial
    rcases Set.mem_sUnion.mp hx_u with ⟨O, hO, hxO⟩
    have hT_mem : O \ H mx ∈ 𝒯 mx :=
      ⟨O, hO, ⟨x, hxO⟩, ⟨x, hxO, hxF, hx_nH⟩, rfl⟩
    exact ⟨O, hO, Set.mem_iUnion.mpr ⟨mx, hT_mem⟩, hxO, hx_nH⟩
  have h𝒯_fin : ∀ x : X, {T ∈ 𝒯_all | x ∈ T}.Finite := by
    intro x
    let mx := Nat.find (hF_cov x)
    have hxF : x ∈ F mx := Nat.find_spec (hF_cov x)
    have hsub : {T ∈ 𝒯_all | x ∈ T} ⊆
        ⋃ m ∈ Finset.range (mx + 1),
          (fun O : Set X => O \ H m) '' {O ∈ 𝒪 m | x ∈ O} := by
      rintro T ⟨hT, hxT⟩
      rcases Set.mem_iUnion.mp hT with ⟨m, O, hO, _, _, rfl⟩
      have hm_le : m ≤ mx := by
        by_contra hgt
        push Not at hgt
        have hxH : x ∈ H m :=
          Set.mem_iUnion₂.mpr ⟨mx, Finset.mem_range.mpr hgt, hxF⟩
        exact hxT.2 hxH
      refine Set.mem_iUnion₂.mpr ⟨m, Finset.mem_range.mpr (Nat.lt_succ_of_le hm_le), ?_⟩
      exact ⟨O, ⟨hO, hxT.1⟩, rfl⟩
    refine Set.Finite.subset ?_ hsub
    refine (Finset.finite_toSet (Finset.range (mx + 1))).biUnion fun m _ => ?_
    obtain ⟨Q, _, hxQ, hQ_fin⟩ := h𝒪_lf m x
    have hOx_fin : {O ∈ 𝒪 m | x ∈ O}.Finite :=
      hQ_fin.subset fun O hO => ⟨hO.1, x, hxQ, hO.2⟩
    exact hOx_fin.image _
  -- Step 6: Wn x := ⋂ {T ∈ 𝒯_all | x ∈ T}
  let Wn : X → Set X := fun x => ⋂ T ∈ {T ∈ 𝒯_all | x ∈ T}, T
  refine ⟨Wn, ?_, ?_, ?_⟩
  · intro x
    refine ⟨?_, ?_⟩
    · exact (h𝒯_fin x).isOpen_biInter fun T hT => h𝒯_open T hT.1
    · exact Set.mem_biInter fun T hT => hT.2
  · intro x x' hx'
    refine Set.biInter_subset_biInter_left fun T hT => ⟨hT.1, ?_⟩
    exact Set.mem_iInter₂.mp hx' T hT
  · intro x w hw
    let mx := Nat.find (hF_cov x)
    have hxF : x ∈ F mx := Nat.find_spec (hF_cov x)
    obtain ⟨O, hO, hT_mem, hxT⟩ := h𝒯_cov_min x
    have hw_OH : w ∈ O \ H mx := Set.mem_iInter₂.mp hw (O \ H mx) ⟨hT_mem, hxT⟩
    have hwO : w ∈ O := hw_OH.1
    obtain ⟨yO, hyO_sub⟩ := h𝒪_ref mx O hO
    have hOU_open : IsOpen (O ∩ U x) := (h𝒪_open mx O hO).inter (hg_mem n x).1
    have hx_OU : x ∈ O ∩ U x := ⟨hxT.1, (hg_mem n x).2⟩
    obtain ⟨p, ⟨hpO, hpU⟩, hpA⟩ := mem_closure_iff.mp hxF (O ∩ U x) hOU_open hx_OU
    have hp_gmyO : p ∈ g mx yO := (hyO_sub hpO).1
    have hyO_Up : yO ∈ U p := hpA yO hp_gmyO
    have hw_UyO : w ∈ U yO := (hyO_sub hwO).2
    exact ⟨p, yO, hpU, hyO_Up, hw_UyO⟩

/-- Ledger `L-0146`: Every `M₃` topological space `X : Type` is an `M₂` space,
admits a decreasing transitive open neighborhood assignment sequence
`V : ℕ → X → Set X` satisfying `[L-0129]`(1)(i)(ii), and admits a
`σ`-closure-preserving quasi-base `𝒬` consisting of closed sets. -/
theorem L0146 : L0146.Stmt := by
  intro X _ hM3
  have ⟨hT1, hReg⟩ := L0146.aux_L0002 X hM3
  obtain ⟨G, hG_prop, hG_cp⟩ := L0146.aux_L0007 X hM3
  let g : ℕ → X → Set X := fun n x => G {x} n
  obtain ⟨hg_mem, hg_anti, hg_condB⟩ := L0146.aux_g_condB X hT1 G hG_prop hG_cp
  -- Step 2: Strong cobase property of the 3-fold composition g3
  let g3 : ℕ → X → Set X := fun n z =>
    {w : X | ∃ y y' : X, y ∈ g n z ∧ y' ∈ g n y ∧ w ∈ g n y'}
  have hg3_cp : ∀ K : Set X, ∀ p : X, IsClosed K → p ∉ K →
      ∃ N : ℕ, p ∉ closure (⋃ z ∈ K, g3 N z) := by
    intro K p hK hpK
    obtain ⟨n₁, hp1⟩ := hG_cp K hK p hpK
    let H₁ : Set X := closure (⋃ z ∈ K, g n₁ z)
    obtain ⟨n₂, hp2⟩ := hG_cp H₁ isClosed_closure p hp1
    let H₂ : Set X := closure (⋃ y ∈ H₁, g n₂ y)
    obtain ⟨n₃, hp3⟩ := hG_cp H₂ isClosed_closure p hp2
    let H₃ : Set X := closure (⋃ y' ∈ H₂, g n₃ y')
    let N : ℕ := max (max n₁ n₂) n₃
    have hN1 : n₁ ≤ N := le_trans (le_max_left n₁ n₂) (le_max_left _ n₃)
    have hN2 : n₂ ≤ N := le_trans (le_max_right n₁ n₂) (le_max_left _ n₃)
    have hN3 : n₃ ≤ N := le_max_right _ n₃
    refine ⟨N, fun hp_cl => hp3 ?_⟩
    have hsub : (⋃ z ∈ K, g3 N z) ⊆ H₃ := by
      refine Set.iUnion₂_subset fun z hz w hw => ?_
      rcases hw with ⟨y, y', hy, hy', hw'⟩
      have hy_H1 : y ∈ H₁ :=
        subset_closure (Set.mem_biUnion hz (hg_anti z n₁ N hN1 hy))
      have hy'_H2 : y' ∈ H₂ :=
        subset_closure (Set.mem_biUnion hy_H1 (hg_anti y n₂ N hN2 hy'))
      exact subset_closure (Set.mem_biUnion hy'_H2 (hg_anti y' n₃ N hN3 hw'))
    exact isClosed_closure.closure_subset_iff.mpr hsub hp_cl
  -- Steps 3–6: For each n, obtain transitive open neighborhood assignment W n ⊆ g3 n
  choose W hW_mem hW_trans hW_sub using
    fun n : ℕ => L0146.aux_exists_W X hM3 g hg_mem hg_condB n
  -- Step 7: V n z := ⋂ j ≤ n, W j z
  let V : ℕ → X → Set X := fun n z => ⋂ j ∈ Finset.range (n + 1), W j z
  have hV_open : ∀ n : ℕ, ∀ x : X, IsOpen (V n x) ∧ x ∈ V n x := by
    intro n x
    refine ⟨isOpen_biInter_finset fun j _ => (hW_mem j x).1, ?_⟩
    exact Set.mem_iInter₂.mpr fun j _ => (hW_mem j x).2
  have hV_trans : ∀ n : ℕ, ∀ z z' : X,
      V (n + 1) z ⊆ V n z ∧ (z' ∈ V n z → V n z' ⊆ V n z) := by
    intro n z z'
    refine ⟨Set.biInter_subset_biInter_left (Finset.range_mono (Nat.le_succ (n + 1))), ?_⟩
    intro hz' w hw
    refine Set.mem_iInter₂.mpr fun j hj => ?_
    have hz'_j : z' ∈ W j z := Set.mem_iInter₂.mp hz' j hj
    have hw_j : w ∈ W j z' := Set.mem_iInter₂.mp hw j hj
    exact hW_trans j z z' hz'_j hw_j
  have hV_cp : ∀ K : Set X, ∀ p : X, IsClosed K → p ∉ K →
      ∃ n : ℕ, p ∉ closure (⋃ z ∈ K, V n z) := by
    intro K p hK hpK
    obtain ⟨N, hpN⟩ := hg3_cp K p hK hpK
    refine ⟨N, fun hp_cl => hpN ?_⟩
    have hsub : (⋃ z ∈ K, V N z) ⊆ ⋃ z ∈ K, g3 N z := by
      refine Set.iUnion₂_mono fun z _ => ?_
      have hVN_sub : V N z ⊆ W N z :=
        Set.biInter_subset_of_mem (Finset.mem_range.mpr (Nat.lt_succ_self N))
      exact hVN_sub.trans (hW_sub N z)
    exact closure_mono hsub hp_cl
  -- Step 8 (L-0129(1)(⇐)): Construct closed σ-CP quasi-base 𝒬 from V
  let 𝒬seq : ℕ → Set (Set X) := fun n =>
    {Q : Set X | ∃ K : Set X, IsClosed K ∧ Q = (⋃ z ∈ K, V n z)ᶜ}
  let 𝒬 : Set (Set X) := ⋃ n : ℕ, 𝒬seq n
  have h𝒬_closed : ∀ Q ∈ 𝒬, IsClosed Q := by
    intro Q hQ
    rcases Set.mem_iUnion.mp hQ with ⟨n, K, _, rfl⟩
    exact (isOpen_biUnion fun z _ => (hV_open n z).1).isClosed_compl
  have h𝒬_cp : ∀ n : ℕ, IsClosurePreserving (𝒬seq n) := by
    intro n 𝒬' h𝒬'
    apply Set.Subset.antisymm
    · intro x hx
      by_contra hxn
      have hdisj : ∀ Q ∈ 𝒬', ∀ y ∈ V n x, y ∉ Q := by
        intro Q hQ y hyV hyQ
        have hx_nQ : x ∉ Q := fun hxQ =>
          hxn (Set.mem_iUnion₂.mpr ⟨Q, hQ, subset_closure hxQ⟩)
        rcases h𝒬' hQ with ⟨K, _, rfl⟩
        simp only [Set.mem_compl_iff, not_not, Set.mem_iUnion] at hx_nQ
        rcases hx_nQ with ⟨z, hzK, hxz⟩
        have hy_z : y ∈ V n z := (hV_trans n z x).2 hxz hyV
        exact hyQ (Set.mem_iUnion₂.mpr ⟨z, hzK, hy_z⟩)
      obtain ⟨y, hyV, hyU⟩ := mem_closure_iff.mp hx (V n x) (hV_open n x).1 (hV_open n x).2
      rcases Set.mem_sUnion.mp hyU with ⟨Q, hQ, hyQ⟩
      exact hdisj Q hQ y hyV hyQ
    · refine Set.iUnion₂_subset fun Q hQ => closure_mono (Set.subset_sUnion_of_mem hQ)
  have h𝒬_sig : IsSigmaClosurePreserving 𝒬 := ⟨𝒬seq, rfl, h𝒬_cp⟩
  have h𝒬_semi : Aux.L0107.IsSemiBase 𝒬 := by
    intro p U hU hpU
    let K : Set X := Uᶜ
    have hK : IsClosed K := hU.isClosed_compl
    have hpK : p ∉ K := by simp [K, hpU]
    obtain ⟨n, hpn⟩ := hV_cp K p hK hpK
    let Q : Set X := (⋃ z ∈ K, V n z)ᶜ
    have hQ_mem : Q ∈ 𝒬 := Set.mem_iUnion.mpr ⟨n, K, hK, rfl⟩
    have hQ_sub : Q ⊆ U := by
      intro y hyQ
      by_contra hyU
      exact hyQ (Set.mem_iUnion₂.mpr ⟨y, hyU, (hV_open n y).2⟩)
    have hp_int : p ∈ interior Q := by
      have hsub : (closure (⋃ z ∈ K, V n z))ᶜ ⊆ Q :=
        Set.compl_subset_compl.mpr subset_closure
      exact interior_maximal hsub isClosed_closure.isOpen_compl hpn
    exact ⟨Q, hQ_mem, hp_int, hQ_sub⟩
  exact ⟨⟨hT1, hReg, 𝒬, h𝒬_semi, h𝒬_sig⟩,
    ⟨V, hV_open, hV_trans, hV_cp⟩,
    ⟨𝒬, h𝒬_semi, h𝒬_sig, h𝒬_closed⟩⟩

end Proj
