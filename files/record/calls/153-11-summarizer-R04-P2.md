<ブリーフィング R04-P2>
## 目標
`problem/SPEC.md` §1 の肯定命題に対する重要部分結果（副目標候補 3・4）として、次の 2 命題（またはその一方、特に第 2 命題）を自己完結に証明する：
1. **一般 Itō 型定理**：すべての点 $x \in X$ が閉包保存（CP）な開近傍基 $\mathcal{U}_x \subseteq \tau$ を持つ任意の $M_3$ 空間 $(X, \tau)$（`Proj.IsM3`）は $M_1$ 空間（`Proj.IsM1`）である。
2. **系（第一可算 $M_3 \implies M_1$）**：任意の第一可算 $M_3$ 空間（Nagata 空間）は $M_1$ 空間である。

**探索ターゲットの限定**：R03-P2 により一般 $M_3 \implies \sigma$-space（`[L-0035]`）と橋渡し則（`[L-0033]`）が確定し、残余ギャップは**単一ギャップ `(B*)` のみ**に絞られた。`[L-0035]` の $\sigma$-離散閉ネットワーク $\mathcal{N} = \bigcup_{r \in \mathbb{N}} \mathcal{N}_r$ の一般閉集合 $D \in \mathcal{N}_r$ に対し点 CP 開近傍基から **$\sigma$-CP 外開基を構成すること**（または直接の $\sigma$-CP 開基／CP 閉準基／Property $(P)$・Mizokami Lemma 1.2・1.6 型分解を自力証明すること）のみに集中すること。**既定着台帳補題 `[L-0021]`〜`[L-0026]`, `[L-0032]`〜`[L-0038]` の再証明は厳禁とする。**

## 使える結果（状態つき）
**【形式検証済み】**
- `[L-0002]`（**形式検証済み**）：任意の $M_3$ 空間は $T_3$ 空間（$T_1$ かつ正則）である。
- `[L-0007]`（**形式検証済み**）：$M_3$ 空間には閉集合 $F$ に対する単調減少開近傍列 $G(F, n) \in \tau$ が存在し、(1) $F \subseteq G(F, n+1) \subseteq G(F, n)$、(2) $F_1 \subseteq F_2 \implies G(F_1, n) \subseteq G(F_2, n)$、(3) $F = \bigcap_n G(F, n) = \bigcap_n \overline{G(F, n)}$、(4) $x \notin F \implies \exists n,\ x \notin \overline{\bigcup_{y \in F} G(\{y\}, n)}$ を満たす。
- `[L-0013]`（**形式検証済み**）：任意の $M_3$ 空間は完全正規かつ単調正規である。すなわち互いに素な閉対 $(A, B)$ に開集合 $H(A, B) \in \tau$ を割当て、(i) $A \subseteq H(A, B) \subseteq \overline{H(A, B)} \subseteq X \setminus B$、(ii) $A \subseteq A' \land B' \subseteq B \implies H(A, B) \subseteq H(A', B')$ を満たす。（ほか `[L-0003]`, `[L-0004]`, `[L-0006]` も形式検証済み。）

