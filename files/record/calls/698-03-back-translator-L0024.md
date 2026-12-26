## 1. 定義の逆翻訳

### `Proj.IsM3`
- **対象・型**：任意の宇宙の型 `X : Type*` と、`X` 上の位相構造 `[TopologicalSpace X]` を引数にとる命題（`Prop`）。型クラス（`class`）ではなく通常の定義（`def`）。
- **展開した意味**：
  `X` は `T1Space X`（Mathlib の型クラス：各一点集合 $\{x\}$ が閉集合であること／$T_1$ 分離公理）を満たし、かつ次の 2 条件を満たす関数 $S : \mathcal{P}(X) \times \mathbb{N} \to \mathcal{P}(X)$（Lean では `S : Set X → ℕ → Set X`）が存在する。
  1. すべての開集合 $U \subseteq X$ に対し、
     - すべての $n \in \mathbb{N}$ について、$S(U, n)$ は $X$ の開集合である。
     - $U = \bigcup_{n \in \mathbb{N}} S(U, n)$。
     - $U = \bigcup_{n \in \mathbb{N}} \overline{S(U, n)}$（ここで $\overline{A}$ は `closure A`、すなわち $A$ の $X$ における閉包）。
  2. すべての開集合 $U, V \subseteq X$ に対し、$U \subseteq V$ ならば、すべての $n \in \mathbb{N}$ について $S(U, n) \subseteq S(V, n)$。
- **注意点**：
  - 条件 1 の 2 つの等式は、$S(U, n) \subseteq \overline{S(U, n)}$ より、「$U = \bigcup_{n \in \mathbb{N}} S(U, n)$ かつすべての $n \in \mathbb{N}$ について $\overline{S(U, n)} \subseteq U$」と同値である。
  - $S(U, n)$ が $n$ に関して単調であること（例：$S(U, n) \subseteq S(U, n+1)$）は**要求されていない**（ただし有限和 $S'(U, n) := \bigcup_{k \le n} S(U, k)$ を取れば、閉包が有限和と交換することから単調版を構成できる）。
  - $\overline{S(U, n)} \subseteq S(U, n+1)$ や $\overline{S(U, n)}$ のコンパクト性といった追加条件は**要求されていない**。
  - $U$（および $V$）が開集合でないときの $S(U, n)$ の値には何の制約もない。

### `Proj.L0024.Stmt`
- **対象・型**：`abbrev` として定義された `Prop`（簡約可能）。
- **展開した意味**：次の第 2 節に量化子の順序どおりに記述する。
- **注意点**：`IsM3` 自体は宇宙多相（`Type*`）だが、`L0024.Stmt` の中では `X` と `A` がともに `Type`（宇宙レベル 0 の型 `Type 0`）に固定されている。

---

## 2. 主張の逆翻訳

`Proj.L0024.Stmt` は、量化子の順序どおりに字義どおり読むと次の主張である。

すべての型 $X$（`Type 0`）と、すべての $X$ 上の位相構造（`[TopologicalSpace X]`）に対し、
もし `Proj.IsM3 X` が成り立つならば、
すべての型 $A$（`Type 0`）と、すべての集合族 $F : A \to \mathcal{P}(X)$ および $W : A \to \mathcal{P}(X)$ に対し、
もし次の 4 つの仮定：
1. すべての $\alpha \in A$ について、$F(\alpha)$ は $X$ の閉集合である。
2. すべての $z \in X$ について、次を満たす開集合 $O \subseteq X$ が存在する：$z \in O$ であり、かつ集合 $\{\alpha \in A \mid O \cap F(\alpha) \neq \emptyset\}$ の要素数は高々 1 である（すなわち、任意の $\alpha, \beta \in A$ に対し、$O \cap F(\alpha) \neq \emptyset$ かつ $O \cap F(\beta) \neq \emptyset$ ならば $\alpha = \beta$）。
3. すべての $\alpha \in A$ について、$W(\alpha)$ は $X$ の開集合である。
4. すべての $\alpha \in A$ について、$F(\alpha) \subseteq W(\alpha)$ である。

