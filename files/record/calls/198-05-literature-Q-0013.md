<依頼への回答: Q-0013>

# 文献調査レポート：Q-0013

本報告は、`literature/requests/Q-0010.md` 以降の追加調査として、M. Itō (1985) の証明構造および T. Mizokami・N. Shimane による Lemma 1.3–1.4・1.6（`arXiv:math/0312457` 等）について Web 検索で確認できた具体的記述と、一次論文本文にアクセスできず未確認の箇所・数学的推測に留まる箇所を厳格に区別して報告する。

---

## 回答

### 1. 一次・二次文献のアクセス状況と確認範囲の総括

1. **原論文 PDF（購読制・冊子体）の未取得** **[確認済み（未閲覧）]**：
   - 以下の原論文本体 PDF にはオープンアクセスで到達できておらず、詳細な証明本体（Lemma 1.3, 1.4, 1.6 の証明、Itō 1985 における $\mathcal{B}, D$ の構成、Theorem 1.5, 1.6 の証明手順）は **未確認** である：
     - M. Itō (1985), *"$M_3$-spaces whose every point has a closure preserving outer base are $M_1$"*, *Topology Appl.* **19**, no. 1, 65–69 (`DOI: 10.1016/0166-8641(85)90085-9`, Zbl 0567.54012, MR 86g:54039).
     - T. Mizokami and N. Shimane (1999), *"On Fréchet $M_3$-spaces"*, *Math. Japon.* **50**, no. 3, 391–399.
     - T. Mizokami and N. Shimane (2000), *"On the $M_3$ versus $M_1$ problem"*, *Topology Appl.* **105**, no. 1, 1–13.
     - T. Mizokami, N. Shimane, and Y. Kitamura (2001), *"A characterization of a certain subclass of $M_1$-spaces"*, *JP J. Geom. Topol.* **1**, no. 1, 37–51.
     - T. Mizokami (2004), *"On closed subsets of $M_1$-spaces"*, *Topology Appl.* **141**, 197–206.
     - T. Mizokami and N. Shimane (2008), *The $M_3$ versus $M_1$ Problem in Generalized Metric Spaces*, Yokohama Publishers.
   - 京都大学数理解析研究所講究録 No. 1188 (2001年2月), pp. 77–85 に T. Mizokami & N. Shimane, *"One development of the $M_3$ vs. $M_1$ problem"* が収録されていること（`https://repository.kulib.kyoto-u.ac.jp/dspace/handle/2433/64103`）は書誌確認できたが、本文 PDF 内の証明細部は Web 検索スニペットからは抽出できなかった **[未確認]**。

2. **`arXiv:math/0312457`（Mizokami 2003, 全 8 頁）から新規確認できた具体的記述** **[確認済み（検索抜粋照合；PDF 全文目視ではない）]**：
   - 出典：T. Mizokami, *"One recent development of the $M_3$ vs. $M_1$ problem"*, *Topology Atlas Invited Contributions* **8** (2003), no. 1, 8 pp., `https://arxiv.org/abs/math/0312457`
   - 同論文の全体構成も頁単位で確認できた：
     - **pp. 1–2**：Definitions 1.1–1.5、Theorem 1.1（Itō [5]）、**Itō の手法の概略（outline of his method）**、Theorem 1.2（Tamano [11]）、Theorem 1.3（Baire Fréchet $M_3$ 空間）。
     - **p. 3**：Definitions 1.6–1.8（property $(\ast), (P), (\delta)$）、Theorems 1.4–1.6、Corollaries 1.1–1.2。
     - **p. 4**：`"Here, we give lemmas needed for the proof."` に続く **Lemma 1.1–1.6**（主張の列挙のみであり、証明本体は収録されていない）。
     - **pp. 5–8**：Definitions 1.9–1.10（$\delta$-order $\delta(X)$ と $\delta$-space）、Theorems 1.7–1.8、Corollary 1.3（$k$-$M_3$-space）、References `[1]`–`[11]`。

