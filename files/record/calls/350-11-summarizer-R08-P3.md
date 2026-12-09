# ブリーフィング R08-P3

## 目標

$C_{\mathcal{K}}(X, \mathbb{R}) / F_{[0, 1]}$（P2 の対象）および既に閉じた空間群（`[X-0021]`, `[X-0022]`, `[X-0032]`, `[X-0033]`, `[X-0039]`）から独立した領域において、`Proj.IsM3(Z) ∧ ¬Proj.IsM1(Z)` を満たす位相空間 $Z$（小宇宙 `Type 0` / ZFC の集合）の新たな反例候補（または特定一般クラスに対する除外定理）を ZFC で探索・証明する。`[L-0108]`, `[L-0109]` の同値還元および `rounds/R07/cross.json`（`combination_opportunities #3`）を踏まえ、探索対象は次の 3 方向を中心とする：

- **(a)** 非距離化可能 $M_1$（または $M_2$）空間 $Z$ の非 $M_0$ な閉部分空間・疎閉部分空間 $F$（`[L-0027]` の境界保存条件が任意の $\sigma$-CP 開基で破綻し得る構成、または孤立点補空間を持つ非距離化可能 $M_1$ 空間内の疎閉部分空間）。
- **(b)** 正則閉集合からなる $\sigma$-CP 準基を持たない $M_2$ 空間、または `[L-0106]`(3)(i)/(ii) の推移的開近傍割当障害を満たす非第一可算 $M_3$ 空間。
- **(c)** 既存反例候補外の非可分・非 $0$ 次元な定義域/値域の写像空間・超空間・商/極限空間で、`[L-0029]` や `[L-0005]` 等により `Proj.IsM3` が成り立つ構成。

※記述上の注意：Baire の範疇定理・選択公理・Cantor の対角線論法・区間の連結性等の標準 ZFC 外部事実は、直接・経由を問わず必ず明記すること。他補題の公開主張にない内部記号・ステップ番号を参照せず、空集合・有限集合・殻構成での非空性保証を必ず 1 行添えること。

## 使える結果（状態つき）

### 形式検証済み（14 件）
- `[L-0002]`：$M_3 \implies T_3$（$T_1$ かつ正則）。
- `[L-0003]`：$M_3$ 空間は $n$ に関し単調増大な層化写像 $S'(U, n) \subseteq S'(U, n+1)$ を持つ。
- `[L-0004]`：部分空間閉包 $\overline{A}^Y = \overline{A}^X \cap Y$ と開写像 $\widetilde{W} = X \setminus \overline{Y \setminus W}^X$。
- `[L-0005]`：$M_3$ 性の任意の部分空間への遺伝性。
- `[L-0006]`：$M_1 \implies M_3$。
- `[L-0007]`：$M_3$ 空間の閉層化写像 $G(F, n)$（減少性、単調性、$F = \bigcap_n G(F, n) = \bigcap_n \overline{G(F, n)}$、および $x \notin \overline{\bigcup_{y \in F} G(\{y\}, n)}$）。
- `[L-0013]`：$M_3$ 空間の完全正規性・単調正規性。
- `[L-0020]`：可算正規空間における clopen 分離定理。
- `[L-0021]`：可算 $M_3$ 空間は clopen $\sigma$-CP 開基を持ち $M_1$（すなわち $M_0$ 空間）。
- `[L-0029]`：$T_1$ 空間が $\sigma$-クッション対開基を持てば `Proj.IsM3`。
- `[L-0034]`：$G(\{x\}, n)$ に対する Heath–Hodel の条件 (B), (C)。
- `[L-0037]`：$M_3$ 空間の閉部分集合 $F$ に対する単調・交わり保存な開拡大 $\kappa : \tau_F \to \tau$。
- `[L-0039]`：$\mathbb{P} = \mathbb{N}^{\mathbb{N}}$ の基本円筒・clopen 分離・コンパクト性特徴付け。
- `[L-0042]`：$\mathcal{I}_{\mathrm{ctbl}}(\mathbb{P})$ による中間位相空間 $C_{\mathcal{I}_{\mathrm{ctbl}}}(\mathbb{P}, \mathbb{R})$ の $T_3$ 性と $\tau_p \subsetneq \tau_{\mathcal{I}_{\mathrm{ctbl}}} \subsetneq \tau_k$。

