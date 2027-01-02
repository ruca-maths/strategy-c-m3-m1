import Proj.Statements.L0280
import Proj.Lemmas.L0279

/-!
# Proof of Lemma `L-0280`

Informal proof: `ledger/proofs/L-0280.md`. Ledger dependencies:
- `L-0279` (`Proj.L0279`, cutting a closure-preserving family by an open `E`),
  imported; the `Proj.*` import closure of this file has 6 modules.
- `L-0007`: only the decreasing neighborhoods of the single point `p` are needed,
  so they are built directly from the stratification in `IsM3`.
- `L-0188` is a definition only (`Proj.Aux.L0188.CCP`, imported through the
  statement file).
-/

namespace Proj

/-- Ledger `L-0280`. Dependencies: `Proj.L0279` and the definition
`Proj.Aux.L0188.CCP`. -/
theorem L0280 : L0280.Stmt := by
  intro X _ hM3 p 𝒞seq h𝒞o h𝒞cp hnet
  have hT1 : T1Space X := hM3.1
  -- Step 1: decreasing open neighborhoods `G N` of `p` whose closures meet only in `p`.
  obtain ⟨S, hS, _⟩ := hM3.2
  have hU : IsOpen ({p}ᶜ : Set X) := isClosed_singleton.isOpen_compl
  obtain ⟨hSo, hS1, hS2⟩ := hS _ hU
  let G : ℕ → Set X := fun N => ⋂ k ∈ Set.Iic N, (closure (S {p}ᶜ k))ᶜ
  have hGo : ∀ N, IsOpen (G N) := fun N =>
    (Set.finite_Iic N).isOpen_biInter fun _ _ => isClosed_closure.isOpen_compl
  have hpG : ∀ N, p ∈ G N := by
    intro N
    refine Set.mem_iInter₂.mpr fun k _ hp => ?_
    have h : p ∈ ⋃ n, closure (S {p}ᶜ n) := Set.mem_iUnion.mpr ⟨k, hp⟩
    rw [← hS2] at h
    exact h rfl
  have hGanti : ∀ {N n : ℕ}, N ≤ n → G n ⊆ G N := by
    intro N n hNn
    exact Set.biInter_subset_biInter_left (Set.Iic_subset_Iic.mpr hNn)
  have hGsep : ∀ x, x ≠ p → ∃ N, x ∉ closure (G N) := by
    intro x hx
    have h : x ∈ ({p}ᶜ : Set X) := hx
    rw [hS1] at h
    obtain ⟨N, hN⟩ := Set.mem_iUnion.mp h
    refine ⟨N, fun hcl => ?_⟩
    have hsub : G N ⊆ (S {p}ᶜ N)ᶜ := fun y hy hyS =>
      Set.mem_iInter₂.mp hy N (Set.mem_Iic.mpr le_rfl) (subset_closure hyS)
    exact closure_minimal hsub (hSo N).isClosed_compl hcl hN
  -- Step 2: cut each family (restricted to members containing `p`) by `E n`.
  let 𝒟 : ℕ → Set (Set X) := fun n => {C ∈ 𝒞seq n | p ∈ C}
  have h𝒟o : ∀ n, ∀ C ∈ 𝒟 n, IsOpen C := fun n C hC => h𝒞o n C hC.1
  have h𝒟cp : ∀ n, IsClosurePreserving (𝒟 n) := fun n 𝒜' h =>
    h𝒞cp n 𝒜' (h.trans (Set.sep_subset _ _))
  have hE : ∀ n, ∃ E : Set X, IsOpen E ∧ p ∈ E ∧ E ⊆ G n ∧
      (∀ C ∈ 𝒟 n, closure C ∩ closure E = closure (C ∩ E)) ∧
      (∀ D ∈ (fun C => C ∩ E) '' 𝒟 n, IsOpen D) ∧
      IsClosurePreserving ((fun C => C ∩ E) '' 𝒟 n) := fun n =>
    L0279 X hM3 (𝒟 n) (h𝒟o n) (h𝒟cp n) p (G n) (hGo n) (hpG n)
  choose E _ hpE hEG _ hUo hUcp using hE
  let 𝒰 : ℕ → Set (Set X) := fun n => (fun C => C ∩ E n) '' 𝒟 n
  have hpU : ∀ A ∈ ⋃ n, 𝒰 n, p ∈ A := by
    intro A hA
    obtain ⟨n, C, hC, rfl⟩ := Set.mem_iUnion.mp hA
    exact ⟨hC.2, hpE n⟩
  refine ⟨⋃ n, 𝒰 n, ?_, ?_, hpU, ?_⟩
  · intro A hA
    obtain ⟨n, hn⟩ := Set.mem_iUnion.mp hA
    exact hUo n A hn
  · -- Step 4: closure preservation.
    intro 𝒜 h𝒜
    refine Set.Subset.antisymm ?_
      (Set.iUnion₂_subset fun A hA => closure_mono (Set.subset_sUnion_of_mem hA))
    intro x hx
    by_cases hxp : x = p
    · rcases 𝒜.eq_empty_or_nonempty with h | ⟨A, hA⟩
      · simp [h] at hx
      · exact Set.mem_iUnion₂.mpr ⟨A, hA, subset_closure (hxp ▸ hpU A (h𝒜 hA))⟩
    · obtain ⟨N, hN⟩ := hGsep x hxp
      have hsub : ⋃₀ 𝒜 ⊆ (⋃ n ∈ Set.Iio N, ⋃₀ (𝒜 ∩ 𝒰 n)) ∪ G N := by
        rintro y ⟨A, hA, hyA⟩
        obtain ⟨n, hn⟩ := Set.mem_iUnion.mp (h𝒜 hA)
        by_cases hnN : n < N
        · exact Or.inl (Set.mem_biUnion (show n ∈ Set.Iio N from hnN) ⟨A, ⟨hA, hn⟩, hyA⟩)
        · obtain ⟨C, _, rfl⟩ := hn
          exact Or.inr (hGanti (not_lt.mp hnN) (hEG n hyA.2))
      have h1 := closure_mono hsub hx
      rw [closure_union, (Set.finite_Iio N).closure_biUnion] at h1
      rcases h1 with h1 | h1
      · obtain ⟨n, _, hn⟩ := Set.mem_iUnion₂.mp h1
        rw [hUcp n (𝒜 ∩ 𝒰 n) Set.inter_subset_right] at hn
        obtain ⟨A, hA, hxA⟩ := Set.mem_iUnion₂.mp hn
        exact Set.mem_iUnion₂.mpr ⟨A, hA.1, hxA⟩
      · exact (hN h1).elim
  · -- Step 3: neighborhood base.
    intro O hO hpO
    obtain ⟨C, hC, hpC, hCO⟩ := hnet O hO hpO
    obtain ⟨n, hn⟩ := Set.mem_iUnion.mp hC
    exact ⟨C ∩ E n, Set.mem_iUnion.mpr ⟨n, C, ⟨hn, hpC⟩, rfl⟩,
      Set.inter_subset_left.trans hCO⟩

end Proj
