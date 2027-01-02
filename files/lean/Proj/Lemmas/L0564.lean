import Proj.Statements.L0564

/-!
# Proof of Lemma `L-0564`

Formalizes ledger lemma `L-0564` (depends on: none).
-/

namespace Proj

/-- Ledger `L-0564`:
For any topological spaces `Z, Y : Type` (empty spaces allowed) and any closed
continuous surjection `f : Z → Y`, if `Z` is WAP then `Y` is WAP. -/
theorem L0564 : L0564.Stmt := by
  intro Z _ Y _ f hclosed hcont hsurj hWAP A hA
  have hcl_eq : ∀ E : Set Z, closure (f '' E) = f '' closure E := by
    intro E
    apply Set.Subset.antisymm
    · exact closure_minimal (Set.image_mono subset_closure) (hclosed (closure E) isClosed_closure)
    · rw [Set.image_subset_iff]
      exact closure_minimal (Set.image_subset_iff.mp subset_closure)
        (isClosed_closure.preimage hcont)
  have hpre_not_closed : ¬ IsClosed (f ⁻¹' A) := by
    intro h
    have hEq : f '' (f ⁻¹' A) = A := hsurj.image_preimage A
    exact hA (hEq ▸ hclosed (f ⁻¹' A) h)
  obtain ⟨z, ⟨_, hz_not⟩, E, hE_sub, hE_cl⟩ := hWAP (f ⁻¹' A) hpre_not_closed
  have hF_sub : f '' E ⊆ A := Set.image_subset_iff.mpr hE_sub
  have hF_cl : closure (f '' E) = f '' E ∪ {f z} := by
    rw [hcl_eq E, hE_cl, Set.image_union, Set.image_singleton]
  have hfz_mem : f z ∈ closure A :=
    closure_mono hF_sub (hF_cl.symm ▸ Or.inr rfl)
  exact ⟨f z, ⟨hfz_mem, hz_not⟩, f '' E, hF_sub, hF_cl⟩

end Proj
