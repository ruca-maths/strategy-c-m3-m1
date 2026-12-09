import Proj.Defs

/-!
# Problem: 主張（M₃ 空間ならば M₁ 空間であるか）

`SPEC.md` 第1節および第10節（G0 決定：宇宙レベル `X : Type`）に基づく主定理の主張。
-/

namespace Proj

/-- SPEC §1, §10 A2: 任意の位相空間 `(X : Type)` に対し、`X` が M₃ 空間（層状空間）
であるならば、`X` は M₁ 空間である。 -/
def MainStatement : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsM3 X → IsM1 X

end Proj