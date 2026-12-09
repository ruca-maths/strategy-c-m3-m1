=== SURVEY.md ===
<SURVEY>
## 1. 既知の結果（年代順）

| 結果 | 出典 | 確認 |
|---|---|---|
| $M_1, M_2, M_3$ 空間を導入し、$\text{Metrizable} \implies M_1 \implies M_2 \implies M_3$ を証明。逆（特に $M_3 \implies M_1$、$M_2 \implies M_1$、$M_3 \implies M_2$）が成り立つかを問題として提起。 | J. G. Ceder, *Some generalizations of metric spaces*, Pacific J. Math. **11** (1961), 105–125 | [確認済み]（正確な定理番号は[要確認]） |
| $M_3$ 空間を「層状空間（stratifiable spaces）」と命名し、開集合・閉集合を用いた同値な層化（stratification）による特徴付け、閉連続像での保存、Dugundji 拡張定理の成立などを確立。 | C. J. R. Borges, *On stratifiable spaces*, Pacific J. Math. **17** (1966), 1–16 | [確認済み]（正確な定理番号は[要確認]） |
| すべての Lašnev 空間（距離空間の閉連続像）は $M_1$ 空間であることを証明。 | F. G. Slaughter, Jr., *The closed image of a metrizable space is $M_1$*, Proc. Amer. Math. Soc. **37** (1973), 309–314 | [確認済み] |
| すべての層状空間（$M_3$ 空間）は $M_2$ 空間であること（したがって $M_2 = M_3$）を独立に証明（Junnila は neighbornet の理論を用いて証明）。 | G. Gruenhage, *Stratifiable spaces are $M_2$*, Topology Proc. **1** (1976), 221–226; H. J. K. Junnila, *Neighbornets*, Pacific J. Math. **76** (1978), 83–108 | [確認済み] |
| $M_3 \implies M_1$ 問題の構造的障壁を解析し、すべての $\sigma$-離散な層状空間（したがってすべての可算な層状空間）が $M_1$ 空間であることを証明。 | G. Gruenhage, *On the $M_3 \Rightarrow M_1$ question*, Topology Proc. **5** (1980), 77–104 | [確認済み]（正確な定理番号は[要確認]） |
| すべての層状空間は、ある $M_1$ 空間の閉部分空間（さらに perfect retraction による像）であることを証明。これにより「$M_1$ 性の閉部分空間への遺伝性」と「$M_3 \implies M_1$」が密接に連動することが判明。 | R. W. Heath and H. J. K. Junnila, *Stratifiable spaces as subspaces and continuous images of $M_1$-spaces*, Proc. Amer. Math. Soc. **83** (1981), 146–148 | [確認済み] |
| すべての点が閉包保存な外開基（closure-preserving outer base）を持つ $M_3$ 空間は $M_1$ 空間であることを証明（閉部分集合への外開基の拡張を経由）。 | M. Itō, *$M_3$-spaces whose every point has a closure preserving outer base are $M_1$*, Topology Appl. **19** (1985), 65–69 | [確認済み] |
| $\mu$-空間、mosaical collections と層状空間の関連を通じ、$M_3$ 空間が $M_1$ 空間になるための十分条件や部分的肯定結果を展開。 | K. Tamano, *$\mu$-spaces, stratifiable spaces and mosaical collections*, Math. Japon. **34** (1989), 483–496 | [確認済み] |
| $M_3 \implies M_1$ 問題に関する同値条件、閉部分集合の閉包保存外開基、局所構造・Fréchet 性などの枠組みを整理・発展。 | T. Mizokami and N. Shimane, *On Fréchet $M_3$-spaces*, Math. Japon. (1999); *On the $M_3$ versus $M_1$ problem*, Topology Appl. **105** (2000), 1–13 | [確認済み] |
| Polish 空間 $X$ に対し関数空間 $C_k(X)$ が層状空間となることなどを示し、関数空間が $M_1$ 空間になるかという検証対象を提供。 | P. M. Gartside and E. A. Reznichenko, *Near metric properties of function spaces*, Fund. Math. **164** (2000), 97–114 | [確認済み]（巻号・ページは[要確認]） |
| 反例（非 $M_1$ な層状空間）の構成を主張するプレプリント（約60頁）が arXiv に投稿されたが、査読誌での出版・コミュニティによる独立的検証の成立は未確認。 | H. Chen and B. Wang, *A negative answer to the problem: are stratifiable spaces $M_1$?*, arXiv:1809.03763 (2018) | [確認済み]（プレプリントの存在のみ確認、正誤は未確認） |

