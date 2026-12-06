# SPEC: P1

## 1. 主張（明示形）

本問題は、与えられた決定問題の真偽を確定し、真であれば肯定命題を、偽であれば否定命題を証明することを求めるものである。

- **肯定命題 $(P)$**：任意の位相空間 $(X, \tau)$（集合論 ZFC における任意の集合 $X$、Lean 4 では対象となる宇宙上の任意の型 $X$）に対し、$(X, \tau)$ が $M_3$ 空間（層状空間）であるならば、$(X, \tau)$ は $M_1$ 空間である。
  $$\forall (X, \tau),\quad \mathrm{IsM3}(X, \tau) \implies \mathrm{IsM1}(X, \tau)$$
- **否定命題 $(\neg P)$**：$M_3$ 空間であって、$M_1$ 空間でない位相空間 $(X, \tau)$ が存在する。
  $$\exists (X, \tau),\quad \mathrm{IsM3}(X, \tau) \land \neg\,\mathrm{IsM1}(X, \tau)$$

（注：$M_1$、$M_2$、$M_3$ の各定義および前提となる分離公理は第2節の通り固定する。）

## 2. 定義

すべての概念は、問題文の「Strict Definitions」および標準的な一般位相空間論の文献（[文献: Ceder 1961][要確認]、[文献: Borges 1966][要確認]、[文献: Gruenhage の survey][要確認]）に沿って以下のように定義する。以下、$(X, \tau)$ を位相空間とし、$\overline{A}$ は $A \subseteq X$ の閉包、$\operatorname{int}(A)$ は $A$ の内部、$\omega = \mathbb{N} = \{0, 1, 2, \dots\}$ は自然数全体の集合を表す。

1. **$T_1$ 空間・正則空間（regular）・$T_3$ 空間**
   - $(X, \tau)$ が **$T_1$ 空間** であるとは、任意の $x \in X$ に対して単元集合 $\{x\}$ が閉集合（$X \setminus \{x\} \in \tau$）であることである（相異なる任意の2点 $x, y \in X$ に対し $x \in U$ かつ $y \notin U$ となる開集合 $U \in \tau$ が存在することと同値）。
   - $(X, \tau)$ が **正則（regular）** であるとは、任意の閉集合 $F \subseteq X$ と任意の点 $x \in X \setminus F$ に対して、互いに素な開集合 $U, V \in \tau$ で $x \in U$ かつ $F \subseteq V$ を満たすものが存在することである（任意の $x \in X$ と任意の開近傍 $W \in \tau$（$x \in W$）に対して $x \in U \subseteq \overline{U} \subseteq W$ を満たす開集合 $U \in \tau$ が存在することと同値）。
   - $(X, \tau)$ が **$T_3$ 空間** であるとは、$T_1$ 空間かつ正則空間であることである。

