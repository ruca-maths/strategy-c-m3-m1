import Proj.Statements.L0076
import Proj.Lemmas.L0033
import Proj.Lemmas.L0035
import Proj.Lemmas.L0053
import Proj.Lemmas.L0054
import Proj.Lemmas.L0075

/-!
# Proof of Lemma `L-0076` (M₁ Reduction via CP Open and σ-CP Closed Neighborhood Bases)

Formalizes ledger lemma `L-0076` (depends on: `Proj.L0033`, `Proj.L0035`, `Proj.L0053`,
`Proj.L0054`, `Proj.L0075`).
-/

namespace Proj

private lemma sigmaCPOpenOuterBase_to_L0053 {X : Type*} [TopologicalSpace X]
    {S : Set X} {𝒪 : Set (Set X)} (h : Aux.L0075.IsSigmaCPOpenOuterBase S 𝒪) :
    Aux.L0053.IsSigmaCPOuterBase S 𝒪 :=
  ⟨h.2.1, fun O hO => ⟨h.1 O hO, h.2.2.1 O hO⟩,
    fun W hW hSW =>
      let ⟨O, hO, hOW⟩ := h.2.2.2 W hW hSW
      ⟨O, hO, h.2.2.1 O hO, hOW⟩⟩

private lemma sigmaCPOuterBase_L0053_to_L0033 {X : Type*} [TopologicalSpace X]
    {S : Set X} {𝒪 : Set (Set X)} (h : Aux.L0053.IsSigmaCPOuterBase S 𝒪) :
    Aux.L0033.IsSigmaCPOuterBase S 𝒪 :=
  ⟨fun O hO => (h.2.1 O hO).1, h.1, fun O hO => (h.2.1 O hO).2, h.2.2⟩

private lemma discreteClosed_to_locallyFiniteClosed {X : Type*} [TopologicalSpace X]
    {𝒩 : Set (Set X)} (h : Aux.L0023.IsDiscreteClosedFamily 𝒩) :
    Aux.L0033.IsLocallyFiniteClosedFamily 𝒩 :=
  ⟨h.1, fun z =>
    let ⟨O, hO, hz, hsub⟩ := h.2 z
    ⟨O, hO, hz, hsub.finite⟩⟩

/-- Ledger `L-0076`. Depends on `Proj.L0033`, `Proj.L0035`, `Proj.L0053`, `Proj.L0054`,
`Proj.L0075`. -/
theorem L0076 : L0076.Stmt := by
  intro X _
  have h_from_network :
      IsM3 X →
      (∀ p : X, ∃ 𝒰 : Set (Set X), Aux.L0074.IsCPOpenNbhdBase p 𝒰) →
      ∀ 𝒩seq : ℕ → Set (Set X),
        (∀ r : ℕ, Aux.L0023.IsDiscreteClosedFamily (𝒩seq r)) →
        (∀ p : X, ∀ U : Set X, IsOpen U → p ∈ U →
          ∃ r : ℕ, ∃ D ∈ 𝒩seq r, p ∈ D ∧ D ⊆ U) →
        (∀ r : ℕ, ∀ N ∈ 𝒩seq r,
          ∃ ℬ : Set (Set X), Aux.L0075.IsSigmaCPClosedNbhdBase (N \ interior N) ℬ) →
        IsM1 X := by
    intro hM3 hcp 𝒩seq hdisc hnet hbdBase
    apply (L0033 X).2 hM3 𝒩seq (fun r => discreteClosed_to_locallyFiniteClosed (hdisc r)) hnet
    intro D hD
    obtain ⟨r, hrD⟩ := Set.mem_iUnion.mp hD
    have hclD : IsClosed D := (hdisc r).1 D hrD
    have hL53 := (L0053 X).2 D hclD
    have hM_cl : IsClosed (D \ interior D) := hL53.1.1
    obtain ⟨𝒪M, h𝒪M⟩ := ((L0075 X hM3 hcp (D \ interior D) hM_cl).2) (hbdBase r D hrD)
    obtain ⟨𝒪D, h𝒪D⟩ := hL53.2.2 ⟨𝒪M, sigmaCPOpenOuterBase_to_L0053 h𝒪M⟩
    exact ⟨𝒪D, sigmaCPOuterBase_L0053_to_L0033 h𝒪D⟩
  refine ⟨?_, ?_⟩
  · intro hM3 hcp hnd
    obtain ⟨𝒩seq, hdisc, hnet⟩ := L0035 X hM3
    exact h_from_network hM3 hcp 𝒩seq hdisc hnet fun r N hN =>
      let hbd := ((L0053 X).2 N ((hdisc r).1 N hN)).1
      hnd (N \ interior N) hbd.1 hbd.2
  · intro hM3 hnotM1
    by_cases hcp : ∀ p : X, ∃ 𝒰 : Set (Set X), Aux.L0074.IsCPOpenNbhdBase p 𝒰
    · right
      intro 𝒩seq hdisc hnet
      by_contra hno
      apply hnotM1
      exact h_from_network hM3 hcp 𝒩seq hdisc hnet fun r N hN => by
        by_contra hnotB
        exact hno ⟨r, N, hN, ((L0053 X).2 N ((hdisc r).1 N hN)).1, hnotB⟩
    · left
      have ⟨p, hp⟩ : ∃ p : X, ¬ ∃ 𝒰 : Set (Set X), Aux.L0074.IsCPOpenNbhdBase p 𝒰 := by
        by_contra hall
        exact hcp fun p => by
          by_contra hp
          exact hall ⟨p, hp⟩
      refine ⟨⟨p, hp⟩, fun hfc => ?_⟩
      obtain ⟨𝒰, hopen_mem, hbase, hcpU⟩ := L0054 X hfc p
      exact hp ⟨𝒰, fun U hU => (hopen_mem U hU).1, hcpU,
        fun U hU => (hopen_mem U hU).2, hbase⟩

end Proj
