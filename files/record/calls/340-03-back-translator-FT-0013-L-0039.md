## 1. 定義の逆翻訳

- **名前**：`Proj.IsClosurePreserving`
  - **展開した意味**：位相空間 $(X, \tau)$ とその部分集合族 $\mathcal{A} \subseteq \mathcal{P}(X)$ に対し、任意の部分族 $\mathcal{A}' \subseteq \mathcal{A}$ をとるとき、$\mathcal{A}'$ の元の合併 $\bigcup \mathcal{A}'$ の閉包が、各元 $A \in \mathcal{A}'$ の閉包の合併 $\bigcup_{A \in \mathcal{A}'} \overline{A}$ と等しいこと。
  - **注意点**：対象 `Proj.L0039.Stmt` には登場しない。
- **名前**：`Proj.IsSigmaClosurePreserving`
  - **展開した意味**：位相空間 $(X, \tau)$ と部分集合族 $\mathcal{B} \subseteq \mathcal{P}(X)$ に対し、自然数添字の族の列 $\mathcal{B}_{\mathrm{seq}} : \mathbb{N} \to \mathcal{P}(\mathcal{P}(X))$ が存在して、$\mathcal{B} = \bigcup_{n \in \mathbb{N}} \mathcal{B}_{\mathrm{seq}}(n)$ かつすべての $n \in \mathbb{N}$ について `Proj.IsClosurePreserving` $(\mathcal{B}_{\mathrm{seq}}(n))$ が成り立つこと。
  - **注意点**：対象 `Proj.L0039.Stmt` には登場しない。
- **名前**：`Proj.IsOpenBase`
  - **展開した意味**：位相空間 $(X, \tau)$ と部分集合族 $\mathcal{B} \subseteq \mathcal{P}(X)$ に対し、(1) すべての $B \in \mathcal{B}$ が $X$ の開集合であり、かつ (2) 任意の $x \in X$ と任意の開集合 $U \subseteq X$ に対し、$x \in U$ ならばある $B \in \mathcal{B}$ が存在して $x \in B$ かつ $B \subseteq U$ となること。
  - **注意点**：空集合を含むことも禁止されていない。
- **名前**：`Proj.Aux.L0039.cylinder`
  - **展開した意味**：自然数の有限列 $s : \mathrm{List}\ \mathbb{N}$ に対し、写像 $x : \mathbb{N} \to \mathbb{N}$ の集合であって、$i < \mathrm{length}(s)$ を満たすすべての自然数 $i$ について $x(i) = s[i]$（$s$ の 0 始まりの第 $i$ 成分）を満たすもの全体の集合。
  - **注意点**：$s$ の長さ未満の添字でのみ値が拘束され、それ以降の添字 $i \ge \mathrm{length}(s)$ における $x(i)$ には制約がない。
- **名前**：`Proj.Aux.L0039.restrict`
  - **展開した意味**：写像 $x : \mathbb{N} \to \mathbb{N}$ と自然数 $m : \mathbb{N}$ に対し、`Fin m` 上の写像 $i \mapsto x(i)$ から `List.ofFn` によって構成される長さ $m$ のリスト（すなわち $[x(0), x(1), \dots, x(m-1)]$）。
  - **注意点**：定義されているが、`Proj.L0039.Stmt` の本文には一切使用されていない。

## 2. 主張の逆翻訳

`Proj.L0039.Stmt` は次の命題を主張している：

自然数全体 $\mathbb{N}$ 上の任意の位相構造（`TopologicalSpace ℕ` のインスタンス）に対し、その位相が離散位相（`DiscreteTopology ℕ`）であるならば、以下の 5 つの命題がすべて成り立つ（ここで関数空間 $\mathbb{N} \to \mathbb{N}$ には、$\mathbb{N}$ に与えられた当該位相構造から標準的に誘導される直積位相／各点収束位相が入る）：

1. 任意の有限リスト $s : \mathrm{List}\ \mathbb{N}$ に対し、集合 `cylinder s` は $\mathbb{N} \to \mathbb{N}$ において閉集合かつ開集合（`IsClopen`）である。
2. 写像 $s \mapsto \mathrm{cylinder}\ s$ の値域 $\{\mathrm{cylinder}\ s \mid s : \mathrm{List}\ \mathbb{N}\}$ は $\mathbb{N} \to \mathbb{N}$ における `IsOpenBase`（全元が開集合であり、任意の点とその任意の開近傍の間に元をとれる族）であり、かつ集合として可算（`Countable`、すなわち高々可算）である。
3. 任意の 2 つの有限リスト $s, t : \mathrm{List}\ \mathbb{N}$ に対し、$\mathrm{cylinder}\ s \cap \mathrm{cylinder}\ t$ が空でないならば、
   - $\mathrm{length}(s) \le \mathrm{length}(t)$ のとき $\mathrm{cylinder}\ t \subseteq \mathrm{cylinder}\ s$ であり、かつ
   - $\mathrm{length}(t) \le \mathrm{length}(s)$ のとき $\mathrm{cylinder}\ s \subseteq \mathrm{cylinder}\ t$ である。
4. $\mathbb{N} \to \mathbb{N}$ の任意の部分集合 $F, W$ に対し、$F$ が閉集合、$W$ が開集合、かつ $F \subseteq W$ であるならば、ある部分集合 $V \subseteq (\mathbb{N} \to \mathbb{N})$ が存在して、$V$ は閉集合かつ開集合（`IsClopen`）であり、かつ $F \subseteq V$ かつ $V \subseteq W$ となる。
5. $\mathbb{N} \to \mathbb{N}$ の任意の部分集合 $K$ に対し、$K$ がコンパクト（`IsCompact K`）であることと、「$K$ が閉集合であり、かつある写像 $b : \mathbb{N} \to \mathbb{N}$ が存在して、$K$ が集合 $\{x : \mathbb{N} \to \mathbb{N} \mid \forall i \in \mathbb{N},\ x(i) \le b(i)\}$（`Set.univ.pi (fun i => Set.Iic (b i))`）の部分集合である」ことは同値である。

## 3. Lean 特有の振る舞いの影響

- **暗黙の位相インスタンス導出**：主張は `∀ [TopologicalSpace ℕ], DiscreteTopology ℕ → ...` という形で $\mathbb{N}$ 上の位相のみを明示的に量化しているが、`Set (ℕ → ℕ)` に対する `IsClopen`、`IsOpenBase`、`IsClosed`、`IsOpen`、`IsCompact` は、Mathlib の型クラス推論によって、`ℕ` 上のその位相から構成される直積位相（`Pi.topologicalSpace`）を参照する。コード上に直積位相という語が書かれていない点に注意が必要である。
- **`List.getElem` と `List.ofFn` の添字付け**：`s[i]` は 0 始まりであり、`hi : i < s.length` を境界条件として要求する。`restrict x m` の中の `fun i : Fin m => x i` では、`Fin m` から `ℕ` への暗黙の型強制（`Fin.val`）が働いている。
- **`Countable` の意味**：Mathlib の `Set.Countable` は「有限または可算無限」（高々可算、`ℕ` への単射が存在すること）を意味し、無限であることは含意しない。
- **`Set.univ.pi (fun i => Set.Iic (b i))`**：`Set.Iic (b i)` は `{n : ℕ | n ≤ b i}` であり、$\mathbb{N}$ が自然数であるため下限 $0 \le n$ が暗黙に課される（すなわち各成分が $[0, b(i)]$ に収まる直積集合）。
- **切り捨て減算やゼロ除算**：主張や定義の中に減算や除算は出現せず、それらによる影響はない。

## 4. 端点での意味

- **`s = []`（空リスト）のとき**：`i < 0` を満たす自然数 `i` は存在しないため、`∀ (i : ℕ) (hi : i < 0), ...` は空虚に真となる。よって `cylinder []` は全空間 `Set.univ`（すべての $x : \mathbb{N} \to \mathbb{N}$ の集合）に等しい。
  - 第 1 項では全空間が閉かつ開であることを述べ、第 3 項では `s = []` かつ任意の `t` のとき、`0 ≤ t.length` より `cylinder t ⊆ Set.univ` となる。
- **`restrict x 0` のとき**：`Fin 0` は空型であるため、`restrict x 0` は空リスト `[]` を返す。
- **`s.length = t.length` のとき**：第 3 項の両方の含意の前件が成り立つため、`cylinder s ∩ cylinder t` が非空ならば `cylinder t ⊆ cylinder s` かつ `cylinder s ⊆ cylinder t`（すなわち `cylinder s = cylinder t`）が導かれる。
- **`F = ∅` または `W = Set.univ` のとき**：第 4 項において、`F = ∅` なら `V = ∅`、`W = Set.univ` なら `V = Set.univ` をとればよい。
- **`K = ∅` のとき**：第 5 項において、`∅` はコンパクトかつ閉集合であり、任意の $b : \mathbb{N} \to \mathbb{N}$（たとえば定数 $0$ 関数）に対して $\emptyset \subseteq \{x \mid \forall i,\ x(i) \le b(i)\}$ が成り立つ。

## 5. 空虚さ・自明さについての所見

- **前提の非空虚さ**：同じコード内に `example : ∃ (_ : TopologicalSpace ℕ), DiscreteTopology ℕ := ⟨⊥, ⟨rfl⟩⟩` が含まれており、仮定 `DiscreteTopology ℕ` を満たす `TopologicalSpace ℕ` が実際に存在することが確認されている。したがって `L0039.Stmt` の前提は空虚ではない（また `DiscreteTopology ℕ` により `TopologicalSpace ℕ` は離散位相に一意に定まる）。
- **個別要素の非空虚さ**：任意の $s : \mathrm{List}\ \mathbb{N}$ に対し、例えば $i < \mathrm{length}(s)$ で $s[i]$、$i \ge \mathrm{length}(s)$ で $0$ を返す写像が $\mathrm{cylinder}\ s$ に属するため、どの `cylinder s` も空集合ではない。
- **`restrict` の孤立**：`Proj.Aux.L0039.restrict` は補助定義として書かれているが、`L0039.Stmt` には使われておらず、`L0039.Stmt` 自体の真偽には影響しない。
- 主張全体が自明に真・自明に偽となるような型の誤りや量化子の取り違えは見当たらない。

## 6. 一文での要約

`Proj.L0039.Stmt` は、離散位相を備えた $\mathbb{N}$ 上の可算無限直積空間 $\mathbb{N} \to \mathbb{N}$ において、有限接頭辞で定まるシリンダー集合族が開かつ閉な可算開基をなして交われば包含関係にあり、任意の閉集合とそれを含む開集合の間に開かつ閉な集合が挟め、さらに部分集合がコンパクトであることと閉集合かつ各座標が上界関数 $b : \mathbb{N} \to \mathbb{N}$ で抑えられることが同値であることを主張している（なお、補助定義 `Proj.Aux.L0039.restrict` は主張文中では使われていない）。