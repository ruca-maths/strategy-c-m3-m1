import Proj.Statements.L0270
import Proj.Lemmas.L0146

/-!
# Proof of Lemma `L-0270` (Extension of closure-preserving families from closed subspaces)

Ledger dependencies: `Proj.L0007`, `Proj.L0013`, `Proj.L0037`, `Proj.L0146`
(the second part of `Proj.L0146` provides the sequence of `L-0129`(1)).

Only `Proj.Lemmas.L0146` is imported. The facts needed from `L-0007`, `L-0013` and
`L-0037` are inlined as `private` theorems, so that `leanchecker` stays within its
memory budget:
- `L0270.aux_strat`, `L0270.aux_monotone_normal`: monotone stratification and monotone
  normality (`L-0007`, `L-0013`).
- `L0270.aux_kappa`: monotone extension operator on open sets of `↥F` (`L-0037`).
- `L0270.aux_E`: decreasing open sequence shrinking to `F` (step 2).
- `L0270.aux_W`: part (1) (steps 3-6).
- `L0270.aux_Q`: part (2) (steps 7-13).
-/

namespace Proj

/-- Helper: Monotone stratification map `S'` for an `M₃` space (inlined from `L-0003`). -/
private theorem L0270.aux_strat (X : Type) [TopologicalSpace X] (hM3 : IsM3 X) :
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

/-- Helper: Monotone normality operator `H` from a monotone stratification `S'`
(inlined from `L-0025`). -/
private theorem L0270.aux_monotone_normal (X : Type) [TopologicalSpace X]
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