### 非形式検証済み・形式未着手（本枠関連）
- `[L-0027]`：$M_1$ 空間 $X$ の $\sigma$-CP 開基 $\mathcal{B}$ が部分空間 $F$ 上で全 $B \in \mathcal{B}$ につき境界保存条件 $\overline{B}^X \cap F \subseteq \overline{B \cap F}^F$ を満たせば $F$ も $M_1$（開・稠密部分空間は常に $M_1$）。
- `[L-0053]`：(a) 正則閉集合からなる CP 族 $\mathcal{W}$ に対し $\{\operatorname{int}(W) : W \in \mathcal{W}\}$ は CP 開族；(b) 閉集合 $H$ の境界 $M = \operatorname{Bd}(H)$ が ($\sigma$-)CP 外開基を持てば $H$ も持つ。
- `[L-0061]`：$M_0$ 空間（clopen $\sigma$-CP 開基を持つ $T_3$ 空間）の任意の部分空間は $M_0$、よって `Proj.IsM1 ∧ Proj.IsM3`。
- `[L-0102]`, `[L-0103]`：任意 2 距離空間の接着空間 $Z = M \cup_f Y$ は常に `Proj.IsM3(Z)` (`[L-0102]`) かつ `Proj.IsM1(Z)` (`[L-0103]`)。
- `[L-0104]`：接着空間 $Z_{\mathrm{adj}} = ((\mathbb{R} \setminus \mathbb{Q}) \times [0, 1]) \cup_\iota \mathbb{R}$ は `IsM3 ∧ IsM1` だが、非 $M_0$・非第一可算・非 Fréchet–Urysohn であり Lašnev 空間でない。
- `[L-0105]`：閉集合 $M \subseteq X$ が $\sigma$-CP（resp. $1$-CP）閉近傍基を持つことと、$X \setminus M$ 上の推移的開近傍割当列 $\{W_n\}$（resp. $W$）で全閉集合 $K \subseteq X \setminus M$ を $M \cap \overline{\bigcup_{z \in K} W_n(z)} = \emptyset$ と分離するものが存在することは同値。
- `[L-0106]`：(1) 点 $p$ の CP 開近傍基から $X \setminus \{p\}$ 上の推移的割当 $W$ が得られ、任意の $W$ が閉集合で敗れる点は CP 開近傍基を持たない；(3) `IsM3 ∧ ¬IsM1` ならば (i) ある点 $p$（非第一可算点）で任意の推移的割当 $W$ が閉集合で敗れるか、(ii) 任意の $\sigma$-離散閉ネットワークのある元の疎閉境界 $M = \operatorname{Bd}(N) \neq \emptyset$ で任意の $\{W_n\}$ が閉集合で敗れる。
- `[L-0107]`：全 $M_2$ 空間は閉集合からなる $\sigma$-CP 準基を持ち、任意の部分空間も $M_2$。
- `[L-0108]`：任意の $M_2$ 空間 $X$ は、$Z = (X \times \{\infty\}) \cup (X \times \mathbb{N})$ の形で、補空間 $Z \setminus F$ の全点が孤立点となる $M_1$ 空間 $Z$ へ疎閉部分空間 $F = X \times \{\infty\}$ として埋め込める。
- `[L-0109]`：ZFC において「全 $M_2$ が $M_1$」$\iff$「$M_1$ の全閉部分空間が $M_1$」$\iff$「孤立点補空間を持つ $M_1$ 空間の全疎閉部分空間が $M_1$」。

## 関係する行き止まり

