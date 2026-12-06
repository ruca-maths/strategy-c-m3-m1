<ブリーフィング R02-P1>
## 目標
台集合 $X$ が可算（`Countable X`：単射 $f : X \to \mathbb{N}$ が存在、空・有限を含む）である任意の $M_3$ 空間 $(X, \tau)$ が $M_1$ 空間であることを、未確認の文献定理を前提とせず**自己完結**に証明する：
$$\forall (X : \mathrm{Type})\ [\mathrm{TopologicalSpace}\ X],\ \mathrm{Countable}\ X \implies \mathrm{Proj.IsM3}(X) \implies \mathrm{Proj.IsM1}(X).$$
可能であれば、$\sigma$-離散な $M_3$ 空間（閉離散部分集合の可算和；`literature/requests/Q-0003.md` の補足通り $M_3$ 上では任意離散部分空間の可算和と同値）への拡張性も明示する。

定義は `problem/SPEC.md` §2・§10 および `lean/Proj/Defs.lean` に従う：
- **$M_3$（`Proj.IsM3`）**：$T_1$ 空間かつ各開集合 $U \in \tau$ に開集合列 $S(U, n)$ を割り当て、(i) $U = \bigcup_{n \in \mathbb{N}} S(U, n) = \bigcup_{n \in \mathbb{N}} \overline{S(U, n)}$、(ii) $U \subseteq V \implies \forall n,\ S(U, n) \subseteq S(V, n)$ を満たす（$n$ に関する単調増大性は定義には課されない）。
- **$M_1$（`Proj.IsM1`）**：$T_1$ かつ正則（$T_3$）であり、$\sigma$-閉包保存（閉包保存族 $\mathcal{B}_n$ の $\mathbb{N}$ 添字和）な開基を持つ。

## 使える結果（状態つき）
前提として使用できるのは、以下の「形式検証済み」または「非形式検証済み」の補題のみである。

**形式検証済み（かつ非形式検証済み）**
- `[L-0002]`（非形式検証済み／形式検証済み）：任意の $M_3$ 空間は $T_3$ 空間（$T_1$ かつ正則）である。
- `[L-0003]`（非形式検証済み／形式検証済み）：$M_3$ 空間では $S'(U, n) := \bigcup_{k \le n} S(U, k)$ により単調増大（$S'(U, n) \subseteq S'(U, n+1)$）な層化写像が存在する。

