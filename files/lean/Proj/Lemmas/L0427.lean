import Proj.Statements.L0427
import Proj.Statements.L0023
import Mathlib.Data.Nat.Pairing
import Mathlib.SetTheory.Cardinal.Order

/-!
# Proof of Lemma `L-0427`

Ledger dependencies are inlined as `private` helper lemmas so that no other
`Proj.Lemmas.*` module is imported:
`L-0002`, `L-0005` (with `L-0004`), `L-0025`, `L-0026` (part (a)), `L-0035`
(with `L-0003`, `L-0007`, `L-0023`). From `L-0188` only the definition of `C_CP` is used.
-/

namespace Proj

/-! ### Inlined helper from `L-0002` (`M₃ → T₃`) -/

private theorem L0427.aux_M3_to_T3 (X : Type) [TopologicalSpace X] (hM3 : IsM3 X) :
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

/-! ### Inlined helpers from `L-0025` (locally finite open expansion for `M₃` spaces) -/

private theorem L0427.aux_strat (X : Type) [TopologicalSpace X] (hM3 : IsM3 X) :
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

private theorem L0427.aux_monotone_normal (X : Type) [TopologicalSpace X]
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

private structure L0427.WellOrdPart (ι : Type*) where
  rel : Set (ι × ι)
  dom_mem : ∀ x y, (x, y) ∈ rel → (x, x) ∈ rel ∧ (y, y) ∈ rel
  antisymm : ∀ x y, (x, y) ∈ rel → (y, x) ∈ rel → x = y
  trans : ∀ x y z, (x, y) ∈ rel → (y, z) ∈ rel → (x, z) ∈ rel
  has_min : ∀ S : Set ι, S.Nonempty → (∀ x ∈ S, (x, x) ∈ rel) →
    ∃ m ∈ S, ∀ x ∈ S, (m, x) ∈ rel

private instance L0427.WellOrdPart.instPartialOrder (ι : Type*) :
    PartialOrder (L0427.WellOrdPart ι) where
  le A B := A.rel ⊆ B.rel ∧ ∀ x y, (x, y) ∈ B.rel → (y, y) ∈ A.rel → (x, y) ∈ A.rel
  le_refl A := ⟨Set.Subset.rfl, fun _ _ h _ => h⟩
  le_trans A B C hAB hBC :=
    ⟨hAB.1.trans hBC.1, fun x y hxy hyA => hAB.2 x y (hBC.2 x y hxy (hAB.1 hyA)) hyA⟩
  le_antisymm A B hAB hBA := by
    cases A; cases B
    simp only [L0427.WellOrdPart.mk.injEq]
    exact Set.Subset.antisymm hAB.1 hBA.1

private theorem L0427.aux_exists_wellOrder (ι : Type*) :
    ∃ r : ι → ι → Prop, WellFounded r ∧ ∀ a b : ι, r a b ∨ a = b ∨ r b a := by
  classical
  have htotal : ∀ (A : L0427.WellOrdPart ι) (x y : ι),
      (x, x) ∈ A.rel → (y, y) ∈ A.rel → (x, y) ∈ A.rel ∨ (y, x) ∈ A.rel := by
    intro A x y hx hy
    have hne : ({x, y} : Set ι).Nonempty := ⟨x, by simp⟩
    have hsub : ∀ z ∈ ({x, y} : Set ι), (z, z) ∈ A.rel := by
      rintro z (rfl | rfl) <;> assumption
    obtain ⟨m, hm_mem, hm_min⟩ := A.has_min {x, y} hne hsub
    rcases hm_mem with rfl | rfl
    · exact Or.inl (hm_min y (by simp))
    · exact Or.inr (hm_min x (by simp))
  have hchain : ∀ c : Set (L0427.WellOrdPart ι), IsChain (· ≤ ·) c → BddAbove c := by
    intro c hc
    let U : Set (ι × ι) := ⋃ A ∈ c, A.rel
    let Upart : L0427.WellOrdPart ι :=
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
    let M' : L0427.WellOrdPart ι :=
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

