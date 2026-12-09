## 1. 定義の逆翻訳

### `Proj.IsM3`
- **名前**: `Proj.IsM3 {X : Type*} [TopologicalSpace X]`（宇宙多相な型 `X` とその上の位相構造を引数にとる命題）
- **展開した意味**:
  次の2つの条件の連言である：
  1. `T1Space X` が成り立つ（Mathlib の $T_1$ 空間の型クラスを満たす）。
  2. 写像 $S : \mathcal{P}(X) \to \mathbb{N} \to \mathcal{P}(X)$ が存在して、次の2条件を満たす：
     - $X$ の任意の開集合 $U$ に対して：
       - 任意の自然数 $n \in \mathbb{N}$ について $S(U, n)$ は $X$ の開集合であり、
       - $U = \bigcup_{n \in \mathbb{N}} S(U, n)$ が成り立ち、かつ
       - $U = \bigcup_{n \in \mathbb{N}} \overline{S(U, n)}$ が成り立つ（$\overline{A}$ は `closure A` すなわち $A$ の閉包）。
     - $X$ の任意の開集合 $U, V$ に対して、もし $U \subseteq V$ ならば、任意の自然数 $n \in \mathbb{N}$ に対して $S(U, n) \subseteq S(V, n)$ が成り立つ。
- **注意点**:
  - 写像 $S$ の第1引数の型は開集合に制限された部分型ではなく `Set X` 全体である。ただし、$S(U, n)$ に対する条件は `IsOpen U` を満たす $U$ にのみ課されている。
  - $U = \bigcup_{n \in \mathbb{N}} \overline{S(U, n)}$ より、すべての開集合 $U$ と $n \in \mathbb{N}$ に対して $\overline{S(U, n)} \subseteq U$ が自動的に従う。
  - `ℕ` は $0$ を含む自然数 $\{0, 1, 2, \dots\}$ である。

### `Proj.Aux.L0023.IsDiscreteClosedFamily`
- **名前**: `Proj.Aux.L0023.IsDiscreteClosedFamily {X : Type*} [TopologicalSpace X] (ℱ : Set (Set X))`
- **展開した意味**:
  $X$ の部分集合の集合 $\mathcal{F} \subseteq \mathcal{P}(X)$ について、次の2つの条件の連言である：
  1. $\mathcal{F}$ に属するすべての集合 $F$ は $X$ の閉集合である（$\forall F \in \mathcal{F},\ \mathrm{IsClosed}\,F$）。
  2. $X$ の任意の点 $z$ に対して、$X$ の開集合 $O$ が存在して、$z \in O$ を満たし、かつ集合 $\{F \in \mathcal{F} \mid O \cap F \neq \emptyset\}$ が `Set.Subsingleton`（すなわち、要素数が $0$ または $1$：任意の $F_1, F_2 \in \mathcal{F}$ について $O \cap F_1 \neq \emptyset$ かつ $O \cap F_2 \neq \emptyset$ ならば $F_1 = F_2$）である。
- **注意点**:
  - $\mathcal{F}$ の型は `Set (Set X)`（部分集合の「集合」）であり、添字付きの族ではない。そのため、$\mathcal{F}$ 内で同じ部分集合が重複して現れて区別されることはない。
  - $\emptyset \in \mathcal{F}$ であっても、任意の $O$ に対して $O \cap \emptyset = \emptyset$ なので $\{F \in \mathcal{F} \mid (O \cap F).\mathrm{Nonempty}\}$ の元にはならず、条件2の妨げにはならない。

## 2. 主張の逆翻訳

`Proj.L0035.Stmt` は次の命題である：

宇宙レベル $0$ の任意の型 $X$（`X : Type`）と、その上の任意の位相構造 `[TopologicalSpace X]` に対して、もし `Proj.IsM3 X` が成り立つならば、列 $\mathcal{N}_{\mathrm{seq}} : \mathbb{N} \to \mathcal{P}(\mathcal{P}(X))$（各自然数 $r$ に $X$ の部分集合の集合 $\mathcal{N}_{\mathrm{seq}}(r)$ を対応させる写像）が存在して、次の2条件を満たす：
1. 任意の自然数 $r \in \mathbb{N}$ に対して、`Proj.Aux.L0023.IsDiscreteClosedFamily` $(\mathcal{N}_{\mathrm{seq}}(r))$ が成り立つ（すなわち、各 $\mathcal{N}_{\mathrm{seq}}(r)$ の元はすべて閉集合であり、かつ任意の $z \in X$ に対して、$z$ を含むある開集合 $O$ と空でない交わりを持つ $\mathcal{N}_{\mathrm{seq}}(r)$ の元は高々1つである）。
2. $X$ の任意の点 $p$ と、$X$ の任意の開集合 $U$ に対して、もし $p \in U$ ならば、ある自然数 $r \in \mathbb{N}$ とある集合 $D \in \mathcal{N}_{\mathrm{seq}}(r)$ が存在して、$p \in D$ かつ $D \subseteq U$ が成り立つ。

## 3. Lean 特有の振る舞いの影響

