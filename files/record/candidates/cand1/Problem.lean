import Proj.Defs

/-!
# Problem Statement for P1 (`M3 → M1`)

This file contains the formal statement `Proj.MainStatement` corresponding to
`problem/SPEC.md` §1 and §10 (G0 decisions).
-/

namespace Proj

/-- SPEC §1 & §10 (G0): Every M₃ (stratifiable) topological space `X : Type`
is an M₁ space. -/
def MainStatement : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsM3 X → IsM1 X

end Proj
