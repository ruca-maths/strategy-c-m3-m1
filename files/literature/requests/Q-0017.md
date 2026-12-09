# 依頼への回答: Q-0017

## 回答

### 1. $C_k(\mathbb{Q}, \{0, 1\})$・$C_k(\mathbb{Q}, \mathbb{R})$ の $M_3$ 性（条件 `(*)`）・$M_1$ 性に関する既知の結果

#### (A) Gartside–Reznichenko (2000) と 0 次元帰着・条件 `(*)` の文献的背景
1. **Polish 空間の場合の肯定結果と $M_0$ 性** [確認済み]：
   - **P. M. Gartside and E. A. Reznichenko**, *"Near metric properties of function spaces"*, *Fund. Math.* **164** (2000), 97–114（`eudml.org`, `icm.edu.pl`）：Polish 空間（可分完備距離化可能空間）$X$ に対し $C_k(X, \mathbb{R})$ は層状空間（$M_3$ 空間）である。さらに Polish 空間 $P$ に対し $C_k(P, 2)$（$2 = \{0, 1\}$ は離散位相）は **$M_0$ 空間**（clopen 集合からなる $\sigma$-閉包保存開基を持つ空間、したがって $M_1$ 空間）となることが示されている [確認済み：`kyoto-u.ac.jp`]。
2. **Lemma 29 と組合せ被覆条件 `(*)` との関係** [確認済み（骨格）／細部 [要確認]]：
   - 同論文の **Lemma 29**（およびそれに続く **B. Tsaban and L. Zdomskyy**, *"A note on the method of Nyikos of detecting spaces $X$ with non-stratifiable $C_k(X)$"*, *Topology Appl.* (2011) [確認済み：`biu.ac.il`]）では、0 次元可分距離空間 $X$ 上の clopen 集合族 $\mathcal{O}^*(X)$ とコンパクト集合族 $\mathcal{K}^*(X)$ の間の写像・被覆条件を通じて、$C_k(X, \mathbb{R})$ と $C_k(X, \{0, 1\})$ の層状性（$0$ における cushioned local pairbase の存在）を結び付ける枠組みが与えられている [確認済み：`icm.edu.pl`, `biu.ac.il`；Lemma 29 の正確な原文・同値範囲の細部は原論文 PDF 未閲覧のため [要確認]]。
   - したがって、台帳の `[L-0141]`（`(a) Proj.IsM3(C_k(X, ℝ)) ⇔ (b) Proj.IsM3(C_k(X, {0, 1})) ⇔ (c) 条件 (*)`）は、文献上の Gartside–Reznichenko (2000) の 0 次元帰着および Tsaban–Zdomskyy の $\mathcal{O}^*(X), \mathcal{K}^*(X)$ 定式化と完全に整合する。

#### (B) $C_k(\mathbb{Q}, \mathbb{R})$ の非 $M_3$ 性（Nyikos・Reznichenko）および Christensen 障害
1. **Nyikos の定理による $C_k(\mathbb{Q}, \mathbb{R})$ の非層状性** [確認済み（定理と $\mathbb{Q}$ への適用）／巻号ページ [要確認]]：
   - **P. J. Nyikos**, *"Non-stratifiability of $C_k(X)$ for a class of separable metrizable $X$"*, *Topology Appl.*（プレプリント `sc.edu`）：0 次元可分距離空間 $X$ において**すべてのコンパクト部分集合が可算**であるとき、$C_k(X, \mathbb{R})$ が層状（$M_3$）空間であることと $X$ が散在的（scattered）であることは同値である。
   - $\mathbb{Q}$ は可算で全コンパクト部分集合が可算であり、かつ孤立点を持たない（非散在的）ため、**$C_k(\mathbb{Q}, \mathbb{R})$ は $M_3$ 空間ではない**（G. Gruenhage 2004 の問題への否定的解答）。したがって $M_1 \implies M_2 \implies M_3$ により非 $M_2$ かつ非 $M_1$ である [確認済み]。
