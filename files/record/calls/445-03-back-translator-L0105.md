## 1. 定義の逆翻訳

### `Proj.Aux.L0105.IsSigmaCPClosedNbhdBase`
- **展開した意味**：任意の宇宙レベルの型 `X : Type*`、その上の位相空間構造 `[TopologicalSpace X]`、部分集合 `M : Set X`、および部分集合族 `ℬ : Set (Set X)` に対して、以下の 3 条件がすべて成り立つことをいう。
  1. ある写像（列）`ℬseq : ℕ → Set (Set X)` が存在して、
     - $\mathcal{B} = \bigcup_{n \in \mathbb{N}} \mathcal{B}_{\mathrm{seq}}(n)$ であり、かつ
     - すべての $n \in \mathbb{N}$ に対して、`IsClosurePreserving (ℬseq n)` が成り立ち、かつすべての $B \in \mathcal{B}_{\mathrm{seq}}(n)$ に対して `IsClosed B`（$B$ は $X$ の閉集合である）が成り立つ。
  2. すべての $B \in \mathcal{B}$ に対して、$M \subseteq \operatorname{interior}(B)$（$M$ は $B$ の内部に含まれる）が成り立つ。
  3. すべての $O : \mathrm{Set}\, X$ に対して、`IsOpen O`（$O$ は $X$ の開集合である）かつ $M \subseteq O$ ならば、ある $B \in \mathcal{B}$ が存在して $B \subseteq O$ となる。
- **注意点**：
  - 述語 `IsClosurePreserving` の定義本体はこのコード片に含まれていない（`Proj.Defs` のインポート先に定義があると見られる）。そのため、このコードだけからは `IsClosurePreserving` が具体的にどのような条件を課しているか（たとえば「任意の部分族の閉包の和がその和の閉包に等しい」等の標準的な閉包保存性かどうか）を確定できない。
  - 列 `ℬseq` に対する単調性（$\mathcal{B}_{\mathrm{seq}}(n) \subseteq \mathcal{B}_{\mathrm{seq}}(n+1)$）や各層の非空性などの追加条件は書かれていない。

### `Proj.Aux.L0105.IsOneCPClosedNbhdBase`
- **展開した意味**：任意の `X : Type*`、`[TopologicalSpace X]`、`M : Set X`、`ℬ : Set (Set X)` に対して、以下の 4 条件がすべて成り立つことをいう。
  1. `IsClosurePreserving ℬ` が成り立つ。
  2. すべての $B \in \mathcal{B}$ に対して `IsClosed B`（$B$ は閉集合である）。
  3. すべての $B \in \mathcal{B}$ に対して $M \subseteq \operatorname{interior}(B)$。
  4. すべての $O : \mathrm{Set}\, X$ に対して、`IsOpen O` かつ $M \subseteq O$ ならば、ある $B \in \mathcal{B}$ が存在して $B \subseteq O$ となる。
- **注意点**：
  - `IsClosurePreserving` の定義本体が未提示である点は同様。
  - コメントには「$n \ge 1$ で $\mathcal{B}_n = \emptyset$ とした `IsSigmaCPClosedNbhdBase` と同値」とあるが、その同値性がコード上で成立するかどうかは `IsClosurePreserving ∅` が成り立つかという外部定義の性質に依存する。

### `Proj.Aux.L0105.IsTransitiveOpenNbhdAssignment`
- **展開した意味**：任意の `X : Type*`、`[TopologicalSpace X]`、`M : Set X`、および写像 `W : X → Set X` に対して、以下の 2 条件が成り立つことをいう。
  1. すべての $z \in X$ に対して、$z \notin M$ ならば、`IsOpen (W z)`（$W(z)$ は開集合）かつ $z \in W(z)$ かつ $W(z) \subseteq M^c$（$M^c = X \setminus M$）。
  2. すべての $z, z' \in X$ に対して、$z \notin M$、$z' \notin M$、および $z' \in W(z)$ がすべて成り立つならば、$W(z') \subseteq W(z)$。
- **注意点**：
  - `W` の定義域は $X$ 全体であり、$z \in M$ のときの $W(z)$ の値には何の制約も課されていない（開集合である必要も、$z$ を含む必要もない）。
  - 第 2 条件の仮定 $z' \notin M$ は、第 1 条件（$W(z) \subseteq M^c$）と $z' \in W(z)$ から自動的に従うため論理的には冗長である。