---

### 2. 新規確認できた定義式・構成式（`Q-0010.md` からの追加・訂正）

#### (A) M. Itō (1985) の手法の概略（`arXiv:math/0312457`, p. 2）
`Q-0010.md` では未取得であった、**Itō の証明の具体的集合構成式**が `arXiv:math/0312457` p. 2 の抜粋から以下の通り確認できた **[確認済み（ただし下記注記あり）]**：

- Mizokami は Theorem 1.1（Itō [5]）の直前〜直後で *"Since in order to state our discussion it seems better to be familiar with Ito's method which was adopted to show that Nagata spaces or $M_3$-spaces whose every point has a CP open neighborhood base are $M_1$, we give here the outline of his method:"* と導入し、次を述べている：
  1. **閉近傍基 $\mathcal{B}$ と $\sigma$-閉離散稠密集合 $D$ の同時存在**：
     $M$ を $M_3$ 空間 $X$ の閉部分集合とするとき、$M$ の CP 閉近傍基 $\mathcal{B}$ と同時に、各 $D_n$ が $X$ で離散かつ閉（discrete and closed）であるような稠密部分集合 $D = \bigcup \{D_n \mid n \in \mathbb{N}\}$ が存在し、各 $B \in \mathcal{B}$ に対し $\overline{B} = \overline{B \cap D}$ が成り立つ。
     - **※PDF 文字抽出に関する厳密な注記**：検索抜粋文字列は `$\bar{B} = \bar{B} \cap D$` となっているが、$B$ は閉集合で $M \subseteq B$（一般に $M \not\subseteq D$）であるため、$\overline{B} = \overline{B} \cap D$（＝$B \subseteq D$）では不合理であり、PDF テキスト抽出時に $B \cap D$ 全体にかかる上線（`\overline{B \cap D}`）が `\bar{B} \cap D` へ分断されたと解するのが自然である。ただし原 PDF を直接目視していないため、正確な式表記自体は **[要原 PDF 確認]** とする。
  2. **点ごとの CP 開近傍基 $\mathcal{U}(p)$ と閉集合層化 $S(\{p\}, n)$ を用いた展開式**：
     仮定により各 $p \in D_n$（$n \in \mathbb{N}$）は CP 開近傍基 $\mathcal{U}(p)$ を持つ。このとき、各点 $p \in D_n \cap B$（$n \in \dots$）を
     $$\mathcal{U}(p)\big|S(\{p\}, n) = \{U \cap S(\{p\}, n) \mid U \in \mathcal{U}(p)\}$$
     の元へ展開する（expanding each point $p \in D_n \cap B, n \in \dots$ to members in $\mathcal{U}(p)|S(\{p\}, n)$）ことで $M$ の CP 開近傍基が構成される。
     - ここで $S : \{\text{closed subsets of } X\} \times \mathbb{N} \to \tau(X)$ は `Definition 1.4`（`arXiv:math/0312457`）で定義される閉集合版層化写像（(i) $\bigcap_n S(H, n) = \bigcap_n \overline{S(H, n)} = H$, (ii) $H \subset K \implies S(H, n) \subset S(K, n)$；ワークスペースの `[L-0007]` の $G(H, n)$ と同一概念）である **[確認済み]**。
     - **未確認箇所**：(1) $\mathcal{B}$ と $D = \bigcup_n D_n$ を構成する具体手順（なぜ $\mathcal{B}$ が CP 閉近傍基かつ $B = \overline{B \cap D}$ を満たすように取れるか）、および (2) 抜粋が `"$n \in \dots$"` で切れているため、$\mathcal{U}(p)|S(\{p\}, n)$ の元を $B$ と $n$ にわたって具体的にどのような和集合・交わりで束ねるのか（とくに $M$ 自体の被覆をどう担保するか）の正確な全体式は **[未確認]**。

