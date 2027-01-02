import Proj.Statements.L0073
import Proj.Lemmas.L0002
import Proj.Lemmas.L0035
import Proj.Lemmas.L0050

/-!
# Proof of Lemma `L-0073` (Dense σ-Closed-Discrete Set Adapted to a CP Closed Family)

Formalizes ledger lemma `L-0073`
(depends on: `Proj.L0002`, `Proj.L0035`, `Proj.L0050`).
-/

namespace Proj

/-- Ledger `L-0073`: In an M₃ space `X : Type`, for every closure-preserving family `ℬ`
of closed sets, there exists a sequence `D : ℕ → Set X` of closed discrete subspaces such
that `⋃ n : ℕ, D n` is dense in `X` and `closure (B ∩ (⋃ n : ℕ, D n)) = B` for all
`B ∈ ℬ`. -/
theorem L0073 : L0073.Stmt := by
  intro X _ hM3 ℬ hℬ_cl hℬ_cp
  -- Step 1 (also covers `X = ∅` vacuously): extract `T1Space` from `L-0002`.
  have : T1Space X := (Proj.L0002 X hM3).1
  -- Step 2: σ-discrete closed cover `ℱstar = ⋃ m, ℱseq m` adapted to `ℬ` from `L-0050`.
  obtain ⟨ℱstar, _, _, _, ⟨ℱseq, hℱ_eq, hℱ_disc, _⟩, hℱ_cover, _, _, hℱ_adapt⟩ :=
    Proj.L0050 X hM3 ℬ hℬ_cl hℬ_cp
  -- Step 3: σ-discrete closed network `𝒩seq` from `L-0035`.
  obtain ⟨𝒩seq, h𝒩_disc, h𝒩_net⟩ := Proj.L0035 X hM3
  -- Step 4: For each `(m, r)`, form the discrete closed family `ℋ m r` of nonempty intersections.
  let ℋ : ℕ → ℕ → Set (Set X) := fun m r =>
    {H | ∃ F ∈ ℱseq m, ∃ N ∈ 𝒩seq r, H = F ∩ N ∧ H.Nonempty}
  have hℋ_disc : ∀ m r : ℕ, ∀ z : X, ∃ O : Set X, IsOpen O ∧ z ∈ O ∧
      Set.Subsingleton {H ∈ ℋ m r | (O ∩ H).Nonempty} := by
    intro m r z
    obtain ⟨O₁, hO₁_open, hzO₁, hO₁_sub⟩ := (hℱ_disc m).2 z
    obtain ⟨O₂, hO₂_open, hzO₂, hO₂_sub⟩ := (h𝒩_disc r).2 z
    refine ⟨O₁ ∩ O₂, hO₁_open.inter hO₂_open, ⟨hzO₁, hzO₂⟩, ?_⟩
    rintro H₁ ⟨⟨F₁, hF₁, N₁, hN₁, rfl, _⟩, ⟨y₁, ⟨hy₁O₁, hy₁O₂⟩, hy₁F₁, hy₁N₁⟩⟩
           H₂ ⟨⟨F₂, hF₂, N₂, hN₂, rfl, _⟩, ⟨y₂, ⟨hy₂O₁, hy₂O₂⟩, hy₂F₂, hy₂N₂⟩⟩
    have hF_eq : F₁ = F₂ := hO₁_sub ⟨hF₁, y₁, hy₁O₁, hy₁F₁⟩ ⟨hF₂, y₂, hy₂O₁, hy₂F₂⟩
    have hN_eq : N₁ = N₂ := hO₂_sub ⟨hN₁, y₁, hy₁O₂, hy₁N₁⟩ ⟨hN₂, y₂, hy₂O₂, hy₂N₂⟩
    rw [hF_eq, hN_eq]
  -- Step 5: Pick one representative from each nonempty `H ∈ ℋ m r`.
  let D_mr : ℕ → ℕ → Set X := fun m r =>
    {x | ∃ (H : Set X) (hH : H.Nonempty), H ∈ ℋ m r ∧ x = hH.choose}
  -- Helper: every point has an open neighborhood intersecting `D_mr m r` in at most one point.
  have hD_mr_loc : ∀ m r : ℕ, ∀ z : X, ∃ O : Set X, IsOpen O ∧ z ∈ O ∧
      (O ∩ D_mr m r).Subsingleton := by
    intro m r z
    obtain ⟨O, hO_open, hzO, hO_sub⟩ := hℋ_disc m r z
    refine ⟨O, hO_open, hzO, ?_⟩
    rintro x ⟨hxO, H₁, hH₁, hH₁_mem, rfl⟩ y ⟨hyO, H₂, hH₂, hH₂_mem, rfl⟩
    have hH_eq : H₁ = H₂ :=
      hO_sub ⟨hH₁_mem, hH₁.choose, hxO, hH₁.choose_spec⟩
             ⟨hH₂_mem, hH₂.choose, hyO, hH₂.choose_spec⟩
    subst hH_eq
    rfl
  -- Step 6: Each `D_mr m r` is closed and discrete.
  have hD_mr_closed : ∀ m r : ℕ, IsClosed (D_mr m r) := by
    intro m r
    rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
    intro z hz
    obtain ⟨O, hO_open, hzO, hO_sub⟩ := hD_mr_loc m r z
    by_cases hne : (O ∩ D_mr m r).Nonempty
    · obtain ⟨p, hpO, hpD⟩ := hne
      have hzp : z ≠ p := fun h => hz (h ▸ hpD)
      refine ⟨O ∩ {p}ᶜ, ?_, hO_open.inter isClosed_singleton.isOpen_compl, ⟨hzO, hzp⟩⟩
      rintro y ⟨hyO, hyp⟩ hyD
      exact hyp (hO_sub ⟨hyO, hyD⟩ ⟨hpO, hpD⟩)
    · refine ⟨O, ?_, hO_open, hzO⟩
      intro y hyO hyD
      exact hne ⟨y, hyO, hyD⟩
  have hD_mr_disc : ∀ m r : ℕ, DiscreteTopology (D_mr m r) := by
    intro m r
    rw [discreteTopology_iff_isOpen_singleton]
    intro a
    obtain ⟨O, hO_open, haO, hO_sub⟩ := hD_mr_loc m r a.val
    have hpre : Subtype.val ⁻¹' O = ({a} : Set ↥(D_mr m r)) := by
      ext b
      constructor
      · intro hbO
        exact Subtype.ext (hO_sub ⟨hbO, b.property⟩ ⟨haO, a.property⟩)
      · rintro rfl
        exact haO
    rw [← hpre]
    exact hO_open.preimage continuous_subtypeVal
  -- Step 7: Reindex `D_mr` along `Nat.unpair : ℕ → ℕ × ℕ`.
  let D : ℕ → Set X := fun n => D_mr (Nat.unpair n).1 (Nat.unpair n).2
  have hmem_D : ∀ m r : ℕ, ∀ x ∈ D_mr m r, x ∈ ⋃ n : ℕ, D n := by
    intro m r x hx
    refine Set.mem_iUnion.mpr ⟨Nat.pair m r, ?_⟩
    simpa only [D, Nat.unpair_pair] using hx
  refine ⟨D, ?_, ?_, ?_⟩
  · intro n
    exact ⟨hD_mr_closed _ _, hD_mr_disc _ _⟩
  -- Step 8: `⋃ n, D n` is dense in `X`.
  · rw [dense_iff_inter_open]
    intro U hU_open ⟨x, hxU⟩
    have hx_cov : x ∈ ⋃₀ ℱstar := hℱ_cover.symm ▸ Set.mem_univ x
    rw [hℱ_eq] at hx_cov
    obtain ⟨F, hF_mem, hxF⟩ := hx_cov
    obtain ⟨m, hFm⟩ := Set.mem_iUnion.mp hF_mem
    obtain ⟨r, N, hNr, hxN, hNU⟩ := h𝒩_net x U hU_open hxU
    have hH_ne : (F ∩ N).Nonempty := ⟨x, hxF, hxN⟩
    have hH_mem : F ∩ N ∈ ℋ m r := ⟨F, hFm, N, hNr, rfl, hH_ne⟩
    refine ⟨hH_ne.choose, hNU hH_ne.choose_spec.2, ?_⟩
    exact hmem_D m r hH_ne.choose ⟨F ∩ N, hH_ne, hH_mem, rfl⟩
  -- Step 9: For every `B ∈ ℬ`, `closure (B ∩ ⋃ n, D n) = B`.
  · intro B hB
    apply Set.Subset.antisymm
    · exact closure_minimal Set.inter_subset_left (hℬ_cl B hB)
    · intro x hxB
      rw [mem_closure_iff]
      intro U hU_open hxU
      have hx_cov : x ∈ ⋃₀ ℱstar := hℱ_cover.symm ▸ Set.mem_univ x
      rw [hℱ_eq] at hx_cov
      obtain ⟨F, hF_mem, hxF⟩ := hx_cov
      obtain ⟨m, hFm⟩ := Set.mem_iUnion.mp hF_mem
      have hF_star : F ∈ ℱstar := hℱ_eq.symm ▸ hF_mem
      have hFB : F ⊆ B := (hℱ_adapt F hF_star B hB).1 ⟨x, hxF, hxB⟩
      obtain ⟨r, N, hNr, hxN, hNU⟩ := h𝒩_net x U hU_open hxU
      have hH_ne : (F ∩ N).Nonempty := ⟨x, hxF, hxN⟩
      have hH_mem : F ∩ N ∈ ℋ m r := ⟨F, hFm, N, hNr, rfl, hH_ne⟩
      refine ⟨hH_ne.choose, hNU hH_ne.choose_spec.2, hFB hH_ne.choose_spec.1, ?_⟩
      exact hmem_D m r hH_ne.choose ⟨F ∩ N, hH_ne, hH_mem, rfl⟩

end Proj
