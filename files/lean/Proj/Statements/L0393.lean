import Proj.Defs

/-!
# Statement of Lemma `L-0393`

This file states `Proj.L0393.Stmt`, corresponding to ledger lemma `L-0393`.

Recall that a family `𝒜 : Set (Set X)` is closure-preserving (`Proj.IsClosurePreserving`)
if for every subfamily `𝒜' ⊆ 𝒜`, `closure (⋃₀ 𝒜') = ⋃ A ∈ 𝒜', closure A`.

A topological space `X` has property (P) (`Proj.Aux.L0393.HasPropP X`) if for every open
set `O ⊆ X` and every point `p ∈ closure O \ O`, there exists a closure-preserving family
`ℬ₀` of closed subsets of `X` such that:
- for every open neighborhood `U` of `p`, there exists `B ∈ ℬ₀` with `p ∈ B` and `B ⊆ U`, and
- every `B ∈ ℬ₀` satisfies `B = closure (B ∩ O)`.

Let `X` be an `M₃` space (`X : Type`, per G0 decision; `X = ∅` allowed) with property (P),
`M ⊆ X` a closed subset such that `X \ M` is dense in `X` (`Dense Mᶜ`, equivalently
`closure Mᶜ = Set.univ`; `M = ∅` is allowed, and `M = X` is allowed only when `X = ∅`),
and `ℬ` a closure-preserving family of closed subsets of `M` (`ℬ = ∅` allowed; when
`M` is closed in `X`, a subset `B ⊆ M` is closed in `M` iff it is closed in `X`, and a
family `ℬ` of subsets of `M` is closure-preserving in `M` iff it is closure-preserving
in `X`).

Then there is an assignment `𝒲 : Set X → Set (Set X)` associating to each `B ∈ ℬ` a
family `𝒲 B` of closed subsets of `X` (values of `𝒲 B` for `B ∉ ℬ` are unconstrained)
such that:
- (i) `⋃ B ∈ ℬ, 𝒲 B` is closure-preserving in `X`;
- (ii) for all `B ∈ ℬ` and `W ∈ 𝒲 B`, `B ⊆ W` and
  `closure (interior W) ∩ M = W ∩ M` (with `closure` and `interior` taken in `X`);
- (iii) for all `B ∈ ℬ` and every open set `U ⊆ X` with `B ⊆ U`, there exists
  `W ∈ 𝒲 B` with `W ⊆ U`.

Ledger dependencies (to be used in the proof file): `Proj.L0007`, `Proj.L0013`,
`Proj.L0024`, `Proj.L0186`, `Proj.L0390`, `Proj.L0392`.
-/

namespace Proj

namespace Aux.L0393

/-- Property (P): for every open set `O` and every point `p ∈ closure O \ O`, there
exists a closure-preserving family `ℬ₀` of closed subsets of `X` such that:
1. for every open neighborhood `U` of `p`, there exists `B ∈ ℬ₀` with `p ∈ B` and
   `B ⊆ U`, and
