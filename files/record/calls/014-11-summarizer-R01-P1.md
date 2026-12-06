<ブリーフィング R01-P1>
## 目標
任意の位相空間 $(X, \tau)$（Lean の `X : Type`, `[TopologicalSpace X]` に対応）について、以下の 4 つの基礎命題を自己完結的に証明すること：

1. **$M_3 \implies T_3$**：$(X, \tau)$ が $M_3$ 空間ならば、$T_3$ 空間（$T_1$ 空間かつ正則空間）である。
2. **単調増大な層化写像の存在**：$(X, \tau)$ が $M_3$ 空間ならば、$M_3$ 定義の条件 (i), (ii) に加えて、すべての開集合 $U \subseteq X$ とすべての $n \in \mathbb{N}$ に対し $S'(U, n) \subseteq S'(U, n+1)$ を満たす層化写像 $S'$ が存在する。
3. **$M_3$ 性の部分空間への遺伝性**：$(X, \tau)$ が $M_3$ 空間ならば、任意の部分集合 $Y \subseteq X$ に部分空間位相を入れた空間 $(Y, \tau_Y)$ も $M_3$ 空間である。
4. **$M_1 \implies M_3$**：$(X, \tau)$ が $M_1$ 空間ならば、$M_3$ 空間である。

### 確定定義（`problem/SPEC.md` §2・§10 および `lean/Proj/Defs.lean` 準拠）
以下 $\mathbb{N} = \omega = \{0, 1, 2, \dots\}$ とし、$\overline{A}$ は閉包を表す。前提公理は ZFC（Lean 標準公理）とする。
- **$T_1$ 空間**：任意の $x \in X$ に対し単元集合 $\{x\}$ が閉集合であること。
- **正則空間**：任意の閉集合 $F \subseteq X$ と $x \in X \setminus F$ に対し、互いに素な開集合 $U, V$ で $x \in U$ かつ $F \subseteq V$ となるものが存在すること（任意の $x \in W \in \tau$ に対し $x \in U \subseteq \overline{U} \subseteq W$ なる開集合 $U$ の存在と同値）。**$T_3$ 空間**は $T_1$ かつ正則。
- **閉包保存族**：$\mathcal{A} \subseteq \mathcal{P}(X)$ が、任意の部分族 $\mathcal{A}' \subseteq \mathcal{A}$ に対し $\overline{\bigcup_{A \in \mathcal{A}'} A} = \bigcup_{A \in \mathcal{A}'} \overline{A}$ を満たすこと。
- **$\sigma$-閉包保存族**：$\mathcal{B} = \bigcup_{n \in \mathbb{N}} \mathcal{B}_n$ となる列 $\{\mathcal{B}_n\}_{n \in \mathbb{N}}$ が存在し、各 $\mathcal{B}_n$ が閉包保存族（空族も可）であること。
- **開基**：$\mathcal{B} \subseteq \tau$ であり、任意の $x \in U \in \tau$ に対し $x \in B \subseteq U$ を満たす $B \in \mathcal{B}$ が存在すること。
- **$M_1$ 空間**：$T_3$ 空間であり、$\sigma$-閉包保存な開基を持つこと。
- **$M_3$ 空間**：$T_1$ 空間であり、各開集合 $U \in \tau$ に開集合列 $\{S(U, n)\}_{n \in \mathbb{N}}$ を対応させる写像 $S$ が存在して、(i) 任意の $U \in \tau$ に対し $U = \bigcup_{n \in \mathbb{N}} S(U, n) = \bigcup_{n \in \mathbb{N}} \overline{S(U, n)}$、(ii) 任意の $U, V \in \tau$ に対し $U \subseteq V \implies \forall n \in \mathbb{N},\, S(U, n) \subseteq S(V, n)$ を満たすこと（単調増大性 $S(U, n) \subseteq S(U, n+1)$ は定義に含まない）。

## 使える結果（状態つき）
- **形式検証済み**：なし（台帳は空）。
- **非形式検証済み**：なし（台帳は空）。
- **使用不可（草稿・反証済み・失効）**：なし。

## 関係する行き止まり
- なし。

## これまでの試行（視点に沿って）
- （最小限視点・初回ラウンドのため経緯なし）

## まだ答えの出ていない小さな問い
- 目標 (1)〜(4) において、空空間 $X = \emptyset$・空開集合・空部分族・部分空間位相での閉包の扱いを含め、定義の境界条件に漏れのない自己完結した証明構成をどう組むか。

## 参照ファイル
- `problem/PROBLEM.md`
- `problem/SPEC.md`
- `lean/Proj/Defs.lean`
- `lean/Proj/Problem.lean`
- `literature/SURVEY.md`
- `literature/MATHLIB_MAP.md`
- `literature/requests/Q-0001.md`
- `literature/requests/Q-0002.md`
- `literature/requests/Q-0003.md`
</ブリーフィング R01-P1>