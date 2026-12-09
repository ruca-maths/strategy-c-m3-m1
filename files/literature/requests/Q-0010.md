<依頼への回答: Q-0010>

# 文献調査レポート：Q-0010

## 回答

### 1. 調査結論の要約（確認できたこと／できなかったこと）
1. **核心アルゴリズム（ギャップ `(B*)`）および証明本体の公開確認状況**：
   - M. Itō (1985)、T. Mizokami (2003, `arXiv:math/0312457`)、および T. Mizokami & N. Shimane (2000/2008) において、**各点が CP 外開基（CP 開近傍基）を持つ $M_3$ 空間（特に第一可算 $M_3$ 空間）の $\sigma$-離散閉ネットワークから、各閉集合の CP 外開基（あるいは直接 $\sigma$-CP 開基）を構成する具体的構成式・アルゴリズムの証明本体自体は、公開論文・arXiv プレプリント上の Web 検索からは取得・確認できなかった** **[未確認]**。
   - とくに **`arXiv:math/0312457`（全 8 頁）はサーベイ論文**であり、`Definition 1.1`–`1.10`, `Lemma 1.1`–`1.6`, `Theorem 1.1`–`1.8`, `Corollary 1.1`–`1.3` の**主張と出典を列挙しているが、Lemma 1.2–1.5 や Theorem 1.1・1.4–1.7 の証明本体・具体的構成式は収録されていない**（原論文 `[1]`–`[11]` へ委ねられている）ことが確認できた **[確認済み（検索抜粋照合による；PDF 全文目視ではない）]**。
2. **確認できた定義・補題・定理の詳細（Q-0008 からの補完・精密化）**：
   - 今回、`arXiv:math/0312457` から **Lemma 1.2, 1.3, 1.4, 1.5（Q-0008 で一部欠落していた `(ii)` を確定）, 1.6（新規取得）**、**Definition 1.5–1.9**、**Theorem 1.1–1.8**、**Corollary 1.1–1.3**、および **References `[1]`–`[11]`** を確認した。

---

### 2. `arXiv:math/0312457`（Mizokami 2003）で確認できた補題・定義・定理群

*出典：T. Mizokami, "One recent development of the $M_3$ vs. $M_1$ problem", Topology Atlas Invited Contributions **8** (2003), no. 1, 8 pp., https://arxiv.org/abs/math/0312457*

#### (A) 主要クラス $\mathcal{P}$ と Itō の定理
- **Definition 1.5** **[確認済み]**：$\mathcal{P}$ を「すべての閉集合が閉包保存（CP）な開近傍基（outer base）を持つ $M_3$ 空間のクラス」と定義する。
- **Theorem 1.1 ([5] = M. Itō, *Topology Appl.* 19 (1985), 65–69)** **[確認済み]**：$M_3$ 空間 $X$ の各点が CP 開近傍基（CP outer base）を持つならば、$X$ のすべての閉集合が CP 開近傍基を持ち（$X \in \mathcal{P}$）、必然的に $X$ は $M_1$ 空間である。
  - 補足（用語の流儀の違い）**[確認済み]**：G. Gruenhage (2007, *Open Problems in Topology II* Ch. 15, `carmamaths.org` 公開版, Theorem 2.1) や Mizokami (`Definition 1.5`) では「閉集合 $H$ の outer base」を「$H \subseteq V$ なる開集合の族で、任意の開集合 $O \supseteq H$ に対し $H \subseteq V \subseteq O$ を満たす $V$ を含むもの」としており、一方 F. Lin & S. Lin (`https://arxiv.org/abs/1302.4200`) では「部分集合 $A$ の outer base」を「任意の $x \in A$ と開集合 $U \ni x$ に対し $x \in V \subseteq U$ なる $V$ を含む開集合族」としている（単元集合 $A = \{x\}$ では一致する）。

#### (B) CP 閉集合族に関する基本補題群（Lemma 1.1–1.6）
- **Lemma 1.1 ([3] = E. K. van Douwen, Ph.D. thesis, 1975)** **[確認済み]**：
  すべての $M_3$ 空間は van Douwen の意味での $K_1$-空間である。
  - *(注：E. K. van Douwen (1975) *Simultaneous extension of continuous functions* および I. S. Stares (1995, CMUC 36, `http://dml.cz/dmlcz/118776`) により、$K_0$-空間・$K_1$-空間・$K_1$-埋込が部分空間の開集合拡張写像 $\kappa : \tau(Y) \to \tau(X)$（$\kappa(U) \cap Y = U$）や半連続関数の同時拡張に関連して定義されることは確認できた **[確認済み]** が、$K_1$-空間の正確な公理式そのものは一次文献本文を直接取得できていないため **[未確認]**。)*