（注：検索結果の自動要約の一部には「Gruenhage (1984) らが反例を構成した」等の誤記・混同が見られたが、標準的なサーベイ論文・arXiv 文献によれば Ceder (1961) の $M_3 \implies M_1$ 問題は長年の未解決問題であり、2018年の arXiv プレプリントについても査読確定した定説とはなっていない。）

## 2. 手法と障壁

### 主なアプローチ（肯定側）
1. **準基から開基への変換の試み**：Gruenhage–Junnila により $M_3 \implies M_2$ は確立されているため、$\sigma$-閉包保存な準基 $\mathcal{B} = \bigcup_{n \in \omega} \mathcal{B}_n$ から $\sigma$-閉包保存な開基を構成する試み。
2. **閉集合の閉包保存外開基（Itō–Mizokami のアプローチ）**：任意の閉集合 $F$ が閉包保存な開近傍基（outer base）を持つことが $M_1$ 性と密接に結びつくことを利用し、層化から点ごと・閉集合ごとの閉包保存開近傍基を構成する手法（Itō 1985 [確認済み]、Mizokami [確認済み]）。
3. **$\sigma$-離散分解・次元条件・写像による帰着**：空間を可算個の離散部分空間に分解（$\sigma$-離散）、または距離空間からの閉写像（Lašnev 空間）や $\mu$-空間への埋め込み・被覆条件を利用する手法。

### 知られている障壁
1. **内部作用素による閉包保存性の破壊**：$M_2$ 準基 $\mathcal{B}_n$ の各要素 $B$ は $\operatorname{int}(B)$ を含むが、$\mathcal{B}_n$ が閉包保存であっても、その内部の族 $\{\operatorname{int}(B) : B \in \mathcal{B}_n\}$ は一般に閉包保存にならない。点 $x$ の開近傍として $\operatorname{int}(B)$ をとったとき、任意の亜族の内部の和の閉包 $\overline{\bigcup \operatorname{int}(B)}$ が $\bigcup \overline{\operatorname{int}(B)}$ に収まらず、外側に新たな集積点が現れうる。
2. **部分空間への遺伝性の不在（未解決問題との等価性）**：Heath–Junnila (1981) [確認済み] により任意の層状空間は $M_1$ 空間の閉部分空間（および perfect retraction 像）であることが示されている。すなわち「すべての $M_3$ 空間が $M_1$ である」ことは「$M_1$ 空間のすべての閉部分空間が $M_1$ である」こと（あるいは perfect image で保たれること）と実質的に同値であり、$M_1$ 性自体が閉部分空間や完全写像で保たれるかさえ不明である点が最大の障壁となっている。
3. **反例構成の難しさ**：古典的な非距離化可能 $M_3$ 空間の多く（CW 複体の多く、可算層状空間、Lašnev 空間、$\sigma$-離散層状空間、多くの第一可算例）は軒並み $M_1$ になることが示されているため、反例を作ろうとすると非常に複雑な極限構成や関数空間（例：$C_k(\mathbb{P})$）など高次の構成が必要となり、非 $M_1$ 性の検証（すべての $\sigma$-閉包保存開基を否定すること）が極めて困難になる。

## 3. 使えそうな定理