2. **閉包保存族（closure-preserving family）**
   - 部分集合族 $\mathcal{A} \subseteq \mathcal{P}(X)$ が **閉包保存（closure-preserving）** であるとは、任意の部分族 $\mathcal{A}' \subseteq \mathcal{A}$ に対して
     $$\overline{\bigcup_{A \in \mathcal{A}'} A} = \bigcup_{A \in \mathcal{A}'} \overline{A}$$
     が成り立つことである。（空部分族 $\mathcal{A}' = \emptyset$ に対しては $\overline{\emptyset} = \emptyset$ より成り立つ。また包含 $\bigcup_{A \in \mathcal{A}'} \overline{A} \subseteq \overline{\bigcup_{A \in \mathcal{A}'} A}$ は任意の集合族について成り立つため、実質的な条件は逆包含である。）

3. **$\sigma$-閉包保存族（$\sigma$-closure-preserving family）**
   - 部分集合族 $\mathcal{B} \subseteq \mathcal{P}(X)$ が **$\sigma$-閉包保存（$\sigma$-closure-preserving）** であるとは、列 $\{\mathcal{B}_n\}_{n \in \omega}$（各 $\mathcal{B}_n \subseteq \mathcal{P}(X)$）が存在して、$\mathcal{B} = \bigcup_{n \in \omega} \mathcal{B}_n$ かつすべての $n \in \omega$ に対して $\mathcal{B}_n$ が閉包保存族であることである。（空族 $\mathcal{B}_n = \emptyset$ も許す。）

4. **開基（open base）と $M_1$ 空間**
   - $\mathcal{B} \subseteq \mathcal{P}(X)$ が $(X, \tau)$ の **開基（open base）** であるとは、次の2条件を満たすことである：
     - (i) すべての $B \in \mathcal{B}$ は開集合である（$\mathcal{B} \subseteq \tau$）。
     - (ii) 任意の $x \in X$ と任意の開集合 $U \in \tau$（$x \in U$）に対して、$x \in B \subseteq U$ を満たす $B \in \mathcal{B}$ が存在する。
   - $(X, \tau)$ が **$M_1$ 空間** であるとは、$(X, \tau)$ が $T_3$ 空間であり、かつ $\sigma$-閉包保存な開基 $\mathcal{B}$ を持つことである。（[文献: Ceder 1961][要確認]）

5. **準基（quasi-base）と $M_2$ 空間**
   - $\mathcal{B} \subseteq \mathcal{P}(X)$ が $(X, \tau)$ の **準基（quasi-base）** であるとは、任意の $x \in X$ と任意の開集合 $U \in \tau$（$x \in U$）に対して、
     $$x \in \operatorname{int}(B) \subseteq B \subseteq U$$
     を満たす $B \in \mathcal{B}$ が存在することである。（$B$ 自体は開集合である必要も閉集合である必要もない。）
   - $(X, \tau)$ が **$M_2$ 空間** であるとは、$(X, \tau)$ が $T_3$ 空間であり、かつ $\sigma$-閉包保存な準基 $\mathcal{B}$ を持つことである。（[文献: Ceder 1961][要確認]）

6. **$M_3$ 空間（層状空間, stratifiable space）**
   - $(X, \tau)$ が **$M_3$ 空間（stratifiable space）** であるとは、$(X, \tau)$ が $T_1$ 空間であり、かつ各開集合 $U \in \tau$ に開集合列 $\{U_n\}_{n \in \omega} \in \tau^\omega$ を対応させる写像 $S : \tau \to \tau^\omega$（$S(U)(n) = U_n$）が存在して、次の2条件を満たすことである：
     - (i) 任意の $U \in \tau$ に対して、$U = \bigcup_{n \in \omega} U_n = \bigcup_{n \in \omega} \overline{U_n}$。
     - (ii) 任意の $U, V \in \tau$ に対して、$U \subseteq V \implies \forall n \in \omega,\ U_n \subseteq V_n$。
   - （[文献: Ceder 1961][要確認]、[文献: Borges 1966][要確認]）

## 3. 曖昧さと解釈の候補

| ID | 箇所 | 解釈 | その解釈での主張 | 推奨 | 理由 |
|---|---|---|---|---|---|
| A1 | 問題文全体の形式（「〜か？」） | (1) $P$ または $\neg P$ のいずれかを決定し証明する<br>(2) 排中律 $P \lor \neg P$ を示す | (1) $(\vdash P)$ または $(\vdash \neg P)$<br>(2) $\vdash P \lor \neg P$ | (1) | (2) は古典論理で自明になるため数学的な問題として無意味であり、(1) が本来の意図。 |
| A2 | 「すべての空間」の宇宙・サイズ | (1) 小宇宙（Lean の `Type 0`、通常の ZFC の集合に相当）上の全空間<br>(2) 宇宙多相（Lean の `Type u`）の全空間 | (1) $\forall (X : \mathrm{Type}_0), \mathrm{IsM3}(X) \to \mathrm{IsM1}(X)$（否定は `Type 0` での反例）<br>(2) $\forall \{u\} (X : \mathrm{Type}_u), \mathrm{IsM3}(X) \to \mathrm{IsM1}(X)$ | Lean 設定に依存（人間に確認） | 反例を構成する場合は具体的な小宇宙 `Type 0` 上で構成する方が形式化しやすく、肯定証明なら通常は `Type u` でも同様に証明可能だが、`Problem.lean` と `CheckNeg.lean` の型を合わせる必要がある。 |
| A3 | $M_3$ 空間における $T_3$ 仮定 | (1) $M_3$ の定義には $T_1$ のみを課す（問題文の $M_3$ 定義に忠実）<br>(2) $M_3$ の定義にも最初から $T_3$ を課す（冒頭注記に忠実） | (1) $\mathrm{T1}(X) \land (\exists S, \dots) \to \mathrm{IsM1}(X)$<br>(2) $\mathrm{T3}(X) \land (\exists S, \dots) \to \mathrm{IsM1}(X)$ | (1) | (1) の定義から $x \in U_n \subseteq \overline{U_n} \subseteq U$ により正則性（したがって $T_3$）が直ちに導かれるため両者は同値であり、(1) は仮定が最小かつ $M_3$ の定義文言に忠実。 |
| A4 | $M_3$ 定義の開集合列の単調増大性 | (1) $U_n \subseteq U_{n+1}$ を要求しない<br>(2) $U_n \subseteq U_{n+1}$ を要求する | (1) 単調増大条件なしの層化の存在<br>(2) $U_n \subseteq U_{n+1}$ を満たす層化の存在 | (1) | 問題文の定義は単調増大性を課していない。なお $U'_n = \bigcup_{k \le n} U_k$ をとることで (1) と (2) が同値であることは補題として導出できる。 |
| A5 | $M_3$ の定義の流儀（開集合版 vs 閉集合版） | (1) 開集合 $U$ への開集合列 $U_n$ の割当<br>(2) 閉集合 $F$ への開近傍列 $G(F, n)$ の割当（Borges 1966 流儀 [要確認]） | (1) 問題文の式<br>(2) $F = \bigcap_n G(F, n) = \bigcap_n \overline{G(F, n)}$ かつ単調性 | (1) | 問題文が (1) を「Strict Definitions」として明示しているため。両者の同値性は必要に応じ補題として扱う。 |
| A6 | $M_2$ 準基の要素の性質 | (1) 任意の部分集合の族 $\mathcal{B} \subseteq \mathcal{P}(X)$<br>(2) 閉集合のみからなる族（closed quasi-base） | (1) $B \in \mathcal{B}$ に開閉制約なし<br>(2) すべての $B \in \mathcal{B}$ が閉集合 | (1) | 問題文の定義に忠実。なお $T_3$ 空間上では閉包をとることで両者が同値になることが知られている（[要確認]）。 |
| A7 | $\sigma$-閉包保存の可算和の表現 | (1) $\mathbb{N}$ 添字列の和（空族を許す）<br>(2) 有限個または可算個の非空閉包保存族の和 | (1) $\mathcal{B} = \bigcup_{n \in \mathbb{N}} \mathcal{B}_n$<br>(2) 可算個の族の和集合 | (1) | 空族は自明に閉包保存であるため有限和も $\mathbb{N}$ 添字列に含まれ、Lean の `ℕ` とも直接対応する。 |
| A8 | 集合論的基盤公理 | (1) 標準の ZFC（Lean の標準公理 `propext`, `Classical.choice`, `Quot.sound`）<br>(2) 付加的集合論公理（CH, MA 等）を許す | (1) ZFC 内での証明または反例<br>(2) 追加公理下での証明または反例 | (1) | 問題文に特別な集合論的仮定の記載がないため。ZFC 独立性が疑われる場合はその旨を調査・報告する。 |

## 4. 既知の状況

- **最良の既知結果**：
  - Ceder (1961) [要確認] が $M_1, M_2, M_3$ 空間を導入し、$M_1 \implies M_2 \implies M_3$ を示した上で、逆が成り立つか（特に $M_3 \implies M_1$）を問題として提起した。
  - Borges (1966) [要確認] が $M_3$ 空間を stratifiable spaces と呼び、基本的な性質や特徴付けを発展させた。
  - Gruenhage [要確認: 1976年頃] および Junnila [要確認: 1978年頃] が独立に **$M_3 \implies M_2$** を証明した（問題文にも記載）。これにより $M_2$ 空間と $M_3$ 空間のクラスは一致することが確立されている。
  - 一般に「すべての $M_3$ 空間は $M_1$ 空間か」（Ceder の問題）は、一般位相空間論における長期の未解決問題として知られている（[文献: Gruenhage の survey][要確認]）。
  - 特殊なクラスにおいては肯定結果が知られていると記憶される（いずれも正確な条件・出典は文献調査で確認が必要）：
    - 第一可算 $M_3$ 空間は距離化可能であり、したがって $M_1$ である [要確認]。
    - Lašnev 空間（距離空間の閉連続像）は $M_1$ である（Slaughter 1973 [要確認]）。
    - すべての閉集合が閉包保存な外開基（outer base）を持つ $M_3$ 空間は $M_1$ である（Ito 1984 関連の同値/十分条件 [要確認]）。
    - 強零次元や特定の次元条件・可算性条件の下での部分的肯定結果が存在する [要確認]。
- **知られている障壁**：
  - $M_3 \implies M_2$ によって得られる $\sigma$-閉包保存準基 $\mathcal{B} = \bigcup_{n \in \omega} \mathcal{B}_n$ に対し、各要素の内部をとった族 $\{\operatorname{int}(B) : B \in \mathcal{B}_n\}$ は一般には閉包保存性を保たない。閉集合（あるいは準基の要素）の閉包保存性から、開集合の閉包保存開基を構成する直接的手法が知られていない。
  - 逆に反例の構成を試みても、古典的な非距離化可能 $M_3$ 空間の多く（可算空間や Lašnev 空間、CW 複体の多くなど）は $M_1$ になることが知られており、さらに $M_1$ 性が任意の部分空間へ遺伝するかどうかも（$M_3 \implies M_1$ と密接に関連する未解決問題であり [要確認]）単純な構成を難しくしている。

## 5. 成功基準と副目標の候補

### 完全な解決（主目標）
次のいずれか一方を達成し、非形式の敵対的検証および Lean 4 + Mathlib による機械検証（`sorry` や禁止構文を含まない `check.ps1` PASS）を完了すること：
1. **肯定解決**：命題 $P$（すべての $M_3$ 空間は $M_1$ 空間である）を証明すること。
2. **否定解決**：$M_3$ 空間であって $M_1$ 空間でない具体空間 $(X, \tau)$ を構成し、その $M_3$ 性および非 $M_1$ 性を証明すること。

### 副目標の候補（採用は人間が判断）
未解決問題であり予算が 12 ラウンドであるため、主目標への探索過程で得られる以下の成果を副目標の候補として提案する：
1. **基礎的含意と基本性質の確立・形式化**：$M_1 \implies M_2 \implies M_3$、$M_3 \implies T_3$、および $M_3$ 性の部分空間への遺伝性。
2. **$M_3 \implies M_2$（Gruenhage–Junnila の定理）の自己完結的な証明と Lean 形式化**：既知の最良結果の完全形式化。
3. **特殊クラスにおける $M_3 \implies M_1$ の証明・形式化**：第一可算 $M_3$ 空間、可算 $M_3$ 空間、あるいは特定の追加条件（例：外開基条件、孤立点以外が有限個・離散閉集合など）を満たす $M_3$ 空間が $M_1$ であることの証明。
4. **$M_1$ 性の特徴付け補題の整理と形式化**：たとえば閉集合の閉包保存外開基や正規開集合族を用いた $M_1$ 性の十分条件・同値条件。
5. **反例候補の絞り込み・除外定理**：反例候補となりうる具体的な構成クラス（特定の商空間、可算空間、積空間など）について、$M_3$ 性・$M_1$ 性の判定を与えること。

## 6. 健全性チェック

| ケース | 主張が言っていること | 結果 | 確かめ方 |
|---|---|---|---|
| 空空間 $X = \emptyset$ | $\emptyset$ は $M_3$ かつ $M_1$ | 成り立つ | $T_1$・正則は空に成立。$S(\emptyset)(n) = \emptyset$ で $M_3$。$\mathcal{B} = \emptyset$（$\mathcal{B}_n = \emptyset$）で $\sigma$-閉包保存開基となり $M_1$。 |
| 有限 $T_1$ 空間（一点空間を含む） | 有限 $T_1$ 空間は $M_3$ かつ $M_1$ | 成り立つ | 有限 $T_1$ 空間は離散空間。$S(U)(n) = U$ で $M_3$。単元集合族 $\{\{x\} : x \in X\}$ は有限族なので閉包保存開基となり $M_1$。 |
| 任意の離散空間（無限を含む） | 離散空間は $M_3$ かつ $M_1$ | 成り立つ | 全部分集合が開かつ閉ゆえ $S(U)(n) = U$ で $M_3$。$\mathcal{B} = \{\{x\} : x \in X\}$ とすると、任意の部分族の和集合が閉集合（全集合が閉）であるため $\overline{\bigcup \mathcal{A}'} = \bigcup \mathcal{A}' = \bigcup \{\overline{A} : A \in \mathcal{A}'\}$ となり閉包保存開基を得る。 |
| 距離空間（例：$\mathbb{R}$、Cantor 空間） | 距離空間は $M_3$ かつ $M_1$ | 成り立つ | $U = X$ なら $U_n = X$、$U \neq X$ なら $U_n = \{x : d(x, X \setminus U) > 1/(n+1)\}$ とすると $\overline{U_n} \subseteq U$ かつ単調となり $M_3$。また Nagata–Smirnov の定理より $\sigma$-局所有限開基を持ち、局所有限族は閉包保存であるため $M_1$。 |
| 非 $T_1$ 空間（Sierpiński 空間 $\{0, 1\}$, $\tau = \{\emptyset, \{0\}, \{0, 1\}\}$） | 定義の対象外（もし $T_1$ を外しても $M_3$ にならない） | 定義外（反例にならない） | $U = \{0\}$ に対し $\bigcup_n U_n = \{0\}$ よりある $n$ で $U_n = \{0\}$ となるが、$\overline{\{0\}} = \{0, 1\} \neq \{0\}$ ゆえ $M_3$ 条件に反する。 |
| Sorgenfrey 直線 $\mathbb{R}_l$ | $\mathbb{R}_l$ が $M_3$ かつ非 $M_1$ なら反例になる | 反例にならない（$M_3$ でない [要確認]） | $\mathbb{R}_l$ は第一可算かつ非距離化可能。第一可算 $M_3$ 空間は距離化可能（[要確認]）であるため、$\mathbb{R}_l$ は $M_3$ ではない。 |
| $M_3$ 条件のみからの正則性 | $M_3$ の定義（$T_1$ + 層化）は $T_3$ を含意する | 成り立つ | $x \in U \in \tau$ に対し $U = \bigcup_n U_n$ よりある $n$ で $x \in U_n$ であり、$\overline{U_n} \subseteq \bigcup_k \overline{U_k} = U$ ゆえ $x \in U_n \subseteq \overline{U_n} \subseteq U$ が成り立つ。 |

## 7. 形式化の見通し

| 概念 | Mathlib にありそうか | 注意点 |
|---|---|---|
| 位相空間・開閉集合・内部・閉包（`TopologicalSpace`, `IsOpen`, `interior`, `closure`） | あり（`Mathlib.Topology.Basic` 等） | `TopologicalSpace X` は型クラス引数として扱う。 |
| $T_1$・正則・$T_3$（`T1Space`, `RegularSpace`, `T3Space`） | あり（`Mathlib.Topology.Separation.Basic` 等） | Mathlib の `RegularSpace` が $T_1$ を含むか否か、および `T3Space` が `T1Space ∧ RegularSpace` と一致するか確認が必要。仕様書との一致を確実にするため `T1Space X` と `RegularSpace X` の両方を明示する形が安全。 |
| 閉包保存族（`ClosurePreserving`） | なし（推測） | `Set (Set X)` 上の述語 `∀ 𝒜' ⊆ 𝒜, closure (⋃₀ 𝒜') = ⋃ A ∈ 𝒜', closure A` として自前定義する。`⋃₀` と `⋃` の展開・逆包含の自明性に関する補助補題を用意すると証明が簡潔になる。 |
| $\sigma$-閉包保存族（`SigmaClosurePreserving`） | なし（推測） | `∃ ℬ : ℕ → Set (Set X), B = ⋃ n, ℬ n ∧ ∀ n, ClosurePreserving (ℬ n)` として自前定義。`ℕ` の0始まりによる影響はない（空族 $\emptyset$ でパディング可能なため有限和も同等に扱える）。 |
| 開基（`IsOpenBase` / `TopologicalSpace.IsTopologicalBasis`） | あり（`TopologicalSpace.IsTopologicalBasis`） | Mathlib の `IsTopologicalBasis` の定義が第2節の「各元が開で点と開近傍の間に元が入る」と同値であるか確認し、直接第2節の定義を書いて `IsTopologicalBasis` との同値補題を用意するのが安全。 |
| 準基（`IsQuasiBase`） | なし | `∀ x : X, ∀ U : Set X, IsOpen U → x ∈ U → ∃ B ∈ ℬ, x ∈ interior B ∧ B ⊆ U` として自前定義する。`B` に開集合・閉集合の制約を付けない点に注意。 |
| $M_1, M_2, M_3$ 空間（`IsM1`, `IsM2`, `IsM3`） | なし | `IsM3` の層化写像 `S` は部分型 `{U : Set X // IsOpen U} → ℕ → Set X` ではなく、全域関数 `S : Set X → ℕ → Set X` に `IsOpen U` を仮定として付ける定義にすると、包含関係 `U ⊆ V` での型キャストや依存型の手間を避けられる。また肯定命題の宇宙レベル（`Type 0` vs `Type u`）の統一に注意が必要。 |

## 8. 所見（任意、短く）

本問題は 1961 年に Ceder が提起した一般位相空間論の代表的な未解決問題（$M_3 \implies M_1$ 問題）であり、証明と反例構成の双方の可能性が開かれています。まず文献調査を通じて Gruenhage–Junnila（$M_3 \implies M_2$）、Ito の外開基特徴付け、および既知の部分的肯定クラス（第一可算、Lašnev 空間など）の正確な文献と構造を把握し、それらを土台として基礎理論の検証・形式化を進めつつ、並行して構造的証明の糸口と反例候補の構成可能性を探る方針が有効と考えられます。

## 9. 人間に確認してほしいこと

1. **Lean における宇宙レベルの方針（A2）**：
   - `Problem.lean` / `CheckNeg.lean` の定式化において、空間の型を `X : Type`（すなわち `Type 0`）に固定するか、肯定命題を宇宙多相 `Type u` とするかをご指示ください（反例構成 `CheckNeg.lean` との整合性からは `Type 0` への固定、または肯定は `Type u`・否定は `∃ u (X : Type u)` あるいは `∃ (X : Type 0)` とする方針の選択が必要です）。
2. **副目標の採用可否（第5節）**：
   - 未解決問題かつ予算 12 ラウンドの制約下で、主命題が完全解決しない場合の中間的価値ある成果として、第5節の副目標候補（特に $M_3 \implies M_2$ の証明と形式化、第一可算・可算等の特殊クラスでの $M_3 \implies M_1$、特徴付け補題）のうちどれを採用するかご判断ください。
3. **推奨解釈の承認（第3節）**：
   - 第3節で推奨した解釈（$M_3$ には $T_1$ のみ仮定し単調増大性は課さず開集合列で定義、$M_2$ 準基は任意の部分集合族、ZFC / Lean 標準公理系を前提）で仕様書 `SPEC.md` を確定してよいかご確認ください。

## 10. 人間の解釈決定（G0 記録）

- **A2（宇宙レベル）**: `X : Type`（`Type 0`）に固定。肯定命題は `∀ (X : Type) [TopologicalSpace X], ...`、否定命題は `∃ (X : Type) (_ : TopologicalSpace X), ...` として定式化する。
- **A1, A3〜A8**: 第3節の推奨解釈 `(1)` をすべて承認・採用（$M_3$ には $T_1$ のみ仮定し単調増大性は課さず開集合列で定義、$M_2$ 準基は任意の部分集合族、$\sigma$-閉包保存は $\mathbb{N}$ 添字列、ZFC / Lean 標準公理系を前提）。
- **副目標（第5節）**: 候補2「$M_3 \implies M_2$（Gruenhage–Junnila の定理）の完全形式化」は予算超過リスクのため見送り（除外、必要であれば別フェーズで扱う）。その他の候補（1, 3, 4, 5）は探索過程での副目標候補として保持。