private theorem L0427.aux_paracompact (X : Type) [TopologicalSpace X] (hM3 : IsM3 X)
    (𝒲 : Set (Set X)) (h𝒲_open : ∀ W ∈ 𝒲, IsOpen W) (h𝒲_cov : ⋃₀ 𝒲 = Set.univ) :
    ∃ 𝒪 : Set (Set X),
      (∀ O ∈ 𝒪, IsOpen O) ∧
      ⋃₀ 𝒪 = Set.univ ∧
      (∀ O ∈ 𝒪, ∃ W ∈ 𝒲, O ⊆ W) ∧
      (∀ z : X, ∃ Q : Set X, IsOpen Q ∧ z ∈ Q ∧ {O ∈ 𝒪 | (Q ∩ O).Nonempty}.Finite) := by
  classical
  obtain ⟨S', hS_props, hS_mono_set, hS_mono_nat⟩ := L0427.aux_strat X hM3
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
    L0427.aux_monotone_normal X S' hS_props hS_mono_set hS_mono_nat
  let ι := {W : Set X // W ∈ 𝒲}
  obtain ⟨r, hwf, htrich⟩ := L0427.aux_exists_wellOrder ι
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

private theorem L0427.aux_lf_open_expansion (X : Type) [TopologicalSpace X] (hM3 : IsM3 X)
    (A : Type) (D : A → Set X)
    (hD_lf : ∀ z : X, ∃ P : Set X, IsOpen P ∧ z ∈ P ∧ {α : A | (P ∩ D α).Nonempty}.Finite) :
    ∃ W : A → Set X,
      (∀ α : A, IsOpen (W α)) ∧
      (∀ α : A, D α ⊆ W α) ∧
      (∀ z : X, ∃ Q : Set X, IsOpen Q ∧ z ∈ Q ∧ {α : A | (Q ∩ W α).Nonempty}.Finite) := by
  classical
  choose P hP_open hP_mem hP_fin using hD_lf
  let 𝒲 : Set (Set X) := Set.range P
  have h𝒲_open : ∀ W ∈ 𝒲, IsOpen W := by
    rintro W ⟨z, rfl⟩
    exact hP_open z
  have h𝒲_cov : ⋃₀ 𝒲 = Set.univ := by
    ext z
    simp only [Set.mem_sUnion, Set.mem_univ, iff_true]
    exact ⟨P z, ⟨z, rfl⟩, hP_mem z⟩
  obtain ⟨𝒪, h𝒪_open, h𝒪_cov, h𝒪_ref, h𝒪_lf⟩ := L0427.aux_paracompact X hM3 𝒲 h𝒲_open h𝒲_cov
  have hO_fin : ∀ O ∈ 𝒪, {α : A | (O ∩ D α).Nonempty}.Finite := by
    intro O hO
    obtain ⟨W, ⟨z, rfl⟩, hOW⟩ := h𝒪_ref O hO
    refine (hP_fin z).subset fun α hα => ?_
    rcases hα with ⟨x, hxO, hxD⟩
    exact ⟨x, hOW hxO, hxD⟩
  let W : A → Set X := fun α => ⋃ O ∈ {O ∈ 𝒪 | (O ∩ D α).Nonempty}, O
  refine ⟨W, ?_, ?_, ?_⟩
  · intro α
    exact isOpen_biUnion fun O hO => h𝒪_open O hO.1
  · intro α x hxD
    have hx : x ∈ ⋃₀ 𝒪 := by rw [h𝒪_cov]; trivial
    rcases Set.mem_sUnion.mp hx with ⟨O, hO, hxO⟩
    exact Set.mem_iUnion₂.mpr ⟨O, ⟨hO, ⟨x, hxO, hxD⟩⟩, hxO⟩
  · intro z
    obtain ⟨Q, hQ_open, hzQ, hQ_fin⟩ := h𝒪_lf z
    refine ⟨Q, hQ_open, hzQ, ?_⟩
    have hsub : {α : A | (Q ∩ W α).Nonempty} ⊆
        ⋃ O ∈ {O ∈ 𝒪 | (Q ∩ O).Nonempty}, {α : A | (O ∩ D α).Nonempty} := by
      rintro α ⟨x, hxQ, hxW⟩
      rcases Set.mem_iUnion₂.mp hxW with ⟨O, ⟨hO, hOD⟩, hxO⟩
      exact Set.mem_iUnion₂.mpr ⟨O, ⟨hO, ⟨x, hxQ, hxO⟩⟩, hOD⟩
    refine Set.Finite.subset ?_ hsub
    exact hQ_fin.biUnion fun O hO => hO_fin O hO.1

/-! ### Inlined helper from `L-0026` (locally finite gluing of CP families) -/

private theorem L0427.aux_cp_locally_finite_gluing
    (X : Type) [TopologicalSpace X] (ι : Type) (W : ι → Set X) (𝒞 : ι → Set (Set X))
    (hLF : ∀ z : X, ∃ Q : Set X, IsOpen Q ∧ z ∈ Q ∧ {i | (Q ∩ W i).Nonempty}.Finite)
    (hCP : ∀ i, IsClosurePreserving (𝒞 i))
    (hsub : ∀ i, ∀ C ∈ 𝒞 i, C ⊆ W i) :
    IsClosurePreserving (⋃ i, 𝒞 i) := by
  intro 𝒜 h𝒜
  apply Set.Subset.antisymm
  · intro z hz
    rcases hLF z with ⟨Q, hQopen, hzQ, hfin⟩
    let Jfin : Finset ι := hfin.toFinset
    have hzloc : z ∈ ⋃ i ∈ Jfin, closure (⋃₀ (𝒜 ∩ 𝒞 i)) := by
      by_contra hnot
      let K : Set X := ⋃ i ∈ Jfin, closure (⋃₀ (𝒜 ∩ 𝒞 i))
      have hKclosed : IsClosed K :=
        isClosed_biUnion_finset fun _ _ => isClosed_closure
      have hUopen : IsOpen (Q \ K) := hQopen.sdiff hKclosed
      have hne : ((Q \ K) ∩ ⋃₀ 𝒜).Nonempty :=
        (mem_closure_iff.mp hz) (Q \ K) hUopen ⟨hzQ, hnot⟩
      rcases hne with ⟨x, ⟨hxQ, hxnK⟩, C, hC𝒜, hxC⟩
      rcases Set.mem_iUnion.mp (h𝒜 hC𝒜) with ⟨i, hCi⟩
      have hiJ : i ∈ Jfin := by
        rw [Set.Finite.mem_toFinset]
        exact ⟨x, hxQ, hsub i C hCi hxC⟩
      have hxK : x ∈ K :=
        Set.mem_biUnion hiJ (subset_closure ⟨C, ⟨hC𝒜, hCi⟩, hxC⟩)
      exact hxnK hxK
    simp only [Set.mem_iUnion, exists_prop] at hzloc
    rcases hzloc with ⟨i, _, hzi⟩
    rw [hCP i (𝒜 ∩ 𝒞 i) Set.inter_subset_right] at hzi
    simp only [Set.mem_iUnion, exists_prop] at hzi
    rcases hzi with ⟨C, ⟨hC𝒜, _⟩, hzC⟩
    exact Set.mem_biUnion hC𝒜 hzC
  · exact Set.iUnion₂_subset fun C hC => closure_mono (Set.subset_sUnion_of_mem hC)

/-! ### Inlined proof of `L-0004` -/

private theorem L0427.aux_L0004 :
  ∀ (X : Type) [TopologicalSpace X] (Y : Set X),
    (∀ A : Set X, A ⊆ Y →
      Subtype.val '' closure ((Subtype.val ⁻¹' A) : Set Y) = closure A ∩ Y) ∧
    (let Wtilde : Set X → Set X := fun W => (closure (Y \ W))ᶜ
     (∀ W : Set X, W ⊆ Y → IsOpen (Wtilde W)) ∧
     (∀ W₁ W₂ : Set X, W₁ ⊆ W₂ → W₂ ⊆ Y → Wtilde W₁ ⊆ Wtilde W₂) ∧
     (∀ W : Set X, W ⊆ Y → IsOpen ((Subtype.val ⁻¹' W) : Set Y) → Wtilde W ∩ Y = W)) := by
  intro X _ Y
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro A hAY
    ext x
    constructor
    · rintro ⟨⟨y, hyY⟩, hy, rfl⟩
      refine ⟨?_, hyY⟩
      have hcl : closure ((Subtype.val ⁻¹' A) : Set Y) ⊆ Subtype.val ⁻¹' closure A :=
        closure_minimal (fun z hz => subset_closure hz)
          (isClosed_closure.preimage continuous_subtypeVal)
      exact hcl hy
    · rintro ⟨hxA, hxY⟩
      refine ⟨⟨x, hxY⟩, ?_, rfl⟩
      have hopen : IsOpen ((closure ((Subtype.val ⁻¹' A) : Set Y))ᶜ) :=
        isClosed_closure.isOpen_compl
      rw [isOpen_induced_iff] at hopen
      rcases hopen with ⟨U, hUopen, hUeq⟩
      have hsub : A ⊆ Uᶜ := by
        intro a ha haU
        have ha' : (⟨a, hAY ha⟩ : Y) ∈ Subtype.val ⁻¹' U := haU
        rw [hUeq] at ha'
        exact ha' (subset_closure ha)
      have hcl : closure A ⊆ Uᶜ := closure_minimal hsub hUopen.isClosed_compl
      have hxnU : (⟨x, hxY⟩ : Y) ∉ Subtype.val ⁻¹' U := hcl hxA
      rw [hUeq] at hxnU
      simpa using hxnU
  · intro W _
    exact isClosed_closure.isOpen_compl
  · intro W₁ W₂ h12 _
    exact Set.compl_subset_compl.mpr (closure_mono (Set.sdiff_subset_sdiff_right h12))
  · intro W hWY hWopen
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

/-! ### Inlined proof of `L-0007` -/

private theorem L0427.aux_L0007 :
  ∀ (X : Type) [TopologicalSpace X], IsM3 X →
    ∃ G : Set X → ℕ → Set X,
      (∀ F : Set X, IsClosed F → ∀ n : ℕ,
        IsOpen (G F n) ∧ F ⊆ G F (n + 1) ∧ G F (n + 1) ⊆ G F n) ∧
      (∀ F₁ F₂ : Set X, IsClosed F₁ → IsClosed F₂ → F₁ ⊆ F₂ →
        ∀ n : ℕ, G F₁ n ⊆ G F₂ n) ∧
      (∀ F : Set X, IsClosed F →
        F = (⋂ n : ℕ, G F n) ∧
        F = (⋂ n : ℕ, closure (G F n))) ∧
      (∀ F : Set X, IsClosed F → ∀ x : X, x ∉ F →
        ∃ n : ℕ, x ∉ closure (⋃ y ∈ F, G {y} n)) := by
  intro X _ hM3
  have hT1 : T1Space X := hM3.1
  rcases L0427.aux_strat X hM3 with ⟨S', hS'_prop, hS'_mono, hS'_inc⟩
  let G : Set X → ℕ → Set X := fun F n => (closure (S' Fᶜ n))ᶜ
  refine ⟨G, ?_, ?_, ?_, ?_⟩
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

/-! ### Inlined proof of `L-0023` -/

private theorem L0427.aux_L0023 :
  ∀ (X : Type) [TopologicalSpace X], IsM3 X →
    ∀ 𝒲 : Set (Set X), (∀ W ∈ 𝒲, IsOpen W) → ⋃₀ 𝒲 = Set.univ →
      ∃ ℱseq : ℕ → Set (Set X),
        (∀ n : ℕ, Aux.L0023.IsDiscreteClosedFamily (ℱseq n)) ∧
        (⋃ n : ℕ, ⋃₀ ℱseq n) = Set.univ ∧
        (∀ n : ℕ, ∀ F ∈ ℱseq n, ∃ W ∈ 𝒲, F ⊆ W) := by
  intro X _ hM3 𝒲 hW_open hW_cover
  obtain ⟨S', hS_props, hS_mono, _⟩ := L0427.aux_strat X hM3
  have hwf : WellFounded (WellOrderingRel : Set X → Set X → Prop) :=
    (inferInstance : IsWellOrder (Set X) WellOrderingRel).wf
  have htrich : ∀ a b : Set X, WellOrderingRel a b ∨ a = b ∨ WellOrderingRel b a := by
    intro a b
    by_cases h1 : WellOrderingRel a b
    · exact Or.inl h1
    · by_cases h2 : WellOrderingRel b a
      · exact Or.inr (Or.inr h2)
      · exact Or.inr (Or.inl
          ((inferInstance : IsWellOrder (Set X) WellOrderingRel).trichotomous a b h1 h2))
  let F : Set X → ℕ → Set X :=
    fun W n => closure (S' W n) \ (⋃ (V ∈ 𝒲) (_ : WellOrderingRel V W), V)
  let ℱseq : ℕ → Set (Set X) := fun n => {A | ∃ W ∈ 𝒲, A = F W n}
  refine ⟨ℱseq, ?_, ?_, ?_⟩
  · intro n
    refine ⟨?_, ?_⟩
    · rintro A ⟨W, _, rfl⟩
      refine isClosed_closure.sdiff ?_
      refine isOpen_biUnion fun V hV => ?_
      exact isOpen_iUnion fun _ => hW_open V hV
    · intro z
      have h_ne : {W ∈ 𝒲 | z ∈ W}.Nonempty := by
        have hz : z ∈ ⋃₀ 𝒲 := hW_cover ▸ Set.mem_univ z
        rcases hz with ⟨W, hW, hzW⟩
        exact ⟨W, hW, hzW⟩
      let W₀ := hwf.min {W ∈ 𝒲 | z ∈ W} h_ne
      have hW₀_mem : W₀ ∈ {W ∈ 𝒲 | z ∈ W} := hwf.min_mem {W ∈ 𝒲 | z ∈ W} h_ne
      have hW₀ : W₀ ∈ 𝒲 := hW₀_mem.1
      have hzW₀ : z ∈ W₀ := hW₀_mem.2
      let C : Set X := closure (⋃ (V ∈ 𝒲) (_ : WellOrderingRel V W₀), S' V n)
      let O : Set X := W₀ \ C
      refine ⟨O, (hW_open W₀ hW₀).sdiff isClosed_closure, ⟨hzW₀, ?_⟩, ?_⟩
      · let U_lt : Set X := ⋃ (V ∈ 𝒲) (_ : WellOrderingRel V W₀), V
        have hU_lt_open : IsOpen U_lt :=
          isOpen_biUnion fun V hV => isOpen_iUnion fun _ => hW_open V hV
        have h_sub_S : (⋃ (V ∈ 𝒲) (_ : WellOrderingRel V W₀), S' V n) ⊆ S' U_lt n := by
          refine Set.iUnion₂_subset fun V hV => Set.iUnion_subset fun hVW => ?_
          refine hS_mono V U_lt (hW_open V hV) hU_lt_open ?_ n
          intro x hx
          exact Set.mem_iUnion.mpr ⟨V, Set.mem_iUnion.mpr ⟨hV, Set.mem_iUnion.mpr ⟨hVW, hx⟩⟩⟩
        have hC_sub : C ⊆ U_lt := by
          have h_cl : closure (S' U_lt n) ⊆ U_lt := by
            have h_eq := (hS_props U_lt hU_lt_open).2.2
            conv_rhs => rw [h_eq]
            exact Set.subset_iUnion (fun m => closure (S' U_lt m)) n
          exact (closure_mono h_sub_S).trans h_cl
        intro hzC
        have hzU : z ∈ U_lt := hC_sub hzC
        simp only [U_lt, Set.mem_iUnion, exists_prop] at hzU
        rcases hzU with ⟨V, hV, hVW₀, hzV⟩
        exact hwf.not_lt_min {W ∈ 𝒲 | z ∈ W} ⟨hV, hzV⟩ hVW₀
      · intro A hA B hB
        rcases hA with ⟨⟨W₁, hW₁, rfl⟩, hOA⟩
        rcases hB with ⟨⟨W₂, hW₂, rfl⟩, hOB⟩
        have h_eq_W₀ : ∀ W ∈ 𝒲, (O ∩ F W n).Nonempty → W = W₀ := by
          intro W hW ⟨y, hyO, hyF⟩
          rcases htrich W W₀ with h_lt | rfl | h_gt
          · exfalso
            have h_sub : S' W n ⊆ ⋃ (V ∈ 𝒲) (_ : WellOrderingRel V W₀), S' V n :=
              (Set.subset_iUnion (fun (_ : WellOrderingRel W W₀) => S' W n) h_lt).trans
                (Set.subset_biUnion_of_mem
                  (u := fun V => ⋃ (_ : WellOrderingRel V W₀), S' V n) hW)
            have hF_sub_C : F W n ⊆ C :=
              Set.sdiff_subset.trans (closure_mono h_sub)
            exact hyO.2 (hF_sub_C hyF)
          · rfl
          · exfalso
            have hy_not : y ∉ ⋃ (V ∈ 𝒲) (_ : WellOrderingRel V W), V := hyF.2
            apply hy_not
            simp only [Set.mem_iUnion, exists_prop]
            exact ⟨W₀, hW₀, h_gt, hyO.1⟩
        rw [h_eq_W₀ W₁ hW₁ hOA, h_eq_W₀ W₂ hW₂ hOB]
  · refine Set.eq_univ_iff_forall.mpr fun x => ?_
    have h_ne : {W ∈ 𝒲 | x ∈ W}.Nonempty := by
      have hx : x ∈ ⋃₀ 𝒲 := hW_cover ▸ Set.mem_univ x
      rcases hx with ⟨W, hW, hxW⟩
      exact ⟨W, hW, hxW⟩
    let W₀ := hwf.min {W ∈ 𝒲 | x ∈ W} h_ne
    have hW₀_mem : W₀ ∈ {W ∈ 𝒲 | x ∈ W} := hwf.min_mem {W ∈ 𝒲 | x ∈ W} h_ne
    have hW₀ : W₀ ∈ 𝒲 := hW₀_mem.1
    have hxW₀ : x ∈ W₀ := hW₀_mem.2
    have hx_eq : W₀ = ⋃ n : ℕ, S' W₀ n := (hS_props W₀ (hW_open W₀ hW₀)).2.1
    rw [hx_eq, Set.mem_iUnion] at hxW₀
    rcases hxW₀ with ⟨n, hxn⟩
    refine Set.mem_iUnion.mpr
      ⟨n, Set.mem_sUnion.mpr ⟨F W₀ n, ⟨W₀, hW₀, rfl⟩, subset_closure hxn, ?_⟩⟩
    simp only [Set.mem_iUnion, exists_prop]
    rintro ⟨V, hV, hVW₀, hxV⟩
    exact hwf.not_lt_min {W ∈ 𝒲 | x ∈ W} ⟨hV, hxV⟩ hVW₀
  · rintro n A ⟨W, hW, rfl⟩
    refine ⟨W, hW, Set.sdiff_subset.trans ?_⟩
    have h_eq := (hS_props W (hW_open W hW)).2.2
    conv_rhs => rw [h_eq]
    exact Set.subset_iUnion (fun m => closure (S' W m)) n

/-! ### Inlined proof of `L-0035` -/

private theorem L0427.aux_L0035 :
  ∀ (X : Type) [TopologicalSpace X], IsM3 X →
    ∃ 𝒩seq : ℕ → Set (Set X),
      (∀ r : ℕ, Aux.L0023.IsDiscreteClosedFamily (𝒩seq r)) ∧
      (∀ p : X, ∀ U : Set X, IsOpen U → p ∈ U →
        ∃ r : ℕ, ∃ D ∈ 𝒩seq r, p ∈ D ∧ D ⊆ U) := by
  intro X _ hM3
  obtain ⟨hT1, hReg⟩ := L0427.aux_M3_to_T3 X hM3
  have : T1Space X := hT1
  have : RegularSpace X := hReg
  obtain ⟨G, hG1, _, _, hG4⟩ := L0427.aux_L0007 X hM3
  let g : ℕ → X → Set X := fun n x => G {x} n
  have hg_open : ∀ n : ℕ, ∀ x : X, IsOpen (g n x) :=
    fun n x => (hG1 {x} isClosed_singleton n).1
  have hg_mem : ∀ n : ℕ, ∀ x : X, x ∈ g n x := fun n x =>
    (hG1 {x} isClosed_singleton n).2.2 ((hG1 {x} isClosed_singleton n).2.1 rfl)
  have hg_anti : ∀ x : X, ∀ {m n : ℕ}, n ≤ m → g m x ⊆ g n x := by
    intro x m n hnm
    induction hnm with
    | refl => exact Set.Subset.rfl
    | @step k _ ih => exact (hG1 {x} isClosed_singleton k).2.2.trans ih
  have hC : ∀ (p : X) (y x : ℕ → X),
      (∀ n : ℕ, p ∈ g n (y n) ∧ y n ∈ g n (x n)) →
      Filter.Tendsto x Filter.atTop (nhds p) := by
    intro p y x hyx
    rw [tendsto_nhds]
    intro W hW_open hpW
    rw [Filter.mem_atTop_sets]
    let F : Set X := Wᶜ
    have hF_closed : IsClosed F := hW_open.isClosed_compl
    have hpF : p ∉ F := fun h => h hpW
    obtain ⟨N, hN⟩ := hG4 F hF_closed p hpF
    let H : Set X := closure (⋃ z ∈ F, G {z} N)
    have hH_closed : IsClosed H := isClosed_closure
    obtain ⟨M, hM⟩ := hG4 H hH_closed p hN
    refine ⟨max N M, fun n hn => ?_⟩
    by_contra hxnW
    have hxnF : x n ∈ F := hxnW
    have hyn_mem : y n ∈ g N (x n) :=
      hg_anti (x n) (le_trans (le_max_left N M) hn) (hyx n).2
    have hynH : y n ∈ H :=
      subset_closure (Set.mem_biUnion hxnF hyn_mem)
    have hp_mem : p ∈ g M (y n) :=
      hg_anti (y n) (le_trans (le_max_right N M) hn) (hyx n).1
    exact hM (subset_closure (Set.mem_biUnion hynH hp_mem))
  have hB : ∀ (p : X) (x : ℕ → X),
      (∀ n : ℕ, p ∈ g n (x n)) →
      Filter.Tendsto x Filter.atTop (nhds p) := by
    intro p x hpx
    exact hC p x x (fun n => ⟨hpx n, hg_mem n (x n)⟩)
  let 𝒲 : ℕ → Set (Set X) := fun m => Set.range (g m)
  have hL23 : ∀ m : ℕ, ∃ ℱseq : ℕ → Set (Set X),
      (∀ k : ℕ, Aux.L0023.IsDiscreteClosedFamily (ℱseq k)) ∧
      (⋃ k : ℕ, ⋃₀ ℱseq k) = Set.univ ∧
      (∀ k : ℕ, ∀ F ∈ ℱseq k, ∃ W ∈ 𝒲 m, F ⊆ W) := by
    intro m
    refine L0427.aux_L0023 X hM3 (𝒲 m) ?_ ?_
    · rintro W ⟨y, rfl⟩
      exact hg_open m y
    · exact Set.eq_univ_iff_forall.mpr fun x => ⟨g m x, ⟨x, rfl⟩, hg_mem m x⟩
  choose ℱseq hℱ_disc hℱ_cover hℱ_ref using hL23
  have h_rep : ∀ (m k : ℕ) (F : Set X), F ∈ ℱseq m k → ∃ y : X, F ⊆ g m y := by
    intro m k F hF
    obtain ⟨W, ⟨y, rfl⟩, hFW⟩ := hℱ_ref m k F hF
    exact ⟨y, hFW⟩
  let D_of : ∀ (n m k : ℕ) (F : Set X), F ∈ ℱseq m k → Set X :=
    fun n m k F hF => closure (F ∩ {x : X | Classical.choose (h_rep m k F hF) ∈ g n x})
  let 𝒩tilde : ℕ → ℕ → ℕ → Set (Set X) :=
    fun n m k => {D | ∃ (F : Set X) (hF : F ∈ ℱseq m k), D = D_of n m k F hF ∧ D.Nonempty}
  let 𝒩seq : ℕ → Set (Set X) := fun r =>
    let p1 := Nat.unpair r
    let p2 := Nat.unpair p1.1
    𝒩tilde p2.1 p2.2 p1.2
  refine ⟨𝒩seq, ?_, ?_⟩
  · intro r
    dsimp only [𝒩seq]
    set p1 := Nat.unpair r
    set p2 := Nat.unpair p1.1
    refine ⟨?_, ?_⟩
    · rintro D ⟨F, hF, rfl, _⟩
      exact isClosed_closure
    · intro z
      obtain ⟨O, hO_open, hzO, hO_sub⟩ := (hℱ_disc p2.2 p1.2).2 z
      refine ⟨O, hO_open, hzO, ?_⟩
      rintro D₁ ⟨⟨F₁, hF₁, rfl, _⟩, ⟨w₁, hw₁O, hw₁D⟩⟩
        D₂ ⟨⟨F₂, hF₂, rfl, _⟩, ⟨w₂, hw₂O, hw₂D⟩⟩
      have hD₁_sub : D_of p2.1 p2.2 p1.2 F₁ hF₁ ⊆ F₁ :=
        closure_minimal Set.inter_subset_left ((hℱ_disc p2.2 p1.2).1 F₁ hF₁)
      have hD₂_sub : D_of p2.1 p2.2 p1.2 F₂ hF₂ ⊆ F₂ :=
        closure_minimal Set.inter_subset_left ((hℱ_disc p2.2 p1.2).1 F₂ hF₂)
      have hF_eq : F₁ = F₂ :=
        hO_sub ⟨hF₁, ⟨w₁, hw₁O, hD₁_sub hw₁D⟩⟩ ⟨hF₂, ⟨w₂, hw₂O, hD₂_sub hw₂D⟩⟩
      subst hF_eq
      rfl
  · intro p U hU_open hpU
    have hdisj : Disjoint (nhdsSet Uᶜ) (nhds p) :=
      hReg.regular hU_open.isClosed_compl (fun h => h hpU)
    obtain ⟨s, hs, t, ht, hst⟩ := Filter.disjoint_iff.mp hdisj
    obtain ⟨V, hVt, hV_open, hpV⟩ := mem_nhds_iff.mp ht
    have hUc_int : Uᶜ ⊆ interior s := subset_interior_iff_mem_nhdsSet.mpr hs
    have hclV_sub_U : closure V ⊆ U := by
      have hV_sub_compl : V ⊆ (interior s)ᶜ := fun x hxV hxs =>
        Set.disjoint_left.mp hst (interior_subset hxs) (hVt hxV)
      have hclV_sub_compl : closure V ⊆ (interior s)ᶜ :=
        closure_minimal hV_sub_compl isOpen_interior.isClosed_compl
      intro x hxclV
      by_contra hxU
      exact hclV_sub_compl hxclV (hUc_int hxU)
    have h_cover_p : ∀ m : ℕ, ∃ k : ℕ, ∃ F ∈ ℱseq m k, p ∈ F := by
      intro m
      have hp_univ : p ∈ ⋃ k : ℕ, ⋃₀ ℱseq m k := (hℱ_cover m).symm ▸ Set.mem_univ p
      obtain ⟨k, hk⟩ := Set.mem_iUnion.mp hp_univ
      obtain ⟨F, hF, hpF⟩ := Set.mem_sUnion.mp hk
      exact ⟨k, F, hF, hpF⟩
    choose k_seq F_seq hF_mem hpF_seq using h_cover_p
    let y_seq : ℕ → X := fun m => Classical.choose (h_rep m (k_seq m) (F_seq m) (hF_mem m))
    have hpy_seq : ∀ m : ℕ, p ∈ g m (y_seq m) := fun m =>
      Classical.choose_spec (h_rep m (k_seq m) (F_seq m) (hF_mem m)) (hpF_seq m)
    have hy_tendsto : Filter.Tendsto y_seq Filter.atTop (nhds p) := hB p y_seq hpy_seq
    have hm_exists : ∀ n : ℕ, ∃ m : ℕ, n ≤ m ∧ y_seq m ∈ g n p := by
      intro n
      have h_ev : ∀ᶠ m in Filter.atTop, y_seq m ∈ g n p :=
        (tendsto_nhds.mp hy_tendsto) (g n p) (hg_open n p) (hg_mem n p)
      obtain ⟨N, hN⟩ := Filter.eventually_atTop.mp h_ev
      exact ⟨max n N, le_max_left n N, hN (max n N) (le_max_right n N)⟩
    choose m_seq hm_ge hym_mem using hm_exists
    let D_seq : ℕ → Set X :=
      fun n => D_of n (m_seq n) (k_seq (m_seq n)) (F_seq (m_seq n)) (hF_mem (m_seq n))
    have hpD : ∀ n : ℕ, p ∈ D_seq n := fun n =>
      subset_closure ⟨hpF_seq (m_seq n), hym_mem n⟩
    have hD_mem_tilde : ∀ n : ℕ, D_seq n ∈ 𝒩tilde n (m_seq n) (k_seq (m_seq n)) := fun n =>
      ⟨F_seq (m_seq n), hF_mem (m_seq n), rfl, ⟨p, hpD n⟩⟩
    have h_exists_sub : ∃ n : ℕ, D_seq n ⊆ U := by
      by_contra h_all
      push Not at h_all
      have hx_exists : ∀ n : ℕ, ∃ x : X,
          x ∈ F_seq (m_seq n) ∧ y_seq (m_seq n) ∈ g n x ∧ x ∉ V := by
        intro n
        by_contra h_none
        push Not at h_none
        have h_sub_V : F_seq (m_seq n) ∩ {x : X | y_seq (m_seq n) ∈ g n x} ⊆ V :=
          fun x ⟨hx1, hx2⟩ => h_none x hx1 hx2
        exact h_all n ((closure_mono h_sub_V).trans hclV_sub_U)
      choose x_seq hxF hxy hxV using hx_exists
      have hx_tendsto : Filter.Tendsto x_seq Filter.atTop (nhds p) := by
        refine hC p (fun n => y_seq (m_seq n)) x_seq (fun n => ⟨?_, hxy n⟩)
        exact hg_anti (y_seq (m_seq n)) (hm_ge n) (hpy_seq (m_seq n))
      have h_ev : ∀ᶠ n in Filter.atTop, x_seq n ∈ V :=
        (tendsto_nhds.mp hx_tendsto) V hV_open hpV
      obtain ⟨N, hN⟩ := Filter.eventually_atTop.mp h_ev
      exact hxV N (hN N le_rfl)
    obtain ⟨n, hnU⟩ := h_exists_sub
    refine ⟨Nat.pair (Nat.pair n (m_seq n)) (k_seq (m_seq n)), D_seq n, ?_, hpD n, hnU⟩
    dsimp only [𝒩seq]
    rw [Nat.unpair_pair, Nat.unpair_pair]
    exact hD_mem_tilde n

/-! ### Inlined proof of `L-0005` -/

private theorem L0427.aux_L0005 :
  ∀ (X : Type) [TopologicalSpace X] (Y : Set X), IsM3 X → IsM3 Y := by
  intro X _ Y hM3
  rcases hM3 with ⟨hT1, S, hS1, hS2⟩
  rcases L0427.aux_L0004 X Y with ⟨hcl, hWopen_tilde, hWmono_tilde, hWeq_tilde⟩
  let Wtilde : Set X → Set X := fun W => (closure (Y \ W))ᶜ
  refine ⟨inferInstance, ?_⟩
  refine ⟨fun W n => Subtype.val ⁻¹' S (Wtilde (Subtype.val '' W)) n, ?_, ?_⟩
  · intro W hWopen
    have hWt_open : IsOpen (Wtilde (Subtype.val '' W)) :=
      hWopen_tilde (Subtype.val '' W) (Subtype.coe_image_subset Y W)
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
      have hcl_sub : closure ((Subtype.val ⁻¹' S_Wn) : Set Y) ⊆
          Subtype.val ⁻¹' closure S_Wn := by
        have hsub : Subtype.val '' ((Subtype.val ⁻¹' S_Wn) : Set Y) ⊆ Y :=
          Subtype.coe_image_subset Y _
        have hcl_eq := hcl _ hsub
        intro z hz
        have hz' : z.val ∈ (Subtype.val : Y → X) '' closure (Subtype.val ⁻¹'
            ((Subtype.val : Y → X) '' ((Subtype.val ⁻¹' S_Wn) : Set Y))) := by
          rw [Subtype.val_injective.preimage_image]
          exact ⟨z, hz, rfl⟩
        rw [hcl_eq] at hz'
        exact closure_mono (Set.image_preimage_subset _ _) hz'.1
      have hy_cl : y.val ∈ closure S_Wn := hcl_sub hyn
      have hy_Wt : y.val ∈ Wtilde (Subtype.val '' W) := by
        rw [hScl_union, Set.mem_iUnion]
        exact ⟨n, hy_cl⟩
      rw [← hpre_eq]
      exact hy_Wt
  · intro W₁ W₂ _ _ h12 n
    have hWt_1 : IsOpen (Wtilde (Subtype.val '' W₁)) :=
      hWopen_tilde _ (Subtype.coe_image_subset Y W₁)
    have hWt_2 : IsOpen (Wtilde (Subtype.val '' W₂)) :=
      hWopen_tilde _ (Subtype.coe_image_subset Y W₂)
    have hWt_sub : Wtilde (Subtype.val '' W₁) ⊆ Wtilde (Subtype.val '' W₂) :=
      hWmono_tilde _ _ (Set.image_mono h12) (Subtype.coe_image_subset Y W₂)
    exact Set.preimage_mono (hS2 _ _ hWt_1 hWt_2 hWt_sub n)

/-! ### Main argument for `L-0427` -/

open Aux.L0188 Aux.L0427

private theorem L0427.aux_typeW (X : Type) [TopologicalSpace X] (hM3 : IsM3 X)
    (ℬ : X → Set (Set X)) (hℬ : IsOpenMagneticBaseW ℬ) :
    (∀ x : X, IsCPOpenNbhdBase x (ℬ x)) ∧ CCP X = Set.univ ∧ IsM1 X := by
  obtain ⟨⟨hB1, hB2⟩, hW⟩ := hℬ
  obtain ⟨hT1, hReg⟩ := L0427.aux_M3_to_T3 X hM3
  have := hT1
  have := hReg
  -- small neighbourhoods with closure inside a given open set
  have hsmall : ∀ (p : X) (O : Set X), IsOpen O → p ∈ O →
      ∃ B ∈ ℬ p, p ∈ B ∧ closure B ⊆ O := by
    intro p O hO hpO
    obtain ⟨K, ⟨hK, hKc⟩, hKO⟩ := (closed_nhds_basis p).mem_iff.mp (hO.mem_nhds hpO)
    obtain ⟨B, hB, hpB, hBK⟩ :=
      hB2 p (interior K) isOpen_interior (mem_interior_iff_mem_nhds.mpr hK)
    exact ⟨B, hB, hpB, (closure_minimal (hBK.trans interior_subset) hKc).trans hKO⟩
  -- each `ℬ x` is a CP open neighbourhood base
  have hbase : ∀ x : X, IsCPOpenNbhdBase x (ℬ x) := by
    intro x
    refine ⟨fun B hB => (hB1 x B hB).2, ?_, fun B hB => (hB1 x B hB).1, ?_⟩
    · intro 𝒮 h𝒮
      apply Set.Subset.antisymm
      · intro p hp
        rcases Set.eq_empty_or_nonempty 𝒮 with rfl | ⟨B₀, hB₀⟩
        · simp at hp
        by_cases hpx : p = x
        · subst hpx
          exact Set.mem_biUnion hB₀ (subset_closure (hB1 p B₀ (h𝒮 hB₀)).1)
        · obtain ⟨Bp, hBp, hpBp, hcl⟩ := hsmall p {x}ᶜ isOpen_compl_singleton hpx
          obtain ⟨y, hyBp, B, hB, hyB⟩ :=
            mem_closure_iff.mp hp Bp (hB1 p Bp hBp).2 hpBp
          rcases hW p x Bp hBp B (h𝒮 hB) ⟨y, hyBp, hyB⟩ with h | h
          · exact Set.mem_biUnion hB h
          · exact absurd rfl (hcl h)
      · exact Set.iUnion₂_subset fun B hB => closure_mono (Set.subset_sUnion_of_mem hB)
    · intro O hO hxO
      obtain ⟨B, hB, _, hBO⟩ := hB2 x O hO hxO
      exact ⟨B, hB, hBO⟩
  have hCCP : CCP X = Set.univ := Set.eq_univ_iff_forall.mpr fun x => ⟨ℬ x, hbase x⟩
  refine ⟨hbase, hCCP, hT1, hReg, ?_⟩
  -- CP open outer bases of closed sets
  have houter : ∀ F : Set X, IsClosed F → ∃ 𝒪 : Set (Set X),
      IsClosurePreserving 𝒪 ∧ (∀ O ∈ 𝒪, IsOpen O) ∧
      (∀ W : Set X, IsOpen W → F ⊆ W → ∃ O ∈ 𝒪, F ⊆ O ∧ O ⊆ W) := by
    intro F hF
    let U : Set X → Set X := fun W => ⋃₀ {B | B ⊆ W ∧ ∃ x ∈ F, B ∈ ℬ x}
    let 𝒪 : Set (Set X) := {O | ∃ W : Set X, IsOpen W ∧ F ⊆ W ∧ O = U W}
    have hUopen : ∀ W : Set X, IsOpen (U W) := by
      intro W
      refine isOpen_sUnion fun B hB => ?_
      obtain ⟨_, x, _, hBx⟩ := hB
      exact (hB1 x B hBx).2
    have hFU : ∀ W : Set X, IsOpen W → F ⊆ W → F ⊆ U W := by
      intro W hWo hFW x hx
      obtain ⟨B, hB, hxB, hBW⟩ := hB2 x W hWo (hFW hx)
      exact ⟨B, ⟨hBW, x, hx, hB⟩, hxB⟩
    refine ⟨𝒪, ?_, ?_, ?_⟩
    · intro 𝒮 h𝒮
      apply Set.Subset.antisymm
      · intro p hp
        rcases Set.eq_empty_or_nonempty 𝒮 with rfl | ⟨U₀, hU₀⟩
        · simp at hp
        by_contra hcon
        have hnot : ∀ V ∈ 𝒮, p ∉ closure V := fun V hV h => hcon (Set.mem_biUnion hV h)
        have hpF : p ∈ F := by
          rw [← hF.closure_eq, mem_closure_iff]
          intro O hO hpO
          obtain ⟨Bp, hBp, hpBp, hcl⟩ := hsmall p O hO hpO
          obtain ⟨y, hyBp, V, hV, hyV⟩ :=
            mem_closure_iff.mp hp Bp (hB1 p Bp hBp).2 hpBp
          have hV' := h𝒮 hV
          obtain ⟨W, _, _, hVU⟩ := hV'
          rw [hVU] at hyV
          obtain ⟨Bx, ⟨hBxW, x, hxF, hBx⟩, hyBx⟩ := hyV
          have hBxV : Bx ⊆ V := by
            rw [hVU]
            exact Set.subset_sUnion_of_mem ⟨hBxW, x, hxF, hBx⟩
          rcases hW p x Bp hBp Bx hBx ⟨y, hyBp, hyBx⟩ with h | h
          · exact absurd (closure_mono hBxV h) (hnot V hV)
          · exact ⟨x, hcl h, hxF⟩
        obtain ⟨W, hWo, hFW, hU₀W⟩ := h𝒮 hU₀
        have hpU₀ : p ∈ U₀ := by
          rw [hU₀W]
          exact hFU W hWo hFW hpF
        exact hnot U₀ hU₀ (subset_closure hpU₀)
      · exact Set.iUnion₂_subset fun V hV => closure_mono (Set.subset_sUnion_of_mem hV)
    · rintro O ⟨W, _, _, rfl⟩
      exact hUopen W
    · intro W hWo hFW
      refine ⟨U W, ⟨W, hWo, hFW, rfl⟩, hFU W hWo hFW, ?_⟩
      exact Set.sUnion_subset fun B hB => hB.1
  -- assemble a σ-CP open base from the σ-discrete closed network
  obtain ⟨𝒩, hdisc, hnet⟩ := L0427.aux_L0035 X hM3
  have hexp : ∀ r : ℕ, ∃ W : ↥(𝒩 r) → Set X,
      (∀ α, IsOpen (W α)) ∧ (∀ α : ↥(𝒩 r), (α : Set X) ⊆ W α) ∧
      (∀ z : X, ∃ Q : Set X, IsOpen Q ∧ z ∈ Q ∧ {α | (Q ∩ W α).Nonempty}.Finite) := by
    intro r
    refine L0427.aux_lf_open_expansion X hM3 ↥(𝒩 r) (fun α => (α : Set X)) ?_
    intro z
    obtain ⟨P, hP, hzP, hsub⟩ := (hdisc r).2 z
    refine ⟨P, hP, hzP, Set.Subsingleton.finite ?_⟩
    intro α hα β hβ
    exact Subtype.ext (hsub ⟨α.2, hα⟩ ⟨β.2, hβ⟩)
  choose W hWopen hDW hWlf using hexp
  have houterD : ∀ (r : ℕ) (α : ↥(𝒩 r)), ∃ 𝒪 : Set (Set X),
      IsClosurePreserving 𝒪 ∧ (∀ O ∈ 𝒪, IsOpen O) ∧
      (∀ V : Set X, IsOpen V → (α : Set X) ⊆ V → ∃ O ∈ 𝒪, (α : Set X) ⊆ O ∧ O ⊆ V) :=
    fun r α => houter _ ((hdisc r).1 _ α.2)
  choose 𝒪 h𝒪cp h𝒪open h𝒪base using houterD
  let 𝒞 : (r : ℕ) → ↥(𝒩 r) → Set (Set X) := fun r α => {O ∈ 𝒪 r α | O ⊆ W r α}
  let ℬseq : ℕ → Set (Set X) := fun r => ⋃ α, 𝒞 r α
  refine ⟨⋃ r, ℬseq r, ⟨?_, ?_⟩, ℬseq, rfl, ?_⟩
  · intro O hO
    obtain ⟨r, hr⟩ := Set.mem_iUnion.mp hO
    obtain ⟨α, hα⟩ := Set.mem_iUnion.mp hr
    exact h𝒪open r α O hα.1
  · intro x V hV hxV
    obtain ⟨r, D, hD, hxD, hDV⟩ := hnet x V hV hxV
    obtain ⟨O, hO, hDO, hOsub⟩ := h𝒪base r ⟨D, hD⟩ (V ∩ W r ⟨D, hD⟩)
      (hV.inter (hWopen r _)) (Set.subset_inter hDV (hDW r ⟨D, hD⟩))
    exact ⟨O, Set.mem_iUnion.mpr ⟨r, Set.mem_iUnion.mpr
      ⟨⟨D, hD⟩, hO, hOsub.trans Set.inter_subset_right⟩⟩, hDO hxD,
      hOsub.trans Set.inter_subset_left⟩
  · intro r
    exact L0427.aux_cp_locally_finite_gluing X ↥(𝒩 r) (W r) (𝒞 r) (hWlf r)
      (fun α 𝒜 h𝒜 => h𝒪cp r α 𝒜 (h𝒜.trans (Set.sep_subset _ _)))
      (fun α C hC => hC.2)

/-- Ledger `L-0427`: `M₃` spaces with an open magnetic base of type (W) are `M₁` (and
`C_CP(X) = X`); with type (S), every subspace is also `M₁`.

Ledger dependencies: `L-0002`, `L-0005`, `L-0025`, `L-0026`, `L-0035`, `L-0188`
(the needed proofs are inlined above as private lemmas). -/
theorem L0427 : L0427.Stmt := by
  have hSW : ∀ (X : Type) [TopologicalSpace X] (ℬ : X → Set (Set X)),
      IsOpenMagneticBaseS ℬ → IsOpenMagneticBaseW ℬ := by
    intro X _ ℬ h
    refine ⟨h.1, fun x y Bx hx By hy hne => ?_⟩
    exact (h.2 x y Bx hx By hy hne).imp (fun a => subset_closure a) (fun a => subset_closure a)
  refine ⟨fun X _ hM3 ℬ hℬ => L0427.aux_typeW X hM3 ℬ hℬ, ?_⟩
  intro X _ hM3 ℬ hℬ
  have h := L0427.aux_typeW X hM3 ℬ (hSW X ℬ hℬ)
  refine ⟨h.2.1, h.2.2, fun Y => ?_⟩
  let ℬY : ↥Y → Set (Set ↥Y) := fun y => (fun B => Subtype.val ⁻¹' B) '' ℬ y.val
  have hY : IsOpenMagneticBaseS ℬY := by
    obtain ⟨⟨hB1, hB2⟩, hS⟩ := hℬ
    refine ⟨⟨?_, ?_⟩, ?_⟩
    · rintro y _ ⟨B, hB, rfl⟩
      exact ⟨(hB1 _ B hB).1, (hB1 _ B hB).2.preimage continuous_subtypeVal⟩
    · intro y V hV hyV
      obtain ⟨V', hV', rfl⟩ := isOpen_induced_iff.mp hV
      obtain ⟨B, hB, hyB, hBV⟩ := hB2 y.val V' hV' hyV
      exact ⟨_, ⟨B, hB, rfl⟩, hyB, Set.preimage_mono hBV⟩
    · rintro x y _ ⟨Bx, hx, rfl⟩ _ ⟨By, hy, rfl⟩ ⟨z, hzx, hzy⟩
      exact hS x.val y.val Bx hx By hy ⟨z.val, hzx, hzy⟩
  exact (L0427.aux_typeW ↥Y (L0427.aux_L0005 X Y hM3) ℬY (hSW ↥Y ℬY hY)).2.2

end Proj
