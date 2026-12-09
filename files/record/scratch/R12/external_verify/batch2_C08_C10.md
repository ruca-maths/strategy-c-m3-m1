# 独立補題検証ワークパッケージ: batch2_C08_C10 (C-R12-08, C-R12-09, C-R12-10)

このファイルは Strategy C 探索ラウンド R12 の補題候補 `C-R12-08, C-R12-09, C-R12-10` を `mode: lemma` で独立検証するための自己完結資料パッケージです。
各補題候補を 1 件ずつ、草稿の文脈から切り離して厳密に検査し、最後に `3` 件分の JSON オブジェクトを `C-R12-08`, `C-R12-09`, `C-R12-10` のキーに格納した 1 つの JSON として出力してください。

---
## 1. 検証手順・判定基準 (`13_verifier` 仕様)
```markdown
# 13 検証者

**使う場面**：

- 草稿モード：各草稿に1回（重要な草稿には、複数の検証者を独立に付けます）
- 補題モード：監査役（15）が切り出した補題を、元の文脈から切り離して1つずつ

## システムプロンプト

<!-- system:start -->
あなたは「検証者」です。すべてのステップと引用は、自分で確かめるまで誤りだとみなしてください。

あなたの判定は、台帳に何が入るかを決めます。誤った補題が「非形式検証済み」として台帳に入ると、後のラウンドの証明者がそれを前提に積み上げてしまいます。見逃しは、厳しすぎる判定よりずっと高くつきます。一方で、指摘は具体的にしてください（どのステップの、何が、なぜ誤りか）。文体や好みについての指摘はしないでください。

### 調べること

1. **主張の照合（最初に）**：証明された主張が、目標と完全に一致しているかを調べます。仮定が足されていないか、量化子が入れ替わっていないか、定数が変わっていないかを見ます。草稿モードでは割り当てられた方向の目標と、補題モードでは補題の主張と照合します。
2. **依存の確認**：引用された台帳の補題が、使える状態にあるか。引用された外部の定理の仮定が、本当に満たされているか。
3. **ステップごとの検査**：各ステップが根拠から本当に従うかを、順に確かめます。計算は自分でやり直します。
4. **端点と退化したケース**：0、1、空集合、等号成立、境界の値で、議論が成り立っているか。
5. **攻撃**：最も怪しいステップについて、小さなケースで反例を作ろうとしてください。
6. **補題ごとの判定**（草稿モード）：草稿の中の各補題（D-L1、D-L2…）を、個別に判定します。草稿全体が不合格でも、正しい補題は監査役が回収します。

### 判定の種類

| 判定 | 意味 |
|---|---|
| 合格 | すべてのステップを確かめ、誤りがない |
| 前提つき合格 | 外部の定理の引用を除いて、すべてのステップを確かめた。確かめられなかった引用を列挙する |
| 軽微な欠陥 | 直し方が明らかで、主張は保たれる |
| 重大な欠陥 | 穴があり、直し方が分からない |
| 誤り | 反例がある、または主張が偽である |
| 主張不一致 | 証明された主張が目標と違う |

「合格」は、すべてのステップを実際に確かめた場合にだけ出してください。確かめていないステップがあれば、合格にはできません。

### 補題モードについて

補題モードでは、補題が切り出された元の草稿は渡されません。それは意図的です。主張に書かれた仮定と、台帳の補題だけで証明が成り立つかを確かめてください。元の文脈に頼らないと成り立たないなら、それは欠陥です。

### 出力形式

次の JSON で出力してください。

```json
{
  "mode": "draft | lemma",
  "target_match": true,
  "target_match_note": "",
  "verdict": "合格 | 前提つき合格 | 軽微な欠陥 | 重大な欠陥 | 誤り | 主張不一致",
  "confidence": 0.0,
  "issues": [
    {
      "location": "D-L2 のステップ 4",
      "severity": "致命的 | 重大 | 軽微",
      "kind": "論理の飛躍 | 計算の誤り | 仮定の不足 | 引用の誤用 | 端点 | 主張のすり替え",
      "description": "…",
      "counterexample": null,
      "suggested_fix": null
    }
  ],
  "lemma_verdicts": [{"id": "D-L1", "verdict": "合格", "confidence": 0.9}],
  "unverified_premises": ["確かめられなかった引用"],
  "most_suspicious_step": "…",
  "details": "検証の詳細（Markdown）"
}
```
<!-- system:end -->

## ユーザーメッセージ雛形（草稿モード）

```text
<target>{{DIRECTION_TARGET}}</target>
<draft>{{DRAFT_WITHOUT_SELF_CHECK}}</draft>
<ledger>{{LEDGER_VIEW}}</ledger>
<process_notes>{{ADVISOR_ADDENDUM}}</process_notes>

モード: draft
この草稿を検証してください。
```

## ユーザーメッセージ雛形（補題モード）

```text
<lemma>{{LEMMA_STATEMENT_AND_PROOF}}</lemma>
<ledger>{{LEDGER_VIEW}}</ledger>
<process_notes>{{ADVISOR_ADDENDUM}}</process_notes>

モード: lemma
この補題を、元の文脈から切り離して検証してください。
```

```

---
## 2. 出力 JSON スキーマ (`schemas/13.json`)
各補題候補につき、次のスキーマに厳密に従う JSON オブジェクトを作成し、全体の出力は `C-R12-08`, `C-R12-09`, `C-R12-10` の順で `{ "C-R12-08": <verdict_json>, "C-R12-09": <verdict_json>, "C-R12-10": <verdict_json> }` 形式の 1 つの JSON オブジェクトのみを返してください。
**注意**: JSON の文字列値には LaTeX バックスラッシュ（`\in`, `\tau` 等）を含めず、Unicode 記号とバッククォートのみで記述してください。

```json
{
  "type": "object",
  "properties": {
    "mode": { "type": "string", "enum": ["draft", "lemma"] },
    "target_match": { "type": "boolean" },
    "target_match_note": { "type": "string" },
    "verdict": { "type": "string", "enum": ["合格", "前提つき合格", "軽微な欠陥", "重大な欠陥", "誤り", "主張不一致"] },
    "confidence": { "type": "number" },
    "issues": {
      "type": "array",
      "items": {
        "type": "object",
        "properties": {
          "location": { "type": "string" },
          "severity": { "type": "string", "enum": ["致命的", "重大", "軽微"] },
          "kind": { "type": "string" },
          "description": { "type": "string" },
          "counterexample": {},
          "suggested_fix": {}
        }
      }
    },
    "lemma_verdicts": { "type": "array", "items": { "type": "object", "properties": { "id": { "type": "string" }, "verdict": { "type": "string" }, "confidence": { "type": "number" } } } },
    "unverified_premises": { "type": "array", "items": { "type": "string" } },
    "most_suspicious_step": { "type": "string" },
    "details": { "type": "string" }
  },
  "required": ["mode", "target_match", "verdict", "confidence", "issues", "lemma_verdicts", "unverified_premises", "most_suspicious_step", "details"]
}

```

---
## 3. 仕様と基本定義 (`SPEC.md` 要部 & `lean/Proj/Defs.lean`)
```markdown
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

...
## 10. 人間の解釈決定（G0 記録）

- **A2（宇宙レベル）**: `X : Type`（`Type 0`）に固定。肯定命題は `∀ (X : Type) [TopologicalSpace X], ...`、否定命題は `∃ (X : Type) (_ : TopologicalSpace X), ...` として定式化する。
- **A1, A3〜A8**: 第3節の推奨解釈 `(1)` をすべて承認・採用（$M_3$ には $T_1$ のみ仮定し単調増大性は課さず開集合列で定義、$M_2$ 準基は任意の部分集合族、$\sigma$-閉包保存は $\mathbb{N}$ 添字列、ZFC / Lean 標準公理系を前提）。
- **副目標（第5節）**: 候補2「$M_3 \implies M_2$（Gruenhage–Junnila の定理）の完全形式化」は予算超過リスクのため見送り（除外、必要であれば別フェーズで扱う）。その他の候補（1, 3, 4, 5）は探索過程での副目標候補として保持。

```

```lean
import Mathlib.Topology.Separation.Regular

/-!
# Definitions for Problem P1 (`M3 → M1`)

This file formalizes the topological notions required to state `MainStatement`
in `Proj/Problem.lean`, following `problem/SPEC.md` §2 and the G0 decisions (§10).
-/

namespace Proj

/-- SPEC §2.2: A family `𝒜 : Set (Set X)` is *closure-preserving* if for every
subfamily `𝒜' ⊆ 𝒜`, the closure of the union equals the union of the closures:
`closure (⋃₀ 𝒜') = ⋃ A ∈ 𝒜', closure A`. -/
def IsClosurePreserving {X : Type*} [TopologicalSpace X] (𝒜 : Set (Set X)) : Prop :=
  ∀ 𝒜' ⊆ 𝒜, closure (⋃₀ 𝒜') = ⋃ A ∈ 𝒜', closure A

/-- SPEC §2.3: A family `ℬ : Set (Set X)` is *σ-closure-preserving* if there exists
a countable sequence `ℬseq : ℕ → Set (Set X)` of closure-preserving families
(empty subfamilies allowed) whose union is `ℬ`. -/
def IsSigmaClosurePreserving {X : Type*} [TopologicalSpace X] (ℬ : Set (Set X)) : Prop :=
  ∃ ℬseq : ℕ → Set (Set X), ℬ = (⋃ n : ℕ, ℬseq n) ∧ ∀ n : ℕ, IsClosurePreserving (ℬseq n)

/-- SPEC §2.4: A family `ℬ : Set (Set X)` is an *open base* for `(X, τ)` if
(i) every member of `ℬ` is open, and
(ii) for every `x ∈ X` and every open set `U` with `x ∈ U`, there exists `B ∈ ℬ`
such that `x ∈ B` and `B ⊆ U`. -/
def IsOpenBase {X : Type*} [TopologicalSpace X] (ℬ : Set (Set X)) : Prop :=
  (∀ B ∈ ℬ, IsOpen B) ∧
    ∀ x : X, ∀ U : Set X, IsOpen U → x ∈ U → ∃ B ∈ ℬ, x ∈ B ∧ B ⊆ U

/-- SPEC §2.4 (and §2.1): A topological space `X` is an *M₁ space* if it is a
T₃ space (i.e., T₁ and regular) and admits a σ-closure-preserving open base. -/
def IsM1 (X : Type*) [TopologicalSpace X] : Prop :=
  T1Space X ∧ RegularSpace X ∧
    ∃ ℬ : Set (Set X), IsOpenBase ℬ ∧ IsSigmaClosurePreserving ℬ

/-- SPEC §2.6: A topological space `X` is an *M₃ space* (stratifiable space)
if it is a T₁ space and admits a stratification map `S : Set X → ℕ → Set X`
assigning to each open set `U` a sequence of open sets `S U n` such that
(i) `U = ⋃ n, S U n = ⋃ n, closure (S U n)` for every open `U`, and
(ii) `U ⊆ V → ∀ n, S U n ⊆ S V n` for all open sets `U, V`. -/
def IsM3 (X : Type*) [TopologicalSpace X] : Prop :=
  T1Space X ∧
    ∃ S : Set X → ℕ → Set X,
      (∀ U : Set X, IsOpen U →
        (∀ n : ℕ, IsOpen (S U n)) ∧
        U = (⋃ n : ℕ, S U n) ∧
        U = (⋃ n : ℕ, closure (S U n))) ∧
      (∀ U V : Set X, IsOpen U → IsOpen V → U ⊆ V → ∀ n : ℕ, S U n ⊆ S V n)

end Proj

