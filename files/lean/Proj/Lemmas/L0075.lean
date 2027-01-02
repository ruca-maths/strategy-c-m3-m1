import Proj.Statements.L0075
import Proj.Lemmas.L0074

/-!
# Proof of Lemma `L-0075` (From (σ-)CP Closed Neighborhood Bases to (σ-)CP Open Outer Bases)

Formalizes ledger lemma `L-0075` (depends on: `Proj.L0074`).
-/

namespace Proj

/-- Ledger `L-0075`. Depends on `Proj.L0074`. -/
theorem L0075 : L0075.Stmt := by
  intro X _ hM3 hBase M _
  refine ⟨?_, ?_⟩
  · -- Step 1: the CP case; keep the members of the `L0074` family that contain `M`.
    rintro ⟨ℬ, hℬ_cl, hℬ_cp, hℬ_int, hℬ_base⟩
    obtain ⟨𝒪, h𝒪_open, h𝒪_cp, h𝒪⟩ := Proj.L0074 X hM3 hBase ℬ hℬ_cl hℬ_cp
    refine ⟨{U ∈ 𝒪 | M ⊆ U}, fun U hU => h𝒪_open U hU.1,
      fun 𝒜 h𝒜 => h𝒪_cp 𝒜 fun U hU => (h𝒜 hU).1, fun U hU => hU.2, ?_⟩
    intro O hO hMO
    obtain ⟨B, hB, hBO⟩ := hℬ_base O hO hMO
    obtain ⟨U, hU, hBU, hUO⟩ := h𝒪 B hB O hO hBO
    exact ⟨U, ⟨hU, (hℬ_int B hB).trans hBU⟩, hUO⟩
  · -- Step 2: the σ-CP case; apply `L0074` to each layer `ℬseq k`.
    rintro ⟨_, hℬ_cl, ⟨ℬseq, rfl, hseq_cp⟩, hℬ_int, hℬ_base⟩
    choose 𝒪 h𝒪_open h𝒪_cp h𝒪 using fun k : ℕ =>
      Proj.L0074 X hM3 hBase (ℬseq k)
        (fun B hB => hℬ_cl B (Set.mem_iUnion.mpr ⟨k, hB⟩)) (hseq_cp k)
    refine ⟨⋃ k : ℕ, {U ∈ 𝒪 k | M ⊆ U}, ?_, ⟨fun k => {U ∈ 𝒪 k | M ⊆ U}, rfl,
      fun k 𝒜 h𝒜 => h𝒪_cp k 𝒜 fun U hU => (h𝒜 hU).1⟩, ?_, ?_⟩
    · intro U hU
      obtain ⟨k, hU⟩ := Set.mem_iUnion.mp hU
      exact h𝒪_open k U hU.1
    · intro U hU
      obtain ⟨k, hU⟩ := Set.mem_iUnion.mp hU
      exact hU.2
    · intro O hO hMO
      obtain ⟨B, hB, hBO⟩ := hℬ_base O hO hMO
      obtain ⟨k, hBk⟩ := Set.mem_iUnion.mp hB
      obtain ⟨U, hU, hBU, hUO⟩ := h𝒪 k B hBk O hO hBO
      exact ⟨U, Set.mem_iUnion.mpr ⟨k, hU, (hℬ_int B hB).trans hBU⟩, hUO⟩

end Proj