#### (B) `arXiv:math/0312457` の定義・補題群の精密化（`Q-0010.md` からの訂正・補遺）
1. **Property $(\delta)$（Definition 1.8, p. 3）の正確な式の確定** **[確認済み]**：
   - `Q-0010.md` で `$\overline{B} = B \setminus M$` として文字化け／要確認となっていた箇所は、今回の検索で
     $$\overline{B} = \overline{B \setminus M}$$
     （各疎閉集合 $M$ と各 $p \in M$ に対し、$p$ における CP 閉局所ネットワーク $\mathcal{B}$ が存在して、各 $B \in \mathcal{B}$ につき $\overline{B} = \overline{B \setminus M}$ を満たす）であることが確認できた。これはワークスペースの `[L-0052]`（$\overline{B \setminus M} = B$）と完全に一致する。
2. **Property $(\ast)$（Definition 1.6, p. 3）** **[一部確認済み・要確認]**：
   - 各 $O \in \tau(X)$ と $p \in \partial O$ に対し、$p$ における CP 閉局所ネットワーク $\mathcal{B}$ が存在して（抜粋では `$\mathcal{B} \subset O$`, `$\mathcal{B} \cap \partial O = \{p\}$` と出力されているが内容は各 $B \in \mathcal{B}$ につき $B \setminus \{p\} \subset O$ または $B \cap \partial O = \{p\}$ と推察されるため要原 PDF 確認 **[要確認]**）、各 $B \in \mathcal{B}$ について $\overline{B \setminus \{p\}} = B$ を満たすこと。
3. **Theorem 1.2（Tamano 1989 [11], p. 2）** **[確認済み]**：
   - $M_3$ 空間 $X$ の各点 $p$ において、開集合の CP 族 $\mathcal{U}$ が存在して $\{U \mid U \in \mathcal{U}\}$ が点 $p$ の局所ネットワーク（抜粋では `$\bigcup \{U \mid U \in \mathcal{U}\}$ forms a local network at $p$` と表現）をなすならば、$X \in \mathcal{P}$ である。（※Itō の Theorem 1.1 の仮定「点ごとの CP 開近傍基」を局所ネットワークへ弱めた結果として言及されている。）
