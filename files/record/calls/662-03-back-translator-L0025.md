## 1. 定義の逆翻訳

### `Proj.IsM3`
- **名前**: `Proj.IsM3`（引数：`X : Type*`、型クラス引数：`[TopologicalSpace X]`、返り値：`Prop`）
- **展開した意味**:
  位相空間 $X$ が次の 2 つの条件をともに満たすという命題：
  1. $X$ は `T1Space` である（Mathlib の定義では、すべての $x \in X$ に対して単元集合 $\{x\}$ が閉集合である）。
  2. 写像 $S : \mathcal{P}(X) \to \mathbb{N} \to \mathcal{P}(X)$ が存在して、次の 2 条件を満たす：
     - (a) $X$ のすべての開集合 $U$ に対して、
       - すべての自然数 $n \in \mathbb{N}$ について $S(U, n)$ は $X$ の開集合であり、
       - $U = \bigcup_{n \in \mathbb{N}} S(U, n)$ であり、かつ
       - $U = \bigcup_{n \in \mathbb{N}} \overline{S(U, n)}$ である（ここで $\overline{A}$ は $A$ の $X$ における閉包 `closure A`）。
     - (b) $X$ のすべての開集合 $U, V$ に対して、$U \subseteq V$ ならば、すべての自然数 $n \in \mathbb{N}$ について $S(U, n) \subseteq S(V, n)$ である。
- **注意点**:
  - $S$ の第 1 引数の型は開集合の型ではなく `Set X` 全体であるが、条件 (a), (b) が課されているのは `IsOpen U`、`IsOpen V` の場合だけである。開集合でない部分集合 $U$ に対する $S(U, n)$ の値には制約がない。
  - 常に $S(U, n) \subseteq \overline{S(U, n)}$ であるため、$U = \bigcup_{n} S(U, n)$ と $U = \bigcup_{n} \overline{S(U, n)}$ の両方が成り立つことは、$U = \bigcup_{n} S(U, n)$ かつすべての $n$ で $\overline{S(U, n)} \subseteq U$ であることと同値だが、コード上は 2 つの等式として書かれている。
  - $n$ に関する単調性（例：$S(U, n) \subseteq S(U, n+1)$）は要求されていない。
  - `X : Type*` と宇宙多相に定義されている。

### `Proj.L0025.Stmt`
- **名前**: `Proj.L0025.Stmt`（`abbrev` による `Prop` の定義）
- **展開した意味**: 次節「2. 主張の逆翻訳」を参照。
- **注意点**: `IsM3` と異なり、空間 $X$ および添字型 $A$ の宇宙レベルが `Type`（すなわち `Type 0`）に固定されている。

---

## 2. 主張の逆翻訳

`Proj.L0025.Stmt` は、量化子の順序どおりに字義どおり読むと次の命題である：

> 宇宙レベル $0$ のすべての型 $X$（`X : Type`）と、$X$ 上のすべての位相構造に対して、もし $X$ が `Proj.IsM3 X` を満たすならば、次の **(I)** と **(II)** の両方が成り立つ。
>
> **(I)** $X$ の部分集合の任意の族 $\mathcal{W} \subseteq \mathcal{P}(X)$ に対して、
> - すべての $W \in \mathcal{W}$ が $X$ の開集合であり、かつ
> - $\bigcup \mathcal{W} = X$（すなわち $X$ のすべての元がいずれかの $W \in \mathcal{W}$ に属する）
>
> であるならば、$X$ の部分集合の族 $\mathcal{O} \subseteq \mathcal{P}(X)$ が存在して、次をすべて満たす：
> 1. すべての $O \in \mathcal{O}$ は $X$ の開集合である。
> 2. $\bigcup \mathcal{O} = X$ である。
> 3. すべての $O \in \mathcal{O}$ に対して、ある $W \in \mathcal{W}$ が存在して $O \subseteq W$ である。
> 4. すべての $z \in X$ に対して、$X$ の開集合 $Q$ が存在して、$z \in Q$ かつ集合 $\{O \in \mathcal{O} \mid Q \cap O \neq \emptyset\}$ は有限集合である。
>
> **(II)** 宇宙レベル $0$ のすべての型 $A$（`A : Type`）と、すべての写像 $D : A \to \mathcal{P}(X)$ に対して、
> - すべての $z \in X$ に対して、$X$ の開集合 $P$ が存在して、$z \in P$ かつ集合 $\{\alpha \in A \mid P \cap D(\alpha) \neq \emptyset\}$ は有限集合である
>
> ならば、写像 $W : A \to \mathcal{P}(X)$ が存在して、次をすべて満たす：
> 1. すべての $\alpha \in A$ に対して $W(\alpha)$ は $X$ の開集合である。
> 2. すべての $\alpha \in A$ に対して $D(\alpha) \subseteq W(\alpha)$ である。
> 3. すべての $z \in X$ に対して、$X$ の開集合 $Q$ が存在して、$z \in Q$ かつ集合 $\{\alpha \in A \mid Q \cap W(\alpha) \neq \emptyset\}$ は有限集合である。

---

## 3. Lean 特有の振る舞いの影響

- **宇宙レベルの固定（`Type` vs `Type*`）**:
  `IsM3` は `X : Type*` と宇宙多相だが、`L0025.Stmt` では `X : Type` および `A : Type`（いずれも宇宙レベル $0$ の `Type 0`）に限定されている。より高い宇宙レベルにある位相空間や添字型については主張していない。