1. **Gruenhage–Junnila の定理（$M_3 \implies M_2$）**
   - **主張**：すべての $M_3$ 空間（層状空間）は $M_2$ 空間（$\sigma$-閉包保存な準基を持つ $T_3$ 空間）である。
   - **仮定**：$(X, \tau)$ が $M_3$ 空間（層状空間）であること。
   - **出典**：G. Gruenhage, *Topology Proc.* **1** (1976), 221–226; H. J. K. Junnila, *Pacific J. Math.* **76** (1978), 83–108.
   - **確認**：[確認済み]

2. **Itō の外開基定理**
   - **主張**：$M_3$ 空間 $(X, \tau)$ において、すべての点 $x \in X$ が閉包保存な開外開基（closure-preserving outer base：任意の閉包保存族からなる、一点 $\{x\}$ または閉集合を含む開近傍基）を持つならば、$(X, \tau)$ は $M_1$ 空間である。
   - **仮定**：$(X, \tau)$ が $M_3$ 空間であり、各点 $x \in X$ で $\{x\}$ を含む開集合の閉包保存族であって $x$ の基本近傍系をなすものが存在すること（精密な外開基の定義は原論文を参照）。
   - **出典**：M. Itō, *Topology Appl.* **19** (1985), 65–69.
   - **確認**：[確認済み]（細部の仮定表現は原論文確認を推奨 [要確認]）

3. **Gruenhage の $\sigma$-離散定理（および可算 $M_3$ 空間への帰結）**
   - **主張**：すべての $\sigma$-離散（可算個の閉離散部分集合の和で表せる、あるいは可算個の離散部分空間の和で表せる）な層状空間は $M_1$ 空間である。系として、すべての可算な $M_3$ 空間は $M_1$ 空間である。
   - **仮定**：$(X, \tau)$ が $M_3$ 空間であり、かつ $\sigma$-離散（特に可算）であること。
   - **出典**：G. Gruenhage, *Topology Proc.* **5** (1980), 77–104.
   - **確認**：[確認済み]（"$\sigma$-discrete" の厳密な閉条件の要否は原論文確認推奨 [要確認]）

4. **Slaughter の定理（Lašnev 空間）**
   - **主張**：距離空間の閉連続像（Lašnev 空間）はすべて $M_1$ 空間である。
   - **仮定**：距離空間 $M$ と閉連続全射 $f : M \to X$ が存在すること。
   - **出典**：F. G. Slaughter, Jr., *Proc. Amer. Math. Soc.* **37** (1973), 309–314.
   - **確認**：[確認済み]

5. **Heath–Junnila の埋め込み・retraction 定理**
   - **主張**：すべての層状空間は、ある $M_1$ 空間の閉部分空間と同相であり、かつその $M_1$ 空間の perfect retraction（連続・閉で繊維がコンパクトなレトラクション）による像として表せる。
   - **仮定**：$(X, \tau)$ が層状空間（$M_3$ 空間）であること。
   - **出典**：R. W. Heath and H. J. K. Junnila, *Proc. Amer. Math. Soc.* **83** (1981), 146–148.
   - **確認**：[確認済み]

6. **$M_3$ 空間の基本性質（Borges 1966 / Ceder 1961）**
   - **主張**：すべての $M_3$ 空間は完全正規（perfectly normal）、パラコンパクト（paracompact）、かつ遺伝的パラコンパクトであり、また単調正規（monotonically normal）である。さらに $M_3$ 性は任意の部分空間へ遺伝し、可算積および閉連続写像による像で保存される。
   - **仮定**：$(X, \tau)$ が $M_3$ 空間であること。
   - **出典**：J. G. Ceder (1961), C. J. R. Borges (1966).
   - **確認**：[確認済み]（一部性質（単調正規・遺伝的パラコンパクト）の正確な初出は [要確認]）

## 4. 特殊ケースと関連する問題

