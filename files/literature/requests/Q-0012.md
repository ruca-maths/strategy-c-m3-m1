<依頼への回答: Q-0012>
# 文献調査レポート：Q-0012

## 回答

### 1. Heath–Junnila (1981) 以降の $M_1$ 空間の閉部分空間問題（hereditary $M_1$ / closed subspaces of $M_1$-spaces）

#### 1.1 問題の構造的枠組み（Heath–Junnila 1981 と Gruenhage サーベイ）
* **Heath–Junnila の定理（1981）** [確認済み]：
  R. W. Heath and H. J. K. Junnila, *"Stratifiable spaces as subspaces and continuous images of $M_1$-spaces"*, *Proc. Amer. Math. Soc.* **83** (1981), 146–148.
  任意の層状空間（$M_3$ 空間）$X$ はある $M_1$ 空間 $Z$ の閉部分空間（さらに $Z \setminus X$ を孤立点のみとし、perfect retraction $r : Z \to X$ が存在する形）として実現できる。したがって、以下の命題は密接に連動する（かつすべて未解決）：
  1. すべての層状空間は $M_1$ 空間か（$M_3 \implies M_1$）。
  2. $M_1$ 空間のすべての閉部分空間は $M_1$ 空間か（closed-hereditary 性）。
  3. すべての $M_1$ 空間は $M_0$ 空間（$\sigma$-閉包保存 clopen 開基を持つ空間）の perfect image か（Gruenhage 2007 *Open Problems in Topology II*, Ch. 15 での定式化）。

#### 1.2 遺伝的 $M_1$ 性（hereditarily $M_1$）を保証する十分条件・構成技法
* **Itō–Tamano（1983）および Tamano（1989）の含意連鎖** [確認済み]：
  * **M. Itō and K. Tamano (1983)**, *"Spaces whose closed images are $M_1$"*, *Proc. Amer. Math. Soc.* **87**, no. 1, 159–163：
    * *$\sigma$-almost locally finite base*（$\sigma$-ALF 基）および *regularly stratifiable space*（正則層状空間）を導入。
    * $\sigma$-ALF 基を持つ空間のクラスは任意の部分空間・可算積・閉連続像に対してよく振る舞い、**$\sigma$-ALF 基を持つすべての空間は hereditarily $M_1$（任意の部分空間が $M_1$）であり、その閉連続像も $M_1$ である**ことを証明。
    * さらに、**すべての regularly stratifiable 空間は $\sigma$-ALF 基を持ち、したがって hereditarily $M_1$ である**ことを証明。
  * **K. Tamano (1989)**, *"$\mu$-spaces, stratifiable spaces and mosaical collections"*, *Math. Japon.* **34**, 483–496：
    * **$\mu$-空間**（可算個のパラコンパクト $F_\sigma$-距離化可能空間の積に埋め込み可能な空間）と mosaical collections を研究し、**すべての stratifiable $\mu$-空間は regularly stratifiable である**ことを証明。
  * **既知の含意連鎖**（Gruenhage サーベイ Section 7 にも *"Stratifiable $\mu$-spaces are hereditary and every member of the class is $M_1$"* と要約されている）[確認済み]：
    $$\text{Stratifiable } \mu\text{-space} \implies \text{Regularly stratifiable} \implies \sigma\text{-almost locally finite base} \implies \text{Hereditarily } M_1\text{-space}$$
    （注：逆にすべての層状空間が $\mu$-空間か、すなわちいわゆる $\mu$-space conjecture が成り立つかも未解決である。）

#### 1.3 閉部分集合の CP 外開基・局所条件（Itō 1985・Mizokami 1984, 2003, 2004・Mizokami–Shimane 2000）
* **T. Mizokami (1984)**, *"On M-structures"*, *Topology Appl.* **17**, 63–89 [確認済み]：
  * M-構造を導入し、$\mu$-空間や閉部分集合への継承・$\sigma$-CP 系との関連を解析。（※既存メモ `Q-0008` にあったタイトル表記 *"On $M_1$-spaces"* は書誌確認の結果 *"On M-structures"* の誤記であったため訂正する。）