- **集合の集合（(I)）と添字付き族（(II)）の表現の違い**:
  - (I) では $\mathcal{W}, \mathcal{O} : \mathrm{Set}(\mathrm{Set}\, X)$ として定式化されているため、同じ部分集合の重複は区別されない。また、$\mathcal{O}$ の元が空集合であることは禁止されていない（$\emptyset$ は開集合であり、$\mathcal{W}$ が非空なら任意の $W \in \mathcal{W}$ に対して $\emptyset \subseteq W$、かつ $Q \cap \emptyset = \emptyset$ となる）。
  - (II) では添字型 `A : Type` と写像 `D, W : A → Set X` として定式化されているため、異なる添字 $\alpha \neq \beta$ が同じ部分集合（特に空集合）を指すことが許される。仮定および結論の有限性条件は「$P$（または $Q$）と非空に交わる添字 $\alpha \in A$ の集合」が有限（`Set.Finite`）であることである。
- **$D(\alpha)$ に対する追加仮定の不在**:
  (II) の $D : A \to \mathcal{P}(X)$ には、閉集合であること、非空であること、互いに素であることといった仮定は一切付いていない。任意の部分集合族に対して、各点の開近傍が有限個の添字としか交わらないことだけを仮定している。
- **自然数 $\mathbb{N}$ と `Set.Finite`**:
  `IsM3` の $\mathbb{N}$ は $0$ を含む自然数全体である。`Set.Finite` は古典論理的な有限性（有限型と一対一対応する／`Finite` インスタンスが存在する）であり、計算可能な列挙は要求されない。算術の切り捨て減算やゼロ除算はコード中に出現しない。

---

## 4. 端点での意味

- **$X$ が空集合（空型）の場合**:
  - `IsM3 X`: `T1Space X` は空虚に成り立ち、$S(U, n) = \emptyset$ ととれば条件をすべて満たすため真である。
  - (I): $\mathcal{W}$ は空集合族 $\emptyset$ でも $\{\emptyset\}$ でも $\bigcup \mathcal{W} = \emptyset = \mathrm{Set.univ}$ を満たす。いずれの場合も $\mathcal{O} = \emptyset$ とおけば、1〜4 の条件がすべて（一部は空虚に）成り立つ。
  - (II): 任意の $A, D$ について仮定は $\forall z : X, \dots$ のため空虚に真である。$W(\alpha) = \emptyset$ とおけば、$D(\alpha) = \emptyset \subseteq \emptyset$ であり、すべての条件が成り立つ。
- **$X$ が 1 点集合（単元型）の場合**:
  - 唯一の位相において `T1Space X` および `IsM3 X`（$S(U, n) = U$）が成り立つ。
  - (I): $\bigcup \mathcal{W} = X$ より $X \in \mathcal{W}$。$\mathcal{O} = \{X\}$ ととればすべての条件が成り立つ。
  - (II): 唯一の点 $z$ の開近傍は $X$ のみなので、仮定は $\{\alpha \in A \mid D(\alpha) \neq \emptyset\}$ が有限であることを意味する。$W(\alpha) = D(\alpha)$ とおけば、すべての部分集合が開集合であるため結論が成り立つ。
- **$\mathcal{W} = \emptyset$ の場合（(I)）**:
  - $\bigcup \emptyset = \emptyset$ なので、$X$ が非空なら仮定 `⋃₀ 𝒲 = Set.univ` が偽となり含意は空虚に真。$X$ が空なら上述のとおり $\mathcal{O} = \emptyset$ で真。
- **$A$ が空型の場合（(II)）**:
  - 仮定は $P = X$ ととれば $\{\alpha \in A \mid \dots\} = \emptyset$ が有限なので常に成り立つ。結論も唯一の空写像 $W : A \to \mathcal{P}(X)$ に対して成り立つ。
- **$D(\alpha) = \emptyset$ となる $\alpha$ が無限個ある場合（(II)）**:
  - $D(\alpha) = \emptyset$ の添字は任意の $P$ に対して $P \cap D(\alpha) = \emptyset$ なので、仮定の有限性には影響しない。結論ではそのような $\alpha$ に対して $W(\alpha) = \emptyset$ を選べば、$D(\alpha) \subseteq W(\alpha)$、開集合性、および有限性条件をすべて損なわず満たせる。

---

## 5. 空虚さ・自明さについての所見

- **空虚ではない**:
  `IsM3 X` を満たす宇宙レベル $0$ の位相空間 $X$ は存在する（例：空集合、単元集合、あるいは任意の離散空間 `X : Type` に対して $S(U, n) = U$ とおけば `T1Space X` およびすべての条件が成り立つ）。また、(I) の前件を満たす $\mathcal{W}$（例：$\{X\}$）や、(II) の前件を満たす $(A, D)$（例：有限型 $A$ と任意の $D$）も存在する。よって主張は空虚に真ではない。
- **自明ではない**:
  一般の位相空間に対して `IsM3 X` が (I) および (II) を導くかどうかは、定義の単なる言い換えではなく非自明な主張である。また、仮定と結論の間に型エラーや定義の崩れによって自明に真・偽になる箇所は見当たらない。

---

## 6. 一文での要約

`Proj.L0025.Stmt` は、宇宙レベル $0$ の任意の $T_1$ 位相空間 $X$ が、開集合の包含を保つ可算個の開集合の族 $S(U, n)$ であって $U = \bigcup_n S(U, n) = \bigcup_n \overline{S(U, n)}$ を満たすものをもつならば、(I) 任意の開被覆 $\mathcal{W}$ が各点の開近傍と有限個しか交わらない開細分 $\mathcal{O}$ をもち、かつ (II) 宇宙レベル $0$ の添字型 $A$ で添字付けられた任意の（各点の開近傍と有限個の添字でしか交わらない）部分集合族 $D$ が、同じ性質をもつ開集合族 $W$ で成分ごとに包含される、という主張である。
