```json
{
  "status": "完了",
  "remaining_sorry": 0,
  "depends_on_unproved": [],
  "obstacle": null,
  "iterations_used": 4,
  "notes": "lean/Proj/Lemmas/L0025.lean の import を `import Proj.Statements.L0025` のみ（Proj モジュール数 3：`Proj.Lemmas.L0025`, `Proj.Statements.L0025`, `Proj.Defs`、追加 Mathlib import ゼロ）に削減しました。単調増大層化（L0025.aux_strat）、単調正規性作用素（L0025.aux_monotone_normal）、および Zorn の補題による整列順序の存在（L0025.aux_exists_wellOrder; Mathlib.SetTheory.Cardinal.Order 不要）をすべて private 補助定理として自己完結に証明し、`lake.ps1 build Proj.Lemmas.L0025` が sorry なし・エラーなしで成功することを確認済みです（3.1s）。"
}
```
