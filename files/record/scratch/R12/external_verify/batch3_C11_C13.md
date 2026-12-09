# 独立補題検証ワークパッケージ: batch3_C11_C13 (C-R12-11, C-R12-12, C-R12-13)

このファイルは Strategy C 探索ラウンド R12 の補題候補 `C-R12-11, C-R12-12, C-R12-13` を `mode: lemma` で独立検証するための自己完結資料パッケージです。
各補題候補を 1 件ずつ、草稿の文脈から切り離して厳密に検査し、最後に `3` 件分の JSON オブジェクトを `C-R12-11`, `C-R12-12`, `C-R12-13` のキーに格納した 1 つの JSON として出力してください。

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
各補題候補につき、次のスキーマに厳密に従う JSON オブジェクトを作成し、全体の出力は `C-R12-11`, `C-R12-12`, `C-R12-13` の順で `{ "C-R12-11": <verdict_json>, "C-R12-12": <verdict_json>, "C-R12-13": <verdict_json> }` 形式の 1 つの JSON オブジェクトのみを返してください。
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
    "id": "L-0027",
    "statement": "$(X, \\tau)$ を $M_1$ 空間、$\\mathcal{B} = \\bigcup_{n \\in \\mathbb{N}} \\mathcal{B}_n$ をその $\\sigma$-閉包保存開基とし、$F \\subseteq X$ を任意の部分集合（部分空間位相 $\\tau_F$ を備える）とする。もしすべての $B \\in \\mathcal{B}$ が境界保存条件 $\\overline{B}^X \\cap F \\subseteq \\overline{B \\cap F}^F$ を満たすならば、部分空間 $(F, \\tau_F)$ も $M_1$ 空間である。特に、$M_1$ 空間の任意の開部分空間および任意の稠密部分空間は $M_1$ 空間である。",
    "hypotheses": [
      "$(X, \\tau)$ は $M_1$ 空間（SPEC.md §2.4 / Proj.IsM1）であり、$\\mathcal{B} = \\bigcup_{n \\in \\mathbb{N}} \\mathcal{B}_n$ はその $\\sigma$-閉包保存開基である。",
      "$F \\subseteq X$ は部分空間位相 $\\tau_F$ を備え、すべての $B \\in \\mathcal{B}$ について $\\overline{B}^X \\cap F \\subseteq \\overline{B \\cap F}^F$ が成り立つ。"
    ],
    "depends_on": [],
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
    "id": "L-0110",
    "statement": "$\\mathbb{N} := \\{0, 1, 2, \\dots\\}$、$\\mathbb{P} := \\mathbb{N}^{\\mathbb{N}}$、$2^\\omega := \\{0, 1\\}^{\\mathbb{N}}$ とし、$X \\in \\{\\mathbb{P}, 2^\\omega\\}$ には離散位相（$\\mathbb{N}$ または $\\{0, 1\\}$ 上の離散位相）の可算直積位相を入れる。$X = \\mathbb{P}$ に対して $\\Sigma_X := \\mathbb{N}$、$X = 2^\\omega$ に対して $\\Sigma_X := \\{0, 1\\}$ とおき、有限列集合 $\\Sigma_X^{<\\mathbb{N}} := \\bigcup_{n \\in \\mathbb{N}} \\Sigma_X^n$（長さ $|s| \\in \\mathbb{N}$、空列を $\\langle\\rangle$、連接を $s^\\frown t$）の各元 $s \\in \\Sigma_X^{<\\mathbb{N}}$ に対し基本円筒を $[s] := \\{x \\in X : \\forall i < |s|,\\ x(i) = s(i)\\}$、各 $x \\in X$ と $m \\in \\mathbb{N}$ に対し $x|_m := (x(0), \\dots, x(m-1)) \\in \\Sigma_X^m$（$x|_0 := \\langle\\rangle$）と記す。また $X$ 上の関数 $d_X : X \\times X \\to \\mathbb{R}$ を $d_X(x, x) := 0$、$x \\neq y$ のとき $d_X(x, y) := 2^{-\\min\\{i \\in \\mathbb{N} : x(i) \\neq y(i)\\}}$ と定める。さらに $\\mathcal{K}(X)$ を $X$ のコンパクト部分集合全体、$\\mathcal{I}_{\\mathrm{ctbl}}(X) := \\{K \\in \\mathcal{K}(X) : K \\text{ は高々可算}\\}$、$Q_0 := \\{s^\\frown 0^\\omega : s \\in \\mathbb{N}^{<\\mathbb{N}}\\} \\subseteq \\mathbb{P}$ とおく。$(X, \\mathcal{K}, Q)$ を次の 4 組のいずれかとする：(1) $(\\mathbb{P}, \\mathcal{K}(\\mathbb{P}), \\mathbb{P})$（`[L-0047]`）；(2) $(\\mathbb{P}, \\mathcal{I}_{\\mathrm{ctbl}}(\\mathbb{P}), \\mathbb{P})$（`[L-0048]`）；(3) $(2^\\omega, \\mathcal{I}_{\\mathrm{ctbl}}(2^\\omega), 2^\\omega)$（`[L-0048]`）；(4) $(\\mathbb{P}, \\mathcal{K}_P, P)$（`[L-0049]`；ここで $P \\subseteq \\mathbb{P} \\setminus Q_0$ は孤立点を持たない空でないコンパクト集合、$\\mathcal{K}_P := \\{K \\in \\mathcal{K}(\\mathbb{P}) : K \\cap P \\text{ は高々可算}\\}$）。このとき次が成り立つ：(a) $d_X$ は $X$ の直積位相を誘導する超距離であり、$Q$ は $d_X|_Q$ に関して空でない完備距離空間かつ孤立点を持たない。とくに $Q$ の任意の空でない開部分集合は $Q$ において非痩（non-meager）であり、かつ非可算である；(b) 任意の $L \\in \\mathcal{K}$ と任意の開集合 $U \\subseteq X$（$U \\cap Q \\neq \\emptyset$）に対して、ある基本円筒 $[s] \\subseteq X$（$s \\in \\Sigma_X^{<\\mathbb{N}}$）が存在して、$[s] \\subseteq U$、$[s] \\cap Q \\neq \\emptyset$、かつ $[s] \\cap L = \\emptyset$ を満たす。",
    "hypotheses": [
      "$(X, \\mathcal{K}, Q)$ は (1)–(4) のいずれかである（(4) では $P \\subseteq \\mathbb{P} \\setminus Q_0$ は孤立点を持たない空でないコンパクト集合）。"
    ],
    "depends_on": [
      "L-0047",
      "L-0048",
      "L-0049"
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
    "id": "C-R12-11",
    "statement": "`f : (Z, τ_Z) → (Y, τ_Y)` を位相空間の間の閉連続全射とする。\n1. （開かつ閉連続全射による `M₁`・`M₂`・`σ`-CP 開外開基の保存）：`f` がさらに開写像であるならば：(a) `Proj.IsM1(Z) ⇒ Proj.IsM1(Y)`；(b) `Z` が `M₂` 空間ならば `Y` も `M₂` 空間；(c) 閉集合 `M ⊆ Y` に対し `f^{-1}(M)` が `Z` で `σ`-CP（resp. `1`-CP）開外開基を持てば `M` も `Y` で `σ`-CP（resp. `1`-CP）開外開基を持つ。\n2. （繊維外部単射領域での `σ`-CP 開外開基の同値保存）：`Y_{≥ 2} := {y ∈ Y : |f^{-1}({y})| ≥ 2}` とおく。閉集合 `M ⊆ Y` が `Y_{≥ 2} ⊆ M` を満たすならば、`f^{-1}(M)` が `Z` で `σ`-CP（resp. `1`-CP）開外開基を持つことと、`M` が `Y` で `σ`-CP（resp. `1`-CP）開外開基を持つことは同値である。\n3. （閉離散非単元繊維集合を持つ `M₁` 空間の閉連続像における `M₁` 保存定理）：`Proj.IsM1(Z)` であり、`Y_{≥ 2}` が `Y` の閉かつ離散部分空間（とくに `Y_{≥ 2}` が有限集合である場合を含む）であって、すべての `y ∈ Y_{≥ 2}` に対して `f^{-1}({y})` が `Z` で `σ`-CP 開外開基を持つならば、`Proj.IsM1(Y)` である。とくに次の 3 つの場合はいずれも `Proj.IsM1(Y)` となる：\n   - (3a) （閉離散非単元繊維を持つ有限対一閉連続像）：`Proj.IsM1(Z)`、`f` が有限対一閉連続全射、かつ `Y_{≥ 2}` が `Y` で閉かつ離散（とくに有限集合）である場合；\n   - (3b) （`[L-0155]` 条件繊維を持つ閉離散縮約）：`Proj.IsM1(Z)`、`Y_{≥ 2}` が `Y` で閉かつ離散であり、すべての `y ∈ Y_{≥ 2}` で `F_y := f^{-1}({y})` に対して次のいずれかが成り立つ場合（ただし `E_{¬CP}(Z) := {z ∈ Z : z は Z で CP 開近傍基を持たない}`）：(i) `F_y` が `Z` で疎閉（`int_Z(F_y) = ∅`）かつ `cl_Z(E_{¬CP}(Z) ∖ F_y) ∩ F_y = ∅` かつ `F_y` が `Z` で `σ`-CP 閉近傍基を持つ（`[L-0155]`(1)）；(ii) 境界 `M_y := Bd_Z(F_y) = F_y ∖ int_Z(F_y)` が `cl_Z(E_{¬CP}(Z) ∖ M_y) ∩ M_y = ∅`（とくに `Z` の全点が `Z` で CP 開近傍基を持つなら `E_{¬CP}(Z) = ∅` より自動成立）を満たし、かつ `M_y` がコンパクトであるか、または `M₂` 空間 `Z`（`[L-0006]` と `[L-0146]`）の `[L-0129]`(1) による減少推移的開近傍割当列 `{V_n}_{n ∈ ℕ}` に対して `[L-0139]`(1)(a) の余コンパクト一様分離条件「`∀ K ⊆ Z ∖ M_y`（閉）, `∃ C ⊆ M_y`（コンパクト）, `∃ n₀ ∈ ℕ`, `(M_y ∖ C) ∩ cl_Z(⋃_{z ∈ K} (V_{n₀}(z) ∖ M_y)) = ∅`」を満たす；(iii) 開集合 `U₀ ∈ τ_Z`（`F_y ⊆ U₀`）が存在して `U₀ ∖ F_y` のすべての点が `Z` の孤立点である（`[L-0155]`(2)）；\n   - (3c) （離散閉集合族の同時商縮約）：`Proj.IsM1(Z)` であり `{M_α : α ∈ A}` が `Z` の離散閉集合族であってすべての `α ∈ A` で `M_α ≠ ∅` かつ各 `M_α` が `Z` で `σ`-CP 開外開基を持つ（とくに有限集合や (3b)(i)–(iii) を満たす場合；なお一部に `M_α = ∅` がある場合は対応する点を孤立 clopen 直和成分として分離することで `A_+ := {α ∈ A : M_α ≠ ∅}` の場合に帰着する）とき、各 `α ∈ A` に `p_α ∉ Z ∖ ⋃_{β ∈ A} M_β`（`α ≠ β ⇒ p_α ≠ p_β`）をとり、商集合 `Y_quot := (Z ∖ ⋃_{α ∈ A} M_α) ∪ {p_α : α ∈ A}` 上に商写像 `q : Z → Y_quot`（`z ∈ Z ∖ ⋃_{β ∈ A} M_β` で `q(z) := z`、`z ∈ M_α` で `q(z) := p_α`）によって商位相を入れた空間は `Proj.IsM1` である（`A = ∅` のときは `Y_quot = Z` として成り立つ）。",
    "hypotheses": [
      "`f : (Z, τ_Z) → (Y, τ_Y)` は閉連続全射であり、各部で開性・`Y_{≥ 2} ⊆ M`・`Proj.IsM1(Z)` と `Y_{≥ 2}` 条件、または (3c) の離散閉集合族の条件を仮定する。"
    ],
    "depends_on": [
      "L-0002",
      "L-0006",
      "L-0013",
      "L-0024",
      "L-0026",
      "L-0035",
      "L-0053",
      "L-0127",
      "L-0129",
      "L-0139",
      "L-0146",
      "L-0155"
    ]
  },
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
    "provisional_id": "C-R12-11",
    "statement": "`f : (Z, τ_Z) → (Y, τ_Y)` を位相空間の間の閉連続全射とする。\n1. （開かつ閉連続全射による `M₁`・`M₂`・`σ`-CP 開外開基の保存）：`f` がさらに開写像であるならば：(a) `Proj.IsM1(Z) ⇒ Proj.IsM1(Y)`；(b) `Z` が `M₂` 空間ならば `Y` も `M₂` 空間；(c) 閉集合 `M ⊆ Y` に対し `f^{-1}(M)` が `Z` で `σ`-CP（resp. `1`-CP）開外開基を持てば `M` も `Y` で `σ`-CP（resp. `1`-CP）開外開基を持つ。\n2. （繊維外部単射領域での `σ`-CP 開外開基の同値保存）：`Y_{≥ 2} := {y ∈ Y : |f^{-1}({y})| ≥ 2}` とおく。閉集合 `M ⊆ Y` が `Y_{≥ 2} ⊆ M` を満たすならば、`f^{-1}(M)` が `Z` で `σ`-CP（resp. `1`-CP）開外開基を持つことと、`M` が `Y` で `σ`-CP（resp. `1`-CP）開外開基を持つことは同値である。\n3. （閉離散非単元繊維集合を持つ `M₁` 空間の閉連続像における `M₁` 保存定理）：`Proj.IsM1(Z)` であり、`Y_{≥ 2}` が `Y` の閉かつ離散部分空間（とくに `Y_{≥ 2}` が有限集合である場合を含む）であって、すべての `y ∈ Y_{≥ 2}` に対して `f^{-1}({y})` が `Z` で `σ`-CP 開外開基を持つならば、`Proj.IsM1(Y)` である。とくに次の 3 つの場合はいずれも `Proj.IsM1(Y)` となる：\n   - (3a) （閉離散非単元繊維を持つ有限対一閉連続像）：`Proj.IsM1(Z)`、`f` が有限対一閉連続全射、かつ `Y_{≥ 2}` が `Y` で閉かつ離散（とくに有限集合）である場合；\n   - (3b) （`[L-0155]` 条件繊維を持つ閉離散縮約）：`Proj.IsM1(Z)`、`Y_{≥ 2}` が `Y` で閉かつ離散であり、すべての `y ∈ Y_{≥ 2}` で `F_y := f^{-1}({y})` に対して次のいずれかが成り立つ場合（ただし `E_{¬CP}(Z) := {z ∈ Z : z は Z で CP 開近傍基を持たない}`）：(i) `F_y` が `Z` で疎閉（`int_Z(F_y) = ∅`）かつ `cl_Z(E_{¬CP}(Z) ∖ F_y) ∩ F_y = ∅` かつ `F_y` が `Z` で `σ`-CP 閉近傍基を持つ（`[L-0155]`(1)）；(ii) 境界 `M_y := Bd_Z(F_y) = F_y ∖ int_Z(F_y)` が `cl_Z(E_{¬CP}(Z) ∖ M_y) ∩ M_y = ∅`（とくに `Z` の全点が `Z` で CP 開近傍基を持つなら `E_{¬CP}(Z) = ∅` より自動成立）を満たし、かつ `M_y` がコンパクトであるか、または `M₂` 空間 `Z`（`[L-0006]` と `[L-0146]`）の `[L-0129]`(1) による減少推移的開近傍割当列 `{V_n}_{n ∈ ℕ}` に対して `[L-0139]`(1)(a) の余コンパクト一様分離条件「`∀ K ⊆ Z ∖ M_y`（閉）, `∃ C ⊆ M_y`（コンパクト）, `∃ n₀ ∈ ℕ`, `(M_y ∖ C) ∩ cl_Z(⋃_{z ∈ K} (V_{n₀}(z) ∖ M_y)) = ∅`」を満たす；(iii) 開集合 `U₀ ∈ τ_Z`（`F_y ⊆ U₀`）が存在して `U₀ ∖ F_y` のすべての点が `Z` の孤立点である（`[L-0155]`(2)）；\n   - (3c) （離散閉集合族の同時商縮約）：`Proj.IsM1(Z)` であり `{M_α : α ∈ A}` が `Z` の離散閉集合族であってすべての `α ∈ A` で `M_α ≠ ∅` かつ各 `M_α` が `Z` で `σ`-CP 開外開基を持つ（とくに有限集合や (3b)(i)–(iii) を満たす場合；なお一部に `M_α = ∅` がある場合は対応する点を孤立 clopen 直和成分として分離することで `A_+ := {α ∈ A : M_α ≠ ∅}` の場合に帰着する）とき、各 `α ∈ A` に `p_α ∉ Z ∖ ⋃_{β ∈ A} M_β`（`α ≠ β ⇒ p_α ≠ p_β`）をとり、商集合 `Y_quot := (Z ∖ ⋃_{α ∈ A} M_α) ∪ {p_α : α ∈ A}` 上に商写像 `q : Z → Y_quot`（`z ∈ Z ∖ ⋃_{β ∈ A} M_β` で `q(z) := z`、`z ∈ M_α` で `q(z) := p_α`）によって商位相を入れた空間は `Proj.IsM1` である（`A = ∅` のときは `Y_quot = Z` として成り立つ）。",
    "hypotheses": [
      "`f : (Z, τ_Z) → (Y, τ_Y)` は閉連続全射であり、各部で開性・`Y_{≥ 2} ⊆ M`・`Proj.IsM1(Z)` と `Y_{≥ 2}` 条件、または (3c) の離散閉集合族の条件を仮定する。"
    ],
    "depends_on": [
      "L-0002",
      "L-0006",
      "L-0013",
      "L-0024",
      "L-0026",
      "L-0035",
      "L-0053",
      "L-0127",
      "L-0129",
      "L-0139",
      "L-0146",
      "L-0155"
    ],
    "proof": "1. （準備：閉連続全射の閉包公式・飽和核・`M₃` 保存）：任意の閉連続全射 `f : Z → Y` について、(i) 任意の `A ⊆ Z` に対し、`f` の閉性より `f(cl_Z(A))` は `f(A)` を含む閉集合ゆえ `cl_Y(f(A)) ⊆ f(cl_Z(A))` であり、逆に連続性より `f^{-1}(cl_Y(f(A)))` は `A` を含む閉集合ゆえ `cl_Z(A) ⊆ f^{-1}(cl_Y(f(A)))` すなわち `f(cl_Z(A)) ⊆ cl_Y(f(A))` である。全射性より `A := f^{-1}(B)`（`B ⊆ Y`）に適用して `cl_Y(B) = f(cl_Z(f^{-1}(B)))` を得る。(ii) 任意の `U ∈ τ_Z` に対し飽和核 `f^#(U) := Y ∖ f(Z ∖ U) = {y ∈ Y : f^{-1}({y}) ⊆ U}` は `f` の閉性より `τ_Y` に属し、`U₁ ⊆ U₂ ⇒ f^#(U₁) ⊆ f^#(U₂)`、`f^{-1}(f^#(U)) ⊆ U`、および全射性より任意の `B ⊆ Y` で `f^#(f^{-1}(B)) = B` を満たす。(iii) さらに `Proj.IsM3(Z)` ならば `Proj.IsM3(Y)` かつ `[L-0002]` より `Y` は `T₃` である：`Z = ∅` なら全射性より `Y = ∅` で自明。`Z ≠ ∅` なら、任意の `y ∈ Y` に `z ∈ f^{-1}({y})` をとれば `Z` の `T₁` 性と `f` の閉性より `{y} = f({z})` は閉ゆえ `Y` は `T₁` である。`[L-0013]` の単調正規作用素 `H_Z` により `Y` の互いに素な閉対 `(A, B)` に対し `H_Y(A, B) := f^#(H_Z(f^{-1}(A), f^{-1}(B))) ∈ τ_Y` とおくと、`A ⊆ H_Y(A, B)`、`cl_Y(H_Y(A, B)) = f(cl_Z(f^{-1}(H_Y(A, B)))) ⊆ f(cl_Z(H_Z(f^{-1}(A), f^{-1}(B)))) ⊆ f(Z ∖ f^{-1}(B)) = Y ∖ B`（全射性による）、および単調性が成り立つ。`[L-0035]` より `Z` の `σ`-離散閉ネットワーク `𝒩 = ⋃_{n ∈ ℕ} 𝒩_n` をとり `ℳ_n := {f(D) : D ∈ 𝒩_n}` とおくと、任意部分族 `ℳ' ⊆ ℳ_n` と `𝒩' := {D ∈ 𝒩_n : f(D) ∈ ℳ'}` に対し `𝒩_n` の離散閉性より `⋃ 𝒩'` は `Z` で閉（`z ∉ ⋃ 𝒩'` なら高々 1 個の `D₀ ∈ 𝒩_n` としか交わらない開近傍から `D₀` を除けばよい）ゆえ `cl_Y(⋃ ℳ') = f(cl_Z(⋃ 𝒩')) = f(⋃ 𝒩') = ⋃ ℳ' = ⋃_{M ∈ ℳ'} cl_Y(M)` であり、`ℳ := ⋃_{n ∈ ℕ} ℳ_n` は `Y` の `σ`-CP 閉ネットワークとなる。各 `W ∈ τ_Y` と `n ∈ ℕ` で `S_Y(W, n) := ⋃_{M ∈ ℳ_n, M ⊆ W} H_Y(M, Y ∖ W) ∈ τ_Y` とおくと、`M_{W, n} := ⋃_{M ∈ ℳ_n, M ⊆ W} M` が `ℳ_n` の CP 閉性より `W` 内の閉集合（空なら `∅`）となるため `cl_Y(S_Y(W, n)) ⊆ cl_Y(H_Y(M_{W, n}, Y ∖ W)) ⊆ W`、`W = ⋃_{n ∈ ℕ} S_Y(W, n)`、および単調性が成り立ち `Proj.IsM3(Y)` を得る。\n2. （(1) の証明）：任意の `Z` の CP 族 `𝒜 ⊆ 𝒫(Z)` に対し、`f(𝒜) := {f(A) : A ∈ 𝒜}` が `Y` で CP であることを示す：任意の部分族 `𝒞' ⊆ f(𝒜)` をとる（`𝒞' = ∅` なら `cl_Y(∅) = ∅` で自明）。`𝒞' ≠ ∅` とし、選択公理で各 `C ∈ 𝒞'` に `C = f(A_C)`（`A_C ∈ 𝒜`）となる `A_C` を固定すると、手順 1(i) と `𝒜` の CP 性より `cl_Y(⋃ 𝒞') = cl_Y(f(⋃_{C ∈ 𝒞'} A_C)) = f(cl_Z(⋃_{C ∈ 𝒞'} A_C)) = f(⋃_{C ∈ 𝒞'} cl_Z(A_C)) = ⋃_{C ∈ 𝒞'} f(cl_Z(A_C)) = ⋃_{C ∈ 𝒞'} cl_Y(C)` となる。よって `f` がさらに開写像であるとき：(a) `Proj.IsM1(Z)` なら `[L-0006]` と手順 1(iii) より `Y` は `T₃` であり、`Z` の `σ`-CP 開基 `ℬ = ⋃_{n ∈ ℕ} ℬ_n` に対し `f` の開性より各 `f(ℬ_n) ⊆ τ_Y` は CP 開族をなし、全射性より開基となるため `Proj.IsM1(Y)`。(b) `Z` が `M₂` 空間なら `[L-0127]`(1) と手順 1(iii) より `Y` は `T₃` であり、`Z` の `σ`-CP 準基 `ℬ = ⋃_{n ∈ ℕ} ℬ_n` に対し `y = f(z) ∈ W ∈ τ_Y` なら `z ∈ int_Z(B) ⊆ B ⊆ f^{-1}(W)` なる `B ∈ ℬ_n` をとれば `f` の開性より `f(int_Z(B)) ∈ τ_Y` ゆえ `y ∈ int_Y(f(B)) ⊆ f(B) ⊆ W` となり、`Y` は `M₂` 空間である。(c) 閉集合 `M ⊆ Y` と `f^{-1}(M)` の `σ`-CP（resp. `1`-CP）開外開基 `𝒰 = ⋃_{n ∈ ℕ} 𝒰_n`（`1`-CP なら `𝒰₀ = 𝒰`、`𝒰_n = ∅` for `n ≥ 1`）に対し、各 `f(𝒰_n) ⊆ τ_Y` は CP 開族であり、全射性より `M = f(f^{-1}(M)) ⊆ f(U)`、かつ `M ⊆ W ∈ τ_Y ⇒ f^{-1}(M) ⊆ f^{-1}(W) ∈ τ_Z ⇒ ∃ U ∈ 𝒰, f^{-1}(M) ⊆ U ⊆ f^{-1}(W) ⇒ M ⊆ f(U) ⊆ W` ゆえ `⋃_{n ∈ ℕ} f(𝒰_n)` は `M` の `σ`-CP（resp. `1`-CP）開外開基をなす。\n3. （(2) の証明）：閉集合 `M ⊆ Y` が `Y_{≥ 2} ⊆ M` を満たすとする。(a) `⇒` (b)：`f^{-1}(M)` が `Z` で `σ`-CP（resp. `1`-CP）開外開基 `𝒰 = ⋃_{n ∈ ℕ} 𝒰_n` を持つとする。任意の `U ∈ 𝒰_n` に対し `f^{-1}(M) ⊆ U` かつ `Y_{≥ 2} ⊆ M` ゆえ、`z ∈ f^{-1}(f(U))` ならばある `z' ∈ U` で `f(z) = f(z')` となり、`f(z) ∈ M` なら `z ∈ f^{-1}(M) ⊆ U`、`f(z) ∉ M` なら `f(z) ∉ Y_{≥ 2}` より `|f^{-1}({f(z)})| = 1` ゆえ `z = z' ∈ U` である。よって `f^{-1}(f(U)) = U ∈ τ_Z` であり、全射性より `f(U) = f^#(U) ∈ τ_Y`（手順 1(ii)）となる。手順 2 と同じく各 `f(𝒰_n)` は `Y` で CP 開族、かつ任意の `W ∈ τ_Y`（`M ⊆ W`）に対し `f^{-1}(M) ⊆ U ⊆ f^{-1}(W)` なる `U ∈ 𝒰_n` から `M ⊆ f(U) ⊆ W` を得るため、`M` は `Y` で `σ`-CP（resp. `1`-CP）開外開基を持つ。(b) `⇒` (a)：`M` が `Y` で `σ`-CP（resp. `1`-CP）開外開基 `𝒪 = ⋃_{n ∈ ℕ} 𝒪_n` を持つとし、`𝒰_n := {f^{-1}(O) : O ∈ 𝒪_n} ⊆ τ_Z` とおく。各 `n ∈ ℕ` で `𝒰_n` が `Z` の CP 開族であることを確認する：任意の部分族 `𝒰' ⊆ 𝒰_n` をとる。`𝒰' = ∅` なら `cl_Z(∅) = ∅ = ⋃_{U ∈ 𝒰'} cl_Z(U)` が成り立つ。`𝒰' ≠ ∅` のときは、選択公理により各 `U ∈ 𝒰'` に対し `U = f^{-1}(O_U)`（`O_U ∈ 𝒪_n`）を 1 つ固定し、`B := ⋃_{U ∈ 𝒰'} O_U ⊆ Y` とおく。`𝒰' ≠ ∅` より `Y_{≥ 2} ⊆ M ⊆ B` であるから、任意の `S ⊆ Z` で `f^{-1}(B) ⊆ S` を満たすものについて `f^{-1}(f(S)) = S` が成り立つ（実際 `z ∈ f^{-1}(f(S))` なら `f(z) ∈ B ⇒ z ∈ f^{-1}(B) ⊆ S`、`f(z) ∉ B ⇒ f(z) ∉ Y_{≥ 2}` より `f^{-1}({f(z)})` は単元集合ゆえ `z ∈ S`）。とくに `S = cl_Z(f^{-1}(B))` に手順 1(i) を適用して `cl_Z(f^{-1}(B)) = f^{-1}(f(cl_Z(f^{-1}(B)))) = f^{-1}(cl_Y(B))` を得る（各単元族 `{O_U}` にも同様に `cl_Z(f^{-1}(O_U)) = f^{-1}(cl_Y(O_U))` が成り立つ）。よって `𝒪_n` の CP 性より `cl_Z(⋃ 𝒰') = cl_Z(f^{-1}(B)) = f^{-1}(cl_Y(B)) = f^{-1}(⋃_{U ∈ 𝒰'} cl_Y(O_U)) = ⋃_{U ∈ 𝒰'} f^{-1}(cl_Y(O_U)) = ⋃_{U ∈ 𝒰'} cl_Z(U)` が成り立ち、`𝒰_n` は `Z` の CP 開族である。また任意の `V ∈ τ_Z`（`f^{-1}(M) ⊆ V`）に対し、`W := f^#(V) ∈ τ_Y`（手順 1(ii)）は `M ⊆ W` を満たすため、ある `n ∈ ℕ` と `O ∈ 𝒪_n` で `M ⊆ O ⊆ W` となり、`f^{-1}(M) ⊆ f^{-1}(O) ⊆ f^{-1}(f^#(V)) ⊆ V` を得る。よって `⋃_{n ∈ ℕ} 𝒰_n` は `f^{-1}(M)` の `σ`-CP（resp. `1`-CP）開外開基である。\n4. （(3) の証明）：`[L-0006]` と手順 1(iii) より `Y` は `Proj.IsM3(Y)` かつ `T₃`（とくに `T₁`）である。`Z = ∅` なら全射性より `Y = ∅` で自明；`Y_{≥ 2} = ∅` なら `f` は閉連続全単射すなわち位相同型写像ゆえ自明。以下 `Z ≠ ∅` かつ `Y_{≥ 2} ≠ ∅` とする（なお `Y_{≥ 2}` が有限集合なら、`T₁` 性より任意の部分集合が有限個の単元閉集合の和として閉集合であり、各 `y ∈ Y_{≥ 2}` で `Y ∖ (Y_{≥ 2} ∖ {y}) ∈ τ_Y` が `Y_{≥ 2}` との交わりを `{y}` に限るため、`Y_{≥ 2}` は `Y` で閉かつ離散である）。`Y_{≥ 2}` の閉離散性と `Y` の `T₁` 性より、`{{y} : y ∈ Y_{≥ 2}}` は `Y` の離散閉集合族（各 `z ∈ Y ∖ Y_{≥ 2}` には `Y ∖ Y_{≥ 2} ∈ τ_Y` が全 `{y}` と素であり、各 `z ∈ Y_{≥ 2}` には離散性より `O_z ∩ Y_{≥ 2} = {z}` なる `O_z ∈ τ_Y` が存在する）であり、各 `y ∈ Y_{≥ 2}` に対し `Y_{≥ 2} ∖ {y}` も `Y` で閉集合（`z ∉ Y_{≥ 2} ∖ {y}` が `z ∉ Y_{≥ 2}` なら `Y ∖ Y_{≥ 2}`、`z = y` なら `O_y` が交わらない）ゆえ `W'_y := Y ∖ (Y_{≥ 2} ∖ {y}) ∈ τ_Y` は `{y} ⊆ W'_y` かつ `W'_y ∩ Y_{≥ 2} = {y}` を満たす。よって `[L-0024]` を `{{y} : y ∈ Y_{≥ 2}}` と `{W'_y : y ∈ Y_{≥ 2}}` に適用し、`y ∈ W_y ⊆ W'_y`（ゆえに `W_y ∩ Y_{≥ 2} = {y}`）を満たす `Y`-離散開集合族 `{W_y : y ∈ Y_{≥ 2}} ⊆ τ_Y` をとる。各 `y ∈ Y_{≥ 2}` で `f^{-1}({y})` の `σ`-CP 開外開基 `𝒰^{(y)} = ⋃_{m ∈ ℕ} 𝒰^{(y)}_m` を選び、`𝒱^{(y)}_m := {f^#(U) : U ∈ 𝒰^{(y)}_m, U ⊆ f^{-1}(W_y)} ⊆ τ_Y` とおく。`U ∈ 𝒰^{(y)}_m`（`U ⊆ f^{-1}(W_y)`）は `f^{-1}({y}) ⊆ U` かつ `W_y ∩ Y_{≥ 2} = {y}` を満たすため `f^{-1}(f(U)) = U` すなわち `f^#(U) = f(U) ⊆ W_y` であり、手順 2 と同じ閉包公式により各 `𝒱^{(y)}_m` は `Y` の CP 開族（すべて `W_y` に含まれる）である。離散開族は局所有限ゆえ `[L-0026]`(a) により `𝒱_m := ⋃_{y ∈ Y_{≥ 2}} 𝒱^{(y)}_m ⊆ τ_Y` は `Y` の CP 開族であり、各 `y ∈ Y_{≥ 2}` と `y ∈ O ∈ τ_Y` に対し `f^{-1}({y}) ⊆ U ⊆ f^{-1}(O ∩ W_y)` なる `U ∈ 𝒰^{(y)}_m` をとれば `y ∈ f^#(U) ⊆ O` かつ `f^#(U) ∈ 𝒱_m` となる。一方、`Y₁ := Y ∖ Y_{≥ 2} ∈ τ_Y` と `Z₁ := f^{-1}(Y₁) ∈ τ_Z` について、`Z` の `σ`-CP 開基 `ℬ = ⋃_{n ∈ ℕ} ℬ_n` から `ℬ^{(1)}_n := {f(B) : B ∈ ℬ_n, B ⊆ Z₁}` とおくと、`Z₁` 上の `f`-飽和性より `f^{-1}(f(B)) = B` かつ `f(B) = f^#(B) ∈ τ_Y` であり、同様に各 `ℬ^{(1)}_n` は `Y` の CP 開族かつ `Y₁` の全点で開近傍基を与える。よって可算合併 `⋃_{m ∈ ℕ} 𝒱_m ∪ ⋃_{n ∈ ℕ} ℬ^{(1)}_n` を `ℕ` 添字列に平坦化した族が `Y` の `σ`-CP 開基をなし、`Proj.IsM1(Y)` が成り立つ。\n5. （(3a), (3b), (3c) の証明）：(3a) 手順 4 の通り `Y_{≥ 2}` が有限なら閉かつ離散である。また `M₁` 空間 `Z` の任意の有限部分集合 `F` について：`F = ∅` なら `{∅}` が `1`-CP 開外開基；`F ≠ ∅` なら単調和 `ℬ̃_m := ⋃_{n ≤ m} ℬ_n`（CP 開族）に対し有限非空和族 `ℬ̃_m^{fin} := {⋃ ℱ : ℱ ⊆ ℬ̃_m は空でない有限}` は有限和への閉包分配と `ℬ̃_m` の CP 性より CP 開族となるため、`𝒪_m := {U ∈ ℬ̃_m^{fin} : F ⊆ U}` により `F` は `Z` で `σ`-CP 開外開基を持ち、(3) が適用できる。(3b) 各 `y ∈ Y_{≥ 2}` に対し `F_y := f^{-1}({y})` は `Y` の `T₁` 性より `Z` で閉であり、`Proj.IsM1(Z)` より `Z` は `[L-0006]` から `Proj.IsM3(Z)` かつ `[L-0146]`（あるいは開基が準基となること）から `M₂` 空間、さらに `[L-0013]` より正規 `T₁` 空間である。(i) を満たすなら `[L-0155]`(1) より `F_y` は `σ`-CP 開外開基を持つ。(ii) を満たすなら、境界 `M_y := Bd_Z(F_y)` は `[L-0053]`(b) より疎閉集合、また `[L-0129]`(2)(a)（`M_y` がコンパクトの場合）または `[L-0139]`(1)(a)（余コンパクト一様分離の場合）より `M_y` は `Z` で `σ`-CP 閉近傍基を持つため、`[L-0155]`(1) より `M_y` は `σ`-CP 開外開基を持ち、`[L-0053]`(b) より `F_y` も `σ`-CP 開外開基を持つ。(iii) を満たすなら `[L-0155]`(2) より `F_y` は `1`-CP 開外開基を持つ。よって全 `y ∈ Y_{≥ 2}` で `F_y` が `σ`-CP 開外開基を持ち、(3) より `Proj.IsM1(Y)` である。(3c) `A = ∅` なら `Y_quot = Z` かつ `q = id_Z` で自明。`A ≠ ∅` とし、すべての `α ∈ A` で `M_α ≠ ∅`、`p_α ∉ Z ∖ ⋃_{β ∈ A} M_β`、および `α ≠ β ⇒ p_α ≠ p_β` とする。離散閉集合族 `{M_α : α ∈ A}` の各元は互いに素である（もし `z ∈ M_α ∩ M_β` なら高々 1 個の元としか交わらない開近傍 `O_z` の存在より `α = β`）ため、`q : Z → Y_quot` は well-defined な連続全射である。任意の部分集合 `S ⊆ A` に対し `⋃_{α ∈ S} M_α` は `Z` で閉である（`z ∉ ⋃_{α ∈ S} M_α` に対し高々 1 個の `α₀ ∈ A` の `M_{α₀}` としか交わらない開近傍 `O_z ∈ τ_Z` をとれば、`α₀ ∈ S` なら `O_z ∖ M_{α₀} ∈ τ_Z`、それ以外なら `O_z` が `⋃_{α ∈ S} M_α` と交わらない）。よって任意の閉集合 `F ⊆ Z` に対し `S_F := {α ∈ A : F ∩ M_α ≠ ∅}` とおくと `q^{-1}(q(F)) = F ∪ ⋃_{α ∈ S_F} M_α` は `Z` で閉集合となり、`q` は閉連続全射である。さらに `Y_{≥ 2} ⊆ {p_α : α ∈ A}` であり、任意の部分集合 `T ⊆ Y_{≥ 2}` に対し `q^{-1}(T) = ⋃_{p_α ∈ T} M_α` が `Z` で閉集合ゆえ `T` は `Y_quot` で閉集合となる。よって `Y_{≥ 2}` は `Y_quot` の閉かつ離散部分空間であり、すべての `y = p_α ∈ Y_{≥ 2}` で `q^{-1}({p_α}) = M_α` が `σ`-CP 開外開基を持つため (3) より `Proj.IsM1(Y_quot)` が成り立つ（なお一部に `M_α = ∅` がある場合は、`A₀ := {α ∈ A : M_α = ∅}` の各 `p_α` の逆像が空となるため `Y_quot ≅ Y_+ ⊔ A₀`（`Y_+` は `A_+ := A ∖ A₀` による商空間、`A₀` は離散空間）となり、各孤立 clopen 点 `{p_α}` の分離によりやはり `Proj.IsM1` を保つ）。",
    "unverified_premises": [
      "選択公理（`Classical.choice`：手順 2 での代表元 `A_C, O_U` の選択、手順 3 での `𝒰^{(y)}` と `{W_y}` の選択、手順 4(3a) での有限表現 `ℱ_U` の選択、ならびに依存補題経由）"
    ]
  },
  {
    "provisional_id": "C-R12-12",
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
    ],
    "proof": "1. （(1) の証明：局所化と `F_bad` の閉層化切り分け）：`X = ∅` または `M = ∅` のときは `{∅}` が `1`-CP 開外開基となり成立。以下 `X ≠ ∅` かつ `M ≠ ∅` とする（`M` がコンパクトなら `[L-0146]` と `[L-0129]`(2)(a) より以下の `ℬ` が存在する）。`M` の `σ`-CP 閉近傍基 `ℬ = ⋃_{m ∈ ℕ} ℬ_m` をとる。仮定の開集合 `U₀ ⊇ M` に対し、`U₀ = X` なら `V₀ := V₁ := X` とおき、`U₀ ⊊ X` なら `[L-0013]` の単調正規作用素 `H` により `V₀ := H(M, X ∖ U₀) ∈ τ`（`M ⊆ V₀ ⊆ cl_X(V₀) ⊆ U₀`）および `V₁ := H(M, X ∖ V₀) ∈ τ`（`M ⊆ V₁ ⊆ cl_X(V₁) ⊆ V₀`）とおく。`F_bad := cl_X(E_{¬CP} ∖ M)`、`F_loc := F_bad ∩ cl_X(V₁)` とおく。`(E_{¬CP} ∖ M) ∖ U₀ ⊆ X ∖ U₀` の閉包は `X ∖ U₀` に含まれ `cl_X(V₁) ⊆ U₀` と交わらないため、`F_loc ⊆ K = cl_X((E_{¬CP} ∖ M) ∩ U₀)` であり、閉部分集合として高々可算かつコンパクトである（空集合も許す）。各 `m ∈ ℕ` に対し `ℬ̃_m := {B ∈ ℬ_m : B ⊆ V₁}` とおけば、`ℬ̃ := ⋃_{m ∈ ℕ} ℬ̃_m` は依然として `M` の `σ`-CP 閉近傍基である。\n2. （(1) の証明：`U_k` 切り分けによる良い部分 `W^{good}` と悪い部分 `W^{bad}` の定義）：`U_good := X ∖ F_bad ∈ τ`、`Y := U_good ∖ M ∈ τ` とおく。各 `p ∈ Y` に対し `X` における CP 開近傍基 `𝒰(p) ⊆ τ` を選択公理で 1 つ固定し、また各 `q ∈ F_loc ⊆ K` に対し `X` における `σ`-CP 開近傍基 `𝒰^{bad}(q) = ⋃_{l ∈ ℕ} 𝒰^{bad}_{q, l} ⊆ τ` を 1 つ固定する（`F_loc = ∅` のときは空写像）。もし `Y ≠ ∅` ならば、`[L-0005]` と `[L-0004]`(1) より `(Y, τ_Y)` は `M₃` 空間かつ各 `ℬ̃_m|_Y := {B ∩ Y : B ∈ ℬ̃_m}` は `Y` の閉 CP 族（`B ⊆ V₁ ⇒ B ∩ Y = B ∖ (M ∪ F_bad)` は `Y` で閉）ゆえ、`[L-0073]` により `Y` で閉離散な集合列 `{E^{good}_{m, n}}_{n ∈ ℕ}`（`E^{good}_m := ⋃_{n ∈ ℕ} E^{good}_{m, n} ⊆ Y`）で全 `B ∈ ℬ̃_m` につき `cl_Y(B ∩ E^{good}_m) = B ∩ Y` となるものをとり、`[L-0002]` と `[L-0024]` より各 `m, n ∈ ℕ` で `Y`-離散開族 `{V_{m, n}(p) : p ∈ E^{good}_{m, n}}`（`p ∈ V_{m, n}(p) ∈ τ_Y ⊆ τ`）をとる（`Y = ∅` なら全 `m, n` で `E^{good}_{m, n} := ∅` とする）。ここで `[L-0007]` の閉層化写像 `G_X` を固定し、各 `k ∈ ℕ` に対し開集合 `U_k` を、`F_bad = ∅` なら `U_k := X`、`F_bad ≠ ∅` なら `U_k := X ∖ cl_X(G_X(F_bad, k)) ∈ τ` と定める。`F_bad ≠ ∅` のとき開集合 `G_X(F_bad, k)` は `U_k` と交わらないため `cl_X(U_k) ⊆ X ∖ G_X(F_bad, k) ⊆ U_good` であり、また `[L-0007]`(3) より `⋃_{k ∈ ℕ} U_k = X ∖ ⋂_{k ∈ ℕ} cl_X(G_X(F_bad, k)) = X ∖ F_bad = U_good` となるため、常に `cl_X(U_k) ⊆ U_good` かつ `⋃_{k ∈ ℕ} U_k = U_good` である。全単射 `φ : ℕ → ℕ × ℕ` を固定し、各 `r ∈ ℕ`（`φ(r) = (n, k)`）に対し `E_{m, r} := E^{good}_{m, n} ∩ U_k ⊆ Y ∩ U_k` および `V'_{m, r}(p) := V_{m, n}(p) ∩ U_k ∈ τ`（`p ∈ E_{m, r}`）とおけば、`⋃_{r ∈ ℕ} E_{m, r} = E^{good}_m` かつ `{V'_{m, r}(p) : p ∈ E_{m, r}}` は `Y` で離散開族である。次に高々可算集合 `F_loc` の有限部分集合 `S ⊆ F_loc` と有限関数 `f : S → ℕ` との組 `(S, f)` 全体の集合を `Λ` とおく（`S = ∅` のときは空関数 `f = ∅` として `(∅, ∅) ∈ Λ`；`F_loc` が高々可算ゆえ `Λ` は非空かつ高々可算である）。各 `(m, S, f) ∈ ℕ × Λ` に対し、開集合族 `𝒲_{m, S, f} ⊆ τ` を、ある `B ∈ ℬ̃_m`、各 `r ∈ ℕ, p ∈ E_{m, r} ∩ B` に対する `U_{r, p} ∈ 𝒰(p)`（`U_{r, p} ⊆ V₁ ∩ G_X({p}, r) ∩ V'_{m, r}(p)`）、および各 `q ∈ S` に対する `U^{bad}_q ∈ 𝒰^{bad}_{q, f(q)}`（`U^{bad}_q ⊆ V₁`）が存在し `B ∩ F_loc ⊆ ⋃_{q ∈ S} U^{bad}_q`（`S = ∅` なら `B ∩ F_loc = ∅`）を満たすときの和 `W = W^{good} ∪ W^{bad}`（ここに `W^{good} := ⋃_{r ∈ ℕ} ⋃_{p ∈ E_{m, r} ∩ B} U_{r, p}`、`W^{bad} := ⋃_{q ∈ S} U^{bad}_q`、`S = ∅` のときは `W^{bad} = ∅`）全体の族と定める。\n3. （(1) の証明：`cl_X(W) ⊇ B` と CP 性および開外開基の完成）：まず任意の `W ∈ 𝒲_{m, S, f}` と表現データ `B` に対し `B ⊆ cl_X(W)` が成り立つ：実際 `B ⊆ V₁` ゆえ `B = (B ∩ Y) ∪ (B ∩ F_loc) ∪ (B ∩ M)` であり、(i) `B ∩ Y = cl_Y(B ∩ E^{good}_m) ⊆ cl_X(W^{good}) ⊆ cl_X(W)`、(ii) `B ∩ F_loc ⊆ W^{bad} ⊆ cl_X(W)`、(iii) 任意の `z ∈ M ⊆ int_X(B)` とその任意の開近傍 `O_z ∈ τ` に対し、`M` の疎閉性より `(int_X(B) ∩ O_z) ∖ M ≠ ∅` であり、この空でない開集合は `Y ∪ F_loc`（`B ⊆ V₁` のため `F_bad ∩ B = F_loc ∩ B`）に含まれるため `O_z` は `B ∩ Y` または `B ∩ F_loc` のいずれかと必ず交わり、よって `z ∈ cl_X(B ∩ (Y ∪ F_loc)) ⊆ cl_X(W)` となる。次に `𝒲_{m, S, f}` の CP 性を示す：任意の部分族 `𝒲' ⊆ 𝒲_{m, S, f}`（`𝒲' = ∅` なら自明；以下 `𝒲' ≠ ∅`）と各 `W ∈ 𝒲'` の表現 `(B_W, W^{good}_W, W^{bad}_W, {U_{W, r, p}}, {U^{bad}_{W, q}}_{q ∈ S})` を固定し、`x ∈ cl_X(⋃_{W ∈ 𝒲'} W) = cl_X(⋃_{W ∈ 𝒲'} W^{good}_W) ∪ cl_X(⋃_{W ∈ 𝒲'} W^{bad}_W)` をとる。もし `x ∈ cl_X(⋃_{W ∈ 𝒲'} W^{bad}_W)` ならば（`S ≠ ∅`）、有限和と閉包の交換および各 `𝒰^{bad}_{q, f(q)}` の CP 性より、ある `q₀ ∈ S` と `W₀ ∈ 𝒲'` で `x ∈ cl_X(U^{bad}_{W₀, q₀}) ⊆ cl_X(W₀)` となる。もし `x ∈ cl_X(⋃_{W ∈ 𝒲'} W^{good}_W)` ならば：(a) `x ∈ F := ⋃_{W ∈ 𝒲'} B_W` ならある `W₀ ∈ 𝒲'` で `x ∈ B_{W₀} ⊆ cl_X(W₀)`；(b) `x ∉ F` なら `M ⊆ F` より `x ∉ M` であり、閉集合 `F`（`ℬ̃_m` の CP 性）に `[L-0007]`(4) を適用し `x ∉ cl_X(⋃_{y ∈ F} G_X({y}, r₀))` なる `r₀ ∈ ℕ` をとれば、`r ≥ r₀` の部分は閉包から除かれ、有限和の閉包分配よりある `r < r₀`（`φ(r) = (n, k)`）で `x ∈ cl_X(⋃_{p ∈ E_{m, r}} C_p)`（`C_p := ⋃ {U_{W, r, p} : W ∈ 𝒲', p ∈ E_{m, r} ∩ B_W} ⊆ V'_{m, r}(p) ⊆ U_k`）となる。ゆえに `x ∈ cl_X(U_k) ⊆ U_good` かつ `x ∉ M`、すなわち `x ∈ Y` となり、`{V'_{m, r}(p) : p ∈ E_{m, r}}` の `Y` での離散性と `𝒰(p₀)` の CP 性からある `W₁ ∈ 𝒲'` で `x ∈ cl_X(W₁)` となる。したがって各 `𝒲_{m, S, f}` は `X` で CP 開族である。このことから閉集合族 `{cl_X(W) : W ∈ 𝒲_{m, S, f}}` も `X` で CP であり、さらに各 `W ∈ 𝒲_{m, S, f}` が開集合であるため `W ⊆ int_X(cl_X(W)) ⊆ cl_X(W)` すなわち `cl_X(int_X(cl_X(W))) = cl_X(W)` となり各 `cl_X(W)` は正則閉集合である。よって `[L-0053]`(a) により `𝒪_{m, S, f} := {int_X(cl_X(W)) : W ∈ 𝒲_{m, S, f}} ⊆ τ` も CP 開族である。最後に任意の `O ∈ τ`（`M ⊆ O`）に対し、ある `m ∈ ℕ` と `B ∈ ℬ̃_m` で `M ⊆ int_X(B) ⊆ B ⊆ O ∩ V₁` をとり、`O = X` なら `O₁ := V₁`、`O ⊊ X` なら `O₁ := H(B, X ∖ O) ∩ V₁`（`B ⊆ O₁ ⊆ cl_X(O₁) ⊆ O`）とおく。`B ∩ F_loc` はコンパクト集合ゆえ、各 `q ∈ B ∩ F_loc` に `q ∈ U_q ∈ 𝒰^{bad}_{q, l(q)}`（`U_q ⊆ O₁`）を選ぶと有限部分被覆 `B ∩ F_loc ⊆ ⋃_{q ∈ S} U_q`（`S ⊆ B ∩ F_loc` 有限）がとれ（`B ∩ F_loc = ∅` なら `S := ∅`）、`f := l|_S : S → ℕ` により `(S, f) ∈ Λ` となる。各 `p ∈ E_{m, r} ∩ B` に `U_{r, p} ⊆ O₁ ∩ G_X({p}, r) ∩ V'_{m, r}(p)` を選べば `W ∈ 𝒲_{m, S, f}` が `M ⊆ int_X(B) ⊆ int_X(cl_X(W)) ⊆ cl_X(O₁) ⊆ O` を満たす。`ℕ × Λ` は高々可算ゆえ `⋃_{(m, S, f) ∈ ℕ × Λ} 𝒪_{m, S, f}` は `M` の `σ`-CP 開外開基である。\n4. （(2) の証明）：`M = ∅` なら `{∅}` で成立（以下 `M ≠ ∅`）。`F_bad` と `M` がともに疎閉集合であるため `M ∪ F_bad` も疎閉集合である（もし `U ⊆ M ∪ F_bad` が開集合なら `U ∖ M ⊆ F_bad` も開ゆえ `F_bad` の疎性から `U ∖ M = ∅`、よって `U ⊆ M` ゆえ `M` の疎性から `U = ∅`）。したがって開集合 `Y := X ∖ (M ∪ F_bad)` は `X` で稠密である。仮定の `σ`-CP（resp. `1`-CP）閉近傍基 `ℬ = ⋃_{m ∈ ℕ} ℬ_m`（`1`-CP なら `m = 0` のみ非空）に対し、各 `B ∈ ℬ_m` で `int_X(B) ⊆ cl_X(int_X(B) ∩ Y) ⊆ cl_X(B ∩ Y)` かつ仮定より `B ∩ (F_bad ∖ M) ⊆ cl_X(B ∩ Y)` ゆえ、`B = (B ∩ Y) ∪ (B ∩ M) ∪ (B ∩ (F_bad ∖ M)) ⊆ cl_X(B ∩ Y) ⊆ B`、すなわち `cl_X(B ∩ Y) = B` が成り立つ。手順 2–3 において `V₁ := X, F_loc := ∅, S := ∅, f := ∅, W^{bad} := ∅` とおき、各 `B ∈ ℬ_m` およびすべての `r ∈ ℕ, p ∈ E_{m, r} ∩ B` に対して `U_{r, p} ⊆ G_X({p}, r) ∩ V'_{m, r}(p)` を満たすあらゆる選択 `{U_{r, p} ∈ 𝒰(p)}` にわたる和 `W^{good} := ⋃_{r ∈ ℕ} ⋃_{p ∈ E_{m, r} ∩ B} U_{r, p}` 全体の族 `𝒲_{m, ∅, ∅}` を `𝒲_m` と定めれば、任意の `W^{good} ∈ 𝒲_m` と対応する `B ∈ ℬ_m` につき `B = cl_X(B ∩ Y) = cl_X(B ∩ E^{good}_m) ⊆ cl_X(W^{good})` が成立するため、手順 3 の場合 (a) も場合 (b)（`x ∈ cl_X(U_k) ∖ M ⊆ Y`）もそのまま通り、任意の `O ∈ τ`（`M ⊆ O`）に対しても `O₁ := X`（`O = X`）または `O₁ := H(B, X ∖ O)`（`O ⊊ X`）に合わせて `U_{r, p} ⊆ O₁ ∩ G_X({p}, r) ∩ V'_{m, r}(p)` を選ぶことで `W^{good} ∈ 𝒲_m` が得られる。よって `{cl_X(W) : W ∈ 𝒲_m}` の正則閉 CP 性と `[L-0053]`(a) により `𝒪_m := {int_X(cl_X(W)) : W ∈ 𝒲_m}`（`1`-CP のときは `𝒪₀`）が `M` の `σ`-CP（resp. `1`-CP）開外開基をなす。\n5. （(3a), (3b) の証明）：(3a) 任意の非可算離散空間 `I` に対し `X := (I × S_ω) ⊔ ℙ` とおく。`S_ω` は `[L-0077]`(3) より `M₃` 空間かつ可算、`ℙ = ℕ^ℕ` は `[L-0039]`・`[L-0110]`(a)・`[L-0100]` より第一可算 `M₃` 空間であるため、`X` は非空な `M₃` 空間である（各 clopen 成分 `{i} × S_ω` と `ℙ` の層化写像の和で層化される）。`E := I × {0}` は `X` の非可算離散閉集合であり、`X ∖ E = (I × (ℕ × ℕ_{≥ 1})) ⊔ ℙ` は離散開部分空間 `I × (ℕ × ℕ_{≥ 1})` と距離空間 `ℙ`（`[L-0146]`・`[L-0054]`・`[L-0143]`(1) より `M₁`）の非交和ゆえ `M₁` 空間である。また `S_ω` は可算 `M₃` 空間ゆえ `[L-0021]` により clopen `σ`-CP 開基 `𝒞 = ⋃_{k ∈ ℕ} 𝒞_k` を持ち、各 `(i, 0) ∈ E` は `⋃_{k ∈ ℕ} {{i} × C : C ∈ 𝒞_k, 0 ∈ C}` を clopen `σ`-CP 開近傍基として持つ。`[L-0143]`(3) 後半により `X ∖ E` を覆う `σ`-CP 開族 `𝒪_ext` がとれ、離散閉族 `{{p} : p ∈ E}` への `[L-0024]` と `[L-0026]`(a) により `E` を覆う `σ`-CP 開族 `𝒪_E` も得られるため、`[L-0002]` と合わせて `Proj.IsM1(X)` が成り立つ。また閉集合 `ℙ ⊆ X` は `[L-0039]`(3) と `[L-0110]`(a)（Baire の範疇定理）よりいかなるコンパクト部分集合も疎閉（内点空）であるため可算個のコンパクト集合の和で覆えず（非 `σ`-コンパクト）、よって `X` も非 `k_ω` 空間である。(3b) `[L-0146]` より `(X, τ)` は `M₂` 空間、かつ `[L-0013]` より正規 `T₁` 空間である。各 `N ∈ 𝒩` の境界 `M := Bd_X(N)` は `[L-0053]`(b) より疎閉集合であり、もしコンパクトまたは `[L-0139]`(1)(a) を満たすなら `[L-0129]`(2)(a) または `[L-0139]`(1)(a) により `σ`-CP 閉近傍基を持つため、`[L-0155]`(1)・(2) または (1) または (2) により `M` は `σ`-CP 開外開基を持つ。よって `[L-0053]`(b) より各 `N ∈ 𝒩` も `σ`-CP 開外開基を持ち、`[L-0033]`(2)（および `[L-0139]`(1)(b)）により `Proj.IsM1(X)` である。",
    "unverified_premises": [
      "選択公理（`Classical.choice`：各点の近傍基選択、各部分族の表現データ選択、および依存補題経由）",
      "Baire の範疇定理（手順 5 における非 `k_ω` 具体例 `ℙ` の非 `σ`-コンパクト性確認；`[L-0110]`(a) 経由）"
    ]
  },
  {
    "provisional_id": "C-R12-13",
    "statement": "`(Z, τ_Z)` を任意の `M₁` 空間（`Proj.IsM1(Z)`）、`f : (Z, τ_Z) → (Y, τ_Y)` を閉連続全射とし、`Y_{≥ 2} := {y ∈ Y : |f^{-1}({y})| ≥ 2}`、`E := cl_Y(Y_{≥ 2})`、および導集合 `(Y_{≥ 2})' := {y ∈ Y : y ∈ cl_Y(Y_{≥ 2} ∖ {y})}` とおく。このとき次が成り立つ：\n1. （`σ`-離散非単元閉包 `E` を持つ一般閉連続像の `M₁` 保存）：`E = cl_Y(Y_{≥ 2})` が `Y` の `σ`-離散部分空間（とくに高々可算な閉集合、または閉離散部分空間の可算和；非離散・非可算を許す）であり、かつ (i) すべての `y ∈ Y_{≥ 2} ∖ (Y_{≥ 2})'` について繊維 `f^{-1}({y})` が `Z` において `σ`-CP 開外開基を持ち（とくに `f` が完全写像・有限対一写像である場合、または繊維が疎閉かつ `[L-0155]`(1) もしくは `[C-R12-12]`(1),(2) を満たすか、`[L-0155]`(2) を満たす場合は `[L-0152]`(3) 等より自動成立）、かつ (ii) すべての `y ∈ (Y_{≥ 2})'` が `Y` において `σ`-CP 開近傍基を持つ（とくに `(Y_{≥ 2})' = ∅` なら `Y_{≥ 2}` が閉離散ゆえ `[C-R12-11]`(3) に帰着）ならば、`(Y, τ_Y)` は `Proj.IsM1(Y)` かつ `Proj.IsM3(Y)` である。\n2. （完全写像における極小閉全射の `σ`-離散還元）：`f : Z → Y` が完全写像（すべての `y ∈ Y` で繊維 `f^{-1}({y})` がコンパクト；とくに有限対一閉連続全射）であり、`F₀ ⊆ Z` を `f(F₀) = Y` を満たす極小閉部分集合（Zorn の補題により常に存在する）としたとき、`F₀ ∩ f^{-1}(E)` が `F₀` の `σ`-離散部分空間（とくに `E` が高々可算で `f` が有限対一または各繊維が高々可算である場合は自動成立）でありかつ `F₀ ∩ f^{-1}(E)` のすべての点が `F₀` において `σ`-CP 開近傍基を持つならば、`Proj.IsM1(Y)` かつ `Proj.IsM3(Y)` である。",
    "hypotheses": [
      "`Proj.IsM1(Z)` かつ `f : (Z, τ_Z) → (Y, τ_Y)` は閉連続全射であり、(1) または (2) の条件を満たす。"
    ],
    "depends_on": [
      "L-0002",
      "L-0005",
      "L-0006",
      "L-0013",
      "L-0022",
      "L-0024",
      "L-0026",
      "L-0027",
      "L-0035",
      "L-0143",
      "L-0152",
      "L-0155",
      "C-R12-11",
      "C-R12-12"
    ],
    "proof": "1. （(1) の証明：`M₃` 保存、外部の `M₁` 性、および `(Y_{≥ 2})'` 補集合での飽和局所化）：`Z = ∅` のときは全射性より `Y = ∅` となり `Proj.IsM1(∅) ∧ Proj.IsM3(∅)` が成り立つ。以下 `Z ≠ ∅`（よって `Y ≠ ∅`）とする。`[L-0006]` より `Proj.IsM3(Z)` であり、任意の閉連続全射 `f : Z → Y` に対して閉包公式 `cl_Y(f(A)) = f(cl_Z(A))`（`A ⊆ Z`）、`cl_Y(B) = f(cl_Z(f^{-1}(B)))`（`B ⊆ Y`）、および飽和核 `f^#(U) := Y ∖ f(Z ∖ U) ∈ τ_Y`（`U ∈ τ_Z`）が成り立つため、`[L-0013]` の `H_Z` と `[L-0035]` の `σ`-離散閉ネットワーク `𝒩 = ⋃_{n ∈ ℕ} 𝒩_n` をそれぞれ `H_Y(A, B) := f^#(H_Z(f^{-1}(A), f^{-1}(B)))` と `ℳ_n := {f(D) : D ∈ 𝒩_n}` へ移せば、`S_Y(W, n) := ⋃_{M ∈ ℳ_n, M ⊆ W} H_Y(M, Y ∖ W)` により `Proj.IsM3(Y)` が成り立ち、`[L-0002]` より `Y` は `T₃`（とくに `T₁`）空間である。開部分集合 `Y₁ := Y ∖ E ∈ τ_Y` 上では全点で `|f^{-1}({y})| = 1` ゆえ、開部分集合 `Z₁ := f^{-1}(Y₁) ∈ τ_Z` への制限 `f|_{Z₁} : Z₁ → Y₁` は連続全単射であり、任意の `Z₁`-閉集合 `C ∩ Z₁`（`C` は `Z` で閉）に対し `f(C ∩ Z₁) = f(C) ∩ Y₁` が `Y₁` で閉となるため位相同型写像である。`[L-0027]` より `(Z₁, τ_{Z₁})` は `M₁` 空間であるため `(Y₁, τ_{Y₁})` も `M₁` 空間である。次に `(Y_{≥ 2})'` が `Y` で閉集合であることを確認する：任意の `z ∈ Y ∖ (Y_{≥ 2})'` に対し開近傍 `V_z ∈ τ_Y` が存在して `V_z ∩ (Y_{≥ 2} ∖ {z}) = ∅` となる。このとき任意の `w ∈ V_z ∖ {z}` に対し `T₁` 性より `V_z ∖ {z} ∈ τ_Y` は `w` を含み `Y_{≥ 2} ∖ {w}` と交わらないため `w ∉ (Y_{≥ 2})'` であり、よって `V_z ∩ (Y_{≥ 2})' = ∅` ゆえ `(Y_{≥ 2})'` は閉集合である（また `(Y_{≥ 2})' = ∅` なら `E = cl_Y(Y_{≥ 2}) = Y_{≥ 2}` の全点が孤立し `Y_{≥ 2}` は閉離散ゆえ `[C-R12-11]`(3) にも帰着する）。さらに任意の `y ∈ E ∖ (Y_{≥ 2})'` をとると、`y ∉ cl_Y(Y_{≥ 2} ∖ {y})` かつ `y ∈ cl_Y(Y_{≥ 2})` より必ず `y ∈ Y_{≥ 2}` であり、開近傍 `W_y := Y ∖ cl_Y(Y_{≥ 2} ∖ {y}) ∈ τ_Y` は `y ∈ W_y` かつ `W_y ∩ Y_{≥ 2} = {y}` を満たす。ゆえに条件 (i) の `σ`-CP 開外開基 `𝒰^{(y)} = ⋃_{m ∈ ℕ} 𝒰^{(y)}_m` について、`U ∈ 𝒰^{(y)}_m`（`U ⊆ f^{-1}(W_y)`）をとれば `W_y ∖ {y}` 上の単射性より `f^{-1}(f(U)) = U` すなわち `f^#(U) = f(U) ∈ τ_Y` であり、閉包公式 `cl_Y(f(⋃ 𝒰')) = f(cl_Z(⋃ 𝒰'))`（空部分族でも自明）より `{f^#(U) : U ∈ 𝒰^{(y)}_m, U ⊆ f^{-1}(W_y)}` は `Y` における `y` の `σ`-CP 開近傍基をなす（なお `f` が完全写像のときは各 `f^{-1}({y})` が空でないコンパクト集合ゆえ `[L-0152]`(3) より、繊維が疎閉かつ `[L-0155]`(1) や `[C-R12-12]`(1),(2) を満たす場合および `[L-0155]`(2) を満たす場合も同様に各々から、条件 (i) が自動成立する）。\n2. （(1) の証明：`σ`-離散閉特異点の貼合せによる結論）：手順 1 および条件 (ii) より、`Y` は `Proj.IsM3(Y)`、閉かつ `σ`-離散な部分集合 `E ⊆ Y` のすべての点 `y ∈ E` が `Y` で `σ`-CP 開近傍基 `𝒰(y) = ⋃_{m ∈ ℕ} 𝒰_{y, m} ⊆ τ_Y` を持ち、かつ `(Y ∖ E, τ_{Y ∖ E})` は `M₁` 空間である。`E = ∅` なら `Y = Y₁` より `Proj.IsM1(Y)`。`E ≠ ∅` なら、`[L-0143]`(3) 後半により `Y ∖ E` の全点に `Y` の開近傍基を与える `σ`-CP 開族 `𝒪_ext ⊆ τ_Y` が存在する。一方 `[L-0005]` と `[L-0022]`(1) により `(E, τ_E)` は `M₃` かつ `σ`-離散ゆえ `E = ⋃_{k ∈ ℕ} F_k`（各 `F_k` は `E` で閉、よって `Y` でも閉かつ離散部分空間）と表せる。各 `k ∈ ℕ` で `[L-0002]` と `[L-0024]` を `{{y} : y ∈ F_k}` に適用して `Y`-離散開族 `{V_{k, y} : y ∈ F_k} ⊆ τ_Y`（`y ∈ V_{k, y}`；`F_k = ∅` なら空族）をとると、`[L-0026]`(a) より各 `𝒞_{k, m} := ⋃_{y ∈ F_k} {U ∈ 𝒰_{y, m} : U ⊆ V_{k, y}}` は `Y` の CP 開族である。よって `𝒪_ext ∪ ⋃_{k, m ∈ ℕ} 𝒞_{k, m}` の `ℕ` 平坦化が `Y` の `σ`-CP 開基をなし、手順 1 の `T₃` 性と合わせて `Proj.IsM1(Y)` かつ `Proj.IsM3(Y)` を得る。\n3. （(2) の証明：Zorn による極小閉全射と既約完全像帰着）：`Z = ∅` なら `Y = ∅` で自明（`F₀ = ∅`）。以下 `Z ≠ ∅`（よって `Y ≠ ∅`）とする。閉部分集合族 `ℱ := {F ⊆ Z : F は閉かつ f(F) = Y}` に包含の逆順（`F ≤ F' ⇔ F' ⊆ F`）を入れ、`Z ∈ ℱ` より `ℱ ≠ ∅`。任意の空でない鎖 `{F_α}_{α ∈ Λ} ⊆ ℱ` に対し `F_* := ⋂_{α ∈ Λ} F_α` は `Z` で閉であり、各 `y ∈ Y` について `{F_α ∩ f^{-1}({y}) : α ∈ Λ}` はコンパクト空間 `f^{-1}({y})` 内の空でない閉集合の減少鎖（有限交叉性を持つ）ゆえ `F_* ∩ f^{-1}({y}) ≠ ∅`、すなわち `f(F_*) = Y` で `F_* ∈ ℱ` が上界となる。Zorn の補題により極小閉全射 `F₀ ∈ ℱ` が存在する。制限写像 `f₀ := f|_{F₀} : F₀ → Y` は閉連続全射、各繊維 `f₀^{-1}({y}) = F₀ ∩ f^{-1}({y})` がコンパクト閉集合ゆえ完全写像、かつ `F₀` の極小性より既約（任意の真閉集合 `F ⊊ F₀` で `f₀(F) ⊊ Y`）である。`F₀ ⊆ Z` は閉ゆえ `[L-0006]` と `[L-0005]` より `Proj.IsM3(F₀)` である。`E₀ := F₀ ∩ f^{-1}(E)` は `F₀` で閉であり、`Y ∖ E` 上の単射性と `f(F₀) = Y` より `Z₁ := f^{-1}(Y ∖ E) ⊆ F₀` すなわち `F₀ ∖ E₀ = Z₁` である。`[L-0027]` より `(F₀ ∖ E₀, τ_{F₀ ∖ E₀})` は `M₁` 空間、かつ仮定より `E₀` は `F₀` の `σ`-離散な閉部分集合で全点が `F₀` で `σ`-CP 開近傍基を持つため、手順 2 と同じ議論を `(F₀, E₀)` に適用して `Proj.IsM1(F₀)` を得る（なお `E` が高々可算かつ `f` が有限対一または各繊維が高々可算なら `E₀ ⊆ f^{-1}(E) = ⋃_{y ∈ E} f^{-1}({y})` も高々可算ゆえ `T₁` 性より `σ`-離散である）。最後に既約完全写像 `f₀ : F₀ → Y` から `Proj.IsM1(Y)` を導く：手順 1 と同様に `Proj.IsM3(Y)` かつ `Y` は `T₃` である。`F₀` の `σ`-CP 開基 `ℬ = ⋃_{n ∈ ℕ} ℬ_n` から `ℬ̃_n := ⋃_{k ≤ n} ℬ_k`、`𝒬_n := {cl_{F₀}(B) : B ∈ ℬ̃_n}`、および `𝒬_n^{fin} := {⋃ ℱ' : ℱ' ⊆ 𝒬_n は空でない有限}` を作ると、各 `Q ∈ 𝒬_n^{fin}` は正則閉（`⋃_{i=1}^s int_{F₀}(Q_i) ⊆ int_{F₀}(Q)`）かつ `𝒬_n^{fin}` は CP 閉族である。`f₀` の既約性より任意の `U ∈ τ_{F₀} ∖ {∅}` で `f₀^#(U) ≠ ∅` となるため、任意の正則閉集合 `Q ⊆ F₀` で `cl_Y(f₀^#(int_{F₀}(Q))) = f₀(Q)` が成り立つ（もし `y ∈ f₀(Q) ∖ cl_Y(f₀^#(int_{F₀}(Q)))` なら `W := Y ∖ cl_Y(f₀^#(int_{F₀}(Q)))` は `f₀^{-1}(W) ∩ int_{F₀}(Q) = ∅` となり `Q = cl_{F₀}(int_{F₀}(Q))` に矛盾）。よって `𝒪_n := {f₀^#(int_{F₀}(Q)) : Q ∈ 𝒬_n^{fin}} ⊆ τ_Y` は閉包公式より CP 開族であり、各 `y ∈ W ∈ τ_Y` に対しコンパクト集合 `f₀^{-1}({y}) ⊆ f₀^{-1}(W)` を正規性より `cl_{F₀}(B_{z_i}) ⊆ f₀^{-1}(W)` なる有限個の `B_{z_i} ∈ ℬ̃_N` で覆えば `Q := ⋃_{i=1}^s cl_{F₀}(B_{z_i}) ∈ 𝒬_N^{fin}` により `y ∈ f₀^#(int_{F₀}(Q)) ⊆ W` となる。したがって `⋃_{n ∈ ℕ} 𝒪_n` は `Y` の `σ`-CP 開基となり `Proj.IsM1(Y)` かつ `Proj.IsM3(Y)` が成り立つ。",
    "unverified_premises": [
      "`[C-R12-11]`（同一ラウンド R12 補題候補：閉離散非単元繊維集合を持つ閉連続像の `M₁` 保存；(1)(ii) 括弧内帰着のみ）",
      "`[C-R12-12]`（同一ラウンド R12 補題候補：局所高々可算コンパクト／疎境界密度許容型開外開基変換；(1)(i) 括弧内例示のみ）",
      "選択公理（`Classical.choice`：手順 2 の離散分解・表現選択、手順 3 の有限表現・被覆選択、および依存補題経由）",
      "Zorn の補題（手順 3 における極小閉全射 `F₀` の存在）"
    ]
  }
]
```