2. **Reznichenko (2008) による Gartside–Reznichenko 予想の決着** [確認済み（書誌・二次文献での主張）／原論文証明細部 [要確認]]：
   - **E. A. Reznichenko**, *"Stratifiability of $C_k(X)$ for a class of separable metrizable $X$"*, *Topology Appl.* **155** (2008), no. 17/18, 2060–2062（`msu.ru`, `chnu.edu.ua`）：可分距離空間 $X$ について、**$C_k(X, \mathbb{R})$ が層状（$M_3$）空間 $\iff X$ が完備距離化可能（Polish）** であることを示したとされる（`auburn.edu`, `sc.edu` の言及）[確認済み；原論文 PDF の証明範囲の細部は [要確認]]。
3. **Christensen (1974) のコンパクト被覆（Tukey 支配）障害** [確認済み（関連論文での引用）／原著細部 [要確認]]：
   - **J. P. R. Christensen**, *Topology and Borel Structure* (1974) による特徴付け：可分距離空間 $X$ が Polish であることと、コンパクト部分集合の包含順序 poset $(\mathcal{K}(X), \subseteq)$ が $\omega^\omega$ に Tukey 支配されること（$\mathcal{K}(X) \le_T \omega^\omega$、すなわち $\omega^\omega$-添字付きコンパクト解像を持つこと）とは同値である [確認済み：`arxiv.org`, `uns.ac.rs`]。
   - $\mathbb{Q}$ は単純な点集合の和としては $\sigma$-compact だが非 Polish であるため $\mathcal{K}(\mathbb{Q}) \not\le_T \omega^\omega$ であり、可算個の添字 $\mathcal{K}_n$ と写像 $\varphi_n, \Phi_n$ でコンパクト集合と開・clopen 近傍を同時に統制しようとすると、まさにこのコンパクト解像の欠如（および Nyikos の非散在性障害）に突き当たる。

#### (C) $C_k(\mathbb{Q}, \{0, 1\})$ の $M_3$ 性・条件 `(*)`・$M_1$ 性への帰結
- **文献単独での状況**：**S. Gabriyelyan**, *"Topological properties of function spaces $C_k(X, 2)$ over zero-dimensional metric spaces $X$"*, `arXiv:1504.04198` (2015) [確認済み] により、$C_k(\mathbb{Q}, \{0, 1\})$ は正規かつ可算緊密性を持つが、Ascoli 空間・$k_\mathbb{R}$-空間・$k$-空間・sequential・Fréchet–Urysohn・Polish 空間のいずれでもないことが確定している。一方、$C_k(\mathbb{Q}, \{0, 1\})$ 単独を主語にして「非 $M_3$」と明言した直接の文献定理は、今回の検索範囲では独立には見つからなかった [未確認]。
- **既知結果 + 台帳 `[L-0141]` からの帰結**：Gartside–Reznichenko (2000, Lemma 29) の 0 次元帰着および台帳確定済みの **`[L-0141]`**（$\mathbb{Q}, Q_0, Q_1$ を含む非空 0 次元可分距離空間に対し `Proj.IsM3(C_k(X, ℝ)) ⇔ Proj.IsM3(C_k(X, {0, 1})) ⇔ 条件 (*)`）を上記の **Nyikos / Reznichenko (2008)** と合わせると、**$C_k(\mathbb{Q}, \{0, 1\})$ も非 $M_3$ 空間であり、`[L-0141]` の条件 `(*)` は $\mathbb{Q}$（および非完備な $Q_0, Q_1$）上で不成立である**ことが数学的に強く帰結する（したがって $C_k(\mathbb{Q}, \{0, 1\})$ も非 $M_2$・非 $M_1$ であり、`Proj.IsM3 ∧ ¬Proj.IsM1` の反例にはならない）。

---

### 2. 非距離 $M_1$ 空間の有限対一閉連続像（$Y_{\ge 2}$ 非閉離散）・完全写像における $M_1$ 性・$\sigma$-CP 開外開基の保存

