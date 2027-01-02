import Proj.Statements.L0022
import Proj.Lemmas.L0002
import Proj.Lemmas.L0003
import Proj.Lemmas.L0013
import Proj.Lemmas.L0024

/-!
# Proof of Lemma `L-0022` (σ-Discrete `M₃` Spaces with CP Neighborhood Bases are `M₁`)

Formalizes ledger lemma `L-0022` (depends on: `Proj.L0002`, `Proj.L0003`, `Proj.L0013`,
and `Proj.L0024` for the discrete open expansion of step 5).
-/

namespace Proj

/-- A set in which every point is isolated by an open set is discrete. -/
private lemma L0022_discrete_of_forall {X : Type*} [TopologicalSpace X] {F : Set X}
    (h : ∀ z ∈ F, ∃ O : Set X, IsOpen O ∧ z ∈ O ∧ O ∩ F ⊆ {z}) : DiscreteTopology ↥F := by
  rw [discreteTopology_iff_isOpen_singleton]
  rintro ⟨z, hz⟩
  obtain ⟨O, hO, hzO, hsub⟩ := h z hz
  refine isOpen_induced_iff.mpr ⟨O, hO, ?_⟩
  ext ⟨y, hy⟩
  constructor
  · intro hyO
    exact Subtype.ext (hsub ⟨hyO, hy⟩)
  · intro hyz
    have hyz' : y = z := congrArg Subtype.val hyz
    subst hyz'
    exact hzO

/-- A closed discrete set is locally contained in a singleton. -/
private lemma L0022_local_singleton {X : Type*} [TopologicalSpace X] {F : Set X}
    (hF : IsClosed F) (hd : DiscreteTopology ↥F) (z : X) :
    ∃ O : Set X, IsOpen O ∧ z ∈ O ∧ O ∩ F ⊆ {z} := by
  by_cases hz : z ∈ F
  · obtain ⟨O, hO, hOF⟩ := isOpen_inter_eq_singleton_of_mem_discrete ⟨hd⟩ hz
    have hzO : z ∈ O ∩ F := hOF ▸ Set.mem_singleton z
    exact ⟨O, hO, hzO.1, hOF.subset⟩
  · exact ⟨Fᶜ, hF.isOpen_compl, hz, fun y hy => absurd hy.2 hy.1⟩

/-- Step 1, second half: closed discrete sets correspond to discrete closed families of
singletons. -/
private lemma L0022_closed_discrete_iff {X : Type*} [TopologicalSpace X] [T1Space X]
    (F : Set X) : (IsClosed F ∧ DiscreteTopology ↥F) ↔
      Aux.L0023.IsDiscreteClosedFamily {A : Set X | ∃ y ∈ F, A = {y}} := by
  constructor
  · rintro ⟨hF, hd⟩
    refine ⟨?_, fun z => ?_⟩
    · rintro A ⟨y, -, rfl⟩
      exact isClosed_singleton
    · obtain ⟨O, hO, hzO, hsub⟩ := L0022_local_singleton hF hd z
      refine ⟨O, hO, hzO, ?_⟩
      rintro A ⟨⟨a, ha, rfl⟩, x, hxO, hxa⟩ B ⟨⟨b, hb, rfl⟩, y, hyO, hyb⟩
      obtain rfl : x = a := hxa
      obtain rfl : y = b := hyb
      have hx : x = z := hsub ⟨hxO, ha⟩
      have hy : y = z := hsub ⟨hyO, hb⟩
      rw [hx, hy]
  · rintro ⟨-, h⟩
    have key : ∀ z : X, ∃ O : Set X, IsOpen O ∧ z ∈ O ∧
        ∀ a ∈ O ∩ F, ∀ b ∈ O ∩ F, a = b := by
      intro z
      obtain ⟨O, hO, hzO, hs⟩ := h z
      refine ⟨O, hO, hzO, fun a ha b hb => ?_⟩
      exact Set.singleton_injective
        (hs ⟨⟨a, ha.2, rfl⟩, a, ha.1, rfl⟩ ⟨⟨b, hb.2, rfl⟩, b, hb.1, rfl⟩)
    constructor
    · rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
      intro z hz
      obtain ⟨O, hO, hzO, hs⟩ := key z
      by_cases hne : (O ∩ F).Nonempty
      · obtain ⟨y, hy⟩ := hne
        refine ⟨O \ {y}, fun x hx hxF => hx.2 (hs x ⟨hx.1, hxF⟩ y hy),
          hO.sdiff isClosed_singleton, hzO, ?_⟩
        rintro rfl
        exact hz hy.2
      · exact ⟨O, fun x hx hxF => hne ⟨x, hx, hxF⟩, hO, hzO⟩
    · refine L0022_discrete_of_forall fun z hz => ?_
      obtain ⟨O, hO, hzO, hs⟩ := key z
      exact ⟨O, hO, hzO, fun a ha => hs a ha z ⟨hzO, hz⟩⟩

