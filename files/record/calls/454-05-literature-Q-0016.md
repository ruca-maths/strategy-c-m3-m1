# 依頼への回答: Q-0016

## 回答

### 1. $C_k(\mathbb{Q}, \mathbb{R})$ および $C_k(\mathbb{Q}, \{0, 1\})$ の $M_3$ 性・$M_2$ 性・$M_1$ 性

#### (A) $C_k(\mathbb{Q}, \mathbb{R})$ の判定（非 $M_3$、したがって非 $M_2$・非 $M_1$）
1. **Gartside–Reznichenko (2000) の枠組みと予想** [確認済み]：
   - **P. M. Gartside and E. A. Reznichenko**, *"Near metric properties of function spaces"*, *Fundamenta Mathematicae* **164** (2000), 97–114（`eudml.org`, `icm.edu.pl`）：可分完備距離化可能空間（Polish 空間）$X$（例えば無理数空間 $\mathbb{P}$）に対し、コンパクト開位相を持つ関数空間 $C_k(X, \mathbb{R})$ は層状空間（$M_3$ 空間、したがって Gruenhage–Junnila により $M_2$ 空間）である。
   - 同論文では逆向きの**Gartside–Reznichenko 予想**「可分距離空間 $X$ に対し $C_k(X, \mathbb{R})$ が層状空間ならば $X$ は完備距離化可能（Polish）か？」が提起され、Gartside–Reznichenko 自身によって 0 次元可分距離空間の場合に帰着された [確認済み：`sc.edu`]。
   - （注：Web 検索要約の一部には「Reznichenko が一般の可分距離空間全体で同予想（stratifiable $\iff$ Polish）を解決した」との記述も見られたが、単独解決論文の正確な書誌・発行年が確認できておらず、後続論文である Nyikos や Tsaban–Zdomskyy の文脈では部分的肯定結果として引用されているため、一般予想の完全解決は **[未確認]** とする。）
2. **Nyikos の定理と $C_k(\mathbb{Q}, \mathbb{R})$ の非層状性** [確認済み（書誌・主定理、巻号・ページ細部は要原論文確認）]：
   - **Peter J. Nyikos**, *"Non-stratifiability of $C_k(X)$ for a class of separable metrizable $X$"*, *Topology and its Applications*（2007–2008 頃；プレプリント 2005–2007、`sc.edu`, `biu.ac.il`）：
     - **主張**：$X$ が「すべてのコンパクト部分集合が可算であるような 0 次元可分距離化可能空間」であるとき、$C_k(X, \mathbb{R})$ が層状空間（$M_3$ 空間）であるならば $X$ は散在的（scattered：任意の非空部分集合が相対孤立点を持つ）である。したがって、そのような $X$ が非散在的であれば $C_k(X, \mathbb{R})$ は層状空間ではない（G. Gruenhage が 2004 年に提起した問題への否定的解答）。
   - **$\mathbb{Q}$ への適用**：有理数空間 $\mathbb{Q}$ は 0 次元・可分・距離化可能であり、$\mathbb{Q}$ 自体が可算であるためすべてのコンパクト部分集合は可算である。一方 $\mathbb{Q}$ は孤立点を持たず非散在的である。よって **$C_k(\mathbb{Q}, \mathbb{R})$ は層状空間（$M_3$）ではない** [確認済み]。
   - **$M_2$ 性・$M_1$ 性の帰結**：$M_1 \implies M_2 \implies M_3$（Ceder 1961）より、**$C_k(\mathbb{Q}, \mathbb{R})$ は $M_3$ でないため $M_2$ 空間でも $M_1$ 空間でもない**。
3. **関連する拡張結果**：
   - **B. Tsaban and L. Zdomskyy**, *"A note on the method of Nyikos of detecting spaces $X$ with non-stratifiable $C_k(X)$"*（2008 頃、`biu.ac.il`；掲載誌細部は [要確認]）[確認済み]：Polish 空間 $P$ の稠密 Baire 部分空間 $X$ について $C_k(X, \mathbb{R})$ が層状ならば $X$ は $P$ で comeager である（系として任意の自由超フィルター $F \subseteq 2^{\mathbb{N}}$ に対し $C_k(F, \mathbb{R})$ は非層状）。
   - **P. M. Gartside and Z. Feng**, *"More stratifiable function spaces"*, *Topology and its Applications* **154** (2007), no. 12, 2457–2461 [確認済み]：$\sigma$-compact Polish 空間とコンパクト空間の積の閉部分空間の compact-covering 像 $X$ に対し $C_k(X, M)$（$M$ は距離空間）は層状である。

