<ブリーフィング R05-P2>
## 目標
`problem/SPEC.md` §2（`Proj.IsM3`, `Proj.IsM1`）のもと、4 ラウンド連続で停滞しているギャップ `(B*)` に対し、`Q-0013` の結果をゲートとして二段構成で取り組む。

- **目標 `(A)`（主攻撃・Q-0013 ゲート突破）**：`literature/requests/Q-0013.md` で新規確認された Itō (1985) の手法骨格（$\sigma$-閉離散稠密集合 $D = \bigcup_{n \in \mathbb{N}} D_n$ と展開族 $\mathcal{U}(p)|S(\{p\}, n)$）、または既定着の `[L-0050]`・`[L-0036]`・`[L-0037]` を用いた疎閉集合 $M$ の CP / $\sigma$-CP 外開基構成により、ギャップ `(B*-1)`（全点 CP 開近傍基を持つ $M_3$ 空間における疎閉集合の CP / $\sigma$-CP 外開基または直接の $\sigma$-CP 開基構成）および `(B*-2)`（第一可算 $M_3$ 空間の $M_1$ 性）を自力で突破できるか検証し、両命題を**自己完結に証明**する。**`Q-0013.md` 内の未証明・未確認主張（Lemma 1.3–1.6 等）を前提として引用することは厳禁。**
- **代替目標 `(B)`（構成が閉じない場合の転換）**：上記構成が自己完結に閉じない場合は、R01〜R04 と同型の再試行を停止し、疎閉集合 $M$ 上の点別 CP 局所ネットワークを大域 $\sigma$-CP 外開基へ束ねる際の**正確な障害**（および `[X-0017]`・`[X-0024]` を回避する強条件）を解析して、反例空間が満たすべき具体的構造条件（反例探索への橋渡し補題）として定式化・証明する。
- **再証明厳禁**：以下の既定着補題は公開主張のみを直接参照し、再証明しない。

## 使える結果（状態つき）
### 形式検証済み（非形式検証済み・形式検証済み）
- **`[L-0002]`**（`L-0002`）：$M_3$ 空間は $T_3$ 空間（$T_1$ かつ正則）である。
- **`[L-0007]`**（`L-0007`）：$M_3$ 空間では閉層化写像 $G(F, n) \in \tau$ が存在し、(1) $F \subseteq G(F, n+1) \subseteq G(F, n)$、(2) $F_1 \subseteq F_2 \implies G(F_1, n) \subseteq G(F_2, n)$、(3) $F = \bigcap_n G(F, n) = \bigcap_n \overline{G(F, n)}$、(4) $x \notin F \implies \exists n,\ x \notin \overline{\bigcup_{y \in F} G(\{y\}, n)}$ を満たす。
- **`[L-0013]`**（`L-0013`）：$M_3$ 空間は完全正規（全開集合が $F_\sigma$）かつ単調正規である（互いに素な閉対 $(A, B)$ に開集合 $H(A, B)$ が存在し、(i) $A \subseteq H(A, B) \subseteq \overline{H(A, B)} \subseteq X \setminus B$、(ii) $A \subseteq A', B' \subseteq B \implies H(A, B) \subseteq H(A', B')$）。※$H(A, B) \cap H(B, A) = \emptyset$ までは主張に含まれない。