### `Proj.Aux.L0105.IsSigmaNbhdAssignment`
- **展開した意味**：任意の `X : Type*`、`[TopologicalSpace X]`、`M : Set X`、および写像列 `W : ℕ → X → Set X` に対して、以下の 2 条件が成り立つことをいう。
  1. すべての $n \in \mathbb{N}$ に対して、`IsTransitiveOpenNbhdAssignment M (W n)` が成り立つ。
  2. すべての $K : \mathrm{Set}\, X$ に対して、`IsClosed K`（$K$ は閉集合）かつ $K \subseteq M^c$ ならば、ある $n \in \mathbb{N}$ が存在して
     $$M \cap \operatorname{closure}\left(\bigcup_{z \in K} W\, n\, z\right) = \emptyset$$
     が成り立つ。
- **注意点**：
  - `W : ℕ → X → Set X` に対して、$n$ に関する単調性（例：$W(n+1)(z) \subseteq W(n)(z)$）は要求されていない。
  - $M$ が閉集合であるという仮定はこの定義自体には含まれていない。

### `Proj.Aux.L0105.IsOneNbhdAssignment`
- **展開した意味**：任意の `X : Type*`、`[TopologicalSpace X]`、`M : Set X`、および写像 `W : X → Set X` に対して、以下の 2 条件が成り立つことをいう。
  1. `IsTransitiveOpenNbhdAssignment M W` が成り立つ。
  2. すべての $K : \mathrm{Set}\, X$ に対して、`IsClosed K` かつ $K \subseteq M^c$ ならば、
     $$M \cap \operatorname{closure}\left(\bigcup_{z \in K} W\, z\right) = \emptyset$$
     が成り立つ。
- **注意点**：
  - `IsSigmaNbhdAssignment` から自然数の添字 $n$ を除いた単一の写像版である。ここでも $M$ が閉集合であることは定義自体には要求されていない。

## 2. 主張の逆翻訳

`Proj.L0105.Stmt` は次の命題を主張している：

すべての型 `X : Type`（宇宙レベル 0）、`X` 上のすべての位相空間構造 `[TopologicalSpace X]`、およびすべての部分集合 `M : Set X` に対して、もし `IsClosed M`（`M` が `X` の閉集合である）ならば、次の 2 つの命題がともに成り立つ：
1. ある集合族 `ℬ : Set (Set X)` が存在して `Aux.L0105.IsSigmaCPClosedNbhdBase M ℬ` が成り立つことと、ある写像列 `W : ℕ → X → Set X` が存在して `Aux.L0105.IsSigmaNbhdAssignment M W` が成り立つことは同値（$\leftrightarrow$）である。
2. ある集合族 `ℬ : Set (Set X)` が存在して `Aux.L0105.IsOneCPClosedNbhdBase M ℬ` が成り立つことと、ある写像 `W : X → Set X` が存在して `Aux.L0105.IsOneNbhdAssignment M W` が成り立つことは同値（$\leftrightarrow$）である。

## 3. Lean 特有の振る舞いの影響
- **宇宙レベルの制限**：5 つの補助定義はいずれも `{X : Type*}` と任意の宇宙レベルで定義されているが、主主張 `Proj.L0105.Stmt` は `∀ (X : Type)` として宇宙レベル 0 に固定されている。したがって `L0105.Stmt` 自体は `Type 1` 以上の大きな位相空間については述べていない。
- **全域写像による部分領域の表現**：`X \ M` 上の割り当てを `X → Set X` という全域関数で表し、$z \notin M$ のときにだけ条件を課している。$z \in M$ のときの値は任意だが、`IsSigmaNbhdAssignment` と `IsOneNbhdAssignment` の和集合も $K \subseteq M^c$ なる $z \in K$ にわたって取られるため、$z \in M$ での値は評価に影響しない。
- **外部定義への依存**：`IsClosurePreserving` がこのコード片内に定義されていないため、その正確な意味は `Proj.Defs`（およびそれが参照する Mathlib 定義）に依存する。もし `IsClosurePreserving` の実装が通常の数学的意図と異なっていれば、近傍基側の条件の意味が変質する。
- **添字のない族 vs 添字付き列**：`ℬ` は `Set (Set X)`（重複のない集合の集合）であり、`ℬseq : ℕ → Set (Set X)` は自然数添字の集合の列である。自然数 $\mathbb{N}$ は 0 を含み、各 $\mathcal{B}_{\mathrm{seq}}(n)$ が互いに素であることや単調であることは要求されない。
- **古典論理・選択的構成の許容**：`∃ ℬ` や `∃ W` には計算可能性の制約がなく、選択公理を用いた非構成的存在も許容される。