- **Lemma 1.2** **[確認済み]**：
  $M_3$ 空間 $X$ の閉集合の CP 族 $\mathcal{B}$ に対し、以下を満たす組 $\langle \mathcal{F}, \mathcal{V} \rangle$ が存在する：
  1. $\mathcal{F}$ は $X$ の $\sigma$-離散閉被覆である；
  2. $\mathcal{V} = \{V(F) \mid F \in \mathcal{F}\}$ は $X$ の点有限かつ $\sigma$-離散な開被覆で、各 $F \in \mathcal{F}$ に対し $F \subseteq V(F)$；
  3. 各 $F \in \mathcal{F}$ と $B \in \mathcal{B}$ に対し、$F \cap B \neq \emptyset \implies F \subseteq B$、かつ $F \cap B = \emptyset \implies V(F) \cap B = \emptyset$。
- **Lemma 1.3** **[確認済み]**：
  $M_3$ 空間 $X$ の閉集合の CP 族 $\mathcal{B}$ に対し、各 $B \in \mathcal{B}$ に対する族 $\mathcal{B}(B)$ が存在して、(1) 各 $B \in \mathcal{B}$ で $\mathcal{B}(B)$ は $X$ における $B$ の閉近傍基であり、(2) $\bigcup \{\mathcal{B}(B) \mid B \in \mathcal{B}\}$ は $X$ で CP である。
- **Lemma 1.4** **[確認済み（一部文構造は [要確認]）]**：
  $M$ を $M_3$ 空間 $X$ の閉集合、$\mathcal{B}$ を $X$ の閉集合の CP 族とするとき、各 $B \in \mathcal{B}$ の部分集合族 $\mathcal{W}(B)$ が存在し、(1) $\bigcup \{\mathcal{W}(B) \mid B \in \mathcal{B}\}$ は $X$ の閉集合の CP 族であり、(2) 各 $B \in \mathcal{B}$ について $\mathcal{W}(B)|_M = \{W \cap M \mid W \in \mathcal{W}(B)\}$ および $\mathcal{W}(B)|_{X \setminus M} = \{W \setminus M \mid W \in \mathcal{W}(B)\}$ は $X \setminus M$ における $B \setminus M$ の閉近傍基である（※原文抜粋で `$\mathcal{W}(B)|_M$` 側の叙述が略記・接続されているため、$\mathcal{W}(B)|_M$ に課される厳密な条件は原論文確認推奨 **[要確認]**）。
