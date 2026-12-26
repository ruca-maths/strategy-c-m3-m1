{
  "mode": "lemma",
  "target_match": true,
  "target_match_note": "主張・仮定（(1)(3)(4) は SPEC.md §2.6 / Proj.IsM3 かつ X = ∅ を許容、(2) は一般位相空間かつ X = ∅ を許容）・定義（A_H(X)、C_CP(X)、単一 CP 族）は C-R16-01 および SPEC.md §2.2 と完全に一致している。σ-CP への混同や仮定の追加・量化子の入れ替えはない。",
  "verdict": "軽微な欠陥",
  "confidence": 0.95,
  "issues": [
    {
      "location": "証明 ステップ 3（(2) 後半・括弧書き）",
      "severity": "軽微",
      "kind": "論理の飛躍",
      "description": "超限再帰の終了順序数について「（孤立点等で最小元がある場合は $\\kappa = 1$）」と述べているが、任意の選択関数 $c$ に対しては偽である。最小元があっても $c(\\mathcal{U})$ が最小元以外を選べば $\\kappa > 1$ となり得る。なおこの括弧書きは例示にとどまり、再帰が $\\kappa \\ge 1$ で終了することの論証には影響しない。",
      "counterexample": "$X = \\{0, 1\\}$（離散位相）、$a = 0$、線形順序開近傍基 $\\mathcal{U} = \\{\\{0\\}, \\{0, 1\\}\\}$（最小元 $\\{0\\}$ を持つ）において、選択関数が $c(\\mathcal{U}) = \\{0, 1\\}$、$c(\\{\\{0\\}\\}) = \\{0\\}$ を選ぶと $U_0 = \\{0, 1\\}$、$\\mathcal{D}_1 = \\{\\{0\\}\\} \\neq \\emptyset$、$U_1 = \\{0\\}$、$\\mathcal{D}_2 = \\emptyset$ となり $\\kappa = 2 \\neq 1$。",
      "suggested_fix": "当該括弧書きを「（$U_0$ が最小元となった場合や $\\mathcal{U}$ が単元集合の場合は $\\kappa = 1$）」に修正するか削除する。"
    },
    {
      "location": "証明 ステップ 3（(2) 後半・Hartogs の補題の引用表現）",
      "severity": "軽微",
      "kind": "引用の誤用",
      "description": "「Hartogs の補題（真クラスから集合 $\\mathcal{U}$ への単射の非存在）」とあるが、厳密には Hartogs の補題は「任意の集合 $\\mathcal{U}$ に対し $\\mathcal{U}$ への単射が存在しない順序数 $\\theta$ が存在する」ことを主張する（真クラス $\\mathrm{Ord}$ から集合への単射の非存在は置換公理と Burali-Forti の逆理からも従う）。ZFC での終了性自体は完全に正しい。",
      "counterexample": null,
      "suggested_fix": "Hartogs の補題により $\\mathcal{U}$ への単射を持たない順序数 $\\theta$ をとり、$\\theta$ 未満のある $\\kappa \\ge 1$ で $\\mathcal{D}_\\kappa = \\emptyset$ となって再帰が終了する（もし全 $\\alpha < \\theta$ で $\\mathcal{D}_\\alpha \\neq \\emptyset$ なら $\\alpha \\mapsto U_\\alpha$ が単射 $\\theta \\hookrightarrow \\mathcal{U}$ となり矛盾）と述べる。"
    },
    {
      "location": "証明 ステップ 4（(3)・記号重複と空部分族）",
      "severity": "軽微",
      "kind": "仮定の不足",
      "description": "同じ段落内で可算コンパクト近傍 $M$ と有限部分集合の最大元 $M$ で記号が重複している。また $\\{H_n : n \\in \\mathbb{N}\\}$ の単一 CP 性の検証で非空部分族 $\\mathcal{S}$ のみを明示しており $\\mathcal{S} = \\emptyset$ の言及が省略されている（$\\operatorname{cl}_X(\\emptyset) = \\emptyset$ より自明）。さらに `[L-0002]` から直接 $a \\in V \\subseteq \\operatorname{cl}_X(V) \\subseteq \\operatorname{int}_X(M)$ を得ており、正則性の同値形（SPEC.md §2.1 / `[L-0001]`）の明示がない。",
      "counterexample": null,
      "suggested_fix": "最大元の記号を $M_0$ 等に変更し、$\\mathcal{S} = \\emptyset$ が自明であることと正則性の同値形（`[L-0001]` または SPEC.md §2.1）を一言補う。"
    },
    {
      "location": "証明 ステップ 5（(4)・$m = 0$ の表記と可算被覆の添字付け）",
      "severity": "軽微",
      "kind": "端点",
      "description": "有限部分被覆を持たない可算相対開被覆が可算無限ゆえ $\\mathbb{N}$ 添字にできる旨の明示がなく、また $z \\in \\widetilde{W}_0$（$m = 0$）のときの表記 $\\{d_0, \\dots, d_{m-1}\\}$ が空集合を意味することの明示がない（論理自体は $m_k \\ge k \\ge 0$ より $\\widetilde{W}_0 \\cap D = \\emptyset$ となり正しく成立）。",
      "counterexample": null,
      "suggested_fix": "「$m = 0$ のとき右辺は $\\emptyset$」と一文添え、可算被覆は有限部分被覆を持たないため可算無限（$\\mathbb{N}$ 添字可能）であることを補足する。"
    }
  ],
  "lemma_verdicts": [],
  "unverified_premises": [],
  "most_suspicious_step": "ステップ 3（(2) 後半）の線形順序開近傍基 $\\mathcal{U}$ から超限再帰で狭義減少共始列 $\\{U_\\alpha : \\alpha < \\kappa\\}$ を抽出する部分（任意選択による $\\kappa = 1$ の括弧書き反例、および $\\mathcal{D}_\\alpha = \\emptyset$ 時の共始性と Hartogs 停止論証）。主結論 $a \\in C_{\\mathrm{CP}}(X) \\subseteq A_H(X)$ は完全に成立する。",
  "details": "### 1. 主張・型・依存・間接前提の確認\n- **主張の照合**：$A_H(X)$、$C_{\\mathrm{CP}}(X)$、単一 CP 族の定義は `C-R16-01` および `SPEC.md` §2.2 と一致。主張の単一 CP（`C-R16-02` 全箇所）と $\\sigma$-CP の混同・型のずれはない（なお主張 1 行目の「単一 CP 族とは任意部分族 $\\mathcal{S}$ で…」は文脈上 $\\mathcal{S} \\subseteq \\mathcal{F}$ を意味する）。\n- **依存補題と間接依存（`ledger/ledger.jsonl` および各 `ledger/proofs/L-xxxx.md` を直接確認）**：\n  - 直接依存：`C-R16-01`（第 1 波盲目検証で `合格` 0.99 済み、主張・証明とも照合済み）、`L-0002`（`非形式検証済み` / `形式検証済み`、`depends_on: []`、`unverified_premises: []`）、`L-0007`（`非形式検証済み` / `形式検証済み`、`depends_on: []`、`unverified_premises: []`）。\n  - `C-R16-01` 経由の推移的依存：`L-0025`（`非形式検証済み` / `形式検証済み`、`depends_on: [L-0003, L-0013]`、`unverified_premises: []`）、`L-0053`（`非形式検証済み` / `形式検証済み`、`depends_on: []`、`unverified_premises: []`）、`L-0003`（`非形式検証済み` / `形式検証済み`、`unverified_premises: []`）、`L-0013`（`非形式検証済み` / `形式検証済み`、`unverified_premises: []`）。\n  - **未確認文献前提への間接依存**：なし（すべての推移的依存補題で `unverified_premises: []`）。申告前提は ZFC の選択公理（SPEC.md §3 A8 / §10 で許容済み）のみ。\n\n### 2. 3 端点と退化ケースの確認\n- **$X = \\emptyset$**：(1)(2)(3) は点 $a \\in X$ が存在せず、(4) は点 $a \\in X$ も非空開集合 $U \\in \\tau$ も存在しないためすべて空に真。\n- **$\\mathcal{F} = \\emptyset$**（$X = \\emptyset$ または $X \\neq \\emptyset$）：(1) の $\\{V_n : n \\in \\mathbb{N}\\}$、(2) 前半の $\\{V_\\alpha : \\alpha < \\kappa\\}$（$\\kappa \\ge 1$）、(2) 後半の $\\mathcal{U}$（$a \\in X \\in \\tau$ より非空）、(3) の $\\{H_n : n \\in \\mathbb{N}\\}$ はいずれも非空。単一 CP 性検査における部分族 $\\mathcal{S} = \\emptyset$ は $\\operatorname{cl}_X(\\emptyset) = \\emptyset = \\bigcup_{W \\in \\emptyset} \\operatorname{cl}_X(W)$ で成立（(1)(2) で明示、(3) で省略だが自明）。\n- **$X = \\emptyset \\land \\mathcal{F} = \\{\\emptyset\\}$** および **$X \\neq \\emptyset \\land \\mathcal{F} = \\{\\emptyset\\}$**：(1) は $a \\in \\operatorname{cl}_X(V_n)$（$\\operatorname{cl}_X(\\emptyset) = \\emptyset$）、(2) 前半は $V_\\alpha \\in \\tau \\setminus \\{\\emptyset\\}$、(2) 後半は $a \\in U$、(3) は $a \\in H_n$、(4) は $a \\in U$ により $\\emptyset$ のみの族は排除される。\n- **$N = 0$（(1)）**：$I_1 = \\emptyset$ となり $y \\in \\operatorname{cl}_X(\\emptyset) = \\emptyset$ に矛盾するため実際に $N \\ge 1$ が強制される。重複 $W_n = W_m$（$n < N \\le m$）があっても $\\bigcup \\mathcal{S} = (\\bigcup_{n \\in I_1} W_n) \\cup (\\bigcup_{n \\in I_2} W_n)$ は成立する。\n- **非 $T_1$ 空間（(2)）**：(2) は分離公理を使わず `[C-R16-01]`(2) も一般位相空間で成立するため問題なし。\n\n### 3. ステップごとの検査結果\n- **ステップ 1（端点）**：正しい。\n- **ステップ 2（(1)）**：`[L-0007]` の $G(\\{a\\}, n)$（$T_1$ 性で $\\{a\\}$ 閉）による $W_n = V_n \\cap G(\\{a\\}, n)$ は開集合性・$a \\in \\operatorname{cl}_X(W_n)$・細分性・単一 CP 性のすべてが厳密に成立。$y \\neq a$ で $y \\notin \\operatorname{cl}_X(G(\\{a\\}, N))$ をとり、減少性で $n \\ge N$ を $G(\\{a\\}, N)$ に押し込め、有限個の $n < N$ への帰着を行う論法は正確。有限非空族の重複による $\\mathbb{N}$ 添字化も正しい。\n- **ステップ 3（(2)）**：前半は $J = \\{\\alpha < \\kappa : V_\\alpha \\in \\mathcal{S}\\}$ の最小元 $\\alpha_0$ で $\\bigcup \\mathcal{S} = V_{\\alpha_0}$ となり単一 CP 開族 $\\mathcal{W} \\subseteq \\tau \\setminus \\{\\emptyset\\}$、仮定 (ii) より $a \\in \\operatorname{Conc}(\\mathcal{W})$ なので `[C-R16-01]`(2) より $a \\in A_H(X)$。後半は $\\mathcal{U} \\neq \\emptyset$、選択関数 $c$ による狭義減少超限再帰の共始性（$U \\notin \\mathcal{D}_\\alpha \\implies \\exists \\beta < \\alpha,\\ \\neg(U \\subsetneq U_\\beta)$ と線形順序性から $U_\\beta \\subseteq U$）・単射性による停止・最小元 $\\alpha_0 = \\min J$ による単一 CP 性・$a \\in U \\subseteq \\operatorname{cl}_X(U)$ による $C_{\\mathrm{CP}}(X) \\subseteq A_H(X)$ はすべて正確。ただし括弧書き「孤立点等で最小元がある場合は $\\kappa = 1$」に反例があり（`issues[0]`）、Hartogs の補題の表現にも軽微な不正確さがある（`issues[1]`）。\n- **ステップ 4（(3)）**：`[L-0002]`（正則性）で $a \\in V \\subseteq M' := \\operatorname{cl}_X(V) \\subseteq \\operatorname{int}_X(M)$ をとり、閉部分集合 $M'$ への可算コンパクト性の遺伝、$H_n := G(\\{a\\}, n) \\cap V$ の減少性と $\\bigcap_n \\operatorname{cl}_X(H_n) = \\{a\\}$、背理法と可算選択による $x_n \\in H_n \\setminus O \\subseteq M'$、$C_m := \\operatorname{cl}_X(\\{x_n : n \\ge m\\}) \\cap M'$ の減少非空相対閉集合列に対する $\\bigcap_m C_m \\neq \\emptyset$、および $y \\in \\{a\\} \\cap (X \\setminus O)$ の矛盾導出はすべて厳密。最小添字 $n_0$ による $\\bigcup \\mathcal{S} = H_{n_0}$ も重複なく成立（$m < n_0$ で $H_m = H_{n_0} \\in \\mathcal{S}$ なら最小性に反する）。記号重複等の軽微な点のみ（`issues[2]`）。\n- **ステップ 5（(4)）**：前半は (1)(2)(3) の対偶。後半は $a \\in V \\subseteq M := \\operatorname{cl}_X(V) \\subseteq U$ が可算コンパクトでないことから増大開集合列 $\\widetilde{W}_m$ を作り、従属選択で $m_0 = 0 < m_1 < \\cdots$ と $d_k \\in M \\setminus \\widetilde{W}_{m_k}$、$d_k \\in \\widetilde{W}_{m_{k+1}}$ を構成。$j < k$ で $d_j \\in \\widetilde{W}_{m_{j+1}} \\subseteq \\widetilde{W}_{m_k} \\not\\ni d_k$ より $k \\mapsto d_k$ は単射（$D$ は可算無限かつ $D \\subseteq M \\subseteq U$）。$z \\notin M$ は $X \\setminus M$、$z \\in M$ は $z \\in \\widetilde{W}_m$ から $k \\ge m \\implies m_k \\ge k \\ge m \\implies d_k \\notin \\widetilde{W}_m$ ゆえ有限集合 $(\\widetilde{W}_m \\cap D) \\setminus \\{z\\}$ を $T_1$ 性で除いた $O_z$ が $z \\in O_z$ かつ $O_z \\cap D \\subseteq \\{z\\}$ を満たす（これは $X$ での閉集合性と部分空間としての離散性の両方に同値）。$m = 0$ の表記等のみ軽微（`issues[3]`）。\n\n### 4. 結論\n主張 (1)(2)(3)(4) はすべて真であり、主論証に論理的穴や仮定不足・未確認前提への間接依存はない。ステップ 3 の例示括弧書きに明確な反例があるため判定は `軽微な欠陥` とするが、修正は自明で補題の数学的価値・主張は完全に保たれる。"
}