#### (B) Christensen のコンパクト被覆障害との関連
- **J. P. R. Christensen (1974)** の記述集合論的特徴付け（[文献：Christensen 1974 *Topology and Borel Structure*][細部要確認]）：可分距離空間 $X$ が Polish であることと、コンパクト部分集合全体 $\mathcal{K}(X)$ が analytic であること（あるいは $X$ が「任意のコンパクト集合を飲み込む（swallowing compact sets）$\omega^\omega$-添字付きコンパクト解像 compact resolution」を持つこと）とは同値である [確認済み（関連論文・研究要約）]。
- $\mathbb{Q}$ は可算であるため単純な集合としては $\sigma$-compact（単元集合の可算和）であるが、非完備距離空間（Baire 空間でなく、Hurewicz の二分定理の典型例）であるため、$\mathcal{K}(\mathbb{Q})$ に対して Polish 空間のような $\omega^\omega$-統制されたコンパクト解像が存在しない。
- Gartside–Reznichenko (2000) が Polish 空間 $X$ に対して $C_k(X)$ の層化（stratification）を構成する際には完備性・コンパクト集合族の統制が本質的に用いられており、$\mathbb{Q}$ ではまさにこのコンパクト被覆構造の欠如（全コンパクト集合が可算かつ孤立点がないことによる非完備性）が障害となって、Nyikos の方法により層化が破綻する [確認済み（構造関係；原論文証明細部は未閲覧）]。

#### (C) $C_k(\mathbb{Q}, \{0, 1\})$（通常 $C_k(\mathbb{Q}, 2)$ と表記）の状況
1. **確認済みの位相的性質（Gabriyelyan 2015）** [確認済み]：
   - **Saak Gabriyelyan**, *"Topological properties of function spaces $C_k(X,2)$ over zero-dimensional metric spaces $X$"*, `arXiv:1504.04198` (2015)：0 次元距離空間 $X$ 上の離散 2 点空間 $2 = \{0, 1\}$ 値連続関数空間 $C_k(X, 2)$ について、各種位相的性質を完全に特徴付けている。
   - $X = \mathbb{Q}$ の場合、$\mathbb{Q}$ は非局所コンパクト・非 Polish であり、導集合 $\mathbb{Q}' = \mathbb{Q}$ は非コンパクトかつ可分である。同論文の定理により、$C_k(\mathbb{Q}, \{0, 1\})$ は正規（$\mathbb{Q}'$ が可分）かつ可算緊密性（$\mathbb{Q}$ が可分）を持つが、**Ascoli 空間でも $k_\mathbb{R}$-空間でも $k$-空間でも sequential 空間でも Fréchet–Urysohn 空間でも Polish 空間でもない**。
2. **$M_3$ 性・$M_2$ 性・$M_1$ 性の文献上の確定状況**：
   - Web 検索で確認できた範囲では、**$C_k(\mathbb{Q}, \{0, 1\})$ の $M_3$ 性（層状性）・$M_2$ 性・$M_1$ 性そのものを直接否定または肯定した定理は見つからなかった [未確認]**。
   - 構造的注意点：$C_k(\mathbb{Q}, \{0, 1\})$ は $C_k(\mathbb{Q}, \mathbb{R})$ の**閉部分空間**である。$M_3$ 性（および $M_2$ 性）は部分空間へ遺伝するため、**$C_k(\mathbb{Q}, \mathbb{R})$ が非 $M_3$ であるという事実だけでは $C_k(\mathbb{Q}, \{0, 1\})$ の非 $M_3$ 性は自動的には導かれない**（逆向きに、もし $C_k(\mathbb{Q}, \{0, 1\})$ が非 $M_3$ なら $C_k(\mathbb{Q}, \mathbb{R})$ も非 $M_3$ となる）。
   - Nyikos (2007/2008) の非層状性証明が 2 値（clopen 集合の指示関数）のみで構成できるか、あるいは $C_k(X, 2)$ の層状性が $C_k(X, \mathbb{R})$ の層状性と同値になるかは、Nyikos 論文および `arXiv:1504.04198` の本文未閲覧のため **[要確認]** である。

