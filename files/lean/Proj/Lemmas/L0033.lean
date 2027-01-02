import Proj.Statements.L0033

/-!
# Proof of Lemma `L-0033` (`M₁` Criterion via Outer Bases of Closed Networks)

Ledger dependencies (inlined as `private` helper lemmas so that no other
`Proj.Lemmas.*` module is imported):
- `Proj.L0002` (`L-0002`: `M₃ → T₃`)
- `Proj.L0025` (`L-0025`: paracompactness and locally finite open expansion for `M₃` spaces)
- `Proj.L0026` (`L-0026`: locally finite gluing of closure-preserving families)
-/

namespace Proj

/-! ### Inlined helper from `L-0002` (`M₃ → T₃`) -/

private theorem L0033.aux_M3_to_T3 (X : Type) [TopologicalSpace X] (hM3 : IsM3 X) :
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

private theorem L0033.aux_strat (X : Type) [TopologicalSpace X] (hM3 : IsM3 X) :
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

private theorem L0033.aux_monotone_normal (X : Type) [TopologicalSpace X]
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

private structure L0033.WellOrdPart (ι : Type*) where
  rel : Set (ι × ι)
  dom_mem : ∀ x y, (x, y) ∈ rel → (x, x) ∈ rel ∧ (y, y) ∈ rel
  antisymm : ∀ x y, (x, y) ∈ rel → (y, x) ∈ rel → x = y
  trans : ∀ x y z, (x, y) ∈ rel → (y, z) ∈ rel → (x, z) ∈ rel
  has_min : ∀ S : Set ι, S.Nonempty → (∀ x ∈ S, (x, x) ∈ rel) →
    ∃ m ∈ S, ∀ x ∈ S, (m, x) ∈ rel

private instance L0033.WellOrdPart.instPartialOrder (ι : Type*) :
    PartialOrder (L0033.WellOrdPart ι) where
  le A B := A.rel ⊆ B.rel ∧ ∀ x y, (x, y) ∈ B.rel → (y, y) ∈ A.rel → (x, y) ∈ A.rel
  le_refl A := ⟨Set.Subset.rfl, fun _ _ h _ => h⟩
  le_trans A B C hAB hBC :=
    ⟨hAB.1.trans hBC.1, fun x y hxy hyA => hAB.2 x y (hBC.2 x y hxy (hAB.1 hyA)) hyA⟩
  le_antisymm A B hAB hBA := by
    cases A; cases B
    simp only [L0033.WellOrdPart.mk.injEq]
    exact Set.Subset.antisymm hAB.1 hBA.1

private theorem L0033.aux_exists_wellOrder (ι : Type*) :
    ∃ r : ι → ι → Prop, WellFounded r ∧ ∀ a b : ι, r a b ∨ a = b ∨ r b a := by
  classical
  have htotal : ∀ (A : L0033.WellOrdPart ι) (x y : ι),
      (x, x) ∈ A.rel → (y, y) ∈ A.rel → (x, y) ∈ A.rel ∨ (y, x) ∈ A.rel := by
    intro A x y hx hy
    have hne : ({x, y} : Set ι).Nonempty := ⟨x, by simp⟩
    have hsub : ∀ z ∈ ({x, y} : Set ι), (z, z) ∈ A.rel := by
      rintro z (rfl | rfl) <;> assumption
    obtain ⟨m, hm_mem, hm_min⟩ := A.has_min {x, y} hne hsub
    rcases hm_mem with rfl | rfl
    · exact Or.inl (hm_min y (by simp))
    · exact Or.inr (hm_min x (by simp))
  have hchain : ∀ c : Set (L0033.WellOrdPart ι), IsChain (· ≤ ·) c → BddAbove c := by
    intro c hc
    let U : Set (ι × ι) := ⋃ A ∈ c, A.rel
    let Upart : L0033.WellOrdPart ι :=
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
    let M' : L0033.WellOrdPart ι :=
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