4. **Lemma 1.3, Lemma 1.4, Lemma 1.6（`arXiv:math/0312457`, p. 4）の再確認と記号上の厳密な留保**：
   - **Lemma 1.3** **[主張のみ確認済み／証明未確認]**：
     $M_3$ 空間 $X$ の閉集合の CP 族 $\mathcal{B}$ に対し、各 $B \in \mathcal{B}$ に部分集合族 $\mathcal{B}(B)$ が対応して、(i) 各 $B \in \mathcal{B}$ で $\mathcal{B}(B)$ は $X$ における $B$ の閉近傍基であり、(ii) $\bigcup\{\mathcal{B}(B) \mid B \in \mathcal{B}\}$ は $X$ で CP である。
   - **Lemma 1.4** **[主張の一部確認済み／$\mathcal{W}(B)|_M$ 条件および証明未確認]**：
     $M$ を $M_3$ 空間 $X$ の閉集合、$\mathcal{B}$ を $X$ の閉集合の CP 族とするとき、各 $B \in \mathcal{B}$ に対する族 $\mathcal{W}(B)$ が存在し、(i) $\bigcup\{\mathcal{W}(B) \mid B \in \mathcal{B}\}$ は $X$ の閉集合の CP 族であり、(ii) 各 $B \in \mathcal{B}$ に対し $\mathcal{W}(B)|_M = \{W \cap M \mid W \in \mathcal{W}(B)\}$ および $\mathcal{W}(B)|_{X \setminus M} = \{W \setminus M \mid W \in \mathcal{W}(B)\}$ は $X \setminus M$ における $B \setminus M$ の閉近傍基である。
     - **注意**：複数回の検索照合でも p. 4 の原文抜粋自体が `$\mathcal{W}(B)|_M = \{W \cap M \mid W \in \mathcal{W}(B)\}$ and $\mathcal{W}(B)|_{(X \setminus M)} = \dots$ is a closed neighborhood base of $B \setminus M$ in $X \setminus M$` となっており、$\mathcal{W}(B)|_M$ 側の述語（例えば $= \{B \cap M\}$ 等）が原サーベイの誤植／略記により欠落している可能性がある。原論文（Mizokami–Shimane 2000 *Topology Appl.* 105, 1–13）を参照できていないため **[未確認]** とする。
   - **Lemma 1.6** **[主張のみ確認済み（`(iii)` の上線欠落の疑いあり）／証明未確認]**：
     $M$ を性質 $(\delta)$ を持つ $M_3$ 空間 $X$ の疎閉集合、$\mathcal{B}$ を $X$ の閉集合の CP 族とするとき、族 $\{\mathcal{W}(B) \mid B \in \mathcal{B}\}$ が存在し、(i) $\mathcal{W} = \bigcup\{\mathcal{W}(B) \mid B \in \mathcal{B}\}$ は $X$ の閉集合の CP 族、(ii) $B \in \mathcal{B},\ O \in \tau(X),\ B \subset O \implies \exists W \in \mathcal{W}(B)\ (B \subset W \subset O)$、(iii) 各 $W \in \mathcal{W}$ に対し抜粋上は $\operatorname{Int}(W \setminus M) \cap M = W \cap M$。
     - **注意**：集合論的に $\operatorname{Int}(W \setminus M) \subseteq X \setminus M$ であるため、文字通り上線なしでは $\operatorname{Int}(W \setminus M) \cap M = \emptyset$ となってしまい、(ii) により $B \subseteq W$（$B \cap M \neq \emptyset$ なら $W \cap M \neq \emptyset$）と矛盾する。同論文の Definition 1.8 や Gruenhage サーベイ Theorem 6.1 でも PDF 抽出時に `\overline{...}` が脱落する現象が実測されているため、原文は $\overline{\operatorname{Int}(W \setminus M)} \cap M = W \cap M$（または類似の閉包表現）である蓋然性が極めて高いが、原 PDF 目視前のため **[未確認（文字抽出時の上線欠落の疑い）]** と明記する。
   - **References `[1]`–`[11]` の確認補遺** **[確認済み]**：
     - `[1]` Borges (1966), `[2]` Ceder (1961), `[3]` van Douwen (1975), `[4]` Gruenhage (1976), `[5]` Itō (1985), `[6]` Junnila (1978), `[7]` Mizokami–Shimane (1999), `[8]` Mizokami (2000, *Topology Appl.* 105, 1–13; 注：`0312457` 文献表では共著者 Shimane が省略記載), `[9]` Mizokami–Shimane–Kitamura (2001), `[10]` Pultr–Tozzi 等, `[11]` Tamano (1989)。
     - Theorem 1.6 と Corollary 1.1（$X \in \mathcal{P} \iff M_3 + (\delta)$）は `[9]` に帰されており、したがって Lemma 1.3–1.6 の証明本体は `[8]`（2000）および `[9]`（2001）または書籍 `[Mizokami–Shimane 2008]` に収録されていると特定できる（ただし各原論文の本文自体は **[未確認]**）。

---

### 3. 既定着補題群（`L-0050`, `L-0036`, `L-0037`, `L-0052`, `L-0053`）との関係および未証明ギャップへの構造的接続（数学的解析）

**※以下の第 3 節の接続構造・構成アイデアは、原論文の証明本文を確認したものではなく、確認済みの補題主張（`arXiv:math/0312457` p. 2・p. 4）およびワークスペース内の既検証補題（`[L-0050]`, `[L-0036]`, `[L-0037]`, `[L-0052]`, `[L-0053]`）から導かれる構造解析であり、個別の証明構成式は非形式ループでの自力証明・検証対象（[未検証／推測を含む]）である。**