**非形式検証済み（形式：未着手）**
- `[L-0007]`：$M_3$ 空間で $G(F, n) := X \setminus \overline{S'(X \setminus F, n)}$（$F$ 閉）とおくと開集合であり、(1) $F \subseteq G(F, n+1) \subseteq G(F, n)$、(2) 閉集合 $F_1 \subseteq F_2 \implies G(F_1, n) \subseteq G(F_2, n)$、(3) $F = \bigcap_n G(F, n) = \bigcap_n \overline{G(F, n)}$、(4) 閉集合 $F$ と $x \in X \setminus F$ に対しある $n$ で $x \notin \overline{\bigcup_{y \in F} G(\{y\}, n)}$。
- `[L-0008]`：可算 $T_3$ 空間で各点 $x \in X$ に開集合からなる $\sigma$-閉包保存な局所開近傍基 $\mathcal{U}_x = \bigcup_{n \in \mathbb{N}} \mathcal{U}_{x, n}$ が存在すれば、$(X, \tau)$ は $M_1$ である。
- `[L-0009]`：正則閉集合（$Q = \overline{\operatorname{int}(Q)}$）からなる閉包保存族 $\mathcal{Q}$ の内部族 $\{\operatorname{int}(Q) : Q \in \mathcal{Q}\}$ は開集合からなる閉包保存族である。
- `[L-0010]`（**可算 $M_3 \implies M_2$**）：可算 $M_3$ 空間は $M_2$（$T_3$ かつ閉集合からなる $\sigma$-閉包保存準基 $\mathcal{Q} = \bigcup_{n \in \mathbb{N}} \mathcal{Q}_n$ を持つ）。単射 $f : X \to \mathbb{N}$ による点有限開族 $h(n, y) := G(\{y\}, n) \setminus \{z : f(z) < f(y)\}$ から $C_n(U) := X \setminus \bigcup_{y \notin U} h(n, y)$ と構成する。
- `[L-0011]`・`[L-0016]`：有限 $T_1$ 空間（特に有限 $M_3$ 空間）は離散であり $M_1$ である。
- `[L-0012]`・`[L-0013]`：$M_3$ 空間は $\sigma$-クッション対開基を持ち、完全正規（全開集合が $F_\sigma$）かつ単調正規である。
- `[L-0015]`：蝶ネクタイ空間 $(B, \tau_B)$ は第一可算・非距離化可能（`[X-0001]`）・$M_3$ かつ $M_1$ である。
- `[L-0018]`：Arens 空間 $S_2$ は可算・非第一可算な $M_3$ かつ $M_1$ 空間である。

※注意：`problem/SPEC.md` §4・§6 の「第一可算 $M_3$ 空間は距離化可能 [要確認]」との記述は `[L-0015]`・`[X-0001]` により反証済みである。また Gruenhage (1978)「$\sigma$-離散層状空間は $M_1$」は書誌・主定理のみ確認済みだが、Gruenhage (1978, 1980) や Itō (1985) の原論文中の具体的証明手法・補題は**未確認**であるため前提にしてはならない（`literature/requests/Q-0003.md`, `Q-0006.md`）。

## 関係する行き止まり
- `[X-0003]`（**偽の主張**）：閉包保存な閉集合族 $\mathcal{F}$ に対し、$\{\operatorname{int}(F) : F \in \mathcal{F}\}$ や $\{\overline{\operatorname{int}(F)} : F \in \mathcal{F}\}$ も常に閉包保存である。
  **理由**：$\mathbb{R}$ 上の $\mathcal{F} = \{\{0\} \cup [1/k, 1] : k \ge 1\}$ は閉包保存だが、$\bigcup_{k \ge 2} \operatorname{int}(F_k)$ の閉包が $0$ を含む一方、どの $k$ でも $0 \notin \overline{\operatorname{int}(F_k)}$ となる。
- `[X-0004]`（**偽の主張**）：$\mathbb{R}$ 上の $\mathcal{U}_x = \{(x-\epsilon, x+\epsilon) : \epsilon > 0\}$ は閉包保存である；また各点が閉包保存開近傍基 $\mathcal{U}_x$ を持つとき、閉集合 $F$ 上の点ごと和族 $\mathcal{O}_F^{\mathrm{naive}} = \{\bigcup_{x \in F} U_x : U_x \in \mathcal{U}_x\}$ は閉包保存である。
  **理由**：前者は $\{(-1+1/j, 1-1/j) : j \ge 2\}$ の和の閉包に $1$ が漏れ、後者は $F = [0, 1]$, $\mathcal{U}_x = \{(x-1/m, x+1/m)\}$, $O_k = (-1/2, 2-1/k)$ で $2 \in \overline{\bigcup_{k \ge 2} O_k} \setminus \bigcup_{k \ge 2} \overline{O_k}$ となり破綻する。
- `[X-0002]`（**偽の主張**）：$M_3$ 空間の層化像 $\{S(U, n) : U \in \tau\}$ や $\{G(\{x\}, n) : x \in X\}$ 自体が閉包保存族である（$\mathbb{R}$ 上で反例あり）。

## これまでの試行（視点に沿って）
R01-P2 では可算 $M_3 \implies M_1$ に向けて、大域開基の構成を「各点の $\sigma$-閉包保存局所開基」（`[L-0008]`）または「正則閉な $\sigma$-閉包保存準基」（`[L-0009]`）へ帰着させ、**可算 $M_3 \implies M_2$**（`[L-0010]`）および有限 $M_3 \implies M_1$（`[L-0011]`）まで到達した。

**目標に何が足りないか（残るギャップ）**
`[L-0010]` の $C_n(U) = X \setminus \bigcup_{y \notin U} h(n, y)$ は、点有限性を確保するため $h(n, y) = G(\{y\}, n) \setminus \{z : f(z) < f(y)\}$ と有限集合を穿孔した結果、取り除かれた点 $z$ が $C_n(U)$ に非内部点として残りうる。実際 $\mathbb{Q}$ でも $x_0 \in C_n(U) \setminus \overline{\operatorname{int}(C_n(U))}$ が生じるため $C_n(U)$ は一般には正則閉でなく、`[L-0009]` へ接続できない（`[X-0003]` の障害）。
また R01-P2 では次の単純構成も試されたがいずれも破棄されている：
- 固定幅 $G(\{y\}, n)$ での緩衝開集合構成（$\mathbb{Q}$ で全体になり不発）、および $S(U, n)$ や $U \setminus \overline{\bigcup_{y \notin U} G(\{y\}, n)}$ の直接族化（$\mathbb{Q}$ で閉包漏れ）。
- 単一の clopen 分割の任意和からなる族を各層にする案（第一可算性を強制し、非第一可算な `[L-0018]` の $S_2$ で破綻）。
- 整列＋緩衝引き算による閉族（近傍性が失われ閉ネットワーク止まり）、および $X \setminus \{x\}$ の clopen 層分割の直積的張り合わせ（$\mathbb{Q}$ で $\mathbb{N}^{\mathbb{N}}$ 個の層が出現）。

一方、`rounds/R01/verdicts/cross.json` が指摘する通り、他枠の個別空間の $M_1$ 証明では次の有効な手法が確認されている：
- `[L-0015]` の (c)：固定された「核」を共有させつつ点依存の削り出しを行い、任意非空部分族の和の閉包に集積する点がすでに各元の閉包に入るようにする構成。
- `[L-0018]` の (3)：非第一可算な可算空間 $S_2$ において、漏れの原因となる点を切り詰めた clopen 集合 $G(U)$ を作って $\infty$ の閉包保存局所開基を得る構成。

## まだ答えの出ていない小さな問い
1. `[L-0010]` の $C_n(U)$ 構成を修正（穿孔順序や定義の変更、clopen 切詰め等）し、正則閉な $\sigma$-閉包保存準基（`[L-0009]` に合致）を作れるか？
2. あるいは `[L-0008]` を直接目指し、任意の可算 $M_3$ 空間の固定された各点 $x \in X$ において、非第一可算点でも成立する $\sigma$-閉包保存な局所開基 $\mathcal{U}_x$ を、`[L-0007]` の一様分離、`[L-0015]`(c) 型核共有、`[L-0018]`(3) 型 clopen 切詰め等を通じて構成できるか？
3. 上記構成が確立できた場合、`[L-0013]` の完全正規性（$M_3$ 上で任意離散和 $\iff$ 閉離散和）および `[X-0004]` の点ごと和の障害を踏まえ、単元集合 $\{x\}$ から閉離散集合 $D$ への一般化により $\sigma$-離散 $M_3$ 空間へ拡張できるか？

## 参照ファイル
- 仕様・形式定義：`problem/SPEC.md`、`lean/Proj/Defs.lean`
- 台帳・証明：`ledger/ledger.jsonl`、`ledger/proofs/L-0002.md`, `L-0003.md`, `L-0007.md`, `L-0008.md`, `L-0009.md`, `L-0010.md`, `L-0012.md`, `L-0013.md`, `L-0015.md`, `L-0018.md`
- 行き止まり：`ledger/dead_ends.jsonl`
- 草稿・横断評価：`rounds/R01/drafts/P2.md`、`rounds/R01/verdicts/cross.json`
- 文献調査：`literature/requests/Q-0003.md`、`literature/requests/Q-0006.md`
</ブリーフィング R02-P1>