2. every `B ∈ ℬ₀` satisfies `B = closure (B ∩ O)`. -/
def HasPropP (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ O : Set X, IsOpen O →
    ∀ p : X, p ∈ closure O \ O →
      ∃ ℬ₀ : Set (Set X),
        (∀ B ∈ ℬ₀, IsClosed B) ∧
        IsClosurePreserving ℬ₀ ∧
        (∀ U : Set X, IsOpen U → p ∈ U → ∃ B ∈ ℬ₀, p ∈ B ∧ B ⊆ U) ∧
        (∀ B ∈ ℬ₀, B = closure (B ∩ O))

end Aux.L0393

/-- Ledger `L-0393`: in an `M₃` space `X : Type` with property (P), given a closed set
`M` with `X \ M` dense (`Dense Mᶜ`, equivalently `closure Mᶜ = Set.univ`) and a
closure-preserving family `ℬ` of closed subsets of `M`, each `B ∈ ℬ` can be assigned a
family `𝒲 B` of closed subsets of `X` satisfying (i)–(iii). -/
abbrev L0393.Stmt : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsM3 X →
    Aux.L0393.HasPropP X →
      ∀ M : Set X, IsClosed M → Dense Mᶜ →
        ∀ ℬ : Set (Set X),
          (∀ B ∈ ℬ, B ⊆ M) →
          (∀ B ∈ ℬ, IsClosed B) →
          IsClosurePreserving ℬ →
            ∃ 𝒲 : Set X → Set (Set X),
              (∀ B ∈ ℬ, ∀ W ∈ 𝒲 B, IsClosed W) ∧
              IsClosurePreserving (⋃ B ∈ ℬ, 𝒲 B) ∧
              (∀ B ∈ ℬ, ∀ W ∈ 𝒲 B,
                B ⊆ W ∧ closure (interior W) ∩ M = W ∩ M) ∧
              (∀ B ∈ ℬ, ∀ U : Set X, IsOpen U → B ⊆ U →
                ∃ W ∈ 𝒲 B, W ⊆ U)

/-- Nonvacuity witness: the one-point compactification `Option ℕ` of discrete `ℕ` is an
`M₃` space with property (P) (even with a nonempty boundary `closure O \ O = {none}`),
`M = {none}` is a nonempty closed set with dense complement, and `ℬ = {{none}}` is a
nonempty closure-preserving family of closed subsets of `M`. -/
example : ∃ (X : Type) (_ : TopologicalSpace X) (M : Set X) (ℬ : Set (Set X)),
    IsM3 X ∧ Aux.L0393.HasPropP X ∧
    IsClosed M ∧ M.Nonempty ∧ Dense Mᶜ ∧
    ℬ.Nonempty ∧ (∀ B ∈ ℬ, B ⊆ M) ∧ (∀ B ∈ ℬ, IsClosed B) ∧
    IsClosurePreserving ℬ := by
  classical
  let τ : TopologicalSpace (Option ℕ) :=
    { IsOpen := fun U => none ∈ U → ({n : ℕ | some n ∉ U}).Finite
      isOpen_univ := fun _ => by simp
      isOpen_inter := fun s t hs ht hst => by
        have hsub : {n : ℕ | some n ∉ s ∩ t} ⊆
            {n : ℕ | some n ∉ s} ∪ {n : ℕ | some n ∉ t} := by
          intro n hn
          by_cases h1 : some n ∈ s
          · exact Or.inr fun h2 => hn ⟨h1, h2⟩
          · exact Or.inl h1
        exact ((hs hst.1).union (ht hst.2)).subset hsub
      isOpen_sUnion := fun S hS hmem => by
        rcases hmem with ⟨U, hU, hnone⟩
        exact (hS U hU hnone).subset fun n hn h => hn ⟨U, hU, h⟩ }
  let : TopologicalSpace (Option ℕ) := τ
  have hopen_iff : ∀ U : Set (Option ℕ), IsOpen U ↔ (none ∈ U → ({n : ℕ | some n ∉ U}).Finite) :=
    fun _ => Iff.rfl
  have hcl_iff : ∀ F : Set (Option ℕ), IsClosed F ↔ (none ∉ F → ({n : ℕ | some n ∈ F}).Finite) := by
    intro F
    rw [← isOpen_compl_iff, hopen_iff]
    simp [Set.mem_compl_iff]
  have hcl_of_none : ∀ {F : Set (Option ℕ)}, none ∈ F → IsClosed F := by
    intro F hnone
    rw [hcl_iff]
    exact fun h => absurd hnone h
  have hopen_of_not_none : ∀ {U : Set (Option ℕ)}, none ∉ U → IsOpen U := by
    intro U hnone
    rw [hopen_iff]
    exact fun h => absurd h hnone
  have hT1 : T1Space (Option ℕ) := by
    refine ⟨fun x => ?_⟩
    cases x with
    | none => exact hcl_of_none (Set.mem_singleton none)
    | some n =>
      rw [hcl_iff]
      intro _
      have : {m : ℕ | some m ∈ ({some n} : Set (Option ℕ))} = {n} := by
        ext m; simp
      rw [this]
      exact Set.finite_singleton n
  have hM3 : IsM3 (Option ℕ) := by
    refine ⟨hT1, fun U k => if none ∈ U then U else U ∩ {x : Option ℕ | ∃ n ≤ k, x = some n},
      ?_, ?_⟩
    · intro U hU
      by_cases hnone : none ∈ U
      · have hclU : IsClosed U := hcl_of_none hnone
        simp only [ite_eq_left hnone]
        exact ⟨fun _ => hU, (Set.iUnion_const U).symm,
          by rw [hclU.closure_eq, Set.iUnion_const]⟩
      · simp only [ite_eq_right hnone]
        have hScl : ∀ k : ℕ, IsClosed (U ∩ {x : Option ℕ | ∃ n ≤ k, x = some n}) := by
          intro k
          rw [hcl_iff]
          intro _
          refine (Set.finite_le_nat k).subset ?_
          intro n hn
          rcases hn.2 with ⟨m, hm, heq⟩
          cases heq
          exact hm
        have hSopen : ∀ k : ℕ, IsOpen (U ∩ {x : Option ℕ | ∃ n ≤ k, x = some n}) := by
          intro k
          exact hopen_of_not_none fun h => hnone h.1
        have hunion : U = ⋃ k : ℕ, U ∩ {x : Option ℕ | ∃ n ≤ k, x = some n} := by
          ext x
          cases x with
          | none => simp [hnone]
          | some n =>
            simp only [Set.mem_iUnion, Set.mem_inter_iff, Set.mem_ofPred_eq, Option.some.injEq]
            constructor
            · intro hx; exact ⟨n, hx, n, le_rfl, rfl⟩
            · rintro ⟨_, hx, _⟩; exact hx
        refine ⟨hSopen, hunion, ?_⟩
        conv_lhs => rw [hunion]
        exact Set.iUnion_congr fun k => (hScl k).closure_eq.symm
    · intro U V _ _ hUV k
      by_cases hU : none ∈ U
      · have hV : none ∈ V := hUV hU
        simpa [ite_eq_left hU, ite_eq_left hV] using hUV
      · by_cases hV : none ∈ V
        · simp only [ite_eq_right hU, ite_eq_left hV]
          exact Set.inter_subset_left.trans hUV
        · simp only [ite_eq_right hU, ite_eq_right hV]
          exact Set.inter_subset_inter_left _ hUV
  have hP : Aux.L0393.HasPropP (Option ℕ) := by
    intro O hO p hp
    have hp_none : p = none := by
      cases p with
      | none => rfl
      | some n =>
        exfalso
        have hopen_s : IsOpen ({some n} : Set (Option ℕ)) := hopen_of_not_none (by simp)
        rcases mem_closure_iff.mp hp.1 {some n} hopen_s rfl with ⟨y, hy1, hy2⟩
        rw [Set.mem_singleton_iff.mp hy1] at hy2
        exact hp.2 hy2
    subst hp_none
    let B : ℕ → Set (Option ℕ) := fun k => {none} ∪ {x : Option ℕ | ∃ n ≥ k, x = some n ∧ x ∈ O}
    let ℬ₀ : Set (Set (Option ℕ)) := Set.range B
    have hBcl : ∀ k : ℕ, IsClosed (B k) := fun k => hcl_of_none (Or.inl rfl)
    refine ⟨ℬ₀, ?_, ?_, ?_, ?_⟩
    · rintro _ ⟨k, rfl⟩
      exact hBcl k
    · intro 𝒜' h𝒜'
      by_cases hne : 𝒜'.Nonempty
      · have hex : ∃ k : ℕ, B k ∈ 𝒜' := by
          rcases hne with ⟨A, hA⟩
          rcases h𝒜' hA with ⟨k, rfl⟩
          exact ⟨k, hA⟩
        let k₀ := Nat.find hex
        have hk₀ : B k₀ ∈ 𝒜' := Nat.find_spec hex
        have hsub : ∀ A ∈ 𝒜', A ⊆ B k₀ := by
          intro A hA
          rcases h𝒜' hA with ⟨k, rfl⟩
          have hle : k₀ ≤ k := Nat.find_min' hex hA
          rintro x (rfl | ⟨n, hn, rfl, hxO⟩)
          · exact Or.inl rfl
          · exact Or.inr ⟨n, hle.trans hn, rfl, hxO⟩
        have heq : ⋃₀ 𝒜' = B k₀ :=
          Set.Subset.antisymm (Set.sUnion_subset hsub) (Set.subset_sUnion_of_mem hk₀)
        rw [heq, (hBcl k₀).closure_eq]
        apply Set.Subset.antisymm
        · exact fun x hx => Set.mem_biUnion hk₀ (by rwa [(hBcl k₀).closure_eq])
        · exact Set.iUnion₂_subset fun A hA => by
            rcases h𝒜' hA with ⟨k, rfl⟩
            rw [(hBcl k).closure_eq]
            exact hsub _ hA
      · rw [Set.not_nonempty_iff_eq_empty.mp hne]
        simp
    · intro U hU hnoneU
      have hfin : ({n : ℕ | some n ∉ U}).Finite := (hopen_iff U).mp hU hnoneU
      obtain ⟨N, hN⟩ := hfin.bddAbove
      refine ⟨B (N + 1), ⟨N + 1, rfl⟩, Or.inl rfl, ?_⟩
      rintro x (rfl | ⟨n, hn, rfl, _⟩)
      · exact hnoneU
      · by_contra hnot
        have hle : n ≤ N := hN hnot
        omega
    · rintro _ ⟨k, rfl⟩
      apply Set.Subset.antisymm
      · rintro x (rfl | ⟨n, hn, rfl, hxO⟩)
        · refine mem_closure_iff.mpr fun V hV hnoneV => ?_
          have hfin : ({n : ℕ | some n ∉ V}).Finite := (hopen_iff V).mp hV hnoneV
          let W : Set (Option ℕ) := V \ {x : Option ℕ | ∃ n < k, x = some n}
          have hWopen : IsOpen W := by
            rw [hopen_iff]
            intro hnoneW
            have hsubW : {n : ℕ | some n ∉ W} ⊆
                {n : ℕ | some n ∉ V} ∪ Set.Iio k := by
              intro n hn
              by_cases hV' : some n ∈ V
              · right
                by_contra hlt
                exact hn ⟨hV', by rintro ⟨m, hm, heq⟩; cases heq; exact hlt hm⟩
              · exact Or.inl hV'
            exact (hfin.union (Set.finite_Iio k)).subset hsubW
          have hnoneW : none ∈ W := ⟨hnoneV, by rintro ⟨_, _, h⟩; cases h⟩
          rcases mem_closure_iff.mp hp.1 W hWopen hnoneW with ⟨y, hyW, hyO⟩
          cases y with
          | none => exact absurd hyO hp.2
          | some n =>
            have hge : n ≥ k := by
              by_contra hlt
              exact hyW.2 ⟨n, Nat.lt_of_not_ge hlt, rfl⟩
            exact ⟨some n, hyW.1, Or.inr ⟨n, hge, rfl, hyO⟩, hyO⟩
        · exact subset_closure ⟨Or.inr ⟨n, hn, rfl, hxO⟩, hxO⟩
      · exact closure_minimal Set.inter_subset_left (hBcl k)
  refine ⟨Option ℕ, τ, {none}, {{none}}, hM3, hP,
    hcl_of_none (Set.mem_singleton none), Set.singleton_nonempty none, ?_,
    Set.singleton_nonempty _, ?_, ?_, ?_⟩
  · intro x
    cases x with
    | some n => exact subset_closure (by simp)
    | none =>
      refine mem_closure_iff.mpr fun U hU hnoneU => ?_
      have hfin : ({n : ℕ | some n ∉ U}).Finite := (hopen_iff U).mp hU hnoneU
      obtain ⟨N, hN⟩ := hfin.bddAbove
      have hmem : some (N + 1) ∈ U := by
        by_contra hnot
        have hle : N + 1 ≤ N := hN hnot
        omega
      exact ⟨some (N + 1), hmem, by simp⟩
  · rintro B rfl
    exact subset_rfl
  · rintro B rfl
    exact hcl_of_none (Set.mem_singleton none)
  · intro 𝒜' h
    rcases Set.subset_singleton_iff_eq.mp h with rfl | rfl <;> simp

end Proj