* **T. Mizokami (2004)**, *"On closed subsets of $M_1$-spaces"*, *Topology Appl.* **141**, 197–206（および T. Mizokami `arXiv:math/0312457` (2003), G. Gruenhage サーベイ Section 6 Theorem 6.2 & Corollary 6.3）[確認済み]：
  * **主定理（Ceder の問題の肯定解決）**：**すべての $M_1$ 空間の閉部分集合は閉包保存（CP）外開基を持つ**（すなわち、すべての $M_1$ 空間はクラス $\mathcal{P}$＝「すべての閉部分集合が全体空間内で CP 開近傍基を持つ $M_3$ 空間」に属する）。
  * **系 1**：$M_1$ 空間の閉部分集合に沿った接着空間（adjunction space）は $M_1$ である。
  * **系 2**：**可算個の閉 $M_1$ 部分空間の和として表される層状空間は $M_1$ である**。
  * **構造的ギャップ**：Mizokami (2004) により「閉部分集合 $F \subseteq X$ が全体空間 $X$ の中で CP 開近傍基を持つ」ことは確定したが、それを $F$ **自身の相対位相における $\sigma$-CP 開基**へ変換できるか否かは依然として一般には未解決であり、それが閉部分空間問題の技術的障壁となっている。
* **Property $(\delta)$・WAP・$k$-$M_3$ による部分的肯定結果**（Mizokami–Shimane 2000; Mizokami `arXiv:math/0312457` Corollary 1.3; Gruenhage サーベイ Section 6 Theorem 6.1）[確認済み]：
  * 任意の稠密開集合 $U \subseteq X$ と境界点 $x \in X \setminus U$ に対し $\bar{F} \cap U = F$（注：正確な閉包・共通部分表記は原論文・サーベイの定式化に依存；Gruenhage サーベイ Section 6 では $\bar{F} \cap U = F$、Mizokami `arXiv:math/0312457` では疎閉集合 $M$ の外でのトレース整合条件として定式化）を満たす CP 閉局所ネットワーク $\mathcal{F}$ の存在（**Property $(\delta)$**）を仮定すれば、層状空間はクラス $\mathcal{P}$ に属し $M_1$ となる。特に **WAP（Weak Approximation by Points）層状空間、点列層状空間、$k$-$M_3$ 空間はすべて $M_1$（しかも閉部分空間も同条件を継承する範囲で $M_1$）** となる。

#### 1.4 反例候補と $M_0$-空間の閉部分空間についての注意点
* **Gruenhage サーベイ Section 7 における具体的反例候補の指摘** [確認済み]：
  * Tamano (2008) により $C_k(\mathbb{P})$ 自体は $M_1$ と判明した直後、Gruenhage サーベイ Section 7 は次のように未解決問題を明記している：
    > *"It remains unsolved whether or not $C_k(X)$ is hereditarily $M_1$ or a $\mu$-space for any Polish space $X$."*
  * すなわち、**$C_k(\mathbb{P})$ の（閉）部分空間**は、$M_1$ 空間の閉部分空間が非 $M_1$ になり得るかを検証する代表的具体候補の1つとして挙げられている。
* **$M_0$-空間（$\sigma$-CP clopen 開基を持つ空間）の閉部分空間に関する留保** [一部確認済み／要原典照合]：
  * RIMS 1188（Tamano 2001）等では、Mizokami–Junnila–Tamano により「$M_3$ かつ $\mu$-空間 $\iff \sigma$-mosaical base を持つ $M_3$ 空間」であり、clopen 集合は閉かつ開なので $M_0$-空間は $\dim = 0$ の層状 $\mu$-空間と一致すると記述されている（これが無条件に Tamano 1989 の意味の $\mu$-空間と同一定義なら $M_0 \implies$ hereditarily $M_1$ となる）。しかし、一部の二次検索要約では「$M_0$-空間の閉部分空間が必ずしも $M_1$ でない」とする不整合な記述も観測されたため、**「$M_0$-空間の任意の閉部分空間が自動的に $M_1$（または $M_0$）になるか」の厳密な主張範囲は Tamano (1989) および Mizokami (1984/2004) の原論文 PDF 照合が必要**である [未確認]。