がすべて成り立つならば、
次の 3 つの条件：
1. すべての $\alpha \in A$ について、$U(\alpha)$ は $X$ の開集合である。
2. すべての $z \in X$ について、次を満たす開集合 $O' \subseteq X$ が存在する：$z \in O'$ であり、かつ集合 $\{\alpha \in A \mid O' \cap U(\alpha) \neq \emptyset\}$ の要素数は高々 1 である（すなわち、任意の $\alpha, \beta \in A$ に対し、$O' \cap U(\alpha) \neq \emptyset$ かつ $O' \cap U(\beta) \neq \emptyset$ ならば $\alpha = \beta$）。
3. すべての $\alpha \in A$ について、$F(\alpha) \subseteq U(\alpha)$ かつ $U(\alpha) \subseteq W(\alpha)$ である。

をすべて満たす集合族 $U : A \to \mathcal{P}(X)$ が存在する。

---

## 3. Lean 特有の振る舞いの影響

- **宇宙レベルの制限**：`IsM3` は `X : Type*` と宇宙多相であるが、`L0024.Stmt` は `(X : Type)` および `(A : Type)` と記述されているため、Lean 4 ではいずれも **`Type 0`** に固定される。より高い宇宙の空間や添字型については主張していない。
- **自然数 `ℕ`**：$\mathbb{N} = \{0, 1, 2, \dots\}$ であるが、算術演算や $n=0$ に依存する条件はない。
- **切り捨て減算・ゼロ除算・`Finset.range`・型強制**：いずれも使われていない。
- **添字付きの `Set.Subsingleton`**：`{α : A | (O ∩ F α).Nonempty}.Subsingleton` は「異なる集合の個数」ではなく「添字 $\alpha \in A$ の個数」が高々 1 であることを要求する。そのため、$\alpha \neq \beta$ に対して $F(\alpha) = F(\beta) \neq \emptyset$ となる重複は仮定 2 によって排除される（一方、$F(\alpha) = F(\beta) = \emptyset$ の重複は $O \cap \emptyset = \emptyset$ のため許される）。結論の条件 2 における $U$ についても同様である。また、$x \in F(\alpha) \cap F(\beta)$ のとき $z = x$ をとれば $\alpha = \beta$ が従うので、添字付き族として互いに素であることも含意する。
- **`Set.Nonempty`**：`(O ∩ F α).Nonempty` は `∃ x : X, x ∈ O ∩ F α`（$O \cap F(\alpha) \neq \emptyset$）と同値。
- **`O` と `O'` の独立性**：結論の条件 2 の `∃ O'` は仮定 2 の `O` と同じ集合である必要はない。
- **`W` に関する制約の欠如**：$W(\alpha)$ どうしが互いに素であることや局所有限・離散であることは仮定されていない（すべて $W(\alpha) = X$ でもよい）。
- **結論に `closure (U α) ⊆ W α` は含まれない**：条件 3 が要求するのは `U α ⊆ W α` のみである（なお、開集合 $O'$ に対して $O' \cap \overline{U(\alpha)} \neq \emptyset \iff O' \cap U(\alpha) \neq \emptyset$ が成り立つため、結論の条件 2 は $\overline{U(\alpha)}$ に対しても同じ局所的単元性／特に添字付きの相互素性を含意する）。
- **暗黙の型クラス仮定**：`[TopologicalSpace X]` は `∀` の束縛下にあり、$X$ 上のすべての位相構造を全称量化している。`Finite`、`Countable`、`Nonempty`、`Decidable` などの追加仮定はなく、添字型 $A$ は `Type 0` 内の非可算型でもよい。
- **開集合外での `S`**：`S` は全域関数 `Set X → ℕ → Set X` だが、主張に影響するのは開集合上の値のみである。

---

## 4. 端点での意味

- **$X$ が空型（`IsEmpty X`）のとき**：
  `T1Space X` は空虚に成り立ち、部分集合は $\emptyset$ のみなので $S(\_, \_) := \emptyset$ により `IsM3 X` が成立する。`L0024.Stmt` の結論は $U(\alpha) := \emptyset$ と取れば（条件 2 は空虚に）成立する。
- **$X$ が一点集合 $\{x\}$ のとき**：
  位相は離散位相のみであり、$S(U, \_) := U$ で `IsM3 X` が成立する。仮定 2 により $F(\alpha) = \{x\}$ となる $\alpha$ は高々 1 つである。存在しなければ $U(\alpha) := \emptyset$、ただ 1 つ $\alpha_0$ が存在すれば（仮定 4 より $W(\alpha_0) = \{x\}$ なので）$U(\alpha_0) := \{x\}$ かつ $\alpha \neq \alpha_0$ では $U(\alpha) := \emptyset$ と取れば成立する。
- **$A$ が空型（`IsEmpty A`）のとき**：
  仮定 1, 3, 4 は空虚に成立し、仮定 2 も $O := X$ で $\{\alpha \in A \mid \dots\} = \emptyset$（`Subsingleton`）となって成立する。結論も唯一の関数 $U : A \to \mathcal{P}(X)$ と $O' := X$ で成立する。
- **すべての $\alpha \in A$ で $F(\alpha) = \emptyset$ のとき**：
  $A$ の大きさに関わらず仮定 1, 2（$O := X$）, 4 が成立し、$U(\alpha) := \emptyset$（$O' := X$）で結論が成立する。
- **すべての $\alpha \in A$ で $W(\alpha) = X$ のとき**：
  仮定 3, 4 は自明に成立する。結論は各 $F(\alpha)$ を含む開集合族 $(U(\alpha))_{\alpha \in A}$ で条件 2 を満たすものの存在を要求する（$X \neq \emptyset$ かつ $|A| \ge 2$ なら $U(\alpha) := X$ は条件 2 に違反する）。
- **`IsM3` における $U = \emptyset$, $U = X$, $n = 0$**：
  - $U = \emptyset$ のとき、$\emptyset = \bigcup_{n \in \mathbb{N}} S(\emptyset, n)$ により、すべての $n \in \mathbb{N}$ で $S(\emptyset, n) = \emptyset$ が強制される（$\overline{\emptyset} = \emptyset$）。
  - $U = X$ のとき、$X = \bigcup_{n \in \mathbb{N}} S(X, n)$ から $X = \bigcup_{n \in \mathbb{N}} \overline{S(X, n)}$ は自動的に従う。
  - $n = 0$ に特別な意味はない。
- **極端な位相の例**：
  - 離散位相の空間では $S(U, n) := U$ で `IsM3 X` が成立し、`L0024.Stmt` も $U := F$ で成立する。
  - 2 点以上の密着位相の空間は `T1Space X` を満たさず、`IsM3 X` は偽。
  - 無限集合上の補有限位相は `T1Space X` を満たすが、1 点を除いた開集合 $U = X \setminus \{x\} \neq \emptyset$ に対し、$S(U, n) \neq \emptyset$ なる $n$ をとると $S(U, n)$ は補有限で稠密となるため $x \in \overline{S(U, n)} \subseteq U$ という矛盾が生じ、`IsM3 X` は偽である。

---

## 5. 空虚さ・自明さについての所見

- **仮定の充足可能性**：
  - `IsM3 X` は離散空間だけでなく非離散な空間でも成立する（例：通常の距離を入れた $\mathbb{R}$ で、開集合 $U$ に対し $S(U, n) := \{x \in \mathbb{R} \mid \exists r > 1/(n+1),\, B(x, r) \subseteq U\}$ と定めれば、開集合性、$U = \bigcup_n S(U, n)$、$\overline{S(U, n)} \subseteq U$、および $U$ に関する単調性を満たす。$U = \emptyset$ では空集合、$U = \mathbb{R}$ では $\mathbb{R}$ になる）。
  - `L0024.Stmt` の仮定 1〜4 も非自明に満たされる（例：離散位相の $X = \mathbb{N}$、$A = \mathbb{N}$、$F(n) = W(n) = \{n\}$）。したがって仮定が矛盾して空虚に真になっているわけではない。
- **主張の自明性**：
  - $U := F$ は $F(\alpha)$ が開集合とは限らないため一般には使えず、$U := W$ は $W(\alpha)$ が条件 2 を満たすとは限らないため一般には使えない。
  - 異なる添字で同じ非空集合 $F(\alpha) = F(\beta) \neq \emptyset$ をとるような自明な反例は仮定 2 によって排除されている。
- **字義上の注意点**：
  - `X` と `A` が `Type 0` に固定されていること、`IsM3` で $S$ の $n$ に関する単調性が直接は課されていないこと、`L0024.Stmt` の結論に `closure (U α) ⊆ W α` が含まれていないことが、コードだけを読んで確認できる主な特徴である。

---

## 6. 一文での要約

宇宙レベル 0 のすべての $T_1$ 位相空間 $X$ が、各開集合 $U$ を「開集合からなり、$U$ の包含に関して単調で、和も閉包の和も $U$ に一致する」可算族 $(S(U, n))_{n \in \mathbb{N}}$ で表現できるならば、宇宙レベル 0 の任意の添字型 $A$ について、各点の開近傍が高々 1 つの添字としか交わらない閉集合族 $(F(\alpha))_{\alpha \in A}$ と各 $F(\alpha) \subseteq W(\alpha)$ を満たす開集合族 $(W(\alpha))_{\alpha \in A}$ に対し、同じく各点の開近傍が高々 1 つの添字としか交わらない開集合族 $(U(\alpha))_{\alpha \in A}$ で、すべての $\alpha \in A$ について $F(\alpha) \subseteq U(\alpha) \subseteq W(\alpha)$ を満たすものが存在する。