1. **2 つの証明ルートの分岐（Itō 1985 ルート vs. Mizokami–Shimane ルート）**：
   - ワークスペースの現状は、`[L-0053]` により「任意閉集合 $H$ の CP（または $\sigma$-CP）外開基の存在」が「疎閉集合 $M := \operatorname{Bd}(H)$ の CP（または $\sigma$-CP）外開基の存在」（さらに正則閉 CP 近傍族なら `[L-0053(a)]` で直ちに CP 開外開基）に帰着され、`[L-0052]` により点ごとの CP 開近傍基から疎閉集合 $M$ 上の Property $(\delta)$（$\overline{B \setminus M} = B$）が導出済み、また `[L-0054]` + `[L-0051]` により第一可算の場合に Property $(P)$ が導出済みである。
   - ここで文献上は **2 種類のルート** が存在する：
     - **ルート A（Itō 1985 型：点ごとの CP 開近傍基 $\mathcal{U}(p)$ を直接使う路線）**：
       `arXiv:math/0312457` p. 2 が示す通り、$M$ の CP 閉近傍基 $\mathcal{B}$ と $\sigma$-閉離散稠密集合 $D = \bigcup_n D_n$（$B = \overline{B \cap D}$）を作り、各点 $p \in D_n \cap B$ を CP 開近傍基 $\mathcal{U}(p)\mid S(\{p\}, n)$ で展開して $M$ の CP 開近傍基を作る路線。これは Property $(\delta)$ ではなく $\mathcal{U}(p)$ の CP 性そのものを使う。
     - **ルート B（Mizokami–Shimane 2000/2001 型：Property $(\delta)$ + Lemma 1.1–1.6 を使う路線）**：
       点ごとの CP 開近傍基を持たない一般の $M_3 + (\delta)$ 空間にも適用する路線であり、Lemma 1.1 (`[L-0037]`), Lemma 1.2 (`[L-0050]`), Lemma 1.5 (`[L-0036]`) に加え、**Lemma 1.3・Lemma 1.4・Lemma 1.6** を経由して $M$（あるいは任意閉集合）の CP 外開基または正則閉族を得る。