- **可算 $M_3$ 空間・$\sigma$-離散 $M_3$ 空間**：肯定的に解決済み（すべて $M_1$ 空間 [確認済み]）。したがって反例は必ず非可算空間である必要がある。
- **Lašnev 空間**：肯定的に解決済み（すべて $M_1$ 空間 [確認済み]）。
- **第一可算 $M_3$ 空間（Nagata 空間）**：
  - 注記：`SPEC.md` 第4節・第6節において「第一可算 $M_3$ 空間は距離化可能（[要確認]）」と記載されているが、文献調査の結果、これは**誤り**であることが確認された。第一可算な $M_3$ 空間は一般に **Nagata 空間** と呼ばれ、非距離化可能な Nagata 空間（したがって非距離化可能な第一可算 $M_3$ 空間）が存在する [確認済み]。
  - なお、Sorgenfrey 直線 $\mathbb{R}_l$ が $M_3$ 空間でない理由は「第一可算かつ非距離化可能だから」ではなく、「$M_3$ 空間の可算積は $M_3$（したがって正規）であるはずだが、Sorgenfrey 平面 $\mathbb{R}_l \times \mathbb{R}_l$ は正規でないため」である [確認済み]。
  - **「すべての Nagata 空間（第一可算 $M_3$ 空間）は $M_1$ 空間か？」**自体も、一般の $M_3 \implies M_1$ 問題とともに未解決のまま残る主要な特殊ケースである [確認済み]。
- **ゼロ次元空間（$M_0$ 空間）**：$M_0$ 空間（clopen 集合からなる $\sigma$-閉包保存開基を持つ空間）は、層状・$\mu$-空間・被覆次元 0 の条件で特徴付けられる（Tamano, Mizokami, Itō, Junnila [確認済み]）。
- **関連する未解決問題**：
  1. $M_1$ 空間の閉部分空間は常に $M_1$ 空間か？（Heath–Junnila 1981 より $M_3 \implies M_1$ 問題と密接に関連 [確認済み]）。
  2. $M_1$ 空間の閉連続像（あるいは perfect image）は常に $M_1$ 空間か？ [確認済み]
  3. 関数空間 $C_k(X)$（たとえば $X = \mathbb{P}$ 無理数空間、あるいは $\sigma$-コンパクト完備距離空間）が層状空間であるとき、それは $M_1$ 空間か？（Gartside–Reznichenko 2000 [確認済み]）。

## 5. 調査の限界（調べられなかったこと）

- **個別論文の定理番号と証明の細部**：各論文（Ceder 1961, Borges 1966, Gruenhage 1976/1980, Junnila 1978, Heath–Junnila 1981, Itō 1985, Tamano 1989, Mizokami–Shimane 2000）の全文PDFを直接取得して定理番号や証明細部を読むことはできていない。
- **arXiv:1809.03763（Chen & Wang 2018）の検証**：このプレプリントの構成にギャップがないか、あるいは反例が本当に成立しているかについての独立査読・検証文献は確認できなかった。
- **ZFC 独立性の有無**：CH や MA などの追加公理下で $M_3 \implies M_1$ が肯定または否定される既知の相対無矛盾性結果があるかについては網羅的な確認ができていない。
</SURVEY>