/-- A countable union of σ-closed-discrete sets is σ-closed-discrete. -/
private lemma L0022_iUnion {X : Type*} [TopologicalSpace X] {S : ℕ → Set X}
    (h : ∀ k, Aux.L0022.IsSigmaClosedDiscrete (S k)) :
    Aux.L0022.IsSigmaClosedDiscrete (⋃ k, S k) := by
  choose F hF hS using h
  refine ⟨fun n => F n.unpair.1 n.unpair.2, fun n => hF _ _, ?_⟩
  ext x
  simp only [hS, Set.mem_iUnion]
  constructor
  · rintro ⟨k, m, hx⟩
    exact ⟨Nat.pair k m, by simpa using hx⟩
  · rintro ⟨n, hx⟩
    exact ⟨_, _, hx⟩

/-- Step 1: in a T₁ space whose open sets are `F_σ`, a discrete subset is
σ-closed-discrete. -/
private lemma L0022_of_discrete {X : Type*} [TopologicalSpace X] [T1Space X]
    (hFσ : ∀ U : Set X, IsOpen U →
      ∃ F : ℕ → Set X, (∀ n : ℕ, IsClosed (F n)) ∧ U = ⋃ n : ℕ, F n)
    {D : Set X} (hD : DiscreteTopology ↥D) : Aux.L0022.IsSigmaClosedDiscrete D := by
  have h : ∀ x : D, ∃ U : Set X, IsOpen U ∧ U ∩ D = {(x : X)} := fun x =>
    isOpen_inter_eq_singleton_of_mem_discrete ⟨hD⟩ x.2
  choose U hU hUD using h
  have hmem : ∀ x : D, (x : X) ∈ U x := fun x =>
    ((hUD x).symm ▸ Set.mem_singleton (x : X) : (x : X) ∈ U x ∩ D).1
  obtain ⟨E, hE, hEU⟩ := hFσ (⋃ x, U x) (isOpen_iUnion hU)
  have hV : IsOpen (⋃ x : D, U x \ {(x : X)}) :=
    isOpen_iUnion fun x => (hU x).sdiff isClosed_singleton
  have heq : ∀ m, E m ∩ D = E m ∩ (⋃ x : D, U x \ {(x : X)})ᶜ := by
    intro m
    ext y
    refine and_congr_right fun hyE => ⟨fun hyD hy => ?_, fun hy => ?_⟩
    · obtain ⟨x, hyx, hne⟩ := Set.mem_iUnion.mp hy
      exact hne ((hUD x).subset ⟨hyx, hyD⟩)
    · have hyU : y ∈ ⋃ x, U x := hEU ▸ Set.mem_iUnion.mpr ⟨m, hyE⟩
      obtain ⟨x, hyx⟩ := Set.mem_iUnion.mp hyU
      by_contra hyD
      refine hy (Set.mem_iUnion.mpr ⟨x, hyx, ?_⟩)
      rintro rfl
      exact hyD x.2
  refine ⟨fun m => E m ∩ D, fun m => ⟨?_, ?_⟩, ?_⟩
  · dsimp only
    rw [heq m]
    exact (hE m).inter hV.isClosed_compl
  · exact DiscreteTopology.of_subset hD Set.inter_subset_right
  · rw [← Set.iUnion_inter, ← hEU]
    exact (Set.inter_eq_right.mpr fun x hx => Set.mem_iUnion.mpr ⟨⟨x, hx⟩, hmem ⟨x, hx⟩⟩).symm

