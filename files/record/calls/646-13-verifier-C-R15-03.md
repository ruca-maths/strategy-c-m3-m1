```json
{
  "mode": "lemma",
  "target_match": true,
  "target_match_note": "主張・仮定・依存（L-0004）および結論 (1)(2)(3) のすべてが証明内容と完全に一致している。A_H, K_H, C_CP, E_{¬CP} はすべて主張内で明示定義されており、単一 CP と σ-CP の混同もなく自己完結している。",
  "verdict": "合格",
  "confidence": 0.99,
  "issues": [],
  "lemma_verdicts": [
    {
      "id": "C-R15-03",
      "verdict": "合格",
      "confidence": 0.99
    }
  ],
  "unverified_premises": [],
  "most_suspicious_step": "ステップ 2〜4 における正則性による閉包保存域 V（p ∈ V ⊆ cl_X(V) ⊆ int_X(Y) ⊆ Y）の固定と、[L-0004](1) を用いた閉包一致・開性同値・単一 CP 性の相互移行（全ステップを検算し正当であることを確認済み）。",
  "details": "## 検証詳細（C-R15-03）\n\n### 1. 主張の照合・自己完結性・型照合\n- **自己完結性**：$A_H(Z), K_H(Z), C_{\\mathrm{CP}}(Z), E_{\\neg\\mathrm{CP}}(Z)$ の 4 集合および部分空間位相 $\\tau_Y$ が主張内で明示定義されており、$T_3$ 空間も `SPEC.md` §2.1 に準拠している。元の草稿の文脈への暗黙の依存はない。\n- **単一 CP と $\\sigma$-CP の仮定型照合**：主張の $A_H(Z)$ および $C_{\\mathrm{CP}}(Z)$ はともに「単一 CP（単一の閉包保存開族）」で定義されており、証明のステップ 3・4・5 でも一貫して単一 CP 族の閉包保存性 $\\operatorname{cl}(\\bigcup \\mathcal{S}) = \\bigcup_{W \\in \\mathcal{S}} \\operatorname{cl}(W)$（$\\forall \\mathcal{S} \\subseteq \\mathcal{W}$）のみを検証・使用している。$\\sigma$-CP との混同や型のずれはない。\n- **結論属性**：(1) の $A_H$ / $K_H$ 同値、(2) の $C_{\\mathrm{CP}}$ / $E_{\\neg\\mathrm{CP}}$ 同値、(3) の開部分空間 $U \\in \\tau$ に対する 4 等式すべてが過不足なく証明されている。\n\n### 2. 依存の確認\n- 引用補題は `L-0004` のみであり、台帳上で `status: 非形式検証済み`、`formal_status: 形式検証済み` であるため使用可能。\n- ステップ 2 で $A \\subseteq V \\subseteq \\operatorname{cl}_X(V) \\subseteq \\operatorname{int}_X(Y) \\subseteq Y$ を満たす $A$ に `L-0004`(1) を適用し $\\operatorname{cl}_Y(A) = \\operatorname{cl}_X(A) \\cap Y = \\operatorname{cl}_X(A)$ を得ている。仮定（$A \\subseteq Y$）は満たされている。\n- ステップ 2 で $(X, \\tau)$ の正則性（`SPEC.md` §2.1）から $p \\in V \\subseteq \\operatorname{cl}_X(V) \\subseteq \\operatorname{int}_X(Y)$ なる $V \\in \\tau$ をとる箇所も正当である（なお $T_1$ 性は証明に不要だが $T_3$ 仮定下では当然成立する）。\n\n### 3. ステップごとの検査\n- **ステップ 1**：$X = \\emptyset$、および $X \\neq \\emptyset$ かつ $\\operatorname{int}_X(Y) = \\emptyset$（$Y = \\emptyset$ を含む）の端点処理は正確。\n- **ステップ 2**：$W \\subseteq V$ に対する $W \\in \\tau \\iff W \\in \\tau_Y$ の検証を確認。$W \\in \\tau \\implies W = W \\cap Y \\in \\tau_Y$、逆に $W = O \\cap Y \\in \\tau_Y$ なら $W \\subseteq \\operatorname{int}_X(Y) \\subseteq Y$ より $W = (O \\cap Y) \\cap \\operatorname{int}_X(Y) = O \\cap \\operatorname{int}_X(Y) \\in \\tau$ で完全に正しい。\n- **ステップ 3（(1) の $\\Leftarrow$）**：$\\mathcal{W}_X := \\{W \\in \\mathcal{W}_Y : W \\subseteq V\\}$ について、開性・閉包所属・細分性（$p \\in O \\in \\tau$ に対し $O \\cap V \\in \\tau_Y$ を用いる）・CP 性（$\\mathcal{S} = \\emptyset$ を含む）の 4 条件すべてが正確に成り立つ。\n- **ステップ 4（(1) の $\\Rightarrow$）**：$\\mathcal{W}_Y := \\{W \\in \\mathcal{W}_X : W \\subseteq V\\}$ について、開性・閉包所属・細分性（$p \\in O_Y = O \\cap Y \\in \\tau_Y$ に対し $p \\in O \\cap V \\in \\tau$ を用い、$W \\subseteq O \\cap V \\subseteq O \\cap Y = O_Y$ を得る）・CP 性すべてが正確に成り立つ。$p \\in Y \\subseteq X$ ゆえ補集合の同値も従う。\n- **ステップ 5（(2)）**：同じ制限族で「$p \\in \\operatorname{cl}(W)$」を「$p \\in W$」に置換すると、点所属は部分族への制限で自明に保たれ、開性・細分性・CP 性はステップ 3・4 と同一の議論で成立する。\n- **ステップ 6（(3)）**：$U \\in \\tau$ に対し $\\operatorname{int}_X(U) = U$ であり、4 集合の左辺はいずれも定義上 $U$ の部分集合であるため、すべての $p \\in U$ に (1)(2) を適用することで 4 等式が得られる（$U = \\emptyset$ でも $\\emptyset = \\emptyset$ として成立）。\n\n### 4. 端点・退化ケースおよび攻撃\n- **3 端点チェック**：(a) 空空間 $X = \\emptyset$、(b) 空内部 $\\operatorname{int}_X(Y) = \\emptyset$（特に $Y = \\emptyset$ や (3) の $U = \\emptyset$）、(c) CP 条件における空部分族 $\\mathcal{S} = \\emptyset$ のいずれも破綻なく処理されている。\n- **仮定の必要性チェック**：$p \\in Y \\setminus \\operatorname{int}_X(Y)$（例：非孤立点 $p$ に対する $Y = \\{p\\}$）では (1)(2) とも反例が存在するため $p \\in \\operatorname{int}_X(Y)$ は必須。また正則性なしでは $\\operatorname{cl}_X(W)$ が $Y$ の外へ漏れ $Y$-CP 性が $X$-CP 性を保証しないため $T_3$（正則性）も本質的であり、主張の仮定配置は適切である。"
}
```
