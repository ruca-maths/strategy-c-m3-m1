# 独立補題検証ワークパッケージ: batch1_C05_C07 (C-R12-05, C-R12-06, C-R12-07)

このファイルは Strategy C 探索ラウンド R12 の補題候補 `C-R12-05, C-R12-06, C-R12-07` を `mode: lemma` で独立検証するための自己完結資料パッケージです。
各補題候補を 1 件ずつ、草稿の文脈から切り離して厳密に検査し、最後に `3` 件分の JSON オブジェクトを `C-R12-05`, `C-R12-06`, `C-R12-07` のキーに格納した 1 つの JSON として出力してください。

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
各補題候補につき、次のスキーマに厳密に従う JSON オブジェクトを作成し、全体の出力は `C-R12-05`, `C-R12-06`, `C-R12-07` の順で `{ "C-R12-05": <verdict_json>, "C-R12-06": <verdict_json>, "C-R12-07": <verdict_json> }` 形式の 1 つの JSON オブジェクトのみを返してください。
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
    "id": "L-0109",
    "statement": "ZFC において、次の 3 命題は互いに同値である：\n- (i) すべての $M_2$ 空間は $M_1$ 空間（`Proj.IsM1`）である；\n- (ii) すべての $M_1$ 空間 $(Z, \\tau_Z)$ とすべての閉部分空間 $F \\subseteq Z$ に対し、$(F, \\tau_F)$ は $M_1$ 空間である；\n- (iii) すべての $M_1$ 空間 $(Z, \\tau_Z)$ と、$Z \\setminus F$ のすべての点が $Z$ の孤立点となるすべての疎閉部分空間 $F \\subseteq Z$ に対し、$(F, \\tau_F)$ は $M_1$ 空間である。",
    "hypotheses": [
      "各位相空間は `Type 0`（または任意の固定された宇宙）に属し、$M_1, M_2$ は `SPEC.md` §2.4, §2.5 に従う。"
    ],
    "depends_on": [
      "L-0107",
      "L-0108"
    ],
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
  },
  {
    "id": "L-0156",
    "statement": "`(X, τ)` を任意の第一可算 `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3(X)`；とくに `[L-0146]` と `[L-0143]`(2) により任意の第一可算 `M₁` 空間または第一可算 `M₂` 空間と一致する）とし、`M ⊆ X` を任意の閉部分集合（非コンパクト・非疎閉・非 `σ`-離散を許す）とする。このとき：\n1. `M` は `X` において `1`-CP 閉近傍基（したがって `[L-0105]` の単一の推移的開近傍割当 `W : X ∖ M → τ`）を持ち、さらに `[L-0054]` と `[L-0075]` により `X` において `1`-CP 開外開基を持つ。\n2. とくに `M ≠ ∅` ならば、`[L-0146]`・`[L-0143]`(2) と `[L-0140]` により閉商空間 `X / M` は常に `Proj.IsM1(X / M)` かつ `Proj.IsM3(X / M)` を満たす（とくに `X = ℙ`（`[L-0039]`, `[L-0110]`(a), `[L-0100]`）上の非コンパクト・非 `σ`-離散閉集合 `M = {x ∈ ℙ : x(0) = 0}` や非疎閉集合 `M = ℙ` での閉商を含む）。",
    "hypotheses": [
      "`(X, τ)` は第一可算 `M₃` 空間であり、`M ⊆ X` は閉部分集合である（(2) ではさらに `M ≠ ∅`）。"
    ],
    "depends_on": [
      "L-0002",
      "L-0005",
      "L-0007",
      "L-0025",
      "L-0034",
      "L-0039",
      "L-0054",
      "L-0075",
      "L-0100",
      "L-0105",
      "L-0110",
      "L-0130",
      "L-0140",
      "L-0143",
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
    "id": "C-R12-02",
    "statement": "`(Z, τ_Z), (Y, τ_Y)` を位相空間、`f : Z → Y` を閉連続全射とする（とくに非空閉集合 `M ⊆ Z` に対する閉商空間への商写像 `q : Z → Z / M` を含む）。このとき次が成り立つ：\n1. （閉連続全射の閉包公式と飽和核）：任意の `A ⊆ Z` に対し `cl_Y(f(A)) = f(cl_Z(A))`、任意の `B ⊆ Y` に対し `cl_Y(B) = f(cl_Z(f^{-1}(B)))`。また任意の `U ∈ τ_Z` に対し飽和核 `f^#(U) := Y ∖ f(Z ∖ U) = {y ∈ Y : f^{-1}({y}) ⊆ U}` は `τ_Y` に属し、`U₁ ⊆ U₂ ⇒ f^#(U₁) ⊆ f^#(U₂)` および `f^{-1}(f^#(U)) ⊆ U` を満たす。\n2. （単調正規＋`σ`-CP 閉ネットワーク `⇒ M₃`）：`(Y, τ_Y)` が `T₁` 空間・単調正規（`[L-0013]` と同様の分離写像 `H_Y` を持つ）・`σ`-CP 閉ネットワーク `ℳ = ⋃_{n ∈ ℕ} ℳ_n` を持つならば、`(Y, τ_Y)` は `M₃` 空間（`Proj.IsM3(Y)`）である。\n3. （`M₃` 空間の一般閉連続像の `M₃` 保存）：`Proj.IsM3(Z)` ならば `(Y, τ_Y)` は `Proj.IsM3(Y)`（とくに `[L-0002]` より `T₃` かつ `[L-0025]` よりパラコンパクト）である。",
    "hypotheses": [
      "`f : (Z, τ_Z) → (Y, τ_Y)` は閉連続全射である（(2) は一般の `T₁`・単調正規・`σ`-CP 閉ネットワーク空間 `(Y, τ_Y)` についての主張、(3) では `Proj.IsM3(Z)` を仮定する）。"
    ],
    "depends_on": [
      "L-0002",
      "L-0013",
      "L-0025",
      "L-0035"
    ]
  },
  {
    "id": "C-R12-03",
    "statement": "1. （局所コンパクト `M₃` 空間およびその完全像の距離化可能性と `M₁` 性）：`(X, τ)` を局所コンパクト `M₃` 空間（`Proj.IsM3(X)` かつ各 `x ∈ X` に対し `x ∈ int_X(K_x)` を満たすコンパクト部分集合 `K_x ⊆ X` が存在する空間）とする。このとき `(X, τ)` は `σ`-離散な開基を持ち、したがって距離化可能かつ `M₁` 空間（`Proj.IsM1(X)`）である。さらに、局所コンパクト `M₃` 空間 `(X, τ)` から位相空間 `(Y, τ_Y)` への完全写像（すべての `y ∈ Y` で `f^{-1}({y})` がコンパクトである閉連続全射）`f : X → Y` が存在するならば、`(Y, τ_Y)` も再び局所コンパクト `M₃` 空間であり、したがって距離化可能かつ `M₁` 空間である。\n2. （`k_ω` な `M₃` 空間およびその一般閉連続像の `M₁` 性）：`(X, τ)` を `k_ω` な `M₃` 空間（`Proj.IsM3(X)` を満たし、単調増大コンパクト部分集合列 `K₀ ⊆ K₁ ⊆ …` が存在して `X = ⋃_{n ∈ ℕ} K_n` かつ `τ = {U ⊆ X : ∀ n ∈ ℕ, U ∩ K_n ∈ τ_{K_n}}` が成り立つ空間；非第一可算点を含み得、また任意の `σ`-コンパクト局所コンパクト `M₃` 空間を含む）とする。このとき `(X, τ)` は `Proj.IsM1(X)` である。さらに、`k_ω` な `M₃` 空間 `(X, τ)` から `(Y, τ_Y)` への任意の閉連続全射 `f : X → Y` に対して、`(Y, τ_Y)` も再び `k_ω` な `M₃` 空間であり、したがって `Proj.IsM1(Y)` である。",
    "hypotheses": [
      "(1) では `(X, τ)` が局所コンパクト `M₃` 空間（後半では完全写像 `f : X → Y` が与えられる）。",
      "(2) では `(X, τ)` が `k_ω` な `M₃` 空間（後半では閉連続全射 `f : X → Y` が与えられる）。"
    ],
    "depends_on": [
      "L-0002",
      "L-0003",
      "L-0005",
      "L-0013",
      "L-0018",
      "L-0019",
      "L-0023",
      "L-0024",
      "L-0135",
      "C-R12-01",
      "C-R12-02"
    ]
  },
  {
    "id": "C-R12-04",
    "statement": "`f : (Z, τ_Z) → (Y, τ_Y)` を位相空間の間の閉連続全射とする（`Y_{≥ 2} := {y ∈ Y : |f^{-1}({y})| ≥ 2}` は非離散・非閉離散・非可算を許す）。\n1. （`M₁` 空間の既約完全像は `M₁` 空間）：`(Z, τ_Z)` が `M₁` 空間（`Proj.IsM1(Z)`）であり、`f` が既約（任意の真閉集合 `F ⊊ Z` に対し `f(F) ⊊ Y`）かつ完全写像（すべての `y ∈ Y` に対し繊維 `f^{-1}({y})` がコンパクト集合；とくに任意の既約な有限対一閉連続全射を含む）であるならば、`(Y, τ_Y)` は `M₁` 空間（`Proj.IsM1(Y)`）かつ `M₃` 空間（`Proj.IsM3(Y)`）である。\n2. （全閉部分空間が `M₁` な空間の任意完全像は `M₁` 空間）：`(Z, τ_Z)` のすべての閉部分空間 `(F, τ_F)` が `M₁` 空間であり（とくに `[L-0143]`(2) より任意の第一可算 `M₁`／`M₂` 空間、`[L-0061]` より任意の `M₀` 空間、`[C-R12-03]`(1)(2) より任意の局所コンパクト `M₃` 空間および `k_ω` な `M₃` 空間を含む）、`f` が完全写像（とくに任意の有限対一閉連続全射）であるならば、`(Y, τ_Y)` は常に `Proj.IsM1(Y)` かつ `Proj.IsM3(Y)` である。",
    "hypotheses": [
      "`f : (Z, τ_Z) → (Y, τ_Y)` は閉連続全射かつ完全写像（(1) ではさらに `Proj.IsM1(Z)` かつ `f` が既約、(2) では `Z` の全閉部分空間が `M₁` 空間）。"
    ],
    "depends_on": [
      "L-0002",
      "L-0005",
      "L-0006",
      "L-0011",
      "L-0019",
      "L-0039",
      "L-0061",
      "L-0100",
      "L-0110",
      "L-0143",
      "C-R12-01",
      "C-R12-02",
      "C-R12-03"
    ]
  },
  {
    "id": "C-R12-05",
    "statement": "`(Z, τ_Z), (Y, τ_Y)` を位相空間、`f : Z → Y` を閉連続全射とし、すべての `y ∈ Y` に対して繊維の境界 `Bd_Z(f^{-1}({y})) := cl_Z(f^{-1}({y})) ∖ int_Z(f^{-1}({y}))` がコンパクトであると仮定する（内部 `int_Z(f^{-1}({y}))` や clopen 繊維 `f^{-1}({y})` は非コンパクトを許す）。\n1. （Vaĭnšteĭn 型完全写像還元）：`(Z, τ_Z)` が `T₁` 空間（とくに `Proj.IsM1(Z)` または `Proj.IsM3(Z)`）であるとき、`I_Y := {y ∈ Y : {y} ∈ τ_Y}`（`Y` の孤立点全体）および `Y' := Y ∖ I_Y`（非孤立点全体）とおくと次が成り立つ：(a) `Y` は `T₁` 空間であり、任意の `y ∈ Y` に対し `y ∈ I_Y ⇔ Bd_Z(f^{-1}({y})) = ∅`（すなわち `f^{-1}({y})` が `Z` で clopen 集合）である；(b) 各 `y ∈ I_Y` に対し点 `z_y ∈ f^{-1}({y})` を 1 つずつ選び、`F := {z_y : y ∈ I_Y} ∪ ⋃_{y ∈ Y'} Bd_Z(f^{-1}({y}))` とおくと、`F` は `Z` の閉部分集合であり、`f(F) = Y` を満たし、制限写像 `f|_F : F → Y` は完全写像（各繊維がコンパクトな閉連続全射、かつ全 `y ∈ I_Y` で `|(f|_F)^{-1}({y})| = 1`）である。\n2. （一般 `M₁` 空間上の境界コンパクト閉部分集合の外開基と閉商 `M₁` 性）：`(Z, τ_Z)` が任意の `M₁` 空間（`Proj.IsM1(Z)`）であり、`M ⊆ Z` がその境界 `Bd_Z(M)` がコンパクトであるような任意の閉部分集合（`int_Z(M)` は非コンパクトを許す）であるならば、`M` は `Z` において `σ`-CP 開外開基を持つ。とくに `M ≠ ∅` ならば、閉縮約商 `Z / M` は常に `Proj.IsM1(Z / M)` かつ `Proj.IsM3(Z / M)` を満たす。\n3. （境界コンパクト閉連続像の `M₁` 保存定理群）：`Proj.IsM1(Z)` かつ `f : Z → Y` が全 `y ∈ Y` で `Bd_Z(f^{-1}({y}))` がコンパクトとなる閉連続全射であるとき、`[C-R12-02]`(3) より `Proj.IsM3(Y)` が無条件に成り立ち、さらに次のいずれかの条件のもとで `Proj.IsM1(Y)` が成り立つ：\n   - (a) （全閉部分空間 `M₁` 始域）：`(Z, τ_Z)` のすべての閉部分空間が `M₁` 空間である；\n   - (b) （`σ`-離散非単元閉包）：`E := cl_Y(Y_{≥ 2})`（ここで `Y_{≥ 2} := {y ∈ Y : |f^{-1}({y})| ≥ 2}`）が `Y` の `σ`-離散部分空間であり（とくに `Y_{≥ 2}` が閉離散または `E` が高々可算の場合を含む）、かつ `(Y_{≥ 2})' := {y ∈ Y : y ∈ cl_Y(Y_{≥ 2} ∖ {y})}` のすべての点 `y ∈ (Y_{≥ 2})'` が `Y` において `σ`-CP 開近傍基を持つ（とくに `(Y_{≥ 2})' = ∅`、または `Y` が `(Y_{≥ 2})'` の全点で第一可算である場合を含む）；\n   - (c) （閉離散非孤立点・可算像・第一可算像）：`Y'` が `Y` で閉離散集合であるか、または `Y` が高々可算もしくは第一可算である。\n4. （一般 `M₁` 始域における障害の特定）：一般の `M₁` 空間 `Z` に対して境界コンパクト閉連続像すべてが `M₁` を保つという主張は、少なくともすべての完全写像（`f^{-1}({y})` がコンパクトゆえ `Bd_Z(f^{-1}({y}))` も閉部分集合としてコンパクト）による `M₁` 保存を含意し、さらに (1) の Vaĭnšteĭn 還元 `f|_F : F → Y` において `F` は一般には `M₃` 空間（`[L-0005]`）であることしか従わず、`[L-0109]` により「一般の `M₁` 空間の全閉部分空間 `F` が `M₁` であること」自体が主問題 `∀ (X, τ), Proj.IsM3(X) ⇒ Proj.IsM1(X)` と同値である（さらに `[文献: Heath–Junnila 1981, Stratifiable spaces as subspaces and continuous images of M₁-spaces, Proc. Amer. Math. Soc. 83, 146–148, Thm 1][要確認]` により、完全像の `M₁` 保存自体も主問題 `M₃ ⇒ M₁` と同値であるとされる）。",
    "hypotheses": [
      "`f : (Z, τ_Z) → (Y, τ_Y)` は閉連続全射であり、全 `y ∈ Y` で `Bd_Z(f^{-1}({y}))` はコンパクトである（(2) では `Proj.IsM1(Z)` かつ `M ⊆ Z` は `Bd_Z(M)` コンパクトな閉集合）。"
    ],
    "depends_on": [
      "L-0002",
      "L-0005",
      "L-0006",
      "L-0011",
      "L-0021",
      "L-0022",
      "L-0024",
      "L-0027",
      "L-0109",
      "L-0140",
      "L-0143",
      "L-0146",
      "L-0152",
      "L-0155",
      "C-R12-02",
      "C-R12-04"
    ]
  },
  {
    "id": "C-R12-06",
    "statement": "1. （第一可算 `M₃` 空間の有限積）：`(X₁, τ₁), (X₂, τ₂)` を第一可算 `M₃` 空間（`[L-0146]` と `[L-0143]`(2) より第一可算 `M₁` 空間と同値）とする。このとき直積空間 `(X₁ × X₂, τ₁ × τ₂)` は再び第一可算 `M₁` 空間かつ第一可算 `M₃` 空間である。とくに蝶ネクタイ空間 `B`（`[L-0015]`）と距離空間 `[0, 1]`（`[L-0100]`）に対し、`B × [0, 1]` および `B × B` は第一可算 `M₁ ∧ M₃` 空間である。\n2. （第一可算 `M₃` 空間の任意閉商における全閉部分空間 `M₁` 性）：`(X, τ)` を任意の第一可算 `M₃` 空間、`M ⊆ X` を任意の空でない閉部分集合とする。このとき閉縮約商空間 `X / M` のすべての閉部分空間 `(F, τ_F)` は `Proj.IsM1(F)` かつ `Proj.IsM3(F)` を満たす。とくに任意の非空閉集合 `M` に対する `(B × [0, 1]) / M`, `(B × B) / M`, `ℙ / M`（`[L-0039]`, `[L-0110]`(a), `[L-0100]`）はすべて全閉部分空間 `M₁` 空間である。\n3. （非第一可算・非 `k_ω` 具体空間の確定と完全像・境界コンパクト閉連続像の `M₁ ∧ M₃` 保存）：\n   - (a) 具体例 `Z₁ := (B × [0, 1]) / M₁`（`M₁ := (ℝ × {0}) × {0}`）および `Z₂ := (B × B) / M₂`（`M₂ := (ℝ × {0}) × {(0, 0)}`）は、いずれも非第一可算点を含み、かつ非 `σ`-コンパクト（したがって非 `k_ω`）な全閉部分空間 `M₁` 空間である。\n   - (b) 一般に任意の第一可算 `M₃` 空間 `X` と任意の非空閉集合 `M ⊆ X` に対し、閉商 `X / M`（とくに `(B × [0, 1]) / M` および `(B × B) / M`）の任意の完全像、および各繊維境界がコンパクトな任意の閉連続全射像 `f : X / M → Y` は、常に `Proj.IsM1(Y)` かつ `Proj.IsM3(Y)` を満たす。",
    "hypotheses": [
      "(1) では `(X₁, τ₁), (X₂, τ₂)` は第一可算 `M₃` 空間、(2) および (3)(b) では `(X, τ)` は第一可算 `M₃` 空間かつ `M ⊆ X` は非空閉集合である。"
    ],
    "depends_on": [
      "L-0001",
      "L-0002",
      "L-0005",
      "L-0006",
      "L-0011",
      "L-0015",
      "L-0026",
      "L-0039",
      "L-0100",
      "L-0110",
      "L-0140",
      "L-0143",
      "L-0146",
      "L-0156",
      "C-R12-04",
      "C-R12-05"
    ]
  }
]
```

---
## 6. 検証対象の補題候補（3 件）
```json
[
  {
    "provisional_id": "C-R12-05",
    "statement": "`(Z, τ_Z), (Y, τ_Y)` を位相空間、`f : Z → Y` を閉連続全射とし、すべての `y ∈ Y` に対して繊維の境界 `Bd_Z(f^{-1}({y})) := cl_Z(f^{-1}({y})) ∖ int_Z(f^{-1}({y}))` がコンパクトであると仮定する（内部 `int_Z(f^{-1}({y}))` や clopen 繊維 `f^{-1}({y})` は非コンパクトを許す）。\n1. （Vaĭnšteĭn 型完全写像還元）：`(Z, τ_Z)` が `T₁` 空間（とくに `Proj.IsM1(Z)` または `Proj.IsM3(Z)`）であるとき、`I_Y := {y ∈ Y : {y} ∈ τ_Y}`（`Y` の孤立点全体）および `Y' := Y ∖ I_Y`（非孤立点全体）とおくと次が成り立つ：(a) `Y` は `T₁` 空間であり、任意の `y ∈ Y` に対し `y ∈ I_Y ⇔ Bd_Z(f^{-1}({y})) = ∅`（すなわち `f^{-1}({y})` が `Z` で clopen 集合）である；(b) 各 `y ∈ I_Y` に対し点 `z_y ∈ f^{-1}({y})` を 1 つずつ選び、`F := {z_y : y ∈ I_Y} ∪ ⋃_{y ∈ Y'} Bd_Z(f^{-1}({y}))` とおくと、`F` は `Z` の閉部分集合であり、`f(F) = Y` を満たし、制限写像 `f|_F : F → Y` は完全写像（各繊維がコンパクトな閉連続全射、かつ全 `y ∈ I_Y` で `|(f|_F)^{-1}({y})| = 1`）である。\n2. （一般 `M₁` 空間上の境界コンパクト閉部分集合の外開基と閉商 `M₁` 性）：`(Z, τ_Z)` が任意の `M₁` 空間（`Proj.IsM1(Z)`）であり、`M ⊆ Z` がその境界 `Bd_Z(M)` がコンパクトであるような任意の閉部分集合（`int_Z(M)` は非コンパクトを許す）であるならば、`M` は `Z` において `σ`-CP 開外開基を持つ。とくに `M ≠ ∅` ならば、閉縮約商 `Z / M` は常に `Proj.IsM1(Z / M)` かつ `Proj.IsM3(Z / M)` を満たす。\n3. （境界コンパクト閉連続像の `M₁` 保存定理群）：`Proj.IsM1(Z)` かつ `f : Z → Y` が全 `y ∈ Y` で `Bd_Z(f^{-1}({y}))` がコンパクトとなる閉連続全射であるとき、`[C-R12-02]`(3) より `Proj.IsM3(Y)` が無条件に成り立ち、さらに次のいずれかの条件のもとで `Proj.IsM1(Y)` が成り立つ：\n   - (a) （全閉部分空間 `M₁` 始域）：`(Z, τ_Z)` のすべての閉部分空間が `M₁` 空間である；\n   - (b) （`σ`-離散非単元閉包）：`E := cl_Y(Y_{≥ 2})`（ここで `Y_{≥ 2} := {y ∈ Y : |f^{-1}({y})| ≥ 2}`）が `Y` の `σ`-離散部分空間であり（とくに `Y_{≥ 2}` が閉離散または `E` が高々可算の場合を含む）、かつ `(Y_{≥ 2})' := {y ∈ Y : y ∈ cl_Y(Y_{≥ 2} ∖ {y})}` のすべての点 `y ∈ (Y_{≥ 2})'` が `Y` において `σ`-CP 開近傍基を持つ（とくに `(Y_{≥ 2})' = ∅`、または `Y` が `(Y_{≥ 2})'` の全点で第一可算である場合を含む）；\n   - (c) （閉離散非孤立点・可算像・第一可算像）：`Y'` が `Y` で閉離散集合であるか、または `Y` が高々可算もしくは第一可算である。\n4. （一般 `M₁` 始域における障害の特定）：一般の `M₁` 空間 `Z` に対して境界コンパクト閉連続像すべてが `M₁` を保つという主張は、少なくともすべての完全写像（`f^{-1}({y})` がコンパクトゆえ `Bd_Z(f^{-1}({y}))` も閉部分集合としてコンパクト）による `M₁` 保存を含意し、さらに (1) の Vaĭnšteĭn 還元 `f|_F : F → Y` において `F` は一般には `M₃` 空間（`[L-0005]`）であることしか従わず、`[L-0109]` により「一般の `M₁` 空間の全閉部分空間 `F` が `M₁` であること」自体が主問題 `∀ (X, τ), Proj.IsM3(X) ⇒ Proj.IsM1(X)` と同値である（さらに `[文献: Heath–Junnila 1981, Stratifiable spaces as subspaces and continuous images of M₁-spaces, Proc. Amer. Math. Soc. 83, 146–148, Thm 1][要確認]` により、完全像の `M₁` 保存自体も主問題 `M₃ ⇒ M₁` と同値であるとされる）。",
    "hypotheses": [
      "`f : (Z, τ_Z) → (Y, τ_Y)` は閉連続全射であり、全 `y ∈ Y` で `Bd_Z(f^{-1}({y}))` はコンパクトである（(2) では `Proj.IsM1(Z)` かつ `M ⊆ Z` は `Bd_Z(M)` コンパクトな閉集合）。"
    ],
    "depends_on": [
      "L-0002",
      "L-0005",
      "L-0006",
      "L-0011",
      "L-0021",
      "L-0022",
      "L-0024",
      "L-0027",
      "L-0109",
      "L-0140",
      "L-0143",
      "L-0146",
      "L-0152",
      "L-0155",
      "C-R12-02",
      "C-R12-04"
    ],
    "proof": "1. （(1) の証明）：`Z = ∅` のときは全射性より `Y = ∅`、`I_Y = Y' = ∅`、`F = ∅` となり (a), (b) ともに空に成立する。以下 `Z ≠ ∅`（よって `Y ≠ ∅`）とする。任意の `y ∈ Y` に対し全射性より `z ∈ f^{-1}({y})` がとれ、`Z` の `T₁` 性より `{z}` は閉、`f` の閉性より `{y} = f({z})` も閉ゆえ `Y` は `T₁` 空間である。とくに任意の `y ∈ Y` で `f^{-1}({y})` は `Z` の閉集合であり、`Bd_Z(f^{-1}({y})) = f^{-1}({y}) ∖ int_Z(f^{-1}({y}))` である。また閉連続全射 `f` は商写像である（もし `f^{-1}(U) ∈ τ_Z` なら `Z ∖ f^{-1}(U) = f^{-1}(Y ∖ U)` が閉、よって `f(f^{-1}(Y ∖ U)) = Y ∖ U` が閉ゆえ `U ∈ τ_Y`）。したがって `y ∈ I_Y ⇔ {y} ∈ τ_Y ⇔ f^{-1}({y}) ∈ τ_Z ⇔ f^{-1}({y}) = int_Z(f^{-1}({y})) ⇔ Bd_Z(f^{-1}({y})) = ∅` が成り立つ（(a)）。次に各 `y ∈ I_Y` で `z_y ∈ f^{-1}({y})` を選び（`I_Y = ∅` なら空選択）、`F` を主張の通り定める。任意の `y ∈ I_Y` で `f^{-1}({y})` は `Z` の開集合かつ `{z_y}` は `Z` の閉集合（`T₁` 性）ゆえ `f^{-1}({y}) ∖ {z_y} ∈ τ_Z` であり、任意の `y ∈ Y'` で `int_Z(f^{-1}({y})) ∈ τ_Z` であるから、補集合 `Z ∖ F = ⋃_{y ∈ I_Y} (f^{-1}({y}) ∖ {z_y}) ∪ ⋃_{y ∈ Y'} int_Z(f^{-1}({y}))` は `Z` の開集合、すなわち `F` は `Z` の閉部分集合である。各 `y ∈ I_Y` で `F ∩ f^{-1}({y}) = {z_y} ≠ ∅`、各 `y ∈ Y'` で (a) より `F ∩ f^{-1}({y}) = Bd_Z(f^{-1}({y})) ≠ ∅` ゆえ `f(F) = Y` であり、いずれの繊維も有限単元または仮定によりコンパクトである。さらに `F` が閉集合ゆえ `F` の閉部分集合 `C ⊆ F` は `Z` でも閉であり、`f(C)` は `Y` で閉であるから `f|_F : F → Y` は完全写像である（(b)）。\n2. （(2) の証明）：`Z = ∅` なら `M = ∅` であり `{∅}` が `1`-CP 開外開基となる。`M = ∅`（`Z ≠ ∅`）のときも `{∅}` が `1`-CP 開外開基である。以下 `M ≠ ∅`（よって `Z ≠ ∅`）とする。もし `Bd_Z(M) = ∅` ならば `M = int_Z(M)` は `Z` の clopen 集合であり、`{M}` は `M` の `1`-CP 開外開基をなす。もし `K := Bd_Z(M) ≠ ∅` ならば `K` は `Z` の空でないコンパクト部分集合であるから、`[L-0152]`(3) により `K` は `Z` において `σ`-CP 開外開基 `𝒰 = ⋃_{n ∈ ℕ} 𝒰_n ⊆ τ_Z` を持つ。各 `n ∈ ℕ` に対し `𝒰̃_n := {U ∪ int_Z(M) : U ∈ 𝒰_n} ⊆ τ_Z` とおくと、任意の部分族 `𝒜' ⊆ 𝒰̃_n`（`𝒜' = ∅` なら自明）で `𝒜' = {U ∪ int_Z(M) : U ∈ 𝒰'}`（`∅ ≠ 𝒰' ⊆ 𝒰_n`）と書けば、固定開集合 `V₀ := int_Z(M)` に対し `cl_Z(⋃_{U ∈ 𝒰'} (U ∪ V₀)) = cl_Z(⋃_{U ∈ 𝒰'} U) ∪ cl_Z(V₀) = (⋃_{U ∈ 𝒰'} cl_Z(U)) ∪ cl_Z(V₀) = ⋃_{U ∈ 𝒰'} cl_Z(U ∪ V₀)` が成り立つため、各 `𝒰̃_n` は `Z` の CP 開族である。また任意の `W ∈ τ_Z`（`M ⊆ W`）に対し `K ⊆ M ⊆ W` よりある `n ∈ ℕ` と `U ∈ 𝒰_n` で `K ⊆ U ⊆ W` となり、`V₀ ⊆ M ⊆ W` より `M = K ∪ V₀ ⊆ U ∪ V₀ ⊆ W` を満たすため `⋃_{n ∈ ℕ} 𝒰̃_n` は `M` の `σ`-CP 開外開基である。したがって `[L-0140]`(1)–(2)（および `[L-0006]`）により、`Proj.IsM1(Z / M)` かつ `Proj.IsM3(Z / M)` が成り立つ。\n3. （(3) の証明）：`Z = ∅` のときは `Y = ∅` となり `[L-0011]` と `[L-0006]` より成立（以下 `Z ≠ ∅, Y ≠ ∅`）。`[L-0006]` と `[C-R12-02]`(3) より `Proj.IsM3(Y)` が成り立ち、`[L-0002]` より `Y` は `T₃` 空間（とくに `T₁`）である。\n   - (a) 仮定と (1) により、`F ⊆ Z` は閉部分空間として `M₁` 空間であり（さらに `F` の任意の閉部分空間は `Z` の閉部分空間でもあるため `M₁` 空間であり）、`f|_F : F → Y` は完全写像であるから、`[C-R12-04]`(2) により `Proj.IsM1(Y)` が成り立つ。\n   - (b) `Y₁ := Y ∖ E ∈ τ_Y` とおく。もし `Y₁ = ∅` なら `𝒪_ext := ∅` とおき、`Y₁ ≠ ∅` なら `Z₁ := f^{-1}(Y₁) ∈ τ_Z` 上で `f|_{Z₁} : Z₁ → Y₁` が閉連続全単射すなわち位相同型写像となり（`Z₁` 閉集合 `A = K ∩ Z₁` の像は `f(K) ∩ Y₁` で閉）、`[L-0027]` より `(Z₁, τ_{Z₁})` が `M₁` 空間ゆえ `(Y₁, τ_{Y₁})` も `M₁` 空間であるから、`[L-0143]`(3) 後半により `Y₁` の全点に `Y` の開近傍基を与える `σ`-CP 開族 `𝒪_ext = ⋃_{n ∈ ℕ} 𝒪_{ext, n} ⊆ τ_Y` をとる。次に任意の `y ∈ E ∖ (Y_{≥ 2})'` に対し、`y ∈ cl_Y(Y_{≥ 2}) ∖ cl_Y(Y_{≥ 2} ∖ {y})` より `y ∈ Y_{≥ 2}` であり、`O_y := Y ∖ cl_Y(Y_{≥ 2} ∖ {y}) ∈ τ_Y` は `y ∈ O_y` かつ `O_y ∩ Y_{≥ 2} = {y}` を満たす。閉集合 `f^{-1}({y})` は境界 `Bd_Z(f^{-1}({y}))` がコンパクトゆえ (2) により `Z` で `σ`-CP 開外開基 `𝒰^{(y)} = ⋃_{m ∈ ℕ} 𝒰^{(y)}_m` を持つ。`𝒱^{(y)}_m := {f(U) : U ∈ 𝒰^{(y)}_m, U ⊆ f^{-1}(O_y)}` とおくと、`O_y ∖ {y}` 上の単射性より各 `U ∈ 𝒰^{(y)}_m`（`U ⊆ f^{-1}(O_y)`）で `f^{-1}(f(U)) = U` すなわち `f(U) = f^#(U) ∈ τ_Y`（`[C-R12-02]`(1)）であり、`[C-R12-02]`(1) の閉包公式 `cl_Y(f(A)) = f(cl_Z(A))` より `𝒱^{(y)}_m` は `Y` で CP 開族（かつ `⋃_{m ∈ ℕ} 𝒱^{(y)}_m` は `y` の開近傍基）となる。一方 `(Y_{≥ 2})'` の各点 `y` も仮定より `Y` で `σ`-CP 開近傍基 `⋃_{m ∈ ℕ} 𝒱^{(y)}_m` を持つ（もし `Y` が `y` で第一可算であるなら、`Y` 全体の第一可算点でなくても、可算開近傍基から有限交わりで得られる減少開近傍基 `{U_n}_{n ∈ ℕ}`（`U_{n+1} ⊆ U_n`）をとり、`[L-0002]` より `Y` が `T₂` 空間であるため任意の `z ≠ y` に対し開分離 `y ∈ V_z, z ∈ W_z, V_z ∩ W_z = ∅` から `U_N ⊆ V_z` なる `N ∈ ℕ` で `z ∉ cl_Y(U_N)` となることを用いれば、任意部分族 `𝒜 ⊆ {U_n : n ∈ ℕ}` で `z ∈ cl_Y(⋃ 𝒜)` ならば `z = y ∈ U_{n₀} ⊆ cl_Y(U_{n₀})` または `z ≠ y` より `U_N` 以下を除いた有限個 `n < N` の閉包和に帰着し、`{U_n : n ∈ ℕ}` は `y` の `1`-CP 開近傍基となる）。閉集合 `E ⊆ Y` は `σ`-離散ゆえ `[L-0005]` と `[L-0022]`(1) より `E = ⋃_{k ∈ ℕ} F_k`（各 `F_k` は `Y` で閉離散）と表せる。各 `k ∈ ℕ` に対し `F_k = ∅` なら `𝒞_{k, m} := ∅`、`F_k ≠ ∅` なら離散閉族 `{{y} : y ∈ F_k}` へ `[L-0024]` を適用して離散開族 `{W_{k, y} : y ∈ F_k} ⊆ τ_Y`（`y ∈ W_{k, y}`）をとり、`𝒞_{k, m} := ⋃_{y ∈ F_k} {V ∈ 𝒱^{(y)}_m : V ⊆ W_{k, y}}` とおくと、各 `z ∈ Y` が高々 1 個の `W_{k, y₀}` としか交わらない開近傍 `Q_z` を持つため `𝒞_{k, m}` は `Y` の CP 開族となる。よって `𝒪_ext ∪ ⋃_{k, m ∈ ℕ} 𝒞_{k, m}` の可算平坦化は `Y` の `σ`-CP 開基をなし、`Proj.IsM1(Y)` である。\n   - (c) `Proj.IsM3(Y)` に対して、`Y'` が閉離散なら `[L-0155]`(2)、`Y` が高々可算なら `[L-0021]`、`Y` が第一可算なら `[L-0146]` と `[L-0143]`(2) により `Proj.IsM1(Y)` が成り立つ。\n4. （(4) の証明）：任意の完全写像 `f : Z → Y` では各繊維 `f^{-1}({y})` がコンパクトであり、その閉部分集合 `Bd_Z(f^{-1}({y}))` は常にコンパクトゆえ境界コンパクト条件が自動的に成り立つ。さらに (1) の `F ⊆ Z` は `Z` の閉部分空間であるため、一般 `M₁` 空間 `Z` からは `[L-0006]` と `[L-0005]` により `Proj.IsM3(F)` のみが従い、すべての `M₁` 空間 `Z` の閉部分空間 `F` が `M₁` であることは `[L-0109]` により主問題 `∀ (X, τ), Proj.IsM3(X) ⇒ Proj.IsM1(X)` と同値である。",
    "unverified_premises": [
      "`[C-R12-02]`（同一ラウンド R12 補題候補：閉連続全射の閉包公式・飽和核・`M₃` 保存）",
      "`[C-R12-04]`（同一ラウンド R12 補題候補：全閉部分空間 `M₁` 空間の完全像の `M₁ ∧ M₃` 保存）",
      "選択公理（`Classical.choice`：(1) における各 `y ∈ I_Y` の点 `z_y` の選択、および (3)(b) での代表元 `U_V` の選択・依存補題経由）",
      "外部文献引用 `[文献: Heath–Junnila 1981, Stratifiable spaces as subspaces and continuous images of M₁-spaces, Proc. Amer. Math. Soc. 83, 146–148, Thm 1][要確認]`（主張 4 末尾の括弧内補足「完全像の `M₁` 保存と主問題 `M₃ ⇒ M₁` の同値性」のみ）"
    ]
  },
  {
    "provisional_id": "C-R12-06",
    "statement": "1. （第一可算 `M₃` 空間の有限積）：`(X₁, τ₁), (X₂, τ₂)` を第一可算 `M₃` 空間（`[L-0146]` と `[L-0143]`(2) より第一可算 `M₁` 空間と同値）とする。このとき直積空間 `(X₁ × X₂, τ₁ × τ₂)` は再び第一可算 `M₁` 空間かつ第一可算 `M₃` 空間である。とくに蝶ネクタイ空間 `B`（`[L-0015]`）と距離空間 `[0, 1]`（`[L-0100]`）に対し、`B × [0, 1]` および `B × B` は第一可算 `M₁ ∧ M₃` 空間である。\n2. （第一可算 `M₃` 空間の任意閉商における全閉部分空間 `M₁` 性）：`(X, τ)` を任意の第一可算 `M₃` 空間、`M ⊆ X` を任意の空でない閉部分集合とする。このとき閉縮約商空間 `X / M` のすべての閉部分空間 `(F, τ_F)` は `Proj.IsM1(F)` かつ `Proj.IsM3(F)` を満たす。とくに任意の非空閉集合 `M` に対する `(B × [0, 1]) / M`, `(B × B) / M`, `ℙ / M`（`[L-0039]`, `[L-0110]`(a), `[L-0100]`）はすべて全閉部分空間 `M₁` 空間である。\n3. （非第一可算・非 `k_ω` 具体空間の確定と完全像・境界コンパクト閉連続像の `M₁ ∧ M₃` 保存）：\n   - (a) 具体例 `Z₁ := (B × [0, 1]) / M₁`（`M₁ := (ℝ × {0}) × {0}`）および `Z₂ := (B × B) / M₂`（`M₂ := (ℝ × {0}) × {(0, 0)}`）は、いずれも非第一可算点を含み、かつ非 `σ`-コンパクト（したがって非 `k_ω`）な全閉部分空間 `M₁` 空間である。\n   - (b) 一般に任意の第一可算 `M₃` 空間 `X` と任意の非空閉集合 `M ⊆ X` に対し、閉商 `X / M`（とくに `(B × [0, 1]) / M` および `(B × B) / M`）の任意の完全像、および各繊維境界がコンパクトな任意の閉連続全射像 `f : X / M → Y` は、常に `Proj.IsM1(Y)` かつ `Proj.IsM3(Y)` を満たす。",
    "hypotheses": [
      "(1) では `(X₁, τ₁), (X₂, τ₂)` は第一可算 `M₃` 空間、(2) および (3)(b) では `(X, τ)` は第一可算 `M₃` 空間かつ `M ⊆ X` は非空閉集合である。"
    ],
    "depends_on": [
      "L-0001",
      "L-0002",
      "L-0005",
      "L-0006",
      "L-0011",
      "L-0015",
      "L-0026",
      "L-0039",
      "L-0100",
      "L-0110",
      "L-0140",
      "L-0143",
      "L-0146",
      "L-0156",
      "C-R12-04",
      "C-R12-05"
    ],
    "proof": "1. （(1) の証明）：`X₁ = ∅` または `X₂ = ∅` なら `X₁ × X₂ = ∅` であり `[L-0011]` と `[L-0006]` より第一可算 `M₁ ∧ M₃` である。以下 `X₁ ≠ ∅` かつ `X₂ ≠ ∅` とする。`[L-0146]` と `[L-0143]`(2) より `X₁, X₂` はともに第一可算 `M₁` 空間であり、`[L-0006]` と `[L-0002]` より `T₃` 空間である。任意の `(x₁, x₂) ∈ X₁ × X₂` に対し、補集合 `(X₁ × X₂) ∖ {(x₁, x₂)} = ((X₁ ∖ {x₁}) × X₂) ∪ (X₁ × (X₂ ∖ {x₂}))` は開集合ゆえ `X₁ × X₂` は `T₁` 空間である。任意の開近傍 `W ∋ (x₁, x₂)` に対し `(x₁, x₂) ∈ O₁ × O₂ ⊆ W`（`O_i ∈ τ_i`）をとり、`[L-0001]`(b) より `x_i ∈ V_i ⊆ cl_{X_i}(V_i) ⊆ O_i`（`V_i ∈ τ_i`）をとれば、`cl_{X₁ × X₂}(V₁ × V₂) = cl_{X₁}(V₁) × cl_{X₂}(V₂) ⊆ O₁ × O₂ ⊆ W` ゆえ `[L-0001]`(b) より `X₁ × X₂` は正則、よって `T₃` 空間である。各 `(x₁, x₂)` で `x_i` の可算開近傍基 `{U^{(i)}_n}_{n ∈ ℕ}` をとれば `{U^{(1)}_n × U^{(2)}_m : (n, m) ∈ ℕ²}` が `(x₁, x₂)` の可算開近傍基となるため第一可算である。さらに `X_i` の `σ`-CP 開基 `𝒜^{(i)} = ⋃_{n ∈ ℕ} 𝒜^{(i)}_n` に対し、`[L-0026]`(c) より各 `𝒞_{n, m} := {A × B : A ∈ 𝒜^{(1)}_n, B ∈ 𝒜^{(2)}_m}` は `X₁ × X₂` の CP 開族であり、全単射 `ℕ → ℕ²` で平坦化すれば `σ`-CP 開基となる。よって `Proj.IsM1(X₁ × X₂)` かつ `[L-0006]` より `Proj.IsM3(X₁ × X₂)` である。`[L-0015]`(a),(b) より `B` は第一可算 `M₃` 空間、`[L-0100]` と開球 `{B_{d_ℝ}(s, 1/(n+1)) ∩ [0, 1]}` より `[0, 1]` も第一可算 `M₃` 空間ゆえ、`B × [0, 1]` と `B × B` は第一可算 `M₁ ∧ M₃` 空間である。\n2. （(2) の証明）：`q : X → X / M` を `M` を 1 点 `p_M` へ潰す閉商写像（`[L-0140]`(1)）、`F ⊆ X / M` を任意の閉部分空間とする。`F = ∅` なら `[L-0011]` と `[L-0006]` より `Proj.IsM1(F) ∧ Proj.IsM3(F)`。以下 `F ≠ ∅` とし、`p_M ∉ F` のとき `F₀ := q^{-1}(F) ⊆ X ∖ M` 上への制限 `q|_{F₀} : F₀ → F` は閉連続全単射（`F₀` の閉集合 `C` は `X` でも閉ゆえ `q(C)` は `X / M` で閉かつ `F` に含まれる）すなわち位相同型写像であり、`[L-0146]` と `[L-0143]`(2) により `F₀`（したがって `F`）は `M₁` 空間、かつ `[L-0006]` より `M₃` 空間である。`p_M ∈ F` のときは `F₀ := q^{-1}(F)` が `M ⊆ F₀` を満たす `X` の閉集合であり、`q|_{F₀} : F₀ → F` は連続全射かつ閉写像（`C ⊆ F₀` 閉 `⇒ C` は `X` で閉 `⇒ q(C)` は `X / M` で閉、よって `F` で閉）ゆえ商写像であり、`F ≅ F₀ / M` が成り立つ。しかるに `F₀` は第一可算 `M₃` 空間 `X` の部分空間ゆえ第一可算かつ `[L-0005]` より `M₃` 空間であるから、`[L-0156]`(2) を `F₀` とその非空閉集合 `M ⊆ F₀` に適用して `Proj.IsM1(F) ∧ Proj.IsM3(F)` を得る。\n3. （(3) の証明）：(3)(a)：`M₁ = (ℝ × {0}) × {0} ⊆ B × [0, 1]` は非空かつ補集合 `((B ∖ (ℝ × {0})) × [0, 1]) ∪ (B × (0, 1])` が開ゆえ閉集合である。商写像 `q₁ : B × [0, 1] → Z₁` の潰された点 `p_{M₁}` が可算開近傍基 `{U_n}_{n ∈ ℕ}` を持つと仮定すると、各 `n ∈ ℕ` に対し `((n, 0), 0) ∈ M₁ ⊆ q₁^{-1}(U_n)` ゆえある `t_n ∈ (0, 1]` で `((n, 0), t_n) ∈ q₁^{-1}(U_n) ∖ M₁` がとれる。`C := {((n, 0), t_n) : n ∈ ℕ} ⊆ B × [0, 1]` とおくと、任意の `((u, v), s) ∈ (B × [0, 1]) ∖ C` に対し：(i) `v ≠ 0` なら `{(u, v)} × [0, 1]` が開で `C` と素；(ii) `v = 0` かつ `u ∉ ℕ` なら `δ_u := min_{n ∈ ℕ} |u - n| > 0` より `T(u, δ_u) × [0, 1]` が `C` と素；(iii) `v = 0` かつ `u = k ∈ ℕ` なら `s ≠ t_k` ゆえ `T(k, 1/2) × (B_{d_ℝ}(s, |s - t_k|/2) ∩ [0, 1])` が `C` と素である。よって `C` は `B × [0, 1]` で閉かつ `C ∩ M₁ = ∅` ゆえ `q₁(C)` は `Z₁` で閉かつ `p_{M₁} ∉ q₁(C)` となり、開近傍 `Z₁ ∖ q₁(C) ∋ p_{M₁}` はどの `U_n` も含まず矛盾する。また `D₁ := {((x, 1), 0) : x ∈ ℝ} ⊆ B × [0, 1]` は、補集合上の点 `((u, v), s) ∉ D₁` で `s > 0` なら `B × (0, 1]`、`s = 0` かつ `v ≠ 0` なら `{(u, v)} × [0, 1]`、`s = 0` かつ `v = 0` なら `T(u, 1/2) × [0, 1]`（`(u', v') ∈ T(u, 1/2) ⇒ |v'| < (1/2)|u' - u| < 1/4 < 1`）が `D₁` と素なため閉集合であり、各点 `((x, 1), 0)` が開集合 `{(x, 1)} × [0, 1]` で分離され `D₁ ∩ M₁ = ∅` ゆえ、`q₁(D₁)` は `Z₁` の非可算閉離散部分集合である。`Z₁` は `T₁` 空間（`[L-0140]`(1) と `[L-0002]`）ゆえ任意のコンパクト集合は閉離散部分集合 `q₁(D₁)` と高々有限個しか交わらず、`Z₁` は非 `σ`-コンパクト（したがって非 `k_ω`）である。同様に `M₂ = (ℝ × {0}) × {(0, 0)} ⊆ B × B` も非空閉集合であり、`p_{M₂}` が可算開近傍基 `{U_n}_{n ∈ ℕ}` を持つとすると各 `n` で `((n, 0), (r_n, s_n)) ∈ q₂^{-1}(U_n) ∖ M₂` を選んで `C₂ := {((n, 0), (r_n, s_n)) : n ∈ ℕ}` が `B × B` で閉（`u₁ = k ∈ ℕ` のときは `T(k, 1/2) × (B ∖ {(r_k, s_k)})` で分離）となり矛盾、かつ `D₂ := {((x, 1), (0, 0)) : x ∈ ℝ}` より `q₂(D₂)` は `Z₂` の非可算閉離散集合となって `Z₂` も非 `σ`-コンパクト（非 `k_ω`）である。(3)(b)：(2) より `X / M` はすべての閉部分空間が `M₁` 空間であるため、`[C-R12-04]`(2) および `[C-R12-05]`(3)(a) により任意の完全像および境界コンパクト閉連続像 `Y` は `Proj.IsM1(Y) ∧ Proj.IsM3(Y)` を満たす。",
    "unverified_premises": [
      "`[C-R12-04]`（同一ラウンド R12 補題候補：全閉部分空間 `M₁` 空間の完全像の `M₁ ∧ M₃` 保存）",
      "`[C-R12-05]`（同一ラウンド R12 補題候補：境界コンパクト閉連続像の `M₁` 保存）",
      "選択公理（`Classical.choice`：可算基本近傍基の選択および依存補題経由）",
      "実数の Archimedes 性（(3)(a) の `M₁, M₂` および具体列 `C, D` の閉性確認）"
    ]
  },
  {
    "provisional_id": "C-R12-07",
    "statement": "1. （距離接着積 `(X ∪_f Y) × K` とその閉商の全閉部分空間 `M₁` 性）：`(X, d_X), (Y, d_Y)` を任意の距離空間（空空間を許し、`Y = ∅` のときは `A = ∅` とする）、`A ⊆ X` を閉部分集合、`f : A → Y` を連続写像とし、`(K, d_K)` を任意のコンパクト距離空間（`K = ∅` を許し、とくに `K = {0}` および `K = [0, 1]` を含む）とする。積空間 `Z := (X ∪_f Y) × K` について次が成り立つ：(a) `Z` のすべての閉部分空間 `(F, τ_F)` は `Proj.IsM1(F)` かつ `Proj.IsM3(F)` を満たす；(b) `Z` の任意の非空閉部分集合 `M ⊆ Z` に対し、閉縮約商 `Z / M` のすべての閉部分空間 `(F, τ_F)` は `Proj.IsM1(F)` かつ `Proj.IsM3(F)` を満たす。\n2. （一般 `[L-0135]` 帰納的極限・`[0, 1]` 積・閉商への拡張）：`(X_lim, τ) = lim_{→ k ∈ ℕ} X_k` を `[L-0135]` の帰納的極限空間であって、初期空間 `(X₀, τ₀)` が空空間または距離空間、各 `k ∈ ℕ` に対する `(M_{k+1}, d_{k+1})` が距離空間、`A_{k+1} ⊆ M_{k+1}` が閉集合、`f_k : A_{k+1} → X_k` が連続写像であるものとし、`(K, d_K)` を任意のコンパクト距離空間（とくに `K = {0}, [0, 1]`）とする。このとき：(a) `X_lim × K`（とくに `X_lim` および `X_lim × [0, 1]`）のすべての閉部分空間 `(F, τ_F)` は `Proj.IsM1(F)` かつ `Proj.IsM3(F)` を満たす；(b) `X_lim × K` の任意の非空閉集合 `M` に対し、閉縮約商 `(X_lim × K) / M` のすべての閉部分空間 `(F, τ_F)` は `Proj.IsM1(F)` かつ `Proj.IsM3(F)` を満たす；(c) とくに、CW ハリネズミ `W_I`（`[L-0019]`；`I` は任意の無限集合）、Arens 空間 `S₂`（`[L-0018]`）、接着空間 `Z_adj`（`[L-0104]`）、および距離空間列の閉埋め込み可算帰納的極限 `Y_lim = lim_{→ k ∈ ℕ} Y_k`（`[L-0135]`(3)(a)）のいずれの空間 `W` についても、`W`, `W × [0, 1]`, `W / M`, `(W × [0, 1]) / M` のすべての閉部分空間は `Proj.IsM1 ∧ Proj.IsM3` を満たす。\n3. （非第一可算・非 `k_ω` 具体空間族の確定と完全像・境界コンパクト閉連続像の `M₁ ∧ M₃` 保存）：(a) `Z_adj × [0, 1]`、および非可算無限集合 `I` に対する `W_I × [0, 1]` は、いずれも非第一可算点を含みかつ非 `σ`-コンパクト（したがって非 `k_ω`）な全閉部分空間 `M₁` 空間である；(b) 上記 (1)–(2) のすべての空間（とくに `(X ∪_f Y) × [0, 1]`, `Z_adj × [0, 1]`, `W_I × [0, 1]`, `S₂ × [0, 1]`, `Y_lim × [0, 1]` およびそれらの非空閉商）の任意の完全像、および各繊維境界がコンパクトな任意の閉連続全射像は、常に `Proj.IsM1 ∧ Proj.IsM3` を満たす。",
    "hypotheses": [
      "(1) では `(X, d_X), (Y, d_Y)` は距離空間（`Y = ∅ ⇒ A = ∅`）、`A ⊆ X` 閉、`f : A → Y` 連続、`(K, d_K)` はコンパクト距離空間である。",
      "(2) では `X_lim = lim_{→ k ∈ ℕ} X_k` は空または距離空間 `X₀` と距離空間列 `{M_{k+1}}` からなる `[L-0135]` の空間、`(K, d_K)` はコンパクト距離空間である。"
    ],
    "depends_on": [
      "L-0002",
      "L-0006",
      "L-0011",
      "L-0018",
      "L-0019",
      "L-0100",
      "L-0104",
      "L-0135",
      "L-0150",
      "L-0153",
      "C-R12-03",
      "C-R12-04",
      "C-R12-05",
      "C-R12-06"
    ],
    "proof": "1. （(1) の証明）：`K = ∅` なら `Z = ∅` であり (a), (b) ともに空に成立する（`Z / M` は `M ≠ ∅` が生じない）。以下 `K ≠ ∅` とする。`(K, d_K)` は `[L-0100]` と `[L-0002]` よりコンパクト `T₂` 空間であり、積空間 `X₁ := X × K` および `Y₁ := Y × K` は積距離 `d_X + d_K, d_Y + d_K` により距離空間（空空間なら空）である。`[L-0150]`(2)(b)(i) により `Z ≅ X₁ ∪_{f₁} Y₁`（`A₁ := A × K` は `X₁` で閉、`f₁ := f × id_K : A₁ → Y₁` は連続）である。(1)(a)：任意の閉集合 `F ⊆ Z` に対し、`F = ∅` なら `[L-0011]` と `[L-0006]` より成立。一般の閉集合 `F ⊆ Z` に対し `[L-0150]`(2)(b)(iii) により `F ≅ F_{X₁} ∪_{g_F} F_{Y₁}`（ここに `F_{X₁} ⊆ X₁`、`F_{Y₁} ⊆ Y₁` は閉部分空間ゆえ距離空間、`g_F := f₁|_{F_{X₁} ∩ A₁}`）である。`[L-0150]`(1) より `Proj.IsM1(F_{Y₁})` であり、`[L-0135]`(2) を初期空間 `F_{Y₁}`、`M₁ := F_{X₁}`、`A₁' := F_{X₁} ∩ A₁`、および `k ≥ 1` で `M_{k+1} := ∅`（したがって極限 `X_lim = j₁(X₁) ≅ F_{X₁} ∪_{g_F} F_{Y₁}`）に適用して `Proj.IsM1(F)` かつ `Proj.IsM3(F)` を得る。(1)(b)：非空閉集合 `M ⊆ Z ≅ X₁ ∪_{f₁} Y₁` に対し、`[L-0150]`(2)(b)(ii) により `Z / M ≅ X₁ ∪_g Y'`（`M_Y := q_{Y₁}^{-1}(M) ≠ ∅` なら `Y' := Y₁ / M_Y`、`M_Y = ∅` なら `Y' := Y₁ ⊔ {p_*}`）が成り立つ。`Z / M` の任意の閉部分空間 `F` に対し、`[L-0150]`(2)(b)(iii) により `F ≅ F_{X₁} ∪_{g'} F_{Y'}`（`F_{X₁} ⊆ X₁` 閉、`F_{Y'} ⊆ Y'` 閉）である。`F_{X₁}` は距離空間であり、`F_{Y'}` については：`M_Y = ∅` なら `Y₁` に孤立 clopen 点 `{p_*}` を直和した空間 `Y'` は距離空間（`d(x, p_*) := 1` for `x ∈ Y₁`）ゆえ `F_{Y'}` も距離空間で `[L-0150]`(1) より `Proj.IsM1(F_{Y'})`；`M_Y ≠ ∅` なら `Y₁` が距離空間ゆえ第一可算 `M₃` 空間（`[L-0100]`）であるため `[C-R12-06]`(2) より `Y₁ / M_Y` の閉部分空間 `F_{Y'}` は `Proj.IsM1(F_{Y'})` である。よって再び `[L-0135]`(2)（`M_{k+1} = ∅` for `k ≥ 1`）により `Proj.IsM1(F) ∧ Proj.IsM3(F)` が成り立つ。\n2. （(2)(a) の証明：閉部分空間の帰納的極限保存と `[0, 1]` 積）：まず `K = {0}`（すなわち `X_lim` 自身）のとき、`X_lim` の任意の閉部分空間 `F ⊆ X_lim` が再び `[L-0135]` 型帰納的極限と同相であることを示す。各 `k ∈ ℕ` に対し `F_k := j_k^{-1}(F) ⊆ X_k`（`X_k` の閉集合）とおくと、`F₀ ⊆ X₀` は空または距離空間である。各 `k ∈ ℕ` で `X_{k+1} = M_{k+1} ∪_{f_k} X_k` ゆえ `[L-0150]`(2)(b)(iii) により `F_{k+1} ≅ M'_{k+1} ∪_{f'_k} F_k`（ここに `M'_{k+1} := (q^{(k+1)}_M)^{-1}(F_{k+1}) ⊆ M_{k+1}` は距離空間、`A'_{k+1} := M'_{k+1} ∩ A_{k+1}` は閉、`f'_k := f_k|_{A'_{k+1}}` は `j_{k+1} ∘ ι_k = j_k` より `F_k` へ値をとる連続写像）である。`F₀` と列 `{M'_{k+1}, A'_{k+1}, f'_k}_{k ∈ ℕ}` が定める `[L-0135]` の極限空間 `(F_lim, τ_{F_lim})` に対し、各段の同相写像を通じた正準写像 `Φ : F_lim → F` は連続全単射であり（各 `j_k|_{F_k} : F_k → F ∩ X̂_k` が連続かつ埋込ゆえ）、逆に `U ⊆ F` が `Φ^{-1}(U) ∈ τ_{F_lim}` を満たすなら全 `k ∈ ℕ` で `j_k^{-1}(U) ∈ τ_{F_k}`、すなわち `j_k^{-1}(U) = W_k ∩ F_k`（`W_k ∈ τ_{X_k}`）となるため、`V := U ∪ (X_lim ∖ F)` とおくと全 `k ∈ ℕ` で `j_k^{-1}(V) = W_k ∪ (X_k ∖ F_k) ∈ τ_{X_k}` ゆえ `V ∈ τ`、したがって `U = V ∩ F ∈ τ_F` である。よって `F ≅ F_lim` であり、`[L-0135]`(2) より `Proj.IsM1(F) ∧ Proj.IsM3(F)` が成り立つ。一般のコンパクト距離空間 `K` については、`K = ∅` なら自明、`K ≠ ∅` なら `K` はコンパクト `T₃` かつ `T₂`（`[L-0100]`, `[L-0002]`）ゆえ、`[L-0153]`(1) により `X_lim × K` は `{X_k × K}_{k ∈ ℕ}` の弱位相を持ち、`[L-0150]`(2)(b)(i) の帰納的適用により `X_{k+1} × K ≅ (M_{k+1} × K) ∪_{f_k × id_K} (X_k × K)` が成り立つため、`X_lim × K` 自身が初期空間 `X₀ × K`（空または距離空間）と距離空間列 `{M_{k+1} × K}` からなる `[L-0135]` 型帰納的極限と同相となる。よって上の `K = {0}` の結果より `X_lim × K` の全閉部分空間 `F` は `Proj.IsM1(F) ∧ Proj.IsM3(F)` である。\n3. （(2)(b) の証明）：前段の通り `Z' := X_lim × K`（`K ≠ ∅`；`K = ∅` なら空に成立）は空または距離空間を初期空間とする `[L-0135]` 型帰納的極限と同相である。非空閉集合 `M ⊆ Z'` の商写像 `q : Z' → Z' / M` と任意の閉部分空間 `F ⊆ Z' / M` に対し、`F = ∅` なら自明、`p_M ∉ F` なら `F ≅ q^{-1}(F)` は `Z'` の閉部分空間ゆえ (2)(a) より `Proj.IsM1(F) ∧ Proj.IsM3(F)` である。`p_M ∈ F` なら `[C-R12-06]`(2) と同じ閉制限写像の議論により `F ≅ F₀ / M`（`F₀ := q^{-1}(F)` は `M ⊆ F₀` を満たす `Z'` の閉集合）である。さらに任意の位相空間 `F₀` と非空閉集合 `M ⊆ F₀` に対し、1 点離散（かつ `[L-0011]` より `M₁`）空間 `{p_*}` への定値写像 `c : M → {p_*}` を用いた接着空間 `F₀ ∪_c {p_*}` への正準全単射 `θ : F₀ / M → F₀ ∪_c {p_*}`（`p_M ↦ q'(1, p_*), z ↦ q'(0, z)`）は、任意の `U ⊆ F₀ ∪_c {p_*}` につき `U` 開 `⇔ (q')^{-1}(U)` が `F₀ ⊔ {p_*}` で開 `⇔ q^{-1}(θ^{-1}(U))` が `F₀` で開 `⇔ θ^{-1}(U)` が `F₀ / M` で開となるため位相同型である。`F₀` は (2)(a) の前半より空または距離空間を初期空間とする `[L-0135]` 型帰納的極限と同相であるため、`[L-0153]`(2) を `F₀` と `M ⊆ F₀` および `Y := {p_*}` に適用して `Proj.IsM1(F) ∧ Proj.IsM3(F)` を得る。\n4. （(2)(c) の証明）：`Z_adj`（`[L-0104]`）は定義より距離空間 `M ∪_f Y` ゆえ (1) が直接適用できる。`W_I`（`[L-0019]`）に対しては、`X := I × [0, 1]` 上に `d_X((α, t), (α, t')) := |t - t'|`、`d_X((α, t), (β, t')) := 2`（`α ≠ β`）とおくと距離空間となり（三角不等式は `α = γ ≠ β` で `|t - t''| ≤ 1 < 4`、`α ≠ γ` で右辺 `≥ 2` より成立）、`A := I × {0}` は `X` の閉集合（`t > 0` で `B_{d_X}((α, t), min(t, 1)) ⊆ X ∖ A`）、定値写像 `f : A → {0}`（1 点距離空間）による接着空間 `X ∪_f {0}` は全単射 `φ(q_Y(0)) := 0, φ(q_X(α, t)) := (α, t)`（`t > 0`）により `W_I` の位相定義（`[L-0019]`）と一致して `W_I ≅ X ∪_f {0}` となるため (1) が適用できる。`S₂`（`[L-0018]`）は `[C-R12-03]`(2) の証明の通り `k_ω` な `M₃` 空間ゆえ、`S₂`（と任意の `S₂ / M`）の全閉部分空間は `k_ω` な `M₃` 空間で `[C-R12-03]`(2) より `M₁ ∧ M₃` であり、さらに `[C-R12-03]`(2) により `S₂` 自身がコンパクト距離空間 `F_k` の `[L-0135]` 型帰納的極限と同相であるため (2)(a),(b) により `S₂ × [0, 1]` と `(S₂ × [0, 1]) / M` の全閉部分空間も `M₁ ∧ M₃` である。最後に `Y_lim = lim_{→ k ∈ ℕ} Y_k`（`[L-0135]`(3)(a)）は `X₀ := Y₀, M_{k+1} := Y_{k+1}, A_{k+1} := Y_k, f_k := id_{Y_k}` とした `[L-0135]` 型帰納的極限そのものゆえ (2)(a),(b) が適用できる。\n5. （(3) の証明）：(3)(a)：第 1 射影 `π₁ : W × [0, 1] → W` は開連続全射（直積位相の基本開集合 `U × V` の像は `V = ∅` なら `∅`、`V ≠ ∅` なら `U`）であるため、もし `(q_Y(0), 0) ∈ Z_adj × [0, 1]`（resp. `(0, 0) ∈ W_I × [0, 1]`）が可算開近傍基 `{U_n}_{n ∈ ℕ}` を持てば `{π₁(U_n)}_{n ∈ ℕ}` が `q_Y(0) ∈ Z_adj`（resp. `0 ∈ W_I`）の可算開近傍基を与え、`[L-0104]`(2)（resp. `[L-0019]`(1)）に矛盾する。また `Z_adj × [0, 1]` は閉部分空間 `q_M((ℝ ∖ ℚ) × {1}) × {0} ≅ ℝ ∖ ℚ` を含む。もし `ℝ ∖ ℚ = ⋃_{n ∈ ℕ} K_n`（各 `K_n` コンパクト）と書けるならば、有理数の枚挙 `ℚ = {q_n : n ∈ ℕ}` に対し各 `K_n` は `ℝ` で閉かつ内点を持たない（`ℚ` が `ℝ` で稠密ゆえ）ため、帰納法により有界閉区間列 `[a_n, b_n]`（`a_n < b_n, [a_{n+1}, b_{n+1}] ⊆ (a_n, b_n), b_n - a_n ≤ 2^{-n}, q_n ∉ [a_n, b_n], K_n ∩ [a_n, b_n] = ∅`）を構成でき、実数の完備性（区間縮小原理）より `⋂_{n ∈ ℕ} [a_n, b_n]` に属する点 `x ∈ (ℝ ∖ ℚ) ∖ ⋃_{n ∈ ℕ} K_n` を得て矛盾する。よって `Z_adj × [0, 1]` は非 `σ`-コンパクト（非 `k_ω`）である。非可算 `I` の `W_I × [0, 1]` も非可算閉離散部分空間 `(I × {1}) × {0}`（各 `α ∈ I` で `({α} × (1/2, 1]) × [0, 1]` が孤立させる）を含むため `T₁` 性より非 `σ`-コンパクト（非 `k_ω`）である。(3)(b)：(1) と (2) により対象空間はすべて全閉部分空間 `M₁` 空間であるため、`[C-R12-04]`(2) および `[C-R12-05]`(3)(a) より任意の完全像および境界コンパクト閉連続全射像は `Proj.IsM1 ∧ Proj.IsM3` を満たす。",
    "unverified_premises": [
      "`[C-R12-03]`（同一ラウンド R12 補題候補：`S₂` の `k_ω` 性・`M₁` 性）",
      "`[C-R12-04]`（同一ラウンド R12 補題候補：全閉部分空間 `M₁` 空間の完全像の `M₁ ∧ M₃` 保存）",
      "`[C-R12-05]`（同一ラウンド R12 補題候補：境界コンパクト閉連続像の `M₁` 保存）",
      "`[C-R12-06]`（同一ラウンド R12 補題候補：第一可算 `M₃` 閉商の全閉部分空間 `M₁` 性）",
      "選択公理（`Classical.choice`：依存補題経由）",
      "Heine–Borel の定理（`[0, 1]` のコンパクト性）および実数の完備性（(3)(a) での閉区間縮小原理）"
    ]
  }
]
```
