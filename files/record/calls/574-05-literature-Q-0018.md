# 依頼への回答: Q-0018

## 回答

既存の `literature/SURVEY.md` および `literature/requests/Q-0001.md`〜`Q-0017.md` の内容を確認した上で、重複を避けつつ **(1) 最新・核心部分の追加調査・未照合点の確認** と **(2) Heath–Junnila (1981) Theorem 1 の原文照合** の結果を報告する。

---

### (1) $M_3 \implies M_1$ 問題に関する最新状況・部分結果・未照合点の確認

#### 1.1 孤立点補空間を持つ疎閉部分空間への還元（`L-0109`・`L-0126` 型）
- **Heath–Junnila (1981) 型還元の位置づけ** [確認済み]：
  - R. W. Heath & H. J. K. Junnila (1981) は任意の層状（$M_3$）空間 $X$ を、補空間 $Z \setminus X$ が孤立点のみからなる $M_1$ 空間 $Z$ の閉部分空間（および perfect retract）として実現する。これにより `L-0109`（$M_2 = M_1 \iff$ 孤立点補空間を持つ $M_1$ の疎閉部分空間が $M_1$）が文献の枠組みと完全に一致する。
- **非遺伝的 $M_1$ 領域への限定（Borges–Lutzer 1974; Itō–Tamano 1983; Itō 1984; Tamano 1989）** [確認済み（`Q-0012`, `Q-0017` 補完）]：
  - `Q-0012`・`Q-0017` で整理済みの通り、層状 $\mu$-空間 $\implies$ regularly stratifiable（Tamano 1989, *Math. Japon.* **34**, 483–496）$\implies$ $\sigma$-almost locally finite base（Itō–Tamano 1983, *Proc. AMS* **87**, 159–163）$\implies$ 遺伝的 $M_1$ 空間 $\implies$ 閉連続像も $M_1$（M. Itō 1984, *Pacific J. Math.* **113**, 85–91）の連鎖が確立している。また $M_1$ 空間の任意の閉集合は全体空間内で CP 外開基を持つ（Mizokami 2004, *Topology Appl.* **141**, 197–206）。
- **境界保存条件（`L-0126` 型）の文献上の有無** [見つからなかった]：
  - `L-0126` の「$Z \setminus F$ が孤立点のみの $M_2$ 空間 $Z$ に対し、$(F, \tau_F)$ が $M_1 \iff Z$ が全基底元 $C$ で $\overline{C}^Z \cap F \subseteq \overline{C \cap F}^F$ を満たす $\sigma$-CP 開基を持つ」という双方向同値特徴付けと全く同型の定理を主定理として掲げる最新論文（2018–2026）は、Web 検索範囲では見つからなかった。これは Mizokami (2004) で確立した全体空間の CP 外開基と、部分空間の相対 $\sigma$-CP 開基の間のギャップ（境界への集積点の漏れ）を孤立点補空間設定で精密に捉えた台帳上の特徴付けとなっている。

#### 1.2 非 CP 点集合 $E_{\neg\mathrm{CP}}$ や特異点境界の閉包保存外開基条件
- **既知文献の書誌整理と区別** [確認済み]：
  - 依頼文にある「Ito 1984」は *The closed image of a hereditarily $M_1$ space is $M_1$*（*Pacific J. Math.* **113** (1984), 85–91）であり、各点の CP 外開基に関する定理は **M. Itō (1985)**, *"$M_3$-spaces whose every point has a closure preserving outer base are $M_1$"*, *Topology Appl.* **19** (1985), 65–69 である。
  - **Tamano (1989)** 関連としては、`arXiv:math/0312457` (Mizokami 2003, Thm 1.2) で引用されている通り、各点 $p$ において CP 開族 $\mathcal{U}$ が局所ネットワークを張る（すなわち $U \in \mathcal{U}$ の和や族が $p$ の局所ネットワークをなす）という弱化条件下でも全閉集合が CP 開近傍基を持つことが知られている。
  - **Mizokami–Shimane (2000, 2008)・Mizokami–Shimane–Kitamura (2001)**（`Q-0010`, `Q-0013`）：各疎閉集合 $M$ の各点 $p \in M$ に $\overline{B} = \overline{B \setminus M}$ を満たす CP 閉局所ネットワークがある（Property $(\delta)$）ならば $M_1$（かつ全閉集合が CP 外開基を持つクラス $\mathcal{P}$ に属する）。
  - **F. Lin & S. Lin (2013)**（`arXiv:1302.4200`）[確認済み]：$m_1$-空間（各点が CP 外開基を持つ空間）と $s$-$m_1$-空間（各閉集合が外開基の意味の CP 族を持つ空間）を導入し、$X$ が $M_1 \iff X$ が $M_3$ かつ $m_1 \iff X$ が $M_3$ かつ $s$-$m_1$ を整理している。
