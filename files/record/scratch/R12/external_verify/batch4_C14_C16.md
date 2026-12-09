# 独立補題検証ワークパッケージ: batch4_C14_C16 (C-R12-14, C-R12-15, C-R12-16)

このファイルは Strategy C 探索ラウンド R12 の補題候補 `C-R12-14, C-R12-15, C-R12-16` を `mode: lemma` で独立検証するための自己完結資料パッケージです。
各補題候補を 1 件ずつ、草稿の文脈から切り離して厳密に検査し、最後に `3` 件分の JSON オブジェクトを `C-R12-14`, `C-R12-15`, `C-R12-16` のキーに格納した 1 つの JSON として出力してください。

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
各補題候補につき、次のスキーマに厳密に従う JSON オブジェクトを作成し、全体の出力は `C-R12-14`, `C-R12-15`, `C-R12-16` の順で `{ "C-R12-14": <verdict_json>, "C-R12-15": <verdict_json>, "C-R12-16": <verdict_json> }` 形式の 1 つの JSON オブジェクトのみを返してください。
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
    "id": "L-0007",
    "statement": "$(X, \\tau)$ を $M_3$ 空間とする。このとき、各閉集合 $F \\subseteq X$ と $n \\in \\mathbb{N}$ に開集合 $G(F, n) \\in \\tau$ を対応させる写像 $G$ が存在して、次をすべて満たす：(1) 各 $G(F, n)$ は開集合であり、$F \\subseteq G(F, n+1) \\subseteq G(F, n)$；(2) 閉集合 $F_1 \\subseteq F_2$ に対し、任意の $n \\in \\mathbb{N}$ で $G(F_1, n) \\subseteq G(F_2, n)$；(3) 任意の閉集合 $F$ に対し $F = \\bigcap_{n \\in \\mathbb{N}} G(F, n) = \\bigcap_{n \\in \\mathbb{N}} \\overline{G(F, n)}$；(4) 任意の閉集合 $F \\subseteq X$ と任意の $x \\in X \\setminus F$ に対し、ある $n \\in \\mathbb{N}$ が存在して $x \\notin \\overline{\\bigcup_{y \\in F} G(\\{y\\}, n)}$ が成り立つ（ここで $T_1$ 性より $\\{y\\}$ は閉集合である）。",
    "hypotheses": [
      "$(X, \\tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。"
    ],
    "depends_on": [],
    "status": "非形式検証済み",
    "formal_status": "形式検証済み"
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
    "id": "L-0022",
    "statement": "任意の $M_3$ 空間 $(X, \\tau)$ について次が成り立つ：(1) $X$ が閉離散部分集合の可算和（$X = \\bigcup_{k \\in \\mathbb{N}} F_k$、各 $F_k$ は閉集合かつ離散部分空間；同値に各 $\\{\\{y\\} : y \\in F_k\\}$ が離散閉集合族）であることと、離散部分空間の可算和（$X = \\bigcup_{k \\in \\mathbb{N}} D_k$、各 $D_k$ は離散部分空間、すなわち $\\sigma$-離散）であることは同値である；(2) 孤立点全体の集合 $I := \\{x \\in X : \\{x\\} \\in \\tau\\}$ は $\\sigma$-閉離散集合である；(3) すべての点 $x \\in X$ が閉包保存な開近傍基 $\\mathcal{U}_x \\subseteq \\tau$ を持ち（特に $(X, \\tau)$ が第一可算であり）、かつ $X$（あるいは非孤立点集合 $X \\setminus I$）が $\\sigma$-離散であるならば、$(X, \\tau)$ は $M_1$ 空間である。",
    "hypotheses": [
      "$(X, \\tau)$ は $M_3$ 空間（SPEC.md §2.6 / Proj.IsM3）である。"
    ],
    "depends_on": [
      "L-0002",
      "L-0003",
      "L-0013"
    ],
    "status": "非形式検証済み",
    "formal_status": "未着手"
  },
  {
    "id": "L-0023",
    "statement": "$M_3$ 空間 $(X, \\tau)$ の任意の開被覆 $\\mathcal{W} \\subseteq \\tau$（$\\bigcup \\mathcal{W} = X$）に対し、閉集合族の列 $\\{\\mathcal{F}_n\\}_{n \\in \\mathbb{N}}$ が存在して、次をすべて満たす：(1) 各 $n \\in \\mathbb{N}$ について $\\mathcal{F}_n$ は離散な閉集合族（各元が閉集合であり、任意の $z \\in X$ に対し、高々1個の $F \\in \\mathcal{F}_n$ としか交わらない開近傍 $O_z \\in \\tau$ が存在する）、(2) $\\bigcup_{n \\in \\mathbb{N}} \\bigcup \\mathcal{F}_n = X$、(3) すべての $n \\in \\mathbb{N}$ とすべての $F \\in \\mathcal{F}_n$ に対し、ある $W \\in \\mathcal{W}$ が存在して $F \\subseteq W$ が成り立つ。",
    "hypotheses": [
      "$(X, \\tau)$ は $M_3$ 空間（SPEC.md §2.6 / Proj.IsM3）であり、$\\mathcal{W} \\subseteq \\tau$ は $\\bigcup \\mathcal{W} = X$ を満たす開被覆である。"
    ],
    "depends_on": [
      "L-0003"
    ],
    "status": "非形式検証済み",
    "formal_status": "形式検証済み"
  },
  {
    "id": "L-0024",
    "statement": "任意の $M_3$ 空間 $(X, \\tau)$ は集団正規（collectionwise normal）である。すなわち、添字付けられた任意の離散閉集合族 $\\{F_\\alpha : \\alpha \\in A\\}$（各 $F_\\alpha$ は閉集合であり、任意の $z \\in X$ に対し $\\{\\alpha \\in A : O_z \\cap F_\\alpha \\neq \\emptyset\\}$ の濃度が $\\le 1$ となる開近傍 $O_z \\in \\tau$ が存在する）と、各 $\\alpha \\in A$ で $F_\\alpha \\subseteq W_\\alpha$ を満たす開集合族 $\\{W_\\alpha : \\alpha \\in A\\}$ が与えられたとき、添字付けられた離散開集合族 $\\{U_\\alpha : \\alpha \\in A\\}$（各 $U_\\alpha \\in \\tau$ であり、任意の $z \\in X$ に対し $\\{\\alpha \\in A : O'_z \\cap U_\\alpha \\neq \\emptyset\\}$ の濃度が $\\le 1$ となる開近傍 $O'_z \\in \\tau$ が存在する）であって、すべての $\\alpha \\in A$ で $F_\\alpha \\subseteq U_\\alpha \\subseteq W_\\alpha$ を満たすものが存在する。",
    "hypotheses": [
      "$(X, \\tau)$ は $M_3$ 空間（SPEC.md §2.6 / Proj.IsM3）である。",
      "$\\{F_\\alpha : \\alpha \\in A\\}$ は離散閉集合族であり、各 $\\alpha \\in A$ で $F_\\alpha \\subseteq W_\\alpha \\in \\tau$ である。"
    ],
    "depends_on": [
      "L-0013"
    ],
    "status": "非形式検証済み",
    "formal_status": "未着手"
  },
  {
    "id": "L-0025",
    "statement": "任意の $M_3$ 空間 $(X, \\tau)$ について次が成り立つ：(a)（パラコンパクト性）任意の開被覆 $\\mathcal{W} \\subseteq \\tau$（$\\bigcup \\mathcal{W} = X$）は、局所有限な開精密化 $\\mathcal{O} \\subseteq \\tau$（$\\bigcup \\mathcal{O} = X$、各 $O \\in \\mathcal{O}$ に対しある $W \\in \\mathcal{W}$ で $O \\subseteq W$、かつ任意の $z \\in X$ に対し有限個の $O \\in \\mathcal{O}$ としか交わらない開近傍 $Q_z \\in \\tau$ が存在）を持つ；(b)（局所有限開拡大）添字付けられた局所有限な部分集合族 $\\{D_\\alpha : \\alpha \\in A\\}$（任意の $z \\in X$ に対し $\\{\\alpha \\in A : P_z \\cap D_\\alpha \\neq \\emptyset\\}$ が有限となる開近傍 $P_z \\in \\tau$ が存在）に対し、局所有限な開集合族 $\\{W_\\alpha : \\alpha \\in A\\}$ であってすべての $\\alpha \\in A$ で $D_\\alpha \\subseteq W_\\alpha$ を満たすものが存在する。",
    "hypotheses": [
      "$(X, \\tau)$ は $M_3$ 空間（SPEC.md §2.6 / Proj.IsM3）である。"
    ],
    "depends_on": [
      "L-0003",
      "L-0013"
    ],
    "status": "非形式検証済み",
    "formal_status": "未着手"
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
    "id": "L-0032",
    "statement": "位相空間 $(X, \\tau)$ の部分集合 $S \\subseteq X$ に対し、$S$ の閉包保存な外開基（outer base）とは、閉包保存な開集合族 $\\mathcal{O}_S \\subseteq \\tau$ であって、(i) $\\forall O \\in \\mathcal{O}_S,\\ S \\subseteq O$、(ii) $\\forall W \\in \\tau,\\ S \\subseteq W \\implies \\exists O \\in \\mathcal{O}_S,\\ S \\subseteq O \\subseteq W$ を満たすものをいう。$(X, \\tau)$ が $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）であるとき、次が成り立つ：(a) 閉集合 $F \\subseteq X$ が可算和 $F = \\bigcup_{n \\in \\mathbb{N}} F_n$ と表され、各 $F_n \\subseteq X$ が閉包保存な外開基 $\\mathcal{O}_{F_n}$ を持つならば、$F$ も閉包保存な外開基 $\\mathcal{O}_F$ を持つ；(b) 添字付けられた局所有限閉集合族 $\\{D_\\alpha : \\alpha \\in A\\}$（各 $D_\\alpha$ は閉集合であり、任意の $z \\in X$ に対し $\\{\\alpha \\in A : P_z \\cap D_\\alpha \\neq \\emptyset\\}$ が有限となる開近傍 $P_z \\in \\tau$ が存在する）の各 $D_\\alpha$ が閉包保存な外開基 $\\mathcal{O}_{D_\\alpha}$ を持つならば、$D := \\bigcup_{\\alpha \\in A} D_\\alpha$ は閉集合であり、かつ閉包保存な外開基 $\\mathcal{O}_D$ を持つ；(c) すべての点 $x \\in X$ が閉包保存な開近傍基 $\\mathcal{U}_x \\subseteq \\tau$（すなわち $\\{x\\}$ の閉包保存な外開基）を持つならば、$X$ 内の閉かつ離散な部分空間の可算和 $F = \\bigcup_{n \\in \\mathbb{N}} D_n$ として表される任意の閉集合 $F \\subseteq X$（とくに任意の可算閉集合）は閉包保存な外開基を持つ。",
    "hypotheses": [
      "$(X, \\tau)$ は `Proj.IsM3`（`SPEC.md` §2.6）を満たす位相空間である。"
    ],
    "depends_on": [
      "L-0007",
      "L-0025",
      "L-0026"
    ],
    "status": "非形式検証済み",
    "formal_status": "未着手"
  },
  {
    "id": "L-0033",
    "statement": "位相空間 $(X, \\tau)$ の部分集合 $S \\subseteq X$ の閉包保存（CP）外開基とは、CP 開族 $\\mathcal{O}_S \\subseteq \\tau$ であって $\\forall O \\in \\mathcal{O}_S,\\ S \\subseteq O$ かつ $\\forall W \\in \\tau,\\ (S \\subseteq W \\implies \\exists O \\in \\mathcal{O}_S,\\ S \\subseteq O \\subseteq W)$ を満たすものをいい、$\\sigma$-CP 外開基とは CP 開族列 $\\{\\mathcal{O}_{S, m}\\}_{m \\in \\mathbb{N}}$ の和 $\\mathcal{O}_S = \\bigcup_{m \\in \\mathbb{N}} \\mathcal{O}_{S, m}$ が同様の 2 条件を満たすものをいう。このとき次が成り立つ：(1) $T_3$ 空間（$T_1$ かつ正則）$(X, \\tau)$ が可算な閉ネットワーク $\\mathcal{F} = \\{F_n : n \\in \\mathbb{N}\\}$（各 $F_n \\subseteq X$ は閉集合であり、任意の $x \\in X$ と $U \\in \\tau$（$x \\in U$）に対しある $n \\in \\mathbb{N}$ で $x \\in F_n \\subseteq U$）を持ち、かつすべての $n \\in \\mathbb{N}$ で $F_n$ が CP 外開基 $\\mathcal{O}_{F_n}$ を持つならば、$(X, \\tau)$ は $M_1$ 空間（`Proj.IsM1`）である；(2) $M_3$ 空間（`Proj.IsM3`）$(X, \\tau)$ が $\\sigma$-局所有限（とくに $\\sigma$-離散）な閉ネットワーク $\\mathcal{N} = \\bigcup_{n \\in \\mathbb{N}} \\mathcal{N}_n$（各 $\\mathcal{N}_n$ は局所有限な閉集合族）を持ち、かつすべての $D \\in \\mathcal{N}$ が $\\sigma$-CP 外開基 $\\mathcal{O}_D = \\bigcup_{m \\in \\mathbb{N}} \\mathcal{O}_{D, m}$ を持つならば、$(X, \\tau)$ は $M_1$ 空間（`Proj.IsM1`）である。",
    "hypotheses": [
      "(1) $(X, \\tau)$ は $T_3$ 空間であり、可算閉ネットワークの各元が CP 外開基を持つ。",
      "(2) $(X, \\tau)$ は `Proj.IsM3` を満たす空間であり、$\\sigma$-局所有限閉ネットワークの各元が $\\sigma$-CP 外開基を持つ。"
    ],
    "depends_on": [
      "L-0002",
      "L-0025",
      "L-0026"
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
    "id": "L-0053",
    "statement": "$(X, \\tau)$ を位相空間とし、部分集合 $S \\subseteq X$ の閉包保存（CP）外開基とは CP 開族 $\\mathcal{O}_S \\subseteq \\tau$ で $\\forall O \\in \\mathcal{O}_S,\\ S \\subseteq O$ かつ $\\forall W \\in \\tau,\\ (S \\subseteq W \\implies \\exists O \\in \\mathcal{O}_S,\\ S \\subseteq O \\subseteq W)$ を満たすもの、$\\sigma$-CP 外開基とは同様の 2 条件を満たす $\\sigma$-CP 開族 $\\mathcal{O}_S = \\bigcup_{n \\in \\mathbb{N}} \\mathcal{O}_{S, n}$ をいう。このとき次が成り立つ：(a) $\\mathcal{W} \\subseteq \\mathcal{P}(X)$ が閉集合からなる CP 族であり、すべての $W \\in \\mathcal{W}$ が正則閉集合（$\\overline{\\operatorname{int}(W)} = W$）ならば、開集合族 $\\{\\operatorname{int}(W) : W \\in \\mathcal{W}\\}$ は CP 開族である；(b) $H \\subseteq X$ を閉集合とし、$M := \\operatorname{Bd}(H) = H \\setminus \\operatorname{int}(H)$ とおく。このとき $M$ は疎閉集合（閉集合かつ $\\operatorname{int}(M) = \\emptyset$）であり、もし $M$ が CP 外開基（または $\\sigma$-CP 外開基）を持つならば、$H$ も CP 外開基（または $\\sigma$-CP 外開基）を持つ。",
    "hypotheses": [
      "$(X, \\tau)$ は任意の位相空間である。"
    ],
    "depends_on": [],
    "status": "非形式検証済み",
    "formal_status": "未着手"
  },
  {
    "id": "L-0073",
    "statement": "$(X, \\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）、$\\mathcal{B} \\subseteq \\mathcal{P}(X)$ を閉集合の閉包保存（CP）族とする（$\\mathbb{N} := \\{0, 1, 2, \\dots\\}$）。このとき、各 $D_n \\subseteq X$（$n \\in \\mathbb{N}$）が $X$ で閉集合かつ離散部分空間であるような集合列 $\\{D_n\\}_{n \\in \\mathbb{N}}$ が存在し、$D := \\bigcup_{n \\in \\mathbb{N}} D_n$ は $X$ で稠密（$\\overline{D} = X$）であり、かつすべての $B \\in \\mathcal{B}$ に対して $\\overline{B \\cap D} = B$ が成り立つ。",
    "hypotheses": [
      "$(X, \\tau)$ は $M_3$ 空間（`Proj.IsM3`）であり、$\\mathcal{B} \\subseteq \\mathcal{P}(X)$ は閉集合からなる閉包保存族である。"
    ],
    "depends_on": [
      "L-0002",
      "L-0035",
      "L-0050"
    ],
    "status": "非形式検証済み",
    "formal_status": "未着手"
  },
  {
    "id": "L-0107",
    "statement": "$(Z, \\tau_Z)$ を $M_2$ 空間（すなわち `SPEC.md` §2.5 に従い、$T_3$ 空間（$T_1$ かつ正則）であり、かつ $\\sigma$-CP 準基 $\\mathcal{B} = \\bigcup_{n \\in \\mathbb{N}} \\mathcal{B}_n$ を持つ位相空間）とする。このとき次が成り立つ：\n1. $(Z, \\tau_Z)$ は閉集合からなる $\\sigma$-CP 準基 $\\mathcal{Q} = \\bigcup_{n \\in \\mathbb{N}} \\mathcal{Q}_n$ を持つ（各 $\\mathcal{Q}_n$ は閉集合からなる CP 族であり、任意の $z \\in Z$ と $U \\in \\tau_Z$（$z \\in U$）に対しある $n \\in \\mathbb{N}$ と $Q \\in \\mathcal{Q}_n$ が存在して $z \\in \\operatorname{int}_Z(Q) \\subseteq Q \\subseteq U$ を満たす）。\n2. 任意の部分集合 $Y \\subseteq Z$（部分空間位相 $\\tau_Y := \\{U \\cap Y : U \\in \\tau_Z\\}$ を備える）に対し、部分空間 $(Y, \\tau_Y)$ も $M_2$ 空間である。特に、任意の $M_1$ 空間の任意の部分空間は $M_2$ 空間である。",
    "hypotheses": [
      "$(Z, \\tau_Z)$ は $M_2$ 空間であり、$Y \\subseteq Z$ は部分空間位相 $\\tau_Y$ を備える任意の部分集合である。"
    ],
    "depends_on": [
      "L-0004"
    ],
    "status": "非形式検証済み",
    "formal_status": "形式検証済み"
  },
  {
    "id": "L-0129",
    "statement": "$(X, \\tau)$ を $T_3$ 空間（`SPEC.md` §2.1：$T_1$ かつ正則）とする。(1) **（推移的開近傍割当列による $M_2$ 性の特徴付け）**：$(X, \\tau)$ が $M_2$ 空間（`SPEC.md` §2.5）であることと、各 $n \\in \\mathbb{N}$ と各 $z \\in X$ に開近傍 $V_n(z) \\in \\tau$（$z \\in V_n(z)$）を対応させる写像列 $\\{V_n\\}_{n \\in \\mathbb{N}}$ が存在して次の 2 条件を満たすことは同値である：(i) すべての $n \\in \\mathbb{N}$ とすべての $z, z' \\in X$ に対し、$V_{n+1}(z) \\subseteq V_n(z)$ かつ $\\bigl(z' \\in V_n(z) \\implies V_n(z') \\subseteq V_n(z)\\bigr)$；(ii) 任意の閉集合 $K \\subseteq X$ と任意の点 $p \\in X \\setminus K$ に対し、ある $n \\in \\mathbb{N}$ が存在して $p \\notin \\overline{\\bigcup_{z \\in K} V_n(z)}$ が成り立つ（$K = \\emptyset$ のとき空集合和は $\\emptyset$）。(2) **（$M_2$ 空間におけるコンパクト部分集合の `[L-0105]`(B) 割当列と $\\sigma$-CP 閉近傍基・開外開基）**：$(X, \\tau)$ が $M_2$ 空間であり、$M \\subseteq X$ が任意のコンパクト部分集合であるならば、(a) $M$ は $X$ の閉集合であり、(1) の $\\{V_n\\}_{n \\in \\mathbb{N}}$ を用いて $W_n(z) := V_n(z) \\cap (X \\setminus M)$（$z \\in X \\setminus M$）と定めると、$\\{W_n\\}_{n \\in \\mathbb{N}}$ は `[L-0105]`(B) の条件（$z \\in W_n(z) \\subseteq X \\setminus M$、推移性、および任意の閉集合 $K \\subseteq X \\setminus M$ に対する $\\exists n \\in \\mathbb{N},\\ M \\cap \\overline{\\bigcup_{z \\in K} W_n(z)} = \\emptyset$）を満たす。したがって `[L-0105]` より $M$ は $X$ において $\\sigma$-CP 閉近傍基を持つ；(b) さらに $(X, \\tau)$ がすべての点で CP 開近傍基を持つ $M_3$ 空間（特に `[L-0054]` より任意の第一可算 $M_2 \\land M_3$ 空間）であるならば、`[L-0075]`（または `[L-0106]`(2)）により $M$ は $X$ において $\\sigma$-CP 開外開基を持つ。",
    "hypotheses": [
      "$(X, \\tau)$ は $T_3$ 空間（(2) では $M_2$ 空間、さらに (2)(b) では全点 CP 開近傍基を持つ $M_3$ 空間）であり、(2) では $M \\subseteq X$ はコンパクト部分集合である。"
    ],
    "depends_on": [
      "L-0054",
      "L-0075",
      "L-0105",
      "L-0106",
      "L-0107"
    ],
    "status": "非形式検証済み",
    "formal_status": "未着手"
  },
  {
    "id": "L-0139",
    "statement": "1. （`M₂` 空間における非コンパクト閉集合の余コンパクト一様分離と正則閉 `σ`-CP 準基十分条件）：`(X, τ)` を `M₂` 空間（`SPEC.md` §2.5）とし、`[L-0129]`(1) による減少推移的開近傍割当列を `{V_n}_{n ∈ ℕ}` とする。\n   - (a) 閉集合 `M ⊆ X`（非コンパクトを許す）が余コンパクト一様分離条件「`∀ K ⊆ X ∖ M`（閉）, `∃ C ⊆ M`（コンパクト）, `∃ n₀ ∈ ℕ`, `(M ∖ C) ∩ cl_X(⋃_{z ∈ K} (V_{n₀}(z) ∖ M)) = ∅`」を満たすならば、`W_n(z) := V_n(z) ∩ (X ∖ M)`（`z ∈ X ∖ M`）は `[L-0105]`(B) の推移的開近傍割当列をなし、したがって `M` は `X` で `σ`-CP 閉近傍基を持つ。\n   - (b) 非コンパクト疎閉境界を持ち得る任意の `M₂` 空間 `(X, τ)` について、次の 2 条件は同値である：(i) `(X, τ)` は `M₁` 空間（`Proj.IsM1`；同値に `[L-0127]`(2) より正則閉集合からなる `σ`-CP 準基を持つ）である；(ii) ある閉集合からなる `σ`-CP 準基 `𝒬 = ⋃_{n ∈ ℕ} 𝒬_n` と各 `n ∈ ℕ` に対する CP 開集合族 `𝒪_n ⊆ τ` が存在して、`∀ n ∈ ℕ, ∀ Q ∈ 𝒬_n, ∀ O ∈ τ, (Q ⊆ O ⇒ ∃ U ∈ 𝒪_n, int(Q) ⊆ U ⊆ O)` が成り立つ。さらに、`[L-0127]`(1) と `[L-0035]` により存在するある `σ`-離散閉ネットワーク `𝒩 = ⋃_{r ∈ ℕ} 𝒩_r` のすべての元 `N ∈ 𝒩` の疎閉境界 `Bd(N)` が `σ`-CP 開外開基を持つならば、(i), (ii) が成り立つ。\n2. （孤立点補空間 `M₂`／`M₁` 空間の疎閉部分空間上での境界保存 `σ`-CP 開基の 4 条件同値還元）：`(Z, τ_Z)` を `M₂` 空間とし、`F ⊆ Z` を閉部分集合であって補空間 `Z ∖ F` のすべての点が `Z` の孤立点であるものとする（`F` は非コンパクト・疎閉を許す）。このとき ZFC において次の 4 条件は互いに同値である：\n   - (i) `(F, τ_F)` は `M₁` 空間である；\n   - (ii) `(Z, τ_Z)` は `M₁` 空間であり、かつすべての元 `C ∈ 𝒞` について `[L-0027]` の境界保存条件 `cl_Z(C) ∩ F ⊆ cl_F(C ∩ F)` を満たす `σ`-CP 開基 `𝒞` を持つ；\n   - (iii) `(F, τ_F)` は正則閉集合（`W = cl_F(int_F(W))`）からなる `σ`-CP 準基を持つ；\n   - (iv) `(Z, τ_Z)` において開集合族列 `{𝒪_n}_{n ∈ ℕ}`（各 `𝒪_n ⊆ τ_Z`）が存在して、(a) 各 `𝒪_n` は `Z` で CP であり、(b) すべての `O ∈ ⋃_{n ∈ ℕ} 𝒪_n` で境界保存条件 `cl_Z(O) ∩ F ⊆ cl_F(O ∩ F)` を満たし、(c) 任意の `x ∈ F` と `U ∈ τ_Z`（`x ∈ U`）に対しある `n ∈ ℕ` と `O ∈ 𝒪_n` が存在して `x ∈ O ⊆ U` を満たす。",
    "hypotheses": [
      "(1) では `(X, τ)` は `M₂` 空間、(2) では `(Z, τ_Z)` は `M₂` 空間かつ `F ⊆ Z` は `Z ∖ F` の全点が `Z` で孤立点となる閉集合である。"
    ],
    "depends_on": [
      "L-0002",
      "L-0007",
      "L-0033",
      "L-0035",
      "L-0053",
      "L-0105",
      "L-0107",
      "L-0126",
      "L-0127",
      "L-0129"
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
    "id": "L-0146",
    "statement": "任意の `M₃` 空間 `(X, τ)`（`SPEC.md` §2.6 / `Proj.IsM3`）は `M₂` 空間（`SPEC.md` §2.5：`T₃` 空間（`T₁` かつ正則）であり、`σ`-閉包保存（`σ`-CP）準基を持つ位相空間）である。したがって `(X, τ)` は、`[L-0129]`(1) の条件 (i)(ii) を満たす減少推移的開近傍割当列 `{V_n}_{n ∈ ℕ}`、および `[L-0107]`(1) による閉集合からなる `σ`-CP 準基 `𝒬 = ⋃_{n ∈ ℕ} 𝒬_n` を持つ。",
    "hypotheses": [
      "`(X, τ)` は任意の `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）である。"
    ],
    "depends_on": [
      "L-0002",
      "L-0007",
      "L-0025",
      "L-0034",
      "L-0107",
      "L-0129"
    ],
    "status": "非形式検証済み",
    "formal_status": "未着手"
  },
  {
    "id": "L-0155",
    "statement": "1. （非 CP 点閉離条件の下での疎閉境界における `σ`-CP / `1`-CP 閉近傍基から開外開基への変換）：`(X, τ)` を `M₃` 空間（`Proj.IsM3(X)`）、`M ⊆ X` を疎閉集合（閉集合かつ `int_X(M) = ∅`）とし、`E_{¬CP} := {p ∈ X : p は X において CP 開近傍基を持たない}` とおく。もし `cl_X(E_{¬CP} ∖ M) ∩ M = ∅`（とくに `E_{¬CP} ⊆ M` の場合、および `E_{¬CP}` が `X` で閉離散集合や有限集合の場合を含む）であり、かつ `M` が `X` において `σ`-CP 閉近傍基（resp. `1`-CP 閉近傍基）を持つならば、`M` は `X` において `σ`-CP 開外開基（resp. `1`-CP 開外開基）を持つ。\n2. （局所孤立補空間条件による `1`-CP clopen 外開基の無条件構成）：`(X, τ)` を正規 `T₁` 空間（とくに `[L-0013]` より任意の `M₃` 空間）、`M ⊆ X` を閉集合とする。もし `M` を含む開集合 `U₀ ∈ τ` が存在して `U₀ ∖ M` のすべての点が `X` の孤立点である（同値に、非孤立点集合 `X' := {x ∈ X : {x} ∉ τ}` に対し `cl_X(X' ∖ M) ∩ M = ∅`）ならば、`M` はすべての元が clopen 集合である `1`-CP 開外開基を持つ。とくに、非孤立点集合 `X'` が閉離散部分空間である任意の `M₃` 空間 `(X, τ)`（非可算・非第一可算点を許す）においては、すべての点 `p ∈ X` が clopen 集合からなる `1`-CP 開近傍基を持ち、したがって `[L-0022]`(2)(3) より `Proj.IsM1(X)` である。\n3. （非第一可算点を許容する `M₂`・`M₃` 空間の `M₁` 新十分条件）：`(X, τ)` を `M₂` 空間（`[L-0146]` より任意の `M₃` 空間）とする。もし `[L-0127]`(1) と `[L-0035]` により存在するある `σ`-離散閉ネットワーク `𝒩` のすべての元 `N ∈ 𝒩` について、疎閉境界 `M := Bd(N) = N ∖ int_X(N)` が `cl_X(E_{¬CP} ∖ M) ∩ M = ∅` を満たし、かつ `M` がコンパクトであるかまたは `[L-0139]`(1)(a) の余コンパクト一様分離条件を満たすならば、`(X, τ)` は `Proj.IsM1(X)` である。とくに `E_{¬CP}` が `X` の閉離散部分空間（有限集合・高々 1 点集合を含む）であり、ある `σ`-離散閉ネットワーク `𝒩` の全元 `N ∈ 𝒩` の境界 `Bd(N)` がコンパクトまたは `[L-0139]`(1)(a) を満たすならば、`Proj.IsM1(X)` である。",
    "hypotheses": [
      "(1) では `Proj.IsM3(X)`、`M ⊆ X` は疎閉集合、`cl_X(E_{¬CP} ∖ M) ∩ M = ∅`、`M` は `σ`-CP（resp. `1`-CP）閉近傍基を持つ。",
      "(2) では `(X, τ)` は正規 `T₁` 空間（後半は `Proj.IsM3(X)`）、`M ⊆ X` は閉集合である。",
      "(3) では `(X, τ)` は `M₂` 空間（または `Proj.IsM3(X)`）である。"
    ],
    "depends_on": [
      "L-0002",
      "L-0004",
      "L-0005",
      "L-0007",
      "L-0013",
      "L-0022",
      "L-0024",
      "L-0035",
      "L-0053",
      "L-0073",
      "L-0077",
      "L-0127",
      "L-0129",
      "L-0139",
      "L-0146"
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
    "id": "C-R12-12",
    "statement": "`(X, τ)` を `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3(X)`）とし、`E_{¬CP} := {p ∈ X : p は X において CP 開近傍基を持たない}` とおく。\n1. （局所高々可算コンパクト許容型・疎閉境界 `σ`-CP 開外開基変換定理）：`M ⊆ X` を疎閉集合（閉集合かつ `int_X(M) = ∅`）とし、`M` は `X` において `σ`-CP 閉近傍基を持つと仮定する（とくに `[L-0129]`(2)(a) および `[L-0146]` より `M` がコンパクトである場合は自動成立）。もし `M` を含む開集合 `U₀ ∈ τ` が存在して、閉集合 `K := cl_X((E_{¬CP} ∖ M) ∩ U₀)` が高々可算かつコンパクトであり（`cl_X(E_{¬CP} ∖ M) ∩ M = ∅` を仮定しない）、かつすべての `p ∈ K` が `X` において `σ`-CP 開近傍基を持つならば、`M` は `X` において `σ`-CP 開外開基を持つ。\n2. （疎境界密度許容型・疎閉境界 `σ`-CP / `1`-CP 開外開基変換定理）：`M ⊆ X` を疎閉集合とし、`F_bad := cl_X(E_{¬CP} ∖ M)` が `X` で疎閉（`int_X(F_bad) = ∅`；したがって開集合 `Y := X ∖ (M ∪ F_bad)` は `X` で稠密）であるとする（`cl_X(E_{¬CP} ∖ M) ∩ M = ∅` を仮定しない）。もし `M` が `X` において `σ`-CP（resp. `1`-CP）閉近傍基 `ℬ = ⋃_{m ∈ ℕ} ℬ_m` であってすべての `B ∈ ℬ` につき `B ∩ (F_bad ∖ M) ⊆ cl_X(B ∩ Y)` を満たすものを持つならば、`M` は `X` において `σ`-CP（resp. `1`-CP）開外開基を持つ。\n3. （非 `k_ω`・非可算 `σ`-離散閉特異点具体例および境界変換接続）：\n   - (3a) 任意の非可算離散空間 `I` に対し、`X := (I × S_ω) ⊔ ℙ`（`[L-0077]`(3) の sequential fan `S_ω`、および `[L-0039]`・`[L-0110]`(a)・`[L-0100]` の `ℙ = ℕ^ℕ`）は非空・非 `k_ω` な `M₃` 空間であり、非可算離散閉部分集合 `E := I × {0}` の各点が clopen `σ`-CP 開近傍基を持ち `X ∖ E` が `M₁` 空間であるため、`[L-0143]`(3)・`[L-0024]`・`[L-0026]`(a)（および直和分解）により `Proj.IsM1(X)` を満たす。\n   - (3b) `[L-0035]` によるある `σ`-離散閉ネットワーク `𝒩 = ⋃_{r ∈ ℕ} 𝒩_r` のすべての元 `N ∈ 𝒩` の疎閉境界 `M := Bd_X(N)` が `[L-0155]`(1)・(2) または上記 (1) または (2) の条件を満たす（とくに全 `M` がコンパクトまたは `[L-0139]`(1)(a) を満たしかつ各 `M` 上で (1) または (2) を満たす）ならば、`Proj.IsM1(X)` である。",
    "hypotheses": [
      "`(X, τ)` は `Proj.IsM3(X)` を満たす（`X = ∅` を含む）。",
      "(1), (2), (3b) はそれぞれ上記の疎閉境界 `M`・ネットワーク `𝒩` に関する仮定を満たし、(3a) では `I` は任意の非可算離散空間である。"
    ],
    "depends_on": [
      "L-0002",
      "L-0004",
      "L-0005",
      "L-0007",
      "L-0013",
      "L-0021",
      "L-0024",
      "L-0026",
      "L-0033",
      "L-0035",
      "L-0039",
      "L-0053",
      "L-0054",
      "L-0073",
      "L-0077",
      "L-0100",
      "L-0110",
      "L-0129",
      "L-0139",
      "L-0143",
      "L-0146",
      "L-0155"
    ]
  }
]
```

---
## 6. 検証対象の補題候補（3 件）
```json
[
  {
    "provisional_id": "C-R12-14",
    "statement": "`(X, τ)` を `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3(X)`）とし、`E_{¬CP} := {p ∈ X : p は X において CP 開近傍基を持たない}` とおく。\n1. （統合境界分解による `M₁` 十分条件：`[C-R12-12]`(1),(2)・`[L-0155]`(1),(2) 統合版）：`𝒩 = ⋃_{r ∈ ℕ} 𝒩_r` を `(X, τ)` の任意の `σ`-局所有限（とくに `σ`-離散、`[L-0035]`）な閉ネットワークとする。もしすべての `r ∈ ℕ` とすべての `N ∈ 𝒩_r` に対して、疎閉境界 `M_N := Bd_X(N) = N ∖ int_X(N)` が有限個の閉集合の和 `M_N = ⋃_{i=0}^{m_N - 1} F_{N, i}`（`m_N ≥ 1, F_{N, i} ⊆ X` は閉集合）として表され、各成分 `F := F_{N, i}`（`F ⊆ M_N` ゆえ自動的に `X` で疎閉）が次の (A) または (B) のいずれかを満たすならば、すべての `M_N`（したがってすべての `N ∈ 𝒩`）は `X` において `σ`-CP 開外開基を持ち、よって `(X, τ)` は `Proj.IsM1(X)` である：\n   - (A) `F` は、次の (i)–(iii) のいずれか 1 つを満たす閉集合 `C ⊆ X` の可算和または局所有限閉集合族の和である（異なる成分 `C` が互いに異なる条件を満たしてよい）：(i) `C` は `X` で可算外開近傍基または可算閉近傍基を持つ；(ii) `C` は `σ`-離散な閉部分空間であり、すべての `p ∈ C` が `X` で `1`-CP 開近傍基を持つ；(iii) `C` は `X` で `1`-CP 開外開基を持つ。\n   - (B) `F` は次の (B0)–(B2) のいずれか 1 つを満たす：\n     - (B0) `F` は有限集合（空を含む）であり、すべての `p ∈ F` が `X` で `σ`-CP 開近傍基を持つ；\n     - (B1) `F` が `X` で `σ`-CP 閉近傍基を持ち（`[L-0146]` と `[L-0129]`(2)(a) より `F` がコンパクトなら自動成立、また `[L-0129]`(1) と `[L-0139]`(1)(a) の余コンパクト一様分離条件でも成立）、かつ次のいずれかが成り立つ：(i) `cl_X(E_{¬CP} ∖ F) ∩ F = ∅`（`[L-0155]`(1)）；(ii) 開集合 `U₀ ∈ τ`（`F ⊆ U₀`）が存在して `K_F := cl_X((E_{¬CP} ∖ F) ∩ U₀)` が高々可算コンパクト（または下記 (2) の可算 CP 局所被覆表現条件）を満たし `K_F` の全点が `X` で `σ`-CP 開近傍基を持つ（`[C-R12-12]`(1)）；(iii) `F_bad(F) := cl_X(E_{¬CP} ∖ F)` が疎閉かつ `F` が `B ∩ (F_bad(F) ∖ F) ⊆ cl_X(B ∖ (F ∪ F_bad(F)))` を満たす `σ`-CP 閉近傍基を持つ（`[C-R12-12]`(2)）；\n     - (B2) (i) 開集合 `U₀ ∈ τ`（`F ⊆ U₀`）が存在して `U₀ ∖ F` の全点が `X` の孤立点である（`[L-0155]`(2)）、または (ii) `X ∖ E` の全点が `X` で CP 開近傍基を持つある閉集合 `E ⊆ X` に対して `F ∩ E = ∅` かつ `F` が `X` で `σ`-CP 閉近傍基を持つ（この (B2)(ii) は `F` が疎閉でない閉集合であっても成り立つ）。\n2. （`K` 拡張の精密判定：可算 CP 局所被覆表現条件への一般化）：\n   - (2a) `(X, τ)` の任意のコンパクト部分集合 `K ⊆ X` は第 `2` 可算かつ距離化可能である（したがって `K` に「距離化可能／可分」を加えてもクラスは変わらない）。\n   - (2b) `M ⊆ X` を疎閉集合とし、`M` は `σ`-CP 閉近傍基 `ℬ = ⋃_{m ∈ ℕ} ℬ_m` を持つとする。`U₀ ∈ τ`（`M ⊆ U₀`）、`V₀, V₁ ∈ τ`（`U₀ = X` なら `V₀ := V₁ := X`、`U₀ ⊊ X` なら `[L-0013]` により `M ⊆ V₁ ⊆ cl_X(V₁) ⊆ V₀ ⊆ cl_X(V₀) ⊆ U₀`）、`F_bad := cl_X(E_{¬CP} ∖ M)`、`F_loc := F_bad ∩ cl_X(V₁) ⊆ K := cl_X((E_{¬CP} ∖ M) ∩ U₀)`、および `ℬ̃_m := {B ∈ ℬ_m : B ⊆ V₁}` とおく。もし高々可算個の CP 開集合族列 `{𝒞_r : r ∈ ℕ}`（各 `𝒞_r ⊆ τ`）が存在して、任意の `m ∈ ℕ`、任意の `B ∈ ℬ̃_m`、および任意の `O ∈ τ`（`B ⊆ O`）に対して有限個の `r₁, …, r_s ∈ ℕ`（`B ∩ F_loc = ∅` なら `s = 0`）と `U_i ∈ 𝒞_{r_i}` が存在して `B ∩ F_loc ⊆ ⋃_{i=1}^s U_i ⊆ O ∩ V₁` を満たすならば、`M` は `X` において `σ`-CP 開外開基を持つ。とくにこの条件は、`K` が非可算であっても次の 2 拡張クラスの双方で成り立つ：(i) （非可算コンパクト＋可算閉準基外開基版）：`K` がコンパクト（よって (2a) より第 `2` 可算）であり、`K` のある可算閉準基 `𝒟 = {D_j : j ∈ ℕ}`（すなわち任意の `q ∈ W ∈ τ_K` に対し `q ∈ int_K(D_j) ⊆ D_j ⊆ W` となる可算閉集合族；たとえば (2a) の可算開基 `{G_j}_{j ∈ ℕ}` に対する `D_j := cl_K(G_j)`）のすべての元 `D_j` が `X` で `σ`-CP 開外開基を持つ場合（あるいは `K` が高々可算かつ全点が `X` で `σ`-CP 開近傍基を持つ場合、`[C-R12-12]`(1)）；(ii) （非可算 `σ`-閉離散＋`B ∩ F_loc` コンパクト版）：`K` が `σ`-閉離散（`K = ⋃_{j ∈ ℕ} D_j`、各 `D_j` は `X` で閉かつ離散部分空間；`K` は非可算・非コンパクトを許す）であり、すべての `p ∈ K` が `X` で `σ`-CP 開近傍基を持ち、かつすべての `m ∈ ℕ` と `B ∈ ℬ̃_m` に対して `B ∩ F_loc` がコンパクトである場合（とくに `M` の閉近傍基の元 `B` との交わり `B ∩ K` がコンパクトまたは有限である場合）。",
    "hypotheses": [
      "`(X, τ)` は `Proj.IsM3(X)` を満たす（`X = ∅` を含む）。",
      "(1) では `𝒩` の各元 `N` の境界 `M_N` が上記 (A) または (B) の分解を許し、(2b) では疎閉集合 `M ⊆ X` が上記可算 CP 局所被覆表現条件（とくに (i) または (ii)）を満たす。"
    ],
    "depends_on": [
      "L-0002",
      "L-0004",
      "L-0005",
      "L-0007",
      "L-0013",
      "L-0022",
      "L-0024",
      "L-0026",
      "L-0032",
      "L-0033",
      "L-0035",
      "L-0053",
      "L-0073",
      "L-0129",
      "L-0139",
      "L-0146",
      "L-0155",
      "C-R12-12"
    ],
    "proof": "1. （(1) の準備：可算近傍基・有限和・(B2)(ii) の自己完結証明）：まず任意の位相空間 `(X, τ)` において、(a) 部分集合 `F ⊆ X` が可算外開近傍基 `{W_k : k ∈ ℕ} ⊆ τ` または可算閉近傍基 `{B_k : k ∈ ℕ}`（後者では `W_k := int_X(B_k) ∈ τ` とおく）を持つなら、`X = ∅` で `{∅}`、`X ≠ ∅` で `U_n := ⋂_{k=0}^n W_k ∈ τ` とおくと任意非空部分族の和が最小添字 `n₀` の `U_{n₀}` に一致するため `{U_n : n ∈ ℕ}` は `F` の `1`-CP 開外開基である。(b) 有限個の部分集合 `F₀, …, F_{m-1} ⊆ X`（`m ≥ 1`）がそれぞれ `σ`-CP 開外開基 `𝒪_i = ⋃_{k ∈ ℕ} 𝒪_{i, k}` を持つなら、`X = ∅` で `{∅}`、`X ≠ ∅` で各 `k⃗ = (k₀, …, k_{m-1}) ∈ ℕ^m` に対し `𝒰_{k⃗} := {⋃_{i=0}^{m-1} U_i : ∀ i, U_i ∈ 𝒪_{i, k_i}}` とおくと、有限和への閉包分配（空部分族なら自明）より各 `𝒰_{k⃗}` は CP 開族であり、`ℕ^m` の可算性より `⋃_{k⃗ ∈ ℕ^m} 𝒰_{k⃗}` は `⋃_{i=0}^{m-1} F_i` の `σ`-CP 開外開基である。次に (B2)(ii) の自己完結証明：閉集合 `E ⊆ X` に対し `Y := X ∖ E ∈ τ` の全点が `X` で CP 開近傍基 `𝒰(x) ⊆ τ` を持ち、閉集合 `F ⊆ Y` が `X` で `σ`-CP 閉近傍基 `ℬ = ⋃_{k ∈ ℕ} ℬ_k` を持つとする。`X = ∅` または `F = ∅` なら `{∅}` で成立；以下 `F ≠ ∅`（よって `Y ≠ ∅`）。各 `ℬ'_k := {B ∈ ℬ_k : B ⊆ Y}` は `X` で（また `B ⊆ Y` ゆえ `Y` でも）CP 閉族であり、`⋃_{k ∈ ℕ} ℬ'_k` は `F` の `σ`-CP 閉近傍基である。`[L-0005]`・`[L-0004]`(1) より `(Y, τ_Y)` は `M₃` 空間であり、各 `k ∈ ℕ` に対し CP 閉族 `ℬ'_k` へ `[L-0073]` を適用して `Y` で閉離散な集合列 `{D_{k, r}}_{r ∈ ℕ}`（全 `B ∈ ℬ'_k` で `cl_Y(B ∩ ⋃_{r ∈ ℕ} D_{k, r}) = B`）をとり、全単射 `ψ : ℕ → ℕ × ℕ` により `D_n := D_{ψ(n)}` と平坦化すると、`D := ⋃_{n ∈ ℕ} D_n ⊆ Y` に対して全 `B ∈ ⋃_k ℬ'_k` で `cl_Y(B ∩ D) = B`（`B ⊆ Y` が `X` で閉ゆえ `cl_X(B ∩ D) = B`）となる。これに対し `[L-0002]` と `[L-0024]` より各 `n ∈ ℕ` で `Y`-離散開族 `{V_n(p) : p ∈ D_n} ⊆ τ`（`p ∈ V_n(p) ⊆ Y`）をとる。`[L-0007]` の `G_X` と `[L-0013]` の `H_X` を固定し（`E_B := X` for `E = ∅`、`E_B := H_X(B, E)` for `E ≠ ∅`）、各 `k ∈ ℕ` で `𝒲_k` を、ある `B ∈ ℬ'_k ∖ {∅}` と各 `n ∈ ℕ, p ∈ D_n ∩ B` の `U_{n, p} ∈ 𝒰(p)`（`U_{n, p} ⊆ E_B ∩ G_X({p}, n) ∩ V_n(p)`）による和 `W = ⋃_{n ∈ ℕ} ⋃_{p ∈ D_n ∩ B} U_{n, p}` 全体の族と定める。このとき `B ∩ D ⊆ W` より `B = cl_X(B ∩ D) ⊆ cl_X(W)` であり、任意の非空 `𝒲' ⊆ 𝒲_k` と `x ∈ cl_X(⋃_{W ∈ 𝒲'} W)` に対し、`x ∈ F' := ⋃_{W ∈ 𝒲'} B_W` ならある `W₀` で `x ∈ cl_X(W₀)`、`x ∉ F'` なら `F' ⊆ Y`（`ℬ'_k` の CP 性より閉）に対し `E ≠ ∅ ⇒ H_X(B_W, E) ⊆ H_X(F', E)` より `x ∈ Y` となり `[L-0007]`(4) と `{V_n(p)}` の `Y`-離散性および `𝒰(p₀)` の CP 性からある `W₁` で `x ∈ cl_X(W₁)` を得る。よって `𝒲_k` は CP 開族であり、`[L-0053]`(a) を正則閉 CP 族 `{cl_X(W) : W ∈ 𝒲_k}` に適用した `𝒪_k := {int_X(cl_X(W)) : W ∈ 𝒲_k}` について、任意の `O ∈ τ`（`F ⊆ O`）に `B ∈ ℬ'_k`（`F ⊆ int_X(B) ⊆ B ⊆ O`）および `O₁ := H_X(B, (X ∖ O) ∪ E)`（`(X ∖ O) ∪ E = ∅` なら `O₁ := X`）を合わせて `U_{n, p} ⊆ O₁ ∩ G_X({p}, n) ∩ V_n(p)` を選べば `F ⊆ int_X(B) ⊆ int_X(cl_X(W)) ⊆ O` となり、`⋃_{k ∈ ℕ} 𝒪_k` は `F` の `σ`-CP 開外開基である。\n2. （(1) の証明：統合境界分解から `Proj.IsM1(X)` への帰着）：`X = ∅` なら自明。以下 `X ≠ ∅` とし、任意の `N ∈ 𝒩_r` をとる。境界 `M_N = Bd_X(N)` は `[L-0053]`(b) より疎閉集合であり、各閉成分 `F = F_{N, i} ⊆ M_N` も疎閉集合である。(A) の各閉集合 `C` について：(i) なら手順 1(a) より `1`-CP 開外開基を持つ；(ii) なら `C = ∅` で `{∅}`、`C ≠ ∅` で `[L-0005]` と `[L-0022]`(1) より `C = ⋃_{n ∈ ℕ} D_n`（各 `D_n` は `X` で閉離散、`[L-0002]` より `{{p} : p ∈ D_n}` は離散（とくに局所有限）閉族）となり、`[L-0032]`(b) と `[L-0032]`(a) より `C` は `1`-CP 開外開基を持つ；(iii) なら仮定そのものにより `1`-CP 開外開基を持つ。よって `[L-0032]`(a)（可算和）または `[L-0032]`(b)（局所有限和）により (A) を満たす `F_{N, i}` は `1`-CP（とくに `σ`-CP）開外開基を持つ。(B) の各成分について：(B0) は手順 1(b) と `F = ∅` の自明分岐（`p ∈ F` の `σ`-CP 開近傍基は `{p}` の `σ`-CP 開外開基）より `σ`-CP 開外開基を持つ；(B1) は `[L-0155]`(1)、`[C-R12-12]`(1)（または下記 (2b)）、あるいは `[C-R12-12]`(2) より `σ`-CP 開外開基を持つ；(B2)(i) は `[L-0155]`(2) より、(B2)(ii) は手順 1 後半より `σ`-CP 開外開基を持つ。したがって手順 1(b) より `M_N = ⋃_{i=0}^{m_N - 1} F_{N, i}` は `σ`-CP 開外開基を持ち、`[L-0053]`(b) より `N` も `σ`-CP 開外開基を持ち（`M_N = ∅` なら `{N}` が `1`-CP 開外開基）、`[L-0033]`(2) より `Proj.IsM1(X)` が成り立つ。\n3. （(2a) の証明：コンパクト `M₃` 空間の第 `2` 可算性と距離化可能性）：`K ⊆ X` がコンパクトのとき、`K = ∅` なら空開基・空写像で自明。`K ≠ ∅` とし、`[L-0005]` より `(K, τ_K)` はコンパクト `M₃` 空間ゆえ `[L-0035]` の `σ`-離散閉ネットワーク `𝒩^K = ⋃_{r ∈ ℕ} 𝒩^K_r` をとる。各 `𝒩^K_r ∖ {∅}` は有限である（もし無限なら各 `D ∈ 𝒩^K_r ∖ {∅}` から `x_D ∈ D` を選んだ集合 `E_r` は `T₁` 性より閉集合かつ離散であり、開被覆 `{O_z : z ∈ E_r} ∪ {K ∖ E_r}` が有限部分被覆を持たずコンパクト性に反する）。よって `ℱ := ⋃_{r ∈ ℕ} (𝒩^K_r ∖ {∅}) = {F_k : k ∈ ℕ}` は可算閉ネットワークである。`[L-0013]` の `H_K` を用い、`ℬ₀ := {K} ∪ {⋂_{i=1}^s H_K(F_k, F_{m_i}) : s ≥ 1, F_k ∩ F_{m_i} = ∅}` とおくと高々可算であり、任意の `x ∈ W ⊊ K` に対し `x ∈ F_k ⊆ W` と `K ∖ W` へのコンパクト被覆 `{K ∖ cl_K(H_K(F_k, F_{m(y)})) : y ∈ K ∖ W}` から有限交叉 `⋂_{i=1}^s H_K(F_k, F_{m(y_i)}) ∈ ℬ₀`（`x ∈ F_k ⊆ · ⊆ W`）が得られるため、`K` は第 `2` 可算である。さらに可算開基 `ℬ₀ = {B_n : n ∈ ℕ}` の対 `P := {(n, m) ∈ ℕ² : cl_K(B_n) ⊆ B_m}` の列挙 `{(n_k, m_k)}_{k ∈ ℕ}` と `H_K` による 2 進正規分離関数 `f_k : K → [0, 1]`（`f_k|_{cl_K(B_{n_k})} ≡ 0, f_k|_{K ∖ B_{m_k}} ≡ 1`；互いに素な閉対 `(A, B)` に `U₁ := K ∖ B, U₀ := H_K(A, B), U_{(2i+1)/2^{m+1}} := H_K(cl_K(U_{i/2^m}), K ∖ U_{(i+1)/2^m})` を定め `f(x) := inf({1} ∪ {r ∈ D : x ∈ U_r})`）を用いれば `d(x, y) := ∑_{k=0}^∞ 2^{-(k+1)} |f_k(x) - f_k(y)|` が `τ_K` を誘導する距離となる（`[L-0002]` の `T₃` 性による）。\n4. （(2b) の証明：可算 CP 局所被覆表現条件と 2 拡張クラス）：`X = ∅` または `M = ∅` なら `{∅}` で成立（以下 `X, M ≠ ∅`）。仮定の `{𝒞_r : r ∈ ℕ}` に対し、各 `r ∈ ℕ` で部分族 `𝒞̃_r := {U ∈ 𝒞_r : U ⊆ V₁} ⊆ 𝒞_r` をとれば、部分集合との交差操作は一般に閉包保存性を保たないため、交差ではなく包含による部分族制限をとることで `𝒞̃_r` は無条件に `X` の CP 開族であり、しかも `O ∩ V₁ ⊆ V₁` に含まれる仮定の `U_i` はすべて `𝒞̃_{r_i}` に属する。`[C-R12-12]`(1) の構成において、`U_good := X ∖ F_bad ∈ τ`、`Y := U_good ∖ M ∈ τ`、`Y` 上の離散点列 `E_{m, r} ⊆ Y ∩ U_k`（`[L-0073]`, `[L-0007]` の `U_k` 切り分け）および離散開族 `{V'_{m, r}(p) : p ∈ E_{m, r}}` を同様に用意する（`Y = ∅` なら全 `E_{m, r} = ∅` とし `W^{good} = ∅` とする）。`Λ := ℕ^{<ℕ}`（長さ `s ∈ ℕ` の有限列 `r⃗ = (r₁, …, r_s)` 全体；`Λ` は可算）とおき、各 `(m, r⃗) ∈ ℕ × Λ` に対し開集合族 `𝒲_{m, r⃗} ⊆ τ` を、ある `B ∈ ℬ̃_m`、各 `r ∈ ℕ, p ∈ E_{m, r} ∩ B` の `U_{r, p} ∈ 𝒰(p)`（`U_{r, p} ⊆ V₁ ∩ G_X({p}, r) ∩ V'_{m, r}(p)`）、および各 `i ∈ {1, …, s}` の `U^{bad}_i ∈ 𝒞̃_{r_i}` が存在して `B ∩ F_loc ⊆ ⋃_{i=1}^s U^{bad}_i`（`r⃗ = ⟨⟩` なら `B ∩ F_loc = ∅`）を満たすときの和 `W = W^{good} ∪ W^{bad}`（`W^{bad} := ⋃_{i=1}^s U^{bad}_i`、`s = 0` なら `∅`）全体の族と定める。各 `𝒲_{m, r⃗}` の CP 性（`W^{bad}` 側は有限和 `i = 1, …, s` と閉包の交換および各 `𝒞̃_{r_i}` の CP 性から、`W^{good}` 側は `U_k` 切り分けと `[L-0007]`(4)・`{V'_{m, r}(p)}` の `Y`-離散性・`𝒰(p₀)` の CP 性から従う；`Y = ∅` なら `W^{good} = ∅` ゆえ自明）、`{cl_X(W) : W ∈ 𝒲_{m, r⃗}}` の正則閉 CP 性と `[L-0053]`(a) による `𝒪_{m, r⃗} := {int_X(cl_X(W)) : W ∈ 𝒲_{m, r⃗}}` の CP 性、および `B ⊆ cl_X(W)`（`M` の疎閉性と `B ⊆ V₁` より `B ⊆ cl_X(B ∩ (Y ∪ F_loc)) ⊆ cl_X(W)`）は `[C-R12-12]`(1) と全く同様に成り立つ。また任意の `O ∈ τ`（`M ⊆ O`）に対し、`B ∈ ℬ̃_m`（`B ⊆ O ∩ V₁`）と `O₁ := V₁`（`O = X`）または `O₁ := H(B, X ∖ O) ∩ V₁`（`O ⊊ X`）をとると `B ⊆ O₁ ∈ τ` かつ `O₁ ⊆ V₁` ゆえ、仮定より `r₁, …, r_s ∈ ℕ` と `U^{bad}_i ∈ 𝒞̃_{r_i}` で `B ∩ F_loc ⊆ ⋃_{i=1}^s U^{bad}_i ⊆ O₁ ∩ V₁ = O₁` がとれ、`M ⊆ int_X(B) ⊆ int_X(cl_X(W)) ⊆ cl_X(O₁) ⊆ O` を満たす `𝒪_{m, (r₁, …, r_s)}` の元を得る。最後に 2 つの拡張クラスがこの条件を満たすことを確かめる：(i) の場合：可算閉準基 `𝒟 = {D_j : j ∈ ℕ}` の各元 `D_j` が `X` で `σ`-CP 開外開基 `𝒪^{(j)} = ⋃_{l ∈ ℕ} 𝒪^{(j)}_l` を持つときは `{𝒪^{(j)}_l : j, l ∈ ℕ}` を `ℕ` で枚挙して `{𝒞_r : r ∈ ℕ}` とおく。任意の `B ∈ ℬ̃_m` と `B ⊆ O ∈ τ` に対し `O₂ := O ∩ V₁ ∈ τ` とおくと、各 `q ∈ B ∩ F_loc` につき `q ∈ O₂ ∩ K ∈ τ_K` ゆえ `q ∈ int_K(D_{j(q)}) ⊆ D_{j(q)} ⊆ O₂ ∩ K ⊆ O₂` なる `j(q) ∈ ℕ` がとれる。`B ∩ F_loc` のコンパクト性と `K`-開被覆 `{int_K(D_{j(q)}) : q ∈ B ∩ F_loc}` より有限部分被覆 `B ∩ F_loc ⊆ ⋃_{i=1}^s D_{j(q_i)}`（`B ∩ F_loc = ∅` なら `s = 0`）が得られ、各 `D_{j(q_i)} ⊆ U_i ⊆ O₂` なる `U_i ∈ 𝒪^{(j(q_i))}_{l_i}` をとれば条件が成立する（また `K` が高々可算かつ全点が `σ`-CP 開近傍基 `𝒰^{bad}_{p, l}` を持つときは、`[C-R12-12]`(1) の通り `{𝒰^{bad}_{p, l} : p ∈ K, l ∈ ℕ}` の枚挙を `{𝒞_r}` として各点に `U_q ⊆ O₂` を選べば成立する）。(ii) の場合：`K = ⋃_{j ∈ ℕ} D_j`（各 `D_j` は `X` で閉かつ離散）とし、各 `p ∈ K` の `σ`-CP 開近傍基を `𝒰^{bad}(p) = ⋃_{l ∈ ℕ} 𝒰^{bad}_{p, l} ⊆ τ` とする。各 `j ∈ ℕ` に対し `D'_j := F_loc ∩ D_j` は `X` で閉かつ離散であるから、`[L-0002]`（`T₁` 性）と `[L-0024]` により離散開族 `{V^{bad}_{j, p} : p ∈ D'_j} ⊆ τ`（`p ∈ V^{bad}_{j, p}`）をとる（`D'_j = ∅` なら空族）。離散開族は局所有限ゆえ `[L-0026]`(a) により各 `(j, l) ∈ ℕ²` で `𝒞^{bad}_{j, l} := ⋃_{p ∈ D'_j} {U ∈ 𝒰^{bad}_{p, l} : U ⊆ V^{bad}_{j, p}}` は `X` の CP 開族である。`{𝒞^{bad}_{j, l} : j, l ∈ ℕ}` を `ℕ` で枚挙して `{𝒞_r : r ∈ ℕ}` とおく。任意の `B ∈ ℬ̃_m` と `B ⊆ O ∈ τ` に対し、各 `q ∈ B ∩ F_loc` について `q ∈ D'_{j(q)}` なる `j(q) ∈ ℕ` と `q ∈ U_q ∈ 𝒰^{bad}_{q, l(q)}`（`U_q ⊆ O ∩ V₁ ∩ V^{bad}_{j(q), q}`）を選ぶと `U_q ∈ 𝒞^{bad}_{j(q), l(q)}` であり、仮定の `B ∩ F_loc` のコンパクト性から有限部分被覆 `B ∩ F_loc ⊆ ⋃_{i=1}^s U_{q_i}`（`B ∩ F_loc = ∅` なら `s = 0`）がとれて条件が満たされる。",
    "unverified_premises": [
      "`[C-R12-12]`（同一ラウンド R12 補題候補：局所高々可算コンパクト／疎境界密度許容型開外開基変換）",
      "選択公理（`Classical.choice`：手順 1 での閉外開基有限和表現選択、手順 3 でのコンパクト空間離散閉網の代表元選択、手順 4 での可算 CP 族被覆選択、ならびに依存補題経由）",
      "実数の完備性（手順 3 における `M₃` コンパクト空間の距離化構成での級数収束と 2 進分離関数）"
    ]
  },
  {
    "provisional_id": "C-R12-15",
    "statement": "`(X, τ)` を `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）、`E ⊆ X` を閉集合（非可算・非コンパクト・非閉離散を許す；具体例として、非可算離散空間 `D` と `[L-0018]` の Arens 空間 `S₂` の直積 `X := S₂ × D` における閉集合 `E := ({∞} ∪ {x_i : i ∈ ℕ}) × D` が挙げられる）とする。開部分空間 `(X ∖ E, τ_{X ∖ E})` が `M₁` 空間であるとする（とくに `X ∖ E` のすべての点 `x ∈ X ∖ E` が `X` において CP 開近傍基、すなわち開集合からなる閉包保存（CP）族 `𝒰(x) ⊆ τ` であって `∀ U ∈ 𝒰(x), x ∈ U` かつ `∀ O ∈ τ, (x ∈ O ⇒ ∃ U ∈ 𝒰(x), U ⊆ O)` を満たす族を持つならば、この条件は自動的に成り立つ）。このとき、次の (1)–(3) のいずれか `1` つが成り立てば `(X, τ)` は `M₁` 空間（`Proj.IsM1`）である：\n1. （局所 `σ`-離散閉特異点集合）：`E` が `X` において局所 `σ`-離散（すなわち任意の `p ∈ E` に対し `p ∈ U_p ∈ τ` が存在し `U_p ∩ E` が `X` の離散部分空間の可算和となる；したがってとくに `E` は `X` 内の閉離散部分集合の可算和である）であり、かつすべての `p ∈ E` が `X` において `σ`-CP 開近傍基（すなわち各 `𝒰_{p, k} ⊆ τ`（`k ∈ ℕ`）が CP 開族であるような和 `𝒰(p) = ⋃_{k ∈ ℕ} 𝒰_{p, k}` であって、`∀ U ∈ 𝒰(p), p ∈ U` かつ `∀ W ∈ τ, (p ∈ W ⇒ ∃ U ∈ 𝒰(p), U ⊆ W)` を満たす族）を持つ。\n2. （`X` で `σ`-CP 開外開基を持つ `σ`-局所有限閉ネットワーク付き閉特異点集合）：`(E, τ_E)` が `σ`-局所有限（とくに `σ`-離散）な閉ネットワーク `ℳ = ⋃_{r ∈ ℕ} ℳ_r`（各 `ℳ_r` は `E` で局所有限な閉集合族であり、任意の `p ∈ W ∈ τ_E` に対しある `r ∈ ℕ` と `D ∈ ℳ_r` で `p ∈ D ⊆ W` が成り立つ）を持ち、かつすべての `D ∈ ℳ` が `X` において `σ`-CP 開外開基（すなわち各 `𝒪_{D, m} ⊆ τ` が CP 開族であるような和 `𝒪_D = ⋃_{m ∈ ℕ} 𝒪_{D, m}` であって、`∀ U ∈ 𝒪_D, D ⊆ U` かつ `∀ W ∈ τ, (D ⊆ W ⇒ ∃ U ∈ 𝒪_D, U ⊆ W)` を満たす族）を持つ（とくに `(E, τ_E)` が可算な閉ネットワークを持ち、その各元が `X` で `σ`-CP 開外開基を持つ場合を含む）。\n3. （可算または局所有限な閉分解）：`E` が閉集合の可算和 `E = ⋃_{n ∈ ℕ} E_n` または局所有限な閉集合族の和 `E = ⋃_{α ∈ A} E_α` として表され、各成分 `E_n`（resp. `E_α`）が (1) または (2) を満たすか、あるいはより一般に各成分に対して `X` の `σ`-CP 開族 `𝒪_n ⊆ τ`（resp. `𝒪_α ⊆ τ`）が存在して当該成分のすべての点における `X` での開近傍基を与える（すなわち任意の `p ∈ E_n` と `W ∈ τ`（`p ∈ W`）に対し `p ∈ U ⊆ W` を満たす `U ∈ 𝒪_n` が存在する）。",
    "hypotheses": [
      "`(X, τ)` は `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）であり、`E ⊆ X` は `(X ∖ E, τ_{X ∖ E})` が `M₁` 空間となる閉集合である。"
    ],
    "depends_on": [
      "L-0002",
      "L-0004",
      "L-0005",
      "L-0018",
      "L-0022",
      "L-0023",
      "L-0024",
      "L-0025",
      "L-0107",
      "L-0143",
      "L-0146"
    ],
    "proof": "1. （空空間・補題的注意・具体例の確認）：`X = ∅` のときは空に `Proj.IsM1(X)` が成り立つ。以下 `X ≠ ∅` とする。まず冒頭括弧書き「`X ∖ E` のすべての点が `X` で CP 開近傍基を持つならば `(X ∖ E, τ_{X ∖ E})` は `M₁` 空間である」を確認する：`E = X` なら `X ∖ E = ∅` は自明に `M₁`；`E ⊊ X` なら `Y := X ∖ E ∈ τ`（`E` が閉ゆえ開）であり、`[L-0146]` と `[L-0107]`(2) より `(Y, τ_Y)` は `M₂` 空間である。各 `x ∈ Y` に対し `X` での CP 開近傍基 `𝒰(x) ⊆ τ` から `𝒰'(x) := {U ∈ 𝒰(x) : U ⊆ Y} ⊆ τ_Y` とおくと、任意の `O ∈ τ_Y`（`x ∈ O`）は `Y ∈ τ` より `O ∈ τ` を満たすためある `U ∈ 𝒰(x)` で `x ∈ U ⊆ O ⊆ Y` すなわち `U ∈ 𝒰'(x)` となり、任意の部分族 `𝒜' ⊆ 𝒰'(x)` に対し `[L-0004]`(1) と `𝒰(x)` の `X` での CP 性から `cl_Y(⋃ 𝒜') = cl_X(⋃ 𝒜') ∩ Y = (⋃_{U ∈ 𝒜'} cl_X(U)) ∩ Y = ⋃_{U ∈ 𝒜'} cl_Y(U)` となる（`𝒜' = ∅` でも自明）。よって `[L-0143]`(1) より `(Y, τ_Y)` は `M₁` 空間である。次に具体例 `X := S₂ × D`（`D` は非可算離散空間）、`E := ({∞} ∪ {x_i : i ∈ ℕ}) × D` を確かめる：`[L-0018]` より `S₂` は `T₁` かつ `M₃`（層化写像を `S_{S₂}` とする）かつ `M₁`（`σ`-CP 開基を `ℬ = ⋃_{k ∈ ℕ} ℬ_k` とする）である。`D` は離散ゆえ `T₁` であり、任意の `(s, d) ∈ S₂ × D` に対し `X ∖ {(s, d)} = ((S₂ ∖ {s}) × D) ∪ (S₂ × (D ∖ {d})) ∈ τ_X` となるため `X` は `T₁` 空間である。また各 `S₂ × {d}` は `X` で開かつ閉（互いに素な開集合族 `{S₂ × {d} : d ∈ D}` が `X` を覆う）であり、`U ∈ τ_X` に対し `U_d := {s ∈ S₂ : (s, d) ∈ U} ∈ τ_{S₂}` とおいて `S_X(U, n) := ⋃_{d ∈ D} (S_{S₂}(U_d, n) × {d}) ∈ τ_X` と定める。各成分 `S₂ × {d}` が clopen であるため任意族 `{B_d : d ∈ D}`（`B_d ⊆ S₂`）に対し `cl_X(⋃_{d ∈ D} (B_d × {d})) = ⋃_{d ∈ D} (cl_{S₂}(B_d) × {d})` が成り立ち（`(s, d₀)` の開近傍 `S₂ × {d₀}` をとれば切片に局在する）、よって `⋃_{n ∈ ℕ} S_X(U, n) = ⋃_{d ∈ D} (⋃_{n ∈ ℕ} S_{S₂}(U_d, n) × {d}) = ⋃_{d ∈ D} (U_d × {d}) = U` および `⋃_{n ∈ ℕ} cl_X(S_X(U, n)) = ⋃_{d ∈ D} (⋃_{n ∈ ℕ} cl_{S₂}(S_{S₂}(U_d, n)) × {d}) = U` が成り立つ。さらに `U ⊆ V`（`U, V ∈ τ_X`）ならば各 `d ∈ D` で `U_d ⊆ V_d` より `S_{S₂}(U_d, n) ⊆ S_{S₂}(V_d, n)` すなわち `S_X(U, n) ⊆ S_X(V, n)`（単調性）が成り立つため、`X` は `M₃` 空間である。各 `(p_{i, j}, d)` は孤立点ゆえ `X ∖ E` は離散（よって `M₁`）、`E` は閉集合（補集合 `X ∖ E` が開）かつ非可算であり、非可算個の互いに素な clopen 集合からなる開被覆 `{S₂ × {d} : d ∈ D}` が各 `d ∈ D` で `(∞, d) ∈ E ∩ (S₂ × {d})` として `E` と交わるため `E` は有限部分被覆を持たず非コンパクトである。さらに各 `d ∈ D` に対し `(∞, d)` の任意の開近傍 `U` に対し `{i ∈ ℕ : (x_i, d) ∉ U}` が有限であるため `E` は閉離散ではない。一方 `E = ({∞} × D) ∪ ⋃_{i ∈ ℕ} ({x_i} × D)` は閉離散集合の可算和（よって局所 `σ`-離散）であり、各 `(s, d) ∈ E` で `⋃_{k ∈ ℕ} {B × {d} : B ∈ ℬ_k, s ∈ B}` が `X` での `σ`-CP 開近傍基を与える。\n2. （`𝒪_ext` の確保と `E = ∅` の処理）：`(X ∖ E, τ_{X ∖ E})` が `M₁` 空間であることから、`[L-0143]`(3) 後半により `X` の `σ`-CP 開族 `𝒪_ext = ⋃_{k ∈ ℕ} 𝒪_{ext, k} ⊆ τ` が存在して、任意の `x ∈ X ∖ E` と任意の `W ∈ τ`（`x ∈ W`）に対し `x ∈ B ⊆ W` を満たす `B ∈ 𝒪_ext` が存在する。`E = ∅` なら `𝒪_ext` 自体が `X` の `σ`-CP 開基となり、`[L-0002]` の `T₃` 性と合わせて `Proj.IsM1(X)` が成り立つ。以下 `E ≠ ∅` とする。したがって `X` の `σ`-CP 開族 `𝒪_E = ⋃_{k ∈ ℕ} 𝒪_{E, k} ⊆ τ` であって、任意の `p ∈ E` と `W ∈ τ`（`p ∈ W`）に対し `p ∈ U ⊆ W` なる `U ∈ 𝒪_E` が存在するものを構成すれば、`𝒪_ext ∪ 𝒪_E` を `ℕ ⊔ ℕ ≅ ℕ` で平坦化して `X` の `σ`-CP 開基を得て、`[L-0002]` より `Proj.IsM1(X)` が従う。\n3. （(1) の証明：局所 `σ`-離散性から `σ`-閉離散性および `𝒪_E` の構成）：まず `E` が局所 `σ`-離散であるとき、`E` が `X` における閉離散部分集合の可算和であることを示す。仮定より各 `p ∈ E` に対し開近傍 `U_p ∈ τ`（`p ∈ U_p`）が存在して `U_p ∩ E` は `X` の離散部分空間の可算和である。開被覆 `𝒲 := {U_p : p ∈ E} ∪ {X ∖ E}` に `[L-0023]` を適用し、各 `ℱ_n`（`n ∈ ℕ`）が離散閉集合族、`⋃_{n ∈ ℕ} ⋃ ℱ_n = X`、かつ各 `F ∈ ℱ_n` がある `W ∈ 𝒲` に含まれる列 `{ℱ_n}_{n ∈ ℕ}` をとる。各 `n ∈ ℕ` と各 `F ∈ ℱ_n`（`F ∩ E ≠ ∅`）に対し `F ⊈ X ∖ E` ゆえ選択公理により `F ⊆ U_{p_F}`（`p_F ∈ E`）なる `p_F` を `1` つ選ぶ。すると `F ∩ E ⊆ U_{p_F} ∩ E` は `X` における離散部分空間の可算和であり、部分空間位相の制限により `(F ∩ E, τ_{F ∩ E})` 自身の内部でも `σ`-離散（離散部分空間の可算和）である。一方、`F ∩ E` は `X` で閉であり、`[L-0005]` より `(F ∩ E, τ_{F ∩ E})` は `M₃` 空間であるため、`[L-0022]`(1) を `(F ∩ E, τ_{F ∩ E})` に適用して（選択公理により）`F ∩ E = ⋃_{m ∈ ℕ} D_{F, m}` と表せる。ここで各 `D_{F, m}` は `F ∩ E` で閉（よって `F ∩ E` が `X` で閉ゆえ `X` でも閉）かつ離散部分空間である。各 `(n, m) ∈ ℕ × ℕ` に対し `E_{n, m} := ⋃ {D_{F, m} : F ∈ ℱ_n, F ∩ E ≠ ∅}` とおく（該当する `F` がなければ `∅`）。`E_{n, m}` が `X` で閉かつ離散部分空間であることを確かめる：任意の `z ∈ X` に対し、`ℱ_n` の離散性より高々 `1` 個の `F₀ ∈ ℱ_n` としか交わらない開近傍 `O_z ∈ τ` をとる。もし `O_z` が `F ∩ E ≠ ∅` なるどの `F ∈ ℱ_n` とも交わらなければ `O_z ∩ E_{n, m} = ∅`（よって `z ∉ cl_X(E_{n, m})` かつ `z ∉ E_{n, m}`）。もし `O_z` が唯一の `F₀ ∈ ℱ_n`（`F₀ ∩ E ≠ ∅`）と交わるならば `O_z ∩ E_{n, m} = O_z ∩ D_{F₀, m}` であるから、`z ∈ D_{F₀, m}` のときは `D_{F₀, m}` の離散性により `Q_z ∩ D_{F₀, m} = {z}` なる `Q_z ∈ τ` をとれば `(O_z ∩ Q_z) ∩ E_{n, m} = {z}`、`z ∉ D_{F₀, m}` のときは `D_{F₀, m}` の閉性より `(O_z ∖ D_{F₀, m}) ∩ E_{n, m} = ∅` となる。よって各 `E_{n, m}` は `X` で閉かつ離散であり、`E = ⋃_{n, m ∈ ℕ} E_{n, m}` を得る。\n4. 続いて (1) における `𝒪_E` を構成する：各 `(n, m) ∈ ℕ × ℕ` に対し、`{{p} : p ∈ E_{n, m}}` は `X` の離散閉集合族（`[L-0002]` より単元集合は閉、`E_{n, m}` の閉離散性より各点に高々 `1` 元と交わる開近傍が存在）であるため、`[L-0024]` を適用して（`E_{n, m} = ∅` なら空族）離散開集合族 `{V_{n, m, p} : p ∈ E_{n, m}} ⊆ τ`（`∀ p ∈ E_{n, m}, p ∈ V_{n, m, p}`）をとる。選択公理により各 `p ∈ E` に `σ`-CP 開近傍基 `𝒰(p) = ⋃_{k ∈ ℕ} 𝒰_{p, k} ⊆ τ`（各 `𝒰_{p, k}` は CP 開族）を固定し、各 `(n, m, k) ∈ ℕ³` に対し `𝒲_{n, m, k} := ⋃_{p ∈ E_{n, m}} {U ∈ 𝒰_{p, k} : U ⊆ V_{n, m, p}} ⊆ τ` とおく。`𝒲_{n, m, k}` が `X` の CP 開族であることを示す：任意の部分族 `𝒜 ⊆ 𝒲_{n, m, k}` をとり（`𝒜 = ∅` なら `cl_X(∅) = ∅` で自明；以下 `𝒜 ≠ ∅`）、各 `p ∈ E_{n, m}` で `𝒜_p := {U ∈ 𝒜 : U ⊆ V_{n, m, p}, U ∈ 𝒰_{p, k}}`、`S_p := ⋃ 𝒜_p ⊆ V_{n, m, p}` とおく（各 `U ∈ 𝒜` は少なくとも `1` つの `𝒜_p` に属するため `⋃ 𝒜 = ⋃_{p ∈ E_{n, m}} S_p`）。任意の `z ∈ cl_X(⋃ 𝒜)` に対し、`{V_{n, m, p} : p ∈ E_{n, m}}` の離散性から高々 `1` 個の `p₀ ∈ E_{n, m}` の `V_{n, m, p₀}` としか交わらない開近傍 `O_z ∈ τ` をとる。もし該当 `p₀` がなければ `O_z ∩ ⋃ 𝒜 = ∅` で矛盾し、`p₀` が存在するときも `O_z ∩ ⋃_{p ≠ p₀} S_p = ∅` より `z ∈ cl_X(S_{p₀})` となる。`𝒰_{p₀, k}` は `X` の CP 族ゆえ `cl_X(S_{p₀}) = ⋃_{U ∈ 𝒜_{p₀}} cl_X(U) ⊆ ⋃_{U ∈ 𝒜} cl_X(U)` である。よって `𝒲_{n, m, k}` は `X` の CP 開族である。`ℕ³ ≅ ℕ` で平坦化した族 `𝒪_E := ⋃_{(n, m, k) ∈ ℕ³} 𝒲_{n, m, k}` について、任意の `p ∈ E` と `W ∈ τ`（`p ∈ W`）に対し `p ∈ E_{n, m}` なる `(n, m)` をとると `p ∈ W ∩ V_{n, m, p} ∈ τ` よりある `k ∈ ℕ` と `U ∈ 𝒰_{p, k}` で `p ∈ U ⊆ W ∩ V_{n, m, p}` となり `U ∈ 𝒲_{n, m, k} ⊆ 𝒪_E` を得る。よってステップ 2 より `Proj.IsM1(X)` が成り立つ。\n5. （(2) の証明）：`(E, τ_E)` が `σ`-局所有限な閉ネットワーク `ℳ = ⋃_{r ∈ ℕ} ℳ_r` を持ち、各 `D ∈ ℳ` が `X` で `σ`-CP 開外開基 `𝒪_D = ⋃_{m ∈ ℕ} 𝒪_{D, m} ⊆ τ` を持つとする（可算閉ネットワーク `{F_r : r ∈ ℕ}` の場合も `ℳ_r := {F_r}` として `σ`-局所有限に含まれる）。各 `r ∈ ℕ` に対し、`E` は `X` で閉集合かつ `ℳ_r` は `E` で局所有限な閉族であるため、`ℳ_r` は `X` においても局所有限な閉集合族である（実際、各 `D ∈ ℳ_r` は `E` で閉ゆえ `X` で閉であり、任意の `z ∈ X` に対し `z ∉ E` なら `X ∖ E ∈ τ` がどの `D ∈ ℳ_r` とも交わらず、`z ∈ E` なら有限個の `D ∈ ℳ_r` としか交わらない `τ_E`-開集合 `Q_z ∩ E` に対し `Q_z ∈ τ` が有限個の `D` としか交わらない）。そこで `[L-0025]`(b) を `ℳ_r` に適用し（`ℳ_r = ∅` なら空族）、`X` で局所有限な開集合族 `{V_{r, D} : D ∈ ℳ_r} ⊆ τ`（`∀ D ∈ ℳ_r, D ⊆ V_{r, D}`）をとる。選択公理により各 `D ∈ ℳ_r` に `𝒪_D = ⋃_{m ∈ ℕ} 𝒪_{D, m}` を固定し、各 `(r, m) ∈ ℕ × ℕ` に対し `𝒲_{r, m} := ⋃_{D ∈ ℳ_r} {U ∈ 𝒪_{D, m} : U ⊆ V_{r, D}} ⊆ τ` とおく。任意の部分族 `𝒜 ⊆ 𝒲_{r, m}`（`𝒜 ≠ ∅`）に対し、各 `D ∈ ℳ_r` で `𝒜_D := {U ∈ 𝒜 : U ⊆ V_{r, D}, U ∈ 𝒪_{D, m}}`、`S_D := ⋃ 𝒜_D ⊆ V_{r, D}` とおけば `⋃ 𝒜 = ⋃_{D ∈ ℳ_r} S_D` である。任意の `z ∈ cl_X(⋃ 𝒜)` に対し `{V_{r, D} : D ∈ ℳ_r}` の局所有限性より `A_z := {D ∈ ℳ_r : O_z ∩ V_{r, D} ≠ ∅}` が有限となる開近傍 `O_z ∈ τ` をとると、`O_z ∩ ⋃_{D ∉ A_z} S_D = ∅` ゆえ `A_z ≠ ∅` かつ `z ∈ cl_X(⋃_{D ∈ A_z} S_D) = ⋃_{D ∈ A_z} cl_X(S_D)` となり、ある `D₀ ∈ A_z` で `z ∈ cl_X(S_{D₀}) = ⋃_{U ∈ 𝒜_{D₀}} cl_X(U) ⊆ ⋃_{U ∈ 𝒜} cl_X(U)` を得る。よって各 `𝒲_{r, m}` は `X` の CP 開族である。任意の `p ∈ E` と `W ∈ τ`（`p ∈ W`）に対し `p ∈ W ∩ E ∈ τ_E` ゆえある `r ∈ ℕ` と `D ∈ ℳ_r` で `p ∈ D ⊆ W ∩ E ⊆ W` となり、`D ⊆ W ∩ V_{r, D} ∈ τ` よりある `m ∈ ℕ` と `U ∈ 𝒪_{D, m}` で `D ⊆ U ⊆ W ∩ V_{r, D}` すなわち `p ∈ U ⊆ W` かつ `U ∈ 𝒲_{r, m}` を得る。`ℕ × ℕ ≅ ℕ` で平坦化すれば `𝒪_E` を得て、ステップ 2 より `Proj.IsM1(X)` が成り立つ。\n6. （(3) の証明）：まずステップ 3–5 により、(1) または (2) を満たす任意の閉集合 `E' ⊆ X` に対しては、`X` の `σ`-CP 開族 `𝒪_{E'} ⊆ τ` であって任意の `p ∈ E'` と `W ∈ τ`（`p ∈ W`）に対し `p ∈ U ⊆ W` なる `U ∈ 𝒪_{E'}` を含むものが構成できる（ここで、ステップ 3–5 における `𝒪_E` の構成自体は `X` の `M₃` 性と `E'` の閉性・条件 (1) または (2) のみを用い、`(X ∖ E', τ_{X ∖ E'})` の `M₁` 性には依らない）。よって可算和 `E = ⋃_{n ∈ ℕ} E_n` のときは、各 `n ∈ ℕ` に対し選択公理により対応する `σ`-CP 開族 `𝒪_n = ⋃_{k ∈ ℕ} 𝒪_{n, k} ⊆ τ` をとり、`ℕ × ℕ ≅ ℕ` で平坦化した `𝒪_E := ⋃_{n, k ∈ ℕ} 𝒪_{n, k}` が `E` の全点での `X` 開近傍基を与える。局所有限閉族和 `E = ⋃_{α ∈ A} E_α`（`A = ∅` なら `E = ∅` でステップ 2 により成立；以下 `A ≠ ∅`）のときは、`[L-0025]`(b) により局所有限な開集合族 `{V_α : α ∈ A} ⊆ τ`（`∀ α ∈ A, E_α ⊆ V_α`）をとり、各 `α ∈ A` で対応する `σ`-CP 開族 `𝒪_α = ⋃_{k ∈ ℕ} 𝒪_{α, k}` を選んで `𝒲_k := ⋃_{α ∈ A} {U ∈ 𝒪_{α, k} : U ⊆ V_α}` とおけば、ステップ 5 と同じ局所有限性議論により各 `𝒲_k` は `X` の CP 開族であり、`𝒪_E := ⋃_{k ∈ ℕ} 𝒲_k` が `E` の全点での `X` 開近傍基を与える。したがってステップ 2 より `Proj.IsM1(X)` が成り立つ。",
    "unverified_premises": [
      "選択公理（`Classical.choice` / 可算選択公理：ステップ 3 における `U_{p_F}` と `{D_{F, m}}` の選択、ステップ 4–6 における離散／局所有限開展開と `σ`-CP 族の選択、ならびに `[L-0022]`, `[L-0023]`, `[L-0024]`, `[L-0025]`, `[L-0107]`, `[L-0143]`, `[L-0146]` を経由）"
    ]
  },
  {
    "provisional_id": "C-R12-16",
    "statement": "1. （閉非 CP 領域の外部における閉 CP 族の局所開 CP 近似定理）：`(X, τ)` を `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）とし、`E ⊆ X` を閉集合（非可算・非コンパクト・非閉離散を許す）であって、すべての点 `x ∈ X ∖ E` が `X` において CP 開近傍基 `𝒰(x) ⊆ τ`（すなわち開集合からなる CP 族であって `∀ U ∈ 𝒰(x), x ∈ U` かつ `∀ O ∈ τ, (x ∈ O ⇒ ∃ U ∈ 𝒰(x), U ⊆ O)` を満たす族）を持つものとする（すなわち非 CP 点集合は閉集合 `E` 内に局在している）。このとき、`X` における任意の閉集合の CP 族 `ℬ ⊆ 𝒫(X)` と部分族 `ℬ_disj := {B ∈ ℬ : B ∩ E = ∅}` に対して、開集合の CP 族 `𝒪 ⊆ τ` が存在して次を満たす：任意の `B ∈ ℬ_disj` と任意の開集合 `O ∈ τ`（`B ⊆ O`）に対して、ある `U ∈ 𝒪` が存在して `int_X(B) ⊆ U ⊆ O` が成り立つ。\n2. （非疎閉を含む `E` 外閉集合の閉近傍基から開外開基への変換）：上記 (1) と同じ仮定の下で、`M ⊆ X ∖ E` を `X` の閉集合（`int_X(M) ≠ ∅` を許す）とする。もし `M` が `X` において CP 閉近傍基（resp. `σ`-CP 閉近傍基）を持つならば（すなわち閉集合からなる CP 族 `ℬ`、resp. `σ`-CP 族 `ℬ = ⋃_{k ∈ ℕ} ℬ_k` であって、`∀ B ∈ ℬ, M ⊆ int_X(B)` かつ `∀ O ∈ τ, (M ⊆ O ⇒ ∃ B ∈ ℬ, B ⊆ O)` を満たすものが存在するならば）、`M` は `X` において CP 開外開基（resp. `σ`-CP 開外開基）を持つ。",
    "hypotheses": [
      "`(X, τ)` は `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）、`E ⊆ X` は `X ∖ E` の全点が `X` で CP 開近傍基を持つ閉集合である。",
      "(1) では `ℬ ⊆ 𝒫(X)` は閉集合の CP 族、(2) では `M ⊆ X ∖ E` は CP（resp. `σ`-CP）閉近傍基を持つ `X` の閉集合である。"
    ],
    "depends_on": [
      "L-0002",
      "L-0004",
      "L-0005",
      "L-0007",
      "L-0013",
      "L-0024",
      "L-0053",
      "L-0073"
    ],
    "proof": "1. （(1) の証明：退化ケースと開部分空間 `Y := X ∖ E` への制限）：`X = ∅` のとき、および `E = X`（`X ≠ ∅`）のときは、いずれも `ℬ_disj ⊆ {∅}` であるから `𝒪 := {∅}` とおけば、`∅ ∈ τ` かつ `{∅}` は CP 開族であり、任意の `B ∈ ℬ_disj`（`B = ∅`）と `O ∈ τ` に対し `int_X(∅) = ∅ ⊆ ∅ ⊆ O` が成り立つ（`ℬ_disj = ∅` でも同様）。以下 `X ≠ ∅` かつ `Y := X ∖ E ≠ ∅` とする。`E` は閉集合ゆえ `Y ∈ τ` であり、`[L-0005]` より `(Y, τ_Y)` は `M₃` 空間である。また各 `x ∈ Y` に対し `𝒰'(x) := {U ∈ 𝒰(x) : U ⊆ Y} ⊆ τ_Y` とおくと、`Y ∈ τ` と `[L-0004]`(1) により `𝒰'(x)` は `(Y, τ_Y)` における `x` の CP 開近傍基をなし、かつ各 `U ∈ 𝒰'(x)` は `X` で開かつ `𝒰(x)` は `X` で CP 族である。ここで `ℬ_Y := ℬ_disj ∖ {∅} = {B ∈ ℬ : ∅ ≠ B ⊆ Y}` とおく。`ℬ_Y = ∅` のときは `ℬ_disj ⊆ {∅}` ゆえ `𝒪 := {∅}` で成立する。以下 `ℬ_Y ≠ ∅` とする。各 `B ∈ ℬ_Y` は `X` で閉かつ `B ⊆ Y` ゆえ `Y` でも閉集合であり、任意の部分族 `𝒜 ⊆ ℬ_Y` に対し `[L-0004]`(1) と `ℬ` の `X` での CP 性から `cl_Y(⋃_{B ∈ 𝒜} B) = cl_X(⋃_{B ∈ 𝒜} B) ∩ Y = (⋃_{B ∈ 𝒜} cl_X(B)) ∩ Y = ⋃_{B ∈ 𝒜} cl_Y(B)` となるため、`ℬ_Y` は `(Y, τ_Y)` における閉集合の CP 族である。\n2. （`[L-0073]`・`[L-0024]` の `Y` での適用）：`(Y, τ_Y)` と `ℬ_Y` に `[L-0073]` を適用し、各 `D_n ⊆ Y`（`n ∈ ℕ`）が `Y` で閉かつ離散であるような集合列 `{D_n}_{n ∈ ℕ}` であって `D := ⋃_{n ∈ ℕ} D_n` がすべての `B ∈ ℬ_Y` について `cl_Y(B ∩ D) = B` を満たすものをとる。各 `B ∈ ℬ_Y` は `X` で閉かつ `B ⊆ Y` ゆえ、`B = cl_Y(B ∩ D) = cl_X(B ∩ D) ∩ Y ⊆ cl_X(B ∩ D) ⊆ B` すなわち `cl_X(B ∩ D) = B` が成り立つ。また各 `n ∈ ℕ` で `D_n` が `Y` で閉かつ離散であり、`[L-0002]` より `Y` が `T₁` 空間であるため、`{{p} : p ∈ D_n}` は `Y` の離散閉集合族をなす。`[L-0024]` を `(Y, τ_Y)` に適用し（`D_n = ∅` なら空族）、`p ∈ V_n(p) ∈ τ_Y` を満たす `Y`-離散開集合族 `{V_n(p) : p ∈ D_n}` をとる（`Y ∈ τ` ゆえ各 `V_n(p) ∈ τ`）。\n3. （単調正規分離を組み込んだ開族 `𝒲` の構成）：`[L-0007]` より `(X, τ)` の閉層化写像 `G_X` を、`[L-0013]` より `(X, τ)` の単調正規分離作用素 `H_X` を固定する。各 `B ∈ ℬ_Y` に対し `E_B := X`（`E = ∅` のとき）、`E_B := H_X(B, E)`（`E ≠ ∅` のとき）とおく（`E ≠ ∅` なら `B ∩ E = ∅` ゆえ `[L-0013]`(i) より `B ⊆ E_B ⊆ cl_X(E_B) ⊆ X ∖ E = Y`）。ここで開集合族 `𝒲 ⊆ τ` を次のように定義する：`W ∈ 𝒲` とは、ある `B ∈ ℬ_Y` と、各 `n ∈ ℕ`・各 `p ∈ D_n ∩ B` に対する元 `U_{n, p} ∈ 𝒰'(p)`（`U_{n, p} ⊆ E_B ∩ G_X({p}, n) ∩ V_n(p)`）が存在して `W = ⋃_{n ∈ ℕ} ⋃_{p ∈ D_n ∩ B} U_{n, p}` と表されることである。このとき任意の `p ∈ B ∩ D` に対しある `n ∈ ℕ` で `p ∈ D_n ∩ B` かつ `p ∈ U_{n, p} ⊆ W` ゆえ `B ∩ D ⊆ W`、したがってステップ 2 より `B = cl_X(B ∩ D) ⊆ cl_X(W)` が成り立つ。\n4. （`𝒲` の `X` における CP 性）：任意の部分族 `𝒲' ⊆ 𝒲` をとる。`𝒲' = ∅` なら自明ゆえ `𝒲' ≠ ∅` とし、選択公理により各 `W ∈ 𝒲'` に表現 `(B_W, {U_{W, n, p}})` を `1` 組固定する。任意の `x ∈ cl_X(⋃_{W ∈ 𝒲'} W)` をとり、`F := ⋃_{W ∈ 𝒲'} B_W` とおく。`ℬ_Y ⊆ ℬ` は `X` の閉集合の CP 族ゆえ `F` は `X` で閉集合であり、`𝒲' ≠ ∅` かつ全 `B_W ∈ ℬ_Y` が非空かつ `Y` に含まれるため `∅ ≠ F ⊆ Y`（すなわち `F ∩ E = ∅`）である。場合 4a：`x ∈ F` のとき、ある `W₀ ∈ 𝒲'` で `x ∈ B_{W₀}` となり、ステップ 3 より `B_{W₀} ⊆ cl_X(W₀)` ゆえ `x ∈ cl_X(W₀)` である。場合 4b：`x ∉ F` のとき。まず `x ∈ Y` であることを確かめる：`E = ∅` なら `Y = X` より自明；`E ≠ ∅` なら、すべての `W ∈ 𝒲'` で `B_W ⊆ F` かつ `F ∩ E = ∅` ゆえ `[L-0013]`(ii) の単調性により `E_{B_W} = H_X(B_W, E) ⊆ H_X(F, E)` である。したがって `⋃_{W ∈ 𝒲'} W ⊆ H_X(F, E)` であり、`[L-0013]`(i) より `x ∈ cl_X(⋃_{W ∈ 𝒲'} W) ⊆ cl_X(H_X(F, E)) ⊆ X ∖ E = Y` となる。次に `x ∈ Y ∖ F` に対し、`[L-0007]`(4) よりある `n₀ ∈ ℕ` が存在して `x ∉ cl_X(⋃_{y ∈ F} G_X({y}, n₀))` が成り立つ。`[L-0007]`(1) より任意の `n ≥ n₀`、`W ∈ 𝒲'`、`p ∈ D_n ∩ B_W ⊆ F` に対して `U_{W, n, p} ⊆ G_X({p}, n) ⊆ G_X({p}, n₀) ⊆ ⋃_{y ∈ F} G_X({y}, n₀)` ゆえ、`A_{≥ n₀} := ⋃_{W ∈ 𝒲'} ⋃_{n ≥ n₀} ⋃_{p ∈ D_n ∩ B_W} U_{W, n, p}` は `x ∉ cl_X(A_{≥ n₀})` を満たす。ゆえに `n₀ ≥ 1` であり、有限和の閉包分配よりある `n < n₀` に対し `x ∈ cl_X(⋃_{p ∈ D_n} C_p)`（ここに `C_p := ⋃ {U_{W, n, p} : W ∈ 𝒲', p ∈ D_n ∩ B_W}`）が成り立つ。各 `C_p ⊆ V_n(p)` であり、`x ∈ Y` かつ `{V_n(p) : p ∈ D_n}` は `Y` の離散開族（`Y ∈ τ`）ゆえ、`x` の開近傍 `O_x ∈ τ_Y ⊆ τ` が高々 `1` 個の `p₀ ∈ D_n` についてしか `V_n(p)` と交わらない。もし該当 `p₀` がないか `x ∉ cl_X(C_{p₀})` ならば `O_x` または `O_x ∖ cl_X(C_{p₀})` が `⋃_{p ∈ D_n} C_p` と交わらず矛盾するため、ある `p₀ ∈ D_n` で `x ∈ cl_X(C_{p₀})` である。`{U_{W, n, p₀} : W ∈ 𝒲', p₀ ∈ D_n ∩ B_W} ⊆ 𝒰'(p₀) ⊆ 𝒰(p₀)` かつ `𝒰(p₀)` は `X` で CP 族ゆえ、ある `W₁ ∈ 𝒲'` で `x ∈ cl_X(U_{W₁, n, p₀}) ⊆ cl_X(W₁)` を得る。以上より `𝒲` は `X` の CP 開族である。\n5. （(1) の結論：正則閉内部への移行と包含検証）：各 `W ∈ 𝒲` は開集合ゆえ `cl_X(W) = cl_X(int_X(cl_X(W)))` は正則閉集合であり、`𝒲` の CP 性から `{cl_X(W) : W ∈ 𝒲}` も CP 閉族であるため、`[L-0053]`(a) より `{int_X(cl_X(W)) : W ∈ 𝒲}` は `X` の CP 開族である。よって `𝒪 := {∅} ∪ {int_X(cl_X(W)) : W ∈ 𝒲} ⊆ τ` も `X` の CP 開族である（空集合の追加は任意部分族の閉包和に影響しない）。いま任意の `B ∈ ℬ_disj` と任意の `O ∈ τ`（`B ⊆ O`）をとる。`B = ∅` なら `U := ∅ ∈ 𝒪` が `int_X(∅) = ∅ ⊆ U ⊆ O` を満たす。`B ≠ ∅`（よって `B ∈ ℬ_Y`）のとき、閉集合 `C := (X ∖ O) ∪ E` は `B ∩ C = ∅` を満たす。`C = ∅`（すなわち `O = X` かつ `E = ∅`）なら `O₁ := X` とおき、`C ≠ ∅` なら `O₁ := H_X(B, C) ∈ τ` とおく。すると常に `B ⊆ O₁ ⊆ cl_X(O₁) ⊆ X ∖ C ⊆ O` であり、かつ `E ⊆ C` と `[L-0013]`(ii)（`E = ∅` のときは `O₁ ⊆ X = E_B`）により `O₁ ⊆ E_B` が成り立つ。各 `n ∈ ℕ` と各 `p ∈ D_n ∩ B` に対し `p ∈ O₁ ∩ G_X({p}, n) ∩ V_n(p) ∈ τ`（かつ `O₁ ∩ V_n(p) ⊆ Y`）ゆえ、選択公理により `U_{n, p} ∈ 𝒰'(p)` を `U_{n, p} ⊆ O₁ ∩ G_X({p}, n) ∩ V_n(p) ⊆ E_B ∩ G_X({p}, n) ∩ V_n(p)` となるよう選び、`W := ⋃_{n ∈ ℕ} ⋃_{p ∈ D_n ∩ B} U_{n, p} ∈ 𝒲` とおく。すると `W ⊆ O₁` より `cl_X(W) ⊆ cl_X(O₁) ⊆ O`、かつステップ 3 より `B ⊆ cl_X(W)` ゆえ `int_X(B) ⊆ int_X(cl_X(W)) ⊆ cl_X(W) ⊆ O` となり、`U := int_X(cl_X(W)) ∈ 𝒪` が所望の条件を満たす。\n6. （(2) の証明）：`M = ∅`（`X = ∅` を含む）のときは `{∅}` が `M` の `1`-CP 開外開基である。`M ≠ ∅`（よって `Y = X ∖ E ≠ ∅`）とし、`M` の `σ`-CP 閉近傍基 `ℬ = ⋃_{k ∈ ℕ} ℬ_k` をとる（CP 閉近傍基 `ℬ` のときは `ℬ₀ := ℬ`、`k ≥ 1` で `ℬ_k := ∅` とおく）。各 `k ∈ ℕ` に対し `ℬ'_k := {B ∈ ℬ_k : B ∩ E = ∅}` とおくと、`ℬ'_k` は `ℬ_k` の部分族として `X` の CP 閉族であり `ℬ'_{k, disj} = ℬ'_k` である。また任意の `O ∈ τ`（`M ⊆ O`）に対し `M ⊆ O ∩ Y ∈ τ` ゆえある `k ∈ ℕ` と `B ∈ ℬ_k` で `M ⊆ int_X(B) ⊆ B ⊆ O ∩ Y`（よって `B ∈ ℬ'_k` かつ `B ⊆ O`）がとれる。各 `k ∈ ℕ` で `ℬ'_k` に (1) を適用して CP 開族 `𝒪_k ⊆ τ`（CP 閉近傍基のときは `k = 0` のみとって他は `∅`）を得て、`𝒪_{M, k} := {U ∈ 𝒪_k : M ⊆ U}`、`𝒪_M := ⋃_{k ∈ ℕ} 𝒪_{M, k}` とおく（CP 閉近傍基なら `𝒪_{M, 0}`）。`𝒪_M` の各元は `M` を含む開集合で `σ`-CP（resp. `1`-CP）であり、任意の `O ∈ τ`（`M ⊆ O`）に対し上の `B ∈ ℬ'_k` をとれば (1) より `U ∈ 𝒪_k` で `M ⊆ int_X(B) ⊆ U ⊆ O`（すなわち `U ∈ 𝒪_{M, k} ⊆ 𝒪_M`）が存在する。ゆえに `𝒪_M` は `M` の `σ`-CP（resp. `1`-CP）開外開基である。",
    "unverified_premises": [
      "選択公理（`Classical.choice` / 可算選択公理：ステップ 4 における各 `W ∈ 𝒲'` の表現選択、ステップ 5 における `U_{n, p}` の選択、ならびに `[L-0007]`, `[L-0013]`, `[L-0024]`, `[L-0073]` を経由）"
    ]
  }
]
```