private theorem L0033.aux_paracompact (X : Type) [TopologicalSpace X] (hM3 : IsM3 X)
    (𝒲 : Set (Set X)) (h𝒲_open : ∀ W ∈ 𝒲, IsOpen W) (h𝒲_cov : ⋃₀ 𝒲 = Set.univ) :
    ∃ 𝒪 : Set (Set X),
      (∀ O ∈ 𝒪, IsOpen O) ∧
      ⋃₀ 𝒪 = Set.univ ∧
      (∀ O ∈ 𝒪, ∃ W ∈ 𝒲, O ⊆ W) ∧
      (∀ z : X, ∃ Q : Set X, IsOpen Q ∧ z ∈ Q ∧ {O ∈ 𝒪 | (Q ∩ O).Nonempty}.Finite) := by
  classical
  obtain ⟨S', hS_props, hS_mono_set, hS_mono_nat⟩ := L0033.aux_strat X hM3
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
    L0033.aux_monotone_normal X S' hS_props hS_mono_set hS_mono_nat
  let ι := {W : Set X // W ∈ 𝒲}
  obtain ⟨r, hwf, htrich⟩ := L0033.aux_exists_wellOrder ι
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

private theorem L0033.aux_lf_open_expansion (X : Type) [TopologicalSpace X] (hM3 : IsM3 X)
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
  obtain ⟨𝒪, h𝒪_open, h𝒪_cov, h𝒪_ref, h𝒪_lf⟩ := L0033.aux_paracompact X hM3 𝒲 h𝒲_open h𝒲_cov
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

private theorem L0033.aux_cp_locally_finite_gluing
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

/-! ### Small auxiliary lemmas for `L-0033` -/

private lemma L0033.aux_cp_subset {X : Type*} [TopologicalSpace X] {𝒜 ℬ : Set (Set X)}
    (h : IsClosurePreserving ℬ) (hsub : 𝒜 ⊆ ℬ) : IsClosurePreserving 𝒜 :=
  fun 𝒜' h𝒜' => h 𝒜' (h𝒜'.trans hsub)

private lemma L0033.aux_cp_empty {X : Type*} [TopologicalSpace X] :
    IsClosurePreserving (∅ : Set (Set X)) := by
  intro 𝒜' h𝒜'
  have : 𝒜' = ∅ := Set.subset_empty_iff.mp h𝒜'
  subst this
  simp

