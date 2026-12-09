## 1. 定義の逆翻訳

### `Proj.IsM3`（`Target.Stmt` 内で参照されている定義）
* **名前**: `Proj.IsM3`
* **展開した意味**:
  任意の宇宙の型 `X` とその上の位相空間構造 `[TopologicalSpace X]` に対し、以下をともに満たすという命題：
  1. `X` は $T_1$ 空間（`T1Space X`）である。
  2. 写像 $S : \mathcal{P}(X) \to \mathbb{N} \to \mathcal{P}(X)$ が存在して、次の2条件を満たす：
     * 任意の開集合 $U \subseteq X$ に対して、
       * すべての $n \in \mathbb{N}$ について $S(U, n)$ は開集合である。
       * $U = \bigcup_{n \in \mathbb{N}} S(U, n)$ が成り立つ。
       * $U = \bigcup_{n \in \mathbb{N}} \overline{S(U, n)}$ が成り立つ（$\overline{\cdot}$ は `X` における閉包 `closure`）。
     * 任意の開集合 $U, V \subseteq X$ が $U \subseteq V$ を満たすならば、すべての $n \in \mathbb{N}$ に対して $S(U, n) \subseteq S(V, n)$ が成り立つ。
* **注意点**:
  * $U$ が開集合でない場合の $S(U, n)$ の値には何の制約もない。
  * $n$ に関する増加性（$S(U, n) \subseteq S(U, n+1)$ 等）は要求されていない。
  * $\overline{S(U, n)} \subseteq U$ は $U = \bigcup_{n \in \mathbb{N}} \overline{S(U, n)}$ から従う。

### `Proj.Aux.Target.IsDiscreteClosedFamily`
* **名前**: `Proj.Aux.Target.IsDiscreteClosedFamily`
* **展開した意味**:
  任意の宇宙の型 `X` とその上の位相空間構造 `[TopologicalSpace X]`、および `X` の部分集合からなる集合 $\mathcal{F} \subseteq \mathcal{P}(X)$ に対し、以下をともに満たすという命題：
  1. $\mathcal{F}$ に属するすべての元 $F$ は、`X` の閉集合である。
  2. すべての点 $z \in X$ に対して、開集合 $O \subseteq X$ が存在し、$z \in O$ であり、かつ集合 $\{ F \in \mathcal{F} \mid O \cap F \neq \emptyset \}$ が `Set.Subsingleton`（すなわち、その集合に属する任意の $F_1, F_2$ について $F_1 = F_2$、言い換えれば要素数が高々 $1$）である。
* **注意点**:
  * $\mathcal{F}$ の型は添字付き族（例：$I \to \mathrm{Set}\, X$）ではなく $\mathrm{Set}\,(\mathrm{Set}\, X)$（部分集合の**集合**）である。したがって、「異なる添字だが集合としては等しい2つの元」を区別する概念が存在しない。
  * 要素数が高々 $1$ かどうかが問われるのは $\{ F \in \mathcal{F} \mid O \cap F \neq \emptyset \}$ に対してのみである。空集合 $\emptyset$ が $\mathcal{F}$ に属していても $O \cap \emptyset = \emptyset$ であるため、この条件には影響しない。
  * もし異なる2元 $F_1, F_2 \in \mathcal{F}$（$F_1 \neq F_2$）に対して $z \in F_1 \cap F_2$ となる点 $z$ があれば、$z \in O$ となる任意の開集合 $O$ が $F_1, F_2$ の両方と非空に交わってしまうため、結果として $\mathcal{F}$ の相異なる元どうしは互いに素になる。

---

## 2. 主張の逆翻訳

### `Proj.Target.Stmt`
量化子の順序どおりに字義どおりに訳すと、以下のとおりである：

任意の型 $X : \mathrm{Type}$（宇宙レベル $0$）およびその上の任意の位相空間構造 $[ \mathrm{TopologicalSpace}\, X ]$ に対して、もし `Proj.IsM3 X` が成り立つならば、次が成り立つ：
$X$ の部分集合からなる任意の集合 $\mathcal{W} : \mathrm{Set}\,(\mathrm{Set}\, X)$ であって、
1. すべての $W \in \mathcal{W}$ が開集合であり、かつ
2. $\bigcup_{W \in \mathcal{W}} W = X$（$\bigcup_0 \mathcal{W} = \mathrm{Set.univ}$）

を満たすものに対して、自然数で添字付けられた列 $\mathcal{F}_{\mathrm{seq}} : \mathbb{N} \to \mathrm{Set}\,(\mathrm{Set}\, X)$ が存在して、次の3条件をすべて満たす：
1. すべての $n \in \mathbb{N}$ に対して、`Proj.Aux.Target.IsDiscreteClosedFamily` $(\mathcal{F}_{\mathrm{seq}}\, n)$ が成り立つ。
2. $\bigcup_{n \in \mathbb{N}} \left(\bigcup_{F \in \mathcal{F}_{\mathrm{seq}}\, n} F\right) = X$（$(\bigcup n : \mathbb{N}, \bigcup_0 \mathcal{F}_{\mathrm{seq}}\, n) = \mathrm{Set.univ}$）が成り立つ。
3. すべての $n \in \mathbb{N}$ とすべての $F \in \mathcal{F}_{\mathrm{seq}}\, n$ に対して、ある $W \in \mathcal{W}$ が存在して $F \subseteq W$ が成り立つ。

---

## 3. Lean 特有の振る舞いの影響

* **宇宙レベルの制限（`Type` vs `Type*`）**:
  `Proj.IsM3` と `Proj.Aux.Target.IsDiscreteClosedFamily` は `X : Type*`（任意の宇宙レベル）で定義されているのに対し、`Proj.Target.Stmt` の先頭の量化子は `∀ (X : Type)`（すなわち `Type 0`、小さな型に固定）になっている。そのため、より高い宇宙 `Type u` ($u \ge 1$) に属する位相空間については `Target.Stmt` は何も主張していない。
