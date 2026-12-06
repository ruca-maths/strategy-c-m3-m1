{
  "lemma_candidates": [
    {
      "provisional_id": "C-R01-01",
      "source": "R01-P1/D-L1",
      "statement": "任意の位相空間 $(X, \\tau)$ において、次の2条件は同値である：(a) $(X, \\tau)$ は正則空間である（すなわち任意の閉集合 $F \\subseteq X$ と任意の点 $x \\in X \\setminus F$ に対し、互いに素な開集合 $U, V \\in \\tau$ で $x \\in U$ かつ $F \\subseteq V$ を満たすものが存在する）；(b) 任意の点 $x \\in X$ と任意の開集合 $W \\in \\tau$（$x \\in W$）に対し、開集合 $U \\in \\tau$ が存在して $x \\in U \\subseteq \\overline{U} \\subseteq W$ を満たす。",
      "hypotheses": [
        "$(X, \\tau)$ は任意の位相空間である。"
      ],
      "depends_on": [],
      "proof": "1. **(a) $\\implies$ (b)**：(a) を仮定し、任意の $x \\in X$ と $W \\in \\tau$（$x \\in W$）をとる（$X = \\emptyset$ のときは全称記号が空に成り立つ）。\n2. $F := X \\setminus W$ とおくと、$W \\in \\tau$ より $F$ は $X$ の閉集合であり、$x \\in W$ より $x \\in X \\setminus F$ である。\n3. (a) より、開集合 $U, V \\in \\tau$ が存在して $U \\cap V = \\emptyset$、$x \\in U$、かつ $F \\subseteq V$ を満たす。\n4. $U \\cap V = \\emptyset$ より $U \\subseteq X \\setminus V$ である。$V \\in \\tau$ より $X \\setminus V$ は閉集合であるため、閉包の最小性から $\\overline{U} \\subseteq X \\setminus V$ を得る。\n5. また $F \\subseteq V$ より $X \\setminus V \\subseteq X \\setminus F = W$ である。よって $x \\in U \\subseteq \\overline{U} \\subseteq W$ が成り立つ。\n6. **(b) $\\implies$ (a)**：(b) を仮定し、閉集合 $F \\subseteq X$ と点 $x \\in X \\setminus F$ をとる（$X = \\emptyset$ または $F = \\emptyset$ の場合も以下の議論はそのまま成り立つ）。\n7. $W := X \\setminus F$ とおくと、$F$ が閉集合ゆえ $W \\in \\tau$ であり、$x \\in W$ である。\n8. (b) より、開集合 $U \\in \\tau$ が存在して $x \\in U \\subseteq \\overline{U} \\subseteq W$ を満たす。\n9. $V := X \\setminus \\overline{U}$ とおく。$\\overline{U}$ は閉集合であるため $V \\in \\tau$ である。\n10. $\\overline{U} \\subseteq W = X \\setminus F$ より $F \\subseteq X \\setminus \\overline{U} = V$ であり、$U \\subseteq \\overline{U}$ より $U \\cap V = U \\cap (X \\setminus \\overline{U}) = \\emptyset$ である。よって $U, V$ は互いに素な開集合で $x \\in U$ かつ $F \\subseteq V$ を満たす。",
      "unverified_premises": [],
      "overlap": null,
      "formalization": {
        "mathlib_concepts": [
          "TopologicalSpace",
          "IsOpen",
          "IsClosed",
          "closure",
          "isClosed_closure",
          "closure_minimal",
          "isOpen_compl_iff",
          "RegularSpace",
          "regularSpace_tfae"
        ],
        "difficulty": "S",
        "split": "分割不要。Mathlib の RegularSpace（フィルター定義）と SPEC.md の分離条件・近傍閉包条件の橋渡し補題として数行で形式化可能。"
      }
    },
    {
      "provisional_id": "C-R01-02",
      "source": "R01-P1/D-L2",
      "statement": "任意の位相空間 $(X, \\tau)$ が $M_3$ 空間（すなわち $T_1$ 空間であり、かつ各開集合 $U \\in \\tau$ に開集合列 $\\{S(U, n)\\}_{n \\in \\mathbb{N}} \\in \\tau^{\\mathbb{N}}$ を対応させる写像 $S$ で、(i) $U = \\bigcup_{n \\in \\mathbb{N}} S(U, n) = \\bigcup_{n \\in \\mathbb{N}} \\overline{S(U, n)}$、(ii) $U \\subseteq V \\implies \\forall n \\in \\mathbb{N},\\ S(U, n) \\subseteq S(V, n)$ を満たすものが存在する）であるならば、$(X, \\tau)$ は $T_3$ 空間（すなわち $T_1$ 空間かつ正則空間）である。",
      "hypotheses": [
        "$(X, \\tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。"
      ],
      "depends_on": [],
      "proof": "1. $(X, \\tau)$ を $M_3$ 空間とし、$M_3$ の定義による $T_1$ 性と層化写像 $S$ をとる。\n2. $T_1$ 性は定義より直ちに成り立つ。\n3. 正則性を示すため、任意の閉集合 $F \\subseteq X$ と任意の点 $x \\in X \\setminus F$ をとる（$X = \\emptyset$ のときは空に成り立つ）。\n4. $W := X \\setminus F$ とおくと $F$ が閉集合ゆえ $W \\in \\tau$ であり、$x \\in W$ である。\n5. $S$ の条件 (i) より $W = \\bigcup_{n \\in \\mathbb{N}} S(W, n)$ であるから、ある $n \\in \\mathbb{N}$ が存在して $x \\in S(W, n)$ となる。\n6. $U := S(W, n)$ とおくと、層化写像の条件より $U \\in \\tau$ かつ $x \\in U$ である。\n7. さらに $S$ の条件 (i) の第2等式より $\\bigcup_{k \\in \\mathbb{N}} \\overline{S(W, k)} = W$ であるから、特に $\\overline{U} = \\overline{S(W, n)} \\subseteq W = X \\setminus F$ が成り立つ。\n8. $V := X \\setminus \\overline{U}$ とおくと、$\\overline{U}$ が閉集合ゆえ $V \\in \\tau$ であり、$\\overline{U} \\subseteq X \\setminus F$ より $F \\subseteq V$、かつ $U \\subseteq \\overline{U}$ より $U \\cap V = \\emptyset$ である。よって $(X, \\tau)$ は正則空間であり、$T_1$ 性と合わせて $T_3$ 空間である。",
      "unverified_premises": [],
      "overlap": null,
      "formalization": {
        "mathlib_concepts": [
          "Proj.IsM3",
          "T1Space",
          "RegularSpace",
          "regularSpace_tfae",
          "isClosed_closure",
          "subset_closure",
          "isOpen_compl_iff"
        ],
        "difficulty": "S",
        "split": "分割不要。Proj.IsM3 から RegularSpace を直接導く基本補題。"
      }
    },
    {
      "provisional_id": "C-R01-03",
      "source": "R01-P1/D-L3",
      "statement": "任意の位相空間 $(X, \\tau)$ が $M_3$ 空間であるならば、各開集合 $U \\in \\tau$ に開集合列 $\\{S'(U, n)\\}_{n \\in \\mathbb{N}} \\in \\tau^{\\mathbb{N}}$ を対応させる写像 $S'$ が存在して、$M_3$ 空間の定義の条件 (i) $\\forall U \\in \\tau,\\ U = \\bigcup_{n \\in \\mathbb{N}} S'(U, n) = \\bigcup_{n \\in \\mathbb{N}} \\overline{S'(U, n)}$ および条件 (ii) $\\forall U, V \\in \\tau,\\ U \\subseteq V \\implies \\forall n \\in \\mathbb{N},\\ S'(U, n) \\subseteq S'(V, n)$ に加えて、単調増大性 $\\forall U \\in \\tau,\\ \\forall n \\in \\mathbb{N},\\ S'(U, n) \\subseteq S'(U, n+1)$ を満たす。",
      "hypotheses": [
        "$(X, \\tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。"
      ],
      "depends_on": [],
      "proof": "1. $(X, \\tau)$ を $M_3$ 空間とし、定義の条件 (i), (ii) を満たす層化写像を $S$ とする。\n2. 各 $U \\in \\tau$ と $n \\in \\mathbb{N} = \\{0, 1, 2, \\dots\\}$ に対して、$S'(U, n) := \\bigcup_{k=0}^{n} S(U, k) = \\bigcup \\{S(U, k) : k \\in \\mathbb{N},\\ k \\le n\\}$ と定義する。\n3. **開集合性**：任意の $U \\in \\tau$ と $n \\in \\mathbb{N}$ に対し、各 $k \\le n$ について $S(U, k) \\in \\tau$ であるから、その和集合 $S'(U, n)$ も $\\tau$ に属する開集合である。\n4. **$n$ に関する単調増大性**：任意の $U \\in \\tau$ と $n \\in \\mathbb{N}$ に対し、$\\{k \\in \\mathbb{N} : k \\le n\\} \\subseteq \\{k \\in \\mathbb{N} : k \\le n+1\\}$ であるから、$S'(U, n) = \\bigcup_{k=0}^{n} S(U, k) \\subseteq \\bigcup_{k=0}^{n+1} S(U, k) = S'(U, n+1)$ が成り立つ。\n5. **条件 (i) の検証**：任意の $U \\in \\tau$ をとる（$U = \\emptyset$ を含む）。各 $n \\in \\mathbb{N}$ について、すべての $k \\le n$ に対し $S(U, k) \\subseteq \\bigcup_{m \\in \\mathbb{N}} S(U, m) = U$ ゆえ $S'(U, n) \\subseteq U$ であり、また $k = n$ より $S(U, n) \\subseteq S'(U, n)$ である。よって $U = \\bigcup_{n \\in \\mathbb{N}} S(U, n) \\subseteq \\bigcup_{n \\in \\mathbb{N}} S'(U, n) \\subseteq U$ となり $\\bigcup_{n \\in \\mathbb{N}} S'(U, n) = U$ を得る。\n6. 次に各 $n \\in \\mathbb{N}$ について、添字集合 $\\{k \\in \\mathbb{N} : k \\le n\\}$ は非空有限集合であるため、有限和の閉包と閉包の有限和の一致（$\\overline{A \\cup B} = \\overline{A} \\cup \\overline{B}$ と $n$ に関する帰納法）により $\\overline{S'(U, n)} = \\overline{\\bigcup_{k=0}^{n} S(U, k)} = \\bigcup_{k=0}^{n} \\overline{S(U, k)}$ が成り立つ。$S$ の条件 (i) より各 $k \\le n$ で $\\overline{S(U, k)} \\subseteq \\bigcup_{m \\in \\mathbb{N}} \\overline{S(U, m)} = U$ であるから $\\overline{S'(U, n)} \\subseteq U$、また $S(U, n) \\subseteq S'(U, n)$ より $\\overline{S(U, n)} \\subseteq \\overline{S'(U, n)}$ である。よって $U = \\bigcup_{n \\in \\mathbb{N}} \\overline{S(U, n)} \\subseteq \\bigcup_{n \\in \\mathbb{N}} \\overline{S'(U, n)} \\subseteq U$ となり $\\bigcup_{n \\in \\mathbb{N}} \\overline{S'(U, n)} = U$ を得る。\n7. **条件 (ii) の検証**：任意の $U, V \\in \\tau$ で $U \\subseteq V$ なるものと、任意の $n \\in \\mathbb{N}$ をとる。各 $k \\le n$ について $S$ の条件 (ii) より $S(U, k) \\subseteq S(V, k)$ であるから、和集合をとって $S'(U, n) = \\bigcup_{k=0}^{n} S(U, k) \\subseteq \\bigcup_{k=0}^{n} S(V, k) = S'(V, n)$ が成り立つ。",
      "unverified_premises": [],
      "overlap": null,
      "formalization": {
        "mathlib_concepts": [
          "Proj.IsM3",
          "isOpen_biUnion",
          "Set.Finite.closure_biUnion",
          "closure_iUnion_of_finite",
          "closure_mono"
        ],
        "difficulty": "S",
        "split": "分割不要。Finset.range (n + 1) 上の iUnion / biUnion として直接定義し形式化可能。"
      }
    },
    {
      "provisional_id": "C-R01-04",
      "source": "R01-P1/D-L4",
      "statement": "位相空間 $(X, \\tau)$ と任意の部分集合 $Y \\subseteq X$（部分空間位相 $\\tau_Y := \\{U \\cap Y : U \\in \\tau\\}$ を備える）について、$(X, \\tau)$ における閉包を $\\overline{\\cdot}^X$、$(Y, \\tau_Y)$ における閉包を $\\overline{\\cdot}^Y$ と表すとき、次が成り立つ：(1) 任意の部分集合 $A \\subseteq Y$ に対し、$\\overline{A}^Y = \\overline{A}^X \\cap Y$；(2) 任意の部分集合 $W \\subseteq Y$ に対し $\\widetilde{W} := X \\setminus \\overline{Y \\setminus W}^X$ とおくと、(a) $\\widetilde{W} \\in \\tau$、(b) $W_1 \\subseteq W_2 \\subseteq Y \\implies \\widetilde{W_1} \\subseteq \\widetilde{W_2}$、(c) $W \\in \\tau_Y \\implies \\widetilde{W} \\cap Y = W$。",
      "hypotheses": [
        "$(X, \\tau)$ は位相空間であり、$Y \\subseteq X$ は部分空間位相 $\\tau_Y := \\{U \\cap Y : U \\in \\tau\\}$ を備える。"
      ],
      "depends_on": [],
      "proof": "1. **主張 (1) の証明**：$A \\subseteq Y$ とする（$Y = \\emptyset$ または $A = \\emptyset$ の場合も含む）。\n2. $(\\subseteq)$：$\\overline{A}^X$ は $(X, \\tau)$ の閉集合ゆえ $X \\setminus \\overline{A}^X \\in \\tau$ である。よって $Y \\setminus (\\overline{A}^X \\cap Y) = (X \\setminus \\overline{A}^X) \\cap Y \\in \\tau_Y$ となり、$\\overline{A}^X \\cap Y$ は $(Y, \\tau_Y)$ の閉集合である。また $A \\subseteq \\overline{A}^X$ かつ $A \\subseteq Y$ より $A \\subseteq \\overline{A}^X \\cap Y$ である。$(Y, \\tau_Y)$ における閉包の最小性より $\\overline{A}^Y \\subseteq \\overline{A}^X \\cap Y$ を得る。\n3. $(\\supseteq)$：$\\overline{A}^Y$ は $(Y, \\tau_Y)$ の閉集合ゆえ $Y \\setminus \\overline{A}^Y \\in \\tau_Y$ であり、定義からある $U \\in \\tau$ が存在して $Y \\setminus \\overline{A}^Y = U \\cap Y$ となる。$F := X \\setminus U$ とおくと $F$ は $(X, \\tau)$ の閉集合であり、$\\overline{A}^Y \\subseteq Y$ ゆえ $F \\cap Y = (X \\setminus U) \\cap Y = Y \\setminus (U \\cap Y) = Y \\setminus (Y \\setminus \\overline{A}^Y) = \\overline{A}^Y$ である。$A \\subseteq \\overline{A}^Y = F \\cap Y \\subseteq F$ かつ $F$ は $X$ の閉集合であるから、$(X, \\tau)$ における閉包の最小性より $\\overline{A}^X \\subseteq F$ である。両辺に $Y$ との共通部分をとると $\\overline{A}^X \\cap Y \\subseteq F \\cap Y = \\overline{A}^Y$ を得る。以上より $\\overline{A}^Y = \\overline{A}^X \\cap Y$ が成り立つ。\n4. **主張 (2) の証明**：(a) 任意の $W \\subseteq Y$ に対し、$\\overline{Y \\setminus W}^X$ は $(X, \\tau)$ の閉集合であるから、その補集合 $\\widetilde{W} = X \\setminus \\overline{Y \\setminus W}^X$ は $\\tau$ に属する開集合である。\n5. (b) $W_1 \\subseteq W_2 \\subseteq Y$ とすると $Y \\setminus W_2 \\subseteq Y \\setminus W_1$ である。閉包の単調性より $\\overline{Y \\setminus W_2}^X \\subseteq \\overline{Y \\setminus W_1}^X$ となり、$X$ での補集合をとることで $\\widetilde{W_1} = X \\setminus \\overline{Y \\setminus W_1}^X \\subseteq X \\setminus \\overline{Y \\setminus W_2}^X = \\widetilde{W_2}$ を得る。\n6. (c) $W \\in \\tau_Y$ とする。まず $Y \\setminus W \\subseteq \\overline{Y \\setminus W}^X$ より $\\widetilde{W} \\cap (Y \\setminus W) = (X \\setminus \\overline{Y \\setminus W}^X) \\cap (Y \\setminus W) = \\emptyset$ であるため、$\\widetilde{W} \\cap Y \\subseteq W$ が成り立つ。逆に $W \\in \\tau_Y$ よりある $U \\in \\tau$ が存在して $W = U \\cap Y$ となる。このとき $U \\cap (Y \\setminus W) = U \\cap (Y \\setminus (U \\cap Y)) = \\emptyset$ ゆえ $Y \\setminus W \\subseteq X \\setminus U$ である。$X \\setminus U$ は $(X, \\tau)$ の閉集合であるから、閉包の最小性より $\\overline{Y \\setminus W}^X \\subseteq X \\setminus U$、すなわち $U \\subseteq X \\setminus \\overline{Y \\setminus W}^X = \\widetilde{W}$ が従う。両辺に $Y$ との共通部分をとれば $W = U \\cap Y \\subseteq \\widetilde{W} \\cap Y$ である。よって $\\widetilde{W} \\cap Y = W$ が成り立つ。",
      "unverified_premises": [],
      "overlap": null,
      "formalization": {
        "mathlib_concepts": [
          "TopologicalSpace",
          "closure",
          "isClosed_closure",
          "closure_minimal",
          "closure_mono",
          "isOpen_compl_iff"
        ],
        "difficulty": "S",
        "split": "分割不要。Lean では Subtype ↥Y 上で IsInducing.closure_eq_preimage_closure_image を利用可能。"
      }
    },
    {
      "provisional_id": "C-R01-05",
      "source": "R01-P1/D-L5",
      "statement": "任意の位相空間 $(X, \\tau)$ が $M_3$ 空間であり、$Y \\subseteq X$ が任意の部分集合であるとき、部分空間 $(Y, \\tau_Y)$（ここで $\\tau_Y := \\{U \\cap Y : U \\in \\tau\\}$）も $M_3$ 空間である。",
      "hypotheses": [
        "$(X, \\tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。",
        "$Y \\subseteq X$ は部分空間位相 $\\tau_Y = \\{U \\cap Y : U \\in \\tau\\}$ を備える任意の部分集合である。"
      ],
      "depends_on": [],
      "proof": "1. $(X, \\tau)$ を $M_3$ 空間とし、その層化写像を $S$ とする。$(X, \\tau)$ と $(Y, \\tau_Y)$ における閉包をそれぞれ $\\overline{\\cdot}^X, \\overline{\\cdot}^Y$ と表す。\n2. **$(Y, \\tau_Y)$ の $T_1$ 性**：任意の $y \\in Y$ をとる（$Y = \\emptyset$ のときは空に成り立つ）。$(X, \\tau)$ は $T_1$ 空間ゆえ $\\{y\\}$ は $X$ で閉であり $X \\setminus \\{y\\} \\in \\tau$ である。よって $Y \\setminus \\{y\\} = (X \\setminus \\{y\\}) \\cap Y \\in \\tau_Y$ となり、$\\{y\\}$ は $(Y, \\tau_Y)$ の閉集合である。ゆえに $(Y, \\tau_Y)$ は $T_1$ 空間である。\n3. **部分空間閉包公式の確認**：任意の部分集合 $A \\subseteq Y$ について $\\overline{A}^Y = \\overline{A}^X \\cap Y$ が成り立つ。実際、$\\overline{A}^X \\cap Y$ は $A$ を含み $Y \\setminus (\\overline{A}^X \\cap Y) = (X \\setminus \\overline{A}^X) \\cap Y \\in \\tau_Y$ より $(Y, \\tau_Y)$ の閉集合なので $\\overline{A}^Y \\subseteq \\overline{A}^X \\cap Y$ である。逆に $Y \\setminus \\overline{A}^Y = U \\cap Y$（$U \\in \\tau$）と書けば $F := X \\setminus U$ は $X$ の閉集合で $F \\cap Y = \\overline{A}^Y \\supseteq A$ を満たすため、$\\overline{A}^X \\subseteq F$、よって $\\overline{A}^X \\cap Y \\subseteq F \\cap Y = \\overline{A}^Y$ を得る。\n4. **標準的最大開拡張の構成と性質**：各 $W \\in \\tau_Y$ に対して $\\widetilde{W} := X \\setminus \\overline{Y \\setminus W}^X$ とおく。このとき、(a) $\\overline{Y \\setminus W}^X$ が $X$ で閉ゆえ $\\widetilde{W} \\in \\tau$；(b) $W_1 \\subseteq W_2 \\subseteq Y$ なら $Y \\setminus W_2 \\subseteq Y \\setminus W_1$ より $\\overline{Y \\setminus W_2}^X \\subseteq \\overline{Y \\setminus W_1}^X$ となり $\\widetilde{W_1} \\subseteq \\widetilde{W_2}$；(c) $\\widetilde{W} \\cap Y = W$ が成り立つ（実際、$Y \\setminus W \\subseteq \\overline{Y \\setminus W}^X$ より $\\widetilde{W} \\cap (Y \\setminus W) = \\emptyset$ ゆえ $\\widetilde{W} \\cap Y \\subseteq W$ であり、また $W = U \\cap Y$（$U \\in \\tau$）と書けば $Y \\setminus W \\subseteq X \\setminus U$ より $\\overline{Y \\setminus W}^X \\subseteq X \\setminus U$、すなわち $U \\subseteq \\widetilde{W}$ となり $W = U \\cap Y \\subseteq \\widetilde{W} \\cap Y$ である）。\n5. **層化写像の構成と開性**：各 $W \\in \\tau_Y$ と $n \\in \\mathbb{N}$ に対して $S_Y(W, n) := S(\\widetilde{W}, n) \\cap Y$ と定義する。$\\widetilde{W} \\in \\tau$ より $S(\\widetilde{W}, n) \\in \\tau$ であるから、$S_Y(W, n) \\in \\tau_Y$ である。\n6. **条件 (i) の検証**：任意の $W \\in \\tau_Y$ をとる（$W = \\emptyset$ を含む）。$S$ の条件 (i) と $\\widetilde{W} \\cap Y = W$ より、$\\bigcup_{n \\in \\mathbb{N}} S_Y(W, n) = \\bigl(\\bigcup_{n \\in \\mathbb{N}} S(\\widetilde{W}, n)\\bigr) \\cap Y = \\widetilde{W} \\cap Y = W$ である。また各 $n \\in \\mathbb{N}$ で $S_Y(W, n) \\subseteq \\overline{S_Y(W, n)}^Y$ ゆえ $W \\subseteq \\bigcup_{n \\in \\mathbb{N}} \\overline{S_Y(W, n)}^Y$。逆に $S_Y(W, n) \\subseteq S(\\widetilde{W}, n)$ より $\\overline{S_Y(W, n)}^X \\subseteq \\overline{S(\\widetilde{W}, n)}^X$ であり、ステップ 3 より $\\overline{S_Y(W, n)}^Y = \\overline{S_Y(W, n)}^X \\cap Y \\subseteq \\overline{S(\\widetilde{W}, n)}^X \\cap Y$ を得る。$n \\in \\mathbb{N}$ で和集合をとれば $\\bigcup_{n \\in \\mathbb{N}} \\overline{S_Y(W, n)}^Y \\subseteq \\bigl(\\bigcup_{n \\in \\mathbb{N}} \\overline{S(\\widetilde{W}, n)}^X\\bigr) \\cap Y = \\widetilde{W} \\cap Y = W$ を得る。\n7. **条件 (ii) の検証**：任意の $W_1, W_2 \\in \\tau_Y$（$W_1 \\subseteq W_2$）と $n \\in \\mathbb{N}$ に対し、ステップ 4(b) より $\\widetilde{W_1} \\subseteq \\widetilde{W_2}$（いずれも $\\tau$ に属する）ゆえ $S(\\widetilde{W_1}, n) \\subseteq S(\\widetilde{W_2}, n)$、よって $S_Y(W_1, n) = S(\\widetilde{W_1}, n) \\cap Y \\subseteq S(\\widetilde{W_2}, n) \\cap Y = S_Y(W_2, n)$ である。以上より $(Y, \\tau_Y)$ は $M_3$ 空間である。",
      "unverified_premises": [],
      "overlap": null,
      "formalization": {
        "mathlib_concepts": [
          "Proj.IsM3",
          "T1Space",
          "closure",
          "closure_minimal",
          "closure_mono",
          "isOpen_compl_iff"
        ],
        "difficulty": "M",
        "split": "C-R01-04（部分空間閉包公式と最大開拡張）を切り出した上で本補題を証明すると形式化が明快。"
      }
    },
    {
      "provisional_id": "C-R01-06",
      "source": "R01-P1/D-L6",
      "statement": "任意の位相空間 $(X, \\tau)$ が $M_1$ 空間（すなわち $T_3$ 空間（$T_1$ かつ正則）であり、かつ $\\sigma$-閉包保存な開基 $\\mathcal{B}$ を持つ空間）であるならば、$(X, \\tau)$ は $M_3$ 空間である。",
      "hypotheses": [
        "$(X, \\tau)$ は $M_1$ 空間である（SPEC.md §2.4 / Proj.IsM1）。"
      ],
      "depends_on": [],
      "proof": "1. $(X, \\tau)$ を $M_1$ 空間とする。定義より $(X, \\tau)$ は $T_1$ 空間かつ正則空間であり、列 $\\{\\mathcal{B}_n\\}_{n \\in \\mathbb{N}}$（各 $\\mathcal{B}_n \\subseteq \\mathcal{P}(X)$ は閉包保存族）が存在して $\\mathcal{B} = \\bigcup_{n \\in \\mathbb{N}} \\mathcal{B}_n$ が開基（$\\mathcal{B} \\subseteq \\tau$ かつ任意の $x \\in U \\in \\tau$ に対し $x \\in B \\subseteq U$ なる $B \\in \\mathcal{B}$ が存在）となる。\n2. $T_1$ 性は $M_1$ 空間の定義から直ちに成り立つ。\n3. 任意の $U \\in \\tau$ と $n \\in \\mathbb{N}$ に対し、$\\mathcal{A}_n(U) := \\{B \\in \\mathcal{B}_n : \\overline{B} \\subseteq U\\}$ および $S(U, n) := \\bigcup_{B \\in \\mathcal{A}_n(U)} B$ と定義する（$\\mathcal{A}_n(U) = \\emptyset$ のときは $S(U, n) = \\emptyset$）。\n4. **開集合性**：各 $B \\in \\mathcal{A}_n(U)$ は $B \\in \\mathcal{B}_n \\subseteq \\mathcal{B} \\subseteq \\tau$ より開集合であるから、その和集合 $S(U, n)$ も $\\tau$ に属する開集合である。\n5. **条件 (ii) の検証**：$U, V \\in \\tau$ で $U \\subseteq V$ かつ $n \\in \\mathbb{N}$ とすると、任意の $B \\in \\mathcal{A}_n(U)$ について $\\overline{B} \\subseteq U \\subseteq V$ ゆえ $B \\in \\mathcal{A}_n(V)$ であり、$\\mathcal{A}_n(U) \\subseteq \\mathcal{A}_n(V)$ から $S(U, n) \\subseteq S(V, n)$ を得る。\n6. **条件 (i) の検証**：任意の $U \\in \\tau$ をとる。まず各 $n \\in \\mathbb{N}$ で $S(U, n) \\subseteq \\overline{S(U, n)}$ ゆえ $\\bigcup_{n \\in \\mathbb{N}} S(U, n) \\subseteq \\bigcup_{n \\in \\mathbb{N}} \\overline{S(U, n)}$ である。\n7. 次に各 $n \\in \\mathbb{N}$ について $\\mathcal{A}_n(U) \\subseteq \\mathcal{B}_n$ かつ $\\mathcal{B}_n$ は閉包保存族であるから、$\\overline{S(U, n)} = \\overline{\\bigcup_{B \\in \\mathcal{A}_n(U)} B} = \\bigcup_{B \\in \\mathcal{A}_n(U)} \\overline{B} \\subseteq U$ が成り立つ（$\\mathcal{A}_n(U) = \\emptyset$ のときも $\\overline{\\emptyset} = \\emptyset \\subseteq U$ で成立）。よって $\\bigcup_{n \\in \\mathbb{N}} \\overline{S(U, n)} \\subseteq U$。\n8. 最後に $U \\subseteq \\bigcup_{n \\in \\mathbb{N}} S(U, n)$ を示す（$U = \\emptyset$ なら空に成立）。任意の $x \\in U$ をとる。$F := X \\setminus U$ は閉集合で $x \\in X \\setminus F$ であるため、正則性より互いに素な開集合 $W, V \\in \\tau$ で $x \\in W$ かつ $F \\subseteq V$ を満たすものが存在する。$W \\subseteq X \\setminus V$ かつ $X \\setminus V$ は閉集合ゆえ $\\overline{W} \\subseteq X \\setminus V \\subseteq X \\setminus F = U$ である。$\\mathcal{B}$ が開基であることから、$x \\in W \\in \\tau$ に対しある $B \\in \\mathcal{B}$ が存在して $x \\in B \\subseteq W$ となる。$\\mathcal{B} = \\bigcup_{n \\in \\mathbb{N}} \\mathcal{B}_n$ よりある $n \\in \\mathbb{N}$ で $B \\in \\mathcal{B}_n$ であり、$\\overline{B} \\subseteq \\overline{W} \\subseteq U$ より $B \\in \\mathcal{A}_n(U)$ となる。よって $x \\in B \\subseteq S(U, n) \\subseteq \\bigcup_{m \\in \\mathbb{N}} S(U, m)$ である。\n9. 以上より $U \\subseteq \\bigcup_{n \\in \\mathbb{N}} S(U, n) \\subseteq \\bigcup_{n \\in \\mathbb{N}} \\overline{S(U, n)} \\subseteq U$ が成り立ち、$(X, \\tau)$ は $M_3$ 空間である。",
      "unverified_premises": [],
      "overlap": null,
      "formalization": {
        "mathlib_concepts": [
          "Proj.IsM1",
          "Proj.IsM3",
          "Proj.IsOpenBase",
          "Proj.IsSigmaClosurePreserving",
          "RegularSpace",
          "regularSpace_tfae",
          "isOpen_biUnion",
          "closure_mono"
        ],
        "difficulty": "S",
        "split": "分割不要。Lean でそのまま簡潔に形式化可能。"
      }
    },
    {
      "provisional_id": "C-R01-07",
      "source": "R01-P2/D-L3",
      "statement": "$(X, \\tau)$ を $M_3$ 空間とする。このとき、各閉集合 $F \\subseteq X$ と $n \\in \\mathbb{N}$ に開集合 $G(F, n) \\in \\tau$ を対応させる写像 $G$ が存在して、次をすべて満たす：(1) 各 $G(F, n)$ は開集合であり、$F \\subseteq G(F, n+1) \\subseteq G(F, n)$；(2) 閉集合 $F_1 \\subseteq F_2$ に対し、任意の $n \\in \\mathbb{N}$ で $G(F_1, n) \\subseteq G(F_2, n)$；(3) 任意の閉集合 $F$ に対し $F = \\bigcap_{n \\in \\mathbb{N}} G(F, n) = \\bigcap_{n \\in \\mathbb{N}} \\overline{G(F, n)}$；(4) 任意の閉集合 $F \\subseteq X$ と任意の $x \\in X \\setminus F$ に対し、ある $n \\in \\mathbb{N}$ が存在して $x \\notin \\overline{\\bigcup_{y \\in F} G(\\{y\\}, n)}$ が成り立つ（ここで $T_1$ 性より $\\{y\\}$ は閉集合である）。",
      "hypotheses": [
        "$(X, \\tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。"
      ],
      "depends_on": [],
      "proof": "1. $(X, \\tau)$ の層化写像を $S$ とし、各 $U \\in \\tau$ と $n \\in \\mathbb{N}$ に対し $S'(U, n) := \\bigcup_{k \\le n} S(U, k)$ とおく。すると $S'(U, n) \\in \\tau$、$S'(U, n) \\subseteq S'(U, n+1)$、$\\bigcup_{n \\in \\mathbb{N}} S'(U, n) = U$、閉包と有限和の交換より $\\overline{S'(U, n)} = \\bigcup_{k \\le n} \\overline{S(U, k)} \\subseteq U$ ゆえ $\\bigcup_{n \\in \\mathbb{N}} \\overline{S'(U, n)} = U$、かつ $U \\subseteq V \\implies S'(U, n) \\subseteq S'(V, n)$ が成り立つ。\n2. 任意の閉集合 $F \\subseteq X$（よって $X \\setminus F \\in \\tau$）と $n \\in \\mathbb{N}$ に対し $G(F, n) := X \\setminus \\overline{S'(X \\setminus F, n)}$ と定義する。\n3. **(1) の証明**：$G(F, n)$ は閉集合 $\\overline{S'(X \\setminus F, n)}$ の補集合なので開集合である。また $\\overline{S'(X \\setminus F, n)} \\subseteq X \\setminus F$ より補集合をとって $F \\subseteq G(F, n)$。さらに $S'(X \\setminus F, n) \\subseteq S'(X \\setminus F, n+1)$ より閉包をとって $\\overline{S'(X \\setminus F, n)} \\subseteq \\overline{S'(X \\setminus F, n+1)}$、補集合をとって $G(F, n+1) \\subseteq G(F, n)$。\n4. **(2) の証明**：$F_1 \\subseteq F_2$ を閉集合とすると $X \\setminus F_2 \\subseteq X \\setminus F_1$ は開集合である。$S'$ の単調性より $S'(X \\setminus F_2, n) \\subseteq S'(X \\setminus F_1, n)$、閉包と補集合をとって $G(F_1, n) \\subseteq G(F_2, n)$。\n5. **(3) の証明**：(1) より $F \\subseteq \\bigcap_{n \\in \\mathbb{N}} G(F, n) \\subseteq \\bigcap_{n \\in \\mathbb{N}} \\overline{G(F, n)}$。逆に各 $n \\in \\mathbb{N}$ で $S'(X \\setminus F, n) \\subseteq \\overline{S'(X \\setminus F, n)}$ より $G(F, n) \\subseteq X \\setminus S'(X \\setminus F, n)$ であり、右辺は開集合 $S'(X \\setminus F, n)$ の補集合ゆえ閉集合であるから $\\overline{G(F, n)} \\subseteq X \\setminus S'(X \\setminus F, n)$。よって $\\bigcap_{n \\in \\mathbb{N}} \\overline{G(F, n)} \\subseteq \\bigcap_{n \\in \\mathbb{N}} (X \\setminus S'(X \\setminus F, n)) = X \\setminus \\bigcup_{n \\in \\mathbb{N}} S'(X \\setminus F, n) = X \\setminus (X \\setminus F) = F$。\n6. **(4) の証明**：$F$ を閉集合、$x \\in X \\setminus F$ とする。$X \\setminus F \\in \\tau$ より $X \\setminus F = \\bigcup_{n \\in \\mathbb{N}} S'(X \\setminus F, n)$ であり、ある $n \\in \\mathbb{N}$ で $x \\in S'(X \\setminus F, n)$ となる。任意の $y \\in F$ に対し、$T_1$ 性より $\\{y\\}$ は閉集合、$X \\setminus F \\subseteq X \\setminus \\{y\\}$ は開集合なので、$S'$ の単調性より $S'(X \\setminus F, n) \\subseteq S'(X \\setminus \\{y\\}, n) \\subseteq \\overline{S'(X \\setminus \\{y\\}, n)}$。したがって $S'(X \\setminus F, n) \\cap G(\\{y\\}, n) = \\emptyset$ がすべての $y \\in F$ について成り立つ。よって $S'(X \\setminus F, n) \\cap \\bigcup_{y \\in F} G(\\{y\\}, n) = \\emptyset$ であり、$S'(X \\setminus F, n)$ は $x$ の開近傍なので $x \\notin \\overline{\\bigcup_{y \\in F} G(\\{y\\}, n)}$ が成り立つ。",
      "unverified_premises": [],
      "overlap": null,
      "formalization": {
        "mathlib_concepts": [
          "Proj.IsM3",
          "T1Space",
          "isClosed_singleton",
          "isOpen_compl_iff",
          "isClosed_compl_iff",
          "closure_mono",
          "closure_minimal"
        ],
        "difficulty": "M",
        "split": "C-R01-03（単調増大層化 S'）を切り出した上で、G(F, n) の補題を証明すると簡潔。"
      }
    },
    {
      "provisional_id": "C-R01-08",
      "source": "R01-P2/D-L4",
      "statement": "$(X, \\tau)$ を台集合 $X$ が可算（有限または可算無限、すなわち単射 $f : X \\to \\mathbb{N}$ が存在）かつ $T_3$ な位相空間とする。各点 $x \\in X$ に対して開集合からなる $\\sigma$-閉包保存族 $\\mathcal{U}_x = \\bigcup_{n \\in \\mathbb{N}} \\mathcal{U}_{x, n}$（各 $\\mathcal{U}_{x, n} \\subseteq \\tau$ は閉包保存）が存在して点 $x$ の局所開近傍基（$\\forall U \\in \\tau,\\ x \\in U \\implies \\exists B \\in \\mathcal{U}_x,\\ x \\in B \\subseteq U$）になるならば、$(X, \\tau)$ は $M_1$ 空間である。",
      "hypotheses": [
        "$(X, \\tau)$ は可算（単射 $f : X \\to \\mathbb{N}$ が存在）かつ $T_3$ 空間（$T_1$ かつ正則）である。",
        "各 $x \\in X$ に対し $\\sigma$-閉包保存族 $\\mathcal{U}_x = \\bigcup_{n \\in \\mathbb{N}} \\mathcal{U}_{x, n} \\subseteq \\tau$ が存在し、$x$ の局所開近傍基をなす。"
      ],
      "depends_on": [],
      "proof": "1. $X$ の可算性より単射 $f : X \\to \\mathbb{N}$ を1つ固定する（$X = \\emptyset$ の場合は空写像）。\n2. 各 $(k, n) \\in \\mathbb{N} \\times \\mathbb{N}$ に対し $\\mathcal{C}_{k, n} \\subseteq \\mathcal{P}(X)$ を次のように定義する：ある $x \\in X$ で $f(x) = k$ となるものが存在すれば（$f$ の単射性より一意）$\\mathcal{C}_{k, n} := \\mathcal{U}_{x, n}$、存在しなければ $\\mathcal{C}_{k, n} := \\emptyset$。\n3. 任意の $(k, n) \\in \\mathbb{N} \\times \\mathbb{N}$ について $\\mathcal{C}_{k, n}$ は閉包保存であり、$\\mathcal{C}_{k, n} \\subseteq \\tau$ である（$\\mathcal{U}_{x, n}$ は仮定より閉包保存、$\\emptyset$ は $\\overline{\\emptyset} = \\emptyset$ より自明に閉包保存）。\n4. $\\mathbb{N}$ と $\\mathbb{N} \\times \\mathbb{N}$ の間の全単射 $p : \\mathbb{N} \\to \\mathbb{N} \\times \\mathbb{N}$ をとり、$\\mathcal{B}_m := \\mathcal{C}_{p(m)}$、$\\mathcal{B} := \\bigcup_{m \\in \\mathbb{N}} \\mathcal{B}_m$ とおく。\n5. $p$ の全射性と $f$ の全域性より $\\mathcal{B} = \\bigcup_{x \\in X} \\mathcal{U}_x$ であり、$\\mathcal{B}$ は $\\sigma$-閉包保存かつ $\\mathcal{B} \\subseteq \\tau$ である。\n6. 任意の $x \\in X$ と開集合 $U \\in \\tau$（$x \\in U$）に対し、仮定よりある $B \\in \\mathcal{U}_x \\subseteq \\mathcal{B}$ が存在して $x \\in B \\subseteq U$ となる。したがって $\\mathcal{B}$ は開基であり、$T_3$ 性と合わせて $(X, \\tau)$ は $M_1$ 空間である。",
      "unverified_premises": [],
      "overlap": null,
      "formalization": {
        "mathlib_concepts": [
          "Proj.IsM1",
          "Proj.IsOpenBase",
          "Proj.IsSigmaClosurePreserving",
          "Proj.IsClosurePreserving",
          "Countable",
          "T1Space",
          "RegularSpace"
        ],
        "difficulty": "S",
        "split": "分割不要。Countable からの単射と ℕ ≃ ℕ × ℕ 相当の対関数を用いれば短い。"
      }
    },
    {
      "provisional_id": "C-R01-09",
      "source": "R01-P2/D-L5",
      "statement": "位相空間 $(X, \\tau)$ において、$\\mathcal{Q} \\subseteq \\mathcal{P}(X)$ が正則閉集合（すなわちすべての $Q \\in \\mathcal{Q}$ が $Q = \\overline{\\operatorname{int}(Q)}$ を満たし、特に閉集合）からなる閉包保存族であるならば、$\\mathcal{A} := \\{\\operatorname{int}(Q) : Q \\in \\mathcal{Q}\\}$ は開集合からなる閉包保存族である。",
      "hypotheses": [
        "$(X, \\tau)$ は位相空間であり、$\\mathcal{Q} \\subseteq \\mathcal{P}(X)$ はすべての $Q \\in \\mathcal{Q}$ が $Q = \\overline{\\operatorname{int}(Q)}$ を満たす閉包保存族である。"
      ],
      "depends_on": [],
      "proof": "1. 任意の $Q \\in \\mathcal{Q}$ について $\\operatorname{int}(Q) \\in \\tau$ ゆえ $\\mathcal{A} \\subseteq \\tau$ である。\n2. 任意の部分族 $\\mathcal{A}' \\subseteq \\mathcal{A}$ をとり、$\\mathcal{Q}' := \\{Q \\in \\mathcal{Q} : \\operatorname{int}(Q) \\in \\mathcal{A}'\\}$ とおく。定義より $\\bigcup_{A \\in \\mathcal{A}'} A = \\bigcup_{Q \\in \\mathcal{Q}'} \\operatorname{int}(Q)$ かつ $\\bigcup_{Q \\in \\mathcal{Q}'} \\overline{\\operatorname{int}(Q)} = \\bigcup_{A \\in \\mathcal{A}'} \\overline{A}$ である。\n3. 各 $Q \\in \\mathcal{Q}'$ について $\\operatorname{int}(Q) \\subseteq Q$ なので $\\bigcup_{Q \\in \\mathcal{Q}'} \\operatorname{int}(Q) \\subseteq \\bigcup_{Q \\in \\mathcal{Q}'} Q$ である。\n4. 両辺の閉包をとり、$\\mathcal{Q}$ の閉包保存性、各 $Q$ の閉性（$\\overline{Q} = Q$）、および正則閉性（$Q = \\overline{\\operatorname{int}(Q)}$）を用いると、$\\overline{\\bigcup_{A \\in \\mathcal{A}'} A} = \\overline{\\bigcup_{Q \\in \\mathcal{Q}'} \\operatorname{int}(Q)} \\subseteq \\overline{\\bigcup_{Q \\in \\mathcal{Q}'} Q} = \\bigcup_{Q \\in \\mathcal{Q}'} \\overline{Q} = \\bigcup_{Q \\in \\mathcal{Q}'} Q = \\bigcup_{Q \\in \\mathcal{Q}'} \\overline{\\operatorname{int}(Q)} = \\bigcup_{A \\in \\mathcal{A}'} \\overline{A}$ が成り立つ。\n5. 逆包含 $\\bigcup_{A \\in \\mathcal{A}'} \\overline{A} \\subseteq \\overline{\\bigcup_{A \\in \\mathcal{A}'} A}$ は任意の集合族について成り立つため等号が成立し、$\\mathcal{A}$ は閉包保存である。",
      "unverified_premises": [],
      "overlap": null,
      "formalization": {
        "mathlib_concepts": [
          "Proj.IsClosurePreserving",
          "interior",
          "closure",
          "isOpen_interior",
          "interior_subset",
          "closure_mono"
        ],
        "difficulty": "S",
        "split": "分割不要。集合包含の連鎖のみで数行で形式化可能。"
      }
    },
    {
      "provisional_id": "C-R01-10",
      "source": "R01-P2/D-L6",
      "statement": "台集合 $X$ が可算（有限または可算無限）である任意の $M_3$ 空間 $(X, \\tau)$ は $M_2$ 空間である（すなわち $T_3$ 空間であり、かつ閉集合からなる $\\sigma$-閉包保存準基 $\\mathcal{Q} = \\bigcup_{n \\in \\mathbb{N}} \\mathcal{Q}_n$ を持つ。ここで準基とは、任意の $x \\in X$ と $U \\in \\tau$（$x \\in U$）に対し $x \\in \\operatorname{int}(Q) \\subseteq Q \\subseteq U$ を満たす $Q \\in \\mathcal{Q}$ が存在することである）。",
      "hypotheses": [
        "$(X, \\tau)$ は台集合 $X$ が可算（単射 $f : X \\to \\mathbb{N}$ が存在）な $M_3$ 空間である。"
      ],
      "depends_on": [],
      "proof": "1. $(X, \\tau)$ を可算 $M_3$ 空間とし、$M_3$ 定義の層化写像を $S$ とする。$M_3$ 性より $T_1$ 空間であり、任意の閉集合 $F$ と $x \\in X \\setminus F$ に対し $W = X \\setminus F \\in \\tau$ のある $n$ で $x \\in S(W, n)$ かつ $\\overline{S(W, n)} \\subseteq W$ となるため $S(W, n)$ と $X \\setminus \\overline{S(W, n)}$ が分離開集合を与え、$(X, \\tau)$ は正則（よって $T_3$）である。\n2. 各 $U \\in \\tau$ と $n \\in \\mathbb{N}$ に対し $S'(U, n) := \\bigcup_{k \\le n} S(U, k)$ とおくと $S'$ は単調増大層化写像（$S'(U, n) \\in \\tau$、$\\bigcup_n S'(U, n) = \\bigcup_n \\overline{S'(U, n)} = U$、$U \\subseteq V \\implies S'(U, n) \\subseteq S'(V, n)$）となる。さらに閉集合 $F \\subseteq X$ と $n \\in \\mathbb{N}$ に対し $G(F, n) := X \\setminus \\overline{S'(X \\setminus F, n)} \\in \\tau$ とおく。\n3. 可算性より単射 $f : X \\to \\mathbb{N}$ を固定する（$X = \\emptyset$ のときは $\\mathcal{Q}_n = \\emptyset$ で自明）。各 $n \\in \\mathbb{N}$ と $y \\in X$ に対し $P(y) := \\{z \\in X : f(z) < f(y)\\}$ とおき、$h(n, y) := G(\\{y\\}, n) \\setminus P(y)$ と定義する。$P(y)$ は $f$ の単射性より有限集合 $\\{0, \\dots, f(y)-1\\}$ の逆像であるため有限集合であり、$T_1$ 性より閉集合である。よって $h(n, y)$ は開集合 $G(\\{y\\}, n)$ から閉集合 $P(y)$ を除いた開集合であり、$y \\in G(\\{y\\}, n)$（$\\overline{S'(X \\setminus \\{y\\}, n)} \\subseteq X \\setminus \\{y\\}$ より）かつ $y \\notin P(y)$ ゆえ $y \\in h(n, y) \\subseteq G(\\{y\\}, n)$ である。\n4. **（点有限性）**：任意の $x \\in X$ に対し、$x \\in h(n, y) \\implies x \\notin P(y) \\implies f(y) \\le f(x)$ である。よって $K(n, x) := \\{y \\in X : x \\in h(n, y)\\} \\subseteq \\{y \\in X : f(y) \\le f(x)\\}$ であり、右辺は $\\{0, \\dots, f(x)\\}$ の $f$ による逆像として有限集合ゆえ $K(n, x)$ は有限集合である。\n5. 各 $n \\in \\mathbb{N}$ と $U \\in \\tau$ に対し $C_n(U) := X \\setminus \\bigcup_{y \\in X \\setminus U} h(n, y)$ とおき、$\\mathcal{Q}_n := \\{C_n(U) : U \\in \\tau\\}$、$\\mathcal{Q} := \\bigcup_{n \\in \\mathbb{N}} \\mathcal{Q}_n$ とおく。各 $C_n(U)$ は開集合の和集合の補集合ゆえ閉集合であり、各 $y \\in X \\setminus U$ について $y \\in h(n, y)$ なので $C_n(U) \\subseteq U$ である。\n6. **（$\\mathcal{Q}_n$ の閉包保存性）**：任意の部分族 $\\mathcal{Q}' = \\{C_n(U) : U \\in \\mathcal{U}'\\} \\subseteq \\mathcal{Q}_n$（$\\mathcal{U}' \\subseteq \\tau$）をとる。$\\mathcal{U}' = \\emptyset$ なら $\\overline{\\emptyset} = \\emptyset$ で自明。$\\mathcal{U}' \\neq \\emptyset$ とし $x \\notin \\bigcup_{U \\in \\mathcal{U}'} C_n(U)$ とすると、各 $U \\in \\mathcal{U}'$ に対しある $y_U \\in X \\setminus U$ が存在して $x \\in h(n, y_U)$（特に $y_U \\in K(n, x)$）となる。よって $K(n, x)$ は非空有限集合であり、$V := \\bigcap_{y \\in K(n, x)} h(n, y)$ は $x$ を含む開集合である。任意の $U \\in \\mathcal{U}'$ で $V \\subseteq h(n, y_U) \\subseteq X \\setminus C_n(U)$ ゆえ $V \\cap \\bigcup_{U \\in \\mathcal{U}'} C_n(U) = \\emptyset$、すなわち $x \\notin \\overline{\\bigcup_{U \\in \\mathcal{U}'} C_n(U)}$。よって $\\bigcup \\mathcal{Q}'$ は閉集合であり $\\overline{\\bigcup \\mathcal{Q}'} = \\bigcup \\mathcal{Q}' = \\bigcup_{Q \\in \\mathcal{Q}'} \\overline{Q}$、すなわち $\\mathcal{Q}_n$ は閉包保存である。\n7. **（準基性）**：任意の $x \\in U \\in \\tau$ をとる。$F := X \\setminus U$ は閉集合で $x \\in X \\setminus F$ ゆえ、$X \\setminus F = \\bigcup_{n \\in \\mathbb{N}} S'(X \\setminus F, n)$ よりある $n \\in \\mathbb{N}$ で $x \\in S'(X \\setminus F, n)$ となる。任意の $y \\in F$ に対し $X \\setminus F \\subseteq X \\setminus \\{y\\}$ ゆえ $S'(X \\setminus F, n) \\subseteq S'(X \\setminus \\{y\\}, n) \\subseteq \\overline{S'(X \\setminus \\{y\\}, n)}$、すなわち $S'(X \\setminus F, n) \\cap G(\\{y\\}, n) = \\emptyset$。よって $S'(X \\setminus F, n) \\cap \\bigcup_{y \\in F} h(n, y) \\subseteq S'(X \\setminus F, n) \\cap \\bigcup_{y \\in F} G(\\{y\\}, n) = \\emptyset$ であり、開近傍 $S'(X \\setminus F, n) \\ni x$ が $\\bigcup_{y \\in F} h(n, y)$ と交わらないため $x \\notin \\overline{\\bigcup_{y \\in F} h(n, y)}$。したがって $x \\in X \\setminus \\overline{\\bigcup_{y \\in F} h(n, y)} = \\operatorname{int}(X \\setminus \\bigcup_{y \\in F} h(n, y)) = \\operatorname{int}(C_n(U)) \\subseteq C_n(U) \\subseteq U$ となり、$\\mathcal{Q}$ は閉集合からなる $\\sigma$-閉包保存準基である。",
      "unverified_premises": [],
      "overlap": null,
      "formalization": {
        "mathlib_concepts": [
          "Proj.IsM3",
          "Countable",
          "T1Space",
          "RegularSpace",
          "Proj.IsSigmaClosurePreserving",
          "Proj.IsClosurePreserving",
          "interior",
          "closure",
          "isClosed_singleton",
          "Set.Finite.isOpen_sInter"
        ],
        "difficulty": "L",
        "split": "C-R01-02（M3⇒T3）、C-R01-03（S'）、C-R01-07（G と一様分離）を補助補題として切り出し、さらに Proj.IsQuasiBase / Proj.IsM2 を Defs 外に定義すれば見通しよく形式化できる。"
      }
    },
    {
      "provisional_id": "C-R01-11",
      "source": "R01-P2/D-L7",
      "statement": "台集合 $X$ が有限（空集合 $X = \\emptyset$ を含む）である任意の $T_1$ 空間（特に任意の有限 $M_3$ 空間）は $M_1$ 空間である。",
      "hypotheses": [
        "$(X, \\tau)$ は有限な台集合 $X$ 上の $T_1$ 空間である。"
      ],
      "depends_on": [],
      "proof": "1. $X$ が有限 $T_1$ 空間ならば、任意の部分集合は有限集合であり、$T_1$ 性より単元集合（よってその有限和である任意の有限集合）は閉集合である。特に任意の $x \\in X$ に対し $X \\setminus \\{x\\}$ は有限集合ゆえ閉集合であり、したがって $\\{x\\}$ は開集合である（離散位相；$X = \\emptyset$ のときは空に成立）。\n2. 任意の閉集合 $F \\subseteq X$ と $x \\in X \\setminus F$ に対し、$U = \\{x\\}$ と $V = X \\setminus \\{x\\}$ は互いに素な開集合で $x \\in U$、$F \\subseteq V$ を満たすため $(X, \\tau)$ は正則（したがって $T_3$）である。\n3. $\\mathcal{B}_0 := \\{\\{x\\} : x \\in X\\}$、$n \\ge 1$ に対し $\\mathcal{B}_n := \\emptyset$、$\\mathcal{B} := \\bigcup_{n \\in \\mathbb{N}} \\mathcal{B}_n = \\mathcal{B}_0$ とおく。\n4. 任意の $\\mathcal{A}' \\subseteq \\mathcal{B}_0$ は有限集合族なので、有限和と閉包の交換により $\\overline{\\bigcup_{A \\in \\mathcal{A}'} A} = \\bigcup_{A \\in \\mathcal{A}'} \\overline{A}$ が成り立つ（$\\mathcal{A}' = \\emptyset$ でも $\\overline{\\emptyset} = \\emptyset$ より成立）。また $\\emptyset$ は自明に閉包保存である。\n5. 各 $\\{x\\} \\in \\mathcal{B}$ は開集合であり、任意の $x \\in U \\in \\tau$ に対し $x \\in \\{x\\} \\subseteq U$ かつ $\\{x\\} \\in \\mathcal{B}$ なので、$\\mathcal{B}$ は $\\sigma$-閉包保存開基であり、$(X, \\tau)$ は $M_1$ 空間である。",
      "unverified_premises": [],
      "overlap": null,
      "formalization": {
        "mathlib_concepts": [
          "Proj.IsM1",
          "T1Space",
          "RegularSpace",
          "DiscreteTopology",
          "Finite.instDiscreteTopology",
          "Set.Finite.closure_sUnion"
        ],
        "difficulty": "S",
        "split": "分割不要。Finite.instDiscreteTopology を用いれば極めて短く形式化可能。"
      }
    },
    {
      "provisional_id": "C-R01-12",
      "source": "R01-P3/D-L3",
      "statement": "位相空間 $(X, \\tau)$ が $M_3$ 空間ならば、次が成り立つ：(a) 各閉集合 $F \\subseteq X$ と各 $n \\in \\mathbb{N}$ に開集合 $G(F, n) \\in \\tau$ を対応させる写像 $G$ であって、(i) $F \\subseteq G(F, n)$ かつ $G(F, n+1) \\subseteq G(F, n)$、(ii) $F = \\bigcap_{n \\in \\mathbb{N}} G(F, n) = \\bigcap_{n \\in \\mathbb{N}} \\overline{G(F, n)}$、(iii) 閉集合 $F_1 \\subseteq F_2 \\implies \\forall n \\in \\mathbb{N},\\ G(F_1, n) \\subseteq G(F_2, n)$ を満たすものが存在する；(b) $(X, \\tau)$ は $\\sigma$-クッション対開基（$\\sigma$-cushioned pair-base）を持つ。すなわち列 $\\{\\mathcal{P}_n\\}_{n \\in \\mathbb{N}}$（各 $\\mathcal{P}_n \\subseteq \\tau \\times \\tau$）が存在して、(i) すべての $(P_1, P_2) \\in \\bigcup_{n \\in \\mathbb{N}} \\mathcal{P}_n$ で $P_1 \\subseteq P_2$、(ii) 任意の $x \\in U \\in \\tau$ に対し $x \\in P_1 \\subseteq P_2 \\subseteq U$ となる $(P_1, P_2) \\in \\bigcup_{n \\in \\mathbb{N}} \\mathcal{P}_n$ が存在、(iii) 各 $n \\in \\mathbb{N}$ と任意の部分族 $\\mathcal{P}' \\subseteq \\mathcal{P}_n$ に対し $\\overline{\\bigcup_{(P_1, P_2) \\in \\mathcal{P}'} P_1} \\subseteq \\bigcup_{(P_1, P_2) \\in \\mathcal{P}'} P_2$ が成り立つ。",
      "hypotheses": [
        "$(X, \\tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。"
      ],
      "depends_on": [],
      "proof": "1. $(X, \\tau)$ の層化写像を $S$ とし、各 $U \\in \\tau$ と $n \\in \\mathbb{N}$ に対し $S'(U, n) := \\bigcup_{k=0}^{n} S(U, k)$ とおく。すると $S'(U, n) \\in \\tau$、$S'(U, n) \\subseteq S'(U, n+1)$、$\\bigcup_{n \\in \\mathbb{N}} S'(U, n) = U$、閉包と有限和の交換より $\\overline{S'(U, n)} = \\bigcup_{k=0}^{n} \\overline{S(U, k)} \\subseteq U$ ゆえ $\\bigcup_{n \\in \\mathbb{N}} \\overline{S'(U, n)} = U$、かつ $U \\subseteq V \\implies S'(U, n) \\subseteq S'(V, n)$ が成り立つ。\n2. **(a) の構成と検証**：任意の閉集合 $F \\subseteq X$ に対し $X \\setminus F \\in \\tau$ であり、各 $n \\in \\mathbb{N}$ で $G(F, n) := X \\setminus \\overline{S'(X \\setminus F, n)}$ とおく（$F = \\emptyset$ や $F = X$ の場合も同様）。\n3. $\\overline{S'(X \\setminus F, n)}$ は閉集合ゆえ $G(F, n) \\in \\tau$。また $\\overline{S'(X \\setminus F, n)} \\subseteq X \\setminus F$ より補集合をとって $F \\subseteq G(F, n)$。さらに $S'(X \\setminus F, n) \\subseteq S'(X \\setminus F, n+1)$ より $\\overline{S'(X \\setminus F, n)} \\subseteq \\overline{S'(X \\setminus F, n+1)}$ ゆえ $G(F, n+1) \\subseteq G(F, n)$。\n4. $S'(X \\setminus F, n) \\subseteq \\overline{S'(X \\setminus F, n)}$ より $G(F, n) \\subseteq X \\setminus S'(X \\setminus F, n)$。右辺は開集合の補集合ゆえ閉集合であるため $\\overline{G(F, n)} \\subseteq X \\setminus S'(X \\setminus F, n)$。よって $F \\subseteq \\bigcap_{n \\in \\mathbb{N}} G(F, n) \\subseteq \\bigcap_{n \\in \\mathbb{N}} \\overline{G(F, n)} \\subseteq \\bigcap_{n \\in \\mathbb{N}} (X \\setminus S'(X \\setminus F, n)) = X \\setminus \\bigcup_{n \\in \\mathbb{N}} S'(X \\setminus F, n) = F$ となり (a)(ii) が従う。\n5. 閉集合 $F_1 \\subseteq F_2$ に対し $X \\setminus F_2 \\subseteq X \\setminus F_1$（いずれも開集合）ゆえ、$S'$ の単調性より $S'(X \\setminus F_2, n) \\subseteq S'(X \\setminus F_1, n)$、閉包と補集合より $G(F_1, n) \\subseteq G(F_2, n)$（(a)(iii)）。\n6. **(b) の構成と検証**：各 $n \\in \\mathbb{N}$ に対し $\\mathcal{P}_n := \\{(S'(U, n), U) : U \\in \\tau\\}$ とおく。すべての $(S'(U, n), U) \\in \\mathcal{P}_n$ に対し $S'(U, n) \\subseteq U$（(b)(i)）。\n7. 任意の $x \\in U \\in \\tau$ に対し $U = \\bigcup_{n \\in \\mathbb{N}} S'(U, n)$ よりある $n \\in \\mathbb{N}$ で $x \\in S'(U, n)$、よって $(S'(U, n), U) \\in \\mathcal{P}_n$ が $x \\in P_1 \\subseteq P_2 \\subseteq U$ を満たす（(b)(ii)）。\n8. 任意の $n \\in \\mathbb{N}$ と部分族 $\\mathcal{P}' \\subseteq \\mathcal{P}_n$ をとる。$\\mathcal{P}' = \\emptyset$ なら $\\overline{\\emptyset} = \\emptyset \\subseteq \\emptyset$ で成り立つ。$\\mathcal{P}' \\neq \\emptyset$ として $\\mathcal{U}' := \\{U \\in \\tau : (S'(U, n), U) \\in \\mathcal{P}'\\}$ とおき $V := \\bigcup \\mathcal{U}' \\in \\tau$ とする。任意の $U \\in \\mathcal{U}'$ に対し $U \\subseteq V$ ゆえ $S'$ の単調性から $S'(U, n) \\subseteq S'(V, n)$。ゆえに $\\bigcup_{U \\in \\mathcal{U}'} S'(U, n) \\subseteq S'(V, n)$ であり、閉包をとって $\\overline{\\bigcup_{U \\in \\mathcal{U}'} S'(U, n)} \\subseteq \\overline{S'(V, n)} \\subseteq V = \\bigcup_{U \\in \\mathcal{U}'} U$ を得る（(b)(iii)）。",
      "unverified_premises": [],
      "overlap": null,
      "formalization": {
        "mathlib_concepts": [
          "Proj.IsM3",
          "isOpen_sUnion",
          "isOpen_compl_iff",
          "closure_mono",
          "closure_minimal"
        ],
        "difficulty": "M",
        "split": "(a) と (b) は独立に C-R01-03（S'）から導出でき、(b) の cushioned pair-base の述語は補助定義として置ける。"
      }
    },
    {
      "provisional_id": "C-R01-13",
      "source": "R01-P3/D-L4",
      "statement": "任意の $M_3$ 空間 $(X, \\tau)$ は完全正規（すべての開集合が $F_\\sigma$ 集合、すなわち閉集合の可算和であり、かつ正規空間）であり、さらに単調正規である。すなわち、互いに素な閉集合の組 $(A, B)$ に開集合 $H(A, B) \\in \\tau$ を割り当てる写像が存在して、(i) $A \\subseteq H(A, B) \\subseteq \\overline{H(A, B)} \\subseteq X \\setminus B$、(ii) 閉集合の組 $(A, B), (A', B')$ が $A \\cap B = \\emptyset$, $A' \\cap B' = \\emptyset$, $A \\subseteq A'$, $B' \\subseteq B$ を満たせば $H(A, B) \\subseteq H(A', B')$ が成り立つ。",
      "hypotheses": [
        "$(X, \\tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。"
      ],
      "depends_on": [],
      "proof": "1. $(X, \\tau)$ の層化写像を $S$ とする。任意の $U \\in \\tau$ に対し $U = \\bigcup_{n \\in \\mathbb{N}} \\overline{S(U, n)}$ は閉集合の可算和ゆえ $F_\\sigma$ 集合である。\n2. 各 $U \\in \\tau$ と $n \\in \\mathbb{N}$ に対し $S'(U, n) := \\bigcup_{k=0}^{n} S(U, k)$ とおき、閉集合 $F \\subseteq X$ と $n \\in \\mathbb{N}$ に対し $G(F, n) := X \\setminus \\overline{S'(X \\setminus F, n)}$ とおく。すると各 $G(F, n)$ は開集合、$F \\subseteq G(F, n+1) \\subseteq G(F, n)$、$F_1 \\subseteq F_2 \\implies G(F_1, n) \\subseteq G(F_2, n)$、および $F = \\bigcap_{n \\in \\mathbb{N}} \\overline{G(F, n)}$（$\\overline{G(F, n)} \\subseteq X \\setminus S'(X \\setminus F, n)$ より）が成り立つ。\n3. 互いに素な閉集合 $A, B \\subseteq X$ に対し $H(A, B) := \\bigcup_{n \\in \\mathbb{N}} \\bigl(G(A, n) \\setminus \\overline{G(B, n)}\\bigr)$ と定義する。各 $G(A, n) \\setminus \\overline{G(B, n)} = G(A, n) \\cap (X \\setminus \\overline{G(B, n)})$ は開集合ゆえ $H(A, B) \\in \\tau$ である。\n4. $A \\subseteq H(A, B)$ を示す（$A = \\emptyset$ なら自明）。任意の $x \\in A$ をとると $A \\cap B = \\emptyset$ より $x \\notin B = \\bigcap_{n \\in \\mathbb{N}} \\overline{G(B, n)}$ ゆえ、ある $n \\in \\mathbb{N}$ で $x \\notin \\overline{G(B, n)}$。また $x \\in A \\subseteq G(A, n)$ より $x \\in G(A, n) \\setminus \\overline{G(B, n)} \\subseteq H(A, B)$。\n5. $H(A, B) \\cap H(B, A) = \\emptyset$ を示す。背理法により $y \\in H(A, B) \\cap H(B, A)$ と仮定すると、ある $n, m \\in \\mathbb{N}$ で $y \\in G(A, n) \\setminus \\overline{G(B, n)}$ かつ $y \\in G(B, m) \\setminus \\overline{G(A, m)}$。$n \\le m$ のとき $G$ の減少性より $G(B, m) \\subseteq G(B, n) \\subseteq \\overline{G(B, n)}$ となり $y \\notin \\overline{G(B, n)}$ に矛盾し、$m < n$ のとき $G(A, n) \\subseteq G(A, m) \\subseteq \\overline{G(A, m)}$ となり $y \\notin \\overline{G(A, m)}$ に矛盾する。よって $H(A, B) \\cap H(B, A) = \\emptyset$。\n6. ステップ 4 を $(B, A)$ に適用すると $B \\subseteq H(B, A) \\in \\tau$ であり、$H(A, B) \\subseteq X \\setminus H(B, A)$ の右辺が閉集合ゆえ $\\overline{H(A, B)} \\subseteq X \\setminus H(B, A) \\subseteq X \\setminus B$ を得る（特に $H(A, B), H(B, A)$ が $A, B$ を分離するため $X$ は正規であり、ステップ 1 と合わせて完全正規である）。\n7. **単調性**：$A \\subseteq A'$ かつ $B' \\subseteq B$ のとき、$G$ の包含単調性より各 $n \\in \\mathbb{N}$ で $G(A, n) \\subseteq G(A', n)$ および $G(B', n) \\subseteq G(B, n)$、したがって $\\overline{G(B', n)} \\subseteq \\overline{G(B, n)}$ となる。よって各 $n$ で $G(A, n) \\setminus \\overline{G(B, n)} \\subseteq G(A', n) \\setminus \\overline{G(B', n)}$ が成り立ち、$H(A, B) \\subseteq H(A', B')$ を得る。",
      "unverified_premises": [],
      "overlap": null,
      "formalization": {
        "mathlib_concepts": [
          "Proj.IsM3",
          "NormalSpace",
          "PerfectlyNormalSpace",
          "isOpen_iUnion",
          "isClosed_closure",
          "closure_minimal",
          "closure_mono"
        ],
        "difficulty": "M",
        "split": "C-R01-07（閉層化 G）を先に行えば本補題は簡潔に証明可能。"
      }
    },
    {
      "provisional_id": "C-R01-14",
      "source": "R01-P3/D-L6",
      "statement": "$(X, \\tau)$ を第一可算な $M_3$ 空間（すなわち各点 $x \\in X$ が可算な開近傍基を持つ $M_3$ 空間）とする。このとき、各点 $x \\in X$ に減少開近傍基 $\\{W_n(x)\\}_{n \\in \\mathbb{N}}$（$W_{n+1}(x) \\subseteq W_n(x)$）を対応させることができ、任意の $x \\in X$ と任意の開集合 $U \\in \\tau$（$x \\in U$）に対してある $k \\in \\mathbb{N}$ が存在し、$\\forall y \\in X,\\ W_k(y) \\cap W_k(x) \\neq \\emptyset \\implies y \\in U$ が成り立つ。",
      "hypotheses": [
        "$(X, \\tau)$ は第一可算な $M_3$ 空間である。"
      ],
      "depends_on": [],
      "proof": "1. $X = \\emptyset$ なら主張は空に成立する。以下 $X \\neq \\emptyset$ とする。\n2. 第一可算性より、各 $x \\in X$ は可算な開近傍基 $\\{B(x, j) : j \\in \\mathbb{N}\\}$ を持つ。$B'(x, n) := \\bigcap_{j=0}^{n} B(x, j)$ とおくと、各 $B'(x, n)$ は $x$ を含む開集合で $B'(x, n+1) \\subseteq B'(x, n)$ かつ $\\{B'(x, n) : n \\in \\mathbb{N}\\}$ は $x$ の開近傍基である。\n3. $M_3$ 空間の層化写像 $S$ から $S'(U, n) := \\bigcup_{k=0}^{n} S(U, k)$、さらに閉集合 $F$ に対し $G(F, n) := X \\setminus \\overline{S'(X \\setminus F, n)}$ を構成する。各 $G(F, n)$ は $F$ を含む減少開集合列であり、$F = \\bigcap_{m \\in \\mathbb{N}} \\overline{G(F, m)}$ および閉集合 $F_1 \\subseteq F_2 \\implies G(F_1, n) \\subseteq G(F_2, n)$ を満たす。\n4. $T_1$ 性より各 $\\{x\\}$ は閉集合であるから、各 $x \\in X$ と $n \\in \\mathbb{N}$ に対し $W_n(x) := B'(x, n) \\cap G(\\{x\\}, n)$ とおく。$W_n(x)$ は $x$ の開近傍であり、$B'$ と $G$ の減少性より $W_{n+1}(x) \\subseteq W_n(x)$、さらに $W_n(x) \\subseteq B'(x, n)$ より $\\{W_n(x) : n \\in \\mathbb{N}\\}$ は $x$ の開近傍基である。\n5. 背理法により、ある $x \\in U \\in \\tau$ についてすべての $k \\in \\mathbb{N}$ に対し $y_k \\in X \\setminus U$ と $z_k \\in W_k(y_k) \\cap W_k(x)$ が存在すると仮定する。\n6. 閉集合 $F := X \\setminus U$ とおく。各 $k \\in \\mathbb{N}$ で $y_k \\in F$ すなわち $\\{y_k\\} \\subseteq F$ ゆえ、$G$ の単調性より $z_k \\in W_k(y_k) \\subseteq G(\\{y_k\\}, k) \\subseteq G(F, k)$ である。\n7. 任意の $m \\in \\mathbb{N}$ を固定し、任意の開近傍 $O \\ni x$ をとる。$\\{B'(x, j)\\}$ が $x$ の開近傍基ゆえある $m_1 \\in \\mathbb{N}$ で $B'(x, m_1) \\subseteq O$。$k := \\max(m, m_1)$ とおくと、$k \\ge m_1$ より $z_k \\in W_k(x) \\subseteq B'(x, k) \\subseteq B'(x, m_1) \\subseteq O$ であり、同時に $k \\ge m$ より $z_k \\in G(F, k) \\subseteq G(F, m)$ である。\n8. よって $O \\cap G(F, m) \\neq \\emptyset$ がすべての開近傍 $O \\ni x$ で成り立ち、$x \\in \\overline{G(F, m)}$ となる。\n9. これがすべての $m \\in \\mathbb{N}$ で成り立つため、$x \\in \\bigcap_{m \\in \\mathbb{N}} \\overline{G(F, m)} = F = X \\setminus U$ となり $x \\in U$ に矛盾する。",
      "unverified_premises": [],
      "overlap": null,
      "formalization": {
        "mathlib_concepts": [
          "Proj.IsM3",
          "FirstCountableTopology",
          "T1Space",
          "isClosed_singleton",
          "Set.Finite.isOpen_sInter"
        ],
        "difficulty": "M",
        "split": "FirstCountableTopology から可算減少近傍基を取り出す部分と C-R01-07（G）の接続に分けて形式化可能。"
      }
    },
    {
      "provisional_id": "C-R01-15",
      "source": "R01-P3/D-L7",
      "statement": "集合 $B := \\mathbb{R}^2$ 上に、各 $(u, v)$（$v \\neq 0$）については単元集合 $\\{(u, v)\\}$ を基本近傍とし、各 $(x, 0)$（$x \\in \\mathbb{R}$）については $r > 0$ にわたり $T(x, r) := \\{(x, 0)\\} \\cup \\{(u, v) \\in \\mathbb{R}^2 : |u - x| < r,\\ |v| < r|u - x|\\}$ を基本近傍として生成される位相 $\\tau_B$ を入れる（蝶ネクタイ空間）。このとき $(B, \\tau_B)$ は以下をすべて満たす：(a) $\\tau_B$ は有効な位相であり、第一可算かつ $T_1$ 空間である；(b) $(B, \\tau_B)$ は $M_3$ 空間である；(c) $(B, \\tau_B)$ は $M_1$ 空間である；(d) $(B, \\tau_B)$ は $\\sigma$-局所有限開基を持たない（したがって Nagata–Smirnov の距離化定理の下で距離化可能でない）。",
      "hypotheses": [
        "$\\mathbb{R}$ は実数全体（通常の Euclid 距離と完備性・Baire の範疇定理を備える）であり、$B = \\mathbb{R}^2$ 上に上記基本近傍系が与えられている。"
      ],
      "depends_on": [],
      "proof": "1. **(a) の証明**：与えられた族 $\\mathcal{B}_0 := \\{\\{(u, v)\\} : u, v \\in \\mathbb{R},\\ v \\neq 0\\} \\cup \\{T(x, r) : x \\in \\mathbb{R},\\ r > 0\\}$ が $\\mathbb{R}^2$ を覆うことは明らか。任意の $U_1, U_2 \\in \\mathcal{B}_0$ と $p \\in U_1 \\cap U_2$ に対し、$p = (u, v)$（$v \\neq 0$）なら $\\{p\\} \\in \\mathcal{B}_0$ が $p \\in \\{p\\} \\subseteq U_1 \\cap U_2$ を満たす。$p = (z, 0)$ のときは $U_1 = T(x_1, r_1), U_2 = T(x_2, r_2)$ の形であるから、任意の $(z, 0) \\in T(x, r)$ に対しある $\\delta > 0$ で $T(z, \\delta) \\subseteq T(x, r)$ を示せば十分である（$\\delta = \\min(\\delta_1, \\delta_2)$ ととれる）。$z = x$ なら $\\delta = r$。$z \\neq x$ なら $d := |z - x| \\in (0, r)$ とおき $\\delta := \\frac{1}{2}\\min(r - d, d, \\sqrt{rd}) > 0$ とおく。任意の $(u, v) \\in T(z, \\delta)$ について $(u, v) = (z, 0)$ なら $T(x, r)$ に属する。そうでないとき $|u - z| < \\delta$ より $|u - x| \\le |u - z| + d < \\frac{r - d}{2} + d = \\frac{r + d}{2} < r$ かつ $|u - x| \\ge d - |u - z| > \\frac{d}{2} > 0$。さらに $v = 0$ なら $|v| = 0 < r|u - x|$、$v \\neq 0$ なら $|v| < \\delta |u - z| < \\delta^2 \\le \\frac{rd}{4} < \\frac{rd}{2} < r|u - x|$ ゆえ $(u, v) \\in T(x, r)$。よって $\\mathcal{B}_0$ は位相 $\\tau_B$ の開基をなす。また $(x, 0)$ は可算近傍基 $\\{T(x, 1/n)\\}_{n \\ge 1}$、$(u, v)$（$v \\neq 0$）は単元集合基を持つため第一可算。さらに相異なる2点 $p \\neq q$ で $p = (u, v)$（$v \\neq 0$）なら $\\{p\\} \\not\\ni q$、$p = (x, 0), q = (u, v)$ なら $u = x$ のとき $T(x, 1) \\not\\ni q$、$u \\neq x$ のとき $T(x, |u - x|/2) \\not\\ni q$ ゆえ $T_1$ 空間である。\n2. **(b) $M_3$ 性の証明**：任意の $U \\in \\tau_B$ に対し $U_0 := \\{x \\in \\mathbb{R} : (x, 0) \\in U\\}$ とおき、各 $n \\in \\mathbb{N}$ に対し、$U_0 = \\mathbb{R}$ なら $W_n(U) := U$、$U_0 \\neq \\mathbb{R}$ なら $W_n(U) := \\{p \\in U : \\forall z \\in \\mathbb{R} \\setminus U_0,\\ d_{\\mathrm{Eucl}}(p, (z, 0)) > \\frac{1}{n+1}\\}$ とおき、$S(U, n) := \\operatorname{int}_{\\tau_B}(W_n(U))$ と定義する。定義より $S(U, n) \\in \\tau_B$ かつ $U \\subseteq V \\implies W_n(U) \\subseteq W_n(V) \\implies S(U, n) \\subseteq S(V, n)$。\n3. $\\overline{S(U, n)} \\subseteq U$：もし $p \\notin U$ で $p = (u, v)$（$v \\neq 0$）なら $\\{p\\}$ が開集合で $U$ と交わらず $p \\notin \\overline{S(U, n)}$。$p = (z, 0) \\notin U$ なら $z \\in \\mathbb{R} \\setminus U_0$ であり、任意の $q = (u, v) \\in T(z, \\frac{1}{2(n+1)})$ に対し $|u - z| < \\frac{1}{2(n+1)}$ かつ $|v| < \\frac{1}{4(n+1)^2} \\le \\frac{1}{2(n+1)}$ ゆえ $d_{\\mathrm{Eucl}}(q, (z, 0)) < \\frac{\\sqrt{2}}{2(n+1)} < \\frac{1}{n+1}$。よって $T(z, \\frac{1}{2(n+1)}) \\cap W_n(U) = \\emptyset$ となり $p \\notin \\overline{W_n(U)} \\supseteq \\overline{S(U, n)}$。\n4. $\\bigcup_{n \\in \\mathbb{N}} S(U, n) = U$：$U_0 = \\mathbb{R}$ なら $S(U, 0) = U$。$U_0 \\neq \\mathbb{R}$ で $p = (u, v) \\in U$（$v \\neq 0$）ならすべての $z \\in \\mathbb{R} \\setminus U_0$ に対し $d_{\\mathrm{Eucl}}(p, (z, 0)) \\ge |v| > 0$ ゆえ $\\frac{1}{n+1} < |v|$ なる $n$ で $p \\in W_n(U)$ かつ $\\{p\\} \\in \\tau_B$ より $p \\in S(U, n)$。$p = (x, 0) \\in U$ ならある $r > 0$ で $T(x, r) \\subseteq U$ となり、すべての $z \\in \\mathbb{R} \\setminus U_0$ で $|z - x| \\ge r$。$\\frac{1}{n+1} < \\frac{r}{2}$ なる $n$ をとると、任意の $q = (u, v) \\in T(x, r/2)$ と $z \\in \\mathbb{R} \\setminus U_0$ に対し $d_{\\mathrm{Eucl}}(q, (z, 0)) \\ge |u - z| \\ge |z - x| - |u - x| > \\frac{r}{2} > \\frac{1}{n+1}$ ゆえ $T(x, r/2) \\subseteq W_n(U)$、よって $(x, 0) \\in S(U, n)$。\n5. **(c) $M_1$ 性の証明**：(b) の $M_3$ 性より $T_1$ かつ正則（$F$ が閉、$p \\notin F$ に対し $p \\in S(B \\setminus F, n)$ をとれば $S(B \\setminus F, n)$ と $B \\setminus \\overline{S(B \\setminus F, n)}$ が分離開集合を与えるため $T_3$）である。第1群（$n \\ge 1$）：$\\mathcal{B}_n^{(1)} := \\{\\{(u, v)\\} : u, v \\in \\mathbb{R},\\ |v| \\ge \\frac{1}{n}\\}$。任意部分族 $\\mathcal{A}' \\subseteq \\mathcal{B}_n^{(1)}$ に対し $p \\in \\overline{\\bigcup \\mathcal{A}'}$ が $v \\neq 0$ なら $\\{p\\}$ が開ゆえ $p \\in \\bigcup \\mathcal{A}'$、$p = (z, 0)$ なら $T(z, \\frac{1}{n+1})$ 内の $v \\neq 0$ の元は $|v| < \\frac{1}{(n+1)^2} < \\frac{1}{n}$ ゆえ $\\bigcup \\mathcal{A}'$ と交わらず不可。よって $\\mathcal{B}_n^{(1)}$ は閉包保存である。\n6. 第2群（有理開区間 $I = (p, q)$（$p, q \\in \\mathbb{Q}, p < q$）および $k \\in \\mathbb{N}_{\\ge 1}$ の可算対で添字付け）：各 $x \\in I$ に対し $B(x, I, k) := (I \\times \\{0\\}) \\cup \\{(u, v) \\in \\mathbb{R}^2 : u \\in I,\\ 0 < |v| < \\frac{1}{k}\\min(|u - x|, u - p, q - u)\\}$ とおき、$\\mathcal{B}_{I, k} := \\{B(x, I, k) : x \\in I\\}$ とおく。開性：$v \\neq 0$ の点は孤立。$(x, 0)$ では $\\delta := \\min(\\frac{x - p}{2}, \\frac{q - x}{2}, \\frac{1}{k}) > 0$ とおけば $T(x, \\delta) \\subseteq B(x, I, k)$。$y \\in I \\setminus \\{x\\}$ では $m := \\min(y - p, q - y, |y - x|) > 0$ に対し $\\delta' := \\min(\\frac{m}{2}, \\sqrt{\\frac{m}{2k}}) > 0$ とおけば $T(y, \\delta') \\subseteq B(x, I, k)$ ゆえ $B(x, I, k) \\in \\tau_B$。閉包保存性：空でない部分族 $\\mathcal{A}' \\subseteq \\mathcal{B}_{I, k}$ に対し $w \\in \\overline{\\bigcup \\mathcal{A}'}$ が $v \\neq 0$ なら孤立性より $w \\in \\bigcup \\mathcal{A}'$。$w = (z, 0)$ なら $z \\notin [p, q]$ では $T(z, \\min(|z-p|, |z-q|))$ が $(p, q) \\times \\mathbb{R}$ と交わらないため $z \\in [p, q]$ であり、$\\mathcal{A}' \\neq \\emptyset$ の任意の元 $A = B(x, I, k) \\in \\mathcal{A}'$ は $I \\times \\{0\\} \\subseteq A$ ゆえ $(z, 0) \\in \\overline{A}$。よって $\\mathcal{B}_{I, k}$ は閉包保存。開基性：$v \\neq 0$ の点は $n \\ge 1/|v|$ で $\\mathcal{B}_n^{(1)}$ に含まれ、$(x, 0) \\in U \\in \\tau_B$ では $T(x, 1/k) \\subseteq U$ なる $k \\ge 1$ と $p < x < q$ かつ $q - p < 1/k$ なる $p, q \\in \\mathbb{Q}$ をとれば $(x, 0) \\in B(x, (p, q), k) \\subseteq T(x, 1/k) \\subseteq U$。よって $(B, \\tau_B)$ は $M_1$ 空間である。\n7. **(d) $\\sigma$-局所有限開基の非存在**：背理法により $\\mathcal{B} = \\bigcup_{n \\in \\mathbb{N}} \\mathcal{B}_n$ を $\\tau_B$ の開基（各 $\\mathcal{B}_n$ は局所有限）とする。各 $x \\in \\mathbb{R}$ に対し $(x, 0) \\in T(x, 1) \\in \\tau_B$ より $n(x) \\in \\mathbb{N}, V_x \\in \\mathcal{B}_{n(x)}$ で $(x, 0) \\in V_x \\subseteq T(x, 1)$ となるものをとり、さらに $m(x), k(x) \\in \\mathbb{N}_{\\ge 1}$ を $T(x, 1/m(x)) \\subseteq V_x$ かつ $\\mathcal{F}_x := \\{V \\in \\mathcal{B}_{n(x)} : T(x, 1/k(x)) \\cap V \\neq \\emptyset\\}$ が有限になるようとる。$\\mathbb{R} = \\bigcup_{(n, m, k)} E_{n, m, k}$（$E_{n, m, k} = \\{x : n(x)=n, m(x)=m, k(x)=k\\}$）であり添字集合は可算ゆえ、$\\mathbb{R}$ における Baire の範疇定理よりある $(n, m, k)$ で $\\overline{E_{n, m, k}}^{\\mathbb{R}}$ が空でない開区間 $(a, b)$ を含む。$z \\in E_{n, m, k} \\cap (a, b)$ を固定し $\\epsilon := \\min(\\frac{1}{k}, \\frac{1}{2m}) > 0$ とおくと $E_{n, m, k} \\cap (z - \\epsilon, z + \\epsilon)$ は無限集合であり、すべての $x \\in E_{n, m, k} \\cap (z - \\epsilon, z + \\epsilon)$ で $|x - z| < \\frac{1}{k}$ ゆえ $(x, 0) \\in T(z, 1/k) \\cap V_x$ すなわち $V_x \\in \\mathcal{F}_z$。$\\mathcal{F}_z$ の有限性と鳩ノ巣原理より相異なる $x_1 \\neq x_2$ で $V_{x_1} = V_{x_2}$ を得る。このとき $0 < |x_1 - x_2| < 2\\epsilon \\le \\frac{1}{m}$ ゆえ点 $p := (x_1, \\frac{1}{2m}|x_1 - x_2|)$ は $p \\in T(x_2, 1/m) \\subseteq V_{x_2} = V_{x_1} \\subseteq T(x_1, 1)$ となるが、$T(x_1, 1)$ 内の $u = x_1$ なる元は $v = 0$ に限られ矛盾する。",
      "unverified_premises": [
        "Nagata–Smirnov の距離化定理（(d) の括弧内「距離化可能でない」の帰結のみ）",
        "Baire の範疇定理（ℝ における第2類性）"
      ],
      "overlap": null,
      "formalization": {
        "mathlib_concepts": [
          "TopologicalSpace",
          "TopologicalSpace.IsTopologicalBasis",
          "FirstCountableTopology",
          "T1Space",
          "Proj.IsM3",
          "Proj.IsM1",
          "LocallyFinite"
        ],
        "difficulty": "L",
        "split": "(a) 位相の構成・第一可算性・T1性、(b) M3性、(c) M1性、(d) σ-局所有限開基の非存在（Baire範疇定理を使用）の4補題に分割可能。"
      }
    },
    {
      "provisional_id": "C-R01-16",
      "source": "R01-P4/D-L1",
      "statement": "有限台集合 $X$ 上の位相空間 $(X, \\tau)$ について次が成り立つ：(1) $(X, \\tau)$ が有限 $T_1$ 空間ならば離散空間であり、したがって $M_3$ かつ $M_1$ である。また任意の有限位相空間 $(X, \\tau)$ において、任意の部分集合族 $\\mathcal{A} \\subseteq \\mathcal{P}(X)$ は閉包保存である；(2) 有限位相空間 $(X, \\tau)$ に対し、$T_1$ を課さずに弱層化写像 $S : \\tau \\to \\tau^{\\mathbb{N}}$（各 $U \\in \\tau$ に対し $U = \\bigcup_{n \\in \\mathbb{N}} S(U, n) = \\bigcup_{n \\in \\mathbb{N}} \\overline{S(U, n)}$ かつ $U \\subseteq V \\implies \\forall n \\in \\mathbb{N},\\ S(U, n) \\subseteq S(V, n)$）が存在することと、$\\tau$ のすべての開集合が閉集合（clopen）であることは同値である。特に、有限な $T_0$ 非 $T_1$ 空間は弱層化条件を満たさない。",
      "hypotheses": [
        "$(X, \\tau)$ は有限な台集合 $X$ 上の位相空間である。"
      ],
      "depends_on": [],
      "proof": "1. **(1) の証明**：$X$ が有限 $T_1$ 空間ならば、各 $x \\in X$ に対し $X \\setminus \\{x\\} = \\bigcup_{y \\in X \\setminus \\{x\\}} \\{y\\}$ は閉集合の有限和ゆえ閉集合であり、$\\{x\\}$ は開集合となるため離散空間である（$X = \\emptyset$ でも真空に成立）。よって $S(U, n) = U$ により $M_3$ であり、また正則かつ $\\mathcal{B}_0 = \\{\\{x\\} : x \\in X\\},\\ \\mathcal{B}_{n+1} = \\emptyset$ により $M_1$ である。\n2. 任意の有限位相空間 $(X, \\tau)$ において $\\mathcal{P}(X)$ は有限であり、任意の $\\mathcal{A} \\subseteq \\mathcal{P}(X)$ と部分族 $\\mathcal{A}' \\subseteq \\mathcal{A}$ に対し $\\mathcal{A}'$ は有限族である。閉包は有限和（空和を含む）と可換であるため $\\overline{\\bigcup \\mathcal{A}'} = \\bigcup_{A \\in \\mathcal{A}'} \\overline{A}$ が常に成り立ち、$\\mathcal{A}$ は閉包保存である。\n3. **(2)（$\\Longleftarrow$）**：すべての $U \\in \\tau$ が閉集合ならば、$S(U, n) = U$ とおくと $\\overline{S(U, n)} = \\overline{U} = U$ となり、弱層化条件と単調性を満たす。\n4. **(2)（$\\implies$）**：有限空間 $(X, \\tau)$ が弱層化写像 $S$ を持つとする。各 $x \\in X$ に対し $O_x := \\bigcap \\{V \\in \\tau : x \\in V\\}$ とおくと、$\\tau$ は有限なので $O_x \\in \\tau$ であり、$x$ を含む最小開集合である。$U = O_x$ に層化条件を適用すると $x \\in O_x = \\bigcup_{n \\in \\mathbb{N}} S(O_x, n)$ よりある $n \\in \\mathbb{N}$ で $x \\in S(O_x, n) \\in \\tau$ となる。$O_x$ の最小性から $O_x \\subseteq S(O_x, n)$ が従い、ゆえに $\\overline{O_x} \\subseteq \\overline{S(O_x, n)} \\subseteq O_x$ となって $O_x$ は閉集合である。任意の $U \\in \\tau$ は $U = \\bigcup_{x \\in U} O_x$ と閉集合の有限和で表せるため閉集合となる。\n5. 特に $X$ が $T_0$ かつ上記の意味で弱層化可能ならば、各 $O_x$ は clopen である。もし $x \\neq y$ かつ $y \\in O_x$ なら、$x \\notin O_y$ ならば $O_y$ の閉性から $O_x \\setminus O_y \\in \\tau$ が $x$ を含むより真に小さい開集合となり $O_x$ の最小性に反する。よって $x \\in O_y$ となり最小性より $O_x = O_y$ となるが、これは相異なる2点 $x, y$ が同じ最小開近傍を持ち $T_0$ 性に矛盾する。ゆえにすべての $x \\in X$ で $O_x = \\{x\\}$ となり、$(X, \\tau)$ は離散（特に $T_1$）である。",
      "unverified_premises": [],
      "overlap": null,
      "formalization": {
        "mathlib_concepts": [
          "T0Space",
          "T1Space",
          "DiscreteTopology",
          "Finite.instDiscreteTopology",
          "Set.Finite.closure_sUnion",
          "Set.Finite.isOpen_sInter",
          "IsClopen",
          "Proj.IsClosurePreserving",
          "Proj.IsM3",
          "Proj.IsM1"
        ],
        "difficulty": "S",
        "split": "(1) と (2) に分けて形式化可能。(1) は Finite.instDiscreteTopology と Set.Finite.closure_sUnion で極めて短い。"
      }
    },
    {
      "provisional_id": "C-R01-17",
      "source": "R01-P4/D-L2",
      "statement": "(1) 任意の $M_3$ 空間 $(X, \\tau)$ は正規空間（互いに素な任意の2つの閉集合 $A, B \\subseteq X$ が互いに素な開集合で分離可能）である。(2) Michael 直線 $\\mathbb{R}_M$（台集合 $\\mathbb{R}$、各無理数点 $\\{x\\}$ ($x \\in \\mathbb{R} \\setminus \\mathbb{Q}$) は孤立、各 $q \\in \\mathbb{Q}$ の基本近傍は通常の開区間 $(q-\\delta, q+\\delta)$（$\\delta > 0$））は $M_3$ 空間ではない。(3) Heath の $V$ 空間（台集合 $\\mathbb{R} \\times [0, \\infty)$、$v > 0$ の点 $(u, v)$ は孤立、$(x, 0)$ の基本近傍は $V_\\epsilon(x) = \\{(x, 0)\\} \\cup \\{(x \\pm t, t) : 0 < t < \\epsilon\\}$）および非標準版の蝶ネクタイ空間（台集合 $\\mathbb{R}^2$、$v \\neq 0$ の点 $(u, v)$ は孤立、$(x, 0)$ の基本近傍を $\\{(x, 0)\\} \\cup \\{(u, v) \\in \\mathbb{R}^2 : 0 < |u - x| < \\epsilon,\\ 0 < |v| < \\epsilon |u - x|\\}$ としたもの）はともに正規空間でなく、よって $M_3$ 空間ではない。",
      "hypotheses": [
        "$\\mathbb{R}$ は通常の Euclid 位相と完備性を備える実数直線である。"
      ],
      "depends_on": [],
      "proof": "1. **(1) の証明**：$A, B \\subseteq X$ を互いに素な閉集合とし、$U = X \\setminus B \\in \\tau$、$V = X \\setminus A \\in \\tau$ とおく。層化写像 $S$ を用いて $G := \\bigcup_{n \\in \\mathbb{N}} \\bigl(S(U, n) \\setminus \\bigcup_{k \\le n} \\overline{S(V, k)}\\bigr)$ および $H := \\bigcup_{n \\in \\mathbb{N}} \\bigl(S(V, n) \\setminus \\bigcup_{k \\le n} \\overline{S(U, k)}\\bigr)$ とおく。各 $\\bigcup_{k \\le n} \\overline{S(V, k)}$ は閉集合の有限和ゆえ閉集合であり、$G, H \\in \\tau$ である。任意の $a \\in A \\subseteq U = \\bigcup_n S(U, n)$ に対しある $n$ で $a \\in S(U, n)$ であり、すべての $k$ で $\\overline{S(V, k)} \\subseteq V = X \\setminus A$ より $a \\notin \\overline{S(V, k)}$ なので $a \\in G$。同様に $B \\subseteq H$。もし $z \\in G \\cap H$ が存在すれば、ある $n, m$ で $z \\in S(U, n) \\setminus \\bigcup_{k \\le n} \\overline{S(V, k)}$ かつ $z \\in S(V, m) \\setminus \\bigcup_{k \\le m} \\overline{S(U, k)}$ となるが、$n \\le m$ なら $z \\in S(U, n) \\subseteq \\overline{S(U, n)}$ に反し、$m \\le n$ なら $z \\in S(V, m) \\subseteq \\overline{S(V, m)}$ に反するため $G \\cap H = \\emptyset$ である。\n2. **(2) の証明**：$\\mathbb{R}_M$ に層化写像 $S$ が存在すると仮定する。$U = \\mathbb{R} \\setminus \\mathbb{Q}$ は孤立点の和ゆえ $\\mathbb{R}_M$ で開集合であり、各 $n \\in \\mathbb{N}$ に対し $\\overline{S(U, n)}^{\\mathbb{R}_M} \\subseteq U = \\mathbb{R} \\setminus \\mathbb{Q}$ でなければならない。もし $S(U, n)$ の通常位相での閉包 $\\overline{S(U, n)}^{\\mathbb{R}}$ が空でない開区間 $(a, b)$ を含むとすれば、有理数 $q \\in (a, b) \\cap \\mathbb{Q}$ をとると、$q$ の任意の $\\mathbb{R}_M$-開近傍は $(q - \\delta, q + \\delta)$ を含み $(q - \\delta, q + \\delta) \\cap (a, b)$ は空でない通常開区間なので $S(U, n)$ と交わる。ゆえに $q \\in \\overline{S(U, n)}^{\\mathbb{R}_M} \\subseteq \\mathbb{R} \\setminus \\mathbb{Q}$ となり矛盾。したがって各 $S(U, n)$ は $(\\mathbb{R}, \\tau_{\\mathrm{Eucl}})$ で疎（nowhere dense）である。すると $\\mathbb{R} = \\bigcup_{q \\in \\mathbb{Q}} \\{q\\} \\cup \\bigcup_{n \\in \\mathbb{N}} S(U, n)$ となり、$\\mathbb{R}$ が疎集合の可算和で表され Baire の範疇定理に反する。\n3. **(3) の証明**：Heath の $V$ 空間において $A = \\mathbb{Q} \\times \\{0\\}$ と $B = (\\mathbb{R} \\setminus \\mathbb{Q}) \\times \\{0\\}$ は互いに素な閉集合である（各 $(x, 0)$ の近傍 $V_\\epsilon(x)$ は $\\mathbb{R} \\times \\{0\\}$ と $\\{(x, 0)\\}$ のみで交わるため $\\mathbb{R} \\times \\{0\\}$ は閉離散）。もし互いに素な開集合 $G \\supseteq A, H \\supseteq B$ が存在すれば、$Q_n := \\{q \\in \\mathbb{Q} : V_{1/n}(q) \\subseteq G\\}$（$n \\ge 1$）および $B_m := \\{x \\in \\mathbb{R} \\setminus \\mathbb{Q} : V_{1/m}(x) \\subseteq H\\}$（$m \\ge 1$）とおくことで $\\mathbb{R} = \\bigcup_{n \\ge 1} Q_n \\cup \\bigcup_{m \\ge 1} B_m$ と書ける。$\\mathbb{R}$ は完備距離空間ゆえ Baire の範疇定理（第2類性）により、ある $n \\ge 1$ について $\\overline{Q_n}^{\\mathbb{R}}$ が空でない開区間 $(a, b)$ を含むか、あるいはある $m \\ge 1$ について $\\overline{B_m}^{\\mathbb{R}}$ が空でない開区間 $(a, b)$ を含む。前者の場合、$x \\in (a, b) \\setminus \\mathbb{Q}$ をとり $V_{1/m}(x) \\subseteq H$ となる $m \\ge 1$ を選んで、$q \\in Q_n \\cap (a, b)$ を $0 < |q - x| < \\min(1/n, 1/m)$ となるよう選べば点 $((q+x)/2, |q-x|/2) \\in V_{1/n}(q) \\cap V_{1/m}(x) \\subseteq G \\cap H$ を得て矛盾。後者の場合も対称的に $q \\in (a, b) \\cap \\mathbb{Q}$（$V_{1/n}(q) \\subseteq G$）をとり $x \\in B_m \\cap (a, b)$ を $0 < |q - x| < \\min(1/n, 1/m)$ となるよう選べば同じ点 $((q+x)/2, |q-x|/2) \\in G \\cap H$ を得て矛盾する。非標準版の蝶ネクタイ空間（$0 < |v| < \\epsilon |u - x|$）でも、同様に $\\mathbb{R} \\times \\{0\\}$ が閉離散となり、$u = (q+x)/2$ および $0 < v < \\min(1/n, 1/m) \\cdot |q-x|/2$ をとることで $G \\cap H \\neq \\emptyset$ の矛盾を得る。したがって両空間とも正規でなく、(1) より $M_3$ 空間ではない。",
      "unverified_premises": [
        "Baire の範疇定理（ℝ 上の完備距離空間としての第2類性）"
      ],
      "overlap": null,
      "formalization": {
        "mathlib_concepts": [
          "Proj.IsM3",
          "NormalSpace",
          "isClosed_closure",
          "Set.Finite.closure_biUnion"
        ],
        "difficulty": "L",
        "split": "(1) M3⇒正規（独立に S で形式化可能）、(2) Michael 直線の非 M3 性、(3) Heath の V 空間等の非正規性に分割可能。"
      }
    },
    {
      "provisional_id": "C-R01-18",
      "source": "R01-P4/D-L3",
      "statement": "台集合 $X = \\{\\infty\\} \\cup \\{x_i : i \\in \\mathbb{N}\\} \\cup \\{p_{i, j} : i, j \\in \\mathbb{N}\\}$（相異なる元の直和）に次の位相 $\\tau$ を入れた Arens 空間 $S_2$ を考える：(a) 各 $p_{i, j}$ は孤立点；(b) $x_i \\in U \\in \\tau \\iff \\{j \\in \\mathbb{N} : p_{i, j} \\notin U\\}$ が有限；(c) $\\infty \\in U \\in \\tau \\iff \\{i \\in \\mathbb{N} : x_i \\notin U \\lor \\{j \\in \\mathbb{N} : p_{i, j} \\notin U\\} \\text{ が無限}\\}$ が有限。このとき $(X, \\tau)$ は (1) $T_1$ 空間かつ $\\infty$ で非第一可算、(2) $M_3$ 空間、かつ (3) $M_1$ 空間である。",
      "hypotheses": [
        "$X = \\{\\infty\\} \\cup \\{x_i : i \\in \\mathbb{N}\\} \\cup \\{p_{i, j} : i, j \\in \\mathbb{N}\\}$ は相異なる元の非交和であり、$\\tau$ は上記条件で定義された集合族である。"
      ],
      "depends_on": [],
      "proof": "1. **(1) の証明**：$\\tau$ の任意和・有限交閉性は有限集合の和・部分集合の性質から従い有効な位相をなす。単元集合の補集合 $\\{p_{i, j}\\}^c, \\{x_i\\}^c, \\{\\infty\\}^c$ はいずれも開集合条件を満たすため $T_1$ 空間である。$\\infty$ での非第一可算性：$\\{W_n\\}_{n \\in \\mathbb{N}}$ を $\\infty$ の開近傍列とすると、各 $n$ で十分大の $i_n$ を $i_0 < i_1 < \\dots$ かつ $x_{i_n} \\in W_n$、さらに $\\{j : p_{i_n, j} \\notin W_n\\}$ が有限となるように選べる。各 $n$ で $p_{i_n, j_n} \\in W_n$ を選び $U = X \\setminus \\{p_{i_n, j_n} : n \\in \\mathbb{N}\\}$ とおくと、各 $i$ について $U$ が除く $p_{i, j}$ は高々 $1$ 個なので $\\infty \\in U \\in \\tau$ かつ任意の $n$ で $W_n \\not\\subseteq U$ となる。\n2. **(2) $M_3$ 性の証明**：各 $U \\in \\tau$ と $n \\in \\mathbb{N}$ に対し $S(U, n)$ を次で定める：$p_{i, j} \\in S(U, n) \\iff p_{i, j} \\in U \\land (j < n \\lor x_i \\in U) \\land (i < n \\lor \\infty \\in U)$；$x_i \\in S(U, n) \\iff x_i \\in U \\land (i < n \\lor \\infty \\in U)$；$\\infty \\in S(U, n) \\iff \\infty \\in U \\land (\\forall i \\ge n,\\ x_i \\in U)$。$S(U, n) \\subseteq U$ かつ $U \\subseteq V \\implies S(U, n) \\subseteq S(V, n)$ は定義の単調性から直ちに従う。\n3. **開性**：$x_i \\in S(U, n)$ なら $x_i \\in U$ かつ $(i < n \\lor \\infty \\in U)$ より $U$ に属するすべての $p_{i, j}$ が $S(U, n)$ に属するため $\\{j : p_{i, j} \\notin S(U, n)\\} = \\{j : p_{i, j} \\notin U\\}$ は有限。$\\infty \\in S(U, n)$ なら $\\infty \\in U$ かつ $\\forall i \\ge n,\\ x_i \\in U$ より $\\forall i \\ge n,\\ x_i \\in S(U, n)$、かつ各 $i \\ge n$ で $\\{j : p_{i, j} \\notin S(U, n)\\} = \\{j : p_{i, j} \\notin U\\}$（$U \\in \\tau$ より高々有限個の $i$ を除き有限）であるため $S(U, n) \\in \\tau$。\n4. **被覆と閉包包含**：$p_{i, j} \\in U \\implies p_{i, j} \\in S(U, \\max(i, j)+1)$、$x_i \\in U \\implies x_i \\in S(U, i+1)$、$\\infty \\in U$ なら定義よりある $n$ で $\\forall i \\ge n,\\ x_i \\in U$ ゆえ $\\infty \\in S(U, n)$、よって $U = \\bigcup_n S(U, n)$。閉包について、$p_{i, j} \\notin U$ なら孤立点なので $p_{i, j} \\notin \\overline{S(U, n)}$；$x_i \\notin U$ なら $p_{i, j} \\in S(U, n) \\implies j < n$ より開近傍 $\\{x_i\\} \\cup \\{p_{i, j} : j \\ge n\\}$ が $S(U, n)$ と交わらず $x_i \\notin \\overline{S(U, n)}$；$\\infty \\notin U$ なら $x_i \\in S(U, n)$ も $p_{i, j} \\in S(U, n)$ も $i < n$ を強制するため開近傍 $\\{\\infty\\} \\cup \\{x_i : i \\ge n\\} \\cup \\{p_{i, j} : i \\ge n, j \\in \\mathbb{N}\\}$ が $S(U, n)$ と交わらず $\\infty \\notin \\overline{S(U, n)}$。よって $\\overline{S(U, n)} \\subseteq U$ であり $S_2$ は $M_3$ 空間である。\n5. **(3) $M_1$ 性の証明**：各 $\\infty \\in U \\in \\tau$ に対し $G(U) = U \\setminus \\{p_{i, j} : x_i \\notin U, j \\in \\mathbb{N}\\}$ とおくと、$G(U)$ は $\\infty$ を含む clopen 集合であり、族 $\\mathcal{B}_0 = \\{G(U) : \\infty \\in U \\in \\tau\\}$ は $\\infty$ の開近傍基をなす。任意部分族 $\\mathcal{A} \\subseteq \\mathcal{B}_0$（$\\mathcal{A} \\neq \\emptyset$）に対し $\\infty \\in \\bigcup \\mathcal{A}$、各 $p_{i, j}$ は孤立点、さらに $x_{i_0} \\in \\overline{\\bigcup \\mathcal{A}}$ ならある $A \\in \\mathcal{A}$ と $j$ で $p_{i_0, j} \\in A$ または $x_{i_0} \\in A$ となるが $G(U)$ の定義より $p_{i_0, j} \\in A \\implies x_{i_0} \\in A = \\overline{A}$。よって $\\mathcal{B}_0$ は閉包保存である。\n6. さらに各 $j \\in \\mathbb{N}$ で $\\mathcal{C}_j = \\{\\{p_{i, j}\\} : i \\in \\mathbb{N}\\}$ をとると、任意の $I \\subseteq \\mathbb{N}$ に対し $V = \\{\\infty\\} \\cup \\{x_i : i \\in \\mathbb{N}\\} \\cup \\{p_{i, k} : i \\in \\mathbb{N}, k \\ge j+1\\}$ は $\\infty$ と全 $x_i$ の開近傍で $\\bigcup_{i \\in I} \\{p_{i, j}\\}$ と交わらず、各点も孤立点ゆえ分離されるため $\\mathcal{C}_j$ は閉離散族（特に閉包保存）である。また各 $i \\in \\mathbb{N}$ で $\\mathcal{D}_i = \\{\\{x_i\\} \\cup \\{p_{i, k} : k \\ge m\\} : m \\in \\mathbb{N}\\}$ は単調減少列かつ各元が clopen（$\\infty$ は1本の列 $\\{p_{i, k}\\}_k$ のみでは集積しない）であるため任意部分族の和は最小添字の元と一致し閉包保存である。これら可算個の族 $\\{\\mathcal{B}_0\\} \\cup \\{\\mathcal{C}_j : j \\in \\mathbb{N}\\} \\cup \\{\\mathcal{D}_i : i \\in \\mathbb{N}\\}$ の和は $\\sigma$-閉包保存開基を与え、各元が clopen ゆえ任意の閉集合 $F$ と点 $x \\notin F$ をこの開基元 $B$（$x \\in B \\subseteq X \\setminus F$）と $X \\setminus B$ で分離でき $T_3$ でもあるため、$S_2$ は $M_1$ 空間である。",
      "unverified_premises": [],
      "overlap": null,
      "formalization": {
        "mathlib_concepts": [
          "TopologicalSpace",
          "T1Space",
          "RegularSpace",
          "IsClopen",
          "Proj.IsM3",
          "Proj.IsM1",
          "Proj.IsSigmaClosurePreserving",
          "Proj.IsOpenBase"
        ],
        "difficulty": "M",
        "split": "可算集合上の位相として構成できるため、蝶ネクタイ空間や W_I より Lean で扱いやすい。"
      }
    },
    {
      "provisional_id": "C-R01-19",
      "source": "R01-P4/D-L4",
      "statement": "任意の無限集合 $I$ に対し、$W_I = \\{0\\} \\cup (I \\times (0, 1])$ に次の位相 $\\tau$ を入れる：$U \\subseteq W_I$ が開集合 $\\iff$ すべての $\\alpha \\in I$ に対し $U_\\alpha = \\{t \\in (0, 1] : (\\alpha, t) \\in U\\}$ が $(0, 1]$ の通常開集合であり、かつ $0 \\in U$ ならば各 $\\alpha \\in I$ に対しある $r_\\alpha \\in (0, 1]$ が存在して $(0, r_\\alpha) \\subseteq U_\\alpha$ を満たす（CW ハリネズミ）。このとき $(W_I, \\tau)$ は (1) $T_1$・連結・非第一可算（$I$ が非可算なら非可分かつ非距離化可能）、(2) $M_3$ 空間、かつ (3) $M_1$ 空間である。",
      "hypotheses": [
        "$I$ は任意の無限集合であり、$(0, 1] \\subseteq \\mathbb{R}$ は通常の Euclid 相対位相を備える。"
      ],
      "depends_on": [],
      "proof": "1. **(1) の証明**：$\\tau$ が位相公理を満たすことおよび $T_1$ 性は開集合条件と $\\mathbb{R}$ の $T_1$ 性から直ちに従う。各トゲ $\\{0\\} \\cup (\\{\\alpha\\} \\times (0, 1])$ は $[0, 1]$ と同相で連結ゆえ $0$ を共有する連結集合の和として $W_I$ は連結である。$0$ での非第一可算性：$\\{V_n\\}_{n \\in \\mathbb{N}}$ を $0$ の開近傍列とするとき、$I$ の無限性より相異なる $\\alpha_n \\in I$（$n \\in \\mathbb{N}$）をとり、各 $n$ で $t_n \\in V_{n, \\alpha_n} \\cap (0, 1]$ を選ぶ。すると $U = W_I \\setminus \\{(\\alpha_n, t_n) : n \\in \\mathbb{N}\\}$ は各 $\\alpha$ につき高々1点しか除かないため $0 \\in U \\in \\tau$ であり、任意の $n$ で $V_n \\not\\subseteq U$ となる。よって $W_I$ は $0$ で第一可算でない（距離空間は開球 $B(0, 1/(n+1))$ により第一可算であるため非距離化可能でもある）。また $I$ が非可算なら $\\{\\{\\alpha\\} \\times (0, 1] : \\alpha \\in I\\}$ は非可算個の互いに素な空でない開集合族ゆえ非可分である。\n2. **(2) $M_3$ 性の証明**：各 $U \\in \\tau$ と $n \\in \\mathbb{N}$ に対し、$E_\\alpha(U) = (0, 1] \\setminus U_\\alpha$（$(0, 1]$ で閉）とおく。$0 \\notin U$ のとき $S(U, n) = \\{(\\alpha, t) \\in I \\times (0, 1] : t > \\frac{1}{n+1} \\land \\forall s \\in E_\\alpha(U),\\ |s - t| > \\frac{1}{n+1}\\}$ とおき、$0 \\in U$ のとき $r_U(\\alpha) = \\sup\\{r \\in (0, 1] : (0, r) \\subseteq U_\\alpha\\} \\in (0, 1]$ として $S(U, n) = \\{0\\} \\cup \\{(\\alpha, t) \\in I \\times (0, 1] : t < \\frac{n+1}{n+2} r_U(\\alpha) \\lor (\\forall s \\in E_\\alpha(U),\\ |s - t| > \\frac{1}{n+1})\\}$ とおく。$U \\subseteq V$ なら $E_\\alpha(V) \\subseteq E_\\alpha(U)$ かつ $0 \\in U \\implies 0 \\in V, r_U(\\alpha) \\le r_V(\\alpha)$ ゆえ $S(U, n) \\subseteq S(V, n)$。\n3. **開性**：$E_\\alpha(U) \\neq \\emptyset$ なら連続関数 $t \\mapsto \\inf_{s \\in E_\\alpha(U)} |s - t|$ が $\\frac{1}{n+1}$ より大となる集合は $(0, 1]$ で開（$E_\\alpha(U) = \\emptyset$ なら全 $(0, 1]$ で開）であり、$t > \\frac{1}{n+1}$ および $t < \\frac{n+1}{n+2} r_U(\\alpha)$ も開条件である。$0 \\in U$ のとき $(0, \\frac{n+1}{n+2} r_U(\\alpha)) \\subseteq S(U, n)_\\alpha$ で $\\frac{n+1}{n+2} r_U(\\alpha) > 0$ ゆえ $S(U, n) \\in \\tau$。\n4. **被覆と閉包包含**：$(\\alpha, t) \\in U$ なら $U_\\alpha$ が $(0, 1]$ で開よりある $\\delta > 0$ で $(t - \\delta, t + \\delta) \\cap (0, 1] \\subseteq U_\\alpha$ かつ $t > 0$ ゆえ十分大の $n$（$\\frac{1}{n+1} < \\min(\\delta, t)$）で $(\\alpha, t) \\in S(U, n)$、よって $U = \\bigcup_n S(U, n)$。閉包について、もし $0 \\notin U$ ならすべての $\\alpha$ で $S(U, n)_\\alpha \\subseteq (\\frac{1}{n+1}, 1]$ ゆえ $0$ の開近傍 $\\{0\\} \\cup (I \\times (0, \\frac{1}{n+1}))$ が $S(U, n)$ と交わらず $0 \\notin \\overline{S(U, n)}$。また $(\\alpha, t) \\in \\overline{S(U, n)}$（$t > 0$）なら $S(U, n)_\\alpha$ での極限として $t \\le \\frac{n+1}{n+2} r_U(\\alpha) < r_U(\\alpha)$（よって $(\\alpha, t) \\in U$）または $\\forall s \\in E_\\alpha(U),\\ |s - t| \\ge \\frac{1}{n+1} > 0$（よって $t \\notin E_\\alpha(U)$ すなわち $(\\alpha, t) \\in U$）が成り立つ。したがって $\\overline{S(U, n)} \\subseteq U$ であり $W_I$ は $M_3$ 空間である。\n5. **(3) $M_1$ 性の証明**：(2) の $M_3$ 性より $W_I$ は $T_3$ 空間である（閉集合 $F \\not\\ni p$ に対し $S(W_I \\setminus F, n) \\ni p$ と $W_I \\setminus \\overline{S(W_I \\setminus F, n)}$ が分離開集合を与える）。$\\mathcal{B}_0 = \\{U(f) : f \\in \\{\\frac{1}{m+1} : m \\in \\mathbb{N}\\}^I\\}$（ここで $U(f) = \\{0\\} \\cup \\{(\\alpha, t) : t < f(\\alpha)\\}$）とおくと $\\mathcal{B}_0$ は $0$ の開近傍基をなす。空でない部分族 $\\mathcal{A} = \\{U(f) : f \\in F\\} \\subseteq \\mathcal{B}_0$ に対し、各 $\\alpha \\in I$ で $\\{f(\\alpha) : f \\in F\\} \\subseteq \\{\\frac{1}{m+1} : m \\in \\mathbb{N}\\}$ は最小の $m$ に対応する最大元 $f^*(\\alpha) = \\sup_{f \\in F} f(\\alpha)$ を達成する。よって $\\bigcup \\mathcal{A} = \\{0\\} \\cup \\{(\\alpha, t) : t < f^*(\\alpha)\\}$ の閉包は $\\{0\\} \\cup \\{(\\alpha, t) : t \\le f^*(\\alpha)\\} = \\bigcup_{f \\in F} \\overline{U(f)}$ と一致し $\\mathcal{B}_0$ は閉包保存である。\n6. 各 $(p, q) \\in \\mathbb{Q}^2$（$0 < p < q$）に対し $\\mathcal{C}_{p, q} = \\{\\{\\alpha\\} \\times ((p, q) \\cap (0, 1]) : \\alpha \\in I\\}$ とおく。$p > 0$ より任意部分族の和は $0$ の開近傍 $\\{0\\} \\cup (I \\times (0, \\min(p/2, 1)))$ と交わらず $0$ を閉包に含まず、異なるトゲ $\\alpha \\neq \\beta$ 間は各トゲの開集合で分離されているため $\\mathcal{C}_{p, q}$ は閉包保存である。可算個の族からなる $\\mathcal{B} = \\mathcal{B}_0 \\cup \\bigcup_{0 < p < q,\\ p, q \\in \\mathbb{Q}} \\mathcal{C}_{p, q}$ は $W_I$ の $\\sigma$-閉包保存開基を与え、$W_I$ は $M_1$ 空間である。",
      "unverified_premises": [],
      "overlap": null,
      "formalization": {
        "mathlib_concepts": [
          "TopologicalSpace",
          "T1Space",
          "RegularSpace",
          "Proj.IsM3",
          "Proj.IsM1",
          "Proj.IsSigmaClosurePreserving",
          "Proj.IsOpenBase"
        ],
        "difficulty": "L",
        "split": "(1) 位相・連結性・非第一可算性、(2) M3性、(3) M1性（B_0 と C_{p,q}）の3補題に分割可能。"
      }
    }
  ],
  "dead_ends": [
    {
      "statement": "すべての第一可算 $M_3$ 空間は距離化可能である（あるいは $\\sigma$-局所有限開基を持つ）。",
      "counterexample": "蝶ネクタイ空間 $(B, \\tau_B)$（$B = \\mathbb{R}^2$、$v \\neq 0$ の点は孤立、$(x, 0)$ の基本近傍は $T(x, r) = \\{(x, 0)\\} \\cup \\{(u, v) \\in \\mathbb{R}^2 : |u - x| < r,\\ |v| < r|u - x|\\}$）。",
      "how_verified": "R01-P3/D-L7 にて、$(B, \\tau_B)$ が第一可算・$T_1$・$M_3$・$M_1$ であることを自己完結に証明した上で、Baire の範疇定理と鳩ノ巣原理を用いて $\\sigma$-局所有限開基が存在しない（Nagata–Smirnov 定理のもとで非距離化可能である）ことを証明し、verdicts/P3.json および verdicts/cross.json で確認された。",
      "source": "R01-P3/D-L7"
    },
    {
      "statement": "任意の $M_3$ 空間と層化写像 $S$（あるいは閉層化 $G$）に対し、各層の像 $\\{S(U, n) : U \\in \\tau\\}$、$\\{\\overline{S(U, n)} : U \\in \\tau\\}$、および点閉層化族 $\\{G(\\{x\\}, n) : x \\in X\\}$ は閉包保存族である。",
      "counterexample": "標準位相の $\\mathbb{R}$ 上で $S(U, n) = \\{x \\in \\mathbb{R} : \\inf_{y \\notin U} |x - y| > \\frac{1}{n+1}\\}$ とおき $U_k = (\\frac{1}{k} - r - \\frac{1}{2k}, \\frac{1}{k} + r + \\frac{1}{2k})$（$r = \\frac{1}{n+1}$）をとると $S(U_k, n) = (\\frac{1}{2k}, \\frac{3}{2k})$ となり、$0 \\in \\overline{\\bigcup_{k \\ge 1} S(U_k, n)} = [0, \\frac{3}{2}]$ だが $0 \\notin \\bigcup_{k \\ge 1} \\overline{S(U_k, n)}$。また $G(\\{x\\}, n) = (x - r, x + r)$ で $A = (0, 1)$ をとると $-r \\in \\overline{\\bigcup_{x \\in A} G(\\{x\\}, n)} \\setminus \\bigcup_{x \\in A} \\overline{G(\\{x\\}, n)}$。",
      "how_verified": "R01-P3/D-L5(1) にて計算で証明され、verdicts/P3.json で反例・計算の正当性が確認された。",
      "source": "R01-P3/D-L5"
    },
    {
      "statement": "閉包保存な閉集合族 $\\mathcal{F}$ に対し、その内部の族 $\\{\\operatorname{int}(F) : F \\in \\mathcal{F}\\}$ や正則閉包の族 $\\{\\overline{\\operatorname{int}(F)} : F \\in \\mathcal{F}\\}$ も常に閉包保存である。",
      "counterexample": "標準位相の $\\mathbb{R}$ 上の閉集合族 $\\mathcal{F} = \\{\\{0\\} \\cup [1/k, 1] : k \\in \\mathbb{N}_{\\ge 1}\\}$（または $\\mathcal{Q} = \\{\\{0\\} \\cup [1/(m+1), 1/m] : m \\ge 1\\}$）は閉包保存だが、$\\bigcup_{k \\ge 2} \\overline{\\operatorname{int}(F_k)} = (0, 1]$ の閉包が $0$ を含む一方、どの $k$ でも $0 \\notin \\overline{\\operatorname{int}(F_k)}$ である。",
      "how_verified": "R01-P3/D-L5(2) および R01-P4/D-L6(3) で構成され、verdicts/P3.json・verdicts/P4.json・verdicts/cross.json で正当性が確認された。",
      "source": "R01-P3/D-L5, R01-P4/D-L6"
    },
    {
      "statement": "開集合族 $\\mathcal{U}_x = \\{(x - \\epsilon, x + \\epsilon) : \\epsilon > 0\\}$（$\\mathbb{R}$ 上）は閉包保存である；また各点 $x$ が閉包保存な開近傍基 $\\mathcal{U}_x$ を持つとき、閉集合 $F$ 上の点ごと和族 $\\mathcal{O}_F^{\\mathrm{naive}} = \\{\\bigcup_{x \\in F} U_x : \\forall x \\in F,\\ U_x \\in \\mathcal{U}_x\\}$ は閉包保存である。",
      "counterexample": "前者については部分族 $\\{(-1 + 1/j, 1 - 1/j) : j \\ge 2\\}$ の和 $(-1, 1)$ の閉包が $[-1, 1]$ であるのに各元の閉包に $1$ が含まれない。後者については $\\mathcal{U}_x = \\{(x - 1/m, x + 1/m) : m \\ge 1\\}$、$F = [0, 1]$、$O_k = (-1/2, 2 - 1/k)$（$k \\ge 2$）をとると $2 \\in \\overline{\\bigcup_{k \\ge 2} O_k} \\setminus \\bigcup_{k \\ge 2} \\overline{O_k}$ となる。",
      "how_verified": "verdicts/P3.json（D-L5(3) の検証）および R01-P3/D-L5(3) 内の計算で確認された。",
      "source": "R01-P3/D-L5"
    },
    {
      "statement": "有限な $T_0$ 非 $T_1$ 位相空間の中に、$T_1$ 条件を外した弱層化写像を持つものが存在する。",
      "counterexample": "反例は存在しない（任意の有限弱層化可能空間は最小開近傍 $O_x$ の閉性から全開集合が clopen となり、さらに $T_0$ 性があれば離散すなわち $T_1$ になるため不可能）。",
      "how_verified": "R01-P4/D-L1(2) で一般有限集合上の厳密証明が与えられ、verdicts/P4.json で確認された。",
      "source": "R01-P4/D-L1"
    },
    {
      "statement": "Michael 直線 $\\mathbb{R}_M$、Heath の $V$ 空間、および非標準版の蝶ネクタイ空間（$(x, 0)$ の近傍に $0 < |v| < \\epsilon |u - x|$ を課す変種）は $M_3$ 空間（または正規空間）である。",
      "counterexample": "$\\mathbb{R}_M$ では $U = \\mathbb{R} \\setminus \\mathbb{Q}$ に対する層化 $S(U, n)$ がすべて $(\\mathbb{R}, \\tau_{\\mathrm{Eucl}})$ で疎となり Baire の範疇定理に矛盾する。Heath の $V$ 空間および $0 < |v|$ 蝶ネクタイ空間では $\\mathbb{Q} \\times \\{0\\}$ と $(\\mathbb{R} \\setminus \\mathbb{Q}) \\times \\{0\\}$ が互いに素な閉集合だが Baire の範疇定理より開分離不能である。",
      "how_verified": "R01-P4/D-L2(2)(3) で証明され、verdicts/P4.json および verdicts/cross.json（$0 < |v|$ 条件と標準蝶ネクタイ空間の区別を明確化）で確認された。",
      "source": "R01-P4/D-L2"
    },
    {
      "statement": "関数空間 $C_k(\\mathbb{P})$（$\\mathbb{P} = \\mathbb{N}^{\\mathbb{N}}$）において、$\\mathbf{0}$ における標準コンパクト開近傍基 $\\mathcal{U}_0 = \\{B(K, \\frac{1}{n+1})\\}$ および箱型近傍基 $\\mathcal{U}_{\\mathrm{box}} = \\{B(K_b, \\frac{1}{n+1})\\}$ は閉包保存である。",
      "counterexample": "$b_m(i) = 1 + \\delta_{i, m}$（$m \\ge 1$）、$U_m = \\{x \\in \\mathbb{N}^{\\mathbb{N}} : x(0)=\\dots=x(m-1)=1,\\ x(m)=2\\}$、および $U_m$ 上で $1 + 1/m$・その他で $1$ をとる連続関数 $f \\in C(\\mathbb{P})$ に対し、$f \\in \\overline{\\bigcup_{m \\ge 1} B(K_{b_m}, 1)} \\setminus \\bigcup_{m \\ge 1} \\overline{B(K_{b_m}, 1)}$。",
      "how_verified": "R01-P4/D-L5(2) で構成・証明され、verdicts/P4.json で正当性が確認された。",
      "source": "R01-P4/D-L5"
    },
    {
      "statement": "$\\mathbb{R}$ 上の開集合族 $\\mathcal{C} = \\{(-1/m, 0) \\cup (1/(m+1), 1/m) \\cup (10 + 1/(m+1), 10 + 1/m) : m \\ge 1\\}$ は閉包保存である；また閉包保存な開集合族と開集合（あるいは閉部分空間）の交差は閉包保存性を保つ。",
      "counterexample": "前者については $10 \\in \\overline{\\bigcup_{m \\ge 1} B_m} \\setminus \\bigcup_{m \\ge 1} \\overline{B_m}$。後者については第3成分を $(10 + m, 10 + m + 1/2)$ に修正した閉包保存開族 $\\mathcal{C}$ と開集合 $V = (0, 1)$（または閉集合 $F = [0, 1]$）の交差が $(1/(m+1), 1/m)$ となり $0$ で閉包保存性を破る。",
      "how_verified": "R01-P4/D-L6(1) および verdicts/P4.json にて反例が確認された。",
      "source": "R01-P4/D-L6"
    }
  ]
}