private lemma L0033.aux_pair_injective :
    Function.Injective (fun p : ℕ × ℕ => 2 ^ p.1 * (2 * p.2 + 1)) := by
  rintro ⟨n₁, m₁⟩ ⟨n₂, m₂⟩ h
  dsimp at h
  have h1 : n₁ = n₂ := by
    induction n₁ generalizing n₂ with
    | zero =>
      cases n₂ with
      | zero => rfl
      | succ k =>
        simp only [pow_zero, one_mul, pow_succ', mul_assoc] at h
        omega
    | succ k ih =>
      cases n₂ with
      | zero =>
        simp only [pow_zero, one_mul, pow_succ', mul_assoc] at h
        omega
      | succ l =>
        simp only [pow_succ', mul_assoc] at h
        have h' : 2 ^ k * (2 * m₁ + 1) = 2 ^ l * (2 * m₂ + 1) := by omega
        exact congrArg Nat.succ (ih l h')
  subst h1
  have hpos : 0 < 2 ^ n₁ := Nat.pow_pos (by decide : 0 < 2)
  have hm : 2 * m₁ + 1 = 2 * m₂ + 1 := Nat.eq_of_mul_eq_mul_left hpos h
  exact Prod.ext rfl (by omega)

/-- Ledger `L-0033` (depends on `Proj.L0002`, `Proj.L0025`, `Proj.L0026`). -/
theorem L0033 : L0033.Stmt := by
  intro X _
  constructor
  · -- Part (1): `T₃` space with countable closed network with CP outer bases is `M₁`.
    intro hT3 F _ hF_net hF_outer
    choose 𝒪 h𝒪 using hF_outer
    refine ⟨hT3.1, hT3.2, ⋃ n : ℕ, 𝒪 n, ?_, ⟨𝒪, rfl, fun n => (h𝒪 n).2.1⟩⟩
    refine ⟨?_, ?_⟩
    · intro B hB
      rcases Set.mem_iUnion.mp hB with ⟨n, hBn⟩
      exact (h𝒪 n).1 B hBn
    · intro x U hU hxU
      obtain ⟨n, hxF, hFU⟩ := hF_net x U hU hxU
      obtain ⟨B, hB, hFB, hBU⟩ := (h𝒪 n).2.2.2 U hU hFU
      exact ⟨B, Set.mem_iUnion.mpr ⟨n, hB⟩, hFB hxF, hBU⟩
  · -- Part (2): `M₃` space with σ-lf closed network with σ-CP outer bases is `M₁`.
    intro hM3 𝒩seq h𝒩_lf h𝒩_net h𝒩_outer
    obtain ⟨hT1, hReg⟩ := L0033.aux_M3_to_T3 X hM3
    -- Extract a countable sequence of CP open families `𝒪seq D` for each `D ∈ ⋃ n, 𝒩seq n`.
    have h_outer_seq : ∀ D : Set X, D ∈ (⋃ n : ℕ, 𝒩seq n) →
        ∃ 𝒪seq : ℕ → Set (Set X),
          (∀ m : ℕ, ∀ O ∈ 𝒪seq m, IsOpen O) ∧
          (∀ m : ℕ, IsClosurePreserving (𝒪seq m)) ∧
          (∀ W : Set X, IsOpen W → D ⊆ W → ∃ m : ℕ, ∃ O ∈ 𝒪seq m, D ⊆ O ∧ O ⊆ W) := by
      intro D hD
      obtain ⟨𝒪, h𝒪_open, ⟨𝒪seq, rfl, h𝒪seq_cp⟩, _, h𝒪_base⟩ := h𝒩_outer D hD
      refine ⟨𝒪seq, ?_, h𝒪seq_cp, ?_⟩
      · intro m O hO
        exact h𝒪_open O (Set.mem_iUnion.mpr ⟨m, hO⟩)
      · intro W hW hDW
        obtain ⟨O, hO, hDO, hOW⟩ := h𝒪_base W hW hDW
        rcases Set.mem_iUnion.mp hO with ⟨m, hm⟩
        exact ⟨m, O, hm, hDO, hOW⟩
    -- For each `n : ℕ`, expand `𝒩seq n` to a locally finite open family `W n`.
    have h_expand : ∀ n : ℕ,
        ∃ W : {D : Set X // D ∈ 𝒩seq n} → Set X,
          (∀ α, IsOpen (W α)) ∧
          (∀ α, α.val ⊆ W α) ∧
          (∀ z : X, ∃ Q : Set X, IsOpen Q ∧ z ∈ Q ∧
            {α : {D : Set X // D ∈ 𝒩seq n} | (Q ∩ W α).Nonempty}.Finite) := by
      intro n
      refine L0033.aux_lf_open_expansion X hM3 {D : Set X // D ∈ 𝒩seq n} Subtype.val ?_
      intro z
      obtain ⟨Q, hQ_open, hzQ, hfin⟩ := (h𝒩_lf n).2 z
      refine ⟨Q, hQ_open, hzQ, ?_⟩
      have hsub : Subtype.val '' {α : {D : Set X // D ∈ 𝒩seq n} | (Q ∩ α.val).Nonempty} ⊆
          {D ∈ 𝒩seq n | (Q ∩ D).Nonempty} := by
        rintro _ ⟨α, hα, rfl⟩
        exact ⟨α.property, hα⟩
      exact (hfin.subset hsub).of_finite_image Subtype.val_injective.injOn
    choose W hW_open hW_sub hW_lf using h_expand
    -- Choose `𝒪seq` uniformly over `⋃ n, 𝒩seq n` (and `∅` elsewhere).
    classical
    let 𝒪seq : Set X → ℕ → Set (Set X) := fun D =>
      if h : D ∈ (⋃ n : ℕ, 𝒩seq n) then (h_outer_seq D h).choose else fun _ => ∅
    have h𝒪seq_open : ∀ D, D ∈ (⋃ n : ℕ, 𝒩seq n) → ∀ m O, O ∈ 𝒪seq D m → IsOpen O := by
      intro D hD m O hO
      simp only [𝒪seq, hD, ↓reduceDIte] at hO
      exact (h_outer_seq D hD).choose_spec.1 m O hO
    have h𝒪seq_cp : ∀ D, D ∈ (⋃ n : ℕ, 𝒩seq n) → ∀ m, IsClosurePreserving (𝒪seq D m) := by
      intro D hD m
      simp only [𝒪seq, hD, ↓reduceDIte]
      exact (h_outer_seq D hD).choose_spec.2.1 m
    have h𝒪seq_base : ∀ D, D ∈ (⋃ n : ℕ, 𝒩seq n) → ∀ V : Set X, IsOpen V → D ⊆ V →
        ∃ m : ℕ, ∃ O ∈ 𝒪seq D m, D ⊆ O ∧ O ⊆ V := by
      intro D hD V hV hDV
      simp only [𝒪seq, hD, ↓reduceDIte]
      exact (h_outer_seq D hD).choose_spec.2.2 V hV hDV
    -- Form restricted CP families `𝒞 n m α` and glue them along `W n`.
    let 𝒞 : (n : ℕ) → ℕ → {D : Set X // D ∈ 𝒩seq n} → Set (Set X) :=
      fun n m α => {O ∈ 𝒪seq α.val m | O ⊆ W n α}
    let ℬnm : ℕ → ℕ → Set (Set X) := fun n m => ⋃ α : {D : Set X // D ∈ 𝒩seq n}, 𝒞 n m α
    have hℬnm_cp : ∀ n m : ℕ, IsClosurePreserving (ℬnm n m) := by
      intro n m
      refine L0033.aux_cp_locally_finite_gluing X {D : Set X // D ∈ 𝒩seq n} (W n) (𝒞 n m)
        (hW_lf n) ?_ ?_
      · intro α
        have hmem : α.val ∈ ⋃ k : ℕ, 𝒩seq k := Set.mem_iUnion.mpr ⟨n, α.property⟩
        exact L0033.aux_cp_subset (h𝒪seq_cp α.val hmem m) fun _ h => h.1
      · intro α O hO
        exact hO.2
    have hℬnm_open : ∀ n m : ℕ, ∀ O ∈ ℬnm n m, IsOpen O := by
      intro n m O hO
      rcases Set.mem_iUnion.mp hO with ⟨α, hOα⟩
      have hmem : α.val ∈ ⋃ k : ℕ, 𝒩seq k := Set.mem_iUnion.mpr ⟨n, α.property⟩
      exact h𝒪seq_open α.val hmem m O hOα.1
    -- Reindex `ℕ × ℕ` into `ℕ` via the injective map `pair (n, m) = 2 ^ n * (2 * m + 1)`.
    let pair : ℕ × ℕ → ℕ := fun p => 2 ^ p.1 * (2 * p.2 + 1)
    let ℬseq : ℕ → Set (Set X) := fun k =>
      if h : ∃ p : ℕ × ℕ, pair p = k then ℬnm h.choose.1 h.choose.2 else ∅
    have hℬseq_pair : ∀ n m : ℕ, ℬseq (pair (n, m)) = ℬnm n m := by
      intro n m
      have h : ∃ p : ℕ × ℕ, pair p = pair (n, m) := ⟨(n, m), rfl⟩
      simp only [ℬseq, h, ↓reduceDIte]
      have heq : h.choose = (n, m) := L0033.aux_pair_injective h.choose_spec
      rw [heq]
    have hℬseq_cp : ∀ k : ℕ, IsClosurePreserving (ℬseq k) := by
      intro k
      by_cases h : ∃ p : ℕ × ℕ, pair p = k
      · simp only [ℬseq, h, ↓reduceDIte]
        exact hℬnm_cp h.choose.1 h.choose.2
      · simp only [ℬseq, h, ↓reduceDIte]
        exact L0033.aux_cp_empty
    have hℬseq_open : ∀ k : ℕ, ∀ O ∈ ℬseq k, IsOpen O := by
      intro k O hO
      by_cases h : ∃ p : ℕ × ℕ, pair p = k
      · simp only [ℬseq, h, ↓reduceDIte] at hO
        exact hℬnm_open h.choose.1 h.choose.2 O hO
      · simp only [ℬseq, h, ↓reduceDIte, Set.mem_empty_iff_false] at hO
    refine ⟨hT1, hReg, ⋃ k : ℕ, ℬseq k, ?_, ⟨ℬseq, rfl, hℬseq_cp⟩⟩
    refine ⟨?_, ?_⟩
    · intro O hO
      rcases Set.mem_iUnion.mp hO with ⟨k, hk⟩
      exact hℬseq_open k O hk
    · intro x U hU hxU
      obtain ⟨n, D, hD, hxD, hDU⟩ := h𝒩_net x U hU hxU
      let α : {D : Set X // D ∈ 𝒩seq n} := ⟨D, hD⟩
      have hmem : D ∈ ⋃ k : ℕ, 𝒩seq k := Set.mem_iUnion.mpr ⟨n, hD⟩
      have hD_sub : D ⊆ U ∩ W n α := Set.subset_inter hDU (hW_sub n α)
      obtain ⟨m, O, hO, hDO, hO_sub⟩ :=
        h𝒪seq_base D hmem (U ∩ W n α) (hU.inter (hW_open n α)) hD_sub
      have hO_mem_C : O ∈ 𝒞 n m α := ⟨hO, hO_sub.trans Set.inter_subset_right⟩
      have hO_mem_nm : O ∈ ℬnm n m := Set.mem_iUnion.mpr ⟨α, hO_mem_C⟩
      have hO_mem : O ∈ ⋃ k : ℕ, ℬseq k := by
        refine Set.mem_iUnion.mpr ⟨pair (n, m), ?_⟩
        rw [hℬseq_pair]
        exact hO_mem_nm
      exact ⟨O, hO_mem, hDO hxD, hO_sub.trans Set.inter_subset_left⟩

end Proj
