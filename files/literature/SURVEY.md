# SURVEY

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
