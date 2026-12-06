import Proj.Defs

/-!
# Main Statement (SPEC §1 and §10)

This file states the affirmative proposition $(P)$: every $M_3$ (stratifiable) space
is an $M_1$ space, quantified over topological spaces on `X : Type` (Type 0, per G0 A2).
-/

namespace Proj

/--
**Affirmative proposition $(P)$**: Every $M_3$ (stratifiable) topological space `X : Type`
is an $M_1$ space.
Corresponds to SPEC §1 (affirmative proposition $(P)$) and §10 (G0 decision A2).
-/
def MainStatement : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsM3 X → IsM1 X

end Proj