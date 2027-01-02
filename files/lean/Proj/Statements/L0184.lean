import Proj.Statements.L0188
import Mathlib.Topology.Defs.Sequences

/-!
# Statement of Lemma `L-0184`

This file states `Proj.L0184.Stmt`, corresponding to ledger lemma `L-0184`,
reusing `Proj.Aux.L0188.{AH, KH, CCP, ENotCP}`.

Let `(X, τ)` (with `X : Type`, per G0 decision; `X = ∅` allowed) be an `M₃`
space (`Proj.IsM3`). With `A_H`, `K_H = X \ A_H`, `C_CP`, `E_¬CP = X \ C_CP`
defined in `Proj.Aux.L0188`:
1. `int_X(A_H) ⊆ C_CP ⊆ A_H`, equivalently `K_H ⊆ E_¬CP ⊆ cl_X(K_H)`
   (hence `cl_X(E_¬CP) = cl_X(K_H)` and `int_X(A_H) = int_X(C_CP) = X \ cl_X(K_H)`).
2. For every closed `F ⊆ X` and every `p ∈ K_H ∩ F`, if `p` is non-isolated in `F`
   (i.e. `p ∈ cl_X(F \ {p})`), then `p ∈ cl_X((K_H ∩ F) \ {p})`.
3. In particular, `K_H` has no isolated points: for every `p ∈ K_H`,
   `p ∈ cl_X(K_H \ {p})`.
4. `A_H` is sequentially closed in `X` (`IsSeqClosed (AH X)`, i.e. every sequence
   `(a_n)` in `A_H` converging to `p ∈ X` satisfies `p ∈ A_H`), equivalently every
   sequence `(x_n)` in `X` converging to a point of `K_H` eventually lies in `K_H`.

Ledger dependencies (to be used in the proof file): `Proj.L0002`, `Proj.L0183`.
-/

namespace Proj

open Aux.L0188 in
/-- Ledger `L-0184`: Basic structural properties of `A_H`, `K_H`, `C_CP`, `E_¬CP`
in an `M₃` space `X : Type` (`X = ∅` allowed). -/
abbrev L0184.Stmt : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsM3 X →
    ((interior (AH X) ⊆ CCP X ∧ CCP X ⊆ AH X) ∧
      (KH X ⊆ ENotCP X ∧ ENotCP X ⊆ closure (KH X)) ∧
      ((interior (AH X) ⊆ CCP X ∧ CCP X ⊆ AH X) ↔
        (KH X ⊆ ENotCP X ∧ ENotCP X ⊆ closure (KH X))) ∧
      closure (ENotCP X) = closure (KH X) ∧
      interior (AH X) = interior (CCP X) ∧
      interior (CCP X) = (closure (KH X))ᶜ) ∧
    (∀ (F : Set X) (p : X),
      IsClosed F → p ∈ KH X ∩ F → p ∈ closure (F \ {p}) →
        p ∈ closure ((KH X ∩ F) \ {p})) ∧
    (∀ p : X, p ∈ KH X → p ∈ closure (KH X \ {p})) ∧
    (IsSeqClosed (AH X) ∧
      (∀ (x : ℕ → X) (p : X), p ∈ KH X → Filter.Tendsto x Filter.atTop (nhds p) →
        ∀ᶠ n in Filter.atTop, x n ∈ KH X) ∧
      (IsSeqClosed (AH X) ↔
        ∀ (x : ℕ → X) (p : X), p ∈ KH X → Filter.Tendsto x Filter.atTop (nhds p) →
          ∀ᶠ n in Filter.atTop, x n ∈ KH X))

/-- Nonvacuity witness: the discrete space `Bool` is a nonempty `M₃` space. -/
example : ∃ (X : Type) (_ : TopologicalSpace X), IsM3 X ∧ Nonempty X :=
  ⟨Bool, inferInstance,
    ⟨inferInstance, fun U _ => U,
      fun U _ => ⟨fun _ => isOpen_discrete U,
        (Set.iUnion_const U).symm,
        by simp [Set.iUnion_const]⟩,
      fun _ _ _ _ hUV _ => hUV⟩,
    ⟨true⟩⟩

/-- The empty space `Empty` also satisfies the `IsM3` hypothesis (`X = ∅` is allowed). -/
example : IsM3 Empty :=
  ⟨inferInstance, fun _ _ => ∅,
    fun U _ => by
      have hU : U = ∅ := Set.eq_empty_of_forall_notMem fun x => x.elim
      subst hU
      exact ⟨fun _ => isOpen_empty, by simp, by simp⟩,
    fun _ _ _ _ _ _ => Set.Subset.rfl⟩

end Proj
