# 独立補題検証ワークパッケージ: batch5_C17_C19 (C-R12-17, C-R12-18, C-R12-19)

このファイルは Strategy C 探索ラウンド R12 の補題候補 `C-R12-17, C-R12-18, C-R12-19` を `mode: lemma` で独立検証するための自己完結資料パッケージです。
各補題候補を 1 件ずつ、草稿の文脈から切り離して厳密に検査し、最後に `3` 件分の JSON オブジェクトを `C-R12-17`, `C-R12-18`, `C-R12-19` のキーに格納した 1 つの JSON として出力してください。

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
各補題候補につき、次のスキーマに厳密に従う JSON オブジェクトを作成し、全体の出力は `C-R12-17`, `C-R12-18`, `C-R12-19` の順で `{ "C-R12-17": <verdict_json>, "C-R12-18": <verdict_json>, "C-R12-19": <verdict_json> }` 形式の 1 つの JSON オブジェクトのみを返してください。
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
    "id": "L-0108",
    "statement": "$(X, \\tau)$ を任意の $M_2$ 空間（`SPEC.md` §2.5）とし、$\\mathbb{N} := \\{0, 1, 2, \\dots\\}$、$\\infty \\notin \\mathbb{N}$ とする。台集合 $Z := (X \\times \\{\\infty\\}) \\cup (X \\times \\mathbb{N})$（互いに素な直和；$X = \\emptyset$ なら $Z = \\emptyset$）上に、各 $x \\in X$、$U \\in \\tau$（$x \\in U$）、$m \\in \\mathbb{N}$ に対して\n$$W(U, m) := (U \\times \\{\\infty\\}) \\cup \\bigcup_{k \\ge m} (U \\times \\{k\\})$$\nとおき、各点 $p \\in Z$ の基本近傍族を\n$$\\mathcal{N}(p) := \\begin{cases} \\{\\{(y, k)\\}\\} & (p = (y, k) \\in X \\times \\mathbb{N}), \\\\ \\{W(U, m) : x \\in U \\in \\tau,\\ m \\in \\mathbb{N}\\} & (p = (x, \\infty) \\in X \\times \\{\\infty\\}) \\end{cases}$$\nとして $\\tau_Z := \\{O \\subseteq Z : \\forall p \\in O,\\ \\exists B \\in \\mathcal{N}(p),\\ B \\subseteq O\\}$ と定める。このとき次が成り立つ：\n1. $\\tau_Z$ は $Z$ 上の有効な $T_3$ 位相を定め、写像 $\\iota : X \\to Z,\\ \\iota(x) := (x, \\infty)$ は像 $F := X \\times \\{\\infty\\}$ への位相同型写像である。さらに $F$ は $Z$ の疎閉部分集合（$Z$ で閉集合かつ $\\operatorname{int}_Z(F) = \\emptyset$）であり、補空間 $Z \\setminus F = X \\times \\mathbb{N}$ のすべての点は $Z$ の孤立点（$\\{(y, k)\\} \\in \\tau_Z$）である。\n2. $(Z, \\tau_Z)$ は $M_1$ 空間（`SPEC.md` §2.4 / `Proj.IsM1(Z)`；とくに `[L-0006]` より `Proj.IsM3(Z)`）である。",
    "hypotheses": [
      "$(X, \\tau)$ は任意の $M_2$ 空間である。"
    ],
    "depends_on": [
      "L-0006",
      "L-0107"
    ],
    "status": "非形式検証済み",
    "formal_status": "未着手"
  },
  {
    "id": "L-0127",
    "statement": "(1) 任意の $M_2$ 空間 $(X, \\tau)$（`SPEC.md` §2.5：$T_3$ 空間かつ $\\sigma$-閉包保存準基を持つ位相空間）は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3(X)`）である。(2) 任意の $T_3$ 空間 $(X, \\tau)$（`SPEC.md` §2.1：$T_1$ かつ正則）について、次の 2 条件は同値である：(a) $(X, \\tau)$ は $M_1$ 空間（`SPEC.md` §2.4 / `Proj.IsM1(X)`）である；(b) $(X, \\tau)$ は、すべての元 $W \\in \\mathcal{W}$ が正則閉集合（すなわち $W = \\overline{\\operatorname{int}(W)}$）であるような $\\sigma$-閉包保存（$\\sigma$-CP）準基 $\\mathcal{W} = \\bigcup_{n \\in \\mathbb{N}} \\mathcal{W}_n$ を持つ。(3) したがって ZFC において、正則閉集合からなる $\\sigma$-CP 準基を持たない $M_2$ 空間が存在することと、$\\exists (X, \\tau),\\ \\mathrm{Proj.IsM2}(X) \\land \\neg\\,\\mathrm{Proj.IsM1}(X)$ が成り立つことは同値であり（そのような空間は (1) より特に $\\mathrm{Proj.IsM3}(X) \\land \\neg\\,\\mathrm{Proj.IsM1}(X)$ を満たす）。",
    "hypotheses": [
      "(1) では $(X, \\tau)$ は任意の $M_2$ 空間、(2) では任意の $T_3$ 空間である。"
    ],
    "depends_on": [
      "L-0029",
      "L-0053",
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
    "id": "C-R12-14",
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
    ]
  },
  {
    "id": "C-R12-15",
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
    ]
  },
  {
    "id": "C-R12-16",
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
    ]
  },
  {
    "id": "C-R12-17",
    "statement": "1. （可算外・閉近傍基の `1`-CP 開外開基への無条件変換と `σ`-CP 開外開基の有限和保存）：`(X, τ)` を任意の位相空間とする。\n   - (a) 部分集合 `F ⊆ X` が `X` において可算な外開近傍基 `{W_k : k ∈ ℕ} ⊆ τ`（`∀ k, F ⊆ W_k` かつ `∀ O ∈ τ, (F ⊆ O ⇒ ∃ k, W_k ⊆ O)`）または可算な閉近傍基 `{B_k : k ∈ ℕ}`（各 `B_k` は閉集合で `∀ k, F ⊆ int_X(B_k)` かつ `∀ O ∈ τ, (F ⊆ O ⇒ ∃ k, B_k ⊆ O)`）を持つならば、`F` は `X` において `1`-CP 開外開基を持つ。\n   - (b) 有限個の部分集合 `F₀, …, F_{m-1} ⊆ X`（`m ≥ 1`）のそれぞれが `X` において `σ`-CP 開外開基を持つならば、和集合 `M := ⋃_{i=0}^{m-1} F_i` も `X` において `σ`-CP 開外開基を持つ。\n2. （全点 CP 仮定なしの直接 `M₁` 版 `[L-0144]`）：`(X, τ)` を `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）とし、`𝒩 = ⋃_{r ∈ ℕ} 𝒩_r` を `(X, τ)` の任意の `σ`-局所有限（とくに `σ`-離散）な閉ネットワーク（`[L-0035]` により少なくとも `1` つ存在する）とする。もしすべての `r ∈ ℕ` とすべての非空元 `D ∈ 𝒩_r ∖ {∅}` に対して、`D` が `X` において可算な外開近傍基、可算な閉近傍基、または `σ`-CP 開外開基を持つならば、`(X, τ)` は（全点第一可算性や全点 CP 開近傍基を仮定することなく）`M₁` 空間（`Proj.IsM1`）である。",
    "hypotheses": [
      "(1) では `(X, τ)` は任意の位相空間である。",
      "(2) では `(X, τ)` は `M₃` 空間であり、`𝒩` は各非空元が可算外／閉近傍基または `σ`-CP 開外開基を持つ `σ`-局所有限閉ネットワークである。"
    ],
    "depends_on": [
      "L-0033",
      "L-0035"
    ]
  },
  {
    "id": "C-R12-18",
    "statement": "`(X, τ)` を `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`；`[L-0146]` より `M₂` 空間）とし、`E_{¬CP} := {p ∈ X : p は X において CP 開近傍基を持たない}` とおく（`E_{¬CP}` は非可算・非閉・非閉離散であることを許す）。このとき次が成り立つ：\n1. （`1` 個の `σ`-CP 成分を許す可算閉和の外開基保存則：`[L-0032]`(a) の拡張）：閉集合 `F ⊆ X` が和集合 `F = C₀ ∪ ⋃_{k ∈ ℕ} F_k` として表され、`C₀ ⊆ X` が `X` において `σ`-CP 開外開基を持つ閉集合（とくに `[C-R12-17]`(1)(b) より、`σ`-CP 開外開基を持つ有限個の閉集合 `C_{0, 0}, …, C_{0, m-1}` の和であってもよい）であり、かつすべての `k ∈ ℕ` に対し `F_k ⊆ X` が `X` において `1`-CP 開外開基を持つ閉集合であるならば、`F` は `X` において `σ`-CP 開外開基を持つ。\n2. （非閉・非閉離散 `E_{¬CP}` 下の疎閉集合に対する閉層化切り分け外開基定理）：`M ⊆ X` を疎閉集合（閉集合かつ `int_X(M) = ∅`）とし、特異閉包交差を `K_M := M ∩ cl_X(E_{¬CP})`（`X` の閉集合）とおく。次の 2 条件がともに満たされるとする：\n   - (a) `K_M = ∅` かつ `M` が `X` で `σ`-CP 閉近傍基を持つか、あるいはある `[L-0007]` の閉層化写像 `G_X` が存在してすべての `k ∈ ℕ` に対し閉部分集合 `M_k := M ∖ G_X(K_M, k)` が `X` において `σ`-CP 閉近傍基を持つ（とくに `M` がコンパクト集合であるときは、`[L-0152]`(2) により任意の `G_X` に対してすべての `M_k` および `M` が `1`-CP 閉近傍基を持つためこの条件は自動的に成立する）；\n   - (b) `K_M` が閉集合の和 `K_M = C₀ ∪ ⋃_{j ∈ ℕ} D_j` として表され、`C₀ ⊆ X` は `X` で `σ`-CP 開外開基を持つ閉集合（`C₀ = ∅` を許す；たとえば `K_M ∩ E_{¬CP}` が有限集合であって各点 `p ∈ K_M ∩ E_{¬CP}` が `X` で `σ`-CP 開近傍基を持つ場合）であり、かつ各 `D_j ⊆ X`（`j ∈ ℕ`）は `X` で `1`-CP 開外開基を持つ閉集合（たとえば `D_j ⊆ X ∖ E_{¬CP}` が `X` の閉離散部分集合である場合、とくに `K_M ∖ C₀` が高々可算集合または `σ`-閉離散集合である場合を含む）である。\n   このとき `M` は `X` において `σ`-CP 開外開基を持つ（さらに `C₀ = ∅` かつ (a) の後者または `[L-0152]`(1) と `[L-0155]`(1) により `M` 自体が `1`-CP 開外開基を持つ場合は `1`-CP 開外開基を持つ）。\n3. （非閉・非閉離散 `E_{¬CP}` を持つ `M₃`（`= M₂`）空間に対する新たな `M₃ ⇒ M₁` 十分条件）：`(X, τ)` が次の (A), (B), (C) のいずれかを満たすならば、`(X, τ)` は `M₁` 空間（`Proj.IsM1(X)`）である：\n   - (A) `(X, τ)` のある `σ`-局所有限（とくに `[L-0035]` の `σ`-離散）閉ネットワーク `𝒩 = ⋃_{r ∈ ℕ} 𝒩_r` について、すべての `r ∈ ℕ` とすべての `N ∈ 𝒩_r` の疎閉境界 `M_N := Bd_X(N) = N ∖ int_X(N)` が (2) の仮定 (a), (b) を満たす（とくに、すべての `M_N` がコンパクト（または各 `M_N ∖ G_X(K_{M_N}, k)` が `σ`-CP 閉近傍基を持ち）であり、かつ各 `K_{M_N} := M_N ∩ cl_X(E_{¬CP})` について `K_{M_N} ∩ E_{¬CP}` が有限かつ各点が `X` で `σ`-CP 開近傍基を持ち、残余 `K_{M_N} ∖ E_{¬CP}` が `X` で高々可算または `σ`-閉離散である場合を含む；このとき `cl_X(E_{¬CP}) = X` かつ `cl_X(E_{¬CP} ∖ M_N) ∩ M_N ≠ ∅` であっても成立する）。\n   - (B) `(X, τ)` のある `σ`-局所有限閉ネットワーク `𝒩 = ⋃_{r ∈ ℕ} 𝒩_r` について、すべての `r ∈ ℕ` とすべての `N ∈ 𝒩_r` の疎閉境界 `M_N := Bd_X(N)` が有限個の閉集合の和 `M_N = ⋃_{s=0}^{l_N - 1} F_{N, s}`（`l_N ≥ 1`）と表され、各 `F_{N, s}` が次のいずれかを満たす：(i) `F_{N, s}` は、可算外／閉近傍基を持つ閉集合・`σ`-離散閉部分空間であって各点が `X` で `1`-CP 開近傍基を持つ閉集合・または `X` で `1`-CP 開外開基を持つ閉集合の可算和または局所有限和である；(ii) `F_{N, s}` は `X` で `σ`-CP 開外開基を持つ（たとえば各点で `σ`-CP 開近傍基を持つ有限点集合、あるいは `X ∖ E` 全点が `X` で CP 開近傍基を持つ閉集合 `E` に対し `F_{N, s} ⊆ X ∖ E` かつ `σ`-CP 閉近傍基を持つことで `[C-R12-16]`(2) から得る場合）；または (iii) `F_{N, s}` は (2) の仮定 (a), (b) を満たす。\n   - (C) 非閉であり得る `E_{¬CP}` がある閉集合 `E ⊆ X`（たとえば `E := cl_X(E_{¬CP})`）に含まれ、各点 `p ∈ E_{¬CP}` が `X` において `σ`-CP 開近傍基を持ちかつ `E` が `[C-R12-15]`(1)–(3) のいずれかを満たす（あるいは `E` が `[C-R12-15]`(2) または各成分が `[C-R12-15]`(2) 型／`σ`-CP 族型である `[C-R12-15]`(3) を満たす；とくに `E_{¬CP}` が非可算・非閉な `σ`-閉離散集合であって `cl_X(E_{¬CP})` が局所 `σ`-離散であり各 `p ∈ E_{¬CP}` が `σ`-CP 開近傍基を持つ場合を含む）。",
    "hypotheses": [
      "`(X, τ)` は `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）であり、(1)–(3) のそれぞれで上記の仮定を満たす。"
    ],
    "depends_on": [
      "L-0002",
      "L-0005",
      "L-0007",
      "L-0022",
      "L-0026",
      "L-0032",
      "L-0033",
      "L-0035",
      "L-0053",
      "L-0127",
      "L-0146",
      "L-0152",
      "L-0155",
      "C-R12-15",
      "C-R12-16",
      "C-R12-17"
    ]
  }
]
```

---
## 6. 検証対象の補題候補（3 件）
```json
[
  {
    "provisional_id": "C-R12-17",
    "statement": "1. （可算外・閉近傍基の `1`-CP 開外開基への無条件変換と `σ`-CP 開外開基の有限和保存）：`(X, τ)` を任意の位相空間とする。\n   - (a) 部分集合 `F ⊆ X` が `X` において可算な外開近傍基 `{W_k : k ∈ ℕ} ⊆ τ`（`∀ k, F ⊆ W_k` かつ `∀ O ∈ τ, (F ⊆ O ⇒ ∃ k, W_k ⊆ O)`）または可算な閉近傍基 `{B_k : k ∈ ℕ}`（各 `B_k` は閉集合で `∀ k, F ⊆ int_X(B_k)` かつ `∀ O ∈ τ, (F ⊆ O ⇒ ∃ k, B_k ⊆ O)`）を持つならば、`F` は `X` において `1`-CP 開外開基を持つ。\n   - (b) 有限個の部分集合 `F₀, …, F_{m-1} ⊆ X`（`m ≥ 1`）のそれぞれが `X` において `σ`-CP 開外開基を持つならば、和集合 `M := ⋃_{i=0}^{m-1} F_i` も `X` において `σ`-CP 開外開基を持つ。\n2. （全点 CP 仮定なしの直接 `M₁` 版 `[L-0144]`）：`(X, τ)` を `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）とし、`𝒩 = ⋃_{r ∈ ℕ} 𝒩_r` を `(X, τ)` の任意の `σ`-局所有限（とくに `σ`-離散）な閉ネットワーク（`[L-0035]` により少なくとも `1` つ存在する）とする。もしすべての `r ∈ ℕ` とすべての非空元 `D ∈ 𝒩_r ∖ {∅}` に対して、`D` が `X` において可算な外開近傍基、可算な閉近傍基、または `σ`-CP 開外開基を持つならば、`(X, τ)` は（全点第一可算性や全点 CP 開近傍基を仮定することなく）`M₁` 空間（`Proj.IsM1`）である。",
    "hypotheses": [
      "(1) では `(X, τ)` は任意の位相空間である。",
      "(2) では `(X, τ)` は `M₃` 空間であり、`𝒩` は各非空元が可算外／閉近傍基または `σ`-CP 開外開基を持つ `σ`-局所有限閉ネットワークである。"
    ],
    "depends_on": [
      "L-0033",
      "L-0035"
    ],
    "proof": "1. （(1)(a) の証明）：`X = ∅` なら `F = ∅` かつ `{∅}` が `1`-CP 開外開基をなす。以下 `X ≠ ∅` とする。もし `F` が可算な閉近傍基 `{B_k : k ∈ ℕ}` を持つならば、各 `k ∈ ℕ` に対し `W_k := int_X(B_k) ∈ τ` とおくと `F ⊆ W_k ⊆ B_k` であり、任意の `O ∈ τ`（`F ⊆ O`）に対しある `k ∈ ℕ` で `B_k ⊆ O` ゆえ `W_k ⊆ O` となる。したがっていずれの場合も `F` は可算な外開近傍基 `{W_k : k ∈ ℕ} ⊆ τ` を持つ。そこで各 `n ∈ ℕ` に対し `U_n := ⋂_{k=0}^n W_k ∈ τ` とおくと、`F ⊆ U_{n+1} ⊆ U_n ⊆ W_n` であり、任意の `O ∈ τ`（`F ⊆ O`）に対しある `n ∈ ℕ` で `F ⊆ U_n ⊆ W_n ⊆ O` が成り立つ。また任意の部分族 `𝒜' ⊆ {U_n : n ∈ ℕ}` について、`𝒜' = ∅` なら `cl_X(∅) = ∅` で自明であり、`𝒜' ≠ ∅` なら最小添字 `n₀ := min {n ∈ ℕ : U_n ∈ 𝒜'}` に対し `⋃ 𝒜' = U_{n₀}` ゆえ `cl_X(⋃ 𝒜') = cl_X(U_{n₀}) = ⋃_{U ∈ 𝒜'} cl_X(U)` が成り立つ。よって `{U_n : n ∈ ℕ}` は `F` の `1`-CP 開外開基である。\n2. （(1)(b) の証明）：`X = ∅` なら `{∅}` で成立する。`X ≠ ∅` とし、各 `i ∈ {0, …, m-1}` に対し `F_i` の `σ`-CP 開外開基 `𝒪_i = ⋃_{k ∈ ℕ} 𝒪_{i, k} ⊆ τ`（各 `𝒪_{i, k}` は CP 開族）をとる。各 `m`-組 `k = (k₀, …, k_{m-1}) ∈ ℕ^m` に対し `𝒰_k := {⋃_{i=0}^{m-1} U_i | ∀ i ∈ {0, …, m-1}, U_i ∈ 𝒪_{i, k_i}} ⊆ τ` と定める。`𝒰_k` の各元は `M = ⋃_{i=0}^{m-1} F_i` を含む開集合である。任意の `O ∈ τ`（`M ⊆ O`）に対し、各 `i` で `F_i ⊆ O` よりある `k_i ∈ ℕ` と `U_i ∈ 𝒪_{i, k_i}` で `F_i ⊆ U_i ⊆ O` となるものがとれ、`k := (k₀, …, k_{m-1}) ∈ ℕ^m` に対し `⋃_{i=0}^{m-1} U_i ∈ 𝒰_k` が `M ⊆ ⋃_{i=0}^{m-1} U_i ⊆ O` を満たす。さらに各 `𝒰_k` は CP 族である：任意の部分族 `𝒜' ⊆ 𝒰_k` に対し `𝒜' = ∅` なら自明、`𝒜' ≠ ∅` なら選択公理により各 `W ∈ 𝒜'` に表現 `W = ⋃_{i=0}^{m-1} U_{W, i}`（`U_{W, i} ∈ 𝒪_{i, k_i}`）を固定すると、有限和への閉包の分配律および各 `𝒪_{i, k_i}` の CP 性から `cl_X(⋃_{W ∈ 𝒜'} W) = cl_X(⋃_{i=0}^{m-1} ⋃_{W ∈ 𝒜'} U_{W, i}) = ⋃_{i=0}^{m-1} cl_X(⋃_{W ∈ 𝒜'} U_{W, i}) = ⋃_{i=0}^{m-1} ⋃_{W ∈ 𝒜'} cl_X(U_{W, i}) = ⋃_{W ∈ 𝒜'} ⋃_{i=0}^{m-1} cl_X(U_{W, i}) = ⋃_{W ∈ 𝒜'} cl_X(W)` が成り立つ。`ℕ^m` は可算（`ℕ` との全単射 `ψ : ℕ → ℕ^m` が存在）であるため、`⋃_{n ∈ ℕ} 𝒰_{ψ(n)}` は `M` の `σ`-CP 開外開基をなす。\n3. （(2) の証明）：`X = ∅` なら自明に `Proj.IsM1(X)` である。`X ≠ ∅` とする。空集合 `D = ∅` に対しては `{∅}` が `1`-CP（とくに `σ`-CP）開外開基をなす。任意の非空元 `D ∈ 𝒩_r ∖ {∅}` に対しては、仮定と (1)(a) により `D` は `X` において `σ`-CP 開外開基を持つ。したがって `σ`-局所有限閉ネットワーク `𝒩 = ⋃_{r ∈ ℕ} 𝒩_r` のすべての元 `D ∈ 𝒩` が `X` で `σ`-CP 開外開基を持つため、`[L-0033]`(2) を直接適用して `(X, τ)` は `M₁` 空間（`Proj.IsM1`）である。",
    "unverified_premises": [
      "選択公理（`Classical.choice` / 可算選択公理：手順 2 における表現 `{U_{W, i}}` の選択、ならびに `[L-0033]`, `[L-0035]` を経由）"
    ]
  },
  {
    "provisional_id": "C-R12-18",
    "statement": "`(X, τ)` を `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`；`[L-0146]` より `M₂` 空間）とし、`E_{¬CP} := {p ∈ X : p は X において CP 開近傍基を持たない}` とおく（`E_{¬CP}` は非可算・非閉・非閉離散であることを許す）。このとき次が成り立つ：\n1. （`1` 個の `σ`-CP 成分を許す可算閉和の外開基保存則：`[L-0032]`(a) の拡張）：閉集合 `F ⊆ X` が和集合 `F = C₀ ∪ ⋃_{k ∈ ℕ} F_k` として表され、`C₀ ⊆ X` が `X` において `σ`-CP 開外開基を持つ閉集合（とくに `[C-R12-17]`(1)(b) より、`σ`-CP 開外開基を持つ有限個の閉集合 `C_{0, 0}, …, C_{0, m-1}` の和であってもよい）であり、かつすべての `k ∈ ℕ` に対し `F_k ⊆ X` が `X` において `1`-CP 開外開基を持つ閉集合であるならば、`F` は `X` において `σ`-CP 開外開基を持つ。\n2. （非閉・非閉離散 `E_{¬CP}` 下の疎閉集合に対する閉層化切り分け外開基定理）：`M ⊆ X` を疎閉集合（閉集合かつ `int_X(M) = ∅`）とし、特異閉包交差を `K_M := M ∩ cl_X(E_{¬CP})`（`X` の閉集合）とおく。次の 2 条件がともに満たされるとする：\n   - (a) `K_M = ∅` かつ `M` が `X` で `σ`-CP 閉近傍基を持つか、あるいはある `[L-0007]` の閉層化写像 `G_X` が存在してすべての `k ∈ ℕ` に対し閉部分集合 `M_k := M ∖ G_X(K_M, k)` が `X` において `σ`-CP 閉近傍基を持つ（とくに `M` がコンパクト集合であるときは、`[L-0152]`(2) により任意の `G_X` に対してすべての `M_k` および `M` が `1`-CP 閉近傍基を持つためこの条件は自動的に成立する）；\n   - (b) `K_M` が閉集合の和 `K_M = C₀ ∪ ⋃_{j ∈ ℕ} D_j` として表され、`C₀ ⊆ X` は `X` で `σ`-CP 開外開基を持つ閉集合（`C₀ = ∅` を許す；たとえば `K_M ∩ E_{¬CP}` が有限集合であって各点 `p ∈ K_M ∩ E_{¬CP}` が `X` で `σ`-CP 開近傍基を持つ場合）であり、かつ各 `D_j ⊆ X`（`j ∈ ℕ`）は `X` で `1`-CP 開外開基を持つ閉集合（たとえば `D_j ⊆ X ∖ E_{¬CP}` が `X` の閉離散部分集合である場合、とくに `K_M ∖ C₀` が高々可算集合または `σ`-閉離散集合である場合を含む）である。\n   このとき `M` は `X` において `σ`-CP 開外開基を持つ（さらに `C₀ = ∅` かつ (a) の後者または `[L-0152]`(1) と `[L-0155]`(1) により `M` 自体が `1`-CP 開外開基を持つ場合は `1`-CP 開外開基を持つ）。\n3. （非閉・非閉離散 `E_{¬CP}` を持つ `M₃`（`= M₂`）空間に対する新たな `M₃ ⇒ M₁` 十分条件）：`(X, τ)` が次の (A), (B), (C) のいずれかを満たすならば、`(X, τ)` は `M₁` 空間（`Proj.IsM1(X)`）である：\n   - (A) `(X, τ)` のある `σ`-局所有限（とくに `[L-0035]` の `σ`-離散）閉ネットワーク `𝒩 = ⋃_{r ∈ ℕ} 𝒩_r` について、すべての `r ∈ ℕ` とすべての `N ∈ 𝒩_r` の疎閉境界 `M_N := Bd_X(N) = N ∖ int_X(N)` が (2) の仮定 (a), (b) を満たす（とくに、すべての `M_N` がコンパクト（または各 `M_N ∖ G_X(K_{M_N}, k)` が `σ`-CP 閉近傍基を持ち）であり、かつ各 `K_{M_N} := M_N ∩ cl_X(E_{¬CP})` について `K_{M_N} ∩ E_{¬CP}` が有限かつ各点が `X` で `σ`-CP 開近傍基を持ち、残余 `K_{M_N} ∖ E_{¬CP}` が `X` で高々可算または `σ`-閉離散である場合を含む；このとき `cl_X(E_{¬CP}) = X` かつ `cl_X(E_{¬CP} ∖ M_N) ∩ M_N ≠ ∅` であっても成立する）。\n   - (B) `(X, τ)` のある `σ`-局所有限閉ネットワーク `𝒩 = ⋃_{r ∈ ℕ} 𝒩_r` について、すべての `r ∈ ℕ` とすべての `N ∈ 𝒩_r` の疎閉境界 `M_N := Bd_X(N)` が有限個の閉集合の和 `M_N = ⋃_{s=0}^{l_N - 1} F_{N, s}`（`l_N ≥ 1`）と表され、各 `F_{N, s}` が次のいずれかを満たす：(i) `F_{N, s}` は、可算外／閉近傍基を持つ閉集合・`σ`-離散閉部分空間であって各点が `X` で `1`-CP 開近傍基を持つ閉集合・または `X` で `1`-CP 開外開基を持つ閉集合の可算和または局所有限和である；(ii) `F_{N, s}` は `X` で `σ`-CP 開外開基を持つ（たとえば各点で `σ`-CP 開近傍基を持つ有限点集合、あるいは `X ∖ E` 全点が `X` で CP 開近傍基を持つ閉集合 `E` に対し `F_{N, s} ⊆ X ∖ E` かつ `σ`-CP 閉近傍基を持つことで `[C-R12-16]`(2) から得る場合）；または (iii) `F_{N, s}` は (2) の仮定 (a), (b) を満たす。\n   - (C) 非閉であり得る `E_{¬CP}` がある閉集合 `E ⊆ X`（たとえば `E := cl_X(E_{¬CP})`）に含まれ、各点 `p ∈ E_{¬CP}` が `X` において `σ`-CP 開近傍基を持ちかつ `E` が `[C-R12-15]`(1)–(3) のいずれかを満たす（あるいは `E` が `[C-R12-15]`(2) または各成分が `[C-R12-15]`(2) 型／`σ`-CP 族型である `[C-R12-15]`(3) を満たす；とくに `E_{¬CP}` が非可算・非閉な `σ`-閉離散集合であって `cl_X(E_{¬CP})` が局所 `σ`-離散であり各 `p ∈ E_{¬CP}` が `σ`-CP 開近傍基を持つ場合を含む）。",
    "hypotheses": [
      "`(X, τ)` は `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）であり、(1)–(3) のそれぞれで上記の仮定を満たす。"
    ],
    "depends_on": [
      "L-0002",
      "L-0005",
      "L-0007",
      "L-0022",
      "L-0026",
      "L-0032",
      "L-0033",
      "L-0035",
      "L-0053",
      "L-0127",
      "L-0146",
      "L-0152",
      "L-0155",
      "C-R12-15",
      "C-R12-16",
      "C-R12-17"
    ],
    "proof": "1. （(1) の証明）：`X = ∅` または `F = ∅` のときは `{∅}` が `1`-CP（とくに `σ`-CP）開外開基をなす。以下 `X ≠ ∅` かつ `F ≠ ∅` とする。仮定より `C₀` の `σ`-CP 開外開基 `𝒪_{C₀} = ⋃_{n ∈ ℕ} 𝒪_{C₀, n} ⊆ τ`（各 `𝒪_{C₀, n}` は CP 開族）と、各 `k ∈ ℕ` に対する `F_k` の `1`-CP 開外開基 `𝒪_{F_k} ⊆ τ` をとる。`[L-0007]` より `(X, τ)` の閉層化写像 `G` を固定する。各 `n ∈ ℕ` に対し、`𝒞_{n, 0} := {U ∈ 𝒪_{C₀, n} : U ⊆ G(F, 0)}`、`𝒞_{n, k+1} := {U ∈ 𝒪_{F_k} : U ⊆ G(F, k+1)}`（`k ∈ ℕ`）とおく。各 `𝒞_{n, j}`（`j ∈ ℕ`）は CP 開族の部分族ゆえ CP 開族であり、`[L-0007]`(1) によりすべての `U ∈ 𝒞_{n, j}` は `U ⊆ G(F, j)` を満たす。したがって `[L-0026]`(b) を適用すると、各 `n ∈ ℕ` に対して `𝒪_n := {⋃_{j ∈ ℕ} U_j | (∀ j ∈ ℕ, U_j ∈ 𝒞_{n, j}) ∧ F ⊆ ⋃_{j ∈ ℕ} U_j}` は CP 開族をなし、定義よりすべての `U ∈ 𝒪_n` は `F ⊆ U` を満たす。そこで `𝒪_F := ⋃_{n ∈ ℕ} 𝒪_n ⊆ τ` とおく。任意の開集合 `W ∈ τ`（`F ⊆ W`）をとると、`C₀ ⊆ F ⊆ W ∩ G(F, 0) ∈ τ` よりある `n ∈ ℕ` と `U₀ ∈ 𝒪_{C₀, n}` で `C₀ ⊆ U₀ ⊆ W ∩ G(F, 0)`（すなわち `U₀ ∈ 𝒞_{n, 0}`）がとれ、また各 `k ∈ ℕ` で `F_k ⊆ F ⊆ W ∩ G(F, k+1) ∈ τ` より `F_k ⊆ U_{k+1} ⊆ W ∩ G(F, k+1)` を満たす `U_{k+1} ∈ 𝒪_{F_k}`（すなわち `U_{k+1} ∈ 𝒞_{n, k+1}`）が選べる（選択公理）。すると `U := ⋃_{j ∈ ℕ} U_j` は `F = C₀ ∪ ⋃_{k ∈ ℕ} F_k ⊆ U ⊆ W` を満たすため `U ∈ 𝒪_n ⊆ 𝒪_F` である。ゆえに `𝒪_F` は `F` の `σ`-CP 開外開基である。なお `C₀` が `σ`-CP 開外開基を持つ有限個の閉集合 `C_{0, 0}, …, C_{0, m-1}`（`m ≥ 1`）の和である場合は、`[C-R12-17]`(1)(b) により `C₀` が `σ`-CP 開外開基を持つため同じ結論が従う。\n2. （(2) の証明：具体例の検証）：`X = ∅` または `M = ∅` のときは `{∅}` が `1`-CP 開外開基となる。以下 `X ≠ ∅` かつ `M ≠ ∅` とする。まず (b) の具体例を確認する：もし `K_M ∩ E_{¬CP}` が有限集合であって各点 `p ∈ K_M ∩ E_{¬CP}` が `σ`-CP 開近傍基を持つならば、`[L-0002]` より `C₀ := K_M ∩ E_{¬CP}` は閉集合であり、`C₀ = ∅` なら `{∅}`、`C₀ ≠ ∅` なら `[C-R12-17]`(1)(b) より `C₀` は `X` で `σ`-CP 開外開基を持つ。またもし `D_j ⊆ X ∖ E_{¬CP}` が `X` の閉離散部分集合であるならば、`[L-0002]` により `{{p} : p ∈ D_j}` は `X` の離散（とくに局所有限）閉集合族であり、各 `p ∈ D_j` は `X ∖ E_{¬CP}` に属するため `1`-CP 開外開基（CP 開近傍基）を持つから、`[L-0032]`(b) により `D_j` は `X` で `1`-CP 開外開基を持つ（とくに `K_M ∖ C₀` が高々可算なら単元集合および `∅` の可算和、`σ`-閉離散なら各閉離散層の和として (b) が成り立つ）。\n3. （(2) の証明：閉層化切り分け）：(a) の 2 場合に分けて `M` の開外開基を構成する。場合 (i)：`K_M = ∅` かつ `M` が `X` で `σ`-CP 閉近傍基を持つ場合。このとき `cl_X(E_{¬CP} ∖ M) ∩ M ⊆ cl_X(E_{¬CP}) ∩ M = K_M = ∅` であるから、`[L-0155]`(1)（および `1`-CP への昇格には `[L-0152]`(1)）により `M` は `X` で `1`-CP（とくに `σ`-CP）開外開基を持つ。場合 (ii)：ある `[L-0007]` の閉層化写像 `G_X` に対してすべての `k ∈ ℕ` で `M_k := M ∖ G_X(K_M, k)` が `X` で `σ`-CP 閉近傍基を持つ場合（なお `M` がコンパクトならば、`[L-0146]` より `M₂` 空間ゆえ `[L-0152]`(2) により、すべての閉部分集合 `M_k ⊆ M` がコンパクトかつ `1`-CP 閉近傍基を持つため、この条件が常に成り立つ）。各 `k ∈ ℕ` に対し `G_X(K_M, k) ∈ τ` ゆえ `M_k` は `X` で閉集合であり、`int_X(M_k) ⊆ int_X(M) = ∅` より疎閉集合である。さらに `[L-0007]`(1) より `K_M ⊆ G_X(K_M, k)` ゆえ `M_k ∩ K_M = ∅` であり、したがって `cl_X(E_{¬CP} ∖ M_k) ∩ M_k ⊆ cl_X(E_{¬CP}) ∩ M_k = (cl_X(E_{¬CP}) ∩ M) ∩ M_k = K_M ∩ M_k = ∅` が成り立つ。`[L-0152]`(1) により各 `M_k` は `X` で `1`-CP 閉近傍基を持ち、続いて `[L-0155]`(1) により各 `M_k` は `X` で `1`-CP 開外開基を持つ。一方 `[L-0007]`(3) より `⋂_{k ∈ ℕ} G_X(K_M, k) = K_M` であるため `⋃_{k ∈ ℕ} M_k = M ∖ K_M` となり、`M = K_M ∪ ⋃_{k ∈ ℕ} M_k = C₀ ∪ ⋃_{j ∈ ℕ} D_j ∪ ⋃_{k ∈ ℕ} M_k` を得る。全単射 `ψ : ℕ → ℕ ⊔ ℕ` を用いて `{D_j}_{j ∈ ℕ}` と `{M_k}_{k ∈ ℕ}` を単一の閉集合列 `{F_n}_{n ∈ ℕ}`（各 `F_n` は `X` で `1`-CP 開外開基を持つ）にまとめれば、(1) より `M` は `X` で `σ`-CP 開外開基を持つ（また `C₀ = ∅` ならば `[L-0032]`(a) により `M` は `1`-CP 開外開基を持つ）。\n4. （(3) の証明）：(A) の場合：(A) は `l_N = 1`、`F_{N, 0} = M_N` とおけば (B)-(iii) の特殊ケースであるため (B) に帰着される（(A) 末尾の括弧書きはステップ 2・3 より (2)(a),(b) が従うことによる）。(B) の場合：`X = ∅` なら空に `Proj.IsM1(X)` である。`X ≠ ∅` とし、任意の `r ∈ ℕ` と `N ∈ 𝒩_r` をとる。各成分 `F := F_{N, s}`（`0 ≤ s < l_N`）について：(i) の各構成閉集合 `C` は、可算外／閉近傍基なら `[C-R12-17]`(1)(a) より `1`-CP 開外開基を持ち、`σ`-離散かつ各点が `1`-CP 開近傍基なら `C = ∅` で `{∅}`、`C ≠ ∅` で `[L-0005]` と `[L-0022]`(1) より `C = ⋃_{n ∈ ℕ} D_n`（各 `D_n` は `X` で閉離散、`[L-0002]` より `{{p} : p ∈ D_n}` は離散閉族）として `[L-0032]`(b) と `[L-0032]`(a) より `1`-CP 開外開基を持つから、`[L-0032]`(a)（可算和）または `[L-0032]`(b)（局所有限和）により `F` は `1`-CP（とくに `σ`-CP）開外開基を持つ；(ii) の場合は仮定そのもの（有限点集合なら `F = ∅` で `{∅}`、`F ≠ ∅` で各 `{p}` に `[C-R12-17]`(1)(b) を適用、また `F ⊆ X ∖ E` の場合は `[C-R12-16]`(2) を適用）より `F` は `σ`-CP 開外開基を持つ；(iii) の場合は `F ⊆ M_N` より `int_X(F) ⊆ int_X(M_N) = ∅` ゆえ `F` が疎閉集合であり、(2) より `F` は `σ`-CP 開外開基を持つ。したがって `[C-R12-17]`(1)(b) により `M_N = ⋃_{s=0}^{l_N - 1} F_{N, s}` は `X` で `σ`-CP 開外開基を持ち、`[L-0053]`(b) により `N` も `X` で `σ`-CP 開外開基を持つ（`M_N = ∅` なら `{N}` が `1`-CP 開外開基）。よって `[L-0033]`(2) により `Proj.IsM1(X)` が成り立つ。(C) の場合：閉集合 `E ⊇ E_{¬CP}` に対し、`X ∖ E ⊆ X ∖ E_{¬CP}` のすべての点は `X` で CP 開近傍基を持つため、`[C-R12-15]` の冒頭条件（`X ∖ E` の全点が `X` で CP 開近傍基を持つならば `(X ∖ E, τ_{X ∖ E})` が `M₁` 空間であること）により `(X ∖ E, τ_{X ∖ E})` は `M₁` 空間である。また `E ∖ E_{¬CP}` のすべての点は `X` で CP（とくに `σ`-CP）開近傍基を持つため、各 `p ∈ E_{¬CP}` が `σ`-CP 開近傍基を持てば `E` の全点が `σ`-CP 開近傍基を持つ。したがって `[C-R12-15]`(1)–(3) の該当条件を適用して `Proj.IsM1(X)` を得る（なお `[L-0127]`(1) と `[L-0146]` により `M₃` と `M₂` は同値である）。",
    "unverified_premises": [
      "`[C-R12-15]`（同一ラウンド R12 補題候補：局所 `σ`-離散／閉網付き閉特異点定理）",
      "`[C-R12-16]`（同一ラウンド R12 補題候補：`E` 外閉集合の閉近傍基から開外開基への変換）",
      "`[C-R12-17]`（同一ラウンド R12 補題候補：可算近傍基の `1`-CP 化と有限和保存）",
      "選択公理（`Classical.choice` / 可算選択公理：ステップ 1 における各 `W` に対する `{U_j}` の選択、ステップ 3–4 における開外開基および分解の選択、ならびに `[L-0007]`, `[L-0032]`, `[L-0033]`, `[L-0035]`, `[L-0146]`, `[L-0152]`, `[L-0155]`, `[C-R12-15]`, `[C-R12-16]`, `[C-R12-17]` を経由）"
    ]
  },
  {
    "provisional_id": "C-R12-19",
    "statement": "1. （`SPEC.md` §5 副目標 4：一般 `T₃` 空間における `M₁` 性の `6` 条件同値特徴付け）：`(X, τ)` を任意の `T₃` 空間（`SPEC.md` §2.1：`T₁` かつ正則）とする。このとき、ZFC において次の `6` 条件は互いに同値である：\n   - (i) `(X, τ)` は `M₁` 空間（`SPEC.md` §2.4 / `Proj.IsM1(X)`）である；\n   - (ii) `(X, τ)` は、すべての元 `U ∈ 𝒰` が正則開集合（`U = int_X(cl_X(U))`）であるような `σ`-CP 開基 `𝒰 = ⋃_{n ∈ ℕ} 𝒰_n` を持つ；\n   - (iii) `(X, τ)` は、すべての元 `W ∈ 𝒲` が正則閉集合（`W = cl_X(int_X(W))`）であるような `σ`-CP 準基 `𝒲 = ⋃_{n ∈ ℕ} 𝒲_n` を持つ（`[L-0127]`(2)）；\n   - (iv) `(X, τ)` は閉集合からなる `σ`-CP 準基 `𝒬 = ⋃_{n ∈ ℕ} 𝒬_n` および各 `n ∈ ℕ` に対する CP 開集合族 `𝒪_n ⊆ τ` を持ち、`∀ n ∈ ℕ, ∀ Q ∈ 𝒬_n, ∀ O ∈ τ, (Q ⊆ O ⇒ ∃ U ∈ 𝒪_n, int_X(Q) ⊆ U ⊆ O)` を満たす（`[L-0139]`(1)(b) の一般 `T₃` 空間版）；\n   - (v) `(X, τ)` は `M₃` 空間（`Proj.IsM3(X)`）であり、`[L-0146]` と `[L-0108]` により構成される孤立点補空間 `M₁` 拡大 `(Z_X, τ_{Z_X})`（`F_X := X × {∞} ≅ X` は疎閉部分集合、`Z_X ∖ F_X` の全点は孤立点）が、すべての元 `C ∈ 𝒞` について境界保存条件 `cl_{Z_X}(C) ∩ F_X ⊆ cl_{F_X}(C ∩ F_X)` を満たす `σ`-CP 開基 `𝒞` を持つ；\n   - (vi) `(X, τ)` は `M₃` 空間（`Proj.IsM3(X)`）であり、補空間 `Z ∖ F` の全点が `Z` で孤立点となるような任意の `M₂` 空間 `(Z, τ_Z)` と `(X, τ)` に同相な任意の閉部分空間 `F ⊆ Z` に対して、`(Z, τ_Z)` は `M₁` 空間であり、さらにすべての元 `O ∈ 𝒪` が境界保存条件 `cl_Z(O) ∩ F ⊆ cl_F(O ∩ F)` を満たしかつ `F` の全点における `Z` での開近傍基を与える `σ`-CP 開族 `𝒪 = ⋃_{n ∈ ℕ} 𝒪_n ⊆ τ_Z` を持つ。\n2. （`M₃` 空間における閉集合近傍基・疎閉境界外開基・ネットワーク統合特徴付け）：`(X, τ)` を `M₃` 空間（`Proj.IsM3(X)`）、`E_{¬CP} := {p ∈ X : p は X において CP 開近傍基を持たない}` とする。\n   - (a) 任意の閉集合 `M ⊆ X` に対し、次の `4` 条件 (1)–(4) は互いに同値であり、さらに (5) `⇒` (6) `⇒` (2) が無条件に成り立つ：(1) `M` は `X` において `1`-CP 閉近傍基を持つ；(2) `M` は `X` において `σ`-CP 閉近傍基を持つ；(3) `X ∖ M` 上に `[L-0105]`(B) の単一の推移的開近傍割当 `W : X ∖ M → τ` が存在する；(4) `X ∖ M` 上に `[L-0105]`(B) の推移的開近傍割当列 `{W_n}_{n ∈ ℕ}` が存在する；(5) `M` は `X` において `1`-CP 開外開基を持つ；(6) `M` は `X` において `σ`-CP 開外開基を持つ。とくに、`M` が疎閉集合（`int_X(M) = ∅`）であって `cl_X(E_{¬CP} ∖ M) ∩ M = ∅` を満たすならば、上記 (1)–(6) の `6` 条件はすべて互いに同値である。\n   - (b) `(X, τ)` のある `σ`-局所有限閉ネットワーク `𝒩 = ⋃_{r ∈ ℕ} 𝒩_r`（たとえば `[L-0035]` の `σ`-離散閉ネットワーク）のすべての元 `N ∈ 𝒩` について、疎閉境界 `M_N := Bd_X(N)` が上記 (6)（すなわち `X` での `σ`-CP 開外開基の存在；たとえば `cl_X(E_{¬CP} ∖ M_N) ∩ M_N = ∅` かつ (1)–(4) のいずれか、あるいは `[C-R12-14]`(1) もしくは `[C-R12-18]`(2)）を満たすならば、`(X, τ)` は `M₁` 空間（`Proj.IsM1(X)`）である。\n3. （`M₁` 空間におけるコンパクト閉商・外開基の統合帰結）：`(X, τ)` が `M₁` 空間（`Proj.IsM1(X)`）であるならば、任意のコンパクト部分集合 `K ⊆ X` は `X` の閉集合であって上記 2(a) の (1)–(4) および (6) をすべて満たし（とくに `1`-CP 閉近傍基と `σ`-CP 開外開基をともに持ち）、かつ `K ≠ ∅` ならば閉商空間 `X / K` は `Proj.IsM1(X / K)` かつ `Proj.IsM3(X / K)` を満たす。",
    "hypotheses": [
      "(1) では `(X, τ)` は任意の `T₃` 空間である。",
      "(2) では `(X, τ)` は `M₃` 空間、`M ⊆ X` は閉集合（後半では疎閉かつ `cl_X(E_{¬CP} ∖ M) ∩ M = ∅`）である。",
      "(3) では `(X, τ)` は `M₁` 空間、`K ⊆ X` はコンパクト部分集合である。"
    ],
    "depends_on": [
      "L-0002",
      "L-0006",
      "L-0013",
      "L-0033",
      "L-0035",
      "L-0053",
      "L-0105",
      "L-0106",
      "L-0108",
      "L-0127",
      "L-0139",
      "L-0140",
      "L-0146",
      "L-0152",
      "L-0155",
      "C-R12-14",
      "C-R12-18"
    ],
    "proof": "1. （(1) の証明：`X = ∅` の確認）：`X = ∅` のとき：(i) 自己自身で `ℬ₀ := ∅` が `σ`-CP 開基をなし `Proj.IsM1(X)` が成立；(ii) `𝒰₀ := ∅` は空に正則開 `σ`-CP 開基；(iii) `𝒲₀ := ∅` は空に正則閉 `σ`-CP 準基；(iv) `𝒬₀ := ∅, 𝒪₀ := ∅` で空に成立；(v) `∅` は `Proj.IsM₃` であり、`[L-0108]` により `Z_∅ = ∅, F_∅ = ∅` となって `𝒞 := ∅` が空に境界保存条件を満たす；(vi) `∅` は `Proj.IsM₃` であり、任意の `M₂` 空間 `Z` に対し同相な閉部分空間 `F = ∅` は `Z ∖ F = Z` が離散かつ `T₃`（`M₂` 定義より）ゆえ、単元集合族 `{{z} : z ∈ Z}` が離散（よって CP）開基となり `Z` は `M₁`、さらに `𝒪₀ := ∅` が空に境界保存条件および `F = ∅` での開近傍基を与える。よって `X = ∅` で (i)–(vi) はすべて真ゆえ同値である。\n2. （(1) の証明：`X ≠ ∅` での (i) `⇔` (ii) `⇔` (iii) `⇔` (iv)）：(i) `⇒` (iii)：`[L-0127]`(2) より直ちに従う。(iii) `⇒` (ii)：(iii) の正則閉 `σ`-CP 準基 `𝒲 = ⋃_{n ∈ ℕ} 𝒲_n` に対し、各 `n ∈ ℕ` で `𝒰_n := {int_X(W) : W ∈ 𝒲_n} ⊆ τ` とおく。`[L-0053]`(a) により各 `𝒰_n` は CP 開族である。各 `U = int_X(W) ∈ 𝒰_n` に対し、`W` が正則閉ゆえ `cl_X(U) = cl_X(int_X(W)) = W` であり、よって `int_X(cl_X(U)) = int_X(W) = U`、すなわち `U` は正則開集合である。また任意の `x ∈ O ∈ τ` に対し準基性よりある `n ∈ ℕ` と `W ∈ 𝒲_n` で `x ∈ int_X(W) ⊆ W ⊆ O` となるため、`U := int_X(W) ∈ 𝒰_n` が `x ∈ U ⊆ O` を満たす。よって `⋃_{n ∈ ℕ} 𝒰_n` は正則開集合からなる `σ`-CP 開基である。(ii) `⇒` (i)：`SPEC.md` §2.4 の定義そのもの（前提より `(X, τ)` は `T₃` 空間）により従う。(iii) `⇒` (iv)：(iii) の `𝒲 = ⋃_{n ∈ ℕ} 𝒲_n` に対し `𝒬_n := 𝒲_n` および `𝒪_n := {int_X(W) : W ∈ 𝒲_n} ⊆ τ` とおく。`[L-0053]`(a) より各 `𝒪_n` は CP 開族であり、任意の `W ∈ 𝒬_n` と `O ∈ τ`（`W ⊆ O`）に対し `U := int_X(W) ∈ 𝒪_n` が `int_X(W) ⊆ U ⊆ W ⊆ O` を満たす。(iv) `⇒` (i)：`𝒪 := ⋃_{n ∈ ℕ} 𝒪_n ⊆ τ` は `σ`-CP 開族である。任意の `x ∈ O ∈ τ` に対し、`𝒬` の準基性よりある `n ∈ ℕ` と `Q ∈ 𝒬_n` で `x ∈ int_X(Q) ⊆ Q ⊆ O` となり、(iv) の近似条件よりある `U ∈ 𝒪_n ⊆ 𝒪` で `x ∈ int_X(Q) ⊆ U ⊆ O` が存在する。`(X, τ)` が `T₃` 空間であることから `Proj.IsM1(X)` が成り立つ。\n3. （(1) の証明：`X ≠ ∅` での (i) `⇒` (vi) `⇒` (v) `⇒` (i)）：(i) `⇒` (vi)：`Proj.IsM1(X)` と仮定すると `[L-0006]` より `Proj.IsM3(X)` である。補空間 `Z ∖ F` の全点が孤立点となる任意の `M₂` 空間 `(Z, τ_Z)` と、同相写像 `h : X → F` による閉部分空間 `F ⊆ Z`（部分空間位相 `τ_F`）をとる。`M₁` 性（`T₃` 性および `σ`-CP 開基）は位相同型写像で保たれるため（`X` の `σ`-CP 開基 `⋃_{n ∈ ℕ} ℬ_n` に対し `{h(B) : B ∈ ℬ_n}` は開基をなし、同相 `h` が和・閉包と可換なため CP である）、`(F, τ_F)` は `M₁` 空間である。よって `[L-0139]`(2)（(i) `⇒` (ii) および (i) `⇒` (iv)）により `(Z, τ_Z)` は `M₁` 空間であり、かつ所望の境界保存性と開近傍基性を満たす `σ`-CP 開族 `𝒪 = ⋃_{n ∈ ℕ} 𝒪_n ⊆ τ_Z` を持つ。(vi) `⇒` (v)：(vi) を仮定すると `Proj.IsM3(X)` であり、`[L-0146]` より `(X, τ)` は `M₂` 空間である。したがって `[L-0108]` により孤立点補空間 `Z_X ∖ F_X` を持つ `M₁` 拡大 `(Z_X, τ_{Z_X})`（`F_X := X × {∞} ≅ X` は閉部分空間）が構成でき、`SPEC.md` §2.4, §2.5 より開基は準基でもあるため `(Z_X, τ_{Z_X})` は `M₂` 空間である。(vi) を `(Z, F) := (Z_X, F_X)` に適用して得られる境界保存 `σ`-CP 開族 `𝒪` に対し、`[L-0139]`(2)（(iv) `⇒` (ii)）を適用すれば `(Z_X, τ_{Z_X})` は境界保存条件を満たす `σ`-CP 開基 `𝒞` を持つ。(v) `⇒` (i)：(v) を仮定すると `Proj.IsM3(X)` かつ `[L-0146]` より `(X, τ)` は `M₂` 空間であり、`[L-0108]` の `(Z_X, τ_{Z_X})` は `M₁` 空間ゆえ `M₂` 空間でもある。よって (v) の境界保存 `σ`-CP 開基 `𝒞` に対して `[L-0139]`(2)（(ii) `⇒` (i)）を適用すれば `(F_X, τ_{F_X})` は `M₁` 空間であり、`X ≅ F_X` より `(X, τ)` も `Proj.IsM1(X)` を満たす。\n4. （(2) の証明）：(2)(a)：`[L-0002]` より `(X, τ)` は `T₁` かつ正則、また `[L-0013]` より `(X, τ)` は正規 `T₁` 空間である。任意の閉集合 `M ⊆ X` に対し、`[L-0105]` より (1) `⇔` (3) および (2) `⇔` (4) が成り立ち、(1) `⇒` (2) は `ℬ_n := ∅`（`n ≥ 1`）で自明、また `[L-0152]`(1) より (2) `⇒` (1) が成り立つため (1)–(4) は互いに同値である。次に (5) `⇒` (6) は `𝒪_n := ∅`（`n ≥ 1`）で自明であり、(6) `⇒` (2) は正規 `T₁` 空間に対する `[L-0106]`(2) 前半より無条件に成り立つ。さらに `M` が疎閉集合かつ `cl_X(E_{¬CP} ∖ M) ∩ M = ∅` を満たすときは、`[L-0155]`(1)（`1`-CP 版）により (1) `⇒` (5) が成り立つため、(1)–(6) のすべてが互いに同値になる。(2)(b)：任意の `N ∈ 𝒩` に対し `M_N := Bd_X(N) = N ∖ int_X(N)` は疎閉集合であり（`[L-0053]`(b)）、仮定より `M_N` が `X` で `σ`-CP 開外開基を持つため `[L-0053]`(b) より `N` も `X` で `σ`-CP 開外開基を持つ（括弧内の各十分条件からはそれぞれ 2(a)、`[C-R12-14]`(1)、`[C-R12-18]`(2) により `M_N` の `σ`-CP 開外開基が得られる）。よって `[L-0033]`(2) により `Proj.IsM1(X)` が成り立つ。\n5. （(3) の証明）：`(X, τ)` を `M₁` 空間、`K ⊆ X` をコンパクト部分集合とする。`[L-0006]` より `Proj.IsM3(X)`、また `SPEC.md` §2.4 より開基は準基ゆえ `(X, τ)` は `M₂` 空間であり、かつ `T₃`（したがって `T₂`）空間であるため `K` は `X` の閉集合である。`[L-0152]`(2) により `K` は `X` で `1`-CP 閉近傍基を持つため 2(a) より (1)–(4) をすべて満たす。さらに `K = ∅` なら `{∅}` が `1`-CP（とくに `σ`-CP）開外開基をなし、`K ≠ ∅` なら `[L-0152]`(3) により `K` は `X` で `σ`-CP 開外開基（すなわち 2(a) の (6)）を持ち、かつ `Proj.IsM1(X / K) ∧ Proj.IsM3(X / K)` が成り立つ。",
    "unverified_premises": [
      "`[C-R12-14]`（同一ラウンド R12 補題候補：統合境界分解 `M₁` 十分条件；2(b) 括弧内例示のみ）",
      "`[C-R12-18]`（同一ラウンド R12 補題候補：閉層化切り分け外開基定理；2(b) 括弧内例示のみ）",
      "選択公理（`Classical.choice` / 可算選択公理：依存補題 `[L-0033]`, `[L-0035]`, `[L-0105]`, `[L-0108]`, `[L-0139]`, `[L-0140]`, `[L-0146]`, `[L-0152]`, `[L-0155]` を経由）"
    ]
  }
]
```