2. **既定着補題（`L-0050`, `L-0036`, `L-0037`）が Lemma 1.3–1.6 およびギャップ `(B*-1)`・`(B*-2)` で果たす役割**：
   - **`[L-0050]`（Mizokami Lemma 1.2）**：
     任意の CP 閉族 $\mathcal{B}$ を「$\sigma$-離散閉被覆 $\mathcal{F}^*$」と「点有限 $\sigma$-離散開被覆 $\mathcal{V} = \{V(F) : F \in \mathcal{F}^*\}$」へ分解し、$F \cap B \neq \emptyset \implies F \subseteq B$、$F \cap B = \emptyset \implies V(F) \cap B = \emptyset$ を与える。これにより $B$ を $\mathcal{F}^*$ の元の和 $B = \bigcup \{F \in \mathcal{F}^* : F \subseteq B\}$ として離散層ごとに制御し、$B$ と交わらない $F$ の開近傍 $V(F)$ を $B$ から隔離できる。
   - **`[L-0036]`（Mizokami Lemma 1.5）**：
     閉集合 $M$（ここでは疎閉境界 $M = \operatorname{Bd}(H)$）と CP 閉族 $\mathcal{B}$ に対し、$X \setminus M$ 内の開集合族 $\{S(B) : B \in \mathcal{B}\}$（$B \setminus M \subseteq S(B) \subseteq X \setminus M$）で、$M$ への閉包の漏れ出しを
     $$\overline{\bigcup_{B \in \mathcal{B}'} S(B)} \cap M \subseteq \left(\bigcup \mathcal{B}'\right) \cap M$$
     に完全に抑える。**これが「疎閉集合 $M$ の外側 $X \setminus M$ で開拡大を行っても、境界 $M$ 上で CP 性が壊れない」ための決定的制御式**となっている。
   - **`[L-0037]`（van Douwen $K_1$ 作用素 $\kappa : \tau_F \to \tau$）**：
     閉部分空間 $F$ の相対開集合を、包含単調性と互いに素性を保ったまま全体空間 $X$ の開集合へ拡張する。特に $\sigma$-離散閉被覆 $\mathcal{F}^*$ や閉集合 $M$ 上の開集合／近傍系を $X$ 全体に持ち上げる際に、離散族や互いに素な族の分離・包含関係を維持する標準道具として機能する。

3. **具体的なギャップ埋め候補の整理（非形式ループへの示唆、※要自力証明・未検証）**：
   - **ギャップ `(B*-1)` 側（疎閉集合 $M$ の外側からの CP 閉・正則閉／開近傍の構成）**：
     `[L-0052]` により、各点 $p \in M$ には $\overline{B \setminus M} = B$ を満たす CP 閉局所ネットワーク $\mathcal{B}_p$ が存在する。もし $M$ 上の適切な CP 閉族 $\mathcal{B}$（あるいは点族 $\{B_p\}$ を `[L-0050]` で整理した族）に `[L-0036]`（$S(B)$）や `[L-0037]`（$K_1$ 作用素）を適用して $X \setminus M$ 上の正則閉・あるいは開近傍 $W(B)$ を構成できれば、$\overline{\operatorname{Int}(W \setminus M)} \cap M = W \cap M$（Lemma 1.6(iii) 型）と CP 性（Lemma 1.6(i) 型）を両立させられる可能性がある。
   - **ギャップ `(B*-2)` 側（正則閉化または単一／可算の CP 外開基の完成）**：
     もし疎閉集合 $M$ に対して「$M \subseteq \operatorname{int}(W)$ かつ $\overline{\operatorname{int}(W)} = W$ となる CP 閉近傍基（または $\sigma$-CP 閉近傍基）$\mathcal{W}$」を構成できれば、`[L-0053(a)]` より直ちに $\{\operatorname{int}(W) : W \in \mathcal{W}\}$ が $M$ の CP（または $\sigma$-CP）開外開基となり、`[L-0053(b)]` によって任意の閉集合 $H$ に CP（または $\sigma$-CP）外開基が従う。
     - **注記**：実は目標が「**第一可算 $M_3$ 空間（または点ごとの CP 開近傍基を持つ $M_3$ 空間）が $M_1$ である**」ことだけなら、$M$ の外開基は**単一の CP 族**である必要はなく **$\sigma$-CP 外開基**（可算個の CP 開外開基片の和）でも $M_1$ 性が従うか（`[L-0053(b)]` は $\sigma$-CP 外開基でもそのまま成立する！あとは全閉集合の $\sigma$-CP 外開基から $\sigma$-CP 開基を作る、あるいは $\sigma$-離散閉ネットワーク $\mathcal{N} = \bigcup_r \mathcal{N}_r$ の各要素 $D \in \mathcal{N}_r$ を離散閉集合ごとに膨らませて $\sigma$-CP 開基を直接作る）点にも留意すべきである。とくに Itō (1985) の $D = \bigcup_n D_n$ 構成（`arXiv:math/0312457` p. 2）では、そもそも $\mathcal{N}$ から得られる $\sigma$-離散閉集合族 $D_n$ を用いて直接 $\mathcal{U}(p) \mid S(\{p\}, n)$ で膨らませる発想が使われている点が非常に示唆的である。

---

## 現在の行き詰まりとの関係

1. **原論文依存の不可と自力構成への確定的指針**：
   - Itō (1985)、Mizokami–Shimane (1999/2000)、Mizokami–Shimane–Kitamura (2001) の証明本文は依然として公開アクセスできず、`arXiv:math/0312457` も証明本体を欠くサーベイであるため、Strategy C の規約上、**Lemma 1.3・1.4・1.6 の主張を無証明で前提にすることはできない**。
2. **今回新たに得られた 2 つの具体的手がかり**：
   - 第一に、`arXiv:math/0312457` p. 2 から **Itō (1985) の証明骨格が $\sigma$-離散閉稠密集合 $D = \bigcup_n D_n$・条件 $B = \overline{B \cap D}$・展開族 $\mathcal{U}(p) \mid S(\{p\}, n)$ にある**ことが確認でき、現在ワークスペースにある `[L-0035]`（$\sigma$-離散閉ネットワーク）、`[L-0007]`（閉層化 $S$）、`[L-0054]`（$\mathcal{U}(p)$）と直接噛み合う設計図が見えた。
   - 第二に、`Definition 1.8`（$\overline{B} = \overline{B \setminus M}$）の確定により `[L-0052]` がまさに Mizokami–Shimane–Kitamura の Property $(\delta)$ を忠実に証明していることが裏付けられた。これにより非形式ループでは、(1) `[L-0050]`・`[L-0036]`・`[L-0037]` を用いて Lemma 1.3–1.4・1.6 相当の補題群（または第一可算／点 CP 前提下での簡約版）を自力証明するか、(2) `arXiv:math/0312457` p. 2 の Itō 型構成（$D = \bigcup_n D_n$ と $\mathcal{U}(p) \mid S(\{p\}, n)$）を自力再構成して `(B*-1)`・`(B*-2)` を突破するかの 2 路線が明確に比較検討できる段階にある。

---

## 確認の度合い

- **`arXiv:math/0312457`（pp. 1–8）の全体構成、p. 2 の Itō の手法概略（$\mathcal{B}$・$D = \bigcup D_n$・$\mathcal{U}(p)|S(\{p\}, n)$ の言及）、`Definition 1.4, 1.6, 1.7, 1.8`（$\overline{B} = \overline{B \setminus M}$）、`Definition 1.9–1.10`、`Theorem 1.1–1.8`、`Corollary 1.1–1.3`、`Lemma 1.1–1.6` の主張と References `[1]`–`[11]`**：**[確認済み]**（`arxiv.org` 検索抜粋の照合による。ただし PDF 全文の直接目視ではなく、p. 2 の `$\bar{B} = \bar{B} \cap D$`、p. 4 の Lemma 1.4(ii) `$\mathcal{W}(B)|_M$` 述語、Lemma 1.6(iii) の上線欠落疑い、Definition 1.6 の `$\mathcal{B} \subset O$` 表記はテキスト抽出・誤植の可能性があり **[要原 PDF 確認]**）。
- **RIMS 講究録 No. 1188 (2001), pp. 77–85 の書誌情報（`https://repository.kulib.kyoto-u.ac.jp/dspace/handle/2433/64103`）および Zbl 0567.54012 / MR 86g:54039（Itō 1985）**：**[確認済み]**。
- **Itō (1985)、Mizokami–Shimane (1999/2000/2008)、Mizokami–Shimane–Kitamura (2001)、Mizokami (2004)、RIMS 講究録 1188 の証明本体（特に Lemma 1.3, 1.4, 1.6 の証明と具体的構成式、$\mathcal{B}$ と $D$ の同時構成、`$\mathcal{U}(p)|S(\{p\}, n)$` を用いた和集合の全体式）**：**[未確認]**。
- **第 3 節で述べた `[L-0050]`・`[L-0036]`・`[L-0037]`・`[L-0052]`・`[L-0053]` の組み合わせ方およびギャップ `(B*-1)`・`(B*-2)` 解消の数学的見通し**：**[未検証（構造解析・証明方針案）]**。

</依頼への回答: Q-0013>