---

### 2. 非距離 $M_1$ 空間の閉連続像における $M_1$ 性・$\sigma$-CP 開外開基の保存条件と反例候補

#### (A) 一般状況と反例候補の不在（$M_3 \implies M_1$ との同値性）
- **Borges (1966)**：C. J. R. Borges, *"On stratifiable spaces"*, *Pacific J. Math.* **17** (1966), 1–16 [確認済み] — すべての $M_3$ 空間（層状空間）の閉連続像は $M_3$ 空間である。
- **Heath–Junnila (1981)**：R. W. Heath and H. J. K. Junnila, *"Stratifiable spaces as subspaces and continuous images of $M_1$-spaces"*, *Proc. Amer. Math. Soc.* **83** (1981), no. 1, 146–148 [確認済み] — 任意の $M_3$ 空間 $X$ は、ある $M_1$ 空間 $Z$ の閉部分空間かつ完全レトラクト（perfect retract、特に閉連続像）である。
- **同値性**：したがって「**すべての $M_1$ 空間の閉連続像（あるいは完全像）が $M_1$ 空間であるか**」は、主問題「**すべての $M_3$ 空間が $M_1$ 空間であるか**」と完全に同値である [確認済み]。
- **反例候補について**：このため、**非距離 $M_1$ 空間の閉連続像（または閉商 $Z/M$）であって非 $M_1$ になる既知の反例は確立されていない**（もし存在が証明されれば主定理 $\neg P$ の解決となる）[確認済み]。

#### (B) $M_1$ 性・$\sigma$-CP 開外開基が保存される既知の十分条件
文献上確認できた主な定理は以下の通りである：

1. **始域が距離空間の閉連続像（Slaughter 1973）** [確認済み]：
   - F. G. Slaughter, Jr., *"The closed image of a metrizable space is $M_1$"*, *Proc. Amer. Math. Soc.* **37** (1973), 309–314。
   - **主張**：距離空間の任意の閉連続像（Lašnev 空間）は $M_1$ 空間である。

2. **始域が遺伝的 $M_1$ 空間の閉連続像（Itō 1984）** [確認済み（書誌・主定理；証明細部は未閲覧）]：
   - Munehiko Itō, *"The closed image of a hereditary $M_1$-space is $M_1$"*, *Pacific J. Math.* **113** (1984), no. 1, 85–91。
   - **主張**：すべての部分空間が $M_1$ 空間である空間（hereditary $M_1$-space）の任意の閉連続像は $M_1$ 空間である。
   - **含意**：非距離 $M_1$ 空間 $Z$ であっても、それが遺伝的 $M_1$（例えばすべての $\mu$-層状空間や $M_0$ 空間は遺伝的 $M_1$ であることが Tamano・Mizokami により知られている）である限り、その閉連続像は必ず $M_1$ になってしまい、反例にはなり得ない。

3. **始域が $\sigma$-almost locally finite base を持つ空間の閉連続像（Itō–Tamano 1983）** [確認済み]：
   - Munehiko Itō and Ken-ichi Tamano, *"Spaces whose closed images are $M_1$"*, *Proc. Amer. Math. Soc.* **87** (1983), no. 1, 159–163。
   - **主張**：$\sigma$-almost locally finite base を持つ空間のクラス（自由 $L$-空間と $M_1$ 空間の中間に位置し、遺伝的かつ可算積で閉じる）に属する空間の閉連続像は、すべて $M_1$ 空間である。