### 非形式検証済み（形式化は未着手）
- **`[L-0022]`**：$M_3$ 空間で (1) $\sigma$-閉離散 $\iff \sigma$-離散、(2) 孤立点集合 $I$ は $\sigma$-閉離散、(3) 全点 CP 開近傍基かつ $X$（または $X \setminus I$）が $\sigma$-離散 $\implies M_1$。
- **`[L-0024]`**：$M_3$ 空間は集団正規（離散閉族 $\{F_\alpha\}$ と開集合族 $F_\alpha \subseteq W_\alpha$ に対し離散開縮小 $F_\alpha \subseteq U_\alpha \subseteq W_\alpha$ が存在）。
- **`[L-0025]`**：$M_3$ 空間は (a) パラコンパクト、(b) 局所有限族 $\{D_\alpha\}$ に対し局所有限開拡大 $\{W_\alpha\}$（$D_\alpha \subseteq W_\alpha$）を持つ。
- **`[L-0026]`**：CP 性の保存則：(a) 局所有限開拡大 $\{W_\alpha\}$ 内の CP 族 $\mathcal{C}_\alpha$ の和は CP；(b) 閉集合 $F$ の `[L-0007]` 層化 $G(F, n)$ 内の CP 開族 $\mathcal{C}_n$ からなる $\{\bigcup_n C_n \supseteq F : C_n \in \mathcal{C}_n\}$ は CP 開族；(c) 直積 $\mathcal{A} \times_{\mathrm{prod}} \mathcal{B}$ は CP。
- **`[L-0032]`**：$M_3$ 空間において (a) 可算和 $F = \bigcup_n F_n$ の各 $F_n$ が CP 外開基を持てば $F$ も CP 外開基を持つ；(b) 局所有限閉族 $\{D_\alpha\}$ の各元が CP 外開基を持てば $\bigcup_\alpha D_\alpha$ も CP 外開基を持つ；(c) 全点 CP 開近傍基の下では $\sigma$-閉離散閉集合（特に可算閉集合）は CP 外開基を持つ。
- **`[L-0033]`**：(1) $T_3$ 空間の可算閉ネットワーク各元が CP 外開基を持てば $M_1$；(2) $M_3$ 空間の $\sigma$-局所有限（特に $\sigma$-離散）閉ネットワーク $\mathcal{N}$ の各元 $D$ が $\sigma$-CP 外開基を持てば $M_1$。
- **`[L-0034]`**：$M_3$ 空間で $g(n, x) := G(\{x\}, n)$ は (1) 開・単調減少、(2) Heath–Hodel 条件 (C)：$p \in g(n, y_n) \land y_n \in g(n, x_n) \implies x_n \to p$、(3) 条件 (B)：$p \in g(n, x_n) \implies x_n \to p$。
- **`[L-0035]`**：任意の $M_3$ 空間は $\sigma$-離散閉ネットワーク $\mathcal{N} = \bigcup_{r \in \mathbb{N}} \mathcal{N}_r$ を持つ。
- **`[L-0036]`**（Mizokami Lemma 1.5）：$M_3$ 空間の閉集合 $M$ と CP 閉族 $\mathcal{B}$ に対し開族 $\{S(B) : B \in \mathcal{B}\}$ が存在し、(1) $B \setminus M \subseteq S(B) \subseteq X \setminus M$、(2) 任意の $\mathcal{B}' \subseteq \mathcal{B}$ で $\overline{\bigcup_{B \in \mathcal{B}'} S(B)} \cap M \subseteq (\bigcup \mathcal{B}') \cap M$。
- **`[L-0037]`**（van Douwen $K_1$ 作用素）：$M_3$ 空間の閉集合 $F$ に対し $\kappa : \tau_F \to \tau$ が存在し、(1) $\kappa(V) \cap F = V$、(2) $V_1 \cap V_2 = \emptyset \implies \kappa(V_1) \cap \kappa(V_2) = \emptyset$、(3) $V_1 \subseteq V_2 \implies \kappa(V_1) \subseteq \kappa(V_2)$。
- **`[L-0038]`**（※`unverified_premises` に Baire の範疇定理あり）：蝶ネクタイ空間 $(B, \tau_B)$ 上には強一様条件 $(\dagger)\ \forall x \in U \in \tau,\ \exists k,\ \exists O \ni x,\ \forall y \in O,\ W'_k(y) \subseteq U$ も $\gamma$-条件 $(\star)$ も存在しない。
- **`[L-0050]`**（Mizokami Lemma 1.2）：$M_3$ 空間の CP 閉族 $\mathcal{B}$ に対し、$\sigma$-離散閉被覆 $\mathcal{F}^*$ と点有限 $\sigma$-離散開被覆 $\mathcal{V} = \{V(F) : F \in \mathcal{F}^*\}$（$F \subseteq V(F)$）が存在し、$F \cap B \neq \emptyset \implies F \subseteq B$、$F \cap B = \emptyset \implies V(F) \cap B = \emptyset$。
- **`[L-0051]`**：第一可算 $M_3$ 空間は Property $(P)$（任意の開 $O$ と $p \in \operatorname{Bd}(O)$ に対し、$\forall B \in \mathcal{B},\ \overline{B \cap O} = B$ を満たす $p$ の CP 閉局所ネットワーク $\mathcal{B}$ の存在）を満たす。
- **`[L-0052]`**（Property $(\delta)$ 導出）：全点 CP 開近傍基を持つ $M_3$ 空間と疎閉集合 $M$ に対し、各 $p \in M$ で $\mathcal{B}_p := \{\overline{U} : U \in \mathcal{U}_p\}$ は CP 閉近傍基かつ $\forall B \in \mathcal{B}_p,\ \overline{B \setminus M} = B$。
- **`[L-0053]`**：(a) 正則閉集合（$\overline{\operatorname{int}(W)} = W$）の CP 閉族の内部族 $\{\operatorname{int}(W)\}$ は CP 開族；(b) 閉集合 $H$ の境界 $M := \operatorname{Bd}(H)$ は疎閉であり、$M$ が CP（または $\sigma$-CP）外開基を持てば $H$ も持つ。
- **`[L-0054]`**：任意の第一可算空間で各点は CP 開近傍基 $\mathcal{U}_x$ を持つ。

## 関係する行き止まり
- **`[X-0002]`**：$\{S(U, n)\}$, $\{\overline{S(U, n)}\}$, $\{G(\{x\}, n)\}$ は一般に CP でない（$\mathbb{R}$ 上の標準例で破綻）。
- **`[X-0003]`**：一般の CP 閉族 $\mathcal{F}$ に対し $\{\operatorname{int}(F)\}$ や $\{\overline{\operatorname{int}(F)}\}$ は一般に CP でない（$\mathbb{R}$ 上で $\{0\} \cup [1/k, 1]$ が反例；`[L-0053](a)` の正則閉性が必要）。
- **`[X-0004]`**：$\mathbb{R}$ 上の $\{(x-\epsilon, x+\epsilon)\}$ は CP でなく、点別 CP 近傍の単純和族 $\mathcal{O}_F^{\mathrm{naive}} = \{\bigcup_{x \in F} U_x\}$ も CP でない（$F = [0, 1]$ 等で破綻）。
- **`[X-0008]`**：CP 開族と開集合または閉集合の交差は一般に CP 性を保たない（第3成分が発散する開族と $(0, 1)$ の交差で破綻）。
- **`[X-0017]`**：任意の第一可算 $M_3$ 空間が強一様条件 $(\dagger)$ や $\gamma$-条件 $(\star)$ を満たすという主張は偽（反例：蝶ネクタイ空間 $(B, \tau_B)$）。
- **`[X-0024]`**：$M_3$ 空間の閉集合 $F$ の補空間 $X \setminus F$ 上に単一の局所有限開被覆 $\mathcal{E}$ を固定し、$O \supseteq F$ ごとに $X \setminus O$ と交わる $E \in \mathcal{E}$ を除くだけでは外開基を得られない（$\overline{E} \cap F = \emptyset$ を課しても $\mathbb{R}^2, F = \mathbb{R} \times \{0\}$ で非連結開集合 $E_k = B((1/k, 1/k), 1/(4k^2)) \cup B((k, 1), 1/4)$ により破綻）。

## これまでの試行（視点に沿って）
R03〜R04 で `[L-0035]`（$\sigma$-離散閉ネットワーク）、`[L-0033]`（$\sigma$-CP 外開基からの $M_1$ 化）、`[L-0036]`（Mizokami Lemma 1.5）、`[L-0037]`（$K_1$ 作用素）、`[L-0050]`（Mizokami Lemma 1.2）、`[L-0051]`–`[L-0054]` が確立されたが、疎閉集合 $M$ の大域 CP / $\sigma$-CP 外開基構成（`(B*-1)`, `(B*-2)`）は未完である。`Q-0013.md`（`arXiv:math/0312457` 抜粋）では以下の 2 路線の技法骨格が確認された：
1. **Itō (1985) 路線（`arXiv:math/0312457` p. 2）**：閉集合 $M$ に対し、$M$ の CP 閉近傍基 $\mathcal{B}$ と $\sigma$-閉離散稠密集合 $D = \bigcup_{n \in \mathbb{N}} D_n$（各 $D_n$ は閉離散）が存在し各 $B \in \mathcal{B}$ で $\overline{B \cap D} = \overline{B}$（検索抜粋では `$\bar{B} = \bar{B} \cap D$` となっており上線分断の疑いが強い **[要原 PDF 確認]**）が成り立つ。各 $p \in D_n \cap B$ を $\mathcal{U}(p)|S(\{p\}, n) := \{U \cap S(\{p\}, n) : U \in \mathcal{U}(p)\}$（$S$ は `[L-0007]` の $G$）の元へ展開して $M$ の CP 開近傍基を構成する。ただし **$\mathcal{B}, D$ の構成手順および `"$n \in \dots$"` 以降の展開和集合の全体式は未確認**。
2. **Mizokami–Shimane 路線（同 pp. 3–4）**：Definition 1.8 の性質 $(\delta)$ の正確な式が $\overline{B} = \overline{B \setminus M}$（`[L-0052]` と一致）と確定。Lemma 1.3（CP 閉族の閉近傍基化）、Lemma 1.4（$X \setminus M$ 上の閉近傍基化）、Lemma 1.6（性質 $(\delta)$ を持つ疎閉 $M$ に対する CP 閉外近傍基構成）の主張のみ確認されたが、**証明本体はすべて未確認**であり、Lemma 1.4(ii) の $\mathcal{W}(B)|_M$ 述語欠落疑いや Lemma 1.6(iii) の上線欠落疑い（原文は $\overline{\operatorname{Int}(W \setminus M)} \cap M = W \cap M$ と推察）も残る。

## まだ答えの出ていない小さな問い
1. 点別 CP 開近傍基を持つ $M_3$ 空間の疎閉集合 $M$ に対し、$\overline{B \cap D} = B$ を満たす CP 閉近傍基 $\mathcal{B}$ と $\sigma$-閉離散稠密集合 $D = \bigcup_n D_n$（あるいは $\mathcal{B}$ 自体）を既知補題から自力で同時構成できるか？
2. 展開族 $\mathcal{U}(p)|G(\{p\}, n)$ や `[L-0050]`, `[L-0036]`, `[L-0037]` を用いて、$M$ 上の点別 CP 局所ネットワーク（`[L-0052]`）から $M$ を覆う CP / $\sigma$-CP 開外開基または正則閉 CP 族（`[L-0053](a)`）を構成できるか？
3. もし閉じない場合、`[X-0017]`・`[X-0024]` を避けて点別 CP 局所ネットワークを大域 $\sigma$-CP 外開基へ束ねるために本質的に欠けている構造条件（＝反例空間が破るべき性質）は何か？

## 参照ファイル
- `rounds/R05/briefings/P2.md`（本ブリーフィング）
- `problem/SPEC.md`（厳密定義）
- `literature/requests/Q-0013.md`（Itō 1985・Mizokami 2003 の確認範囲と未確認点の一次報告）

### 証明者の自己点検チェックリスト（R04 改善提案 #5）
- **閲覧制限**：閲覧対象は `briefings/P2.md`、`problem/SPEC.md`、`literature/requests/Q-0013.md` のみに限定し、`Q-0013.md` 内の未証明主張を引用しない。
- **自己完結・再証明禁止**：既定着補題を再証明せず公開主張のみを使用し、引用補題の契約に含まれない不要な括弧注記（例：`[L-0013]` から従わない $H_n = \emptyset$ 注記等）を書かない。各補題の主張・仮定だけで全記号を自己完結させる。
- **一般位相の細部**：(1) 部分空間転用時は閉性と基本開集合制限を 1 行明記、(2) 可算個の clopen 和を clopen とする際は補集合の開性（互いに素な開分割等）を明記し、「可算」の添字範囲（空・有限または $\mathbb{N}$ 添字）を主張・仮定間で一致させる、(3) 基本近傍系の有限交わり閉性と一般可算近傍基からの還元を省略しない。
- **基礎点検**：`SPEC.md` §2 との定義一致、空集合・境界・オフバイワン検算、および `unverified_premises` の明示的申告を行う。
</ブリーフィング R05-P2>
