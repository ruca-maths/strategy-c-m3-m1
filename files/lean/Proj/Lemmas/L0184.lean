import Proj.Statements.L0184
import Proj.Lemmas.L0002
import Proj.Lemmas.L0183

/-!
# Proof of Lemma `L-0184`

Informal proof: `ledger/proofs/L-0184.md`.

Dependencies:
- `Proj.L0002`
- `Proj.L0183`
-/

namespace Proj

/-- Ledger `L-0184`: Basic structural properties of `A_H`, `K_H`, `C_CP`, `E_¬CP`
in an `M₃` space `X : Type`. -/
theorem L0184 : L0184.Stmt := by
  intro X _ hM3
  have ⟨hT1, hReg⟩ := L0002 X hM3
  have : T1Space X := hT1
  have : RegularSpace X := hReg
  have : T3Space X := ⟨⟩
  -- Helper: CCP ⊆ AH
  have hCCP_sub_AH : Aux.L0188.CCP X ⊆ Aux.L0188.AH X := by
    rintro p ⟨𝒲, hopen, hcp, hmem, hbase⟩
    exact ⟨𝒲, hopen, hcp, fun W hW => subset_closure (hmem W hW), hbase⟩
  -- Helper: isolated points belong to CCP
  have h_iso_CCP : ∀ p : X, IsOpen ({p} : Set X) → p ∈ Aux.L0188.CCP X := by
    intro p hopen
    refine ⟨{{p}}, ?_, ?_, ?_, ?_⟩
    · rintro _ rfl; exact hopen
    · intro 𝒜' h𝒜'
      rcases Set.subset_singleton_iff_eq.mp h𝒜' with rfl | rfl <;> simp
    · rintro _ rfl; rfl
    · intro O _ hpO; exact ⟨{p}, rfl, Set.singleton_subset_iff.mpr hpO⟩
  -- Helper: non-isolated means p ∈ closure {p}ᶜ
  have h_noniso_cl : ∀ p : X, ¬ IsOpen ({p} : Set X) → p ∈ closure ({p}ᶜ) := by
    intro p hni
    by_contra hnot
    apply hni
    have heq : (closure ({p}ᶜ))ᶜ = {p} := by
      ext x
      constructor
      · intro hx
        by_contra hxp
        exact hx (subset_closure hxp)
      · rintro rfl
        exact hnot
    rw [← heq]
    exact isClosed_closure.isOpen_compl
  -- Helper: regularity gives open V with p ∈ V and closure V ⊆ O
  have h_reg_open : ∀ (O : Set X) (p : X), IsOpen O → p ∈ O →
      ∃ V : Set X, IsOpen V ∧ p ∈ V ∧ closure V ⊆ O := by
    intro O p hO hpO
    obtain ⟨K, ⟨hK_nhds, hK_closed⟩, hK_sub⟩ :=
      (closed_nhds_basis p).mem_iff.mp (hO.mem_nhds hpO)
    obtain ⟨V, hVK, hV_open, hpV⟩ := mem_nhds_iff.mp hK_nhds
    exact ⟨V, hV_open, hpV, (closure_minimal hVK hK_closed).trans hK_sub⟩
  -- Part (1)
  have h_intAH_sub_CCP : interior (Aux.L0188.AH X) ⊆ Aux.L0188.CCP X := by
    intro p hp
    by_cases hiso : IsOpen ({p} : Set X)
    · exact h_iso_CCP p hiso
    · have hp_cl_compl : p ∈ closure ({p}ᶜ) := h_noniso_cl p hiso
      obtain ⟨V, hV_open, hpV, hclV_sub⟩ := h_reg_open _ p isOpen_interior hp
      have hK_closed : IsClosed (closure V) := isClosed_closure
      have hK_sub : closure V \ {p} ⊆ Aux.L0188.AH X :=
        fun x hx => interior_subset (hclV_sub hx.1)
      have hp_intK : p ∈ interior (closure V) :=
        interior_maximal subset_closure hV_open hpV
      have hp_clK : p ∈ closure (closure V \ {p}) := by
        rw [mem_closure_iff]
        intro W hW hpW
        have hWV_open : IsOpen (W ∩ V) := hW.inter hV_open
        have hpWV : p ∈ W ∩ V := ⟨hpW, hpV⟩
        obtain ⟨x, ⟨hxW, hxV⟩, hxp⟩ := mem_closure_iff.mp hp_cl_compl (W ∩ V) hWV_open hpWV
        exact ⟨x, hxW, subset_closure hxV, hxp⟩
      exact (L0183 X hM3 (closure V) p hK_closed hK_sub hp_clK).2 hp_intK
  have h_KH_sub_ENotCP : Aux.L0188.KH X ⊆ Aux.L0188.ENotCP X :=
    Set.compl_subset_compl.mpr hCCP_sub_AH
  have h_ENotCP_sub_clKH : Aux.L0188.ENotCP X ⊆ closure (Aux.L0188.KH X) := by
    change (Aux.L0188.CCP X)ᶜ ⊆ closure (Aux.L0188.AH X)ᶜ
    rw [closure_compl]
    exact Set.compl_subset_compl.mpr h_intAH_sub_CCP
  have h1_iff :
      (interior (Aux.L0188.AH X) ⊆ Aux.L0188.CCP X ∧ Aux.L0188.CCP X ⊆ Aux.L0188.AH X) ↔
      (Aux.L0188.KH X ⊆ Aux.L0188.ENotCP X ∧ Aux.L0188.ENotCP X ⊆ closure (Aux.L0188.KH X)) := by
    constructor
    · intro ⟨h1, h2⟩
      refine ⟨Set.compl_subset_compl.mpr h2, ?_⟩
      change (Aux.L0188.CCP X)ᶜ ⊆ closure (Aux.L0188.AH X)ᶜ
      rw [closure_compl]
      exact Set.compl_subset_compl.mpr h1
    · intro ⟨h1, h2⟩
      refine ⟨?_, Set.compl_subset_compl.mp h1⟩
      have : (Aux.L0188.CCP X)ᶜ ⊆ (interior (Aux.L0188.AH X))ᶜ := by
        simpa [Aux.L0188.ENotCP, Aux.L0188.KH, closure_compl] using h2
      exact Set.compl_subset_compl.mp this
  have h_cl_eq : closure (Aux.L0188.ENotCP X) = closure (Aux.L0188.KH X) :=
    Set.Subset.antisymm (closure_minimal h_ENotCP_sub_clKH isClosed_closure)
      (closure_mono h_KH_sub_ENotCP)
  have h_int_eq : interior (Aux.L0188.AH X) = interior (Aux.L0188.CCP X) :=
    Set.Subset.antisymm (interior_maximal h_intAH_sub_CCP isOpen_interior)
      (interior_mono hCCP_sub_AH)
  have h_int_compl : interior (Aux.L0188.CCP X) = (closure (Aux.L0188.KH X))ᶜ := by
    rw [← h_int_eq]
    change interior (Aux.L0188.AH X) = (closure (Aux.L0188.AH X)ᶜ)ᶜ
    rw [closure_compl, compl_compl]
  -- Part (2)
  have h2 : ∀ (F : Set X) (p : X),
      IsClosed F → p ∈ Aux.L0188.KH X ∩ F → p ∈ closure (F \ {p}) →
        p ∈ closure ((Aux.L0188.KH X ∩ F) \ {p}) := by
    intro F p hF_closed ⟨hp_KH, _⟩ hp_clF
    by_contra hnot
    let O : Set X := (closure ((Aux.L0188.KH X ∩ F) \ {p}))ᶜ
    have hO_open : IsOpen O := isClosed_closure.isOpen_compl
    have hpO : p ∈ O := hnot
    obtain ⟨V, hV_open, hpV, hclV_sub⟩ := h_reg_open O p hO_open hpO
    let K : Set X := closure V ∩ F
    have hK_closed : IsClosed K := isClosed_closure.inter hF_closed
    have hK_sub : K \ {p} ⊆ Aux.L0188.AH X := by
      intro x ⟨⟨hx_clV, hxF⟩, hxp⟩
      by_contra hx_notAH
      have hx_in : x ∈ (Aux.L0188.KH X ∩ F) \ {p} := ⟨⟨hx_notAH, hxF⟩, hxp⟩
      exact hclV_sub hx_clV (subset_closure hx_in)
    have hp_clK : p ∈ closure (K \ {p}) := by
      rw [mem_closure_iff]
      intro W hW hpW
      have hWV_open : IsOpen (W ∩ V) := hW.inter hV_open
      have hpWV : p ∈ W ∩ V := ⟨hpW, hpV⟩
      obtain ⟨x, ⟨hxW, hxV⟩, hxF, hxp⟩ := mem_closure_iff.mp hp_clF (W ∩ V) hWV_open hpWV
      exact ⟨x, hxW, ⟨subset_closure hxV, hxF⟩, hxp⟩
    exact hp_KH (L0183 X hM3 K p hK_closed hK_sub hp_clK).1
  -- Part (3)
  have h3 : ∀ p : X, p ∈ Aux.L0188.KH X → p ∈ closure (Aux.L0188.KH X \ {p}) := by
    intro p hp_KH
    have hni : ¬ IsOpen ({p} : Set X) := fun hiso =>
      hp_KH (hCCP_sub_AH (h_iso_CCP p hiso))
    have hp_cl : p ∈ closure (Set.univ \ {p}) := by
      rw [← Set.compl_eq_univ_sdiff]
      exact h_noniso_cl p hni
    simpa [Set.inter_univ] using h2 Set.univ p isClosed_univ ⟨hp_KH, trivial⟩ hp_cl
  -- Part (4)
  have h4a : IsSeqClosed (Aux.L0188.AH X) := by
    intro a p ha ht
    by_contra hp_notAH
    have hne : ∀ n, a n ≠ p := fun n h => hp_notAH (h ▸ ha n)
    let F : Set X := insert p (Set.range a)
    have hF_compact : IsCompact F := by
      rw [isCompact_iff_finite_subcover]
      intro ι U hU hcov
      obtain ⟨i₀, hi₀⟩ := Set.mem_iUnion.mp (hcov (Set.mem_insert p _))
      have hev : ∀ᶠ n in Filter.atTop, a n ∈ U i₀ :=
        ht.eventually ((hU i₀).mem_nhds hi₀)
      obtain ⟨N, hN⟩ := Filter.eventually_atTop.mp hev
      have hfin_choice : ∀ n : Fin N, ∃ i : ι, a n.val ∈ U i := fun n =>
        Set.mem_iUnion.mp (hcov (Set.mem_insert_of_mem p ⟨n.val, rfl⟩))
      choose f hf using hfin_choice
      classical
      refine ⟨insert i₀ (Finset.univ.image f), ?_⟩
      intro x hx
      rcases hx with rfl | ⟨n, rfl⟩
      · exact Set.mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hi₀⟩
      · by_cases hn : n < N
        · exact Set.mem_iUnion₂.mpr
            ⟨f ⟨n, hn⟩,
              Finset.mem_insert_of_mem (Finset.mem_image_of_mem f (Finset.mem_univ _)),
              hf ⟨n, hn⟩⟩
        · exact Set.mem_iUnion₂.mpr
            ⟨i₀, Finset.mem_insert_self _ _, hN n (Nat.le_of_not_lt hn)⟩
    have hF_closed : IsClosed F := hF_compact.isClosed
    have hF_sub : F \ {p} ⊆ Aux.L0188.AH X := by
      rintro x ⟨rfl | ⟨n, rfl⟩, hxp⟩
      · exact (hxp rfl).elim
      · exact ha n
    have hp_clF : p ∈ closure (F \ {p}) := by
      rw [mem_closure_iff]
      intro W hW hpW
      obtain ⟨N, hN⟩ := Filter.eventually_atTop.mp (ht.eventually (hW.mem_nhds hpW))
      exact ⟨a N, hN N le_rfl, Set.mem_insert_of_mem p ⟨N, rfl⟩, hne N⟩
    exact hp_notAH (L0183 X hM3 F p hF_closed hF_sub hp_clF).1
  have h4_imp : ∀ hseq : IsSeqClosed (Aux.L0188.AH X),
      ∀ (x : ℕ → X) (p : X), p ∈ Aux.L0188.KH X → Filter.Tendsto x Filter.atTop (nhds p) →
        ∀ᶠ n in Filter.atTop, x n ∈ Aux.L0188.KH X := by
    intro hseq x p hp_KH ht
    by_contra hnot
    have hfreq : ∃ᶠ n in Filter.atTop, x n ∈ Aux.L0188.AH X := by
      rw [Filter.not_eventually] at hnot
      exact hnot.mono fun _ hn => not_not.mp hn
    obtain ⟨φ, hφ_mono, hφ_mem⟩ := Filter.extraction_of_frequently_atTop hfreq
    exact hp_KH (hseq hφ_mem (ht.comp hφ_mono.tendsto_atTop))
  have h4b := h4_imp h4a
  have h4_iff :
      IsSeqClosed (Aux.L0188.AH X) ↔
        ∀ (x : ℕ → X) (p : X), p ∈ Aux.L0188.KH X → Filter.Tendsto x Filter.atTop (nhds p) →
          ∀ᶠ n in Filter.atTop, x n ∈ Aux.L0188.KH X := by
    refine ⟨h4_imp, fun h a p ha ht => ?_⟩
    by_contra hp_notAH
    obtain ⟨n, hn⟩ := (h a p hp_notAH ht).exists
    exact hn (ha n)
  exact ⟨⟨⟨h_intAH_sub_CCP, hCCP_sub_AH⟩, ⟨h_KH_sub_ENotCP, h_ENotCP_sub_clKH⟩,
    h1_iff, h_cl_eq, h_int_eq, h_int_compl⟩, h2, h3, ⟨h4a, h4b, h4_iff⟩⟩

end Proj