- **Lemma 1.5** **[確認済み（Q-0008 の欠落箇所 `(ii)` を補完）]**：
  $M$ を $M_3$ 空間 $X$ の閉集合、$\mathcal{B}$ を $X$ の閉集合の CP 族とするとき、$X \setminus M$ の開集合族 $\{S(B) \mid B \in \mathcal{B}\}$ が存在し、
  1. 各 $B \in \mathcal{B}$ について $B \setminus M \subseteq S(B)$；
  2. 任意の $\mathcal{B}' \subseteq \mathcal{B}$ に対し、$\overline{\bigcup \{S(B) \mid B \in \mathcal{B}'\}} \cap M \subseteq \overline{(\bigcup \mathcal{B}')} \cap M$。
- **Lemma 1.6** **[確認済み（ただし `(iii)` の閉包記号は [要確認]）]**：
  $M$ を性質 $(\delta)$ を持つ $M_3$ 空間 $X$ の疎（nowhere dense）閉集合、$\mathcal{B}$ を $X$ の閉集合の CP 族とするとき、族 $\{\mathcal{W}(B) \mid B \in \mathcal{B}\}$ が存在し、
  1. $\mathcal{W} = \bigcup \{\mathcal{W}(B) \mid B \in \mathcal{B}\}$ は $X$ の閉集合の CP 族；
  2. $B \in \mathcal{B},\ O \in \tau(X)$ で $B \subseteq O$ ならば、$B \subseteq W \subseteq O$ を満たす $W \in \mathcal{W}(B)$ が存在；
  3. 各 $W \in \mathcal{W}$ に対し $\operatorname{Int}(W \setminus M) \cap M = W \cap M$（※検索出力では左辺の閉包記号が欠落した可能性があり、内容上 $\overline{\operatorname{Int}(W \setminus M)} \cap M = W \cap M$ と推察されるが、原文未照合のため **[要確認]** とする）。

#### (C) 境界条件（Property $(\ast), (P), (\delta)$）と帰結
- **Property $(P)$（Definition 1.7、および RIMS Kôkyûroku `kyoto-u.ac.jp` 所蔵の Mizokami–Shimane 論文抜粋）** **[確認済み]**：
  各開集合 $O \in \tau(X)$ と各点 $p \in \operatorname{Bd}(O)$ に対し、$p$ における CP 閉局所ネットワーク $\mathcal{B}$ が存在して、各 $B \in \mathcal{B}$ について $\overline{B \cap O} = B$ を満たすこと。（なお、列型 $M_3$ 空間〔sequential $M_3$-spaces〕は性質 $(P)$ を満たすことが同 RIMS 講究録抜粋で確認できた **[確認済み]**。）
- **Property $(\delta)$（Definition 1.8）** **[一部確認済み・細部 [要確認]]**：
  各疎閉集合 $M$ と各 $p \in M$ に対し、$p$ における CP 閉局所ネットワーク $\mathcal{B}$ が存在して $M$ の外側に本質的台を持つこと（`arXiv:math/0312457` 検索抜粋では `$\overline{B} = B \setminus M$` 等の文字化け/縮約が見られるため正確な式は **[要確認]**）。
- **Theorems 1.4–1.6, Corollary 1.1–1.2** **[確認済み]**：
  `property (*)` $\implies$ `property (P)` $\implies$ `property (\delta)` が成り立ち、$M_3$ 空間 $X$ について **$X \in \mathcal{P} \iff X$ は性質 $(\delta)$ を満たす**（したがって $\implies M_1$）。また `Corollary 1.2` で「全 $M_3$ 空間が $M_1$」$\iff$「全 $M_3$ 空間が $\mathcal{P}$ に属する」$\iff$「全 $M_3$ 空間が性質 $(\delta)$ を満たす」と同値化されている。

---

### 3. 公開文献で確認できた一次情報源・書誌・URL
1. **M. Itō**, *"$M_3$-spaces whose every point has a closure preserving outer base are $M_1$"*, *Topology Appl.* **19** (1985), no. 1, 65–69. DOI: `https://doi.org/10.1016/0166-8641(85)90085-9` **[確認済み（書誌・主定理のみ、本文未取得）]**
2. **T. Mizokami**, *"On a certain class of $M_1$-spaces"*, *Proc. Amer. Math. Soc.* **87** (1983), no. 2, 357–362（および *Topology Appl.* **141** (2004), 197–206 *"On closed subsets of $M_1$-spaces"*）**[確認済み（書誌・主定理「$M_1$ 空間の全閉集合は CP 外開基を持つ」のみ、本文未取得）]**
3. **T. Mizokami and N. Shimane**, *"On Fréchet $M_3$-spaces"*, *Math. Japon.* **50** (1999), no. 3, 391–399; *"On the $M_3$ versus $M_1$ problem"*, *Topology Appl.* **105** (2000), no. 1, 1–13（および RIMS 講究録 `kyoto-u.ac.jp` 所蔵論文）**[一部確認済み（Property $(P)$ の定義等）]**
4. **T. Mizokami, N. Shimane, and Y. Kitamura**, *"A characterization of a certain subclass of $M_1$-spaces"*, *JP J. Geom. Topol.* **1** (2001), no. 1, 37–51 **[確認済み（`arXiv:math/0312457` Ref `[9]` より書誌のみ）]**
5. **T. Mizokami**, *"One recent development of the $M_3$ vs. $M_1$ problem"*, *Topology Atlas Invited Contributions* **8** (2003), no. 1, 8 pp. URL: `https://arxiv.org/abs/math/0312457` **[確認済み（全補題・定理・参考文献 `[1]`–`[11]` を確認、証明本体なし）]**
6. **T. Mizokami and N. Shimane**, *The $M_3$ versus $M_1$ Problem in Generalized Metric Spaces*, Yokohama Publishers, 2008, ISBN 978-4-946552-30-4, 266 pp.（`ybook.co.jp` 目次一部確認：Ch. 1 Introduction, Ch. 2 $\mathcal{M}_i$-spaces, ..., Ch. 6 Free $\mathcal{L}$-spaces）**[確認済み（書誌・一部目次のみ）]**
7. **I. S. Stares**, *"Monotone normality and extension of functions"*, *Comment. Math. Univ. Carolin.* **36** (1995), no. 3, 563–578. URL: `http://dml.cz/dmlcz/118776`（van Douwen 1975 の $K_0, K_1$ 空間の関連文献）**[確認済み（書誌・要旨のみ）]**
8. **F. Lin and S. Lin**, *"Some weak versions of the $M_1$-spaces"* (2013). URL: `https://arxiv.org/abs/1302.4200` **[確認済み（outer base の定義等）]**

---

### 4. 未確認点（調査の限界・ブラックボックス援用禁止箇所）
公開情報・Web 検索では以下の証明本体・定義式を取得できていないため、Strategy C の規約上、論文結果としてそのまま援用することはできず、必要であれば非形式ループ内で自力証明する必要がある：
1. **Itō (1985) 原論文の構成アルゴリズム**：各点の CP 開近傍基（特に第一可算性）と $M_3$ 性（$\sigma$-離散閉ネットワーク等）から、任意の閉集合 $H$ の CP 外開基（あるいは直接 $\sigma$-CP 開基）を構成する具体的手順。
2. **Mizokami Lemma 1.2–1.6 の証明と具体的構成式**：
   - 閉 CP 族 $\mathcal{B}$ に対する $\langle \mathcal{F}, \mathcal{V} \rangle$ の構成（Lemma 1.2）。
   - Lemma 1.1 の $K_1$ 作用素（van Douwen 1975）の正確な定義式およびそれを用いた Lemma 1.3–1.5（特に $S(B)$ と $\mathcal{W}(B)$）の構成・証明。
   - Lemma 1.4(2) の $\mathcal{W}(B)|_M$ に係る原文抜粋の正確な文言、および Lemma 1.6(3) における $\operatorname{Int}(W \setminus M) \cap M$ の閉包記号の有無。
3. **Mizokami–Shimane (2000/2008) における `Theorem 1.4–1.6`（特に性質 $(P)$ や $(\delta)$ から閉集合の CP 外開基を得る構成手順）の証明本体**。

---

## 現在の行き詰まりとの関係

1. **論文のブラックボックス構成に依存せず、自力証明設計に切り替えるべき段階であること**：
   - `arXiv:math/0312457` はサーベイ論文であり、Itō (1985) および Mizokami–Shimane (2000/2008) の証明本体（ギャップ `(B*)` の核心構成）も公開検索では取得できなかったため、先行論文から具体的な構成式を転記してそのまま形式化に流すことはできない。
2. **補題群の主張から読み取れる構造上のヒント（証明設計への示唆、※証明自体は未確認）**：
   - 今回確定した **Lemma 1.2, 1.5, Property $(P)$** の主張構造だけを見ると、閉集合 $H$ の CP 開近傍基を直接 1 ステップで作るのではなく、次の 2 段階に分解されている点が示唆的である：
     - **段階 1（Lemma 1.2）**：閉集合の CP 族 $\mathcal{B}$（たとえば $\sigma$-離散閉ネットワークの各層）に対し、$\mathcal{B}$ を「外側から点有限・$\sigma$-離散開被覆 $\mathcal{V} = \{V(F)\}$ で分離・被覆する $\sigma$-離散閉被覆 $\mathcal{F}$」へ細分する（$F \cap B = \emptyset \implies V(F) \cap B = \emptyset$）。
     - **段階 2（Lemma 1.5 + Property $(P)$ / 第一可算性）**：目標閉集合 $M$（たとえば閉集合 $H$ の境界 $\partial H$ や疎閉部分集合）の外側 $X \setminus M$ で開集合 $S(B) \supseteq B \setminus M$ をとりつつ、その閉包の $M$ への漏れ出しを $\overline{\bigcup_{B \in \mathcal{B}'} S(B)} \cap M \subseteq (\bigcup \mathcal{B}') \cap M$ に抑える。さらに「第一可算 $M_3$ 空間（特に列型 $M_3$ 空間であり Property $(P)$ を満たすことが RIMS 講究録抜粋で確認された）」においては、各境界点 $p \in \partial O$ における減少可算開近傍基（＝自明に CP）や $g$-関数／層化写像から直接上記の漏れ出し制御を自力構成できる可能性がある。
   - とくに副目標「**第一可算 $M_3$ 空間（Nagata 空間）は $M_1$ である**」をターゲットにする場合、一般の Itō (1985) の証明全体を探索で再現するよりも、**「第一可算性（可算減少開近傍基）＋ $M_3$ 層化（または Heath の $g$-関数と $\sigma$-離散閉ネットワーク）」から閉集合の CP 外開基（または直接 $\sigma$-CP 開基）を自力構成する方が、Lean 形式化を見据えてもはるかに検証しやすく確実**である。

## 確認の度合い
- `arXiv:math/0312457` における Definition 1.5–1.9、Lemma 1.1–1.6（一部記号注記つき）、Theorem 1.1–1.8、Corollary 1.1–1.3、References `[1]`–`[11]`、および本サーベイに証明本体が含まれないこと：**[確認済み]**（`arxiv.org` 検索抜粋の照合に基づく；ただし PDF 全文の直接目視通読ではない）。
- Property $(P)$ の詳細定義と列型 $M_3$ 空間が $(P)$ を満たすこと：**[確認済み]**（`kyoto-u.ac.jp` RIMS 講究録検索抜粋に基づく）。
- Itō (1985) 原論文、Mizokami–Shimane (2000/2008)、van Douwen (1975) の具体的な証明本体・核心構成アルゴリズム（ギャップ `(B*)`）・$K_1$ 作用素の厳密な公理式：**[未確認]**。

</依頼への回答: Q-0010>