=== MATHLIB_MAP.md ===
<MATHLIB_MAP>
| 概念・定理 | Mathlib の宣言名 | 確認方法 | 注意点（API の充実度、流儀の違い） |
|---|---|---|---|
| 位相空間 | `TopologicalSpace` | `Mathlib/Topology/Defs/Basic.lean` を `read_file` で確認 | 型クラス `[TopologicalSpace X]` として渡す。 |
| 開集合・閉集合・clopen | `IsOpen`, `IsClosed`, `IsClopen` | `Mathlib/Topology/Defs/Basic.lean` を `read_file` で確認 | `IsClosed` も型クラス的構造体だが通常の述語としても使われる。補題 `isOpen_compl_iff`, `isClosed_compl_iff` が充実。 |
| 開集合の基本性質 | `isOpen_univ`, `IsOpen.inter`, `isOpen_sUnion`, `isOpen_iUnion`, `isOpen_biUnion`, `isOpen_empty`, `Set.Finite.isOpen_sInter` | `Mathlib/Topology/Defs/Basic.lean`, `Mathlib/Topology/Basic.lean` を `read_file` で確認 | `⋃₀` 版と `⋃` 版（`iUnion`, `biUnion`）の両方が揃う。 |
| 内部（interior） | `interior`, `mem_interior`, `isOpen_interior`, `interior_subset`, `interior_maximal`, `IsOpen.interior_eq`, `interior_mono`, `interior_inter` | `Mathlib/Topology/Defs/Basic.lean`, `Mathlib/Topology/Closure.lean` を `read_file` で確認 | 十分に充実している。 |
| 閉包（closure） | `closure`, `isClosed_closure`, `subset_closure`, `closure_minimal`, `IsClosed.closure_eq`, `closure_mono`, `closure_union`, `Set.Finite.closure_sUnion`, `Set.Finite.closure_biUnion`, `closure_iUnion_of_finite`, `mem_closure_iff` | `Mathlib/Topology/Defs/Basic.lean`, `Mathlib/Topology/Closure.lean` を `read_file` で確認 | 有限和の閉包保存性は標準で用意されている（`Set.Finite.closure_sUnion` 等）。 |
| バンドルされた開集合・閉集合 | `TopologicalSpace.Opens`, `TopologicalSpace.Closeds` | `Mathlib/Topology/Sets/Opens.lean`, `Mathlib/Topology/Sets/Closeds.lean` を `read_file` で確認 | `CompleteLattice` 構造を持つ。ただし `SPEC` の流儀では `Set X` 上で直接扱う方がキャストが少なく簡潔。 |
| $T_0$ 空間・$T_1$ 空間 | `T0Space`, `T1Space`, `t1Space_tfae`, `t1Space_iff_exists_open`, `isClosed_singleton`, `closure_singleton` | `Mathlib/Topology/Separation/Basic.lean` を `read_file` で確認 | `T1Space` は「各単元集合が閉集合（`∀ x, IsClosed ({x} : Set X)`）」として定義されており、`SPEC.md` の定義と完全一致。`t1Space_iff_exists_open` で開集合分離形と同値。 |
| 正則空間・$T_3$ 空間 | `RegularSpace`, `regularSpace_tfae`, `T3Space` | `Mathlib/Topology/Separation/Regular.lean` を `read_file` で確認 | **重要注意**: Mathlib の `RegularSpace` はフィルター `Disjoint (𝓝ˢ s) (𝓝 a)` で定義され、$T_0$/$T_1$ を含まない（`regularSpace_tfae` に近傍閉包条件との同値あり）。また Mathlib の `T3Space` は `extends T0Space, RegularSpace` と定義されている（`RegularSpace` が `R1Space` を導くため数学的には `T1Space ∧ RegularSpace` と同値だが、`SPEC.md` との完全一致を明示するには `[T1Space X]` と `[RegularSpace X]` を併記するか同値補題を使うと安全）。 |
| 正規空間・完全正規空間 | `NormalSpace`, `T4Space`, `CompletelyNormalSpace`, `T5Space`, `PerfectlyNormalSpace` | `Mathlib/Topology/Separation/Regular.lean`, `Mathlib/Topology/Separation/GDelta.lean` を `read_file` で確認 | `NormalSpace.of_regularSpace_lindelofSpace`, `NormalSpace.of_regularSpace_secondCountableTopology` などが利用可能。 |
| 離散空間 | `DiscreteTopology`, `isOpen_discrete`, `isClosed_discrete`, `Finite.instDiscreteTopology` | `Mathlib/Topology/Bases.lean`, `Mathlib/Topology/Separation/Basic.lean` を `read_file` で確認 | 有限 $T_1$ 空間が離散空間になるインスタンス `Finite.instDiscreteTopology` が既に存在する。 |
| 開基・可算公理 | `TopologicalSpace.IsTopologicalBasis`, `TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds`, `TopologicalSpace.IsTopologicalBasis.isOpen`, `TopologicalSpace.IsTopologicalBasis.exists_subset_of_mem_open`, `TopologicalSpace.isTopologicalBasis_singletons`, `FirstCountableTopology`, `SecondCountableTopology`, `TopologicalSpace.SeparableSpace` | `Mathlib/Topology/Bases.lean` を `read_file` で確認 | **重要注意**: Mathlib の `IsTopologicalBasis` は `(exists_subset_inter, sUnion_eq, eq_generateFrom)` の3公理で定義されている。`isTopologicalBasis_of_isOpen_of_nhds` により `SPEC` の開基定義と結べるが、仕様忠実性の観点からは `SPEC` の定義を直接記述して `IsTopologicalBasis` との同値補題を置くのが安全。 |
| 局所有限族 | `LocallyFinite`, `LocallyFinite.closure_iUnion`, `LocallyFinite.isClosed_iUnion` | `Mathlib/Topology/LocallyFinite.lean` を `read_file` で確認 | 添字関数 `f : ι → Set X` に対して定義されている。`LocallyFinite.closure_iUnion` により「局所有限族は閉包保存である」ことが直ちに示せる（添字族 vs `Set (Set X)` の変換のみ必要）。 |
| パラコンパクト空間 | `ParacompactSpace`, `precise_refinement`, `precise_refinement_set` | `Mathlib/Topology/Compactness/Paracompact.lean` を `read_file` で確認 | 開被覆の局所有限精密細分の補題 `precise_refinement` がある。 |
| 距離空間・距離化可能性・Urysohn 定理 | `PseudoMetricSpace`, `MetricSpace`, `Metric.ball`, `Metric.closedBall`, `TopologicalSpace.MetrizableSpace`, `TopologicalSpace.exists_isInducing_l_infty` | `Mathlib/Topology/MetricSpace/Pseudo/Defs.lean`, `Mathlib/Topology/MetricSpace/Defs.lean`, `Mathlib/Topology/Metrizable/Basic.lean`, `Mathlib/Topology/Metrizable/Urysohn.lean` を `read_file` で確認 | Urysohn の距離化定理（`RegularSpace` + `SecondCountableTopology` $\implies$ `l^∞` への inducing map）は存在。 |
| 閉包保存族（closure-preserving family） | なし | `Mathlib/Topology/` 配下の関連ファイルを確認 | 自前で定義する必要がある。`Set (Set X)` 上の述語 `∀ 𝒜' ⊆ 𝒜, closure (⋃₀ 𝒜') = ⋃ A ∈ 𝒜', closure A` として定義すると `SPEC` に忠実。 |
| $\sigma$-閉包保存族 | なし | 同上 | 自前で定義する（`∃ ℬ : ℕ → Set (Set X), ...`）。空族も閉包保存となるため有限和も自然に包含される。 |
| 準基（quasi-base） | なし | 同上 | 自前で定義する（`∀ x : X, ∀ U : Set X, IsOpen U → x ∈ U → ∃ B ∈ ℬ, x ∈ interior B ∧ B ⊆ U`）。要素に開閉制約がない点に注意。 |
| $M_1, M_2, M_3$（層状）空間・Nagata 空間 | なし | 同上 | 自前で定義する。`IsM3` の層化写像は部分型 `{U : Set X // IsOpen U} → ℕ → Set X` ではなく全域関数 `S : Set X → ℕ → Set X` に `IsOpen U` 仮定を付ける方が、包含関係や合成での型キャストを避けられる。 |
| Nagata–Smirnov の距離化定理（$\sigma$-局所有限開基） | なし | `Mathlib/Topology/Metrizable/` 配下及び検索で確認 | Mathlib に未収録。距離空間が $M_1$（あるいは $\sigma$-局所有限開基を持つこと）を証明するには、A. H. Stone の「距離空間のパラコンパクト性（あるいは `EMetric.instParacompactSpace` / `ParacompactSpace`）」を利用して距離 $1/(n+1)$ の開球被覆の局所有限細分をとるか、自前で $\sigma$-局所有限開基を構成する必要がある。 |
</MATHLIB_MAP>