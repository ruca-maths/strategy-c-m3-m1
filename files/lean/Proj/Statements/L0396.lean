import Proj.Statements.L0393

/-!
# Statement of Lemma `L-0396`

This file states `Proj.L0396.Stmt`, corresponding to ledger lemma `L-0396` (`C-R30-07`).

Recall that a family `𝒜 : Set (Set X)` is closure-preserving (`Proj.IsClosurePreserving`)
if for every subfamily `𝒜' ⊆ 𝒜`, `closure (⋃₀ 𝒜') = ⋃ A ∈ 𝒜', closure A`.

Property (P) is `Proj.Aux.L0393.HasPropP X`, borrowed from `Proj.Statements.L0393`: for
every open set `O ⊆ X` and every point `p ∈ closure O \ O`, there exists a
closure-preserving family `ℬ₀` of closed subsets of `X` such that every open neighborhood
`U` of `p` admits `B ∈ ℬ₀` with `p ∈ B ⊆ U`, and every `B ∈ ℬ₀` satisfies
`B = closure (B ∩ O)`.

Let `X` be an `M₃` space (`X : Type`, per G0 decision; `X = ∅` allowed) with property (P),
and let `Xseq : ℕ → Set X` be a partition of `X` (empty terms allowed; `0`-indexed,
equivalent to `{X(n)}_{n ≥ 1}` via the shift `n ↦ n + 1`) such that for every `n : ℕ`,
`X_≤n := ⋃ t ≤ n, Xseq t` is closed and `Xseq n ⊆ closure (X \ X_≤n)` (written
`closure (⋃ t ≤ n, Xseq t)ᶜ`). Let `ℬ` be a closure-preserving family of closed subsets
of `X` (`ℬ = ∅` and `∅ ∈ ℬ` allowed).

Then there is an assignment `𝒲 : Set X → Set (Set X)` associating to each `B ∈ ℬ` a
family `𝒲 B` of subsets of `X` (values of `𝒲 B` for `B ∉ ℬ` are unconstrained) such that:
- (i) every member of `⋃ B ∈ ℬ, 𝒲 B` is regular closed (`W = closure (interior W)`,
  which implies `IsClosed W`), and `⋃ B ∈ ℬ, 𝒲 B` is closure-preserving in `X`;
- (ii) for all `B ∈ ℬ` and `W ∈ 𝒲 B`, `B ⊆ interior W`;
- (iii) for all `B ∈ ℬ` and every open set `U ⊆ X` with `B ⊆ U`, there exists
  `W ∈ 𝒲 B` with `W ⊆ U`.

Ledger dependencies (for the proof file): `L-0391`, `L-0392`, `L-0395`.
-/

namespace Proj

/-- Ledger `L-0396`: in an `M₃` space `X : Type` with property (P) admitting a partition
`Xseq : ℕ → Set X` (`0`-indexed) such that each `⋃ t ≤ n, Xseq t` is closed and
`Xseq n ⊆ closure (⋃ t ≤ n, Xseq t)ᶜ`, every closure-preserving family `ℬ` of closed
subsets of `X` admits an assignment `𝒲 : Set X → Set (Set X)` satisfying (i)–(iii). -/
abbrev L0396.Stmt : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsM3 X →
    Aux.L0393.HasPropP X →
      ∀ Xseq : ℕ → Set X,
        (⋃ n : ℕ, Xseq n) = Set.univ →
        Pairwise (fun i j => Disjoint (Xseq i) (Xseq j)) →
        (∀ n : ℕ, IsClosed (⋃ t ≤ n, Xseq t)) →
        (∀ n : ℕ, Xseq n ⊆ closure (⋃ t ≤ n, Xseq t)ᶜ) →
          ∀ ℬ : Set (Set X),
            (∀ B ∈ ℬ, IsClosed B) →
            IsClosurePreserving ℬ →
              ∃ 𝒲 : Set X → Set (Set X),
                (∀ B ∈ ℬ, ∀ W ∈ 𝒲 B, W = closure (interior W)) ∧
                IsClosurePreserving (⋃ B ∈ ℬ, 𝒲 B) ∧
                (∀ B ∈ ℬ, ∀ W ∈ 𝒲 B, B ⊆ interior W) ∧
                (∀ B ∈ ℬ, ∀ U : Set X, IsOpen U → B ⊆ U →
                  ∃ W ∈ 𝒲 B, W ⊆ U)