/-- Helper: monotone extension operator `κ` for open sets of the closed subspace `↥F`
(inlined from `L-0037`, stated for `Set ↥F`). -/
private theorem L0270.aux_kappa (X : Type) [TopologicalSpace X] (hT1 : T1Space X)
    (H : Set X → Set X → Set X)
    (hH_sep : ∀ A B : Set X, IsClosed A → IsClosed B → Disjoint A B →
        IsOpen (H A B) ∧ A ⊆ H A B ∧ closure (H A B) ⊆ Bᶜ)
    (hH_mono : ∀ A B A' B' : Set X,
        IsClosed A → IsClosed B → Disjoint A B →
        IsClosed A' → IsClosed B' → Disjoint A' B' →
        A ⊆ A' → B' ⊆ B → H A B ⊆ H A' B')
    (F : Set X) (hF : IsClosed F) :
    ∃ κ : Set ↥F → Set X,
      (∀ U, IsOpen U → IsOpen (κ U)) ∧
      (∀ U, IsOpen U → ∀ x : ↥F, x.1 ∈ κ U ↔ x ∈ U) ∧
      (∀ U₁ U₂, IsOpen U₁ → IsOpen U₂ → Disjoint U₁ U₂ → Disjoint (κ U₁) (κ U₂)) ∧
      (∀ U₁ U₂, IsOpen U₁ → IsOpen U₂ → U₁ ⊆ U₂ → κ U₁ ⊆ κ U₂) := by
  let R : Set ↥F → Set X := fun U => Subtype.val '' Uᶜ
  have hR : ∀ U, IsOpen U → IsClosed (R U) := fun U hU =>
    hF.isClosedEmbedding_subtypeVal.isClosedMap _ hU.isClosed_compl
  have hd : ∀ U : Set ↥F, ∀ x ∈ U, Disjoint ({x.1} : Set X) (R U) := by
    intro U x hx
    rw [Set.disjoint_singleton_left]
    rintro ⟨y, hy, hyx⟩
    exact hy (Subtype.ext hyx ▸ hx)
  have hs : ∀ x : X, IsClosed ({x} : Set X) := fun _ => isClosed_singleton
  let H' : Set X → Set X → Set X := fun A B => H A B \ closure (H B A)
  refine ⟨fun U => ⋃ x ∈ U, H' {x.1} (R U), ?_, ?_, ?_, ?_⟩
  · intro U hU
    exact isOpen_biUnion fun x hx =>
      (hH_sep _ _ (hs _) (hR U hU) (hd U x hx)).1.sdiff isClosed_closure
  · intro U hU x
    simp only [Set.mem_iUnion]
    constructor
    · rintro ⟨y, hy, hxy⟩
      by_contra hxU
      exact (hH_sep _ _ (hs _) (hR U hU) (hd U y hy)).2.2 (subset_closure hxy.1) ⟨x, hxU, rfl⟩
    · intro hx
      refine ⟨x, hx, (hH_sep _ _ (hs _) (hR U hU) (hd U x hx)).2.1 rfl, fun h => ?_⟩
      exact (hH_sep _ _ (hR U hU) (hs _) (hd U x hx).symm).2.2 h rfl
  · intro U₁ U₂ h1 h2 h12
    rw [Set.disjoint_left]
    intro y hy1 hy2
    simp only [Set.mem_iUnion] at hy1 hy2
    obtain ⟨x₁, hx1, hy1⟩ := hy1
    obtain ⟨x₂, hx2, hy2⟩ := hy2
    have hn1 : x₁ ∉ U₂ := Set.disjoint_left.mp h12 hx1
    have hn2 : x₂ ∉ U₁ := Set.disjoint_right.mp h12 hx2
    exact hy2.2 (subset_closure (hH_mono _ _ _ _ (hs _) (hR U₁ h1) (hd U₁ x₁ hx1)
      (hR U₂ h2) (hs _) (hd U₂ x₂ hx2).symm
      (Set.singleton_subset_iff.mpr ⟨x₁, hn1, rfl⟩)
      (Set.singleton_subset_iff.mpr ⟨x₂, hn2, rfl⟩) hy1.1))
  · intro U₁ U₂ h1 h2 h12
    refine Set.iUnion₂_subset fun x hx => ?_
    refine Set.Subset.trans ?_ (Set.subset_biUnion_of_mem
      (u := fun x : ↥F => H' {x.1} (R U₂)) (h12 hx))
    have hRR : R U₂ ⊆ R U₁ := Set.image_mono (Set.compl_subset_compl.mpr h12)
    exact Set.sdiff_subset_sdiff
      (hH_mono _ _ _ _ (hs _) (hR U₁ h1) (hd U₁ x hx) (hs _) (hR U₂ h2) (hd U₂ x (h12 hx))
        Set.Subset.rfl hRR)
      (closure_mono (hH_mono _ _ _ _ (hR U₂ h2) (hs _) (hd U₂ x (h12 hx)).symm
        (hR U₁ h1) (hs _) (hd U₁ x hx).symm hRR Set.Subset.rfl))

/-- Helper: decreasing open sequence `E` with `closure (E (n+1)) ⊆ E n` and `⋂ E n = F`
(step 2). -/
private theorem L0270.aux_E (X : Type) [TopologicalSpace X]
    (H : Set X → Set X → Set X)
    (hH_sep : ∀ A B : Set X, IsClosed A → IsClosed B → Disjoint A B →
        IsOpen (H A B) ∧ A ⊆ H A B ∧ closure (H A B) ⊆ Bᶜ)
    (F : Set X) (hF : IsClosed F) (T : ℕ → Set X) (hT : ∀ n, closure (T n) ⊆ Fᶜ)
    (hTU : Fᶜ ⊆ ⋃ n, T n) :
    ∃ E : ℕ → Set X, E 0 = Set.univ ∧ (∀ n, IsOpen (E n)) ∧ (∀ n, F ⊆ E n) ∧
      (∀ n, closure (E (n + 1)) ⊆ E n) ∧ (∀ z ∉ F, ∃ n, z ∉ E n) := by
  let E : ℕ → Set X := fun n =>
    Nat.rec Set.univ (fun k A => H F (A ∩ (closure (T k))ᶜ)ᶜ) n
  have hEs : ∀ n, E (n + 1) = H F (E n ∩ (closure (T n))ᶜ)ᶜ := fun _ => rfl
  have key : ∀ n, IsOpen (E n) → F ⊆ E n → IsOpen (E (n + 1)) ∧ F ⊆ E (n + 1) ∧
      closure (E (n + 1)) ⊆ E n ∩ (closure (T n))ᶜ := by
    intro n ho hs
    have h := hH_sep F (E n ∩ (closure (T n))ᶜ)ᶜ hF
      (ho.inter isClosed_closure.isOpen_compl).isClosed_compl
      (Set.disjoint_compl_right_iff_subset.mpr
        (Set.subset_inter hs (Set.subset_compl_comm.mp (hT n))))
    rw [compl_compl, ← hEs] at h
    exact h
  have hb : ∀ n, IsOpen (E n) ∧ F ⊆ E n := by
    intro n
    induction n with
    | zero => exact ⟨isOpen_univ, Set.subset_univ _⟩
    | succ n ih => exact ⟨(key n ih.1 ih.2).1, (key n ih.1 ih.2).2.1⟩
  refine ⟨E, rfl, fun n => (hb n).1, fun n => (hb n).2,
    fun n => ((key n (hb n).1 (hb n).2).2.2).trans Set.inter_subset_left, ?_⟩
  intro z hz
  obtain ⟨n, hn⟩ := Set.mem_iUnion.mp (hTU hz)
  exact ⟨n + 1, fun h => ((key n (hb n).1 (hb n).2).2.2 (subset_closure h)).2
    (subset_closure hn)⟩

/-- Helper: part (1) (steps 3-6). -/
private theorem L0270.aux_W (X : Type) [TopologicalSpace X] (F : Set X)
    (V : ℕ → X → Set X)
    (hV1 : ∀ n : ℕ, ∀ x : X, IsOpen (V n x) ∧ x ∈ V n x)
    (hV2 : ∀ n : ℕ, ∀ z z' : X,
        V (n + 1) z ⊆ V n z ∧ (z' ∈ V n z → V n z' ⊆ V n z))
    (hV3 : ∀ K : Set X, ∀ p : X, IsClosed K → p ∉ K →
        ∃ n : ℕ, p ∉ closure (⋃ z ∈ K, V n z))
    (E : ℕ → Set X) (hE0 : E 0 = Set.univ) (hEo : ∀ n, IsOpen (E n)) (hEF : ∀ n, F ⊆ E n)
    (hEc : ∀ n, closure (E (n + 1)) ⊆ E n) (hEi : ∀ z ∉ F, ∃ n, z ∉ E n) :
    ∃ W : X → Set X,
      (∀ z ∈ Fᶜ, IsOpen (W z)) ∧
      (∀ z ∈ Fᶜ, z ∈ W z ∧ W z ⊆ Fᶜ) ∧
      (∀ z ∈ Fᶜ, ∀ z' ∈ Fᶜ, z' ∈ W z → W z' ⊆ W z) ∧
      (∀ x ∈ F, ∀ G : Set X, IsOpen G → x ∈ G →
        x ∉ closure (⋃ z ∈ Fᶜ \ G, W z)) := by
  classical
  have hEa : ∀ m n, m ≤ n → E n ⊆ E m := fun m n h =>
    antitone_nat_of_succ_le (fun k => subset_closure.trans (hEc k)) h
  have hVa : ∀ z m n, m ≤ n → V n z ⊆ V m z := fun z m n h =>
    antitone_nat_of_succ_le (f := fun k => V k z) (fun k => (hV2 k z z).1) h
  have hn : ∀ z, z ∉ F → ∃ n, z ∈ E n ∧ z ∉ E (n + 1) := by
    intro z hz
    by_contra hcon
    push Not at hcon
    obtain ⟨n, hn⟩ := hEi z hz
    have hall : ∀ k, z ∈ E k := by
      intro k
      induction k with
      | zero => rw [hE0]; trivial
      | succ k ih => exact hcon k ih
    exact hn (hall n)
  have hm : ∀ z, z ∉ F → ∃ m, z ∉ closure (E m) ∧ ∀ k < m, z ∈ closure (E k) := by
    intro z hz
    have hex : ∃ m, z ∉ closure (E m) := by
      obtain ⟨n, hn⟩ := hEi z hz
      exact ⟨n + 1, fun h => hn (hEc n h)⟩
    exact ⟨Nat.find hex, Nat.find_spec hex, fun k hk => not_not.mp (Nat.find_min hex hk)⟩
  choose! a ha1 ha2 using hn
  choose! m hm1 hm2 using hm
  refine ⟨fun z => V (a z) z ∩ E (a z) ∩ (closure (E (m z)))ᶜ, ?_, ?_, ?_, ?_⟩
  · intro z _
    exact ((hV1 _ _).1.inter (hEo _)).inter isClosed_closure.isOpen_compl
  · intro z hz
    exact ⟨⟨⟨(hV1 _ _).2, ha1 z hz⟩, hm1 z hz⟩,
      fun y hy hyF => hy.2 (subset_closure (hEF _ hyF))⟩
  · intro z hz z' hz' h
    obtain ⟨⟨h1, h2⟩, h3⟩ := h
    have hle : a z ≤ a z' := by
      by_contra hc
      exact ha2 z' hz' (hEa _ _ (by omega) h2)
    have hle' : m z' ≤ m z := by
      by_contra hc
      exact h3 (hm2 z' hz' _ (by omega))
    rintro y ⟨⟨y1, y2⟩, y3⟩
    exact ⟨⟨(hV2 _ z z').2 h1 (hVa z' _ _ hle y1), hEa _ _ hle y2⟩,
      fun h => y3 (closure_mono (hEa _ _ hle') h)⟩
  · intro x hx G hG hxG hcl
    obtain ⟨n, hn⟩ := hV3 Gᶜ x hG.isClosed_compl (fun h => h hxG)
    obtain ⟨y, ⟨hyE, hyT⟩, hyU⟩ := mem_closure_iff.mp hcl
      (E (n + 1) ∩ (closure (⋃ z ∈ Gᶜ, V n z))ᶜ)
      ((hEo _).inter isClosed_closure.isOpen_compl) ⟨hEF _ hx, hn⟩
    obtain ⟨z, ⟨hzF, hzG⟩, ⟨⟨y1, y2⟩, y3⟩⟩ := Set.mem_iUnion₂.mp hyU
    rcases le_or_gt n (a z) with h | h
    · exact hyT (subset_closure (Set.mem_iUnion₂.mpr ⟨z, hzG, hVa z _ _ h y1⟩))
    · have hzn : z ∉ E n := fun hh => ha2 z hzF (hEa _ _ h hh)
      have hmn : m z ≤ n + 1 := by
        by_contra hc
        exact hzn (hEc n (hm2 z hzF _ (by omega)))
      exact y3 (subset_closure (hEa _ _ hmn hyE))

open Aux.L0270 in
/-- Helper: part (2) (steps 7-13). -/
private theorem L0270.aux_Q (X : Type) [TopologicalSpace X] (F : Set X)
    (W : X → Set X)
    (hW1 : ∀ z ∈ Fᶜ, IsOpen (W z))
    (hW2 : ∀ z ∈ Fᶜ, z ∈ W z ∧ W z ⊆ Fᶜ)
    (hW3 : ∀ z ∈ Fᶜ, ∀ z' ∈ Fᶜ, z' ∈ W z → W z' ⊆ W z)
    (hW4 : ∀ x ∈ F, ∀ G : Set X, IsOpen G → x ∈ G →
        x ∉ closure (⋃ z ∈ Fᶜ \ G, W z))
    (κ : Set ↥F → Set X)
    (hκ1 : ∀ U, IsOpen U → IsOpen (κ U))
    (hκ2 : ∀ U, IsOpen U → ∀ x : ↥F, x.1 ∈ κ U ↔ x ∈ U)
    (hκ3 : ∀ U₁ U₂, IsOpen U₁ → IsOpen U₂ → Disjoint U₁ U₂ → Disjoint (κ U₁) (κ U₂))
    (hκ4 : ∀ U₁ U₂, IsOpen U₁ → IsOpen U₂ → U₁ ⊆ U₂ → κ U₁ ⊆ κ U₂)
    (𝒰 : Set (Set ↥F)) (hUo : ∀ U ∈ 𝒰, IsOpen U) (hCP : IsClosurePreserving 𝒰) :
    ∃ Q : Set ↥F × Set X → Set X,
        (∀ p ∈ Lam F 𝒰, IsClosed (Q p)) ∧
        IsClosurePreserving (Q '' Lam F 𝒰) ∧
        (∀ p ∈ Lam F 𝒰,
          Q p ∩ F = Subtype.val '' closure p.1 ∧
          Q p ⊆ p.2 ∧
          Subtype.val '' p.1 ⊆ interior (Q p)) := by
  -- step 8
  have hκc : ∀ U, IsOpen U → ∀ x : ↥F, x.1 ∈ closure (κ U) → x ∈ closure U := by
    intro U hU x hx
    by_contra hn
    have ho : IsOpen (closure U)ᶜ := isClosed_closure.isOpen_compl
    obtain ⟨y, hy1, hy2⟩ := mem_closure_iff.mp hx _ (hκ1 _ ho) ((hκ2 _ ho x).mpr hn)
    exact Set.disjoint_left.mp (hκ3 _ _ ho hU
      (Set.disjoint_left.mpr fun _ h1 h2 => h1 (subset_closure h2))) hy1 hy2
  -- step 9
  let P : Set ↥F × Set X → Set X := fun p =>
    {v | v ∉ F ∧ ∀ z ∈ Fᶜ \ (κ p.1 ∩ p.2), v ∉ W z}
  let Q : Set ↥F × Set X → Set X := fun p => Subtype.val '' closure p.1 ∪ P p
  have hP : ∀ p, P p ⊆ κ p.1 ∩ p.2 := by
    intro p v hv
    by_contra hn
    exact hv.2 v ⟨hv.1, hn⟩ (hW2 v hv.1).1
  -- step 12
  have hunion : ∀ A ⊆ Lam F 𝒰, IsClosed (⋃ p ∈ A, Q p) := by
    intro A hA
    have hAU : Prod.fst '' A ⊆ 𝒰 := by
      rintro _ ⟨p, hp, rfl⟩
      exact (hA hp).1
    have hcp := hCP _ hAU
    have hUs : IsOpen (⋃₀ (Prod.fst '' A)) := isOpen_sUnion fun U hU => hUo U (hAU hU)
    rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
    intro x hx
    by_cases hxF : x ∈ F
    · refine ⟨(closure (κ (⋃₀ (Prod.fst '' A))))ᶜ, ?_, isClosed_closure.isOpen_compl, ?_⟩
      · intro y hy hyS
        obtain ⟨p, hp, hyQ⟩ := Set.mem_iUnion₂.mp hyS
        have hsub : p.1 ⊆ ⋃₀ (Prod.fst '' A) := Set.subset_sUnion_of_mem ⟨p, hp, rfl⟩
        have hk := hκ4 _ _ (hUo _ (hA hp).1) hUs hsub
        rcases hyQ with ⟨u, hu, rfl⟩ | hyP
        · refine hy (map_mem_closure continuous_subtypeVal hu fun w hw => ?_)
          exact (hκ2 _ hUs w).mpr (hsub hw)
        · exact hy (subset_closure (hk (hP p hyP).1))
      · intro hc
        have h1 := hκc _ hUs ⟨x, hxF⟩ hc
        rw [hcp] at h1
        obtain ⟨_, ⟨p, hp, rfl⟩, h2⟩ := Set.mem_iUnion₂.mp h1
        exact hx (Set.mem_iUnion₂.mpr ⟨p, hp, Or.inl ⟨_, h2, rfl⟩⟩)
    · refine ⟨W x, ?_, hW1 x hxF, (hW2 x hxF).1⟩
      intro y hy hyS
      obtain ⟨p, hp, hyQ⟩ := Set.mem_iUnion₂.mp hyS
      rcases hyQ with ⟨u, _, rfl⟩ | hyP
      · exact (hW2 x hxF).2 hy u.2
      · refine hx (Set.mem_iUnion₂.mpr ⟨p, hp, Or.inr ⟨hxF, fun z hz hxz => ?_⟩⟩)
        exact hyP.2 z hz (hW3 z hz.1 x hxF hxz hy)
  have hQc : ∀ p ∈ Lam F 𝒰, IsClosed (Q p) := by
    intro p hp
    have h := hunion {p} (Set.singleton_subset_iff.mpr hp)
    rwa [Set.biUnion_singleton] at h
  refine ⟨Q, hQc, ?_, ?_⟩
  · -- step 13
    intro 𝒮 h𝒮
    have h1 : ⋃₀ 𝒮 = ⋃ p ∈ {p | p ∈ Lam F 𝒰 ∧ Q p ∈ 𝒮}, Q p := by
      ext y
      simp only [Set.mem_sUnion, Set.mem_iUnion, Set.mem_ofPred_eq, exists_prop]
      constructor
      · rintro ⟨S, hS, hy⟩
        obtain ⟨p, hp, rfl⟩ := h𝒮 hS
        exact ⟨p, ⟨hp, hS⟩, hy⟩
      · rintro ⟨p, ⟨_, hS⟩, hy⟩
        exact ⟨_, hS, hy⟩
    have h2 : IsClosed (⋃₀ 𝒮) := by
      rw [h1]
      exact hunion _ fun p hp => hp.1
    rw [h2.closure_eq, Set.sUnion_eq_biUnion]
    refine Set.iUnion₂_congr fun S hS => ?_
    obtain ⟨p, hp, rfl⟩ := h𝒮 hS
    exact (hQc p hp).closure_eq.symm
  · intro p hp
    obtain ⟨hpU, hpN, hpc⟩ := hp
    refine ⟨?_, ?_, ?_⟩
    · -- step 10
      ext y
      constructor
      · rintro ⟨h | h, hyF⟩
        · exact h
        · exact absurd hyF h.1
      · rintro ⟨u, hu, rfl⟩
        exact ⟨Or.inl ⟨u, hu, rfl⟩, u.2⟩
    · exact Set.union_subset hpc fun y hy => (hP p hy).2
    · -- step 11
      rintro _ ⟨x, hx, rfl⟩
      have hUp := hUo _ hpU
      have hxκ : x.1 ∈ κ p.1 := (hκ2 _ hUp x).mpr hx
      have h4 := hW4 x.1 x.2 (κ p.1 ∩ p.2) ((hκ1 _ hUp).inter hpN)
        ⟨hxκ, hpc ⟨x, subset_closure hx, rfl⟩⟩
      refine mem_interior.mpr ⟨(closure (⋃ z ∈ Fᶜ \ (κ p.1 ∩ p.2), W z))ᶜ ∩ κ p.1, ?_,
        isClosed_closure.isOpen_compl.inter (hκ1 _ hUp), h4, hxκ⟩
      rintro y ⟨hy1, hy2⟩
      by_cases hyF : y ∈ F
      · exact Or.inl ⟨⟨y, hyF⟩, subset_closure ((hκ2 _ hUp ⟨y, hyF⟩).mp hy2), rfl⟩
      · exact Or.inr ⟨hyF, fun z hz hyz =>
          hy1 (subset_closure (Set.mem_iUnion₂.mpr ⟨z, hz, hyz⟩))⟩

/-- Ledger `L-0270`. Ledger dependencies: `Proj.L0007`, `Proj.L0013`, `Proj.L0037`,
`Proj.L0146`. -/
theorem L0270 : L0270.Stmt := by
  intro X _ hM3 F hF
  obtain ⟨S', hS1, hS2, hS3⟩ := L0270.aux_strat X hM3
  obtain ⟨H, hH1, hH2⟩ := L0270.aux_monotone_normal X S' hS1 hS2 hS3
  obtain ⟨κ, hκ1, hκ2, hκ3, hκ4⟩ := L0270.aux_kappa X hM3.1 H hH1 hH2 F hF
  obtain ⟨-, ⟨V, hV1, hV2, hV3⟩, -⟩ := L0146 X hM3
  obtain ⟨-, hT1, hT2⟩ := hS1 Fᶜ hF.isOpen_compl
  obtain ⟨E, hE0, hEo, hEF, hEc, hEi⟩ := L0270.aux_E X H hH1 F hF (S' Fᶜ)
    (fun n => (Set.subset_iUnion (fun k => closure (S' Fᶜ k)) n).trans hT2.symm.subset)
    hT1.subset
  obtain ⟨W, hW1, hW2, hW3, hW4⟩ :=
    L0270.aux_W X F V hV1 hV2 hV3 E hE0 hEo hEF hEc hEi
  have part2 := L0270.aux_Q X F W hW1 hW2 hW3 hW4 κ hκ1 hκ2 hκ3 hκ4
  refine ⟨⟨W, hW1, hW2, hW3, hW4⟩, part2, ?_⟩
  -- step 14
  obtain ⟨Q, hQ1, hQ2, hQ3⟩ := part2 {Set.univ}
    (by rintro _ rfl; exact isOpen_univ)
    (by
      intro 𝒜 h𝒜
      rcases Set.subset_singleton_iff_eq.mp h𝒜 with rfl | rfl <;> simp)
  refine ⟨Q '' Aux.L0270.Lam F {Set.univ}, ?_, hQ2, ?_, ?_⟩
  · rintro _ ⟨p, hp, rfl⟩
    exact hQ1 p hp
  · rintro _ ⟨p, hp, rfl⟩ x hx
    have hpu : p.1 = Set.univ := hp.1
    exact (hQ3 p hp).2.2 ⟨⟨x, hx⟩, hpu ▸ Set.mem_univ _, rfl⟩
  · intro N hN hFN
    have hp : (Set.univ, N) ∈ Aux.L0270.Lam F {Set.univ} := by
      refine ⟨rfl, hN, ?_⟩
      rintro _ ⟨x, _, rfl⟩
      exact hFN x.2
    exact ⟨_, ⟨_, hp, rfl⟩, (hQ3 _ hp).2.1⟩

end Proj