* **`Set (Set X)` としての集合族**:
  $\mathcal{W}$ および $\mathcal{F}_{\mathrm{seq}}\, n$ は添字付き族ではなく $\mathrm{Set}\,(\mathrm{Set}\, X)$ である。数学で通常の「閉集合の離散族 $\{F_\alpha\}_{\alpha \in A}$」を扱う場合と異なり、同じ部分集合を重複して含むことは型のレベルで表現できない。空集合以外の閉集合については離散性から自動的に互いに素（重複なし）になるが、空集合 $\emptyset$ については「含まれるか否か」の1通りの状態しか持たない。
* **`ℕ` の範囲と非数値的演算**:
  $\mathbb{N}$ は $0$ を含む自然数全体（$\{0, 1, 2, \dots\}$）である。自然数の減算や除算などは使われていないため、切り捨て減算やゼロ除算による特異な振る舞いはない。
* **空集合と `Set.Nonempty`**:
  `IsDiscreteClosedFamily` において `(O ∩ F).Nonempty` を条件にしているため、$\emptyset \in \mathcal{F}$ であっても $O$ との交わりが空となり、部分集合 $\{F \in \mathcal{F} \mid (O \cap F).\mathrm{Nonempty}\}$ の要素数カウントから除外される。

---

## 4. 端点での意味

* **$X$ が空集合（空な型）のとき**:
  * `T1Space X` は空虚に成り立ち、$S(U, n) = \emptyset$ とおけば `IsM3 X` も成り立つ。
  * 開被覆条件 $\bigcup_0 \mathcal{W} = \mathrm{Set.univ}$ は $\mathcal{W} = \emptyset$ でも $\mathcal{W} = \{\emptyset\}$ でも成り立つ。
  * $\mathcal{F}_{\mathrm{seq}}\, n := \emptyset$（すべての $n$ で空な族）と選べば、`IsDiscreteClosedFamily ∅`、$\bigcup_n \bigcup_0 \emptyset = \emptyset = \mathrm{Set.univ}$、および細分条件（$F \in \emptyset$ に対する全称量化が空虚に真）がすべて成立する。特に $\mathcal{W} = \emptyset$ の場合でも、$\mathcal{F}_{\mathrm{seq}}\, n$ に $\emptyset$ を入れなければ（$\mathcal{F}_{\mathrm{seq}}\, n = \emptyset$ とすれば）細分条件は破綻せず成り立つ。
* **$X$ が一点空間のとき**:
  * $S(\emptyset, n) = \emptyset$、$S(X, n) = X$ として `IsM3 X` が成り立つ。
  * 任意の開被覆 $\mathcal{W}$ には $X$ 自身が属さざるを得ない。$\mathcal{F}_{\mathrm{seq}}\, 0 = \{X\}$、$n \ge 1$ について $\mathcal{F}_{\mathrm{seq}}\, n = \emptyset$ とすれば、$X$ 自身が閉集合であり、$\{X\}$ は高々 $1$ 元なので `IsDiscreteClosedFamily` を満たし、3条件すべてが成り立つ。
* **$\mathcal{W} = \emptyset$（かつ $X$ が非空）のとき**:
  * $\bigcup_0 \emptyset = \emptyset \neq X$ であるため仮定が偽となり、命題は空虚に真になる。
* **$\mathcal{F}_{\mathrm{seq}}\, n = \emptyset$（ある $n$ について空な族）**:
  * `IsDiscreteClosedFamily ∅` は常に真（すべての $F \in \emptyset$ は閉であり、$\{F \in \emptyset \mid \dots\} = \emptyset$ は `Set.Subsingleton`）。よって $\mathcal{F}_{\mathrm{seq}}$ の一部または可算個以外が空族（すなわち有限個の離散閉集合族で被覆できる場合）も許容される。

---

## 5. 空虚さ・自明さについての所見

* **空虚さについて**:
  `IsM3 X` を満たす型 $X : \mathrm{Type}$ およびその開被覆 $\mathcal{W}$ は実在する（例：一点空間、離散空間、可分距離空間など）ため、仮定が常に偽になって主張が空虚に真になることはない。
* **自明さについて**:
  `IsDiscreteClosedFamily` 自体は、`ℱ = ∅` や一点集合 $\{F\}$（$F$ は閉集合）に対しては自明に成り立つ。
  一方、`Target.Stmt` 全体は自明には成り立たない。仮定 `IsM3 X` には開集合 $U$ に対する開集合の可算族 $S(U, n)$（閉包和が $U$ に一致し、$U$ に関して単調）の存在しか書かれておらず、それをそのまま使っても閉集合からなる $\sigma$-離散（可算個の離散閉集合族の和）な開被覆の細分が直接構成されるわけではないため、主張は非自明である。

---

## 6. 一文での要約

`Proj.Target.Stmt` は、宇宙 `Type`（レベル $0$）に属する任意の $T_1$ 位相空間 $X$ が「各開集合 $U$ に対しその閉包の和も元の和も $U$ になるような単調な開集合列 $S(U, n)$ を持つ（`IsM3 X`）」ならば、$X$ の任意の開被覆 $\mathcal{W}$ に対して、各層 $\mathcal{F}_n$ が「閉集合からなり、任意の点が『高々1個の非空な交わりを持つ元としか出会わない開近傍』を持つ集合（`IsDiscreteClosedFamily`）」であって全体の和が $X$ を覆い、かつ各元が $\mathcal{W}$ のいずれかの元に含まれるような可算列 $(\mathcal{F}_n)_{n \in \mathbb{N}}$ が存在する、と主張している。