* **Chen and Wang (2018)**（`arXiv:1809.03763`）[確認済み（存在・概要のみ、査読未確認）]：
  * 非 $M_1$ 層状空間の構成を主張するプレプリントであるが、その構成は "$M_3$-structures" に基づく直接構成であり、$M_1$ 空間の閉部分空間や関数空間を経由したものではない（独立検証・査読状況は未確認）。

---

### 2. 関数空間 $C_k(\mathbb{P}, S)$（収束点列・可算コンパクト距離空間への連続関数空間）が $M_1$ または $\mu$-空間になるか否か

#### 2.1 調査した文献における直接言及の有無
* **結論**：調査した公開情報・要旨・二次サーベイの範囲において、**Gartside–Reznichenko (2000)**、**Tamano (2001, 2008, 2022)**、**Gruenhage–Tamano (2005)**、**Gartside–Feng (2007)**、**Gruenhage サーベイ**、**Gabriyelyan (2015)** および後続論文（Banakh–Gabriyelyan 2016 等）のいずれにも、**$C_k(\mathbb{P}, S)$（$S = \{0\} \cup \{1/m : m \ge 1\}$）や一般の可算コンパクト距離空間 $K$ への空間 $C_k(\mathbb{P}, K)$ が $M_1$ か $\mu$-空間かを直接主題・定理・反例候補として論じた言及は確認できなかった** [確認済み（未発見）]。

#### 2.2 各関連文献の正確な適用範囲と限界
1. **Gartside–Reznichenko (2000)**（*Fund. Math.* **164**, no. 2, 97–114）[確認済み]：
   * 出版版の定義・主定理（Theorem A 等）はすべて**実数値関数空間** $C_p(X) = C_p(X, \mathbb{R})$ および $C_k(X) = C_k(X, \mathbb{R})$ に限定されており、一般の距離空間値 $C_k(X, M)$ や $C_k(\mathbb{P}, S)$ は扱っていない。
   * （注：Tamano 2001 RIMS 1188 の Theorem 11(a) では、Gartside–Reznichenko プレプリント `[GR]` に帰す形で「$C_k(\mathbb{P}, 2)$ は $M_0$-空間（したがって $M_1$）」が引用されているが、2000 年出版版における該当記載の有無および RIMS 1188 の略証の欠落部分については `Q-0007` で報告した通り未確認である。）
2. **Gruenhage–Tamano (2005)**（*Topology Appl.* **151**, 99–106）および **Gartside–Feng (2007)**（*Topology Appl.* **154**, 2457–2461）[確認済み]：
   * **Gruenhage–Tamano (2005)**：$X$ が **$\sigma$-compact Polish 空間**ならば $C_k(X)$ は $\mu$-空間かつ hereditarily $M_1$ である。
   * **Gartside–Feng (2007)**（Gruenhage サーベイ Theorem 7.2）：$X$ が「($\sigma$-compact Polish 空間)$\times$(コンパクト空間) の閉部分空間の compact-covering 像」であれば、**任意の距離空間 $M$ に対して $C_k(X, M)$ が層状空間**となり、さらに $\sigma$-compact Polish $X$・コンパクト $K$・距離空間 $M$ に対し $C_k(X \times K, M)$ は $M_1$（かつ $\mu$-空間）となる。
   * **$\mathbb{P}$ への非適用**：$\mathbb{P} = \mathbb{N}^{\mathbb{N}}$ は $\sigma$-compact でない（Gartside–Feng 2007 の領域条件に入らない）ため、$M = S$ であってもこの定理から $C_k(\mathbb{P}, S)$ の $M_1$ 性・$\mu$-空間性は従わない。