**【非形式検証済み】**（公開主張のみ使用可・再証明厳禁）
- `[L-0022]`（**非形式検証済み**）：$M_3$ 空間において (1) $\sigma$-閉離散 $\iff$ $\sigma$-離散、(2) 孤立点集合 $I$ は $\sigma$-閉離散、(3) 全点が CP 開近傍基を持ち（とくに第一可算）かつ $X$（または $X \setminus I$）が $\sigma$-離散なら $M_1$。
- `[L-0024]`（**非形式検証済み**）：$M_3$ 空間は集団正規（離散閉族 $\{F_\alpha\}$ と $F_\alpha \subseteq W_\alpha \in \tau$ に対し離散開縮小族 $F_\alpha \subseteq U_\alpha \subseteq W_\alpha$ が存在）。
- `[L-0025]`（**非形式検証済み**）：$M_3$ 空間は (a) パラコンパクト（開被覆に局所有限開精密化が存在）、(b) 添字付き局所有限族 $\{D_\alpha\}$ に対し局所有限開拡大 $\{W_\alpha\}$（$D_\alpha \subseteq W_\alpha$）を持つ。
- `[L-0026]`（**非形式検証済み**）：CP 保存 3 則：(a) 局所有限開拡大 $\{W_\alpha\}$ 内に収まる CP 族 $\mathcal{C}_\alpha$ の和 $\bigcup_\alpha \mathcal{C}_\alpha$ は CP；(b) 閉集合 $F$ で $\mathcal{C}_n \subseteq \{U \in \tau : U \subseteq G(F, n)\}$ が CP なら $\{\bigcup_n C_n : C_n \in \mathcal{C}_n,\ F \subseteq \bigcup_n C_n\}$ は CP 開族；(c) 直積 $\mathcal{A} \times_{\mathrm{prod}} \mathcal{B}$ は CP。
- `[L-0032]`（**非形式検証済み**）：$M_3$ 空間で CP 外開基は (a) 可算和 $F = \bigcup_n F_n$、(b) 局所有限閉族の和 $D = \bigcup_\alpha D_\alpha$ に拡張でき、(c) 全点 CP 開近傍基の下で任意の $\sigma$-閉離散閉集合は CP 外開基を持つ。
- `[L-0033]`（**非形式検証済み**）：外開基橋渡し定理：(1) 可算閉網の全元が CP 外開基を持つ $T_3$ 空間は $M_1$；(2) $\sigma$-局所有限（とくに $\sigma$-離散）閉網 $\mathcal{N} = \bigcup_n \mathcal{N}_n$ の各元 $D \in \mathcal{N}$ が **$\sigma$-CP 外開基**を持つ $M_3$ 空間は $M_1$。
- `[L-0034]`（**非形式検証済み**）：$M_3$ 空間の $g(n, x) := G(\{x\}, n)$ は (1) 開・減少、(2) Heath–Hodel 条件 (C)「$\forall n,\ p \in g(n, y_n) \land y_n \in g(n, x_n) \implies x_n \to p$」、(3) 条件 (B)「$\forall n,\ p \in g(n, x_n) \implies x_n \to p$」を満たす。
- `[L-0035]`（**非形式検証済み**）：**一般 $M_3 \implies \sigma$-space**。任意の $M_3$ 空間は $\sigma$-離散閉ネットワーク $\mathcal{N} = \bigcup_{r \in \mathbb{N}} \mathcal{N}_r$ を持つ。
- `[L-0036]`（**非形式検証済み**）：**Mizokami Lemma 1.5**。$M_3$ 空間の閉集合 $M$ と閉 CP 族 $\mathcal{B}$ に対し、開族 $\{S(B) : B \in \mathcal{B}\} \subseteq \tau$ が存在し (1) $B \setminus M \subseteq S(B) \subseteq X \setminus M$、(2) 任意の $\mathcal{B}' \subseteq \mathcal{B}$ で $\overline{\bigcup_{B \in \mathcal{B}'} S(B)} \cap M \subseteq (\bigcup \mathcal{B}') \cap M$。
- `[L-0037]`（**非形式検証済み**）：**$K_1$ 性**。$M_3$ 空間の任意の閉集合 $F$ に対し $\kappa : \tau_F \to \tau$ が存在し (1) $\kappa(V) \cap F = V$、(2) 互いに素性保存、(3) 包含保存。
- `[L-0038]`（**非形式検証済み**；*未検証前提：Baire の範疇定理（`[L-0015]`(d) 経由）*）：蝶ネクタイ空間 $(B, \tau_B)$（`[L-0015]`、第一可算 $M_3 \land M_1$ かつ非 $\sigma$-局所有限開基）上には強一様条件 $(\dagger)$ も $\gamma$-空間条件 $(\star)$ も存在しない。
- （ほか `[L-0014]`（第一可算 $M_3$ の減少開近傍基 $W_k(y) \cap W_k(x) \neq \emptyset \implies y \in U$）、`[L-0021]`（可算 $M_3 \implies M_1$）、`[L-0023]`（開被覆の $\sigma$-離散閉精密化）も非形式検証済みで利用可・再証明禁止。）

## 関係する行き止まり
- `[X-0002]`（偽）：層化写像の各層 $\{S(U, n)\}$, $\{\overline{S(U, n)}\}$, $\{G(\{x\}, n)\}$ は一般には CP 族でない（標準 $\mathbb{R}$ 上で集積点を生じ破綻）。層化の各層を直接 CP 族として扱う路線は避けること。
- `[X-0003]`（偽）：閉 CP 族 $\mathcal{F}$ の内部族 $\{\operatorname{int}(F)\}$ や正則閉包族 $\{\overline{\operatorname{int}(F)}\}$ は CP を保たない（$\mathbb{R}$ 上の $\{0\} \cup [1/(m+1), 1/m]$ で反証）。閉 CP 族の単純な内部化は失敗する。
- `[X-0004]`（偽）：点 CP 開近傍基 $\mathcal{U}_x$ を閉集合 $F$ 上で素朴に点ごと和 $\bigcup_{x \in F} U_x$ とする族 $\mathcal{O}_F^{\mathrm{naive}}$ は CP を破る（$\mathbb{R}$ 上の $F = [0, 1]$ で境界 $2$ に集積）。独立選択の単純和は避け、境界漏れ出し制御が不可欠。
- `[X-0008]`（偽）：CP 開族と開集合（または閉部分空間）の単純交差 $\{B \cap V\}$ は CP を保たない（$\mathbb{R}$ 上で切断点の集積を生む）。近傍基を単純に開集合と交わらせて切り詰める操作は不可（`[L-0026]`(b) のような**包含による選択制限**のみ有効）。
- `[X-0017]`（偽；`[L-0038]` 参照）：第一可算 $M_3$ で一様指数 $k$ をとる構成 $V_{n, k}(D) = W_{n, D} \cap \bigcup_{y \in D} W'_k(y)$ の根拠となる強一様条件 $(\dagger)$ および $\gamma$-空間条件 $(\star)$ は、`[L-0015]`（蝶ネクタイ空間）上で成立不能であり `[L-0015]`(d) と矛盾する。$(\dagger)/(\star)$ 経由の $\sigma$-局所有限開基化は不可能。

## これまでの試行（視点に沿って）
**得られた部分結果（R01〜R03 の到達点）**：
- R02-P2 で残った 2 大ギャップのうち、**ギャップ (A)（一般 $M_3 \implies \sigma$-space）を `[L-0034]`・`[L-0035]` として ZFC 内で完全解決**し、さらに外開基拡張則 `[L-0032]` と $\sigma$-CP 外開基による橋渡し定理 `[L-0033]`(2) を確立した。また可算・$\sigma$-閉離散閉集合（`[L-0021]`, `[L-0022]`(3), `[L-0032]`(c)）は解決済みであり、実験的に $B \times \mathbb{P}$ 内の $F = \{(0, 0)\} \times \mathbb{P}$ でもシリンダー長制御による CP 外開基構成に成功している（`rounds/R03/drafts/P2.md`）。
- さらに目標の道具立てとして **Mizokami Lemma 1.5（`[L-0036]`）** と **$K_1$ 性（`[L-0037]`）** の自己完結 ZFC 証明がすでに確立された。

**目標にどれだけ足りないか（ギャップ `(B*)` と文献 `Q-0010` の示唆）**：
- `[L-0033]`(2) と `[L-0035]` により、一般 Itō 型定理・第一可算 $M_3 \implies M_1$ への不足は、**非 $\sigma$-閉離散になりうる一般網元 $D \in \mathcal{N}_r$（または一般閉集合 $F$）に対して、点 CP 開近傍基から $\sigma$-CP 外開基（または直接の $\sigma$-CP 開基／CP 閉準基）を構成するギャップ `(B*)` のみ**である。
- 文献調査 `Q-0010` によると、`arXiv:math/0312457`（[文献: Mizokami 2003]）はサーベイであり、Itō (1985)・Mizokami–Shimane (2000/2008) の**証明本体・核心構成式は公開未確認**（ブラックボックス援用不可・**自力証明必須**）。ただし主張レベルの確認構造として、(i) **Mizokami Lemma 1.2**（閉 CP 族 $\mathcal{B}$ に対する $\sigma$-離散閉被覆 $\mathcal{F}$ と点有限 $\sigma$-離散開被覆 $\mathcal{V} = \{V(F)\}$ で $F \subseteq V(F)$、$F \cap B \neq \emptyset \implies F \subseteq B$、$F \cap B = \emptyset \implies V(F) \cap B = \emptyset$ を満たす組 $\langle \mathcal{F}, \mathcal{V} \rangle$ の存在〔未証明〕）や、(ii) **Property $(P)$**（各開集合 $O$ と $p \in \operatorname{Bd}(O)$ に $p$ の CP 閉局所ネットワーク $\mathcal{B}$ で $\forall B \in \mathcal{B},\ \overline{B \cap O} = B$ なるものが存在すること；列型 $M_3$〔特に第一可算 $M_3$〕で成り立ち、Property $(P) \implies (\delta) \implies$ 全閉集合の CP 外開基と報告されている〔いずれも証明未確認〕）が手がかりとして確認されている。

## まだ答えの出ていない小さな問い
1. 任意の $M_3$ 空間と閉 CP 族 $\mathcal{B}$ に対し、Mizokami Lemma 1.2 の対 $\langle \mathcal{F}, \mathcal{V} \rangle$ を `[L-0023]`, `[L-0024]`, `[L-0035]` 等から自力証明できるか？
2. 既定着の `[L-0036]`（Lemma 1.5）・`[L-0037]`（$K_1$ 性）・`[L-0026]`（CP 保存則）を点 CP 開近傍基 $\{\mathcal{U}_x\}$ と組み合わせ、閉集合 $D \in \mathcal{N}_r$ の $\sigma$-CP 外開基（あるいは Mizokami Lemma 1.3・1.4・1.6 型構成）を組み立てられるか？
3. 第一可算 $M_3$ 空間（列型）に絞った場合、各点の減少可算開近傍基と `[L-0034]`〜`[L-0037]` から Property $(P)$ 経由または直接に $D \in \mathcal{N}_r$ の $\sigma$-CP 外開基を構成できるか？
4. `[L-0015]`（蝶ネクタイ空間）の $M_1$ 開基は「$I \times \{0\}$ 全体を含みつつ中心 $x$ でくびれ、他点 $y \in I \setminus \{x\}$ では $T(y, 1/k)$ より真に小さい」非一様構造を持つが、この局所非一様貼合せを一般 $D \in \mathcal{N}_r$ でどう再現できるか？

## 参照ファイル
- `problem/SPEC.md`（厳密定義 §2・副目標 §5）
- `rounds/R04/plan.json`（P2 スロット定義）
- `rounds/R03/drafts/P2.md`（ギャップ (B*) の切り分けと $B \times \mathbb{P}$ 実験記録）
- `ledger/ledger.jsonl` および `ledger/proofs/L-*.md`（`[L-0002]`, `[L-0007]`, `[L-0013]`, `[L-0014]`, `[L-0015]`, `[L-0021]`〜`[L-0026]`, `[L-0032]`〜`[L-0038]`）
- `ledger/dead_ends.jsonl`（`[X-0002]`〜`[X-0004]`, `[X-0008]`, `[X-0017]`）
- `literature/requests/Q-0008.md`, `literature/requests/Q-0010.md`（Itō 1985・Mizokami 2003 の確認範囲と未確認点）
- `rounds/R03/advisor.json`（提言 #2, #5）

## 証明者自己点検チェックリスト
- [ ] **再証明禁止の遵守**：`[L-0021]`〜`[L-0026]`, `[L-0032]`〜`[L-0038]` を再証明せず、台帳の公開主張のみを直接参照しているか。
- [ ] **近傍定義・部分空間位相の照合**：既知空間（例：`[L-0015]` 蝶ネクタイ空間 vs `[L-0017]`(3) 変種）や定義を扱う際、`ledger/ledger.jsonl` の定義式（例：$|v| < r|u - x|$ が $v = 0$ を含むか否か）を 1 行書き下して部分空間位相を確認したか。
- [ ] **添字・分岐順序・最小具体例の検算**：場合分けと条件付き代表元選択の順序（分岐が先、選択が後）および添字のオフバイワンを最小具体例（$n = 0, 1$ 等）で検算したか。
- [ ] **推敲メモの削除**：草稿本文に「?」「注意：」「正確には…」等の作業メモが残っていないか。
- [ ] **未検証前提の明記**：引用した台帳補題の `unverified_premises`（例：`[L-0015]`・`[L-0038]` の Baire 範疇定理）および使用した古典定理を漏れなく `unverified_premises` 欄に明記したか（`Q-0010` の未確認主張を証明なしで援用していないか）。
</ブリーフィング R04-P2>