- **宇宙レベル `Type` vs `Type*`**:
  `IsM3` と `IsDiscreteClosedFamily` は任意の宇宙レベル `Type*` で定義されているが、`L0035.Stmt` の量化子は `∀ (X : Type)`（すなわち `Type 0` のみ）に制限されている。そのため、高階の宇宙（`Type 1` など）に属する位相空間については主張の対象外となっている。
- **集合の集合 `Set (Set X)` の表現**:
  `𝒩seq r : Set (Set X)` は「族（添字付き写像）」ではなく「集合の集合」である。仮に添字付き族 `(i : I) → Set X` で定義されていれば同じ集合が異なる添字で2回現れると `Subsingleton` 条件で禁止されるが、`Set (Set X)` では集合として等しければ1つの元とみなされるため、重複による失敗は起きない。
- **自然数の範囲と演算**:
  `ℕ` は $0$ から始まる自然数である。切り捨て減算やゼロ除算などの演算はコード内に一切現れないため、それらによる影響はない。
- **開集合の型**:
  `S : Set X → ℕ → Set X` や `U : Set X` はサブタイプ `{U : Set X // IsOpen U}` ではなく `Set X` と命題 `IsOpen U` の組で表現されている。そのため、非開集合に対する `S` の値は完全に任意であるが、主張の真偽には影響しない。

## 4. 端点での意味

- **$X$ が空集合（空な型）のとき**:
  `T1Space Empty` は空虚に真である。$X$ の開集合は $\emptyset$ のみであり、$S(U, n) = \emptyset$ とおけば `IsM3 Empty` が成り立つ。結論側では $\mathcal{N}_{\mathrm{seq}}(r) = \emptyset$ とおけば、$\forall F \in \emptyset$、$\forall z \in X$、$\forall p \in X$ の量化子がすべて空虚に真となり、主張全体が成り立つ。
- **$X$ が一点集合（単元型）のとき**:
  `T1Space` は真であり、開集合は $\emptyset$ と $X$ 全体のみである。$S(U, n) = U$ とおけば `IsM3 X` が成り立つ。$\mathcal{N}_{\mathrm{seq}}(r) = \{X\}$ とおくと、$X$ は閉集合であり、点 $z$ に対し $O = X$ をとれば $O$ と交わる元は $X$ の1個だけなので `IsDiscreteClosedFamily` が成り立つ。また $p \in U$ ならば $U = X$ なので $D = X$ が $p \in D \subseteq U$ を満たす。
- **$U = \emptyset$ のとき**:
  `IsM3` の条件より $\emptyset = \bigcup_{n} \overline{S(\emptyset, n)}$ となるため、すべての $n$ について $S(\emptyset, n) = \emptyset$ であることが強制される。また `L0035.Stmt` の条件2では仮定 $p \in \emptyset$ が偽であるため空虚に真となる。
- **$\mathcal{N}_{\mathrm{seq}}(r) = \emptyset$ や $\emptyset \in \mathcal{N}_{\mathrm{seq}}(r)$ のとき**:
  $\emptyset$ は閉集合であり、どの開集合 $O$ とも交わらないため、これらが存在しても `IsDiscreteClosedFamily` の妨げにならない。一方、条件2では $p \in D$ が要求されるため $D = \emptyset$ が条件2の証人として選ばれることはない。

## 5. 空虚さ・自明さについての所見

- **前件の充足可能性（非空虚性）**:
  仮定 `IsM3 X` は空空間、一点空間、有限離散空間などで容易に満たされるため、前件が常に偽になって主張が空虚に真であるということはない。
- **自明性について**:
  仮定の `IsM3` を使わず `T1Space X` だけからこの結論が直ちに成り立つわけではない。たとえば、各点からなる単元集合族 $\{\{x\} \mid x \in X\}$ をとれば $T_1$ 空間では各元が閉集合であり条件2も $D = \{p\}$ で満たせるが、一般の $T_1$ 空間では点 $z$ の任意の開近傍 $O$ が2点以上を含み得るため `Set.Subsingleton` の条件が破れる。また各点に1つずつ別の $r$ を割り当てることも、$X$ が非可算のときには `r : ℕ` が可算個しかないため不可能である。したがって、主張は形式上・論理構造上において自明に真（または自明に偽）にはなっていない。
- **出力される集合 $D$ の性質に関する注意**:
  条件2で得られる集合 $D$ には「$p \in D \subseteq U$」と「$D$ が閉集合である（条件1より）」ことのみが要求されており、$D$ が $p$ の近傍であること（すなわち $p \in \mathrm{interior}(D)$）や開集合であることは要求されていない。

## 6. 一文での要約

任意の宇宙レベル $0$ の位相空間 $X$ が $T_1$ であり、かつ開集合に対して包含を保ち、各段階が開集合で和も閉包の和も元の開集合に一致する可算列 $S(U, n)$ を持つならば、各々が閉集合族であって任意の点の周りに高々1個の元しか交わらない開近傍を持つような可算個の部分集合族の列 $(\mathcal{N}_{\mathrm{seq}}(r))_{r \in \mathbb{N}}$ が存在し、任意の点 $p$ とその任意の開近傍 $U$ に対して $p \in D \subseteq U$ を満たす元 $D \in \bigcup_{r \in \mathbb{N}} \mathcal{N}_{\mathrm{seq}}(r)$ を選べる。
