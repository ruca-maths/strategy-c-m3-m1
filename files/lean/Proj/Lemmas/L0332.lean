import Proj.Statements.L0332
import Proj.Lemmas.L0025
import Proj.Lemmas.L0035

/-!
# Proof of Lemma `L-0332`

Formalizes ledger lemma `L-0332`
(depends on: `Proj.L0025`, `Proj.L0035`).
-/

namespace Proj

/-- Ledger `L-0332`:
- For every separable `M₃` space `Y : Type` (`Y = ∅` allowed):
  (a) every open cover of `Y` admits an at most countable subcover;
  (b) `Y` admits a countable network consisting solely of closed sets;
  (c) every subspace `↥A` of `Y` admits a countable network and is separable.
- (d) For every topological space `Z : Type` admitting a countable network,
  every subspace `↥A` of `Z` admits a countable network and is separable. -/
theorem L0332 : L0332.Stmt := by
  have part_d : ∀ (Z : Type) [TopologicalSpace Z],
      (∃ ℳ : Set (Set Z), Aux.L0332.IsCountableNetwork ℳ) →
      ∀ A : Set Z,
        (∃ ℳA : Set (Set ↥A), Aux.L0332.IsCountableNetwork ℳA) ∧
        TopologicalSpace.SeparableSpace ↥A := by
    intro Z _ ⟨ℳ, hℳ_cnt, hℳ_net⟩ A
    let ℳA : Set (Set ↥A) := (fun M => (Subtype.val : ↥A → Z) ⁻¹' M) '' ℳ
    have hℳA_cnt : ℳA.Countable := hℳ_cnt.image _
    have hℳA_net : Aux.L0332.IsCountableNetwork ℳA := by
      refine ⟨hℳA_cnt, fun V hV p hp => ?_⟩
      rcases isOpen_induced_iff.mp hV with ⟨O, hO, rfl⟩
      rcases hℳ_net O hO p.val hp with ⟨M, hM, hpM, hMO⟩
      exact ⟨Subtype.val ⁻¹' M, ⟨M, hM, rfl⟩, hpM, Set.preimage_mono hMO⟩
    refine ⟨⟨ℳA, hℳA_net⟩, ?_⟩
    let ℳApos : Set (Set ↥A) := {L ∈ ℳA | L.Nonempty}
    have : Countable ↥ℳApos := (hℳA_cnt.mono (Set.sep_subset ℳA _)).to_subtype
    let E : Set ↥A := Set.range fun L : ℳApos => L.property.2.choose
    refine ⟨⟨E, Set.countable_range _, ?_⟩⟩
    rw [dense_iff_inter_open]
    intro V hV ⟨p, hp⟩
    rcases hℳA_net.2 V hV p hp with ⟨L, hL, hpL, hLV⟩
    have hLpos : L ∈ ℳApos := ⟨hL, ⟨p, hpL⟩⟩
    let a : ↥A := hLpos.2.choose
    have haL : a ∈ L := hLpos.2.choose_spec
    exact ⟨a, hLV haL, ⟨⟨L, hLpos⟩, rfl⟩⟩
  refine ⟨?_, part_d⟩
  intro Y _ hM3 hSep
  have part_a : ∀ 𝒲 : Set (Set Y), (∀ W ∈ 𝒲, IsOpen W) → ⋃₀ 𝒲 = Set.univ →
      ∃ 𝒲' : Set (Set Y), 𝒲' ⊆ 𝒲 ∧ 𝒲'.Countable ∧ ⋃₀ 𝒲' = Set.univ := by
    rcases hSep with ⟨D, hD_cnt, hD_dense⟩
    intro 𝒲 h𝒲_open h𝒲_cov
    rcases (L0025 Y hM3).1 𝒲 h𝒲_open h𝒲_cov with ⟨𝒪, h𝒪_open, h𝒪_cov, h𝒪_ref, h𝒪_lf⟩
    let 𝒪pos : Set (Set Y) := {O ∈ 𝒪 | O.Nonempty}
    have h𝒪pos_sub : 𝒪pos ⊆ ⋃ d ∈ D, {O ∈ 𝒪 | d ∈ O} := by
      rintro O ⟨hO, hOne⟩
      rcases hD_dense.inter_open_nonempty O (h𝒪_open O hO) hOne with ⟨d, hdO, hdD⟩
      exact Set.mem_biUnion hdD ⟨hO, hdO⟩
    have hfin : ∀ d : Y, {O ∈ 𝒪 | d ∈ O}.Finite := by
      intro d
      rcases h𝒪_lf d with ⟨Q, _, hdQ, hQfin⟩
      exact hQfin.subset fun O ⟨hO, hdO⟩ => ⟨hO, ⟨d, hdQ, hdO⟩⟩
    have h𝒪pos_cnt : 𝒪pos.Countable :=
      (hD_cnt.biUnion fun d _ => (hfin d).countable).mono h𝒪pos_sub
    have : Countable ↥𝒪pos := h𝒪pos_cnt.to_subtype
    let 𝒲' : Set (Set Y) := Set.range fun O : 𝒪pos => (h𝒪_ref O.val O.property.1).choose
    refine ⟨𝒲', ?_, Set.countable_range _, ?_⟩
    · rintro _ ⟨O, rfl⟩
      exact (h𝒪_ref O.val O.property.1).choose_spec.1
    · refine Set.eq_univ_iff_forall.mpr fun y => ?_
      have hy : y ∈ ⋃₀ 𝒪 := by rw [h𝒪_cov]; trivial
      rcases hy with ⟨O, hO, hyO⟩
      have hOpos : O ∈ 𝒪pos := ⟨hO, ⟨y, hyO⟩⟩
      exact ⟨(h𝒪_ref O hO).choose, ⟨⟨O, hOpos⟩, rfl⟩, (h𝒪_ref O hO).choose_spec.2 hyO⟩
  have part_b : ∃ 𝒩 : Set (Set Y), Aux.L0332.IsCountableNetwork 𝒩 ∧ ∀ N ∈ 𝒩, IsClosed N := by
    rcases L0035 Y hM3 with ⟨𝒩seq, hdisc, hnet⟩
    have hpos_cnt : ∀ r : ℕ, {N ∈ 𝒩seq r | N.Nonempty}.Countable := by
      intro r
      let O : Y → Set Y := fun z => ((hdisc r).2 z).choose
      have hO_spec : ∀ z : Y, IsOpen (O z) ∧ z ∈ O z ∧
          Set.Subsingleton {N ∈ 𝒩seq r | (O z ∩ N).Nonempty} :=
        fun z => ((hdisc r).2 z).choose_spec
      have hcov : ⋃₀ Set.range O = Set.univ :=
        Set.eq_univ_iff_forall.mpr fun y => ⟨O y, ⟨y, rfl⟩, (hO_spec y).2.1⟩
      rcases part_a (Set.range O) (by rintro _ ⟨z, rfl⟩; exact (hO_spec z).1) hcov with
        ⟨𝒲', h𝒲'_sub, h𝒲'_cnt, h𝒲'_cov⟩
      have hsub : {N ∈ 𝒩seq r | N.Nonempty} ⊆
          ⋃ W ∈ 𝒲', {N ∈ 𝒩seq r | (W ∩ N).Nonempty} := by
        rintro N ⟨hN, ⟨x, hxN⟩⟩
        have hx : x ∈ ⋃₀ 𝒲' := by rw [h𝒲'_cov]; trivial
        rcases hx with ⟨W, hW, hxW⟩
        exact Set.mem_biUnion hW ⟨hN, ⟨x, hxW, hxN⟩⟩
      have hss : ∀ W ∈ 𝒲', {N ∈ 𝒩seq r | (W ∩ N).Nonempty}.Countable := by
        intro W hW
        rcases h𝒲'_sub hW with ⟨z, rfl⟩
        exact (hO_spec z).2.2.countable
      exact (h𝒲'_cnt.biUnion hss).mono hsub
    let 𝒩 : Set (Set Y) := ⋃ r : ℕ, {N ∈ 𝒩seq r | N.Nonempty}
    refine ⟨𝒩, ⟨Set.countable_iUnion hpos_cnt, ?_⟩, ?_⟩
    · intro U hU p hp
      rcases hnet p U hU hp with ⟨r, D, hD, hpD, hDU⟩
      exact ⟨D, Set.mem_iUnion.mpr ⟨r, hD, ⟨p, hpD⟩⟩, hpD, hDU⟩
    · intro N hN
      rcases Set.mem_iUnion.mp hN with ⟨r, hNr, _⟩
      exact (hdisc r).1 N hNr
  refine ⟨part_a, part_b, ?_⟩
  rcases part_b with ⟨𝒩, h𝒩, _⟩
  exact part_d Y ⟨𝒩, h𝒩⟩

end Proj