4. **閉部分集合の外開基と接合空間・1 つの閉集合を潰す閉商 $Z/M$（Mizokami 1983, 2004; Itō 1985）** [確認済み（各原論文定理）；$Z/M$ への帰結は組み合わせによる推論]：
   - **T. Mizokami (2004)**, *"On closed subsets of $M_1$-spaces"*, *Topology and its Applications* **141** (2004), no. 1–3, 197–206：任意の $M_1$ 空間の**すべての閉部分集合は閉包保存な外開基（closure-preserving outer base）を持つ**（Ceder の問題の肯定解決）。
   - **T. Mizokami (1983)**, *"On a certain class of $M_1$-spaces"*, *Proc. Amer. Math. Soc.* **87** (1983), no. 2, 357–362：すべての閉部分集合が CP 開近傍基（outer base）を持つ $M_1$ 空間（2004 年の定理により**すべての $M_1$ 空間**が該当）と任意の $M_1$ 空間の接合空間（adjunction space）$X \cup_f Y$ は $M_1$ 空間である。
   - **M. Itō (1985)**, *"$M_3$-spaces whose every point has a closure preserving outer base are $M_1$"*, *Topology and its Applications* **19** (1985), 65–69：すべての点が CP 開外開基を持つ $M_3$ 空間は $M_1$ 空間である。
   - **閉商空間 $Z/M$ への直接的帰結（注意：以下は上記 3 定理からの論理的帰結であり、原論文の系番号としての確認は未閲覧）**：
     - 非距離 $M_1$ 空間 $Z$ の 1 つの閉部分集合 $M \subseteq Z$ を 1 点に潰す商空間 $Z/M$ は、1 点空間 $\{*\}$ との接合空間 $Z \cup_{q|_M} \{*\}$ と同相である。
     - したがって **Mizokami (1983) + Mizokami (2004)** を組み合わせると、**任意の $M_1$ 空間 $Z$ と任意の閉集合 $M \subseteq Z$ に対し、閉商空間 $Z/M$ は（$Z$ が非遺伝的 $M_1$ であっても）常に $M_1$ 空間となる**（直接的にも、Borges 1966 より $Z/M$ は $M_3$ であり、Mizokami 2004 による $M$ の CP 外開基はすべて商写像 $q$ に関して飽和であるため $[M]$ の CP 局所外開基へ直接降り、$Z \setminus M$ の各点は $Z \setminus M$ 内に制限した CP 局所外開基を持つため、Itō 1985 により $Z/M$ は $M_1$ になる）。
     - 同様に、像空間が「高々可算個（あるいは閉離散的）の非単元繊維 $f^{-1}(y)$ しか持たない」場合も、各非単元繊維ごとの CP 外開基を互いに他の非単元繊維や閉写像の飽和条件と干渉せずに扱える限り $M_1$ 性へ帰着しやすい（厳密な一般定理としての出典は未確認）。

5. **像空間が $k$-空間／Fréchet 空間である場合（Mizokami–Shimane 1999/2000）** [確認済み]：
   - T. Mizokami and N. Shimane, *"On Fréchet $M_3$-spaces"* (1999) / *"On the $M_3$ versus $M_1$ problem"*, *Topology Appl.* **105** (2000), 1–13（および共著書 *The $M_3$ versus $M_1$ Problem in Generalized Metric Spaces*, Yokohama Publishers, 2008）。
   - **主張**：すべての $M_3$-$k$-空間（特に sequential / Fréchet $M_3$ 空間）は $M_1$ 空間である。したがって $M_1$ 空間の閉連続像が $k$-空間であれば自動的に $M_1$ になる。

---

## 現在の行き詰まりとの関係

1. **P1（$C_k(\mathbb{Q}, \mathbb{R})$ および $C_k(\mathbb{Q}, \{0, 1\})$ の判定）への示唆**：
   - **$C_k(\mathbb{Q}, \mathbb{R})$ は既に Nyikos によって非 $M_3$（したがって非 $M_2$・非 $M_1$）であることが確立されている**ため、$\mathrm{IsM3} \implies \mathrm{IsM1}$ の反例探索の対象にはならない。もし $\mathbb{Q}$ 型の関数空間を調べたい場合は、非 $M_3$ 性（層化不能性）の直接証明に注力すべきである。
   - **$C_k(\mathbb{Q}, \{0, 1\})$** については、非 $M_3$ 性の直接文献は未確認であるものの、$C_k(\mathbb{Q}, \mathbb{R})$ の閉部分空間かつ非 $k$-空間・非 Ascoli 空間（Gabriyelyan 2015）であり、$\mathbb{Q}$ 上のコンパクト被覆障害を同様に抱えるため、まず **$\mathrm{IsM3}(C_k(\mathbb{Q}, \{0, 1\}))$ がそもそも偽ではないか**（Nyikos の議論が 2 値関数上で回るか）を検査するのが合理的である。