#### (A) 一般の完全写像・有限対一閉連続像における全体像（既知の反例も一般肯定定理も未確立）
1. **主問題との同値性（一般定理の不在）** [確認済み]：
   - **Borges (1966)**（*Pacific J. Math.* **17**, 1–16）：すべての $M_3$ 空間の閉連続像（とくに完全像・有限対一閉連続像）は $M_3$ 空間である [確認済み]。
   - **Heath–Junnila (1981)**（*Proc. Amer. Math. Soc.* **83**, 146–148）：任意の $M_3$ 空間は、ある $M_1$ 空間の閉部分空間かつ **perfect retraction（完全レトラクション：閉連続で繊維がコンパクトな全射）** の像である [確認済み]。
   - したがって「**$M_1$ 空間の任意の完全像（perfect image）は $M_1$ か？**」（および「任意の閉連続像は $M_1$ か？」）という問いは主問題 $M_3 \implies M_1$ と同値であり [確認済み：`kyoto-u.ac.jp`]、非距離 $M_1$ 空間の完全像または有限対一閉連続像で非 $M_1$ になる**査読確定した反例構成は存在しない**（なお Chen & Wang, `arXiv:1809.03763` (2018) は一般の非 $M_1$ 層状空間を主張しているが、査読出版・独立検証は未確認）。
2. **$Y_{\ge 2}$ 非閉離散の有限対一閉連続像に特化した一般肯定定理の有無**：
   - Web 検索で確認できた範囲では、**「一般の（非遺伝的）$M_1$ 空間の有限対一閉連続写像 $f : Z \to Y$ において、非単元繊維集合 $Y_{\ge 2}$ に閉離散性を仮定せずに $M_1$ 性または $\sigma$-CP 開外開基が保存される」と述べる無条件の肯定定理は見つからなかった [未確認]**。

#### (B) 完全写像・閉連続写像で $M_1$ 性・$\sigma$-CP 開外開基が保存される既知の肯定定理群
今回の調査で新たに確認できた Borges–Lutzer (1974) の定理を含め、関連する主要定理は以下の通り：

1. **既約完全写像による保存（Borges–Lutzer 1974）** [確認済み（書誌・主定理）／証明細部 [要確認]]：
   - **C. R. Borges and D. J. Lutzer**, *"Characterizations and mappings of $M_i$ spaces"*, *Topology Conference (VPI & SU, 1973)*, *Lecture Notes in Math.* **375**, Springer, Berlin (1974), 34–40（`wm.edu`, `arxiv.org`）。
   - **主張**：**$M_1$ 空間の任意の既約完全像（irreducible perfect image）は $M_1$ 空間である**（ここで「既約（irreducible）」とは、任意の真の閉部分集合 $F \subsetneq Z$ に対し $f(F) \subsetneq Y$ となること）。
   - **注意**：有限対一閉連続全射は自動的に完全写像（繊維が有限でコンパクト）であるため、もし写像 $f : Z \to Y$ が既約であれば（あるいは既約な閉部分集合 $F \subseteq Z$ 上の $M_1$ 性へ帰着できれば）、$Y_{\ge 2}$ が閉離散でなくても像 $Y$ は必ず $M_1$ になる。逆に反例あるいは非保存の可能性があるのは**本質的に非既約な（例：正則閉集合・内点を持つ閉集合を重複させて潰す）完全写像・有限対一閉連続写像**に限られる。

2. **閉部分空間がすべて $M_1$／遺伝的 $M_1$ 空間からの完全写像・閉連続写像（Borges–Lutzer 1974; Itō 1984; Itō–Tamano 1983）** [確認済み]：
   - **Borges–Lutzer (1974)**：始域 $Z$ のすべての閉部分空間が $M_1$ 空間であるならば、$Z$ の任意の**完全像**（とくに任意の有限対一閉連続像）は $M_1$ 空間である [確認済み：`scispace.com` 引用]。
   - **M. Itō (1984)**, *"The closed image of a hereditary $M_1$-space is $M_1$"*, *Pacific J. Math.* **113** (1984), no. 1, 85–91（`projecteuclid.org`）：始域が遺伝的 $M_1$ 空間であれば、任意の閉連続像が $M_1$ 空間になる。
   - **M. Itō and K. Tamano (1983)**, *"Spaces whose closed images are $M_1$"*, *Proc. Amer. Math. Soc.* **87** (1983), no. 1, 159–163：$\sigma$-almost locally finite base を持つ空間（自由 $L$-空間等）の任意の閉連続像は $M_1$ 空間になる。
   - **$M_0$ 空間の完全像・層状 $\mu$-空間**（Tamano / Mizokami / Junnila）：層状 $\mu$-空間は $M_0$ 空間の完全像として特徴付けられ、かつ遺伝的 $M_1$ 空間であるため、その完全像・閉連続像も $M_1$ となる [確認済み：`kyoto-u.ac.jp`, `arxiv.org`]。