3. **Tamano (2008)**（*Topology Proc.* **32**, 277–290）および **Gruenhage サーベイ Section 7** [一部確認済み／詳細未確認]：
   * Tamano (2008) は $C_k(\mathbb{P}) = C_k(\mathbb{P}, \mathbb{R})$ が $M_1$ であることを示した（Gruenhage サーベイ Theorem 7.3）が、その**証明技法が $\mathbb{R}$ の線形・順序構造に依存するか、閉部分空間や $C_k(\mathbb{P}, S)$ へ適用可能か**は原論文 PDF 全文が未取得のため **[未確認]**。
   * また、Gruenhage サーベイ Section 7 において、$C_k(\mathbb{P})$ が **hereditarily $M_1$ か、あるいは $\mu$-空間かは依然未解決**と明記されている [確認済み]。
4. **Gabriyelyan (2015)**（`arXiv:1504.04198`）および後続の Gabriyelyan 系文献 [確認済み]：
   * **S. Gabriyelyan (2015)**, *"Topological properties of function spaces $C_k(X, 2)$ over zero-dimensional metric spaces $X$"*（`arXiv:1504.04198`）は、$C_k(X, \mathbf{2})$ について Ascoli 性、$k_{\mathbb{R}}$-空間性、$k$-空間性、点列性、Fréchet–Urysohn 性、正規性、可算 tight 性を特徴付けており、**$C_k(\mathbb{P}, S)$（収束点列値）や $M_1$ 性・層状性・Tamano の意味での $\mu$-空間性は扱っていない**。
   * **Banakh–Gabriyelyan (2016)**（`arXiv:1412.1475`, *Monatsh. Math.*）は距離空間族の $C_k$-安定閉包と Ascoli $\aleph_0$-空間を扱うが、$M_1$ 性や $\mu$-空間性は主題ではない。
   * **用語の混同注意**：**Gabriyelyan–Kąkol (2018)**（`arXiv:1809.08982`）等の関数解析系論文で用いられる「$\mu$-space」は **Nachbin–Shirota の意味の $\mu$-空間**（すべての有界閉集合が相対コンパクト）であり、本件の一般位相空間論における「$\mu$-空間」（可算個のパラコンパクト $F_\sigma$-距離化可能空間の積に埋め込める空間）とは定義が全く異なる。
5. **Tamano (2022)**（*Topology Proc.* **59**, 243–262）[一部確認済み]：
   * 中間位相 $C_{\mathcal{K}}(\mathbb{P})$（および $C_{\mathcal{K}}(X, 2)$）の層状性・$\mu$-空間性を研究しており、有限 scattered height $< n$ のコンパクト集合族では層状性も $\mu$-空間性も破れることを示しているが、$C_k(\mathbb{P}, S)$ への言及は確認範囲には現れなかった（PDF 未読のため詳細は **[要確認]**）。

---

## 現在の行き詰まりとの関係

1. **$C_k(\mathbb{P}, S)$ の位置づけ（既知事実と未確認ギャップの峻別）**：
   * $S = \{0\} \cup \{1/m : m \ge 1\}$ は $\mathbb{R}$ の閉（コンパクト）部分空間であるため、$C_k(\mathbb{P}, S)$ は $C_k(\mathbb{P}, \mathbb{R})$ の**閉部分空間**である。Gartside–Reznichenko (2000) および層状性の部分空間遺伝性により、**$C_k(\mathbb{P}, S)$ が層状空間（$M_3$ かつ $M_2$）であることは既知結果から直ちに従う**。
   * 一方で、$C_k(\mathbb{P}, S)$ が **$M_1$ 空間になるか・$\mu$-空間になるか**を直接解決した文献は確認されず、Gruenhage サーベイが明記する「$C_k(\mathbb{P})$ の遺伝的 $M_1$ 性および $\mu$-空間性は未解決」の枠内に直接位置する。