- `[X-0021]`：$F_S = C_k(\mathbb{P}, S)$、可算 clopen 基 $T_1$ 空間 $M$ に対する $C_k(\mathbb{P}, M)$、および $M_0$ 空間の可算積の任意部分空間はすべて $M_0 \subseteq \mathrm{Proj.IsM1}$ であり反例は存在しない。
- `[X-0022]`：$C_{\mathcal{I}_{\mathrm{ctbl}}}(2^\omega, \{0, 1\})$ および $C_{\mathcal{I}_{\mathrm{ctbl}}}(2^\omega, 2^\omega)$ は $M_0 \subseteq \mathrm{Proj.IsM1}$ かつ $\mu$-空間であり反例にならない。
- `[X-0032]`：$Y_{\mathrm{ctbl}} = C_{\mathcal{I}_{\mathrm{ctbl}}}(\mathbb{P}, \{0, 1\})$ および可算 clopen 基 $T_1$ 空間 $M$ に対する $C_{\mathcal{I}_{\mathrm{ctbl}}}(\mathbb{P}, M)$ とその任意部分空間はすべて $M_0 \subseteq \mathrm{Proj.IsM1}$ であり反例にならない。
- `[X-0033]`：$F_{\mathrm{prod}} = \{t \cdot g : t \in [0, 1], g \in C(2^\omega, \{0, 1\})\} \subseteq C_{\mathcal{I}_{\mathrm{ctbl}}}(2^\omega, \mathbb{R})$（および $\mathbb{P}$ 版）は非 $M_0$・弧状連結・`Proj.IsM3` だが、`Proj.IsM1` を満たす。
- `[X-0039]`：任意 2 距離空間の接着空間 $Z = M \cup_f Y$（非 $M_0$・非第一可算・非 Fréchet–Urysohn な $Z_{\mathrm{adj}}$ を含む）は常に `Proj.IsM3(Z) ∧ Proj.IsM1(Z)` を満たし、反例は存在しない。

## これまでの試行（視点に沿って）

「最小限」の視点により、過去の試行経緯の要約は省略する（全体履歴は `record/attempts.jsonl`、R07 の統合分析は `rounds/R07/cross.json` を参照）。

## まだ答えの出ていない小さな問い

1. 孤立点補空間を持つ非距離化可能 $M_1$ 空間 $Z$ の疎閉部分空間 $F$ において、`[L-0027]` の境界保存条件が任意の $\sigma$-CP 開基で破綻する具体例はあるか、あるいは特定の構造（例：`[L-0108]` 型の構成）では保存されるか？
2. 正則閉集合からなる $\sigma$-CP 準基を持たない $M_2$ 空間は存在するか（`[L-0053]`(a) により正則閉 $\sigma$-CP 準基があれば $M_1$ となる）？
3. `[L-0106]`(3)(i) または (ii) の推移的割当障害を満たす非第一可算 $M_3$ 空間を、非可分・非 $0$ 次元な空間構成から得られるか？
4. 既存反例候補外の非可分・非 $0$ 次元な写像空間・超空間・商/極限空間は `[L-0029]` 等で `Proj.IsM3` を満たすか、また `Proj.IsM1` は成り立つか？

## 参照ファイル

- [problem/PROBLEM.md](file:///c:/strategy-c/m3-m1/problem/PROBLEM.md) / [problem/SPEC.md](file:///c:/strategy-c/m3-m1/problem/SPEC.md)
- [lean/Proj/Defs.lean](file:///c:/strategy-c/m3-m1/lean/Proj/Defs.lean)
- [ledger/ledger.jsonl](file:///c:/strategy-c/m3-m1/ledger/ledger.jsonl)
- [ledger/dead_ends.jsonl](file:///c:/strategy-c/m3-m1/ledger/dead_ends.jsonl)
- [rounds/R07/cross.json](file:///c:/strategy-c/m3-m1/rounds/R07/cross.json)
- [literature/SURVEY.md](file:///c:/strategy-c/m3-m1/literature/SURVEY.md)
- [record/attempts.jsonl](file:///c:/strategy-c/m3-m1/record/attempts.jsonl)