- **非 CP 点集合 $E_{\neg\mathrm{CP}}$ を明示分離する条件の文献上の有無** [見つからなかった]：
  - 「CP 開近傍基を持たない点の集合 $E_{\neg\mathrm{CP}}$」を明示的に定義し、$\overline{E_{\neg\mathrm{CP}} \setminus M} \cap M = \emptyset$（`L-0155`）や局所高々可算コンパクト性・疎境界密度条件（`L-0164`）によって疎閉境界 $\operatorname{Bd}(N)$ の $\sigma$-CP 開外開基を構成する一般化定理を直接扱った先行論文は、2026 年時点までの検索範囲では見つからなかった。したがって `L-0155`・`L-0164` の系列は、Itō (1985)（$E_{\neg\mathrm{CP}} = \emptyset$）の条件を局所的に緩める台帳独自の精密化になっている。

#### 1.3 $M_1$ 閉部分空間遺伝性・完全像の $M_1$ 保存・主問題の最新状況（2018–2026）
- **一般問題の決着状況** [確認済み]：
  - $M_1$ 空間の閉部分空間遺伝性、完全像による $M_1$ 保存、および主問題 $M_3 \implies M_1$ を新たに肯定・否定解決した査読確定論文は 2026 年時点でも確認されていない。
- **2022–2026 年の最新関連文献** [確認済み]：
  - **K. Tamano (2022)**, *"Stratifiability and the $\mu$-space property of function spaces with intermediate topologies"*, *Topology Proc.* **59** (2022), 243–262（`Q-0009`, `Q-0011`, `Q-0014` 既報）：$C_p(\mathbb{P})$ と $C_k(\mathbb{P})$ の中間位相 $C_{\mathcal{K}}(\mathbb{P})$ において、$M_1$ となる真の中間位相の存在と、scattered height $< n$ での非層状・非 $\mu$ 性を示す。
  - **C. Liu & F. Lin (2021–2023)**：超空間 $CL(X)$（Vietoris 位相・局所有限位相）における半層状性・対称化可能性等を研究しているが、$M_1$ の閉遺伝性や完全像保存の解決ではない。
  - **I. M. Leibo (2024, 2026)**：`arXiv:2410.19398` (*On a Problem of Arkhangel'skii*, 2024) および **`arXiv:2608.21257`** (*Coincidence of dimensions for stratifiable spaces*, 2026年8月21日提出)。後者では任意の層状空間 $X$ が $S$-network を持つ（$S$-空間である）ことと $\operatorname{Ind} X = \dim X$（可算ネットワーク付きなら $\operatorname{ind} X = \operatorname{Ind} X = \dim X$）を証明しており、同論文の導入部でも **Ceder の $M_3$ vs. $M_1$ 問題（層状空間は $M_1$ か）を古典的未解決問題（classic open problem）として明記している** [確認済み]。

#### 1.4 反例候補・Chen–Wang (2018)・ZFC 独立性／無矛盾性結果の最新状況
- **Chen & Wang (`arXiv:1809.03763`, 2018) の査読・出版状況の精査** [確認済み（誤記訂正を含む）]：
  - Huaipeng Chen and Bosen Wang, *"A negative answer to the problem: are stratifiable spaces $M_1$?"*, `arXiv:1809.03763 [math.GN]`（60 pp., v2: 2018-09-24）について、2026 年時点まで再検索したが、**査読誌への正式掲載・コミュニティによる独立検証・Erratum は確認できなかった**。
  - **検索エンジンの誤帰属（ハルシネーション）の検証排除**：今回の検索結果の一部に、(a) 共著者に Gary Gruenhage を加える誤り（arXiv 公式記録は Chen, Wang の 2 名のみ）、および (b) *Soft Computing* Vol. 23, no. 15 (2019), pp. 6005–6015 を掲載誌とする誤りが現れた。同巻号・ページを直接検索照合したところ、実際の掲載論文は D. Zhao, G. Ye, W. Liu, D. F. M. Torres による *"Some inequalities for interval-valued functions on time scales"* (2019) であり、Chen–Wang 論文とは無関係であることが確認された [確認済み]。さらに `arXiv:2608.21257` (2026) が $M_3 \implies M_1$ を未解決と扱っていることからも、Chen–Wang プレプリントは定着した解決とはみなされていない。
- **有力な反例候補の現状**（`Q-0005`, `Q-0007`, `Q-0011`, `Q-0012`, `Q-0016`, `Q-0017` の統合）：
  - $C_k(\mathbb{Q}, \mathbb{R})$（Nyikos; Reznichenko 2008）および $C_k(\mathbb{Q}, \{0, 1\})$（Reznichenko + `[L-0141]`）は非 $M_3$ のため候補から除外。
  - $C_k(\mathbb{P})$ 自体は Tamano (2008, *Topology Proc.* **32**, 277–290) により $M_1$ とされた旨が Gruenhage サーベイ Thm 7.3 に明記されている（ただし原論文 PDF 未閲覧の留保あり：`Q-0014`）。一方、**$C_k(\mathbb{P})$ が遺伝的 $M_1$ か・$\mu$-空間か**は依然未解決であり、**$C_k(\mathbb{P})$ の閉部分空間**や **Tamano (2022) 型中間位相 $C_{\mathcal{K}}(\mathbb{P})$** が関数空間方面の候補として残っている。
  - 一般構造的候補としては、(i) 非遺伝的 $M_1$（非 $\mu$・非 $M_0$）空間における孤立点補空間付き疎閉部分空間（`L-0109`, `L-0126`）、および (ii) 非遺伝的 $M_1$ 空間からの**非既約**な完全写像・境界コンパクト閉連続像であって像空間 $Y$ が非 $k$-空間であるもの（Borges–Lutzer 1974; Mizokami–Shimane 2000; `L-0161`）が候補領域となる。
- **無矛盾性／ZFC 独立性結果の状況** [確認済み（既知結果なし）]：
  - G. Gruenhage (2007, *Open Problems in Topology II* Ch. 15) および近年の検索範囲において、CH・$\diamondsuit$・MA・PFA・$V=L$ 等の付加公理下で $M_3 \implies M_1$ を肯定／否定する定理や、強制法による ZFC 相対無矛盾性・独立性結果は**確立されていない**（見つからなかった）。通常の集合論的位相空間論の未解決問題（Normal Moore Space 等）とは異なり、現在まで ZFC 独立性を示すモデル構成は知られていない。

---

### (2) Heath–Junnila (1981) Theorem 1 の原文照合（`ledger/proofs/L-0161.md` 主張 (4) 末尾）

- **対象文献の書誌** [確認済み]：
  - **R. W. Heath and H. J. K. Junnila**, *"Stratifiable spaces as subspaces and continuous images of $M_1$-spaces"*, *Proceedings of the American Mathematical Society*, Vol. **83**, No. 1 (September 1981), pp. 146–148.
  - DOI: `10.1090/S0002-9939-1981-0620862-2` / MR0620862 / Zbl 0476.54024 / AMS 公開ページ: `https://www.ams.org/journals/proc/1983-083-01/S0002-9939-1981-0620862-2/`（注：AMS URL パスに `1983-083-01` と入るが巻号・年は Vol. 83, 1981）。
- **ツールによる参照範囲の限界**：AMS 収録の原論文 PDF 本文自体は検索ツールから直接ダウンロード・目視閲覧できていない。一方、複数の信頼できる学術二次資料・引用文献（SciSpace, ResearchGate, `carmamaths.org`, `kyoto-u.ac.jp`, `arxiv.org`）で原文定理の文面と構成が確認できた。

#### 原文照合で [確認済み] の事項
1. **主定理の原文主張** [確認済み]：
   > **Theorem.** *Every stratifiable space is the image of an $M_1$-space under a perfect retraction.*
   （すべての層状空間は、ある $M_1$ 空間の完全レトラクションによる像である。）
   - 構成上、任意の層状空間 $X$ に対し、$X \times S$（$S = \{0\} \cup \{1/n : n \in \mathbb{N}\}$ で $X \times \{1/n\}$ の各点を孤立点としたもの）型の拡大空間 $Z$ を構成し、$Z$ が $M_1$ 空間であり、$X$ が $Z$ の閉部分空間（補空間 $Z \setminus X$ は孤立点のみ）として埋め込まれ、かつ完全レトラクション $r : Z \to X$ が存在することが示される [確認済み]。
2. **「完全像による $M_1$ 保存と主問題 $M_3 \implies M_1$ の同値性」の所在と成立** [確認済み]：
   - この同値性自体は論文中で上記主定理の直後に置かれた **Corollary** として述べられており、以下が互いに同値とされている [確認済み]：
     1. すべての層状空間は $M_1$ 空間である（$M_3 \implies M_1$）；
     2. $M_1$ 空間のすべての閉部分空間は $M_1$ 空間である；
     3. $M_1$ 空間の完全写像（perfect mapping）によるすべての像は $M_1$ 空間である。
     （※なお `(2) => (3)` の段では C. J. R. Borges and D. J. Lutzer (1974), *Lecture Notes in Math.* **375**, 34–40 の定理「全閉部分空間が $M_1$ な空間の完全像は $M_1$」が用いられる点も確認済み。）
   - したがって、`ledger/proofs/L-0161.md` 主張 (4) 末尾が述べている数学的内容（「完全像の $M_1$ 保存自体も主問題 $M_3 \implies M_1$ と同値である」）は、Heath–Junnila (1981) の結果と**内容的に完全に一致している** [確認済み]。

#### 原文照合で [要確認] のまま残る事項（引用表記上の精密な注意点）
1. **見出し番号の厳密な表記（`Theorem 1` か無番号 `Theorem` + `Corollary` か）** [要確認]：
   - 照合できた複数の引用文面では、主定理は無番号の **"Theorem"** と表記され、同値性の主張は直後の **"Corollary"** と表記されている（一部の二次要約のみ "Theorem 1" と呼ぶ）。`L-0161.md` 主張 (4) は `Thm 1` の名で「完全像の $M_1$ 保存と主問題 $M_3 \implies M_1$ の同値性」を括弧内引用しているが、正確には **Theorem（完全レトラクト表現）とその直後の Corollary（同値性）**（あるいは Thm + Cor）に相当する。原論文 PDF の組版上で本当に `THEOREM`（無番号）か `THEOREM 1` か、および `COROLLARY` 内の列挙項目数・順序の原文表記自体は PDF 未目視のため **[要確認]** である。
2. **分離公理の記載方法の原文表現** [要確認]：
   - Ceder (1961) / Borges (1966) の標準定義に沿い、Heath–Junnila (1981) でも $M_1$ 空間と層状空間（$M_3$ 空間）は**正則 $T_1$（$T_3$）空間**を前提としている（複数文献で一致 [確認済み]；なお `SPEC.md` §2.6 の $M_3$ 定義は $T_1$ + 層化であり `[L-0002]` より自動的に $T_3$ を含意するため差異はない）。ただし、論文冒頭で分離公理（"All spaces are regular $T_1$ / $T_3$" 等）を一括仮定しているか、各空間クラスの定義に暗黙に含めているかの原文文言自体は PDF 未閲覧のため **[要確認]** である。

---

## 現在の行き詰まりとの関係

1. **`L-0161.md`（主張 (4) 末尾）の検証・整理への直接適用**：
   - `L-0161.md` の未確認引用は、書誌・DOI（`10.1090/S0002-9939-1981-0620862-2`）および数学的内容（完全レトラクト表現定理とその Corollary としての「完全像の $M_1$ 保存 $\iff$ 閉部分空間の $M_1$ 保存 $\iff M_3 \implies M_1$」）が信頼できる複数二次情報源で**確認済み**となった。
   - ただし、(i) 正確なラベルは `Thm 1` 単独ではなく「Theorem（完全レトラクション存在）＋ Corollary（同値性）」と表記する方が原文引用と整合する可能性が高いこと（組版上の番号自体は PDF 未閲覧のため [要確認]）、および (ii) Strategy C の厳密な規約上、台帳で完全自己完結にする場合は `[L-0108]`（孤立点補空間を持つ $M_1$ への閉埋込）に完全レトラクション $r : Z \to X$ の存在を補題として追加証明することで、外部文献依存自体をゼロにできる点が明確になった。
2. **R13 以降の探索方針（`L-0109`, `L-0126`, `L-0127`, `L-0139`, `L-0146`, `L-0151`, `L-0155`, `L-0164` を出発点とする路線）への示唆**：
   - **ZFC 決着への障壁と有望領域**：最新の 2026 年文献（`arXiv:2608.21257`）でも $M_3 \implies M_1$ は未解決であり、Chen–Wang (2018) プレプリントの査読確定もなく、ZFC 独立性結果も知られていない。
   - **台帳固有の強みの確認**：`L-0126`（孤立点補空間の境界保存条件）、`L-0155`（$E_{\neg\mathrm{CP}}$ 閉分離）、`L-0164`（局所高々可算コンパクト／疎境界密度許容）の枠組みは、既存の Itō (1985)・Tamano (1989)・Mizokami–Shimane (2000/2008)・Lin–Lin (2013) にそのままの形では載っていない局所精密化であり、肯定路線では「$\sigma$-離散閉ネットワーク $\mathcal{N}$ の疎閉境界 $M = \operatorname{Bd}(N)$ 上での $E_{\neg\mathrm{CP}}$ 集積をどう抑えるか（あるいは $E_{\neg\mathrm{CP}}$ の位相構造が $M_3$ 空間でどのような制約を受けるか）」が未踏の本丸となる。逆に反例路線では、`E_{\neg\mathrm{CP}}` が非閉離散かつ非局所コンパクトに境界へ集積する非遺伝的 $M_1$ 空間（特に非 $\mu$・非 $M_0$ の閉部分空間や非 $k$-空間の非既約完全像）を標的とすべきことが文献的にも裏付けられた。

---

## 確認の度合い

- **Heath–Junnila (1981) の書誌情報（DOI `10.1090/S0002-9939-1981-0620862-2`, MR0620862, Zbl 0476.54024）、主定理の文面（"Every stratifiable space is the image of an $M_1$-space under a perfect retraction"）、補空間が孤立点のみの閉埋込構成、および Corollary における同値性（$M_3 \implies M_1 \iff$ 閉部分空間 $M_1 \iff$ 完全像 $M_1$）**：**[確認済み]**（確信度 **0.92**：AMS 書誌情報および複数の信頼できる学術DB・引用論文の一致に基づく）。
- **Heath–Junnila (1981) 原論文 PDF 内の正確な定理見出し表記（無番号 `Theorem` か `Theorem 1` か）、分離公理の原文文言、および Corollary の列挙項目番号**：**[要確認]**（確信度 **0.60**：AMS PDF 全文を直接閲覧できていないため）。
- **Chen & Wang (`arXiv:1809.03763`) が未査読プレプリントであり、検索要約上の *Soft Computing* 23(15) 6005–6015 掲載情報および共著者 Gruenhage 混入が誤記・誤帰属であること**：**[確認済み]**（確信度 **0.95**：arXiv 公式メタデータおよび *Soft Computing* 当該ページの実在論文照合による）。
- **I. M. Leibo (`arXiv:2608.21257`, 2026年8月) 等の最新文献状況、および `L-0126` 型境界保存条件・`E_{\neg\mathrm{CP}}` 分離条件と同型の最新論文や ZFC 独立性結果が調査範囲で見つからなかったこと**：**[確認済み／調査範囲では未発見]**（確信度 **0.85**：arXiv・zbMATH・AMS 等への検索範囲での結果であり、検索インデックス外の非公開論文・冊子体専門誌の未索引記事までは網羅できないという限界を含む）。
- **Itō (1984 / 1985)、Itō–Tamano (1983)、Tamano (1989, 2008, 2022)、Mizokami (2003, 2004)、Lin & Lin (2013) の書誌・主定理**：**[確認済み]**（確信度 **0.90**；一部原論文 PDF 細部は `Q-0001`〜`Q-0017` と同じく未閲覧）。