/-- Nonvacuity witness: `ℕ` endowed with the `2`-adic topology (open sets are unions of
congruence classes `m ≡ n [MOD 2^k]`) is a nonempty `M₃` space with property (P),
`Xseq n = {n}` is a partition into nonempty singletons satisfying all hypotheses, and
`ℬ = {{0}, Set.univ}` is a nonempty closure-preserving family of closed sets. -/
example : ∃ (X : Type) (_ : TopologicalSpace X) (Xseq : ℕ → Set X) (ℬ : Set (Set X)),
    IsM3 X ∧ Aux.L0393.HasPropP X ∧
    (⋃ n : ℕ, Xseq n) = Set.univ ∧
    Pairwise (fun i j => Disjoint (Xseq i) (Xseq j)) ∧
    (∀ n : ℕ, (Xseq n).Nonempty) ∧
    (∀ n : ℕ, IsClosed (⋃ t ≤ n, Xseq t)) ∧
    (∀ n : ℕ, Xseq n ⊆ closure (⋃ t ≤ n, Xseq t)ᶜ) ∧
    ℬ.Nonempty ∧ (∀ B ∈ ℬ, IsClosed B) ∧ IsClosurePreserving ℬ := by
  classical
  have hmod_dvd : ∀ {a b k₁ k₂ : ℕ}, k₁ ≤ k₂ →
      a % 2 ^ k₂ = b % 2 ^ k₂ → a % 2 ^ k₁ = b % 2 ^ k₁ := by
    intro a b k₁ k₂ hle hm
    have hd := Nat.pow_dvd_pow 2 hle
    rw [← Nat.mod_mod_of_dvd a hd, ← Nat.mod_mod_of_dvd b hd, hm]
  let τ : TopologicalSpace ℕ :=
    { IsOpen := fun U => ∀ n ∈ U, ∃ k : ℕ, ∀ m : ℕ, m % 2 ^ k = n % 2 ^ k → m ∈ U
      isOpen_univ := fun _ _ => ⟨0, fun _ _ => Set.mem_univ _⟩
      isOpen_inter := fun s t hs ht n hn => by
        rcases hs n hn.1 with ⟨k₁, hk₁⟩
        rcases ht n hn.2 with ⟨k₂, hk₂⟩
        exact ⟨max k₁ k₂, fun m hm =>
          ⟨hk₁ m (hmod_dvd (le_max_left k₁ k₂) hm), hk₂ m (hmod_dvd (le_max_right k₁ k₂) hm)⟩⟩
      isOpen_sUnion := fun S hS n hn => by
        rcases hn with ⟨U, hU, hnU⟩
        rcases hS U hU n hnU with ⟨k, hk⟩
        exact ⟨k, fun m hm => ⟨U, hU, hk m hm⟩⟩ }
  let : TopologicalSpace ℕ := τ
  have hopen_iff : ∀ U : Set ℕ,
      IsOpen U ↔ ∀ n ∈ U, ∃ k : ℕ, ∀ m : ℕ, m % 2 ^ k = n % 2 ^ k → m ∈ U :=
    fun _ => Iff.rfl
  let C : ℕ → ℕ → Set ℕ := fun n k => {m : ℕ | m % 2 ^ k = n % 2 ^ k}
  have hC_mem : ∀ n k : ℕ, n ∈ C n k := fun _ _ => rfl
  have hC_open : ∀ n k : ℕ, IsOpen (C n k) := fun n k m hm =>
    ⟨k, fun j hj => hj.trans hm⟩
  have hC_closed : ∀ n k : ℕ, IsClosed (C n k) := fun n k => by
    rw [← isOpen_compl_iff]
    intro m hm
    exact ⟨k, fun j hj hmem => hm (hj.symm.trans hmem)⟩
  have hC_anti : ∀ n {k₁ k₂ : ℕ}, k₁ ≤ k₂ → C n k₂ ⊆ C n k₁ := fun _ {_ _} hle _ hm =>
    hmod_dvd hle hm
  have hT1 : T1Space ℕ := by
    refine ⟨fun n => ?_⟩
    rw [← isOpen_compl_iff]
    intro m hm
    refine ⟨max m n + 1, fun j hj hjn => ?_⟩
    rw [Set.mem_singleton_iff] at hjn
    subst j
    have hm_lt : m < 2 ^ (max m n + 1) :=
      lt_of_lt_of_le Nat.lt_two_pow_self (Nat.pow_le_pow_right (by omega) (by omega))
    have hn_lt : n < 2 ^ (max m n + 1) :=
      lt_of_lt_of_le Nat.lt_two_pow_self (Nat.pow_le_pow_right (by omega) (by omega))
    rw [Nat.mod_eq_of_lt hn_lt, Nat.mod_eq_of_lt hm_lt] at hj
    exact hm hj.symm
  have hM3 : IsM3 ℕ := by
    refine ⟨hT1, fun U k => {n : ℕ | C n k ⊆ U}, ?_, ?_⟩
    · intro U hU
      have hS_clopen : ∀ k : ℕ, IsOpen {n : ℕ | C n k ⊆ U} ∧ IsClosed {n : ℕ | C n k ⊆ U} := by
        intro k
        refine ⟨fun n hn => ⟨k, fun m hm j hj => hn (hj.trans hm)⟩, ?_⟩
        rw [← isOpen_compl_iff]
        intro n hn
        refine ⟨k, fun m hm hsub => hn fun j hj => hsub (hj.trans hm.symm)⟩
      have hunion : U = ⋃ k : ℕ, {n : ℕ | C n k ⊆ U} := by
        ext n
        constructor
        · intro hn
          rcases (hopen_iff U).mp hU n hn with ⟨k, hk⟩
          exact Set.mem_iUnion.mpr ⟨k, hk⟩
        · intro hn
          rcases Set.mem_iUnion.mp hn with ⟨k, hk⟩
          exact hk (hC_mem n k)
      refine ⟨fun k => (hS_clopen k).1, hunion, ?_⟩
      conv_lhs => rw [hunion]
      exact Set.iUnion_congr fun k => (hS_clopen k).2.closure_eq.symm
    · intro U V _ _ hUV k n hn
      exact hn.trans hUV
  have hP : Aux.L0393.HasPropP ℕ := by
    intro O hO p hp
    let B : ℕ → Set ℕ := fun k => closure (O ∩ C p k)
    let ℬ₀ : Set (Set ℕ) := Set.range B
    refine ⟨ℬ₀, ?_, ?_, ?_, ?_⟩
    · rintro _ ⟨k, rfl⟩
      exact isClosed_closure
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
          exact closure_mono (Set.inter_subset_inter_right O (hC_anti p (Nat.find_min' hex hA)))
        have heq : ⋃₀ 𝒜' = B k₀ :=
          Set.Subset.antisymm (Set.sUnion_subset hsub) (Set.subset_sUnion_of_mem hk₀)
        rw [heq, isClosed_closure.closure_eq]
        apply Set.Subset.antisymm
        · exact fun x hx => Set.mem_biUnion hk₀ (by rwa [isClosed_closure.closure_eq])
        · exact Set.iUnion₂_subset fun A hA => by
            rcases h𝒜' hA with ⟨k, rfl⟩
            rw [isClosed_closure.closure_eq]
            exact hsub _ hA
      · rw [Set.not_nonempty_iff_eq_empty.mp hne]
        simp
    · intro U hU hpU
      rcases (hopen_iff U).mp hU p hpU with ⟨k, hk⟩
      refine ⟨B k, ⟨k, rfl⟩, ?_, ?_⟩
      · refine mem_closure_iff.mpr fun V hV hpV => ?_
        rcases mem_closure_iff.mp hp.1 (V ∩ C p k) (hV.inter (hC_open p k))
          ⟨hpV, hC_mem p k⟩ with ⟨y, ⟨hyV, hyC⟩, hyO⟩
        exact ⟨y, hyV, hyO, hyC⟩
      · exact (closure_minimal Set.inter_subset_right (hC_closed p k)).trans hk
    · rintro _ ⟨k, rfl⟩
      apply Set.Subset.antisymm
      · exact closure_mono fun y hy => ⟨subset_closure hy, hy.1⟩
      · exact closure_minimal Set.inter_subset_left isClosed_closure
  refine ⟨ℕ, τ, fun n => {n}, {{0}, Set.univ}, hM3, hP, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · ext n
    simp
  · intro i j hij
    exact Set.disjoint_singleton.mpr hij
  · intro n
    exact Set.singleton_nonempty n
  · intro n
    have h := isClosed_biUnion_finset (s := Finset.Iic n)
      fun (t : ℕ) _ => isClosed_singleton (x := t)
    simpa [Finset.mem_Iic] using h
  · intro n x hx
    rw [Set.mem_singleton_iff] at hx
    subst x
    refine mem_closure_iff.mpr fun U hU hnU => ?_
    rcases (hopen_iff U).mp hU n hnU with ⟨k, hk⟩
    let m : ℕ := n + 2 ^ (n + k)
    refine ⟨m, hk m ?_, ?_⟩
    · have hd : 2 ^ k ∣ 2 ^ (n + k) := Nat.pow_dvd_pow 2 (Nat.le_add_left k n)
      change (n + 2 ^ (n + k)) % 2 ^ k = n % 2 ^ k
      rw [Nat.add_mod, Nat.dvd_iff_mod_eq_zero.mp hd, add_zero, Nat.mod_mod]
    · intro hm
      simp only [Set.mem_iUnion, Set.mem_singleton_iff] at hm
      rcases hm with ⟨t, ht, hmt⟩
      have : n < 2 ^ (n + k) :=
        lt_of_lt_of_le Nat.lt_two_pow_self (Nat.pow_le_pow_right (by omega) (Nat.le_add_right n k))
      omega
  · exact ⟨{0}, Or.inl rfl⟩
  · rintro B (rfl | rfl)
    · exact isClosed_singleton
    · exact isClosed_univ
  · intro 𝒜' h
    rw [Set.sUnion_eq_biUnion]
    exact ((Set.toFinite _).subset h).closure_biUnion (fun A => A)

end Proj