3. **繊維の $\sigma$-CP 外開基と点ごとの CP 外開基還元（Mizokami 1983, 2004; Itō 1985; Mizokami–Shimane 2000）** [確認済み]：
   - **T. Mizokami (2004)**, *"On closed subsets of $M_1$-spaces"*, *Topology Appl.* **141** (2004), 197–206：任意の $M_1$ 空間の**すべての閉部分集合**は CP 開外開基を持つ（Ceder の問題の肯定解決；`arXiv:math/0312457` でも議論）。
   - **M. Itō (1985)**, *"$M_3$-spaces whose every point has a closure preserving outer base are $M_1$"*, *Topology Appl.* **19** (1985), 65–69：$M_3$ 空間の全点が CP 開外開基を持てば $M_1$ 空間である。
   - **T. Mizokami and N. Shimane (2000)**, *"On the $M_3$ versus $M_1$ problem"*, *Topology Appl.* **105** (2000), 1–13：像空間 $Y$ が $k$-空間（とくに Fréchet / sequential）であれば、$M_3$ 空間（したがって $M_1$ 空間の任意の閉連続像）は自動的に $M_1$ になる。
   - **T. Mizokami (1983)**, *"On a certain class of $M_1$-spaces"*, *Proc. Amer. Math. Soc.* **87** (1983), no. 2, 357–362（発行年は [要確認]）：すべての閉部分集合が CP 外開基を持つ $M_1$ 空間と $M_1$ 空間の接合空間 $X \cup_f Y$ は $M_1$ 空間になる。

---

## 現在の行き詰まりとの関係

1. **R11-P1（`L-0141` 条件 `(*)` による $C_k(\mathbb{Q}, \{0, 1\})$ の決着集中）への直接的指針**：
   - Reznichenko (2008) および Nyikos (2007/2008) により $C_k(\mathbb{Q}, \mathbb{R})$ が非 $M_3$ であることは既に確立しており、しかも **`[L-0141]`** 自身が `Proj.IsM3(C_k(X, ℝ)) ⇔ Proj.IsM3(C_k(X, {0, 1})) ⇔ 条件 (*)` を台帳確定させているため、**$\mathbb{Q}$（および $Q_0, Q_1$）上で条件 `(*)` が成立する見込みはほぼゼロであり、$C_k(\mathbb{Q}, \{0, 1\})$ は `Proj.IsM3 ∧ ¬Proj.IsM1` の反例にはならない**。
   - したがって P1 では、条件 `(*)` を肯定証明しようと試みるのではなく、**Nyikos の方法（$\mathbb{Q}$ の非散在性と全コンパクト集合の可算性／任意の可算分割 $\mathcal{K}^*(\mathbb{Q}) = \bigcup_{n \in \mathbb{N}} \mathcal{K}_n$ に対する対角線的構成）を用いて条件 `(*)` の否定を直接証明し、`¬ Proj.IsM3(C_k(ℚ, {0, 1}))` を確定して速やかに撤退・終了基準を満たす**のが最も合理的である。

2. **R11-P2（反例探索）および R11-P4（非離散 $Y_{\ge 2}$ 有限対一閉連続像・完全写像の $M_1$ 保存）への指針**：
   - **既約性・遺伝的 $M_1$ 性の罠の回避**：
     - `[L-0143]`(2) により第一可算 $M_2$（＝第一可算 $M_1$）空間は**遺伝的 $M_1$** であり、したがって Borges–Lutzer (1974) および Itō (1984) により、その**任意の閉連続像（$Y_{\ge 2}$ が非閉離散でも）および完全像は必ず $M_1$ になる**。よって R11-P2 の反例探索（および非自明な現象の探索）では、始域 $Z$ が必ず**非第一可算かつ非遺伝的 $M_1$（とくに非 $M_0$・非 $\mu$-層状）**でなければならない。
     - さらに **Borges–Lutzer (1974) の既約完全像定理**により、**既約**な有限対一閉連続写像・完全写像では常に $M_1$ 性が保存される。したがって：
       - **P2（反例側）**：有限対一閉連続像や完全像で非 $M_1$ を狙う場合、写像は**非既約**（たとえば正則閉部分集合・内点を持つ閉集合同士や非第一可算点近傍の非自明な貼り合わせで、既約閉部分集合への制限ができないもの）かつ $Y$ が非 $k$-空間（Mizokami–Shimane 2000）になるように設計する必要がある。
       - **P4（肯定・保存定理側）**：非離散 $Y_{\ge 2}$ における有限対一閉連続像 $f : Z \to Y$ の $M_1$ 保存を証明する路線では、(i) 閉集合 $F \subseteq Z$ を適切に選んで $f|_F$ を**既約完全写像**にし、$F$ の $M_1$ 性から Borges–Lutzer (1974) によって $Y$ の $M_1$ 性を得る方向（あるいは `L-0139`(2) のような疎閉境界保存への帰着）、または (ii) 各有限繊維 $f^{-1}(y)$ に対して Mizokami (2004) で保証される CP 開外開基（あるいは `L-0140` の飽和外開基条件）を $f$-飽和化して Itō (1985) に渡す十分条件（例：$Y_{\ge 2}$ が $\sigma$-閉離散・可算閉集合の可算和・あるいは $f$ の閉飽和性条件）を定式化する方向が有効である。