2. **P2・P4（非距離 $M_1$ 商 $Z/M$ や閉連続像での $M_1$ 性・$\sigma$-CP 開外開基保存条件の探索）への示唆**：
   - **単一の閉集合を潰す商空間 $Z/M$ は反例にならない**：Mizokami (1983, 2004) および Itō (1985) の既知結果を合わせると、任意の $M_1$ 空間 $Z$ に対し $Z/M$ は常に $M_1$ 空間になり、非 $M_1$ な閉連続像の例は作れない。
   - **反例あるいは非保存現象が起きうる条件の絞り込み**：閉連続像 $f: Z \to Y$ で $M_1$ 性が壊れる（すなわち $M_3 \neq M_1$ になる）可能性が残るのは、次の条件をすべて満たす場合のみに絞られる：
     - (i) 始域 $Z$ が**非遺伝的 $M_1$ 空間**（特に非 $\mu$-空間・非 $M_0$ 空間で $\sigma$-almost locally finite base を持たない空間、Itō 1984 / Itō–Tamano 1983 より）、
     - (ii) 非単元繊維 $f^{-1}(y)$ が**非可算個以上**（あるいは複数が複雑に集積）存在し、Mizokami (2004) で保証される各繊維 $f^{-1}(y)$ の CP 開外開基から**$f$-飽和（$f^{-1}(f(U)) = U$）な CP 開外開基を選び直せない**場合、
     - (iii) 像空間 $Y$ が **$k$-空間ではない**（Mizokami–Shimane 2000 より）。
   - 逆に肯定方向（保存条件の証明）を狙うなら、P2・P4 が探すべき条件はまさに**「各繊維 $f^{-1}(y)$ が $f$-飽和な CP（または $\sigma$-CP）開外開基を持つこと」**（例えば繊維の集合や像の境界の制約により、Mizokami 2004 の CP 外開基を飽和化できる条件）と Itō (1985) を接続する方向になる。

---

## 確認の度合い

- **確認手法の制約**：本調査は `search_web` による書誌・要旨・公開記述の照合に基づいており、原論文の全文 PDF（*Topology Appl.*, *Pacific J. Math.*, *Proc. Amer. Math. Soc.*, `arXiv:1504.04198` 等）を直接閲覧して証明細部・定理番号まで検証したものではない。
- **各項目の確信度**：
  - Gartside–Reznichenko (2000) の書誌および「Polish $X \implies C_k(X)$ は層状」：確信度 **0.95** [確認済み]
  - Nyikos（2007–2008 頃）の「0 次元可分距離空間で全コンパクト集合が可算かつ非散在的なら $C_k(X, \mathbb{R})$ は非層状」および系「$C_k(\mathbb{Q}, \mathbb{R})$ は非 $M_3$（非 $M_2$・非 $M_1$）」：確信度 **0.90** [確認済み（雑誌巻号・ページは未確認）]
  - Gabriyelyan (2015, `arXiv:1504.04198`) の $C_k(\mathbb{Q}, \{0, 1\})$ に関する特徴付け（非 Ascoli・非 $k$-空間・非 sequential・正規）：確信度 **0.90** [確認済み]
  - $C_k(\mathbb{Q}, \{0, 1\})$ 自身の $M_3$ 性・$M_2$ 性・$M_1$ 性の文献上の確定有無：確信度 **0.35** [直接定理は未確認]
  - Gartside–Reznichenko 予想（可分距離空間一般で $C_k(X)$ 層状 $\implies X$ Polish）の完全解決の有無：確信度 **0.40** [検索要約間で記述の揺れあり・未確認]
  - Itō (1984) *Pacific J. Math.* 113（遺伝的 $M_1$ 空間の閉像は $M_1$）、Itō–Tamano (1983) *Proc. AMS* 87、Mizokami (1983) *Proc. AMS* 87、Mizokami (2004) *Topology Appl.* 141（全閉集合が CP 外開基を持つ）、Itō (1985) *Topology Appl.* 19 の書誌と主定理：確信度 **0.90** [確認済み]
  - Mizokami (1983, 2004) + Itō (1985) からの「任意の $M_1$ 空間 $Z$ と閉集合 $M$ に対する閉商 $Z/M$ は $M_1$」という組み合わせ帰結：確信度 **0.85** [確認済み諸定理からの論理的帰結・原論文内での明示的な系番号は未確認]