## 4. 端点での意味
- **$X = \mathrm{Empty}$ のとき**：唯一の部分集合 $M = \emptyset$ は閉集合である。
  - 近傍基側：$O = \emptyset$ を取ると条件 (3)/(4) より $\emptyset \in \mathcal{B}$ が必須となり、$\mathcal{B} = \{\emptyset\}$（および $\mathcal{B}_{\mathrm{seq}}(n) = \{\emptyset\}$）が唯一の候補となる（条件が成立するかは `IsClosurePreserving {∅}` の真偽に依存する）。
  - 割り当て側：$z : \mathrm{Empty}$ は存在せず $K = \emptyset$ のみなので、一意の写像 $W : \mathrm{Empty} \to \mathrm{Set}\,\mathrm{Empty}$ に対して自明に成立する。
- **$M = \emptyset$（一般の位相空間 $X$）のとき**：`IsClosed ∅` は常に成り立つ。
  - 近傍基側：$O = \emptyset$ に対して $B \subseteq \emptyset$ なる $B \in \mathcal{B}$ が必要なため $\emptyset \in \mathcal{B}$ が必須となる。$\mathcal{B} = \{\emptyset\}$ とおけば閉集合条件と $M \subseteq \operatorname{interior}(B)$ と被覆条件はすべて満たされ、あとは `IsClosurePreserving {∅}` が成り立つかどうかに帰着する。
  - 割り当て側：$M^c = X$ 全体となるが、すべての $z \in X$ に対して $W(z) = X$（`Set.univ`）と定数に取れば、$W(z)$ は開で $z$ を含み推移的であり、さらに $M = \emptyset$ なので $M \cap \operatorname{closure}(\dots) = \emptyset$ が任意の $K$ で無条件に成り立つ。したがって割り当て側の条件は常に真である。
  - これより、`L0105.Stmt` が成立するためには少なくとも `IsClosurePreserving {∅}` が真であることが必要となる。
- **$M = X$（`Set.univ`）のとき**：`IsClosed Set.univ` は常に成り立つ。
  - 近傍基側：$M \subseteq \operatorname{interior}(B)$ より $B = X$ のみが許され、$O = X$ に対して $\mathcal{B} = \{X\}$ が唯一の候補となる（`IsClosurePreserving {Set.univ}` の成立に依存する）。
  - 割り当て側：$z \notin X$ は存在せず、$K \subseteq X^c = \emptyset$ より $K = \emptyset$ のみとなるため、任意の $W$ に対して空虚・自明に成立する。
- **$K = \emptyset$（分離条件の端点）**：`IsClosed ∅` かつ $\emptyset \subseteq M^c$ だが、$\bigcup_{z \in \emptyset} W(z) = \emptyset$ かつ $\operatorname{closure}(\emptyset) = \emptyset$ であるため、$M \cap \emptyset = \emptyset$ となり常に自明に満たされる。

## 5. 空虚さ・自明さについての所見
- **仮定の空虚性はない**：コード内の `example` が `X = Empty`, `M = ∅` を与えているとおり、全称命題の前件 `IsClosed M` を満たす対象は存在し、空虚に真となることはない。
- **主張の非自明性**：一般の位相空間の閉集合 $M$ に対しては、近傍基側も割り当て側も成立しない場合があり得るため、両辺が常に真（または常に偽）となって同値性が自明化する構造ではない。ただし、このコード片に定義が含まれない `IsClosurePreserving` が、万が一 `Proj.Defs` で自明な述語（恒真・恒偽など）として定義されていた場合には、それに応じて近傍基側の条件が自明化し得るため、`Proj.Defs` 側の確認が必要である。

## 6. 一文での要約
任意の宇宙レベル 0 の位相空間 $X$ とその閉部分集合 $M$ に対して、$M$ が（外部定義の `IsClosurePreserving` に基づく）$\sigma$-CP 閉近傍基（または 1-CP 閉近傍基）を持つことと、$M^c$ 上で各点に開かつ推移的な近傍を割り当てて任意の閉集合 $K \subseteq M^c$ に対するその近傍の和集合の閉包が $M$ と交わらないようにできる写像列（または単一の写像）が存在することとが同値である、という主張。