2. **反例探索 vs. 肯定証明の戦略的示唆（検証すべきルート）**：
   * **反例探索側への警告**：もし $C_k(\mathbb{P}, 2)$ が $M_0$-空間である（Tamano 2001 RIMS 1188 Theorem 11(a)）という主張が正しく、かつすべての $M_0$-空間が「$\sigma$-mosaical base を持つ $M_3$ 空間＝stratifiable $\mu$-空間」（Mizokami–Junnila–Tamano）として**可算積と部分空間で閉じる $\mu$-空間**をなすならば、$S \hookrightarrow 2^\omega$ より $C_k(\mathbb{P}, S) \hookrightarrow C_k(\mathbb{P}, 2)^\omega$ となるため、**$C_k(\mathbb{P}, S)$ も層状 $\mu$-空間（したがって Tamano 1989 / Itō–Tamano 1983 により hereditarily $M_1$）になってしまい、非 $M_1$ 反例にはならない可能性が高い**。
   * **逆に、このルートが壊れる箇所の検査価値**：ただし上記の通り、Tamano (2001) Theorem 11(a) の詳細証明および $M_0$-空間の $\mu$-空間性・遺伝性の細部（原論文の $\mu$-空間定義との整合）は未確認である。よって Strategy C の探索では、(a) $C_k(\mathbb{P}, 2)$ の $M_0$ 性・$\mu$-空間性が自力で組めるか（肯定側）、あるいは (b) どの段階で有限・2値から収束点列 $S$ への拡張や閉部分空間への制限で $\sigma$-CP 開基／$\mu$-空間性が破綻し得るか（反例側）を、既知論文をブラックボックス援用せずに直接検証するのが有効である。
3. **Mizokami (2004) の教訓**：
   * 仮に $C_k(\mathbb{P}, S)$ が $C_k(\mathbb{P})$ の閉部分空間であっても、Mizokami (2004) により「全体空間 $C_k(\mathbb{P})$ 内で CP 外開基を持つこと」は常に保証される（$C_k(\mathbb{P})$ が $M_1$ であるため）。したがって反例候補として非 $M_1$ 性を示すなら、CP 外開基の存在を否定するのではなく、相対位相への制限で CP 性が失われる構造（または Property $(\delta)$／$\sigma$-ALF 基／$\mu$-空間性の破れ）を突く必要がある。

---

## 確認の度合い

* **Heath–Junnila (1981)、Itō–Tamano (1983)、Tamano (1989)、Itō (1985)、Mizokami (1984, 2003, 2004)、Gruenhage サーベイ Section 6–7 の定理主張・含意構造**：**[確認済み]**（`arxiv.org`, `auburn.edu`, `carmamaths.org`, `researchgate.net` の索引・要旨・公開テキストに基づく。ただし Mizokami 1984・Itō–Tamano 1983・Tamano 1989・Mizokami 2004 の各原論文 PDF 全文の証明細部は未閲覧のため **[要確認]**）。
* **Gartside–Reznichenko (2000) の $\mathbb{R}$ 値限定性、Gruenhage–Tamano (2005)・Gartside–Feng (2007) の $\sigma$-compact 性条件と $C_k(X, M)$ の主張、Gruenhage サーベイにおける「$C_k(X)$ の hereditarily $M_1$ 性・$\mu$-空間性は未解決」記述**：**[確認済み]**（`eudml.org`, `auburn.edu`, `researchgate.net` に基づく）。
* **Gabriyelyan (2015 `arXiv:1504.04198`)・Banakh–Gabriyelyan (2016 `arXiv:1412.1475`)・Gabriyelyan–Kąkol (2018 `arXiv:1809.08982`) の主題（$M_1$ / 層状性非扱い、および Nachbin–Shirota 型 $\mu$-空間との区別）**：**[確認済み]**（`arxiv.org` に基づく）。
* **$C_k(\mathbb{P}, S)$（$S = \{0\} \cup \{1/m : m \ge 1\}$）の $M_1$ 性・$\mu$-空間性への直接言及の不在**：**[確認済み（調査範囲では未発見）]**。
* **Tamano (2008)・Tamano (2022)・Tamano (2001, Theorem 11(a)) の原論文内の構成細部と $C_k(\mathbb{P}, S)$ への適用可否、および $M_0$-空間の閉部分空間が必ず $M_1$ かどうかの原典細部**：**[未確認]**（原論文 PDF 本文未取得のため）。
</依頼への回答: Q-0012>