/-- Step 2: the set of isolated points of an `M₃` space is σ-closed-discrete. -/
private lemma L0022_isolated {X : Type} [TopologicalSpace X] (hM3 : IsM3 X) :
    Aux.L0022.IsSigmaClosedDiscrete (Aux.L0022.isolatedPoints X) := by
  obtain ⟨S, hS, -, -⟩ := L0003 X hM3
  have hI : IsOpen (Aux.L0022.isolatedPoints X) := by
    rw [isOpen_iff_forall_mem_open]
    intro x hx
    refine ⟨{x}, ?_, hx, rfl⟩
    rintro y rfl
    exact hx
  have hU := (hS _ hI).2.2
  refine ⟨fun n => closure (S (Aux.L0022.isolatedPoints X) n),
    fun n => ⟨isClosed_closure, L0022_discrete_of_forall fun z hz => ?_⟩, hU⟩
  have hzI : z ∈ Aux.L0022.isolatedPoints X := by
    rw [hU]
    exact Set.mem_iUnion.mpr ⟨n, hz⟩
  exact ⟨{z}, hzI, rfl, Set.inter_subset_left⟩

/-- A point with a countably generated neighborhood filter has a CP open neighborhood
base. -/
private lemma L0022_exists_cpOpenNbhdBase {X : Type*} [TopologicalSpace X]
    {p : X} (h : (nhds p).IsCountablyGenerated) :
    ∃ 𝒰 : Set (Set X), Aux.L0074.IsCPOpenNbhdBase p 𝒰 := by
  obtain ⟨V, hV⟩ := (nhds p).exists_antitone_basis
  have hanti : Antitone fun n => interior (V n) := fun m n hmn => interior_mono (hV.2 hmn)
  refine ⟨Set.range fun n => interior (V n), ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨n, rfl⟩
    exact isOpen_interior
  · intro 𝒜' h𝒜'
    apply Set.Subset.antisymm
    · intro x hx
      by_cases hall : ∀ n, x ∈ closure (interior (V n))
      · obtain ⟨y, A, hA, -⟩ := closure_nonempty_iff.mp ⟨x, hx⟩
        obtain ⟨n, rfl⟩ := h𝒜' hA
        exact Set.mem_iUnion₂.mpr ⟨_, hA, hall n⟩
      · push Not at hall
        obtain ⟨m, hm⟩ := hall
        have hfin : ({A ∈ 𝒜' | ∃ n < m, interior (V n) = A}).Finite :=
          ((Set.finite_lt_nat m).image fun n => interior (V n)).subset
            fun A hA => hA.2
        have hsub : ⋃₀ 𝒜' ⊆
            (⋃ A ∈ {A ∈ 𝒜' | ∃ n < m, interior (V n) = A}, A) ∪ interior (V m) := by
          rintro y ⟨A, hA, hy⟩
          obtain ⟨n, rfl⟩ := h𝒜' hA
          rcases lt_or_ge n m with hn | hn
          · exact Or.inl (Set.mem_iUnion₂.mpr ⟨_, ⟨hA, n, hn, rfl⟩, hy⟩)
          · exact Or.inr (hanti hn hy)
        have hx' := closure_mono hsub hx
        rw [closure_union, hfin.closure_biUnion] at hx'
        rcases hx' with hx' | hx'
        · obtain ⟨A, hA, hxA⟩ := Set.mem_iUnion₂.mp hx'
          exact Set.mem_iUnion₂.mpr ⟨A, hA.1, hxA⟩
        · exact absurd hx' hm
    · exact Set.iUnion₂_subset fun A hA => closure_mono (Set.subset_sUnion_of_mem hA)
  · rintro _ ⟨n, rfl⟩
    exact mem_interior_iff_mem_nhds.mpr (hV.1.mem_of_mem trivial)
  · intro O hO hp
    obtain ⟨n, -, hn⟩ := hV.1.mem_iff.mp (hO.mem_nhds hp)
    exact ⟨_, ⟨n, rfl⟩, interior_subset.trans hn⟩

/-- Step 6: subfamilies of CP families `𝒰 y`, each supported in a member `W y` of a discrete
family, have a closure-preserving union. -/
private lemma L0022_cp_of_discrete {X ι : Type*} [TopologicalSpace X] {W : ι → Set X}
    (hW : ∀ z : X, ∃ O : Set X, IsOpen O ∧ z ∈ O ∧ {y : ι | (O ∩ W y).Nonempty}.Subsingleton)
    {𝒰 : ι → Set (Set X)} (h𝒰 : ∀ y, IsClosurePreserving (𝒰 y)) :
    IsClosurePreserving {B : Set X | ∃ y, B ∈ 𝒰 y ∧ B ⊆ W y} := by
  intro 𝒜 h𝒜
  refine Set.Subset.antisymm (fun z hz => ?_)
    (Set.iUnion₂_subset fun A hA => closure_mono (Set.subset_sUnion_of_mem hA))
  obtain ⟨O, hO, hzO, hs⟩ := hW z
  obtain ⟨x, hxO, A, hA, hxA⟩ := mem_closure_iff.mp hz O hO hzO
  obtain ⟨y, -, hAW⟩ := h𝒜 hA
  have hz' : z ∈ closure (⋃₀ (𝒜 ∩ 𝒰 y)) := by
    rw [mem_closure_iff]
    intro Q hQ hzQ
    obtain ⟨t, ⟨htQ, htO⟩, B, hB, htB⟩ := mem_closure_iff.mp hz (Q ∩ O) (hQ.inter hO) ⟨hzQ, hzO⟩
    obtain ⟨y', hB', hBW⟩ := h𝒜 hB
    obtain rfl : y' = y := hs ⟨t, htO, hBW htB⟩ ⟨x, hxO, hAW hxA⟩
    exact ⟨t, htQ, B, ⟨hB, hB'⟩, htB⟩
  rw [h𝒰 y _ Set.inter_subset_right] at hz'
  obtain ⟨B, hB, hzB⟩ := Set.mem_iUnion₂.mp hz'
  exact Set.mem_iUnion₂.mpr ⟨B, hB.1, hzB⟩

/-- Steps 5–7: a σ-closed-discrete `M₃` space with CP open neighborhood bases is `M₁`. -/
private lemma L0022_isM1 {X : Type} [TopologicalSpace X] (hM3 : IsM3 X)
    (hX : Aux.L0022.IsSigmaClosedDiscrete (Set.univ : Set X))
    (hbase : ∀ p : X, ∃ 𝒰 : Set (Set X), Aux.L0074.IsCPOpenNbhdBase p 𝒰) : IsM1 X := by
  obtain ⟨hT1, hreg⟩ := L0002 X hM3
  obtain ⟨Y, hY, hcover⟩ := hX
  choose 𝒰 h𝒰 using hbase
  have hexp : ∀ n, ∃ W : Y n → Set X, (∀ y, IsOpen (W y)) ∧
      (∀ z : X, ∃ O : Set X, IsOpen O ∧ z ∈ O ∧ {y | (O ∩ W y).Nonempty}.Subsingleton) ∧
      (∀ y, (y : X) ∈ W y) := by
    intro n
    have hd : ∀ z : X, ∃ O : Set X, IsOpen O ∧ z ∈ O ∧
        {y : Y n | (O ∩ {(y : X)}).Nonempty}.Subsingleton := by
      intro z
      obtain ⟨O, hO, hzO, hsub⟩ := L0022_local_singleton (hY n).1 (hY n).2 z
      refine ⟨O, hO, hzO, ?_⟩
      rintro a ⟨x, hxO, hxa⟩ b ⟨y, hyO, hyb⟩
      obtain rfl : x = a := hxa
      obtain rfl : y = b := hyb
      exact Subtype.ext ((hsub ⟨hxO, a.2⟩ : (a : X) = z).trans
        (hsub ⟨hyO, b.2⟩ : (b : X) = z).symm)
    obtain ⟨W, hWo, hWd, hW⟩ := L0024 X hM3 (Y n) (fun y => {(y : X)}) (fun _ => Set.univ)
      (fun _ => isClosed_singleton) hd (fun _ => isOpen_univ) (fun _ => Set.subset_univ _)
    exact ⟨W, hWo, hWd, fun y => (hW y).1 rfl⟩
  choose W hWo hWd hW using hexp
  let ℬ : ℕ → Set (Set X) := fun n => {B | ∃ y : Y n, B ∈ 𝒰 y ∧ B ⊆ W n y}
  refine ⟨hT1, hreg, ⋃ n, ℬ n, ⟨?_, ?_⟩, ℬ, rfl, fun n =>
    L0022_cp_of_discrete (hWd n) fun y => (h𝒰 y).2.1⟩
  · intro B hB
    obtain ⟨n, y, hB, -⟩ := Set.mem_iUnion.mp hB
    exact (h𝒰 y).1 B hB
  · intro x U hU hxU
    obtain ⟨n, hn⟩ := Set.mem_iUnion.mp (hcover ▸ Set.mem_univ x : x ∈ ⋃ n, Y n)
    obtain ⟨B, hB, hBsub⟩ := (h𝒰 x).2.2.2 (U ∩ W n ⟨x, hn⟩) (hU.inter (hWo n _))
      ⟨hxU, hW n ⟨x, hn⟩⟩
    exact ⟨B, Set.mem_iUnion.mpr ⟨n, ⟨x, hn⟩, hB, hBsub.trans Set.inter_subset_right⟩,
      (h𝒰 x).2.2.1 B hB, hBsub.trans Set.inter_subset_left⟩

/-- Ledger `L-0022` (depends on: `Proj.L0002`, `Proj.L0003`, `Proj.L0013`, `Proj.L0024`). -/
theorem L0022 : L0022.Stmt := by
  intro X _ hM3
  have hT1 : T1Space X := hM3.1
  have hσ : ∀ S : Set X, Aux.L0336.IsSigmaDiscrete S → Aux.L0022.IsSigmaClosedDiscrete S := by
    rintro S ⟨D, hD, rfl⟩
    exact L0022_iUnion fun k => L0022_of_discrete (L0013 X hM3).2.1 (hD k)
  have hI := L0022_isolated hM3
  have hfc : FirstCountableTopology X →
      ∀ p : X, ∃ 𝒰 : Set (Set X), Aux.L0074.IsCPOpenNbhdBase p 𝒰 := fun h p =>
    L0022_exists_cpOpenNbhdBase (h.nhds_generated_countable p)
  refine ⟨⟨⟨?_, hσ _⟩, L0022_closed_discrete_iff⟩, hI, hfc, ?_⟩
  · rintro ⟨F, hF, h⟩
    exact ⟨F, fun k => (hF k).2, h⟩
  · intro hbase hdisc
    refine L0022_isM1 hM3 ?_ (hbase.elim id hfc)
    rcases hdisc with h | h
    · exact hσ _ h
    · have hun := L0022_iUnion (S := fun k : ℕ => if k = 0 then Aux.L0022.isolatedPoints X
        else (Aux.L0022.isolatedPoints X)ᶜ) (by
          intro k
          split_ifs
          · exact hI
          · exact hσ _ h)
      convert hun
      symm
      rw [Set.eq_univ_iff_forall]
      intro x
      by_cases hx : x ∈ Aux.L0022.isolatedPoints X
      · exact Set.mem_iUnion.mpr ⟨0, by simpa using hx⟩
      · exact Set.mem_iUnion.mpr ⟨1, by simpa using hx⟩

end Proj