---

## 確認の度合い

- **確認手法の制約**：本回答は `search_web` による書誌・要旨・二次文献（`eudml.org`, `icm.edu.pl`, `projecteuclid.org`, `msu.ru`, `sc.edu`, `biu.ac.il`, `auburn.edu`, `kyoto-u.ac.jp`, `arxiv.org` 等）およびワークスペース内の `ledger/ledger.jsonl` の照合に基づくものであり、各論文の全文 PDF 内の細部証明・定理番号までは直接閲覧していない。
- **各項目の確信度**：
  - Gartside–Reznichenko (2000) の書誌、Lemma 29 による 0 次元帰着枠組み、および Polish $P$ に対する $C_k(P, 2)$ の $M_0$ 性：確信度 **0.90** [確認済み（Lemma 29 の正確な原文・条件範囲は [要確認]）]
  - Nyikos (2007/2008 頃) の「全コンパクト集合が可算な非散在的 0 次元可分距離空間で $C_k(X, \mathbb{R})$ 非層状」および $C_k(\mathbb{Q}, \mathbb{R})$ 非 $M_3$：確信度 **0.90** [確認済み（雑誌巻号は [要確認]）]
  - Reznichenko (2008, *Topology Appl.* 155, 2060–2062) の書誌、および可分距離空間 $X$ に対する $C_k(X, \mathbb{R})$ 層状 $\iff X$ Polish の解決：確信度 **0.85** [確認済み（書誌は `msu.ru` で確認、定理の全称範囲・証明細部は二次文献依拠のため [要確認]）]
  - Gabriyelyan (2015, `arXiv:1504.04198`) による $C_k(\mathbb{Q}, \{0, 1\})$ の非 $k$-空間・非 Ascoli・正規等の特徴付け：確信度 **0.90** [確認済み]
  - $C_k(\mathbb{Q}, \{0, 1\})$ 単独の非 $M_3$ 性を明言した独立文献の不存在（ただし `L-0141` ＋ Nyikos/Reznichenko より非 $M_3$ が帰結する点）：確信度 **0.85** [文献単独は未確認・台帳 `L-0141` との統合帰結]
  - Borges–Lutzer (1974, *LNM* 375, 34–40) の書誌および「$M_1$ 空間の既約完全像は $M_1$」「全閉部分空間が $M_1$ な空間の完全像は $M_1$」：確信度 **0.90** [確認済み（証明細部は [要確認]）]
  - Borges (1966)、Heath–Junnila (1981)、Itō–Tamano (1983)、Itō (1984, 1985)、Mizokami (2004, `math/0312457`)、Mizokami–Shimane (2000) の各結果、および「一般の $M_1$ 空間の完全像が $M_1$ か」と $M_3 \implies M_1$ の同値性：確信度 **0.92** [確認済み]
  - 「非遺伝的 $M_1$ 空間の一般（非既約・$Y_{\ge 2}$ 非閉離散）の有限対一閉連続像で $M_1$ 性・$\sigma$-CP 開外開基が必ず保存される」という独立肯定定理および確立済み反例構成が文献に見当たらないこと：確信度 **0.80** [未確認（一般の完全像保存自体が未解決主問題と同値であることから整合的）]