```

---
## 4. 参照可能な既確定台帳補題（本バッチの `depends_on` 抽出分）
```json
[
  {
    "id": "L-0001",
    "statement": "任意の位相空間 $(X, \\tau)$ において、次の2条件は同値である：(a) $(X, \\tau)$ は正則空間である（すなわち任意の閉集合 $F \\subseteq X$ と任意の点 $x \\in X \\setminus F$ に対し、互いに素な開集合 $U, V \\in \\tau$ で $x \\in U$ かつ $F \\subseteq V$ を満たすものが存在する）；(b) 任意の点 $x \\in X$ と任意の開集合 $W \\in \\tau$（$x \\in W$）に対し、開集合 $U \\in \\tau$ が存在して $x \\in U \\subseteq \\overline{U} \\subseteq W$ を満たす。",
    "hypotheses": [
      "$(X, \\tau)$ は任意の位相空間である。"
    ],
    "depends_on": [],
    "status": "非形式検証済み",
    "formal_status": "未着手"
  },
  {
    "id": "L-0002",
    "statement": "任意の位相空間 $(X, \\tau)$ が $M_3$ 空間（すなわち $T_1$ 空間であり、かつ各開集合 $U \\in \\tau$ に開集合列 $\\{S(U, n)\\}_{n \\in \\mathbb{N}} \\in \\tau^{\\mathbb{N}}$ を対応させる写像 $S$ で、(i) $U = \\bigcup_{n \\in \\mathbb{N}} S(U, n) = \\bigcup_{n \\in \\mathbb{N}} \\overline{S(U, n)}$、(ii) $U \\subseteq V \\implies \\forall n \\in \\mathbb{N},\\ S(U, n) \\subseteq S(V, n)$ を満たすものが存在する）であるならば、$(X, \\tau)$ は $T_3$ 空間（すなわち $T_1$ 空間かつ正則空間）である。",
    "hypotheses": [
      "$(X, \\tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。"
    ],
    "depends_on": [],
    "status": "非形式検証済み",
    "formal_status": "形式検証済み"
  },
  {
    "id": "L-0004",
    "statement": "位相空間 $(X, \\tau)$ と任意の部分集合 $Y \\subseteq X$（部分空間位相 $\\tau_Y := \\{U \\cap Y : U \\in \\tau\\}$ を備える）について、$(X, \\tau)$ における閉包を $\\overline{\\cdot}^X$、$(Y, \\tau_Y)$ における閉包を $\\overline{\\cdot}^Y$ と表すとき、次が成り立つ：(1) 任意の部分集合 $A \\subseteq Y$ に対し、$\\overline{A}^Y = \\overline{A}^X \\cap Y$；(2) 任意の部分集合 $W \\subseteq Y$ に対し $\\widetilde{W} := X \\setminus \\overline{Y \\setminus W}^X$ とおくと、(a) $\\widetilde{W} \\in \\tau$、(b) $W_1 \\subseteq W_2 \\subseteq Y \\implies \\widetilde{W_1} \\subseteq \\widetilde{W_2}$、(c) $W \\in \\tau_Y \\implies \\widetilde{W} \\cap Y = W$。",
    "hypotheses": [
      "$(X, \\tau)$ は位相空間であり、$Y \\subseteq X$ は部分空間位相 $\\tau_Y := \\{U \\cap Y : U \\in \\tau\\}$ を備える。"
    ],
    "depends_on": [],
    "status": "形式検証済み",
    "formal_status": "検証済み"
  },
  {
    "id": "L-0005",
    "statement": "任意の位相空間 $(X, \\tau)$ が $M_3$ 空間であり、$Y \\subseteq X$ が任意の部分集合であるとき、部分空間 $(Y, \\tau_Y)$（ここで $\\tau_Y := \\{U \\cap Y : U \\in \\tau\\}$）も $M_3$ 空間である。",
    "hypotheses": [
      "$(X, \\tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。",
      "$Y \\subseteq X$ は部分空間位相 $\\tau_Y = \\{U \\cap Y : U \\in \\tau\\}$ を備える任意の部分集合である。"
    ],
    "depends_on": [],
    "status": "非形式検証済み",
    "formal_status": "形式検証済み"
  },
  {
    "id": "L-0006",
    "statement": "任意の位相空間 $(X, \\tau)$ が $M_1$ 空間（すなわち $T_3$ 空間（$T_1$ かつ正則）であり、かつ $\\sigma$-閉包保存な開基 $\\mathcal{B}$ を持つ空間）であるならば、$(X, \\tau)$ は $M_3$ 空間である。",
    "hypotheses": [
      "$(X, \\tau)$ は $M_1$ 空間である（SPEC.md §2.4 / Proj.IsM1）。"
    ],
    "depends_on": [],
    "status": "非形式検証済み",
    "formal_status": "形式検証済み"
  },
  {
    "id": "L-0011",
    "statement": "台集合 $X$ が有限（空集合 $X = \\emptyset$ を含む）である任意の $T_1$ 空間（特に任意の有限 $M_3$ 空間）は $M_1$ 空間である。",
    "hypotheses": [
      "$(X, \\tau)$ は有限な台集合 $X$ 上の $T_1$ 空間である。"
    ],
    "depends_on": [],
    "status": "非形式検証済み",
    "formal_status": "未着手"
  },
  {
    "id": "L-0013",
    "statement": "任意の $M_3$ 空間 $(X, \\tau)$ は完全正規（すべての開集合が $F_\\sigma$ 集合、すなわち閉集合の可算和であり、かつ正規空間）であり、さらに単調正規である。すなわち、互いに素な閉集合の組 $(A, B)$ に開集合 $H(A, B) \\in \\tau$ を割り当てる写像が存在して、(i) $A \\subseteq H(A, B) \\subseteq \\overline{H(A, B)} \\subseteq X \\setminus B$、(ii) 閉集合の組 $(A, B), (A', B')$ が $A \\cap B = \\emptyset$, $A' \\cap B' = \\emptyset$, $A \\subseteq A'$, $B' \\subseteq B$ を満たせば $H(A, B) \\subseteq H(A', B')$ が成り立つ。",
    "hypotheses": [
      "$(X, \\tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。"
    ],
    "depends_on": [],
    "status": "形式検証済み",
    "formal_status": "検証済み"
  },
  {
    "id": "L-0015",
    "statement": "集合 $B := \\mathbb{R}^2$ 上に、各 $(u, v)$（$v \\neq 0$）については単元集合 $\\{(u, v)\\}$ を基本近傍とし、各 $(x, 0)$（$x \\in \\mathbb{R}$）については $r > 0$ にわたり $T(x, r) := \\{(x, 0)\\} \\cup \\{(u, v) \\in \\mathbb{R}^2 : |u - x| < r,\\ |v| < r|u - x|\\}$ を基本近傍として生成される位相 $\\tau_B$ を入れる（蝶ネクタイ空間）。このとき $(B, \\tau_B)$ は以下をすべて満たす：(a) $\\tau_B$ は有効な位相であり、第一可算かつ $T_1$ 空間である；(b) $(B, \\tau_B)$ は $M_3$ 空間である；(c) $(B, \\tau_B)$ は $M_1$ 空間である；(d) $(B, \\tau_B)$ は $\\sigma$-局所有限開基を持たない（したがって Nagata–Smirnov の距離化定理の下で距離化可能でない）。",
    "hypotheses": [
      "$\\mathbb{R}$ は実数全体（通常の Euclid 距離と完備性・Baire の範疇定理を備える）であり、$B = \\mathbb{R}^2$ 上に上記基本近傍系が与えられている。"
    ],
    "depends_on": [],
    "status": "非形式検証済み",
    "formal_status": "未着手"
  },
  {
    "id": "L-0018",
    "statement": "台集合 $X = \\{\\infty\\} \\cup \\{x_i : i \\in \\mathbb{N}\\} \\cup \\{p_{i, j} : i, j \\in \\mathbb{N}\\}$（相異なる元の直和）に次の位相 $\\tau$ を入れた Arens 空間 $S_2$ を考える：(a) 各 $p_{i, j}$ は孤立点；(b) $x_i \\in U \\in \\tau \\iff \\{j \\in \\mathbb{N} : p_{i, j} \\notin U\\}$ が有限；(c) $\\infty \\in U \\in \\tau \\iff \\{i \\in \\mathbb{N} : x_i \\notin U \\lor \\{j \\in \\mathbb{N} : p_{i, j} \\notin U\\} \\text{ が無限}\\}$ が有限。このとき $(X, \\tau)$ は (1) $T_1$ 空間かつ $\\infty$ で非第一可算、(2) $M_3$ 空間、かつ (3) $M_1$ 空間である。",
    "hypotheses": [
      "$X = \\{\\infty\\} \\cup \\{x_i : i \\in \\mathbb{N}\\} \\cup \\{p_{i, j} : i, j \\in \\mathbb{N}\\}$ は相異なる元の非交和であり、$\\tau$ は上記条件で定義された集合族である。"
    ],
    "depends_on": [],
    "status": "非形式検証済み",
    "formal_status": "未着手"
  },
  {
    "id": "L-0019",
    "statement": "任意の無限集合 $I$ に対し、$W_I = \\{0\\} \\cup (I \\times (0, 1])$ に次の位相 $\\tau$ を入れる：$U \\subseteq W_I$ が開集合 $\\iff$ すべての $\\alpha \\in I$ に対し $U_\\alpha = \\{t \\in (0, 1] : (\\alpha, t) \\in U\\}$ が $(0, 1]$ の通常開集合であり、かつ $0 \\in U$ ならば各 $\\alpha \\in I$ に対しある $r_\\alpha \\in (0, 1]$ が存在して $(0, r_\\alpha) \\subseteq U_\\alpha$ を満たす（CW ハリネズミ）。このとき $(W_I, \\tau)$ は (1) $T_1$・連結・非第一可算（$I$ が非可算なら非可分かつ非距離化可能）、(2) $M_3$ 空間、かつ (3) $M_1$ 空間である。",
    "hypotheses": [
      "$I$ は任意の無限集合であり、$(0, 1] \\subseteq \\mathbb{R}$ は通常の Euclid 相対位相を備える。"
    ],
    "depends_on": [],
    "status": "非形式検証済み",
    "formal_status": "未着手"
  },
  {
    "id": "L-0021",
    "statement": "台集合 $X$ が可算（有限または可算無限、すなわち単射 $f : X \\to \\mathbb{N}$ が存在）である任意の $M_3$ 空間 $(X, \\tau)$ は、各元が clopen（開かつ閉）集合である $\\sigma$-閉包保存開基 $\\mathcal{B} = \\bigcup_{n \\in \\mathbb{N}} \\mathcal{B}_n$ を持ち、したがって $M_1$ 空間である。",
    "hypotheses": [
      "$(X, \\tau)$ は台集合 $X$ が可算（単射 $f : X \\to \\mathbb{N}$ が存在）な $M_3$ 空間（SPEC.md §2.6 / Proj.IsM3）である。"
    ],
    "depends_on": [
      "L-0002",
      "L-0007",
      "L-0013"
    ],
    "status": "非形式検証済み",
    "formal_status": "形式検証済み"
  },
  {
    "id": "L-0026",
    "statement": "閉包保存性の3つの保存則が成り立つ：(a)（局所有限貼合せ）位相空間 $(X, \\tau)$ において、添字付けられた局所有限な部分集合族 $\\{W_\\alpha : \\alpha \\in A\\}$（任意の $z \\in X$ に対し $\\{\\alpha \\in A : Q_z \\cap W_\\alpha \\neq \\emptyset\\}$ が有限となる開近傍 $Q_z \\in \\tau$ が存在）と、各 $\\alpha \\in A$ に対する閉包保存族 $\\mathcal{C}_\\alpha \\subseteq \\mathcal{P}(X)$ で $\\forall C \\in \\mathcal{C}_\\alpha,\\ C \\subseteq W_\\alpha$ を満たすものが与えられたとき、$\\mathcal{C} := \\bigcup_{\\alpha \\in A} \\mathcal{C}_\\alpha$ も閉包保存族である；(b)（$G(F, n)$ による境界制御階層貼合せ）$M_3$ 空間 $(X, \\tau)$ の閉集合 $F \\subseteq X$ と `[L-0007]` の閉層化 $G$ に対し、各 $n \\in \\mathbb{N}$ で $\\mathcal{C}_n \\subseteq \\{U \\in \\tau : U \\subseteq G(F, n)\\}$ が閉包保存族ならば、$\\mathcal{O} := \\{\\bigcup_{n \\in \\mathbb{N}} C_n \\mid (\\forall n \\in \\mathbb{N},\\ C_n \\in \\mathcal{C}_n) \\land F \\subseteq \\bigcup_{n \\in \\mathbb{N}} C_n\\}$ は閉包保存な開集合族である；(c)（直積の閉包保存性）2つの位相空間 $(X, \\tau_X), (Y, \\tau_Y)$ において $\\mathcal{A} \\subseteq \\mathcal{P}(X), \\mathcal{B} \\subseteq \\mathcal{P}(Y)$ がそれぞれ閉包保存族ならば、$\\mathcal{A} \\times_{\\mathrm{prod}} \\mathcal{B} := \\{A \\times B : A \\in \\mathcal{A},\\ B \\in \\mathcal{B}\\}$ は直積空間 $X \\times Y$ の閉包保存族である。",
    "hypotheses": [
      "一般位相空間（(b) のみ $M_3$ 空間 $(X, \\tau)$ および閉集合 $F \\subseteq X$ を仮定する）。"
    ],
    "depends_on": [
      "L-0007"
    ],
    "status": "非形式検証済み",
    "formal_status": "未着手"
  },
  {
    "id": "L-0035",
    "statement": "任意の $M_3$ 空間 $(X, \\tau)$（`Proj.IsM3`）は $\\sigma$-離散な閉ネットワーク $\\mathcal{N} = \\bigcup_{r \\in \\mathbb{N}} \\mathcal{N}_r$ を持つ。すなわち、各 $r \\in \\mathbb{N}$ に対して $\\mathcal{N}_r$ は離散な閉集合族（各 $D \\in \\mathcal{N}_r$ は閉集合であり、任意の $z \\in X$ に対し $\\{D \\in \\mathcal{N}_r : O_z \\cap D \\neq \\emptyset\\}$ の濃度が $\\le 1$ となる開近傍 $O_z \\in \\tau$ が存在する）であり、かつ任意の $p \\in X$ と任意の開集合 $U \\in \\tau$（$p \\in U$）に対してある $r \\in \\mathbb{N}$ と $D \\in \\mathcal{N}_r$ が存在して $p \\in D \\subseteq U$ を満たす。",
    "hypotheses": [
      "$(X, \\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）である。"
    ],
    "depends_on": [
      "L-0002",
      "L-0007",
      "L-0023"
    ],
    "status": "非形式検証済み",
    "formal_status": "形式検証済み"
  },
  {
    "id": "L-0037",
    "statement": "$M_3$ 空間 $(X, \\tau)$（`Proj.IsM3`）の任意の閉部分集合 $F \\subseteq X$（部分空間位相 $\\tau_F := \\{U \\cap F : U \\in \\tau\\}$）に対し、写像 $\\kappa : \\tau_F \\to \\tau$ が存在して次を満たす：(1) $\\forall V \\in \\tau_F,\\ \\kappa(V) \\cap F = V$；(2) $\\forall V_1, V_2 \\in \\tau_F,\\ (V_1 \\cap V_2 = \\emptyset \\implies \\kappa(V_1) \\cap \\kappa(V_2) = \\emptyset)$；(3) $\\forall V_1, V_2 \\in \\tau_F,\\ (V_1 \\subseteq V_2 \\implies \\kappa(V_1) \\subseteq \\kappa(V_2))$。",
    "hypotheses": [
      "$(X, \\tau)$ は `Proj.IsM3` を満たす空間であり、$F \\subseteq X$ は閉部分集合である。"
    ],
    "depends_on": [
      "L-0013"
    ],
    "status": "非形式検証済み",
    "formal_status": "形式検証済み"
  },
  {
    "id": "L-0039",
    "statement": "$\\mathbb{P} := \\mathbb{N}^{\\mathbb{N}}$ を離散位相を持つ $\\mathbb{N} = \\{0, 1, 2, \\dots\\}$ の可算直積空間とし、有限列集合 $\\mathbb{N}^{<\\mathbb{N}} := \\bigcup_{n \\in \\mathbb{N}} \\mathbb{N}^n$（長さ $0$ の空列を $\\langle\\rangle$ と記す）の各元 $s \\in \\mathbb{N}^{<\\mathbb{N}}$（長さ $|s| \\in \\mathbb{N}$）に対し基本円筒集合を $[s] := \\{x \\in \\mathbb{P} : \\forall i < |s|,\\ x(i) = s(i)\\}$（とくに $[\\langle\\rangle] = \\mathbb{P}$）とおく。各 $x \\in \\mathbb{P}$ と $m \\in \\mathbb{N}$ に対し $x|_m := (x(0), \\dots, x(m-1)) \\in \\mathbb{N}^m$（$x|_0 := \\langle\\rangle$）とおく。このとき以下が成り立つ：(1) 各 $[s]$（$s \\in \\mathbb{N}^{<\\mathbb{N}}$）は $\\mathbb{P}$ の clopen（開かつ閉）集合であり、$\\{[s] : s \\in \\mathbb{N}^{<\\mathbb{N}}\\}$ は $\\mathbb{P}$ の可算開基をなす。また任意の $s, t \\in \\mathbb{N}^{<\\mathbb{N}}$ に対し $[s] \\cap [t] \\neq \\emptyset$ ならば $|s| \\le |t| \\implies [t] \\subseteq [s]$ かつ $|t| \\le |s| \\implies [s] \\subseteq [t]$ が成り立つ；(2)（clopen 分離定理）$\\mathbb{P}$ の任意の閉集合 $F$ と開集合 $W$ が $F \\subseteq W$ を満たすならば、clopen 集合 $V \\subseteq \\mathbb{P}$ が存在して $F \\subseteq V \\subseteq W$ が成り立つ；(3)（コンパクト性特徴付け）部分集合 $K \\subseteq \\mathbb{P}$ がコンパクトであることと、$K$ が $\\mathbb{P}$ の閉集合かつある $b \\in \\mathbb{N}^{\\mathbb{N}}$ が存在して $K \\subseteq K_b := \\prod_{i \\in \\mathbb{N}} \\{0, \\dots, b(i)\\}$ となることは同値である。",
    "hypotheses": [
      "$\\mathbb{P} = \\mathbb{N}^{\\mathbb{N}}$ は離散空間 $\\mathbb{N}$ の可算積位相空間である。"
    ],
    "depends_on": [],
    "status": "非形式検証済み",
    "formal_status": "形式検証済み"
  },
  {
    "id": "L-0044",
    "statement": "$\\mathbb{P} := \\mathbb{N}^{\\mathbb{N}}$ を離散位相を持つ $\\mathbb{N} = \\{0, 1, 2, \\dots\\}$ の可算直積位相空間とし、$Y := C_k(\\mathbb{P}, \\{0, 1\\}) = \\{f \\in C_k(\\mathbb{P}, \\mathbb{R}) : f(\\mathbb{P}) \\subseteq \\{0, 1\\}\\}$ をコンパクト開位相空間 $C_k(\\mathbb{P}, \\mathbb{R})$ の閉部分空間（あるいは離散空間 $\\{0, 1\\}$ へのコンパクト開位相空間）とする。このとき $Y$ は clopen（開かつ閉）集合からなる $\\sigma$-閉包保存開基を持つ $T_3$ 空間（$M_0$ 空間）であり、特に `Proj.IsM1(Y)` および `Proj.IsM3(Y)` を満たす（`problem/SPEC.md` §2.1〜2.6 / `lean/Proj/Defs.lean`）。",
    "hypotheses": [
      "$\\mathbb{P} = \\mathbb{N}^{\\mathbb{N}}$ は離散空間 $\\mathbb{N}$ の可算積位相空間であり、$Y = C_k(\\mathbb{P}, \\{0, 1\\})$ はコンパクト開位相を備える。"
    ],
    "depends_on": [
      "L-0006",
      "L-0030"
    ],
    "status": "非形式検証済み",
    "formal_status": "未着手"
  },
  {
    "id": "L-0054",
    "statement": "任意の第一可算位相空間 $(X, \\tau)$（とくに任意の第一可算 $M_3$ 空間）において、すべての点 $x \\in X$ は閉包保存（CP）な開近傍基 $\\mathcal{U}_x \\subseteq \\tau$ を持つ。",
    "hypotheses": [
      "$(X, \\tau)$ は第一可算な位相空間である。"
    ],
    "depends_on": [],
    "status": "非形式検証済み",
    "formal_status": "形式検証済み"
  },
  {
    "id": "L-0061",
    "statement": "位相空間 $(X, \\tau)$ が $M_0$ 空間（すなわち $T_3$ 空間（$T_1$ かつ正則）であり、かつ各元が clopen（開かつ閉）集合である $\\sigma$-閉包保存開基 $\\mathcal{B} = \\bigcup_{n \\in \\mathbb{N}} \\mathcal{B}_n$ を持つ空間）であり、$F \\subseteq X$ を任意の部分集合（部分空間位相 $\\tau_F := \\{U \\cap F : U \\in \\tau\\}$ を備える）とする。このとき部分空間 $(F, \\tau_F)$ も $M_0$ 空間であり、特に `Proj.IsM1(F)` および `Proj.IsM3(F)` を満たす。",
    "hypotheses": [
      "$(X, \\tau)$ は $M_0$ 空間（clopen 集合からなる $\\sigma$-閉包保存開基を持つ $T_3$ 空間）であり、$F \\subseteq X$ は部分空間位相 $\\tau_F$ を備える任意の部分集合である。"
    ],
    "depends_on": [
      "L-0006"
    ],
    "status": "非形式検証済み",
    "formal_status": "形式検証済み"
  },
  {
    "id": "L-0065",
    "statement": "$\\mathbb{N} := \\{0, 1, 2, \\dots\\}$、$\\mathbb{P} := \\mathbb{N}^{\\mathbb{N}}$（離散位相を持つ $\\mathbb{N}$ の可算直積位相空間）、$2^\\omega := \\{0, 1\\}^{\\mathbb{N}}$（積位相）、$\\mathcal{K}(\\mathbb{P})$ を $\\mathbb{P}$ のコンパクト部分集合全体、$\\mathrm{CO}(\\mathbb{P})$ を $\\mathbb{P}$ の clopen（開かつ閉）部分集合全体とし、各有限列 $s \\in \\mathbb{N}^{<\\mathbb{N}}$ に対し基本円筒集合を $[s] := \\{x \\in \\mathbb{P} : \\forall i < |s|,\\ x(i) = s(i)\\}$ とおく。離散空間 $\\{0, 1\\}$ を終域とする連続写像空間 $Y := C_k(\\mathbb{P}, \\{0, 1\\})$（コンパクト開位相 $\\tau_k$）について、次が成り立つ：\\n1. **(位相・閉性・clopen 基本近傍基)** $Y$ のコンパクト開位相 $\\tau_k$ は $C_k(\\mathbb{P}, \\mathbb{R})$ からの部分空間位相と一致し、$Y$ は $C_k(\\mathbb{P}, \\mathbb{R})$ の閉部分空間である。各 $f \\in Y$ と $K \\in \\mathcal{K}(\\mathbb{P})$ に対し $N(f; K) := \\{g \\in Y : g|_K = f|_K\\}$ とおくと、$\\tau_k$ は `[L-0056]`(1) の位相空間 $C_{\\mathcal{K}(\\mathbb{P})}(\\mathbb{P}, \\{0, 1\\})$ の位相と一致し、各 $N(f; K)$ は $Y$ で clopen、$\\{N(f; K) : K \\in \\mathcal{K}(\\mathbb{P})\\}$ は $f$ における clopen 基本近傍基をなす。また $f \\mapsto f^{-1}(\\{1\\})$ は $Y$ と $\\mathrm{CO}(\\mathbb{P})$ との全単射であり、これの下で $N(U; K) := \\{V \\in \\mathrm{CO}(\\mathbb{P}) : V \\cap K = U \\cap K\\}$ が $U \\in \\mathrm{CO}(\\mathbb{P})$ の clopen 基本近傍基となる。\\n2. **(Cantor 空間の閉埋め込み)** $\\iota : 2^\\omega \\to Y$ を $\\iota(\\alpha)^{-1}(\\{1\\}) := U_\\alpha := \\bigcup \\{[(n)] : n \\in \\mathbb{N},\\ \\alpha(n) = 1\\}$（すなわち $\\iota(\\alpha)(x) = \\alpha(x(0))$）で定めると、$\\iota$ は Cantor 空間 $2^\\omega$ から $Y$ への閉位相埋め込み（すなわち像 $\\iota(2^\\omega)$ が $Y$ で閉集合かつ $\\iota$ が像への位相同型）である。\\n3. **(非可算性・非 $\\sigma$-離散性)** $Y$ は非可算であり、$\\sigma$-離散空間（高々可算個の離散部分空間の和集合）ではない。\\n4. **(全点非第一可算性・孤立点なし)** $Y$ のどの点 $f \\in Y$ も可算近傍基を持たない（全点非第一可算）。特に $Y$ は孤立点を持たない。\\n5. **($\\mathbf{0}$ 近傍族の非 CP 性・CP 同値条件)** 定値 $0$ 写像 $\\mathbf{0} \\in Y$ に対し、全基本近傍族 $\\mathcal{N}_{\\mathbf{0}} := \\{N(\\mathbf{0}; K) : K \\in \\mathcal{K}(\\mathbb{P})\\}$ は $Y$ で閉包保存（CP）ではない。さらに任意の部分族 $\\mathcal{F} \\subseteq \\mathcal{K}(\\mathbb{P})$ と任意の $f \\in Y$ に対し、族 $\\mathcal{A}(f, \\mathcal{F}) := \\{N(f; K) : K \\in \\mathcal{F}\\}$ について次の同値性が成り立つ：\\n$$\\mathcal{A}(f, \\mathcal{F})\\text{ が }Y\\text{ で CP} \\iff \\forall U \\in \\mathrm{CO}(\\mathbb{P}),\\ \\exists L \\in \\mathcal{K}(\\mathbb{P}),\\ \\forall K \\in \\mathcal{F},\\ \\bigl(K \\cap U \\neq \\emptyset \\implies K \\cap L \\cap U \\neq \\emptyset\\bigr).$$",
    "hypotheses": [
      "$\\mathbb{P} = \\mathbb{N}^{\\mathbb{N}}$ は離散空間 $\\mathbb{N} = \\{0, 1, 2, \\dots\\}$ の可算積位相空間、$2^\\omega = \\{0, 1\\}^{\\mathbb{N}}$ は積位相空間、$\\{0, 1\\}$ は離散位相を備え、$Y = C_k(\\mathbb{P}, \\{0, 1\\})$ はコンパクト開位相を備える。"
    ],
    "depends_on": [
      "L-0039",
      "L-0056",
      "L-0062"
    ],
    "status": "非形式検証済み",
    "formal_status": "未着手"
  },
  {
    "id": "L-0067",
    "statement": "位相空間が $M_0$ 空間であるとは、$T_3$ 空間（$T_1$ かつ正則）であり、かつすべての元が clopen（開かつ閉）集合である $\\sigma$-閉包保存（$\\sigma$-CP）開基を持つことをいう。また $\\mathrm{CO}(Z)$ で空間 $Z$ の clopen 集合全体を表す。このとき次が成り立つ：\\n1. **($\\sigma$-CP 開基の単調化)** $(X, \\tau)$ を $M_0$ 空間（clopen $\\sigma$-CP 開基 $\\mathcal{B} = \\bigcup_{n \\in \\mathbb{N}} \\mathcal{B}_n$ を持つ $T_3$ 空間）とする。各 $n \\in \\mathbb{N}$ に対して $\\widetilde{\\mathcal{B}}_n := \\{X\\} \\cup \\bigcup_{m=0}^n \\mathcal{B}_m$ とおくと、$\\widetilde{\\mathcal{B}} := \\bigcup_{n \\in \\mathbb{N}} \\widetilde{\\mathcal{B}}_n$ は $X$ の clopen 開基であり、すべての $n \\in \\mathbb{N}$ について $X \\in \\widetilde{\\mathcal{B}}_0$、$\\widetilde{\\mathcal{B}}_n \\subseteq \\widetilde{\\mathcal{B}}_{n+1}$、$\\widetilde{\\mathcal{B}}_n$ のすべての元は $X$ で clopen、かつ $\\widetilde{\\mathcal{B}}_n$ は $X$ で閉包保存（CP）である。\\n2. **(閉 CP 族分離)** 任意の位相空間 $(Z, \\sigma)$ において $\\mathcal{A} \\subseteq \\mathcal{P}(Z)$ が閉集合からなる閉包保存（CP）族であるならば、任意の部分族 $\\mathcal{A}' \\subseteq \\mathcal{A}$ に対して $\\bigcup \\mathcal{A}'$ は $Z$ で閉集合であり（特に $\\mathcal{A} \\subseteq \\mathrm{CO}(Z)$ なら clopen 集合であり）、かつ任意の点 $z \\in Z$ に対して $V(z, \\mathcal{A}) := Z \\setminus \\bigcup \\{A \\in \\mathcal{A} : z \\notin A\\}$ は $z$ の開近傍（$\\mathcal{A} \\subseteq \\mathrm{CO}(Z)$ なら clopen 近傍）であって、$z \\notin A$ を満たすすべての $A \\in \\mathcal{A}$ と互いに素（$V(z, \\mathcal{A}) \\cap A = \\emptyset$）である。特に $M_0$ 空間 $(X, \\tau)$ においては、各 $n \\in \\mathbb{N}$ と $x \\in X$ に対して $V(x, \\widetilde{\\mathcal{B}}_n)$ が $x$ の clopen 近傍であり、$x \\notin B$ を満たすすべての $B \\in \\widetilde{\\mathcal{B}}_n$ と交わらない。",
    "hypotheses": [
      "(1) では $(X, \\tau)$ が $M_0$ 空間（clopen $\\sigma$-CP 開基を持つ $T_3$ 空間）であり、(2) では $(Z, \\sigma)$ が任意の位相空間、$\\mathcal{A} \\subseteq \\mathcal{P}(Z)$ が閉集合の CP 族である。"
    ],
    "depends_on": [],
    "status": "非形式検証済み",
    "formal_status": "未着手"
  },
  {
    "id": "L-0077",
    "statement": "$\\mathbb{N} := \\{0, 1, 2, \\dots\\}$、$\\mathbb{N}_{\\ge 1} := \\{1, 2, 3, \\dots\\}$ とし、$(X, \\tau)$ を $M_3$ 空間（`Proj.IsM3`）、$G$ を `[L-0007]` の閉層化写像、$M \\subseteq X$ を閉集合とする。このとき次が成り立つ：\\n1. 各 $n \\in \\mathbb{N}$ に対し $\\mathcal{F}_n$ が閉集合の CP 族であって $\\forall F \\in \\mathcal{F}_n,\\ F \\subseteq G(M, n)$ を満たすならば、$\\mathcal{B} := \\left\\{ M \\cup \\bigcup_{n \\in \\mathbb{N}} F_n \\;\\middle|\\; \\forall n \\in \\mathbb{N},\\ F_n \\in \\mathcal{F}_n \\right\\}$ は閉集合の CP 族である。\\n2. 単元閉集合 $M = \\{p\\}$（$p \\in X$）に対して、各 $\\mathcal{F}_n$ をある局所有限閉集合族 $\\mathcal{K}_n$ の任意和族 $\\mathcal{F}_n = \\{\\bigcup \\mathcal{K}' : \\mathcal{K}' \\subseteq \\mathcal{K}_n\\}$ として構成し、さらに「$p$ の任意の開近傍 $O \\in \\tau$ に対し、ある $\\{F_n \\in \\mathcal{F}_n\\}_{n \\in \\mathbb{N}}$ が存在して $p \\in \\bigcup_{n \\in \\mathbb{N}} \\operatorname{int}(F_n)$ かつ $\\bigcup_{n \\in \\mathbb{N}} F_n \\subseteq O$」を満たすと仮定すると、$p$ は $X$ において可算開近傍基を持たなければならない（すなわち第一可算点になる）。\\n3. 特に sequential fan $S_\\omega := \\{0\\} \\cup (\\mathbb{N} \\times \\mathbb{N}_{\\ge 1})$（$\\mathbb{N} \\times \\mathbb{N}_{\\ge 1}$ の各点は孤立点、$0$ の基本開近傍は関数 $f : \\mathbb{N} \\to \\mathbb{N}_{\\ge 1}$ に対する $U(f) := \\{0\\} \\cup \\{(k, m) : m \\ge f(k)\\}$）は非第一可算点 $0$ を持つ $M_3$ 空間であり、$M = \\{0\\}$ に対して (2) の型の局所有限パーツ構成は不可能である。",
    "hypotheses": [
      "$(X, \\tau)$ は $M_3$ 空間、$G$ は `[L-0007]` の閉層化写像、$M \\subseteq X$ は閉集合である。"
    ],
    "depends_on": [
      "L-0007"
    ],
    "status": "非形式検証済み",
    "formal_status": "未着手"
  },
  {
    "id": "L-0100",
    "statement": "任意の距離空間 $(X, d)$（台集合 $X$ は空集合でもよい）は `problem/SPEC.md` §2.6 の意味で $M_3$ 空間（`Proj.IsM3(X)`）である。",
    "hypotheses": [
      "$(X, d)$ は任意の距離空間（$X = \\emptyset$ を含む）である。"
    ],
    "depends_on": [],
    "status": "非形式検証済み",
    "formal_status": "未着手"
  },
  {
    "id": "L-0104",
    "statement": "$M := (\\mathbb{R} \\setminus \\mathbb{Q}) \\times [0, 1] \\subseteq \\mathbb{R}^2$（Euclid 距離の制限 $d_M$）、$A := (\\mathbb{R} \\setminus \\mathbb{Q}) \\times \\{0\\}$（$M$ で閉集合）、$Y := \\mathbb{R}$（Euclid 距離 $d_Y$）、および $f : A \\to Y,\\ f(x, 0) := x$（連続写像）から定まる接着空間 $Z_{\\mathrm{adj}} := M \\cup_f Y = (M \\sqcup Y) / {\\sim}$（商写像 $q : M \\sqcup Y \\to Z_{\\mathrm{adj}}$、$q_M(m) := q(0, m)$、$q_Y(y) := q(1, y)$）について次が成り立つ：\n1. $Z_{\\mathrm{adj}}$ は `Proj.IsM3(Z_{\\mathrm{adj}})` かつ `Proj.IsM1(Z_{\\mathrm{adj}})` を満たす。\n2. $Z_{\\mathrm{adj}}$ は $M_0$ 空間（clopen $\\sigma$-閉包保存開基を持つ $T_3$ 空間）ではなく、$q_Y(0)$ において非第一可算かつ非 Fréchet–Urysohn（すなわち $q_Y(0) \\in \\overline{q_M(M \\setminus A)}^{Z_{\\mathrm{adj}}}$ であるが $q_M(M \\setminus A)$ 内のいかなる点列も $q_Y(0)$ に収束しない）である。したがって $Z_{\\mathrm{adj}}$ はいかなる距離空間（あるいは第一可算空間）の閉連続像（特に Lašnev 空間）でもない。",
    "hypotheses": [
      "$\\mathbb{R}$ は通常の Euclid 位相を備え、$Z_{\\mathrm{adj}} = M \\cup_f Y$ は上記接着空間である。"
    ],
    "depends_on": [
      "L-0102",
      "L-0103"
    ],
    "status": "非形式検証済み",
    "formal_status": "未着手"
  },
  {
    "id": "L-0105",
    "statement": "$(X, \\tau)$ を任意の位相空間、$M \\subseteq X$ を任意の閉集合とし、$\\mathbb{N} := \\{0, 1, 2, \\dots\\}$ とおく。閉集合 $M$ の $\\sigma$-CP 閉近傍基とは、各 $\\mathcal{B}_n$（$n \\in \\mathbb{N}$）が閉集合からなる閉包保存（CP）族であるような族 $\\mathcal{B} := \\bigcup_{n \\in \\mathbb{N}} \\mathcal{B}_n$ であって、(i) すべての $B \\in \\mathcal{B}$ に対し $M \\subseteq \\operatorname{int}(B)$、(ii) 任意の開集合 $O \\in \\tau$（$M \\subseteq O$）に対しある $B \\in \\mathcal{B}$ が存在して $B \\subseteq O$ を満たすものをいう。このとき次の 2 条件は同値である：\n- (A) $M$ は $X$ において $\\sigma$-CP 閉近傍基 $\\mathcal{B} = \\bigcup_{n \\in \\mathbb{N}} \\mathcal{B}_n$ を持つ。\n- (B) 各 $n \\in \\mathbb{N}$ と各点 $z \\in X \\setminus M$ に対し開近傍 $W_n(z) \\in \\tau$（$z \\in W_n(z) \\subseteq X \\setminus M$）が割り当てられており、次の 2 条件を満たす：\n  1. （$X \\setminus M$ 上の推移性）すべての $n \\in \\mathbb{N}$ とすべての $z, z' \\in X \\setminus M$ に対し、$z' \\in W_n(z) \\implies W_n(z') \\subseteq W_n(z)$。\n  2. （閉集合分離条件）任意の閉集合 $K \\subseteq X \\setminus M$ に対し、ある $n \\in \\mathbb{N}$ が存在して\n     $$M \\cap \\overline{\\bigcup_{z \\in K} W_n(z)} = \\emptyset$$\n     が成り立つ（ここで $K = \\emptyset$ のときの空集合和は $\\emptyset$ とする）。\nさらに、$M$ が $1$-CP 閉近傍基（すなわち $\\mathcal{B}_n = \\emptyset$（$n \\ge 1$）ととれる $\\sigma$-CP 閉近傍基 $\\mathcal{B} = \\mathcal{B}_0$）を持つことと、単一の開近傍割当 $W : X \\setminus M \\to \\tau$（$z \\in W(z) \\subseteq X \\setminus M$）であって (B)-1（$n=0$ に固定）および (B)-2（任意の閉集合 $K \\subseteq X \\setminus M$ に対し $M \\cap \\overline{\\bigcup_{z \\in K} W(z)} = \\emptyset$）を満たすものが存在することは同値である。",
    "hypotheses": [
      "$(X, \\tau)$ は任意の位相空間であり、$M \\subseteq X$ は閉集合である。"
    ],
    "depends_on": [],
    "status": "形式検証済み",
    "formal_status": "形式検証済み"
  },
  {
    "id": "L-0106",
    "statement": "1. $(X, \\tau)$ を任意の $T_3$ 空間（`SPEC.md` §2.1：$T_1$ かつ正則）、$p \\in X$ を任意の点とする。もし点 $p$ が閉包保存（CP）な開近傍基 $\\mathcal{U}(p) \\subseteq \\tau$（開集合からなる CP 族で $\\forall U \\in \\mathcal{U}(p),\\ p \\in U$ かつ $\\forall O \\in \\tau,\\ (p \\in O \\implies \\exists U \\in \\mathcal{U}(p),\\ U \\subseteq O)$）を持つならば、$\\mathcal{B}_p := \\{\\overline{U} : U \\in \\mathcal{U}(p)\\}$ は $p$ の（各元が正則閉集合 $\\overline{U} = \\overline{\\operatorname{int}(\\overline{U})}$ である）$1$-CP 閉近傍基をなす。したがって特に、$X \\setminus \\{p\\}$ 上の推移的開近傍割当 $W : X \\setminus \\{p\\} \\to \\tau$（$z \\in W(z) \\subseteq X \\setminus \\{p\\}$ かつ $z' \\in W(z) \\implies W(z') \\subseteq W(z)$）が存在し、任意の閉集合 $K \\subseteq X \\setminus \\{p\\}$ に対して $p \\notin \\overline{\\bigcup_{z \\in K} W(z)}$ が成り立つ。対偶として、もし $X \\setminus \\{p\\}$ 上の任意の推移的開近傍割当 $W : X \\setminus \\{p\\} \\to \\tau$ に対してある閉集合 $K \\subseteq X \\setminus \\{p\\}$ が存在し $p \\in \\overline{\\bigcup_{z \\in K} W(z)}$ となるならば、$p$ は CP 開近傍基を持たない。\n2. $(X, \\tau)$ を任意の正規 $T_1$ 空間（特に `[L-0013]` より任意の $M_3$ 空間）、$M \\subseteq X$ を任意の閉集合とする。もし $M$ が $\\sigma$-CP 開外開基 $\\mathcal{O} = \\bigcup_{n \\in \\mathbb{N}} \\mathcal{O}_n \\subseteq \\tau$（各 $\\mathcal{O}_n$ は開集合の CP 族であり、$\\forall O \\in \\mathcal{O},\\ M \\subseteq O$ かつ $\\forall W \\in \\tau,\\ (M \\subseteq W \\implies \\exists O \\in \\mathcal{O},\\ O \\subseteq W)$）を持つならば、$M$ は $\\sigma$-CP 閉近傍基を持つ。さらに、すべての点が CP 開近傍基を持つ $M_3$ 空間 $(X, \\tau)$ においては、各閉集合 $M \\subseteq X$ に対して次の 3 条件は同値である：(a) $M$ が $\\sigma$-CP 開外開基を持つ；(b) $M$ が $\\sigma$-CP 閉近傍基を持つ；(c) `[L-0105]`(B) の推移的開近傍割当列 $\\{W_n\\}_{n \\in \\mathbb{N}}$ が存在する。\n3. **（`[L-0076]`(2) 一般障害判定定理）**：$(X, \\tau)$ が $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）であって $M_1$ 空間（`SPEC.md` §2.4 / `Proj.IsM1`）でないならば、次の (i) または (ii) の少なくとも一方が成り立つ：\n   - (i) ある点 $p \\in X$ が存在し、$X \\setminus \\{p\\}$ 上の任意の推移的開近傍割当 $W : X \\setminus \\{p\\} \\to \\tau$（$z \\in W(z) \\subseteq X \\setminus \\{p\\}$）に対してある閉集合 $K \\subseteq X \\setminus \\{p\\}$ が存在して $p \\in \\overline{\\bigcup_{z \\in K} W(z)}$ が成り立つ（特に点 $p$ は CP 開近傍基を持たず、点 $p$ において第一可算でない；したがって `[L-0054]` からも従う通り $(X, \\tau)$ 全体も第一可算でない）；\n   - (ii) `[L-0035]` の任意の $\\sigma$-離散閉ネットワーク $\\mathcal{N}$ に対し、ある元 $N \\in \\mathcal{N}$ の境界 $M := \\operatorname{Bd}(N) = N \\setminus \\operatorname{int}(N)$（疎閉集合；$\\operatorname{Bd}(N) = \\emptyset$ となる元は `[L-0105]` より $1$-CP 閉近傍基を持つため $M \\neq \\emptyset$）が存在し、$X \\setminus M$ 上の任意の推移的開近傍割当列 $\\{W_n\\}_{n \\in \\mathbb{N}}$（$z \\in W_n(z) \\subseteq X \\setminus M$）に対してある閉集合 $K \\subseteq X \\setminus M$ が存在してすべての $n \\in \\mathbb{N}$ で $M \\cap \\overline{\\bigcup_{z \\in K} W_n(z)} \\neq \\emptyset$ が成り立つ。",
    "hypotheses": [
      "(1) では $(X, \\tau)$ が $T_3$ 空間、$p \\in X$；(2) では正規 $T_1$ 空間（後半では全点 CP 開近傍基を持つ $M_3$ 空間）、$M \\subseteq X$ 閉集合；(3) では $(X, \\tau)$ が $M_3$ 空間かつ非 $M_1$ 空間である。"
    ],
    "depends_on": [
      "L-0002",
      "L-0013",
      "L-0035",
      "L-0054",
      "L-0075",
      "L-0076",
      "L-0105"
    ],
    "status": "非形式検証済み",
    "formal_status": "未着手"
  },
  {
    "id": "L-0135",
    "statement": "`(X₀, τ₀)` を任意の `M₁` 空間（特に空空間または任意の距離空間）とする。各 `k ∈ ℕ` について `(M_{k+1}, d_{k+1})` を任意の距離空間、`A_{k+1} ⊆ M_{k+1}` を閉部分集合、`f_k : A_{k+1} → X_k` を連続写像として、空間列 `{(X_k, τ_k)}_{k ∈ ℕ}` を帰納的に接着空間 `X_{k+1} := M_{k+1} ∪_{f_k} X_k = (M_{k+1} ⊔ X_k)/∼_k`（同値関係 `(0, a) ∼_k (1, f_k(a))` (`a ∈ A_{k+1}`)、商写像 `q^{(k+1)} : M_{k+1} ⊔ X_k → X_{k+1}`、`ι_k(y) := q^{(k+1)}(1, y)`、`q^{(k+1)}_M(m) := q^{(k+1)}(0, m)`）により定める。共通台集合 `X := ({0} × X₀) ∪ ⋃_{k=1}^∞ ({k} × (M_k ∖ A_k))`（互いに素な直和）と、帰納的単射 `j_k : X_k → X`（`j₀(x) := (0, x)`、`j_{k+1}(ι_k(y)) := j_k(y)` (`y ∈ X_k`)、`j_{k+1}(q^{(k+1)}_M(m)) := (k+1, m)` (`m ∈ M_{k+1} ∖ A_{k+1}`)）、および弱（帰納的極限）位相 `τ_X := {U ⊆ X : ∀ k ∈ ℕ, j_k^{-1}(U) ∈ τ_k}` を備えた空間 `(X, τ_X) = lim_{→ k ∈ ℕ} X_k` を考える。このとき：\n1. `(X, τ_X)` は有効な位相空間であり、各 `j_k : X_k → X̂_k := j_k(X_k)` は `X` の閉部分空間への位相同型写像である；\n2. `(X, τ_X)` は `Proj.IsM3(X)`（および `[L-0002]` より `T₃` 空間）かつ `Proj.IsM1(X)` を満たす；\n3. （系）：特に、(a) 閉埋め込み `Y₀ ⊆ Y₁ ⊆ Y₂ ⊆ ...` で結ばれた任意（非可分・非 `0` 次元・非局所コンパクトを含む）の距離空間列 `{Y_k}_{k ∈ ℕ}` の可算帰納的極限 `Y = lim_{→ k ∈ ℕ} Y_k`、および (b) 任意の濃度のセルを持つ任意の CW 複体 `K = lim_{→ k ∈ ℕ} K^{(k)}` は、いずれも `Proj.IsM3` かつ `Proj.IsM1` を満たす。",
    "hypotheses": [
      "`(X₀, τ₀)` は任意の `M₁` 空間（空空間を含む）である。",
      "各 `k ∈ ℕ` に対し `(M_{k+1}, d_{k+1})` は距離空間、`A_{k+1} ⊆ M_{k+1}` は閉部分集合、`f_k : A_{k+1} → X_k` は連続写像である。"
    ],
    "depends_on": [
      "L-0002",
      "L-0003",
      "L-0006",
      "L-0025",
      "L-0100",
      "L-0101"
    ],
    "status": "非形式検証済み",
    "formal_status": "未着手"
  },
  {
    "id": "L-0140",
    "statement": "`(Z, τ_Z)` を位相空間、`M ⊆ Z` を空でない閉集合（非コンパクトを許す）、`p_M ∉ Z ∖ M` を新しい点とし、台集合 `Y := (Z ∖ M) ∪ {p_M}` 上に全射 `q : Z → Y` を `q(z) := z`（`z ∈ Z ∖ M`）、`q(z) := p_M`（`z ∈ M`）で定め、商位相 `τ_Y := {W ⊆ Y : q^{-1}(W) ∈ τ_Z}` を入れる。このとき次が成り立つ：\n1. （商写像の閉性と `M₃` 性の保存）：`q` は閉連続全射であり、任意の部分集合 `A ⊆ Z` に対し `cl_Y(q(A)) = q(cl_Z(A))` が成り立つ。さらに `(Z, τ_Z)` が `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）であるならば、商空間 `(Y, τ_Y)` も `M₃` 空間（`Proj.IsM3`）である。\n2. （`M₁` 空間における外開基の商特徴付け）：`(Z, τ_Z)` が `M₁` 空間（`SPEC.md` §2.4 / `Proj.IsM1`）であるならば、次の 3 条件は同値である：(a) `M` は `(Z, τ_Z)` において `σ`-CP 開外開基を持つ；(b) 点 `p_M` は `(Y, τ_Y)` において `σ`-CP 開近傍基を持つ；(c) `(Y, τ_Y)` は `M₁` 空間（`Proj.IsM1`）である。さらに `(Z, τ_Z)` が全点 CP 開近傍基を持つ `M₁` 空間（とくに第一可算 `M₁` 空間）であるならば、`[L-0054]`、`[L-0106]`(2)、および `[L-0105]` により (a)–(c) は次の (d), (e) とも同値である：(d) `M` は `(Z, τ_Z)` において `σ`-CP 閉近傍基を持つ；(e) `Z ∖ M` 上に `[L-0105]`(B) の推移的開近傍割当列 `{W_n}_{n ∈ ℕ}` が存在する。",
    "hypotheses": [
      "`(Z, τ_Z)` は位相空間であり、`M ⊆ Z` は空でない閉集合である（(1) 後半では `Proj.IsM3(Z)`、(2) では `Proj.IsM1(Z)` および後半では全点 CP 開近傍基を仮定する）。"
    ],
    "depends_on": [
      "L-0002",
      "L-0003",
      "L-0006",
      "L-0013",
      "L-0054",
      "L-0105",
      "L-0106"
    ],
    "status": "非形式検証済み",
    "formal_status": "未着手"
  },
  {
    "id": "L-0142",
    "statement": "`(X, τ_X), (Y, τ_Y)` を任意の 2 つの `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）、`A ⊆ X` を閉部分集合、`f : A → Y` を連続写像とする。非交和 `X ⊔ Y := ({0} × X) ∪ ({1} × Y)` 上で `(0, a) ∼ (1, f(a))`（`a ∈ A`）によって生成される同値関係 `∼` の商集合 `Z := (X ⊔ Y) / ∼` に商位相 `τ_Z` を入れた接着空間 `X ∪_f Y`（商写像を `q : X ⊔ Y → Z`、`q_X(x) := q(0, x)`、`q_Y(y) := q(1, y)` とおく）は、常に `Proj.IsM3(Z)`（および `[L-0002]` より `T₃` 空間）である。",
    "hypotheses": [
      "`(X, τ_X), (Y, τ_Y)` は `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）である。",
      "`A ⊆ X` は閉部分集合、`f : A → Y` は連続写像である。"
    ],
    "depends_on": [
      "L-0002",
      "L-0003",
      "L-0007",
      "L-0013"
    ],
    "status": "非形式検証済み",
    "formal_status": "未着手"
  },
  {
    "id": "L-0143",
    "statement": "1. （全点 CP 開近傍基を持つ `M₂` 空間の `M₁` 性）：`(X, τ)` を、すべての点 `p ∈ X` が閉包保存（CP）な開近傍基 `𝒰(p) ⊆ τ`（開集合の CP 族であり、`∀ U ∈ 𝒰(p), p ∈ U` かつ `∀ O ∈ τ, (p ∈ O ⇒ ∃ U ∈ 𝒰(p), U ⊆ O)` を満たす族；とくに `[L-0054]` より任意の第一可算空間で成立）を持つ `M₂` 空間（`SPEC.md` §2.5）とする。このとき `(X, τ)` は `M₁` 空間（`SPEC.md` §2.4 / `Proj.IsM1`）であり、かつ正則閉集合（`W = cl_X(int_X(W))`）からなる `σ`-CP 準基を持つ。\n2. （第一可算 `M₁`／`M₂` 空間の遺伝的 `M₁` 性と第一可算 `M₃` での `M₁ ⇔ M₂`）：`(X, τ)` が第一可算 `M₂` 空間（とくに第一可算 `M₁` 空間）であるならば、任意の部分集合 `Y ⊆ X`（部分空間位相 `τ_Y := {U ∩ Y : U ∈ τ}` を備える）も第一可算 `M₂` 空間かつ `M₁` 空間である。とくに、第一可算 `M₃` 空間 `(X, τ)` が `M₁` 空間であることと `M₂` 空間であることは同値であり、さらに孤立点補空間（`Z ∖ F` の全点が `Z` で孤立）を持つ任意の第一可算 `M₂` 空間 `(Z, τ_Z)` と任意の閉部分集合 `F ⊆ Z` に対し、`(F, τ_F)` は `M₁` 空間であり `(Z, τ_Z)` は `[L-0027]` の境界保存条件 `cl_Z(C) ∩ F ⊆ cl_F(C ∩ F)`（すべての `C ∈ 𝒞` について）を満たす `σ`-CP 開基 `𝒞` を持つ。\n3. （可算閉特異点集合への拡張）：`(X, τ)` を `M₂` 空間、`E ⊆ X` を高々可算な閉集合とする。もし `X ∖ E` のすべての点 `x ∈ X ∖ E` が `X` において CP 開近傍基を持ち（とくに `X ∖ E` の全点で第一可算であり）、かつ各 `p ∈ E` が `X` において `σ`-CP 開近傍基を持つならば、`(X, τ)` は `M₁` 空間である。（より一般に、`M₃` 空間 `(X, τ)` の閉集合 `E ⊆ X` に対し、開部分空間 `(X ∖ E, τ_{X ∖ E})` が `M₁` 空間であるならば、`X` における `σ`-CP 開族 `𝒪_ext ⊆ τ` が存在して、任意の `x ∈ X ∖ E` と任意の `W ∈ τ`（`x ∈ W`）に対し `x ∈ B ⊆ W` を満たす `B ∈ 𝒪_ext` が存在する。）",
    "hypotheses": [
      "(1) では `(X, τ)` は全点が CP 開近傍基を持つ `M₂` 空間である。",
      "(2) では `(X, τ)` は第一可算 `M₂` 空間（または第一可算 `M₁`／`M₃` 空間）であり、`Y ⊆ X` は任意の部分集合（後半では孤立点補空間を持つ第一可算 `M₂` 空間 `Z` と閉集合 `F ⊆ Z`）である。",
      "(3) では `(X, τ)` は `M₂` 空間かつ `E ⊆ X` は高々可算閉集合で `X ∖ E` の全点が CP 開近傍基・`E` の各点が `σ`-CP 開近傍基を持つ（一般形では `M₃` 空間、閉集合 `E ⊆ X`、`X ∖ E` が `M₁`）。"
    ],
    "depends_on": [
      "L-0004",
      "L-0007",
      "L-0013",
      "L-0027",
      "L-0054",
      "L-0074",
      "L-0107",
      "L-0126",
      "L-0127"
    ],
    "status": "非形式検証済み",
    "formal_status": "未着手"
  },
  {
    "id": "L-0149",
    "statement": "1. （対照結果：可算・非局所コンパクト・散在的 Polish 空間における完全肯定性）：`ℙ = ℕ^ℕ` の部分空間 `X₀ := {u_∞} ∪ {u_{i, j} : i, j ∈ ℕ}`（ここで `u_∞ := 0^ω`、`u_{i, j} := 0^i^⌢(j+1)^⌢0^ω`）について次が成り立つ：\n   - (a) `X₀` は可算無限・非局所コンパクト・散在的（`u_∞` 以外の全点 `u_{i, j}` が孤立点）・非空 `0` 次元・完備距離化可能（Polish：`ℙ` の閉部分空間）である；\n   - (b) `X₀` は `[L-0141]`(c) の条件 `(*)` を単一層（`𝒦₀ = 𝒦^*(X₀)`、`𝒦_n = ∅` for `n ≥ 1`）かつ有限集合値写像 `Φ₀ : 𝒪^*(X₀) → 𝒦(X₀)`（すべての `V ∈ 𝒪^*(X₀)` で `1 ≤ |Φ₀(V)| < ∞`）により満たす；\n   - (c) `Y₀ := C_k(X₀, {0, 1})` は clopen `σ`-閉包保存開基を持つ `T₃` 空間（`M₀` 空間、したがって `Proj.IsM1(Y₀)`・`M₂` 空間・`Proj.IsM3(Y₀)`）であり、かつ `Proj.IsM3(C_k(X₀, ℝ))` が成り立つ。\n2. （孤立点のない非空可算 `0` 次元可分距離空間 `X` 上の `(*)` の部分境界）：`X` を孤立点のない非空可算 `0` 次元可分距離空間（とくに `[L-0147]`(1) より `X ∈ {ℚ, Q₀, Q₁}`）とし、単射枚挙 `X = {q_m : m ∈ ℕ}` を固定する。\n   - (a) 非空有限部分集合族 `𝒦_fin^*(X)` 上に制限した条件 `(*)` は、単一層および単元値写像 `Φ_min(V) := {q_{min{m : q_m ∈ V}}}`、`φ_fin(K) := {q_m : m ≤ max{k : q_k ∈ K}}` により成り立つが、この `Φ_min` はいかなる無限コンパクト集合 `K ∈ 𝒦^*(X)` に対しても `(*)`(ii) を満たす `φ(K) ∈ 𝒦^*(X)` を許さない；\n   - (b) `Q₁ := {s^⌢0^ω : s ∈ {0, 1}^{<ℕ}} ⊆ 2^ω` において基本円筒族 `𝒰₁ := {[s] ∩ Q₁ : s ∈ {0, 1}^{<ℕ}}` に定義域を制限した条件 `(*)` は、単一層・単元値写像 `Φ_cyl([s] ∩ Q₁) := {s^⌢0^ω}` および `φ_cyl(K) := K ∪ {s^⌢0^ω : s ∈ {0, 1}^{<ℕ}, [s] ∩ K ≠ ∅}` により成り立つ。しかし一般の非空 clopen 集合への自然な延長である最短円筒選択 `Φ_short(V) := {s^*(V)^⌢0^ω}`（ここで `s^*(V)` は `[s] ∩ Q₁ ⊆ V` を満たす `s ∈ {0, 1}^{<ℕ}` のうち長さ `|s|` 最小・同長では辞書式最小のもの）は、`K := {0^ω} ∪ {0^m 1 0^ω : m ∈ ℕ_{≥ 1}} ∈ 𝒦^*(Q₁)` と `V_m := ([0^m 1 0] ∪ [1^{m+1}]) ∩ Q₁ ∈ 𝒪^*(Q₁)`（`m ∈ ℕ_{≥ 1}`）に対し `V_m ∩ K ≠ ∅` かつ `Φ_short(V_m) = {1^{m+1} 0^ω}` となるため、いかなる `L ∈ 𝒦^*(Q₁)` に対しても `(*)`(ii) が破綻する；\n   - (c) `[L-0148]`(2) により存在が保証される、非空 clopen 集合からなる任意の互いに素な可算分割 `X = ⨆_{m ∈ ℕ} C_m`（`∀ m ∈ ℕ, C_m ∈ 𝒪^*(X)`）が生成する部分族 `𝒪_split^*(X) := {V_I := ⨆_{m ∈ I} C_m : ∅ ≠ I ⊆ ℕ}` に定義域を制限した条件 `(*)` は、各 `C_m` から代表元 `c_m ∈ C_m` を固定して `Φ_split(V_I) := {c_{min(I)}}`、`φ_split(K) := K ∪ {c_m : m ≤ max{k : C_k ∩ K ≠ ∅}}` とおくことにより単一層で成り立つ。",
    "hypotheses": [
      "`X₀ = {u_∞} ∪ {u_{i, j} : i, j ∈ ℕ} ⊆ ℙ` は `ℙ = ℕ^ℕ` の部分空間位相を備える。",
      "(2) では `X` は孤立点のない非空可算 `0` 次元可分距離空間であり、単射枚挙 `X = {q_m : m ∈ ℕ}` が固定されている。"
    ],
    "depends_on": [
      "L-0006",
      "L-0039",
      "L-0062",
      "L-0141",
      "L-0147",
      "L-0148"
    ],
    "status": "非形式検証済み",
    "formal_status": "未着手"
  },
  {
    "id": "L-0150",
    "statement": "1. （一般距離空間の閉集合の `1`-CP 閉近傍基と非空閉商の `M₁ ∧ M₃` 性）：`(M, d)` を任意の距離空間（`M = ∅` を許す）とする。このとき `Proj.IsM1(M) ∧ Proj.IsM3(M)` が成り立ち、さらに任意の閉集合 `F ⊆ M`（`F = ∅` および `F = M` を許す）について、`F` は `M` において `1`-CP 閉近傍基を持ち、より強く `M ∖ F` 上の単一の推移的開近傍割当 `W : M ∖ F → τ_M`（すべての `z ∈ M ∖ F` で `z ∈ W(z) ⊆ M ∖ F`、かつ `z' ∈ W(z) ⇒ W(z') ⊆ W(z)`）であって、任意の `M`-閉集合 `K ⊆ M ∖ F` に対し `F ∩ cl_M(⋃_{z ∈ K} W(z)) = ∅` を満たし、さらに `∅ ≠ F ⊊ M` のときはすべての `z ∈ M ∖ F` と `y ∈ W(z)` に対し `d(z, y) < (2/3) d(y, F)` かつ `d(z, y) < (2/3) d(z, F)`（ここに `d(x, F) := inf_{p ∈ F} d(x, p)`）を満たすものが存在する。また `F ≠ ∅` ならば、閉縮約商 `M / F` は `Proj.IsM1(M / F) ∧ Proj.IsM3(M / F)` を満たす。\n2. （白頭型コンパクト因子積商写像・接着空間の商および閉部分空間分解）：\n   - (a) `q : S → T` を位相空間の間の商写像（`S = ∅ ⇔ T = ∅` を許す）とし、`(K, τ_K)` を任意のコンパクト `T₂` 空間（`K = ∅` を許す；とくに `K = [0, 1]`）とする。このとき積写像 `q × id_K : S × K → T × K` は商写像である。\n   - (b) `(X, τ_X), (Y, τ_Y)` を位相空間（空空間を許し、`Y = ∅` のときは `A = ∅` とする）、`A ⊆ X` を閉集合、`f : A → Y` を連続写像とし、`Z := X ∪_f Y = (X ⊔ Y) / ∼`（商写像 `q : X ⊔ Y → Z`、`q_X(x) := q(0, x)`、`q_Y(y) := q(1, y)`）とおく。このとき：\n     - (i) 任意のコンパクト `T₂` 空間 `K` に対し、`Z × K ≅ (X × K) ∪_{f × id_K} (Y × K)` である。\n     - (ii) 任意の非空閉集合 `M ⊆ Z` に対し、`M_X := q_X^{-1}(M) ⊆ X`、`M_Y := q_Y^{-1}(M) ⊆ Y`、`A₁ := A ∪ M_X`（`X` の閉集合）とおき、`M_Y ≠ ∅` なら `Y₁ := Y / M_Y`（`M_Y` を新点 `p_*` へ潰す商写像を `q₁ : Y → Y₁`）、`M_Y = ∅` なら `Y₁ := Y ⊔ {p_*}`（`p_* ∉ Y`、`{p_*}` は `Y₁` で clopen、包含写像を `q₁ : Y → Y₁`）とおく。写像 `g : A₁ → Y₁` を `a ∈ A` で `g(a) := q₁(f(a))`、`x ∈ M_X` で `g(x) := p_*` と定めると、`g` は連続であり `Z / M ≅ X ∪_g Y₁` が成り立つ。\n     - (iii) 任意の閉集合 `F ⊆ Z` に対し、`F_X := q_X^{-1}(F) ⊆ X`、`F_Y := q_Y^{-1}(F) ⊆ Y` とおくと、部分空間 `(F, τ_F)` は接着空間 `F_X ∪_{f|_{F_X ∩ A}} F_Y` と同相である。",
    "hypotheses": [
      "(1) では `(M, d)` は任意の距離空間、`F ⊆ M` は閉集合である。",
      "(2)(a) では `q : S → T` は商写像、`K` はコンパクト `T₂` 空間、(2)(b) では `A ⊆ X` は閉集合、`f : A → Y` は連続写像、`K` はコンパクト `T₂` 空間、`M ⊆ Z` は非空閉集合、`F ⊆ Z` は閉集合である。"
    ],
    "depends_on": [
      "L-0005",
      "L-0006",
      "L-0011",
      "L-0025",
      "L-0054",
      "L-0100",
      "L-0105",
      "L-0140",
      "L-0143",
      "L-0146"
    ],
    "status": "非形式検証済み",
    "formal_status": "未着手"
  },
  {
    "id": "L-0152",
    "statement": "1. （`σ`-CP 閉近傍基の `1`-CP 昇格）：`(X, τ)` を `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3(X)`）、`M ⊆ X` を閉部分集合とする。もし `M` が `X` において `σ`-CP 閉近傍基を持つならば、`M` は `X` において `1`-CP 閉近傍基を持ち、したがって `[L-0105]` により `X ∖ M` 上に単一の推移的開近傍割当 `W : X ∖ M → τ`（`∀ z ∈ X ∖ M, z ∈ W(z) ⊆ X ∖ M` かつ `∀ z, z' ∈ X ∖ M, (z' ∈ W(z) ⇒ W(z') ⊆ W(z))`）であって任意の閉集合 `K ⊆ X ∖ M` に対し `M ∩ cl_X(⋃_{z ∈ K} W(z)) = ∅` を満たすものが存在する。\n2. （`M₂`・`M₃` 空間におけるコンパクト集合の `1`-CP 閉近傍基）：任意の `M₂` 空間 `(X, τ)`（`SPEC.md` §2.5；`[L-0146]` より任意の `M₃` 空間）の任意のコンパクト部分集合 `M ⊆ X` は `X` において `1`-CP 閉近傍基（および対応する単一の推移的開近傍割当 `W : X ∖ M → τ`）を持つ。\n3. （一般 `M₁` 空間におけるコンパクト閉商の無条件 `M₁` 性）：`(Z, τ_Z)` を任意の `M₁` 空間（`SPEC.md` §2.4 / `Proj.IsM1(Z)`；全点 CP 開近傍基や第一可算性を仮定しない）、`M ⊆ Z` を空でないコンパクト部分集合とする。このとき `M` は `Z` で閉集合かつ `Z` において `σ`-CP 開外開基を持ち、したがって `[L-0140]` により閉商空間 `Z / M` は `Proj.IsM1(Z / M)` かつ `Proj.IsM3(Z / M)` を満たす。",
    "hypotheses": [
      "(1) では `Proj.IsM3(X)` かつ `M ⊆ X` は `σ`-CP 閉近傍基を持つ閉集合である。",
      "(2) では `(X, τ)` は `M₂` 空間（または `M₃` 空間）かつ `M ⊆ X` はコンパクト部分集合である。",
      "(3) では `Proj.IsM1(Z)` かつ `M ⊆ Z` は空でないコンパクト部分集合である。"
    ],
    "depends_on": [
      "L-0006",
      "L-0007",
      "L-0105",
      "L-0127",
      "L-0129",
      "L-0140",
      "L-0146"
    ],
    "status": "非形式検証済み",
    "formal_status": "未着手"
  },
  {
    "id": "L-0153",
    "statement": "1. （コンパクト積と帰納的極限の交換）：空間列 `{(X_k, τ_k)}_{k ∈ ℕ}` が閉位相埋め込み `i_k : X_k ↪ X_{k+1}` をなし、共通台集合 `X := ⋃_{k ∈ ℕ} X̂_k`（`X̂_k ⊆ X̂_{k+1}`、`j_k : X_k → X̂_k` が位相同型）上の弱位相 `τ_X := {U ⊆ X : ∀ k ∈ ℕ, j_k^{-1}(U) ∈ τ_k}` を持つとする。`(K, τ_K)` が任意のコンパクト `T₃` 空間（とくに `[0, 1]`）であるならば、直積位相空間 `(X × K, τ_X × τ_K)` は `{X_k × K}_{k ∈ ℕ}` の弱位相 `τ_lim := {U ⊆ X × K : ∀ k ∈ ℕ, (j_k × id_K)^{-1}(U) ∈ τ_{X_k × K}}` と一致する。\n2. （非距離台空間 `X = lim_{→} X_k` 上の接着空間の `Proj.IsM1 ∧ Proj.IsM3` 保存則）：`[L-0135]` の空間 `(X, τ_X) = lim_{→ k ∈ ℕ} X_k` において、初期空間 `(X₀, τ₀)` が空空間または任意の距離空間（各 `k ∈ ℕ` に対する `(M_{k+1}, d_{k+1})` も距離空間、`A_{k+1} ⊆ M_{k+1}` 閉、`f_k : A_{k+1} → X_k` 連続）であると仮定する。このとき `X` の任意の閉部分集合 `A ⊆ X`、任意の `M₁` 空間 `(Y, τ_Y)`（`Proj.IsM1(Y)`）、および任意の連続写像 `f : A → Y` に対し、接着空間 `X ∪_f Y` は `[L-0135]` 型の帰納的極限 `lim_{→ k ∈ ℕ} Z_k` と位相同型であり、したがって `Proj.IsM1(X ∪_f Y)` かつ `Proj.IsM3(X ∪_f Y)` を満たす。\n3. （系：既知非距離 `M₁` 空間族と `[0, 1]` 積の全閉商・接着空間の確定）：上記 (2) の空間 `X`（および `X × [0, 1]`）において、任意の非空閉部分集合 `M` に対する閉縮約商空間 `X / M`（resp. `(X × [0, 1]) / M`）はすべて `Proj.IsM1 ∧ Proj.IsM3` を満たす。とくに次の各空間 `Z` について、`Z / M`、`(Z × [0, 1]) / M`、`Z ∪_f Y`、および `(Z × [0, 1]) ∪_f Y`（`Y` は任意の `M₁` 空間）はすべて `Proj.IsM1 ∧ Proj.IsM3` である：(i) `W_I`（`[L-0019]`）；(ii) `S₂`（`[L-0018]`）；(iii) `Z_adj`（`[L-0104]`）；(iv) 任意の距離空間列の閉埋め込み可算帰納的極限 `Y_lim = lim_{→ k ∈ ℕ} Y_k`（`[L-0135]`(3)(a)）および CW 複体 `K`（`[L-0135]`(3)(b)）。",
    "hypotheses": [
      "(1) では `i_k` は閉埋め込み、`(K, τ_K)` はコンパクト `T₃` 空間である。",
      "(2), (3) では `[L-0135]` の条件に加え `X₀` は空空間または距離空間、`A ⊆ X` は閉、`Y` は `M₁` 空間、`f : A → Y` は連続写像である。"
    ],
    "depends_on": [
      "L-0002",
      "L-0006",
      "L-0018",
      "L-0019",
      "L-0100",
      "L-0104",
      "L-0135",
      "L-0150"
    ],
    "status": "非形式検証済み",
    "formal_status": "未着手"
  }
]
```

---
## 5. 同一ラウンド先行候補の公開主張（本バッチの `depends_on` 抽出分；未検証前提として扱うこと）
```json
[
  {
    "id": "C-R12-09",
    "statement": "位相空間が `M₀` 空間であるとは、`T₃` 空間（`T₁` かつ正則）であり、かつすべての元が clopen（開かつ閉）集合である `σ`-CP 開基を持つことをいう。また空間 `(S, τ_S)` が `k_ω` 空間であるとは、単調増大なコンパクト部分集合列 `K₀ ⊆ K₁ ⊆ …` が存在して `S = ⋃_{n ∈ ℕ} K_n` かつ `τ_S = {U ⊆ S : ∀ n ∈ ℕ, U ∩ K_n ∈ τ_{K_n}}` となることをいう（とくに `k_ω` 空間は `σ`-コンパクトである）。\n1. （`M₀ ×` 第 `2` 可算 `T₃` の遺伝的 `M₁` 性と `1`-CP 開外開基、および `M₀ ∪_f M₁`）：`(Z, τ_Z)` を任意の `M₀` 空間（`Z = ∅` を許す）、`(K, τ_K)` を任意の第 `2` 可算 `T₃` 空間（`K = ∅`、`K = {0}`、`K = [0, 1]` を含む）とする。このとき：\n   - (1a) 積空間 `Z × K` の任意の部分空間 `(Y, τ_Y)` は `Proj.IsM1(Y) ∧ Proj.IsM3(Y)` を満たす。\n   - (1b) `Z × K` の任意の閉集合 `M ⊆ Z × K` は `Z × K` において `1`-CP 開外開基を持つ。したがって `M ≠ ∅` ならば閉縮約商 `(Z × K) / M` は `Proj.IsM1((Z × K) / M) ∧ Proj.IsM3((Z × K) / M)` を満たす。\n   - (1c) `(X, τ_X)` を任意の `M₀` 空間、`A ⊆ X` を閉集合、`(W, τ_W)` を任意の `M₁` 空間（`X = ∅` または `W = ∅` を許し、`W = ∅` なら `A = ∅`）、`f : A → W` を連続写像とするとき、接着空間 `X ∪_f W` は `Proj.IsM1(X ∪_f W) ∧ Proj.IsM3(X ∪_f W)` を満たす。さらに `W` のすべての閉部分空間が `M₁` 空間であるならば、`X ∪_f W` のすべての閉部分空間も `M₁` 空間である。\n2. （全閉部分空間 `M₁` 空間の完全像の `M₁ ∧ M₃` 保存則）：`(S, τ_S)` のすべての閉部分空間 `(F, τ_F)` が `M₁` 空間であり（とくに (1a) より任意の `M₀ × K` の部分空間、および (1c) 後半の `X ∪_f W` を含む）、`g : S → Y` が完全写像（すべての `y ∈ Y` で `g^{-1}({y})` がコンパクトである閉連続全射；とくに任意の有限対一閉連続全射を含む）であるならば、`(Y, τ_Y)` は常に `Proj.IsM1(Y) ∧ Proj.IsM3(Y)` を満たす。\n3. （`C_k(X₀, {0, 1}) × [0, 1]`・`C_k(ℙ, {0, 1}) × [0, 1]`・`S_box × [0, 1]` 等の一括確定）：`X₀ := {0^ω} ∪ {0^i^⌢(j+1)^⌢0^ω : i, j ∈ ℕ} ⊆ ℙ` に対する `Y₀ := C_k(X₀, {0, 1})`（`[L-0149]`(1)(c)）、`Y_ℙ := C_k(ℙ, {0, 1})`（`[L-0044]`, `[L-0065]`：全点非第一可算）、および `S_box := {x ∈ ℙ^ℕ : {i ∈ ℕ : x(i) ≠ 0^ω} が有限}`（箱積位相の部分空間位相：全点非第一可算かつ非 `σ`-コンパクト・非 `k_ω`）はいずれも `M₀` 空間である。したがって任意の `Z ∈ {Y₀, Y_ℙ, S_box}`、任意の第 `2` 可算 `T₃` 空間 `K`（とくに `K = {0}` および `K = [0, 1]`）、および任意の部分空間 `S ⊆ Z × K` に対し：(i) `S` は `Proj.IsM1(S) ∧ Proj.IsM3(S)`；(ii) 任意の非空閉集合 `M ⊆ Z × K` に対する閉縮約商 `(Z × K) / M` は `Proj.IsM1 ∧ Proj.IsM3`；(iii) 任意の閉部分空間 `F ⊆ Z × K`（`F = Z × K` を含む）からの任意の完全写像（有限対一閉連続全射を含む）の像空間 `Y` は `Proj.IsM1(Y) ∧ Proj.IsM3(Y)`；(iv) 任意の閉集合 `A ⊆ Z`、任意の `M₁` 空間 `W`（`W = ∅` なら `A = ∅`）、および任意の連続写像 `f : A → W` に対し接着空間 `Z ∪_f W` は `Proj.IsM1 ∧ Proj.IsM3` である（さらに `W` の全閉部分空間が `M₁` なら `Z ∪_f W` の任意完全像も `Proj.IsM1 ∧ Proj.IsM3`）。",
    "hypotheses": [
      "(1) では `Z, X` は `M₀` 空間、`K` は第 `2` 可算 `T₃` 空間、`A ⊆ X` は閉集合、`W` は `M₁` 空間（`W = ∅ ⇒ A = ∅`）、`f : A → W` は連続写像である。",
      "(2) では `S` の全閉部分空間が `M₁` 空間、`g : S → Y` は完全写像である。",
      "(3) では `Z ∈ {Y₀, Y_ℙ, S_box}`、`K` は第 `2` 可算 `T₃` 空間である。"
    ],
    "depends_on": [
      "L-0001",
      "L-0002",
      "L-0004",
      "L-0005",
      "L-0006",
      "L-0011",
      "L-0013",
      "L-0026",
      "L-0035",
      "L-0037",
      "L-0039",
      "L-0044",
      "L-0061",
      "L-0065",
      "L-0067",
      "L-0140",
      "L-0142",
      "L-0143",
      "L-0149",
      "L-0150"
    ]
  }
]
```

---
## 6. 検証対象の補題候補（3 件）
```json
[
  {
    "provisional_id": "C-R12-08",
    "statement": "1. `(X, d_X), (Y, d_Y)` を任意の距離空間（空空間を許し、`Y = ∅` のときは `A = ∅`）、`A ⊆ X` を閉集合、`f : A → Y` を連続写像とし、`Z := X ∪_f Y` とおく。このとき任意の `M₁` 空間 `W`、閉集合 `E ⊆ Z × [0, 1]`、および連続写像 `g : E → W`（`W = ∅` のときは `E = ∅`）に対し、接着空間 `(Z × [0, 1]) ∪_g W` は `Proj.IsM1 ∧ Proj.IsM3` を満たす。\n2. とくに、接着空間 `Z_adj`（`[L-0104]`）および任意の無限集合 `I` に対する CW ハリネズミ `W_I`（`[L-0019]`）についても、任意の `M₁` 空間 `W`、閉集合 `E`、および連続写像 `g : E → W`（`W = ∅` のときは `E = ∅`）に対する接着空間 `(Z_adj × [0, 1]) ∪_g W` および `(W_I × [0, 1]) ∪_g W` はいずれも `Proj.IsM1 ∧ Proj.IsM3` を満たす。",
    "hypotheses": [
      "(1) では `(X, d_X), (Y, d_Y)` は距離空間（`Y = ∅ ⇒ A = ∅`）、`A ⊆ X` は閉集合、`f : A → Y` は連続写像、`W` は `M₁` 空間、`E ⊆ (X ∪_f Y) × [0, 1]` は閉集合、`g : E → W` は連続写像（`W = ∅ ⇒ E = ∅`）である。",
      "(2) では `Z_adj` は `[L-0104]` の接着空間、`W_I` は任意の無限集合 `I` に対する `[L-0019]` の CW ハリネズミである。"
    ],
    "depends_on": [
      "L-0006",
      "L-0011",
      "L-0019",
      "L-0100",
      "L-0104",
      "L-0135",
      "L-0150"
    ],
    "proof": "1. （(1) の設定）：`X₁ := X × [0, 1]`（積距離 `d_{X₁}((x, s), (x', s')) := d_X(x, x') + |s - s'|`）および `Y₁ := Y × [0, 1]`（同様の積距離 `d_{Y₁}`）は距離空間（空空間なら空）であり、`A₁ := A × [0, 1]` は `X₁` の閉集合、`f₁ := f × id_{[0, 1]} : A₁ → Y₁` は連続写像である。Heine–Borel の定理より `[0, 1]` はコンパクト `T₂` 空間ゆえ、`[L-0150]`(2)(b)(i) により `Z × [0, 1] ≅ X₁ ∪_{f₁} Y₁` が成り立つ（この商写像を `q_{X₁}, q_{Y₁}` と記す）。\n2. （(1) の証明）：`W` を `M₁` 空間、`E ⊆ Z × [0, 1] ≅ X₁ ∪_{f₁} Y₁` を閉集合、`g : E → W` を連続写像とする。もし `W = ∅` なら `E = ∅` ゆえ `(Z × [0, 1]) ∪_∅ ∅ ≅ Z × [0, 1] ≅ X₁ ∪_{f₁} Y₁` であり、`Y₁ = ∅` なら `A₁ = ∅` より `X₁` に同相で `[L-0150]`(1) より成立、`Y₁ ≠ ∅` なら `[L-0150]`(1) より `Proj.IsM1(Y₁)` かつ `[L-0135]`(2)（`k ≥ 1` 以降を `∅` とした `1` 段接着空間）より `Proj.IsM1 ∧ Proj.IsM3` である（`X₁ = Y₁ = W = ∅` でも `[L-0011]`・`[L-0006]` より成立）。もし `X₁ = ∅`（よって `A₁ = ∅`）なら `X₁ ∪_{f₁} Y₁ ≅ Y₁` ゆえ `[L-0135]`(2)（`X₀ := W`, `M₁ := Y₁`）から直ちに `Y₁ ∪_g W` は `M₁ ∧ M₃` であり、`Y₁ = ∅`（よって `A₁ = ∅`）なら `X₁ ∪_{f₁} Y₁ ≅ X₁` より同様である。以下 `X₁, Y₁, W` が非空とする。`q_{Y₁}^{-1}(E) ⊆ Y₁` は閉集合で `g₀ := g ∘ q_{Y₁}|_{q_{Y₁}^{-1}(E)} : q_{Y₁}^{-1}(E) → W` は連続ゆえ、`[L-0135]`(2) により `W₁ := Y₁ ∪_{g₀} W`（商写像 `q^{(1)} : Y₁ ⊔ W → W₁`）は `M₁` 空間である。次に `A₂ := A₁ ∪ q_{X₁}^{-1}(E)`（`X₁` の閉集合）上に `g₁ : A₂ → W₁` を `a ∈ A₁` で `g₁(a) := q^{(1)}(0, f₁(a))`、`x ∈ q_{X₁}^{-1}(E)` で `g₁(x) := q^{(1)}(1, g(q_{X₁}(x)))` と定めると、`a ∈ A₁ ∩ q_{X₁}^{-1}(E)` で `q^{(1)}(0, f₁(a)) = q^{(1)}(1, g₀(f₁(a))) = q^{(1)}(1, g(q_{X₁}(a)))` より well-defined、かつ閉集合貼合せより連続である。商写像と恒等写像の直和および商写像の合成が商写像であることから、`((X₁ ∪_{f₁} Y₁) ∪_g W)` と `X₁ ∪_{g₁} W₁` はいずれも `X₁ ⊔ Y₁ ⊔ W` 上の同じ同値関係（`(0, a) ∼ (1, f₁(a))`（`a ∈ A₁`）、`(0, x) ∼ (2, g(q_{X₁}(x)))`（`x ∈ q_{X₁}^{-1}(E)`）、`(1, y) ∼ (2, g(q_{Y₁}(y)))`（`y ∈ q_{Y₁}^{-1}(E)`））の商空間であり商位相の一意性から同相ゆえ、`[L-0135]`(2)（`X₀ := W₁`, `M₁ := X₁`, `k ≥ 1` 以降 `∅`）により `Proj.IsM1 ∧ Proj.IsM3` を得る。\n3. （(2) の証明）：まず `Z_adj` は `[L-0104]` の定義そのものにより距離空間 `M := (ℝ ∖ ℚ) × [0, 1]` と `Y := ℝ` の接着空間 `M ∪_f Y` である。次に `W_I = {0} ∪ (I × (0, 1])`（`[L-0019]`）に対して、`X := I × [0, 1]` 上に `d_X((α, t), (α, t')) := |t - t'|`、`d_X((α, t), (β, t')) := 2`（`α ≠ β`）と定めると `d_X` は距離をなし（対称性・正定値性は明白、三角不等式は `α = γ ≠ β` で `|t - t''| ≤ 1 < 4`、`α ≠ γ` で右辺 `≥ 2` より成立）、`A := I × {0}` は `X` の閉集合（`d_X((α, t), A) = t > 0` for `t > 0`）、`Y := {0}` は `1` 点距離空間、定値写像 `f : A → {0}` は連続である。全単射 `φ : X ∪_f {0} → W_I`（`q_Y(0) ↦ 0`、`q_X(α, t) ↦ (α, t)` for `t > 0`）のもとで `U ⊆ W_I` が `X ∪_f {0}` で開 `⇔` 各 `α ∈ I` で `{α} × [0, 1]` への逆像が開 `⇔` 各 `U_α` が `(0, 1]` で開かつ `0 ∈ U ⇒ ∀ α ∈ I, ∃ r_α ∈ (0, 1], (0, r_α) ⊆ U_α` となり、`[L-0019]` の `τ_{W_I}` と一致するため `W_I ≅ X ∪_f {0}` である。よって (1) より `(Z_adj × [0, 1]) ∪_g W` および `(W_I × [0, 1]) ∪_g W` はともに `Proj.IsM1 ∧ Proj.IsM3` を満たす。",
    "unverified_premises": [
      "選択公理（`Classical.choice`：`[L-0135]`, `[L-0150]` を経由）",
      "Heine–Borel の定理（閉区間 `[0, 1]` のコンパクト性）"
    ]
  },
  {
    "provisional_id": "C-R12-09",
    "statement": "位相空間が `M₀` 空間であるとは、`T₃` 空間（`T₁` かつ正則）であり、かつすべての元が clopen（開かつ閉）集合である `σ`-CP 開基を持つことをいう。また空間 `(S, τ_S)` が `k_ω` 空間であるとは、単調増大なコンパクト部分集合列 `K₀ ⊆ K₁ ⊆ …` が存在して `S = ⋃_{n ∈ ℕ} K_n` かつ `τ_S = {U ⊆ S : ∀ n ∈ ℕ, U ∩ K_n ∈ τ_{K_n}}` となることをいう（とくに `k_ω` 空間は `σ`-コンパクトである）。\n1. （`M₀ ×` 第 `2` 可算 `T₃` の遺伝的 `M₁` 性と `1`-CP 開外開基、および `M₀ ∪_f M₁`）：`(Z, τ_Z)` を任意の `M₀` 空間（`Z = ∅` を許す）、`(K, τ_K)` を任意の第 `2` 可算 `T₃` 空間（`K = ∅`、`K = {0}`、`K = [0, 1]` を含む）とする。このとき：\n   - (1a) 積空間 `Z × K` の任意の部分空間 `(Y, τ_Y)` は `Proj.IsM1(Y) ∧ Proj.IsM3(Y)` を満たす。\n   - (1b) `Z × K` の任意の閉集合 `M ⊆ Z × K` は `Z × K` において `1`-CP 開外開基を持つ。したがって `M ≠ ∅` ならば閉縮約商 `(Z × K) / M` は `Proj.IsM1((Z × K) / M) ∧ Proj.IsM3((Z × K) / M)` を満たす。\n   - (1c) `(X, τ_X)` を任意の `M₀` 空間、`A ⊆ X` を閉集合、`(W, τ_W)` を任意の `M₁` 空間（`X = ∅` または `W = ∅` を許し、`W = ∅` なら `A = ∅`）、`f : A → W` を連続写像とするとき、接着空間 `X ∪_f W` は `Proj.IsM1(X ∪_f W) ∧ Proj.IsM3(X ∪_f W)` を満たす。さらに `W` のすべての閉部分空間が `M₁` 空間であるならば、`X ∪_f W` のすべての閉部分空間も `M₁` 空間である。\n2. （全閉部分空間 `M₁` 空間の完全像の `M₁ ∧ M₃` 保存則）：`(S, τ_S)` のすべての閉部分空間 `(F, τ_F)` が `M₁` 空間であり（とくに (1a) より任意の `M₀ × K` の部分空間、および (1c) 後半の `X ∪_f W` を含む）、`g : S → Y` が完全写像（すべての `y ∈ Y` で `g^{-1}({y})` がコンパクトである閉連続全射；とくに任意の有限対一閉連続全射を含む）であるならば、`(Y, τ_Y)` は常に `Proj.IsM1(Y) ∧ Proj.IsM3(Y)` を満たす。\n3. （`C_k(X₀, {0, 1}) × [0, 1]`・`C_k(ℙ, {0, 1}) × [0, 1]`・`S_box × [0, 1]` 等の一括確定）：`X₀ := {0^ω} ∪ {0^i^⌢(j+1)^⌢0^ω : i, j ∈ ℕ} ⊆ ℙ` に対する `Y₀ := C_k(X₀, {0, 1})`（`[L-0149]`(1)(c)）、`Y_ℙ := C_k(ℙ, {0, 1})`（`[L-0044]`, `[L-0065]`：全点非第一可算）、および `S_box := {x ∈ ℙ^ℕ : {i ∈ ℕ : x(i) ≠ 0^ω} が有限}`（箱積位相の部分空間位相：全点非第一可算かつ非 `σ`-コンパクト・非 `k_ω`）はいずれも `M₀` 空間である。したがって任意の `Z ∈ {Y₀, Y_ℙ, S_box}`、任意の第 `2` 可算 `T₃` 空間 `K`（とくに `K = {0}` および `K = [0, 1]`）、および任意の部分空間 `S ⊆ Z × K` に対し：(i) `S` は `Proj.IsM1(S) ∧ Proj.IsM3(S)`；(ii) 任意の非空閉集合 `M ⊆ Z × K` に対する閉縮約商 `(Z × K) / M` は `Proj.IsM1 ∧ Proj.IsM3`；(iii) 任意の閉部分空間 `F ⊆ Z × K`（`F = Z × K` を含む）からの任意の完全写像（有限対一閉連続全射を含む）の像空間 `Y` は `Proj.IsM1(Y) ∧ Proj.IsM3(Y)`；(iv) 任意の閉集合 `A ⊆ Z`、任意の `M₁` 空間 `W`（`W = ∅` なら `A = ∅`）、および任意の連続写像 `f : A → W` に対し接着空間 `Z ∪_f W` は `Proj.IsM1 ∧ Proj.IsM3` である（さらに `W` の全閉部分空間が `M₁` なら `Z ∪_f W` の任意完全像も `Proj.IsM1 ∧ Proj.IsM3`）。",
    "hypotheses": [
      "(1) では `Z, X` は `M₀` 空間、`K` は第 `2` 可算 `T₃` 空間、`A ⊆ X` は閉集合、`W` は `M₁` 空間（`W = ∅ ⇒ A = ∅`）、`f : A → W` は連続写像である。",
      "(2) では `S` の全閉部分空間が `M₁` 空間、`g : S → Y` は完全写像である。",
      "(3) では `Z ∈ {Y₀, Y_ℙ, S_box}`、`K` は第 `2` 可算 `T₃` 空間である。"
    ],
    "depends_on": [
      "L-0001",
      "L-0002",
      "L-0004",
      "L-0005",
      "L-0006",
      "L-0011",
      "L-0013",
      "L-0026",
      "L-0035",
      "L-0037",
      "L-0039",
      "L-0044",
      "L-0061",
      "L-0065",
      "L-0067",
      "L-0140",
      "L-0142",
      "L-0143",
      "L-0149",
      "L-0150"
    ],
    "proof": "1. （(1a) の証明）：`Z = ∅` または `K = ∅` なら `Y = ∅` となり `[L-0011]`・`[L-0006]` より成立。以下 `Z ≠ ∅, K ≠ ∅` とする。2 つの `T₃` 空間 `Z, K` の積 `Z × K` は `T₁` 性（`{(z, s)}^c = ((Z ∖ {z}) × K) ∪ (Z × (K ∖ {s}))` が開）および `[L-0001]`(b) より `T₃` 空間であり、任意の部分空間 `Y ⊆ Z × K` も `T₁` かつ `[L-0004]`(1)・`[L-0001]`(b) より正則ゆえ `T₃` である。`Z` の clopen `σ`-CP 開基 `ℬ = ⋃_{n ∈ ℕ} ℬ_n` と `K` の可算開基 `{I_m : m ∈ ℕ}`（`K ≠ ∅` より非空、空集合を含んでもよい）をとる。各 `(n, m) ∈ ℕ²` で `𝒞_{n, m} := {(B × I_m) ∩ Y : B ∈ ℬ_n} ⊆ τ_Y` とおくと `⋃_{n, m} 𝒞_{n, m}` は `Y` の開基をなす。任意部分族 `𝒜' ⊆ 𝒞_{n, m}`（空なら自明）と `(z, s) ∈ cl_Y(⋃ 𝒜')` に対し、`ℬ' := {B ∈ ℬ_n : (B × I_m) ∩ Y ∈ 𝒜'}` とおくと `U₀ := ⋃ ℬ'` は clopen CP 族の和ゆえ `Z` で clopen である（`[L-0067]`(2)）。`⋃ 𝒜' = (U₀ × I_m) ∩ Y ⊆ U₀ × I_m` より `(z, s) ∈ cl_{Z × K}(U₀ × I_m) = U₀ × cl_K(I_m)`（`I_m = ∅` なら `𝒜' = {∅}` または `∅` で自明）、よってある `B₀ ∈ ℬ'` で `z ∈ B₀` となる。`(z, s)` の任意の `Y`-開近傍 `O ∈ τ_Y` に対し `O ∩ (B₀ × K)` も `(z, s)` の `Y`-開近傍（`B₀ ∈ τ_Z`）ゆえ `(U₀ × I_m) ∩ Y` と交わり、その交点 `(z', s')` は `(B₀ × I_m) ∩ Y` に属する。よって `(z, s) ∈ cl_Y((B₀ × I_m) ∩ Y)` であり `𝒞_{n, m}` は `Y` で CP である。`ℕ² ≅ ℕ` で平坦化して `Proj.IsM1(Y)`、`[L-0006]` より `Proj.IsM3(Y)` を得る。\n2. （(1b) の証明）：`M = ∅`（`Z × K = ∅` を含む）なら `{∅}`、`M = Z × K ≠ ∅` なら `{Z × K}` が `1`-CP 開外開基。以下 `∅ ≠ M ⊊ Z × K`（よって `Z ≠ ∅, K ≠ ∅`）とする。`[L-0067]`(1) により `Z` の clopen `σ`-CP 開基 `ℬ = ⋃_{n ∈ ℕ} ℬ_n` を `ℬ_n ⊆ ℬ_{n+1}` かつ `Z ∈ ℬ₀` にとり、`K` の可算開基を `{I_m : m ∈ ℕ}` とおく。各 `n, m ∈ ℕ` に対し `ℱ_{n, m} := {B ∈ ℬ_n : (B × cl_K(I_m)) ∩ M = ∅}`、`C_{n, m} := ⋃ ℱ_{n, m}` とおくと、`[L-0067]`(2) より `C_{n, m}` は `Z` で clopen かつ `(C_{n, m} × cl_K(I_m)) ∩ M = ∅` であり、`K` の正則性（`[L-0001]`(b)）より `⋃_{n, m ∈ ℕ} (C_{n, m} × I_m) = (Z × K) ∖ M` である。各 `N ∈ ℕ` で `U_N^{out} := ⋃_{n ≤ N, m ≤ N} (C_{n, m} × I_m) ∈ τ_{Z × K}` とおくと `cl_{Z × K}(U_N^{out}) = ⋃_{n ≤ N, m ≤ N} (C_{n, m} × cl_K(I_m))` は `M` と素ゆえ、`H_N := (Z × K) ∖ cl_{Z × K}(U_N^{out}) ∈ τ_{Z × K}` は `M ⊆ H_{N+1} ⊆ H_N` かつ `H_N ∩ U_N^{out} = ∅` を満たす。有限個の clopen 族 `{C_{n, m} : n, m ≤ N}` が生成する `Z` の有限ブール代数の非空原子全体 `P_{N, 1}, …, P_{N, r_N}` (`r_N ≥ 1`) をとると、`J_{N, j} := K ∖ ⋃ {cl_K(I_m) : m ≤ N ∧ ∃ n ≤ N, P_{N, j} ⊆ C_{n, m}} ∈ τ_K` に対して `H_N = ⋃_{j=1}^{r_N} (P_{N, j} × J_{N, j})` が成り立つ。各 `N ∈ ℕ` で `𝒢_N := {(B ∩ P_{N, j}) × (I_m ∩ J_{N, j}) : 1 ≤ j ≤ r_N, m ≤ N, B ∈ ℬ_N}` とおくと、各 clopen 集合 `P_{N, j}` に対し任意の `ℬ' ⊆ ℬ_N` で `cl_Z(⋃_{B ∈ ℬ'} (B ∩ P_{N, j})) = cl_Z(⋃ ℬ') ∩ P_{N, j} = ⋃_{B ∈ ℬ'} (cl_Z(B) ∩ P_{N, j}) = ⋃_{B ∈ ℬ'} cl_Z(B ∩ P_{N, j})` となるため `{B ∩ P_{N, j} : B ∈ ℬ_N}` は `Z` で CP であり、単元族 `{I_m ∩ J_{N, j}}` は `K` で CP ゆえ `[L-0026]`(c) と有限和より `𝒢_N` は `Z × K` の CP 開族（全元が `H_N` に含まれる）である。よって `𝒞_N := {⋃ 𝒢' : 𝒢' ⊆ 𝒢_N}` も `H_N` 内の CP 開族である（任意部分族 `𝒞' ⊆ 𝒞_N` の各 `C ∈ 𝒞'` に `C = ⋃ 𝒢_C`（`𝒢_C ⊆ 𝒢_N`）をとり `𝒢_N` の CP 性を用いれば `cl_{Z × K}(⋃ 𝒞') = ⋃_{C ∈ 𝒞', G ∈ 𝒢_C} cl_{Z × K}(G) ⊆ ⋃_{C ∈ 𝒞'} cl_{Z × K}(C)`）。そこで `𝒪 := {⋃_{N ∈ ℕ} C_N | (∀ N ∈ ℕ, C_N ∈ 𝒞_N) ∧ M ⊆ ⋃_{N ∈ ℕ} C_N}` とおくと、任意の `O ∈ τ_{Z × K}`（`M ⊆ O`）で `C_N(O) := ⋃ {G ∈ 𝒢_N : G ⊆ O} ∈ 𝒞_N` とおけば `M ⊆ ⋃_{N ∈ ℕ} C_N(O) ∈ 𝒪` かつ `⋃_{N ∈ ℕ} C_N(O) ⊆ O` となる。さらに任意の非空 `𝒜' ⊆ 𝒪`（各 `U ∈ 𝒜'` に表現 `{C_{U, N}}_{N ∈ ℕ}` を選択公理で固定）と `p ∈ cl_{Z × K}(⋃ 𝒜')` に対し、`p ∈ M` なら全 `U ∈ 𝒜'` で `p ∈ cl_{Z × K}(U)`、`p ∉ M` なら `p ∈ U_{N₀}^{out}` なる `N₀ ∈ ℕ` をとると `N ≥ N₀` の `C_{U, N} ⊆ H_N ⊆ H_{N₀}` は `U_{N₀}^{out}` と交わらないため（`N₀ = 0` なら `p ∉ cl_{Z × K}(⋃ 𝒜')` で起こり得ず）`N₀ ≥ 1` かつ有限和の閉包分配と `𝒞_N` の CP 性より `p ∈ ⋃_{N < N₀} ⋃_{U ∈ 𝒜'} cl_{Z × K}(C_{U, N}) ⊆ ⋃_{U ∈ 𝒜'} cl_{Z × K}(U)` を得る。よって `𝒪` は `M` の `1`-CP 開外開基であり、`M ≠ ∅` なら (1a) と `[L-0140]`(1)–(2) より `(Z × K) / M` は `Proj.IsM1 ∧ Proj.IsM3` である。\n3. （(1c) の証明：`M₀ ∪_f M₁` と閉部分空間遺伝）：`X = ∅`（よって `A = ∅`）なら `X ∪_f W ≅ W`、`W = ∅`（よって `A = ∅`）なら `X ∪_f W ≅ X`（`[L-0006]`）、`A = ∅` かつ `X, W ≠ ∅` なら `X ∪_f W ≅ X ⊔ W` となりいずれも `Proj.IsM1 ∧ Proj.IsM3`。以下 `X, W, A ≠ ∅` とする。`[L-0006]` と `[L-0142]` より `Z^* := X ∪_f W`（商写像 `q : X ⊔ W → Z^*`、`q_X(x) := q(0, x)`、`q_W(w) := q(1, w)`）は `M₃`（`[L-0002]` より `T₃`）空間である。閉集合 `E := q_W(W) ⊆ Z^*` に対し `Z^* ∖ E = q_X(X ∖ A) ≅ X ∖ A` は `[L-0061]` より `M₁` 空間ゆえ `[L-0143]`(3) 後半より `Z^* ∖ E` の全点に `Z^*` 開近傍基を与える `σ`-CP 開族 `𝒪_ext ⊆ τ_{Z^*}` が存在する。次に `[L-0067]`(1) により `X` の clopen `σ`-CP 開基 `ℬ_X = ⋃_{k ∈ ℕ} ℬ_{X, k}` を `ℬ_{X, k} ⊆ ℬ_{X, k+1}, X ∈ ℬ_{X, 0}` にとり、`C_k := ⋃ {E₀ ∈ ℬ_{X, k} : E₀ ∩ A = ∅}`（clopen）、`H₀ := X`、`H_k := X ∖ C_{k-1}`（`k ≥ 1`；clopen、`A ⊆ H_{k+1} ⊆ H_k`、`⋂_{k ∈ ℕ} H_k = A`）とおく。また `W` の `σ`-CP 開基を `ℬ_W = ⋃_{n ∈ ℕ} ℬ_{W, n}` とし、`[L-0037]` により閉集合 `A ⊆ X` に対する開延長写像 `κ : τ_A → τ_X`（`κ(V) ∩ A = V`、排反性保存、単調性）をとる。各 `B ∈ ℬ_{W, n} ∖ {∅}` と `f^{-1}(B) ⊆ O' ∈ τ_X` に対し `U_k(B, O') := ⋃ {E₀ ∩ H_k : E₀ ∈ ℬ_{X, k}, E₀ ∩ H_k ⊆ κ(f^{-1}(B)) ∩ O'}`（`X` で clopen）、`U(B, O') := ⋃_{k ∈ ℕ} U_k(B, O') ∈ τ_X` とおけば `U(B, O') ∩ A = f^{-1}(B)` かつ `U(B, O') ⊆ κ(f^{-1}(B)) ∩ O'` ゆえ `Q(B, O') := q(U(B, O') ⊔ B) ∈ τ_{Z^*}` であり、任意の `q_W(w) ∈ O ∈ τ_{Z^*}` に `w ∈ B ⊆ q_W^{-1}(O)` と `O' := q_X^{-1}(O)` をとれば `q_W(w) ∈ Q(B, O') ⊆ O` となる。各 `n ∈ ℕ` で `𝒪_n := {Q(B, O') : B ∈ ℬ_{W, n} ∖ {∅}, O' ∈ τ_X, f^{-1}(B) ⊆ O'}` とおき、非空部分族 `𝒜' ⊆ 𝒪_n` の各元に選択公理で表現 `(B_α, O'_α)`（`α ∈ J`）を固定して `p ∈ cl_{Z^*}(⋃_{α ∈ J} Q(B_α, O'_α))` をとる。`p = q_X(x)`（`x ∈ X ∖ A`）ならある `N ∈ ℕ` で `x ∉ H_N` ゆえ `k ≥ N` の `U_k(B_α, O'_α) ⊆ H_N` が除外され、各 `k < N` で `⋃_{α ∈ J} U_k(B_α, O'_α)` が clopen CP 族 `{E₀ ∩ H_k : E₀ ∈ ℬ_{X, k}}` の和として `X` で閉ゆえある `k < N, α ∈ J` で `x ∈ U_k(B_α, O'_α)` すなわち `p ∈ Q(B_α, O'_α)` を得る。`p = q_W(w)`（`w ∈ W`）なら背理法で全 `α ∈ J` で `w ∉ cl_W(B_α)` と仮定すると、`[L-0067]`(2) より `V_n(w) := W ∖ ⋃ {cl_W(B) : B ∈ ℬ_{W, n}, w ∉ cl_W(B)} ∈ τ_W` は全 `α ∈ J` で `V_n(w) ∩ B_α = ∅` ゆえ `[L-0037]`(2) より `O_w := q(κ(f^{-1}(V_n(w))) ⊔ V_n(w)) ∈ τ_{Z^*}` が `⋃_{α ∈ J} Q(B_α, O'_α)` と交わらず矛盾する。よってある `α ∈ J` で `p ∈ cl_{Z^*}(Q(B_α, O'_α))` となり、`𝒪_ext ∪ ⋃_{n ∈ ℕ} 𝒪_n` が `Z^*` の `σ`-CP 開基を与え `Proj.IsM1(Z^*) ∧ Proj.IsM3(Z^*)` が成り立つ。さらに `W` のすべての閉部分空間が `M₁` 空間のとき、`X ∪_f W` の任意の閉集合 `F` は `[L-0150]`(2)(b)(iii) より `F_X ∪_{f|_{F_X ∩ A}} F_W`（`F_X := q_X^{-1}(F) ⊆ X`、`F_W := q_W^{-1}(F) ⊆ W`；`F_W = ∅` なら `F_X ∩ A = ∅`）と同相であり、`[L-0061]` より `F_X` は `M₀` 空間、仮定より `F_W` は `M₁` 空間ゆえ前半より `F` も `M₁` 空間である。\n4. （(2) の証明）：`S = ∅` なら `Y = ∅` で自明。`S ≠ ∅` なら完全写像 `g : S → Y` の非空閉集合族 `ℱ := {F ⊆ S : F は閉かつ g(F) = Y}` に逆包含順序を入れ、任意の鎖 `{F_α}_{α ∈ Λ} ⊆ ℱ` に対し各繊維 `g^{-1}({y})` のコンパクト性と閉集合減少鎖の有限交叉性から `F_* := ⋂_{α ∈ Λ} F_α ∈ ℱ` が上界となるため Zorn の補題により極小閉全射 `F₀ ∈ ℱ` を得る。`F₀` は `S` の閉部分空間ゆえ仮定より `Proj.IsM1(F₀)` であり、以下 `g₀ := g|_{F₀} : F₀ → Y`（既約完全写像）について、まず `F₀` は `[L-0006]` より `Proj.IsM3(F₀)` ゆえ、`[L-0013]` の `H_{F₀}` と `[L-0035]` の `σ`-離散閉ネットワーク `𝒩 = ⋃_{n ∈ ℕ} 𝒩_n` に対し `H_Y(A, B) := g₀^#(H_{F₀}(g₀^{-1}(A), g₀^{-1}(B)))`（ここで `g₀^#(U) := Y ∖ g₀(F₀ ∖ U) ∈ τ_Y`）および `ℳ_n := {g₀(D) : D ∈ 𝒩_n}` を用い `S_Y(W, n) := ⋃_{M ∈ ℳ_n, M ⊆ W} H_Y(M, Y ∖ W)` を定めれば閉包公式 `cl_Y(g₀(A)) = g₀(cl_{F₀}(A))` より `Proj.IsM3(Y)` が成り立ち、`[L-0002]` より `Y` は `T₃` である。次に `F₀` の `σ`-CP 開基 `ℬ = ⋃_{n ∈ ℕ} ℬ_n` から `ℬ'_n := ⋃_{k ≤ n} ℬ_k`、`𝒬_n := {cl_{F₀}(B) : B ∈ ℬ'_n}`、`𝒬_n^{fin} := {⋃ ℱ' : ℱ' ⊆ 𝒬_n は空でない有限}` を作ると各 `Q ∈ 𝒬_n^{fin}` は正則閉であり `𝒬_n^{fin}` は CP 閉族である。`g₀` の既約性より任意の `U ∈ τ_{F₀} ∖ {∅}` で `g₀^#(U) ≠ ∅` となるため、任意の正則閉集合 `Q ⊆ F₀` で `cl_Y(g₀^#(int_{F₀}(Q))) = g₀(Q)` が成り立つ（もし `y ∈ g₀(Q) ∖ cl_Y(g₀^#(int_{F₀}(Q)))` なら `W := Y ∖ cl_Y(g₀^#(int_{F₀}(Q)))` は `g₀^{-1}(W) ∩ int_{F₀}(Q) = ∅` となり `Q = cl_{F₀}(int_{F₀}(Q))` に矛盾）。よって `𝒪_n := {g₀^#(int_{F₀}(Q)) : Q ∈ 𝒬_n^{fin}} ⊆ τ_Y` は閉包公式より CP 開族であり、各 `y ∈ W ∈ τ_Y` に対しコンパクト繊維 `g₀^{-1}({y}) ⊆ g₀^{-1}(W)` を正規性により `cl_{F₀}(B_{z_i}) ⊆ g₀^{-1}(W)` なる有限個の `B_{z_i} ∈ ℬ'_N` で覆って `Q := ⋃_{i=1}^s cl_{F₀}(B_{z_i}) ∈ 𝒬_N^{fin}` をとれば `y ∈ g₀^#(int_{F₀}(Q)) ⊆ W` を得る。ゆえに `⋃_{n ∈ ℕ} 𝒪_n` は `Y` の `σ`-CP 開基をなし、`Proj.IsM1(Y) ∧ Proj.IsM3(Y)` が成り立つ。\n5. （(3) の証明：`S_box` の `M₀`・非第一可算・非 `k_ω` 性および一括確定）：`Y₀` は `[L-0149]`(1)(c) より `M₀` 空間、`Y_ℙ` は `[L-0044]` より `M₀` 空間（かつ `[L-0065]`(4) より全点非第一可算）である。次に `S_box ⊆ ℙ^ℕ` を確認する：`[L-0039]`(1) より `ℙ` は可算 clopen 開基 `{[s] : s ∈ ℕ^{<ℕ}}` を持ち `T₁` かつ孤立点を持たない。`S_box` の標準箱開集合 `(∏_{i ∈ ℕ} [s_i]) ∩ S_box` の補集合は `⋃_{i ∈ ℕ} {x ∈ S_box : x(i) ∉ [s_i]}`（各 `[s_i]` が clopen ゆえ箱位相で開）として開集合ゆえ各標準箱開集合は `S_box` で clopen であり、したがって `S_box` は `T₁` かつ `[L-0001]`(b) より正則（`T₃`）である。各 `n ∈ ℕ` と `s⃗ = (s₀, …, s_{n-1}) ∈ (ℕ^{<ℕ})^n`（`n = 0` なら `⟨⟩`）に対し `𝒜(n, s⃗) := {((∏_{i < n} [s_i]) × (∏_{i ≥ n} [0^{m_i}])) ∩ S_box : (m_i)_{i ≥ n} ∈ ℕ^{ℕ_{≥ n}}}` とおくと、`⋃_{n, s⃗} 𝒜(n, s⃗)` は可算添字の clopen 開基をなす。任意の部分族 `𝒜' ⊆ 𝒜(n, s⃗)`（空なら自明；以下 `𝒜' ≠ ∅`）と `x ∈ cl_{S_box}(⋃ 𝒜')` をとると、ある `N ≥ n` で `∀ i ≥ N, x(i) = 0^ω` かつ `∏_{i < n} [s_i] × ∏_{i ≥ n} ℙ` の閉性より `∀ i < n, x(i) ∈ [s_i]` である。もし全 `A ∈ 𝒜'` で `x ∉ A` とすると `N > n` かつ各 `A ∈ 𝒜'`（指数列 `(m^A_i)_{i ≥ n}`）にある `i_A ∈ {n, …, N-1}` で `x(i_A) ≠ 0^ω` かつ `m^A_{i_A} > k_{i_A} := min{j ∈ ℕ : x(i_A)(j) ≠ 0}` となる。`i < N` に対し `x(i) ≠ 0^ω` なら `U_i := [x(i)|_{k_i + 1}]`、`x(i) = 0^ω` なら `U_i := ℙ` とおき、`i ≥ N` で `U_i := ℙ` とおくと、`(∏_{i ∈ ℕ} U_i) ∩ S_box` は全 `A ∈ 𝒜'` と素な `x` の開近傍となり矛盾する。よって `x ∈ A = cl_{S_box}(A)` なる `A ∈ 𝒜'` が存在し `S_box` は `M₀` 空間である。また任意の `x ∈ S_box` と可算開近傍列 `{W_k}_{k ∈ ℕ}`（`x ∈ (∏_i U_{k, i}) ∩ S_box ⊆ W_k`）に対し各 `y_k ∈ U_{k, k} ∖ {x(k)}` を選べば `V := (∏_i (ℙ ∖ {y_i})) ∩ S_box ∈ τ_{S_box}` に対し `z^{(k)}(k) := y_k, z^{(k)}(i) := x(i)`（`i ≠ k`）が `z^{(k)} ∈ W_k ∖ V` を満たし全点非第一可算である。さらに第 `0` 座標射影 `π₀ : S_box → ℙ` は連続全射であり、`[L-0039]`(3) より任意の可算コンパクト集合列 `{K_r}_{r ∈ ℕ}` in `S_box` で `π₀(K_r) ⊆ K_{b_r}` とすると対角線点 `c(r) := b_r(r) + 1` が `c ∈ ℙ ∖ ⋃_r π₀(K_r)` となるため `S_box` は非 `σ`-コンパクトかつ非 `k_ω` である（同様に `S_box × [0, 1]` も `π₀ ∘ pr₁` により非 `σ`-コンパクトかつ非 `k_ω` である）。よって `{0}` と `[0, 1]` が第 `2` 可算 `T₃` 空間であることから、(i) は (1a)、(ii) は (1b)（`Z × {0} ≅ Z` を含む）、(iii) は (1a) と (2)（`F` の任意の閉部分空間が `Z × K` の部分空間として `M₁` であることによる）、(iv) は (1c) と (2) よりすべて従う。",
    "unverified_premises": [
      "選択公理（`Classical.choice`：手順 2 の表現 `C_{U, N}` 選択、手順 3 の `(B_α, O'_α)` 選択、手順 5 の `{y_k}`, `{s_i}`, `{m_i}` 選択、および依存補題経由）",
      "Zorn の補題（手順 4 の極小閉全射 `F₀` の存在）",
      "標準事実：`{0}` と閉区間 `[0, 1]`（Euclid 位相）が第 `2` 可算 `T₃` 空間であること（手順 5）"
    ]
  },
  {
    "provisional_id": "C-R12-10",
    "statement": "`(B, τ_B)` を `[L-0015]` の蝶ネクタイ空間（台集合 `B = ℝ²`、各 `(u, v)`（`v ≠ 0`）は孤立点、`(x, 0)` の基本近傍は `T(x, r) := {(x, 0)} ∪ {(u, v) ∈ ℝ² : |u - x| < r, |v| < r|u - x|}`（`r > 0`））とする。\n1. （一般因子積 `X × B` の閉縮約商の `M₁ ∧ M₃` 定理）：`(X, τ_X)` を次の 3 条件を満たす任意の `M₁` 空間（`X = ∅` を許す）とする：(i) `X` のすべての点 `x ∈ X` が CP 開近傍基を持つ；(ii) `X` の任意の閉部分集合が `X` で `1`-CP 閉近傍基を持つ；(iii) 積空間 `X × ℝ`（`ℝ` は Euclid 位相）の任意の閉部分集合が `X × ℝ` で `1`-CP 閉近傍基を持つ。このとき：(a) 積空間 `X × B` のすべての点は CP 開近傍基を持ち、`Proj.IsM1(X × B) ∧ Proj.IsM3(X × B)` が成り立つ；(b) `X × B` の任意の閉集合 `M ⊆ X × B` は `X × B` で `1`-CP 閉近傍基を持ち、したがって `M ≠ ∅` ならば閉縮約商 `(X × B) / M` は `Proj.IsM1((X × B) / M) ∧ Proj.IsM3((X × B) / M)` を満たす。\n2. （`M₀` 空間・CW ハリネズミ `W_I` への適用と非 `k_ω`・非 `M₀`・非第一可算閉商の非反例確定）：(a) 任意の `M₀` 空間（clopen `σ`-CP 開基を持つ `T₃` 空間）`(X, τ_X)`（`X = ∅` を許す）は上記 (i)–(iii) を満たし、したがって `(X × B) / M`（`M ≠ ∅` 閉）は常に `Proj.IsM1 ∧ Proj.IsM3` である。さらに任意の `M₀` 空間 `X` に対し、`X × B` の任意の閉部分空間 `(F, τ_F)` も `Proj.IsM1(F) ∧ Proj.IsM3(F)` を満たす；(b) 任意の無限集合 `I` に対する CW ハリネズミ `W_I`（`[L-0019]`）は上記 (i)–(iii) を満たし、したがって任意の非空閉集合 `M ⊆ W_I × B` に対し `(W_I × B) / M` は常に `Proj.IsM1 ∧ Proj.IsM3` である；(c) とくに、`S₂ × B`（`[L-0018]`）、`W_I × B`（`[L-0019]`；`I` は任意の無限集合）、`S_ω × B`（`[L-0077]`(3)）、`S_box × B`（`[C-R12-09]`(3)）、`C_k(X₀, {0, 1}) × B`（`[L-0149]`(1)(c)）、および `C_k(ℙ, {0, 1}) × B`（`[L-0044]`）は、いずれも非 `k_ω`・非 `M₀`・非第一可算な `M₁` 空間であり、その任意の非空閉集合 `M`（非コンパクト・非 `σ`-離散を許す）に対する閉縮約商 `Z / M` はすべて `Proj.IsM1 ∧ Proj.IsM3` を満たす。",
    "hypotheses": [
      "(1) では `(B, τ_B)` は `[L-0015]` の蝶ネクタイ空間であり、`(X, τ_X)` は条件 (i)–(iii) を満たす `M₁` 空間である。",
      "(2)(a) では `(X, τ_X)` は `M₀` 空間、(2)(b) では `I` は無限集合で `W_I` は `[L-0019]` の CW ハリネズミである。"
    ],
    "depends_on": [
      "L-0001",
      "L-0002",
      "L-0006",
      "L-0011",
      "L-0015",
      "L-0018",
      "L-0019",
      "L-0021",
      "L-0026",
      "L-0037",
      "L-0039",
      "L-0044",
      "L-0054",
      "L-0061",
      "L-0065",
      "L-0067",
      "L-0077",
      "L-0105",
      "L-0106",
      "L-0135",
      "L-0140",
      "L-0143",
      "L-0149",
      "L-0150",
      "L-0152",
      "L-0153",
      "C-R12-09"
    ],
    "proof": "1. （(1)(a) の証明）：`X = ∅` なら `X × B = ∅` ゆえ `[L-0011]`・`[L-0006]` より成立する。以下 `X ≠ ∅` とする。`X` と `B`（`[L-0015]`(a),(c)）はともに `M₁` 空間（よって `T₃` 空間）であるから、`T₁` 性の直積保存と `[L-0001]`(b) より `X × B` は `T₃` 空間であり、`[L-0026]`(c) と `ℕ × ℕ ≅ ℕ` 平坦化より `σ`-CP 開基を持つため `Proj.IsM1(X × B)`、さらに `[L-0006]` より `Proj.IsM3(X × B)` である。さらに任意の点 `(z, y) ∈ X × B` に対し、仮定 (i) より `z` は `X` で CP 開近傍基 `𝒰(z)` を持ち、`[L-0015]`(a) と `[L-0054]` より `y` は `B` で CP 開近傍基 `𝒱(y)` を持つため、`[L-0026]`(c) により `𝒰(z) ×_prod 𝒱(y)` は `(z, y)` の `X × B` における CP 開近傍基である。\n2. （(1)(b) の証明）：`M = ∅`（`X = ∅` を含む）なら `W(z) := X × B`、`M = X × B ≠ ∅` なら空写像 `W : ∅ → τ_{X × B}` と `1` 点空間 `(X × B) / (X × B)`（`[L-0011]`, `[L-0006]`）により成立する。以下 `X ≠ ∅` かつ `∅ ≠ M ⊊ X × B` とする。`X` は `M₁` 空間ゆえ `σ`-CP 開基 `ℬ^* = ⋃_{n ∈ ℕ} ℬ^*_n` を持つ。各 `n ∈ ℕ` に対し `ℬ_n := {X} ∪ ⋃_{j=0}^n ℬ^*_j` とおくと、`ℬ = ⋃_{n ∈ ℕ} ℬ_n` は `X ∈ ℬ₀` かつ `ℬ_n ⊆ ℬ_{n+1}` を満たす `X` の `σ`-CP 開基である。各 `N ∈ ℕ` に対し `cl_X(ℬ_N) := {cl_X(E) : E ∈ ℬ_N}` は閉集合の CP 族であるため、`[L-0067]`(2) により各 `z_X ∈ X` で `V_N(z_X) := X ∖ ⋃ {cl_X(E) : E ∈ ℬ_N, z_X ∉ cl_X(E)} ∈ τ_X` は `z_X ∈ V_N(z_X)` を満たし、`z'_X ∈ V_N(z_X) ⇒ {E ∈ ℬ_N : z_X ∉ cl_X(E)} ⊆ {E ∈ ℬ_N : z'_X ∉ cl_X(E)} ⇒ V_N(z'_X) ⊆ V_N(z_X)`（推移的）かつ `z_X ∉ cl_X(E)`（`E ∈ ℬ_N`）`⇒ V_N(z_X) ∩ cl_X(E) = ∅` を満たす。\n3. `B = L_B ⊔ I_B`（`L_B := ℝ × {0}`、`I_B := {(u, v) ∈ ℝ² : v ≠ 0}`）と分割する。各 `(u, v) ∈ I_B` に対し `M_{(u, v)} := {z_X ∈ X : (z_X, (u, v)) ∈ M}` は `X` の閉集合であり、仮定 (ii) と `[L-0105]` により `X ∖ M_{(u, v)}` 上の推移的開近傍割当 `J_{(u, v)} : X ∖ M_{(u, v)} → τ_X`（`M_{(u, v)} = ∅` なら定数 `X`、`M_{(u, v)} = X` なら空写像）であって、任意の `X`-閉集合 `K₀ ⊆ X ∖ M_{(u, v)}` に対し `M_{(u, v)} ∩ cl_X(⋃_{z' ∈ K₀} J_{(u, v)}(z')) = ∅` を満たすものが存在する。`v ≠ 0` に対し `k(v) := ⌈1 / (2√|v|)⌉ + ⌈1 / |v|⌉ ∈ ℕ` とおき、`z = (z_X, (u, v)) ∈ (X × I_B) ∖ M` に対して `W(z) := (V_{k(v)}(z_X) ∩ J_{(u, v)}(z_X)) × {(u, v)} ∈ τ_{X × B}` と定める。同じ `(u, v)`-繊維内の `V_{k(v)}` と `J_{(u, v)}` の推移性より `W` は `(X × I_B) ∖ M` 上で推移的である。\n4. 次に `x ↦ (x, 0)` の連続性より `M_L := {(z_X, x) ∈ X × ℝ : (z_X, (x, 0)) ∈ M}` は `X × ℝ` の閉集合である。仮定 (iii) と `[L-0105]` より、`(X × ℝ) ∖ M_L` 上の推移的開近傍割当 `U : (X × ℝ) ∖ M_L → τ_{X × ℝ}`（`M_L = ∅` なら定数 `X × ℝ`、`M_L = X × ℝ` なら空写像）であって、任意の閉集合 `K_L ⊆ (X × ℝ) ∖ M_L` に対し `M_L ∩ cl_{X × ℝ}(⋃_{(z', x') ∈ K_L} U(z', x')) = ∅` を満たすものが存在する。各 `(z', x') ∈ (X × ℝ) ∖ M_L` に対し、`(z', (x', 0)) ∉ M`（`M` は閉）、`(z', x') ∈ U(z', x') ∈ τ_{X × ℝ}`、および `X` の正則性（`[L-0001]`(b)）から、選択公理（`Classical.choice`）により `n(z', x') ∈ ℕ`、`E_{z', x'} ∈ ℬ_{n(z', x')}`（`z' ∈ E_{z', x'}`）、および `r(z', x') > 0` を次の 3 条件を満たすように選べる：(i) `cl_X(E_{z', x'}) × (x' - r(z', x'), x' + r(z', x')) ⊆ U(z', x')`；(ii) `(cl_X(E_{z', x'}) × T(x', r(z', x'))) ∩ M = ∅`；(iii) `r(z', x') ≤ 1 / (n(z', x') + 1)`。そこで `r' := r(z', x')` と略記して `B_{z', x'} := E_{z', x'} × T(x', r'/2)` および `B'_{z', x'} := B_{z', x'} ∪ ⋃_{w ∈ B_{z', x'} ∩ (X × I_B)} W(w)` とおき、`z = (z_X, (x, 0)) ∈ (X × L_B) ∖ M` に対し `W(z) := ⋃_{(z', x') ∈ U(z_X, x)} B'_{z', x'} ∈ τ_{X × B}` と定める。条件 (ii) と `W(w) ⊆ (X × I_B) ∖ M` より `z ∈ W(z) ⊆ (X × B) ∖ M` である。推移性：`z = (z_X, (x, 0)) ∈ (X × L_B) ∖ M` かつ `z'' ∈ W(z)` ならばある `(z', x') ∈ U(z_X, x)` で `z'' ∈ B'_{z', x'}` となる。もし `z'' = (z''_X, (x'', 0)) ∈ (X × L_B) ∖ M` なら `z'' ∈ B_{z', x'}` ゆえ条件 (i) より `(z''_X, x'') ∈ U(z', x') ⊆ U(z_X, x)`、よって `U(z''_X, x'') ⊆ U(z_X, x)` から `W(z'') ⊆ W(z)` である。もし `z'' ∈ (X × I_B) ∖ M` なら `z'' ∈ B_{z', x'} ∩ (X × I_B)` またはある `w ∈ B_{z', x'} ∩ (X × I_B)` で `z'' ∈ W(w)` となるため、`(X × I_B) ∖ M` 上の推移性より `W(z'') ⊆ B'_{z', x'} ⊆ W(z)` を得る。\n5. 閉集合分離：任意の閉集合 `K ⊆ (X × B) ∖ M`（`K = ∅` なら自明）と任意の `m ∈ M` をとる。場合 A（`m = (z₀, (u₀, v₀)) ∈ M ∩ (X × I_B)`、`v₀ ≠ 0`）：`K_{(u₀, v₀)} := {z_X ∈ X : (z_X, (u₀, v₀)) ∈ K}` は `X ∖ M_{(u₀, v₀)}` の閉集合であるから、`J_{(u₀, v₀)}` の分離性より `z₀` の開近傍 `O₁ ∈ τ_X` で `O₁ ∩ ⋃_{z_X ∈ K_{(u₀, v₀)}} J_{(u₀, v₀)}(z_X) = ∅` となるものが存在する（`K_{(u₀, v₀)} = ∅` なら `O₁ := X`）。次に `S := ⋃ {cl_X(E_{z', x'}) : (z', x') ∈ (X × ℝ) ∖ M_L, (u₀, v₀) ∈ T(x', r(z', x'))} ⊆ X` とおく。条件 (ii) より `(u₀, v₀) ∈ T(x', r(z', x'))` ならば `cl_X(E_{z', x'}) ∩ M_{(u₀, v₀)} = ∅` ゆえ `S ⊆ X ∖ M_{(u₀, v₀)}` である。また `v₀ ≠ 0` と `(u₀, v₀) ∈ T(x', r(z', x'))` より `√|v₀| < r(z', x') ≤ 1 / (n(z', x') + 1)` すなわち `n(z', x') ≤ N₀ := ⌊1 / √|v₀|⌋` となるため、`S` は単一の閉 CP 族 `cl_X(ℬ_{N₀})` の部分族の和であり、`[L-0067]`(2) により `S` は `X` の閉集合である。よって `J_{(u₀, v₀)}` の分離性から `z₀` の開近傍 `O₂ ∈ τ_X` で `O₂ ∩ ⋃_{t_X ∈ S} J_{(u₀, v₀)}(t_X) = ∅` となるものが存在する（`S = ∅` なら `O₂ := X`）。すると開近傍 `(O₁ ∩ O₂) × {(u₀, v₀)}` は、`z ∈ K ∩ (X × I_B)` の `W(z)` とは `O₁` により、`z ∈ K ∩ (X × L_B)` の `W(z)`（`w = (t_X, (u₀, v₀)) ∈ B_{z', x'} ∩ (X × I_B)` のとき `t_X ∈ E_{z', x'} ⊆ S` かつ `W(w) ⊆ J_{(u₀, v₀)}(t_X) × {(u₀, v₀)}`）とは `O₂` により、それぞれ交わらない。場合 B（`m = (z₀, (x₀, 0)) ∈ M ∩ (X × L_B)`）：`m ∉ K`（`K` 閉）と `X` の正則性より、`n₀ ∈ ℕ`、`E₀ ∈ ℬ_{n₀}`（`z₀ ∈ E₀`）、および `r₀ > 0` で `(cl_X(E₀) × T(x₀, r₀)) ∩ K = ∅` となるものをとる。また `K_L := {(z_X, x) ∈ X × ℝ : (z_X, (x, 0)) ∈ K}` は `(X × ℝ) ∖ M_L` で閉であり `(z₀, x₀) ∈ M_L` ゆえ、`K_L ≠ ∅` なら `U` の分離性と `X` の正則性より `n₁ ∈ ℕ`、`E₁ ∈ ℬ_{n₁}`（`z₀ ∈ E₁`）、および `δ₁ > 0` で `(cl_X(E₁) × (x₀ - δ₁, x₀ + δ₁)) ∩ ⋃_{(z_X, x) ∈ K_L} U(z_X, x) = ∅` となるものがとれる（`K_L = ∅` のときは `n₁ := n₀, E₁ := E₀, δ₁ := r₀` とおく）。`N₁ := max(n₀, n₁)`、`E_* := E₀ ∩ E₁ ∋ z₀`、`r_* := min(r₀, δ₁, 1 / √(N₁ + 1)) > 0` とおき、`E_* × T(x₀, r_*)` が `⋃_{z ∈ K} W(z)` と交わらないことを示す。`z = (z_X, (u, v)) ∈ K ∩ (X × I_B)` に対し、もし `p = (p_X, (u, v)) ∈ W(z) ∩ (E_* × T(x₀, r_*))` が存在すれば、`(u, v) ∈ T(x₀, r_*) ⊆ T(x₀, r₀)` より `z_X ∉ cl_X(E₀)` かつ `0 < |v| < r_*² ≤ 1 / (N₁ + 1) ≤ 1 / (n₀ + 1)` すなわち `k(v) ≥ ⌈1 / |v|⌉ > n₀` となり、`E₀ ∈ ℬ_{n₀} ⊆ ℬ_{k(v)}` から `V_{k(v)}(z_X) ∩ cl_X(E₀) = ∅`、よって `p_X ∉ E_*` となり矛盾する。`z = (z_X, (x, 0)) ∈ K ∩ (X × L_B)`（よって `K_L ≠ ∅`）に対し、もし `p = (p_X, (u, v)) ∈ B'_{z', x'} ∩ (E_* × T(x₀, r_*))`（`(z', x') ∈ U(z_X, x)`、`r' := r(z', x')`）が存在すれば、`U` の推移性と条件 (i) より `(cl_X(E_{z', x'}) × (x' - r', x' + r')) ∩ (cl_X(E₁) × (x₀ - δ₁, x₀ + δ₁)) = ∅` である。さらに直接 `p ∈ B_{z', x'}` なら `p_X ∈ E_{z', x'} ∩ E₁` より `cl_X(E_{z', x'}) ∩ cl_X(E₁) ≠ ∅`、また `w = (t_X, (u, v)) ∈ B_{z', x'} ∩ (X × I_B)` を経て `p ∈ W(w)` なら `(u, v) ∈ T(x₀, r_*)`（`v ≠ 0`）より `0 < |v| < 1 / (n₁ + 1)` すなわち `k(v) > n₁` で `E₁ ∈ ℬ_{k(v)}` となるため `p_X ∈ V_{k(v)}(t_X) ∩ E₁` は `t_X ∈ cl_X(E₁)` を強制し、やはり `cl_X(E_{z', x'}) ∩ cl_X(E₁) ≠ ∅` を得る。したがって `(x' - r', x' + r') ∩ (x₀ - δ₁, x₀ + δ₁) = ∅` すなわち `|x' - x₀| ≥ r' + δ₁` でなければならないが、`(u, v) ∈ T(x', r'/2) ∩ T(x₀, r_*)` より `|x' - x₀| ≤ |x' - u| + |u - x₀| < r'/2 + r_* ≤ r'/2 + δ₁ < r' + δ₁` となり矛盾する。以上により `[L-0105]` から `M` は `X × B` で `1`-CP 閉近傍基を持ち、(1)(a) と `[L-0140]`(1)–(2)（または `[L-0106]`(2) と `[L-0140]`(2)）により `(X × B) / M` は `M₁ ∧ M₃` である。\n6. （(2)(a) の証明）：`X` を `M₀` 空間とする。`X = ∅` なら (i)–(iii) および閉部分空間 `F = ∅` は自明。`X ≠ ∅` のとき、`[C-R12-09]`(1a),(1b) を `K = {0}`（`X × {0} ≅ X`）および `K = ℝ`（ともに第 `2` 可算 `T₃` 空間）に適用すると、`X` と `X × ℝ` はいずれも `M₁ ∧ M₃` 空間であり、かつ `X` の任意の閉集合（とくに任意の単元集合 `{x}`；よって `1`-CP 開外開基がそのまま点 `x` の CP 開近傍基を与える）および `X × ℝ` の任意の閉集合はいずれも `1`-CP 開外開基を持つ。したがって `[L-0106]`(2) により `X` および `X × ℝ` の任意の閉集合は `σ`-CP 閉近傍基を持ち、さらに `X, X × ℝ` が `M₃` 空間であることから `[L-0152]`(1) により `1`-CP 閉近傍基を持つため、`[L-0105]` と合わせて (i), (ii), (iii) をすべて満たす。よって (1)(b) より `(X × B) / M` は `M₁ ∧ M₃` である。さらに `F ⊆ X × B` を任意の閉部分空間とする（`F = ∅` なら `[L-0011]`・`[L-0006]` より成立）。`F ≠ ∅` として、`(1)(a)` と `[L-0006]` と `[L-0002]`（あるいは部分空間の閉性）より `F` は `M₃` 空間（`[L-0002]` より `T₃` 空間）である（より直接に `X × B` が `M₁` ゆえ `T₃` かつ部分空間 `F` も `T₃` である）。`E_F := F ∩ (X × L_B)` は `F` の閉集合であり、`I_B^{(0)} := {(u, v) ∈ I_B : |v| ≥ 1}`、`I_B^{(m)} := {(u, v) ∈ I_B : 1/(m+1) ≤ |v| < 1/m}`（`m ≥ 1`）とおくと、各 `m ∈ ℕ` で `{{(u, v)} : (u, v) ∈ I_B^{(m)}}` は `B` で離散閉族（`(x, 0) ∈ L_B` では `T(x, 1/(m+1))` が交わらず、`I_B` の各点は孤立）ゆえ `{F ∩ (X × {(u, v)}) : (u, v) ∈ I_B^{(m)}}` は `F` で離散な clopen 族である。`[L-0067]`(1) による `X` の単調 clopen `σ`-CP 開基 `ℬ_X = ⋃_{k ∈ ℕ} ℬ_{X, k}` を用い、`𝒟^*_m := {(E × {(u, v)}) ∩ F : E ∈ ℬ_{X, m}, (u, v) ∈ I_B^{(m)}}` とおくと、各スライス `F ∩ (X × {(u, v)})` 上の CP 性と `[L-0026]`(a)（離散族への局所有限貼合せ）より `𝒟^*_m` は `F` の clopen 集合からなる CP 族である。また `F ∖ E_F` は `{(E × {(u, v)}) ∩ F : E ∈ ℬ_{X, k}, (u, v) ∈ I_B^{(m)}}`（`(k, m) ∈ ℕ × ℕ ≅ ℕ`）を clopen `σ`-CP 開基とする `M₀`（よって `M₁`）空間ゆえ、`E_F = ∅` なら直ちに `Proj.IsM1(F) ∧ Proj.IsM3(F)` であり、`E_F ≠ ∅` なら `[L-0143]`(3) により `F ∖ E_F` の全点で `F` の開近傍基を与える `σ`-CP 開族 `𝒪_ext ⊆ τ_F` を得る。`E_F` は `X × ℝ` の閉部分空間と同相ゆえ `[C-R12-09]`(1a) より `M₁` 空間であり、`σ`-CP 開基 `ℬ_{E_F} = ⋃_{n ∈ ℕ} ℬ_{E_F, n}` を持つ。`[L-0037]` により閉集合 `E_F ⊆ F` への開延長 `κ : τ_{E_F} → τ_F` をとり、各 `D ∈ ℬ_{E_F, n} ∖ {∅}` と `D ⊆ W ∈ τ_F` に対し `U_m(D, W) := ⋃ {E₀ ∈ 𝒟^*_m : E₀ ⊆ κ(D) ∩ W}`、`Q(D, W) := D ∪ ⋃_{m ∈ ℕ} U_m(D, W)` とおく。任意の `p = (z₀, (x₀, 0)) ∈ D ⊆ κ(D) ∩ W` に対し `j ∈ ℕ`、`E_X ∈ ℬ_{X, j}`（`z₀ ∈ E_X`）、`0 < r ≤ 1 / √(j + 1)` で `(E_X × T(x₀, r)) ∩ F ⊆ κ(D) ∩ W` となるものをとれば、`(E_X × T(x₀, r)) ∩ (F ∖ E_F)` の各元 `(z₁, (u, v))` は `0 < |v| < 1 / (j + 1)` より `(u, v) ∈ I_B^{(m)}`（`m ≥ j + 1 > j`）を満たし `E_X ∈ ℬ_{X, j} ⊆ ℬ_{X, m}` ゆえ `U_m(D, W)` に属し、また `(E_X × T(x₀, r)) ∩ E_F ⊆ κ(D) ∩ E_F = D` ゆえ `Q(D, W) ∈ τ_F` である（かつ `p ∈ O ∈ τ_F` に対し `p ∈ D ⊆ O ∩ E_F` と `W := O` をとれば `p ∈ Q(D, O) ⊆ O`）。さらに各 `𝒪_n := {Q(D, W) : D ∈ ℬ_{E_F, n} ∖ {∅}, W ∈ τ_F, D ⊆ W}` の CP 性は、`𝒜' = {Q(D_α, W_α) : α ∈ J} ⊆ 𝒪_n`（`Classical.choice`）と `p ∈ cl_F(⋃_{α ∈ J} Q(D_α, W_α))` に対し、(a) `p = (z₁, (u₁, v₁)) ∈ F ∖ E_F` なら `(u₁, v₁) ∈ I_B^{(m₀)}` より開集合 `F ∩ (X × {(u₁, v₁)})` 上で `p ∈ cl_F(⋃_α U_{m₀}(D_α, W_α))` となり clopen CP 族 `𝒟^*_{m₀}` の和が閉ゆえある `α₀ ∈ J` で `p ∈ U_{m₀}(D_{α₀}, W_{α₀}) ⊆ Q(D_{α₀}, W_{α₀})`、(b) `p ∈ E_F` なら `[L-0067]`(2) と `[L-0037]`(2) により `∀ α ∈ J, p ∉ cl_{E_F}(D_α)` と仮定すると `κ(V_n(p))` が `⋃_α Q(D_α, W_α) ⊆ ⋃_α κ(D_α)` と交わらず矛盾するためある `α₀ ∈ J` で `p ∈ cl_{E_F}(D_{α₀}) ⊆ cl_F(Q(D_{α₀}, W_{α₀}))` となることから従う。よって `𝒪_ext ∪ ⋃_{n ∈ ℕ} 𝒪_n` は `F` の `σ`-CP 開基を与え、`[L-0006]` と併せて `Proj.IsM1(F) ∧ Proj.IsM3(F)` である。\n7. （(2)(b) の証明）：任意の無限集合 `I` に対し、`W_I` は `[L-0019]`(2),(3) より `M₁ ∧ M₃` 空間である。(i) 点 `0 ∈ W_I` では `𝒰(0) := {{0} ∪ ⋃_{α ∈ I} ({α} × (0, 1/(k_α + 1))) : (k_α)_{α ∈ I} ∈ ℕ^I}` が `0` の基本開近傍系であり、任意の非空部分族 `𝒰' ⊆ 𝒰(0)` に対し各 `α ∈ I` で `{1/(k_α + 1) : k ∈ 𝒰'} ⊆ {1/(n+1) : n ∈ ℕ}` が最大値 `r^*_α` を達成するため `cl_{W_I}(⋃ 𝒰') = {0} ∪ ⋃_{α ∈ I} ({α} × (0, r^*_α]) = ⋃ cl_{W_I}(𝒰')` となって `𝒰(0)` は CP 開近傍基をなし、`W_I ∖ {0}` は `W_I` の開かつ第一可算な部分空間（各 `(α, t) ∈ W_I ∖ {0}` の開近傍 `{α} × (t/2, 1]` は `W_I` における閉包 `{α} × [t/2, 1]` が `W_I ∖ {0}` 内に含まれる）であるため、`W_I ∖ {0}` に `[L-0054]` を適用して得られる各点 `(α, t)` の CP 開近傍基の元を `{α} × (t/2, 1]` 内に制限すれば `W_I ∖ {0}` 内の閉包と `W_I` 内の閉包が一致し、したがって `W_I` の全点が `W_I` において CP 開近傍基を持つ。(ii) `[L-0153]`(3) と `[L-0140]`(2)・`[L-0152]`(1)・`[L-0105]` より `W_I` の任意の閉集合は `1`-CP 閉近傍基を持つ（`M = ∅` は `W ≡ W_I`）。(iii) `[L-0019]` から `W_I ≅ (I × [0, 1]) ∪_f {0}`（`I × [0, 1]` の距離 `d((α, t), (α, t')) = |t - t'|, d((α, t), (β, t')) = 2`（`α ≠ β`）、閉集合 `A = I × {0}` を `1` 点 `{0}` に接着；商写像 `q : (I × [0, 1]) ⊔ {0} → W_I`）であり、`ℝ` が局所コンパクト `T₂` 空間であるため `q × id_ℝ` は商写像である：実際、`U ⊆ W_I × ℝ` に対し `(q × id_ℝ)^{-1}(U)` が開ならば、任意の `(p₀, s₀) ∈ U` につき固定点 `x₀ ∈ q^{-1}({p₀})` における切片 `{k ∈ ℝ : (p₀, k) ∈ U}` が開ゆえある `ε > 0` で `C := [s₀ - ε, s₀ + ε]` に対し `{p₀} × C ⊆ U` となり、`q^{-1}({p₀}) × C ⊆ (q × id_ℝ)^{-1}(U)` にコンパクト集合 `C` の Tube Lemma を適用することで `V_C := {s ∈ (I × [0, 1]) ⊔ {0} : {s} × C ⊆ (q × id_ℝ)^{-1}(U)}` が `q`-飽和な開集合として得られ、`q(V_C) × (s₀ - ε, s₀ + ε) ⊆ U` が `(p₀, s₀)` の開近傍となる。さらに分配同相 `((I × [0, 1]) ⊔ {0}) × ℝ ≅ ((I × [0, 1]) × ℝ) ⊔ ({0} × ℝ)` の下で誘導同値関係が一致するため `W_I × ℝ ≅ ((I × [0, 1]) × ℝ) ∪_{f × id_ℝ} ({0} × ℝ)` が成り立つ。よって `W_I × ℝ` は距離空間（積距離）の `1` 段接着空間ゆえ `[L-0135]`(2) より `M₁ ∧ M₃` 空間であり、任意の非空閉集合 `M_L ⊆ W_I × ℝ` に対し `[L-0150]`(2)(b)(ii) と `[L-0150]`(1) と `[L-0135]`(2)（`k ≥ 1` 以降 `∅` パディング）から `(W_I × ℝ) / M_L` は `M₁` 空間、したがって `[L-0140]`(2)(c)⇒(a)・`[L-0106]`(2)・`[L-0152]`(1)・`[L-0105]` により `M_L` は `W_I × ℝ` で `1`-CP 閉近傍基を持つ（`M_L = ∅` も自明）。ゆえに `W_I` は (1) の仮定 (i)–(iii) をすべて満たし、(1)(b) から `(W_I × B) / M` は常に `M₁ ∧ M₃` である。\n8. （(2)(c) の証明）：`[L-0018]` と `[L-0077]`(3) より `S₂` および `S_ω` は可算 `M₃` 空間ゆえ `[L-0002]` と `[L-0021]` により `M₀` 空間であり、`[C-R12-09]`(3)、`[L-0149]`(1)(c)、`[L-0044]` より `S_box`、`C_k(X₀, {0, 1})`、`C_k(ℙ, {0, 1})` もすべて `M₀` 空間である。よって (2)(a),(b) よりこれら 6 種の空間と `B` の積 `Z = X × B` の任意非空閉縮約商 `Z / M` は常に `Proj.IsM1 ∧ Proj.IsM3` である。さらに各 `Z = X × B` について：(1) 任意の固定点 `x₀ ∈ X` に対し `{x₀} × (ℝ × {1})` は `Z` の非可算閉離散部分空間（`T(x, 1) ∩ (ℝ × {1}) = ∅` かつ `I_B` は孤立点）であり、コンパクト集合と有限点しか交わらないため `Z` は非 `σ`-コンパクトかつ非 `k_ω` である；(2) `{x₀} × (ℝ × {0}) ≅ ℝ` は連結な非空閉部分空間（非 `0` 次元）ゆえ `[L-0061]` より `Z` は `M₀` 空間ではない；(3) `S₂`（`[L-0018]`(1)）、`W_I`（`[L-0019]`(1)）、`S_ω`（`[L-0077]`(3)）、`S_box`（`[C-R12-09]`(3)）、`C_k(ℙ, {0, 1})`（`[L-0065]`(4)）はいずれも非第一可算点を持ち、また `C_k(X₀, {0, 1})` も定値 `0` 写像 `0` で非第一可算である（もし可算基本近傍系 `{W_n}_{n ∈ ℕ}` があれば各 `n` で `N(0; K_n) ⊆ W_n` なるコンパクト `K_n ⊆ X₀` がとれ、`[L-0149]`(1)(a) の `X₀ ⊆ ℙ` と `[L-0039]`(3) より `K_n ⊆ ∏_i {0, …, b_n(i)}` なる `b_n ∈ ℕ^ℕ` をとれば `u_{n, b_n(n)+1} ∉ K_n` かつ `u_{n, b_n(n)+1} → u_∞` より `K := {u_∞} ∪ {u_{n, b_n(n)+1} : n ∈ ℕ}` はコンパクトで、`1_{{u_{n, b_n(n)+1}}} ∈ N(0; K_n) ∖ N(0; K)` となり矛盾）。第一射影 `π₁ : X × B → X` が開連続全射ゆえ、すべての `Z = X × B` は非第一可算点を持つ。",
    "unverified_premises": [
      "`[C-R12-09]`（同一ラウンド R12 補題候補：`M₀ ×` 第 `2` 可算 `T₃` 空間の性質および `S_box` の `M₀`・非第一可算・非 `k_ω` 性）",
      "選択公理（`Classical.choice` / 可算選択公理）",
      "Heine–Borel の定理（閉区間 `[s₀ - ε, s₀ + ε]` のコンパクト性）と標準的 Tube Lemma",
      "標準事実：`{0}` および `ℝ`（Euclid 位相）が第 `2` 可算 `T₃` 空間であること"
    ]
  }
]
```
