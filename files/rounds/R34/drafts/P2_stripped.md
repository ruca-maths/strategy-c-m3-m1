# 草稿 R34-P2

## 結果の分類
完全な証明（最終標的の「(S) 型および (W) 型の開いた magnetic 基を持つ `Type 0` の $M_3$ 空間は $M_1$ 空間かつ全点 $x \in C_{\mathrm{CP}}(X)$」、および障害・`[L-0403]` との違いに関する具体例判定の両方を含む）

- **最終の標的の達成状況（別項目）**:
  - **(W) 版**（`Type 0` の任意の $M_3$ 空間が (W) 型の開いた magnetic 基を持てば $M_1$）: **達成（完全な証明）**。Cairns–Junnila–Nyikos 2015（`Q-0031`）は仮定にも使わない自己完結証明。主定理部の依存台帳補題はすべて形式検証済み（`[L-0002]`, `[L-0025]`(b), `[L-0026]`(a), `[L-0035]`）。
  - **(S) 版**（同 (S) 型）: **達成（完全な証明）**。(S) $\Rightarrow$ (W) が自明に成り立つため (W) 版の系として直ちに従う。さらに部分空間遺伝により、全ての部分空間が $M_1$（遺伝的 $M_1$）になることも示した。
  - **全 $M_3$ 空間・孤立点稠密な $M_3$ 空間が (S) 型を持つかの障害と `[L-0403]` との違いの具体例判定**: **達成（反例つき完全な証明）**。(S) 型を持つ $T_1$ 空間では基元がすべて clopen になるため（`[D-L4]`）、蝶ネクタイ空間 $B$（孤立点稠密・第一可算・$M_3$・$M_1$）、$C_k(\mathbb{P}, \mathbb{R})$（$M_3$・$M_1$）、および $\mathbb{R}$ はいずれも **`[L-0403]` を満たすにもかかわらず (S) 型の開いた magnetic 基を一切持たない**。他方で、Arens 空間 $S_2$ は (S) 型（よって (W) 型）を持ち、$B$ と $\mathbb{R}$ は (W) 型を持つ。
- **中間の主張（P2-M）の達成状況（別項目）**:
  - **P2-M (S) 版**: **真（完全な証明）**。`[D-L2]`（より強く $T_3$ だけで $\mathcal{B}_x$ 自体が単一 CP 開近傍基になる）および `[D-L1]`+`[D-L3]`+`[L-0280]`（または `[L-0281]`(1)）のいずれでも全点 $x \in C_{\mathrm{CP}}(X)$ かつ `Proj.IsM1(X)` を得る。
  - **P2-M (W) 版**: **真（完全な証明）**。同じ証明で (W) 型でも全点 $x \in C_{\mathrm{CP}}(X)$ かつ `Proj.IsM1(X)` を得る。
- **未判定として残る点（明示）**:
  - 全ての $M_3$ 空間が **(W) 型** の開いた magnetic 基を持つかどうかは**未判定**（肯定的に決まれば主定理 $M_3 \Rightarrow M_1$ が従う）。
  - $C_k(\mathbb{P}, \mathbb{R})$ が **(W) 型** の開いた magnetic 基を持つかどうかは**未判定**。
  - (W) 型が一般の（非開）部分空間に遺伝するかどうかは**未判定**（開部分空間への遺伝のみ `[D-L4]` で示した）。

## 目標（明示形）と SPEC との関係

### 定義
位相空間 $(X, \tau)$ が **(S) 型**の開いた magnetic 基 $\{\mathcal{B}_x\}_{x \in X}$ を持つとは、各 $x \in X$ に対し族 $\mathcal{B}_x \subseteq \tau$ が存在して次を満たすことである：
1. (B1) $\forall x \in X,\ \forall B \in \mathcal{B}_x,\ x \in B \land B \in \tau$。
2. (B2) $\forall x \in X,\ \forall V \in \tau,\ (x \in V \implies \exists B \in \mathcal{B}_x,\ x \in B \subseteq V)$。
3. (S) $\forall x, y \in X,\ \forall B_x \in \mathcal{B}_x,\ \forall B_y \in \mathcal{B}_y,\ (B_x \cap B_y \neq \emptyset \implies x \in B_y \lor y \in B_x)$。

**(W) 型**は条件 (S) を次に弱めたものである：
3'. (W) $\forall x, y \in X,\ \forall B_x \in \mathcal{B}_x,\ \forall B_y \in \mathcal{B}_y,\ (B_x \cap B_y \neq \emptyset \implies x \in \operatorname{cl}_X(B_y) \lor y \in \operatorname{cl}_X(B_x))$。

（空空間 $X = \emptyset$ の場合は全条件が空に真である。）

### 標的（量化子明示）
- **標的 T1（P2-M 兼 最終標的・(W) 版）**:
  $$\forall (X : \mathrm{Type}_0)\ (\tau : \text{位相}),\quad \bigl(\mathrm{IsM3}(X, \tau) \land (X, \tau)\text{ が (W) 型の開いた magnetic 基を持つ}\bigr) \implies \bigl(C_{\mathrm{CP}}(X) = X \land \mathrm{IsM1}(X, \tau)\bigr).$$
  ここで $\mathrm{IsM3}, \mathrm{IsM1}$ は `problem/SPEC.md` §2.6, §2.4、$C_{\mathrm{CP}}(X)$ は `[L-0188]` の定義による。
- **標的 T2（P2-M 兼 最終標的・(S) 版）**: T1 の (W) を (S) に強めた命題（さらに全部分空間 $(Y, \tau_Y)$ で $\mathrm{IsM1}(Y, \tau_Y)$）。
- **標的 T3（障害・`[L-0403]` との違い・具体例判定）**: 全ての $M_3$ 空間や孤立点稠密な $M_3$ 空間が (S) 型を持つかの真偽、および $S_2$, 蝶ネクタイ空間 $B$, $C_k(\mathbb{P}, \mathbb{R})$（と参考として $\mathbb{R}$）における (S)・(W) の成立・不成立を、特定の近傍族の失敗ではなく空間全体として判定する。

### SPEC との関係・台帳補題による同値な言い換え
- `SPEC.md` §1 の肯定命題 $(P)$（$\forall X : \mathrm{Type}_0,\ \mathrm{IsM3}(X) \Rightarrow \mathrm{IsM1}(X)$）に対し、T1・T2 は追加仮定（(W) / (S) 型の開いた magnetic 基の存在）を課した**十分条件（より弱い主張）**である。
- 与えられた $M_3$ 空間 $X$ について、`[L-0281]`(1)（非形式検証済み）より `Proj.IsM1(X)` $\Leftrightarrow C_{\mathrm{CP}}(X) = X \Leftrightarrow K_H(X) = \emptyset$ は互いに同値である。以下では言い換えの整理にとどめず、**`[D-L1]`+`[D-L3]` で `IsM1(X)` を直接証明**し（形式検証済み補題のみに依存）、**`[D-L2]` で $C_{\mathrm{CP}}(X) = X$ を直接証明**する（$T_3$ のみで成立）。

## 概略（5〜10行）
1. 正則空間 $(X, \tau)$ が (W) 型の開いた magnetic 基 $\{\mathcal{B}_x\}_{x \in X}$ を持つとき、任意の閉集合 $F \subseteq X$ に対し $U(F, W) := \bigcup \{B \subseteq X : \exists x \in F,\ B \in \mathcal{B}_x \land B \subseteq W\}$ とおくと、$\mathcal{O}_F := \{U(F, W) : W \in \tau,\ F \subseteq W\}$ は $F$ の単一 CP 開外開基になる（`[D-L1]`）。要点は、$p \notin \operatorname{cl}_X(U)$（$\forall U \in \mathcal{S}$）のもとで正則性と (B2) から $\operatorname{cl}_X(B_p) \subseteq O$ なる $B_p \in \mathcal{B}_p$ をとると、(W) により $B_p \cap B_x \neq \emptyset$ から $x \in \operatorname{cl}_X(B_p) \subseteq O$ が強制され $p \in \operatorname{cl}_X(F) = F$ に矛盾することである。
2. 同じ議論を単元集合に当てると、$T_3$ 空間が (W) 型を持てば各 $\mathcal{B}_x$ 自体が $x$ の単一 CP 開近傍基をなし、$C_{\mathrm{CP}}(X) = X$ となる（`[D-L2]`）。
3. $M_3$ 空間 $(X, \tau)$ では `[L-0035]` の $\sigma$-離散閉ネットワーク $\mathcal{N} = \bigcup_r \mathcal{N}_r$ の各元 $D \in \mathcal{N}_r$ が `[D-L1]` より単一 CP 開外開基 $\mathcal{O}_D$ を持つ。`[L-0025]`(b) で局所有限開拡大 $\{W_{r, D}\}$ をとり、`[L-0026]`(a) で制限族を貼り合わせれば $\sigma$-CP 開基が得られ、`[L-0002]` の $T_3$ 性と合わせて $\mathrm{IsM1}(X, \tau)$ が従う（`[D-L3]`）。依存台帳補題はすべて形式検証済みである。
4. 他方、(S) 型を持つ $T_1$ 空間では全ての基元 $B \in \mathcal{B}_x$ が clopen になる（`[D-L4]`）。したがって非自明な連結部分集合（または clopen 集合で分離できない相異なる 2 点）を持つ $T_1$ 空間は (S) 型を持たない。
5. これにより、蝶ネクタイ空間 $B$（孤立点稠密・第一可算・$M_3$・$M_1$）と $C_k(\mathbb{P}, \mathbb{R})$（$M_3$・$M_1$）は `[L-0403]` を満たすにもかかわらず (S) 型を一切持たない（`[D-L5]`、`[D-L7]`）。一方、Arens 空間 $S_2$ は (S) 型を持ち（`[D-L6]`）、$B$ と $\mathbb{R}$ は 2 進区間から作る構成で (W) 型を持つ（`[D-L5]`(c)）。

## 補題と証明

### D-L1
- **主張**: $(X, \tau)$ を正則空間（`SPEC.md` §2.1；$X = \emptyset$ を許す。$T_1$ は仮定しない）とし、$\{\mathcal{B}_x\}_{x \in X}$ を $(X, \tau)$ 上の **(W) 型**の開いた magnetic 基とする（とくに (S) 型の場合も含む）。このとき、任意の閉集合 $F \subseteq X$（$F = \emptyset$ や $F = X$ を許す）に対し、
  $$U(F, W) := \bigcup \{B \subseteq X : \exists x \in F,\ B \in \mathcal{B}_x \land B \subseteq W\} \quad (W \in \tau,\ F \subseteq W),$$
  $$\mathcal{O}_F := \{U(F, W) : W \in \tau,\ F \subseteq W\}$$
  とおくと、$\mathcal{O}_F$ は $F$ の単一 CP 開外開基である。すなわち次を満たす：
  - (1) $\mathcal{O}_F \subseteq \tau$。
  - (2) $\forall U \in \mathcal{O}_F,\ F \subseteq U$。
  - (3) $\forall W \in \tau,\ (F \subseteq W \implies \exists U \in \mathcal{O}_F,\ F \subseteq U \subseteq W)$。
  - (4) $\mathcal{O}_F$ は閉包保存（CP）族である（`SPEC.md` §2.2）。
- **依存**: なし（選択公理も不要）。
- **証明**:
  1. (1) の確認：各 $U(F, W)$ は、(B1) より $\tau$ に属する集合 $B$ の任意和（空和なら $\emptyset \in \tau$）であるから $U(F, W) \in \tau$ である。
  2. (2) の確認：$U = U(F, W) \in \mathcal{O}_F$（$W \in \tau,\ F \subseteq W$）をとり、任意の $x \in F$ をとる（$F = \emptyset$ なら空に真）。$x \in F \subseteq W \in \tau$ より (B2) から $x \in B \subseteq W$ なる $B \in \mathcal{B}_x$ が存在する。定義より $B \subseteq U(F, W)$ ゆえ $x \in U(F, W)$ である。
  3. (3) の確認：任意の $W \in \tau$（$F \subseteq W$）に対し $U := U(F, W) \in \mathcal{O}_F$ とおくと、(2) より $F \subseteq U$ であり、定義中の各 $B$ が $B \subseteq W$ を満たすため $U \subseteq W$ である。
  4. (4) の確認：任意の部分族 $\mathcal{S} \subseteq \mathcal{O}_F$ をとる。包含 $\bigcup_{U \in \mathcal{S}} \operatorname{cl}_X(U) \subseteq \operatorname{cl}_X(\bigcup \mathcal{S})$ は閉包の単調性から常に成り立つため、逆包含を示す。任意の $p \in \operatorname{cl}_X(\bigcup \mathcal{S})$ をとる。$\mathcal{S} = \emptyset$ なら $\operatorname{cl}_X(\bigcup \emptyset) = \operatorname{cl}_X(\emptyset) = \emptyset$ で矛盾するゆえ $\mathcal{S} \neq \emptyset$ である。背理法により、すべての $U \in \mathcal{S}$ に対し $p \notin \operatorname{cl}_X(U)$ と仮定する。
  5. **小主張（$p \in \operatorname{cl}_X(F)$）**：任意の $O \in \tau$（$p \in O$）をとる。正則性（`SPEC.md` §2.1 の同値条件：閉集合 $X \setminus O$ と $p \notin X \setminus O$ を分離する互いに素な開集合 $V, V' \in \tau$ をとれば $p \in V \subseteq \operatorname{cl}_X(V) \subseteq X \setminus V' \subseteq O$）より、$p \in V \subseteq \operatorname{cl}_X(V) \subseteq O$ を満たす $V \in \tau$ が存在する。
  6. $p \in V \in \tau$ より (B2) から $p \in B_p \subseteq V$ を満たす $B_p \in \mathcal{B}_p$ をとる。閉包の単調性より $\operatorname{cl}_X(B_p) \subseteq \operatorname{cl}_X(V) \subseteq O$ である。
  7. $p \in B_p \in \tau$ かつ $p \in \operatorname{cl}_X(\bigcup \mathcal{S})$ であるから、$B_p \cap \bigcup \mathcal{S} \neq \emptyset$ である。よってある $U_1 \in \mathcal{S}$ に対し $B_p \cap U_1 \neq \emptyset$ となる。$U_1 \in \mathcal{O}_F$ より $U_1 = U(F, W_1)$（$W_1 \in \tau,\ F \subseteq W_1$）と表せるため、$U(F, W_1)$ の定義から、ある $x \in F$ と $B_x \in \mathcal{B}_x$（$B_x \subseteq W_1$）が存在して $B_p \cap B_x \neq \emptyset$ となる。
  8. 定義より $B_x \subseteq U(F, W_1) = U_1$ であり、閉包の単調性より $\operatorname{cl}_X(B_x) \subseteq \operatorname{cl}_X(U_1)$ である。ステップ 4 の仮定より $p \notin \operatorname{cl}_X(U_1)$ であるから $p \notin \operatorname{cl}_X(B_x)$ である（なお (2) より $x \in F \subseteq U_1 \subseteq \operatorname{cl}_X(U_1)$ であるから、特に $p \neq x$ も成り立つ）。
  9. $B_p \in \mathcal{B}_p$、$B_x \in \mathcal{B}_x$、$B_p \cap B_x \neq \emptyset$ に条件 (W) を適用すると $p \in \operatorname{cl}_X(B_x) \lor x \in \operatorname{cl}_X(B_p)$ を得る。ステップ 8 より前者は偽ゆえ $x \in \operatorname{cl}_X(B_p)$ である。ステップ 6 より $\operatorname{cl}_X(B_p) \subseteq O$ かつ $x \in F$ であるから $x \in O \cap F$、すなわち $O \cap F \neq \emptyset$ を得る。$O \in \tau$（$p \in O$）は任意であったから $p \in \operatorname{cl}_X(F)$ である。
  10. $F$ は閉集合ゆえ $p \in \operatorname{cl}_X(F) = F$ である。ステップ 4 より $\mathcal{S} \neq \emptyset$ であるから元 $U_0 \in \mathcal{S}$ を 1 つとると、(2) より $p \in F \subseteq U_0 \subseteq \operatorname{cl}_X(U_0)$ となり、ステップ 4 の仮定に矛盾する。したがってある $U \in \mathcal{S}$ で $p \in \operatorname{cl}_X(U)$ である。よって $\mathcal{O}_F$ は CP 族である。∎

（注：条件 (S) を満たせば任意の集合 $B$ で $B \subseteq \operatorname{cl}_X(B)$ より直ちに条件 (W) を満たすため、`[D-L1]` は (S) 型でも成り立つ。）

### D-L2
- **主張**: $(X, \tau)$ を $T_3$ 空間（$T_1$ かつ正則、`SPEC.md` §2.1；$X = \emptyset$ を許す）とし、$\{\mathcal{B}_x\}_{x \in X}$ を $(X, \tau)$ 上の **(W) 型**の開いた magnetic 基とする（とくに (S) 型を含む）。このとき、すべての $x \in X$ に対して $\mathcal{B}_x$ 自体が $X$ における $x$ の単一 CP 開近傍基であり、したがって $C_{\mathrm{CP}}(X) = X$（`[L-0188]` の定義）である。
- **依存**: なし（定義は `[L-0188]` を参照）。
- **証明**:
  1. $X = \emptyset$ なら主張は空に真である。以下 $x \in X$ を固定する。(B1)(B2) より $\mathcal{B}_x$ は $x$ の開近傍基であるから、CP 性のみを示す。
  2. 任意の部分族 $\mathcal{S} \subseteq \mathcal{B}_x$ と $p \in \operatorname{cl}_X(\bigcup \mathcal{S})$ をとる（逆包含 $\bigcup_{B \in \mathcal{S}} \operatorname{cl}_X(B) \subseteq \operatorname{cl}_X(\bigcup \mathcal{S})$ は常に成り立つ）。$\mathcal{S} = \emptyset$ なら $\operatorname{cl}_X(\emptyset) = \emptyset$ で矛盾するゆえ $\mathcal{S} \neq \emptyset$ である。
  3. 場合 $p = x$：任意の $B \in \mathcal{S}$ をとれば (B1) より $p = x \in B \subseteq \operatorname{cl}_X(B)$ である。
  4. 場合 $p \neq x$：$T_1$ 性より $\{x\}$ は閉集合で $p \in X \setminus \{x\} \in \tau$ である。正則性（`SPEC.md` §2.1）により互いに素な開集合 $V, V' \in \tau$ で $p \in V$ かつ $\{x\} \subseteq V'$ を満たすものをとれば $\operatorname{cl}_X(V) \subseteq X \setminus V' \subseteq X \setminus \{x\}$、よって $x \notin \operatorname{cl}_X(V)$ である。
  5. $p \in V \in \tau$ より (B2) から $p \in B_p \subseteq V$ なる $B_p \in \mathcal{B}_p$ をとると、$\operatorname{cl}_X(B_p) \subseteq \operatorname{cl}_X(V)$ より $x \notin \operatorname{cl}_X(B_p)$ である。
  6. $p \in B_p \in \tau$ かつ $p \in \operatorname{cl}_X(\bigcup \mathcal{S})$ より、ある $B \in \mathcal{S} \subseteq \mathcal{B}_x$ で $B_p \cap B \neq \emptyset$ となる。条件 (W) より $p \in \operatorname{cl}_X(B) \lor x \in \operatorname{cl}_X(B_p)$ であるが、ステップ 5 より後者は偽ゆえ $p \in \operatorname{cl}_X(B)$ を得る。以上より $\mathcal{B}_x$ は CP 族であり、$x \in C_{\mathrm{CP}}(X)$ である。∎

### D-L3
- **主張**: $(X, \tau)$ を `Type 0` の $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`；$X = \emptyset$ を許す）とする。もしすべての閉集合 $F \subseteq X$ が単一 CP 開外開基 $\mathcal{O}_F$（`[D-L1]` の (1)–(4) を満たす族）を持つならば、$(X, \tau)$ は $M_1$ 空間（`SPEC.md` §2.4 / `Proj.IsM1`）である。
- **依存**: `[L-0002]`（形式検証済み）、`[L-0025]`(b)（形式検証済み）、`[L-0026]`(a)（形式検証済み）、`[L-0035]`（形式検証済み）。（注：選択公理を仮定する。）
- **証明**:
  1. $X = \emptyset$ のとき、$T_1$ 性および正則性は空に真であり、すべての $r \in \mathbb{N}$ で $\mathcal{B}_r := \emptyset$ とおけば $\mathcal{B} := \bigcup_{r \in \mathbb{N}} \mathcal{B}_r = \emptyset$ は空に $\sigma$-CP 開基をなすため `Proj.IsM1(X)` が成り立つ。以下 $X \neq \emptyset$ とする。
  2. `[L-0002]` より $(X, \tau)$ は $T_3$ 空間（$T_1$ かつ正則）である。
  3. `[L-0035]` より $(X, \tau)$ の $\sigma$-離散閉ネットワーク $\mathcal{N} = \bigcup_{r \in \mathbb{N}} \mathcal{N}_r$ をとる。すなわち、各 $r \in \mathbb{N}$ で $\mathcal{N}_r$ は離散閉集合族（各 $D \in \mathcal{N}_r$ は閉集合であり、任意の $z \in X$ に対し $\{D \in \mathcal{N}_r : O_z \cap D \neq \emptyset\}$ の濃度が $\le 1$、とくに有限となる開近傍 $O_z \in \tau$ が存在）であり、任意の $x \in X$ と $U \in \tau$（$x \in U$）に対しある $r \in \mathbb{N}$ と $D \in \mathcal{N}_r$ で $x \in D \subseteq U$ となる。
  4. 各 $r \in \mathbb{N}$ に対し、添字集合を $A_r := \mathcal{N}_r$ とした添字付き族 $\{D : D \in \mathcal{N}_r\}$ はステップ 3 より局所有限である。よって `[L-0025]`(b) により、すべての $D \in \mathcal{N}_r$ に対し $D \subseteq W_{r, D} \in \tau$ を満たす局所有限な開集合族 $\{W_{r, D} : D \in \mathcal{N}_r\}$ が存在する（$\mathcal{N}_r = \emptyset$ や $\emptyset \in \mathcal{N}_r$ でも成り立つ）。
  5. 仮定（および選択公理）により、各 $r \in \mathbb{N}$・各 $D \in \mathcal{N}_r$ について閉集合 $D$ の単一 CP 開外開基 $\mathcal{O}_D \subseteq \tau$ を 1 つ固定し、$\mathcal{C}_{r, D} := \{O \in \mathcal{O}_D : O \subseteq W_{r, D}\}$ とおく。各 $\mathcal{C}_{r, D}$ は $\mathcal{O}_D$ の部分族であるから CP 開族（任意の部分族 $\mathcal{A}' \subseteq \mathcal{C}_{r, D}$ は $\mathcal{O}_D$ の部分族でもあるため閉包保存）であり、すべての $O \in \mathcal{C}_{r, D}$ が $O \subseteq W_{r, D}$ を満たす。
  6. 各 $r \in \mathbb{N}$ に対し $\mathcal{B}_r := \bigcup_{D \in \mathcal{N}_r} \mathcal{C}_{r, D}$ とおく。各 $\mathcal{C}_{r, D} \subseteq \tau$ より $\mathcal{B}_r \subseteq \tau$ である。また局所有限族 $\{W_{r, D} : D \in \mathcal{N}_r\}$ と CP 族 $\{\mathcal{C}_{r, D}\}_{D \in \mathcal{N}_r}$ へ `[L-0026]`(a) を適用することで、$\mathcal{B}_r$ は CP 開族である（$\mathcal{N}_r = \emptyset$ のときも $\mathcal{B}_r = \emptyset$ は CP 開族）。
  7. $\mathcal{B} := \bigcup_{r \in \mathbb{N}} \mathcal{B}_r$ とおくと、ステップ 6 より $\mathcal{B}$ は $\sigma$-CP 開族（`SPEC.md` §2.3）である。開基性を確認するため、任意の $x \in X$ と任意の $U \in \tau$（$x \in U$）をとる。ステップ 3 のネットワーク性より、ある $r \in \mathbb{N}$ と $D \in \mathcal{N}_r$ で $x \in D \subseteq U$ となる。ステップ 4 より $D \subseteq U \cap W_{r, D} \in \tau$ であるから、$\mathcal{O}_D$ の外開基性より $D \subseteq O \subseteq U \cap W_{r, D}$ を満たす $O \in \mathcal{O}_D$ が存在する。すると $O \in \mathcal{C}_{r, D} \subseteq \mathcal{B}_r \subseteq \mathcal{B}$ かつ $x \in D \subseteq O \subseteq U$ である。
  8. ステップ 2 の $T_3$ 性とステップ 7 の $\sigma$-CP 開基の存在により、$(X, \tau)$ は $M_1$ 空間（`SPEC.md` §2.4 / `Proj.IsM1`）である。∎

（注：`[D-L3]` は非形式検証済みの `[L-0033]`(2) を使っても同じ結論が出るが、ここでは形式検証済み補題 `[L-0002]`, `[L-0025]`(b), `[L-0026]`(a), `[L-0035]` のみに依存させて直接証明した。また `[D-L1]` を明示構成として `[D-L3]` に代入すれば、ステップ 5 の $\mathcal{O}_D$ の選択に選択公理は不要である。）

### D-L4
- **主張**: $(X, \tau)$ を $T_1$ 位相空間（$X = \emptyset$ を許す）とする。
  - (1) $\{\mathcal{B}_x\}_{x \in X}$ が $(X, \tau)$ 上の **(S) 型**の開いた magnetic 基ならば、すべての $x \in X$ とすべての $B \in \mathcal{B}_x$ に対し、$B$ は $X$ で閉集合（したがって clopen）である。
  - (2) もし $X$ 内に相異なる 2 点 $x, y \in X$ を含む連結部分集合 $C \subseteq X$（部分空間位相 $\tau_C$）が存在するならば、$(X, \tau)$ は (S) 型の開いた magnetic 基を**持たない**。
  - (3)（部分空間への遺伝）(S) 型は任意の位相空間の任意の部分空間 $(Y, \tau_Y)$ に制限 $\{\{B \cap Y : B \in \mathcal{B}_y\}\}_{y \in Y}$ によって遺伝する。また (W) 型は任意の位相空間の任意の**開**部分空間 $(Y, \tau_Y)$（$Y \in \tau$）に同じ制限によって遺伝する。
- **依存**: なし。
- **証明**:
  1. (1) の証明：$x \in X$ および $B_x \in \mathcal{B}_x$ をとる。$B_x$ が閉集合であることを示すため、任意の $p \in X \setminus B_x$ をとる（$X \setminus B_x = \emptyset$ なら $B_x = X$ は閉）。(B1) より $x \in B_x$ であるから $p \neq x$ である。$T_1$ 性より $\{x\}$ は閉集合、すなわち $p \in X \setminus \{x\} \in \tau$ である。(B2) より $p \in B_p \subseteq X \setminus \{x\}$ なる $B_p \in \mathcal{B}_p$ をとれば $x \notin B_p$ である。いま $p \notin B_x$ かつ $x \notin B_p$ であるから、(S) の対偶より $B_x \cap B_p = \emptyset$ である。$B_p \in \tau$ は $B_x$ と交わらない $p$ の開近傍であるから $p \notin \operatorname{cl}_X(B_x)$ である。よって $\operatorname{cl}_X(B_x) \subseteq B_x$ であり、$B_x \in \tau$ と合わせて $B_x$ は clopen である。
  2. (2) の証明：背理法により $(X, \tau)$ が (S) 型の開いた magnetic 基 $\{\mathcal{B}_z\}_{z \in X}$ を持つと仮定する。$x, y \in C$（$x \neq y$）をとり、$T_1$ 性より $x \in X \setminus \{y\} \in \tau$ であるから (B2) により $x \in B_x \subseteq X \setminus \{y\}$ なる $B_x \in \mathcal{B}_x$ をとる。(1) より $B_x$ は clopen であるから、$U_1 := B_x \cap C$ と $U_2 := (X \setminus B_x) \cap C$ は $C$ の互いに素な相対開集合で $C = U_1 \cup U_2$ を満たし、$x \in U_1$ かつ $y \in U_2$ より共に非空である。これは $C$ の連結性に矛盾する。
  3. (3) の証明：$(Y, \tau_Y)$ を任意の部分空間とし、$\mathcal{B}^Y_y := \{B \cap Y : B \in \mathcal{B}_y\}$（$y \in Y$）とおく。$\mathcal{B}^Y_y$ の各元は $y$ を含む $\tau_Y$-開集合であり、任意の $V \cap Y \in \tau_Y$（$V \in \tau,\ y \in V$）に対し (B2) より $y \in B \subseteq V$ なる $B \in \mathcal{B}_y$ をとれば $y \in B \cap Y \subseteq V \cap Y$ ゆえ開近傍基をなす。(S) の場合、$x, y \in Y$、$B_x \in \mathcal{B}_x$、$B_y \in \mathcal{B}_y$ について $(B_x \cap Y) \cap (B_y \cap Y) \neq \emptyset$ ならば $B_x \cap B_y \neq \emptyset$、ゆえに (S) より $x \in B_y \lor y \in B_x$、$x, y \in Y$ と合わせて $x \in B_y \cap Y \lor y \in B_x \cap Y$ が成り立つ。(W) かつ $Y \in \tau$ の場合、同様に $(B_x \cap Y) \cap (B_y \cap Y) \neq \emptyset$ から (W) より $x \in \operatorname{cl}_X(B_y) \lor y \in \operatorname{cl}_X(B_x)$ を得る。一般に $Y \in \tau$ かつ $A \subseteq X$ のとき $\operatorname{cl}_X(A) \cap Y \subseteq \operatorname{cl}_Y(A \cap Y)$ である（$q \in \operatorname{cl}_X(A) \cap Y$ と任意の $O \in \tau_Y$（$q \in O$）に対し $Y \in \tau$ より $O \in \tau$ であるから $O \cap A \neq \emptyset$、$O \subseteq Y$ ゆえ $O \cap (A \cap Y) = O \cap A \neq \emptyset$）。よって $x \in \operatorname{cl}_Y(B_y \cap Y) \lor y \in \operatorname{cl}_Y(B_x \cap Y)$ が成り立つ。∎

### D-L5
- **主張**: `[L-0015]` の蝶ネクタイ空間 $(B, \tau_B)$（$B = \mathbb{R}^2$、$v \neq 0$ は孤立、$(x, 0)$ の基本近傍は $T(x, r) = \{(x, 0)\} \cup \{(u, v) \in \mathbb{R}^2 : |u - x| < r,\ |v| < r|u - x|\}$）について次が成り立つ（また副産物として通常の Euclid 位相を入れた $\mathbb{R}$ についても同じ (b)(c) の結論が成り立つ）：
  - (a) $(B, \tau_B)$ は無限非離散の $T_1$・第一可算・$M_3$・$M_1$ 空間であり、孤立点全体 $D := \{(u, v) \in B : v \neq 0\}$ は $B$ で稠密である。
  - (b) $(B, \tau_B)$ は `[L-0403]` の結論を満たすが、**(S) 型の開いた magnetic 基を一切持たない**（通常の $\mathbb{R}$ も同様）。
  - (c) $(B, \tau_B)$ および通常の $\mathbb{R}$ は、それぞれ **(W) 型の開いた magnetic 基を持つ**。
- **依存**: `[L-0015]`（非形式検証済み）、`[L-0100]`（非形式検証済み、$\mathbb{R}$ の $M_3$ 性のみ）、`[L-0403]`（非形式検証済み）、`[D-L4]`、`[標準: ℝ の通常位相における連結性]`。
- **証明**:
  1. (a) の証明：$T_1$・第一可算・$M_3$・$M_1$ 性は `[L-0015]`(a)(b)(c) による。$B = \mathbb{R}^2$ は無限であり、$(0, 0)$ は非孤立である（任意の $r > 0$ で $(r/2, r^2/4) \in T(0, r)$）。各 $(u, v) \in D$ は定義より単元集合が開なので孤立点である。稠密性を示すため、任意の非空開集合 $U \in \tau_B$ と $p \in U$ をとる。$p \in D$ なら $p \in U \cap D$。$p = (x, 0)$ なら基本近傍性より $r > 0$ が存在して $T(x, r) \subseteq U$ となる。このとき点 $q := (x + \frac{r}{2}, \frac{r^2}{4})$ は $|(x + \frac{r}{2}) - x| = \frac{r}{2} < r$ かつ $|\frac{r^2}{4}| = \frac{r^2}{4} < \frac{r^2}{2} = r \cdot \frac{r}{2}$ かつ $\frac{r^2}{4} > 0$ を満たすため $q \in T(x, r) \cap D \subseteq U \cap D$ である。よって $D$ は $B$ で稠密である。
  2. (b) の証明：$(B, \tau_B)$ は $M_3$（`[L-0015]`(b)）、$\mathbb{R}$ も距離空間なので $M_3$（`[L-0100]`）ゆえ、どちらも `[L-0403]` の仮定を満たし結論が成り立つ。$T_1$ 空間 $\mathbb{R}$ は連結かつ相異なる 2 点 $0, 1 \in \mathbb{R}$ を持つため、`[D-L4]`(2) より (S) 型の開いた magnetic 基を持たない。$B$ については、写像 $\iota : \mathbb{R} \to B,\ \iota(x) := (x, 0)$ が連続であることを示す：任意の $x \in \mathbb{R}$ と任意の $U \in \tau_B$（$(x, 0) \in U$）に対し、ある $r > 0$ で $T(x, r) \subseteq U$ となる。任意の $u \in (x - r, x + r)$ に対し、$u = x$ なら $\iota(u) = (x, 0) \in T(x, r)$、$u \neq x$ なら $|u - x| < r$ かつ $|0| = 0 < r|u - x|$ より $\iota(u) = (u, 0) \in T(x, r)$ である。よって $(x - r, x + r) \subseteq \iota^{-1}(U)$ となり $\iota$ は連続である。したがって像 $C := \iota(\mathbb{R}) = \mathbb{R} \times \{0\} \subseteq B$ は連結部分集合であり、相異なる 2 点 $(0, 0), (1, 0) \in C$ を含む。`[L-0015]`(a) の $T_1$ 性と `[D-L4]`(2) より、$(B, \tau_B)$ は (S) 型の開いた magnetic 基を一切持たない。
  3. (c) の準備（$\mathbb{R}$ 上の 2 進区間族）：各 $n \in \mathbb{N}$ に対し $G_n := \{k \cdot 2^{-n} : k \in \mathbb{Z}\} \subseteq \mathbb{R}$ とおく（$G_n \subseteq G_{n+1}$）。各 $x \in \mathbb{R}$ と $n \in \mathbb{N}$ に対し、$\mathbb{R}$ の開区間 $I_n(x)$ を次で定義する：
     - $x \in G_n$ のとき $I_n(x) := (x - 2^{-n}, x + 2^{-n})$。
     - $x \notin G_n$ のとき $k_n(x) := \lfloor 2^n x \rfloor \in \mathbb{Z}$ とおき、$I_n(x) := (k_n(x) \cdot 2^{-n}, (k_n(x) + 1) \cdot 2^{-n})$。
     次を確かめる：
     - (i) すべての $x \in \mathbb{R},\ n \in \mathbb{N}$ で $x \in I_n(x)$ かつ $\forall u \in I_n(x),\ |u - x| < 2^{-n}$：$x \in G_n$ なら明らか。$x \notin G_n$ なら $2^n x \notin \mathbb{Z}$ ゆえ $k_n(x) < 2^n x < k_n(x) + 1$、よって $x \in I_n(x)$ であり、長さ $2^{-n}$ の開区間内の 2 点 $u, x$ の差は $|u - x| < 2^{-n}$ である。
     - (ii) すべての $x, y \in \mathbb{R},\ n, m \in \mathbb{N}$ で $I_n(x) \cap I_m(y) \neq \emptyset \implies x \in \operatorname{cl}_{\mathbb{R}}(I_m(y)) \lor y \in \operatorname{cl}_{\mathbb{R}}(I_n(x))$：対称性より $n \le m$ としてよく、$y \in \operatorname{cl}_{\mathbb{R}}(I_n(x))$ を示す。$u \in I_n(x) \cap I_m(y)$ をとる。$I_n(x) = (a, b)$ と書くと、どちらの場合も $a, b \in G_n \subseteq G_m$ であるから、ある $\alpha, \beta \in \mathbb{Z}$ で $a = \alpha 2^{-m},\ b = \beta 2^{-m}$ かつ $\operatorname{cl}_{\mathbb{R}}(I_n(x)) = [a, b]$ と表せる。
       - 場合 $y \notin G_m$：$j := k_m(y) \in \mathbb{Z}$ とおくと $I_m(y) = (j 2^{-m}, (j+1) 2^{-m})$。$u \in (a, b) \cap I_m(y)$ より $\alpha 2^{-m} < u < (j+1) 2^{-m}$（よって整数性より $\alpha \le j$）かつ $j 2^{-m} < u < \beta 2^{-m}$（よって整数性より $j+1 \le \beta$）。したがって $a \le j 2^{-m} < y < (j+1) 2^{-m} \le b$、すなわち $y \in [a, b]$。
       - 場合 $y \in G_m$：$y = j 2^{-m}$（$j \in \mathbb{Z}$）とおくと $I_m(y) = ((j-1) 2^{-m}, (j+1) 2^{-m})$。$u \in (a, b) \cap I_m(y)$ より $\alpha 2^{-m} < u < (j+1) 2^{-m}$（よって $\alpha \le j$）かつ $(j-1) 2^{-m} < u < \beta 2^{-m}$（よって $j \le \beta$）。したがって $a \le j 2^{-m} = y \le b$、すなわち $y \in [a, b]$。
     (i)(ii) より、通常の $\mathbb{R}$ 上では $\{\{I_n(x) : n \in \mathbb{N}\}\}_{x \in \mathbb{R}}$ が (W) 型の開いた magnetic 基をなす（任意の開区間 $(x - \varepsilon, x + \varepsilon)$ に対し $2^{-n} < \varepsilon$ なる $n$ をとれば $x \in I_n(x) \subseteq (x - \varepsilon, x + \varepsilon)$）。
  4. (c) の証明（蝶ネクタイ空間 $B$）：各点 $p \in B$ に族 $\mathcal{B}_p$ を次で定める。
     - $p = (u, v)$（$v \neq 0$）のとき：$\mathcal{B}_p := \{\{p\}\}$。
     - $p = (x, 0)$（$x \in \mathbb{R}$）のとき：各 $n \in \mathbb{N}$ に対し
       $$W_n(x) := \{(x, 0)\} \cup \{(u, v) \in \mathbb{R}^2 : u \in I_n(x),\ |v| < 2^{-n}|u - x|\}$$
       とおき、$\mathcal{B}_{(x, 0)} := \{W_n(x) : n \in \mathbb{N}\}$。
  5. **開性と点所属**：$v \neq 0$ では $\{p\} \in \tau_B$。$(x, 0) \in W_n(x)$ は定義による。$W_n(x) \in \tau_B$ を示すため $q \in W_n(x)$ を任意にとり、$I_n(x) = (a, b)$ と書く。
     - $q = (u, v)$（$v \neq 0$）なら $\{q\} \in \tau_B$ かつ $q \in \{q\} \subseteq W_n(x)$。
     - $q = (x, 0)$ なら $\delta := \min(x - a, b - x, 2^{-n}) > 0$ とおく。任意の $(u, v) \in T(x, \delta)$ について、$(u, v) = (x, 0)$ なら $W_n(x)$ に属し、そうでなければ $|u - x| < \delta \le \min(x - a, b - x)$ より $u \in (a, b) = I_n(x)$ かつ $|v| < \delta|u - x| \le 2^{-n}|u - x|$ ゆえ $(u, v) \in W_n(x)$。よって $T(x, \delta) \subseteq W_n(x)$。
     - $q = (y, 0)$（$y \in I_n(x) \setminus \{x\}$）なら $d := \min(y - a, b - y, |y - x|) > 0$、$\delta := \min(\frac{d}{2}, \sqrt{d \cdot 2^{-n-1}}) > 0$ とおく。任意の $(u, v) \in T(y, \delta)$ について、$(u, v) = (y, 0)$ なら $|0| = 0 < 2^{-n}|y - x|$ ゆえ $W_n(x)$ に属し、そうでなければ $|u - y| < \delta \le \frac{d}{2}$ より $u \in (a, b) = I_n(x)$ かつ $|u - x| \ge |y - x| - |u - y| > d - \frac{d}{2} = \frac{d}{2} > 0$ である。また $v = 0$ なら $|v| = 0 < 2^{-n}|u - x|$、$v \neq 0$ なら $|v| < \delta|u - y| < \delta^2 \le d \cdot 2^{-n-1} = 2^{-n} \cdot \frac{d}{2} < 2^{-n}|u - x|$ ゆえ $(u, v) \in W_n(x)$。よって $T(y, \delta) \subseteq W_n(x)$。
     以上より $W_n(x) \in \tau_B$ である。
  6. **開近傍基性**：$v \neq 0$ では $\{p\}$ がすべての開近傍に含まれる。$p = (x, 0)$ と $U \in \tau_B$（$(x, 0) \in U$）に対し、$r > 0$ を $T(x, r) \subseteq U$ となるようにとり、$2^{-n} < r$ なる $n \in \mathbb{N}$ を選ぶ。任意の $(u, v) \in W_n(x)$ について、$(u, v) = (x, 0)$ なら $T(x, r)$ に属し、そうでなければ $|v| < 2^{-n}|u - x|$ より $|u - x| > 0$（$|u - x| = 0$ だと $|v| < 0$ で矛盾）、さらに (i) より $|u - x| < 2^{-n} < r$、かつ $|v| < 2^{-n}|u - x| < r|u - x|$ ゆえ $(u, v) \in T(x, r) \subseteq U$ である。
  7. **条件 (W)**：$p, q \in B$、$B_p \in \mathcal{B}_p$、$B_q \in \mathcal{B}_q$ が $B_p \cap B_q \neq \emptyset$ を満たすとする。
     - $p = (u, v)$（$v \neq 0$）なら $B_p = \{p\}$ より $p \in B_q \subseteq \operatorname{cl}_B(B_q)$。$q = (u, v)$（$v \neq 0$）なら対称に $q \in B_p \subseteq \operatorname{cl}_B(B_p)$。
     - $p = (x, 0)$、$q = (y, 0)$、$B_p = W_n(x)$、$B_q = W_m(y)$ のとき：$(u, v) \in W_n(x) \cap W_m(y)$ をとる。定義と (i) より $u \in I_n(x) \cap I_m(y)$ である。ステップ 3(ii) より $x \in \operatorname{cl}_{\mathbb{R}}(I_m(y))$ または $y \in \operatorname{cl}_{\mathbb{R}}(I_n(x))$ である。対称性より $y \in \operatorname{cl}_{\mathbb{R}}(I_n(x))$ とし、$q = (y, 0) \in \operatorname{cl}_B(W_n(x))$ を示す。任意の $O \in \tau_B$（$(y, 0) \in O$）に対し $r > 0$ を $T(y, r) \subseteq O$ となるようにとる。$y \in \operatorname{cl}_{\mathbb{R}}(I_n(x))$ より $J := (y - r, y + r) \cap I_n(x)$ は空でない開区間 $(c, d)$（$c < d$）である。$u' := \frac{c+d}{2}$ が $x$ と等しければ $u' := \frac{3c+d}{4}$ に取り替えることで $u' \in J \setminus \{x\}$ を得る。すると $u' \in I_n(x) \setminus \{x\}$ かつ $|0| = 0 < 2^{-n}|u' - x|$ より $(u', 0) \in W_n(x)$ であり、また $|u' - y| < r$（$u' = y$ なら直接、$u' \neq y$ なら $|0| = 0 < r|u' - y|$）より $(u', 0) \in T(y, r) \subseteq O$ である。よって $O \cap W_n(x) \neq \emptyset$ となり、$(y, 0) \in \operatorname{cl}_B(W_n(x))$ である。∎

### D-L6
- **主張**: `[L-0018]` の Arens 空間 $(S_2, \tau)$（台集合 $X = \{\infty\} \cup \{x_i : i \in \mathbb{N}\} \cup \{p_{i, j} : i, j \in \mathbb{N}\}$）は無限非離散の $T_1$・$M_3$・$M_1$ 空間であり（$\infty$ で非第一可算）、**(S) 型**（したがって **(W) 型**）の開いた magnetic 基を持つ。
- **依存**: `[L-0018]`（非形式検証済み）。
- **証明**:
  1. $T_1$・$\infty$ 非第一可算・$M_3$・$M_1$ 性（および無限非離散性）は `[L-0018]` による。
  2. 各点 $a \in X$ に対し族 $\mathcal{B}_a$ を次で定める：
     - $a = p_{i, j}$：$\mathcal{B}_{p_{i, j}} := \{\{p_{i, j}\}\}$。
     - $a = x_i$：各 $m \in \mathbb{N}$ で $D_{i, m} := \{x_i\} \cup \{p_{i, k} : k \ge m\}$ とおき、$\mathcal{B}_{x_i} := \{D_{i, m} : m \in \mathbb{N}\}$。
     - $a = \infty$：各 $U \in \tau$（$\infty \in U$）で $G(U) := U \setminus \{p_{i, j} : x_i \notin U,\ j \in \mathbb{N}\}$ とおき、$\mathcal{B}_\infty := \{G(U) : \infty \in U \in \tau\}$。
  3. **開近傍基性**：
     - $a = p_{i, j}$：`[L-0018]` の条件 (a) より孤立点ゆえ明らか。
     - $a = x_i$：$x_i \in D_{i, m}$ かつ $\{j \in \mathbb{N} : p_{i, j} \notin D_{i, m}\} = \{j \in \mathbb{N} : j < m\}$ が有限ゆえ `[L-0018]` の条件 (b) より $D_{i, m} \in \tau$。また $x_i \in U \in \tau$ なら $F := \{j \in \mathbb{N} : p_{i, j} \notin U\}$ が有限なので、$F = \emptyset$ なら $m := 0$、$F \neq \emptyset$ なら $m := 1 + \max F$ とおけば $D_{i, m} \subseteq U$。
     - $a = \infty$：$\infty \in G(U) \subseteq U$ である。任意の $i \in \mathbb{N}$ について $x_i \in G(U) \iff x_i \in U$ であり、$x_i \in U$ のときは $p_{i, j}$ を 1 つも除かないため $\{j : p_{i, j} \notin G(U)\} = \{j : p_{i, j} \notin U\}$ である。よって `[L-0018]` の条件 (b)(c) より $G(U) \in \tau$ である。また $G(U) \subseteq U$ より $\mathcal{B}_\infty$ は $\infty$ の開近傍基である。なお定義より、すべての $i, k \in \mathbb{N}$ で $p_{i, k} \in G(U) \implies x_i \in U \implies x_i \in G(U)$ が成り立つ（$\star$）。
  4. **条件 (S)**：$a, b \in X$、$B_a \in \mathcal{B}_a$、$B_b \in \mathcal{B}_b$ が $B_a \cap B_b \neq \emptyset$ を満たすとする。全 6 通りを網羅する：
     - 場合 1：$a = p_{i, j}$。$B_a = \{p_{i, j}\}$ より $a \in B_b$。
     - 場合 2：$b = p_{i, j}$。対称に $b \in B_a$。
     - 場合 3：$a = x_i,\ b = x_{i'}$。$B_a = D_{i, m},\ B_b = D_{i', m'}$ が交わるので $i = i'$ である。$m \le m'$ なら $b = x_i \in D_{i, m} = B_a$、$m' < m$ なら $a = x_i \in D_{i, m'} = B_b$。
     - 場合 4：$a = x_i,\ b = \infty$。$B_a = D_{i, m},\ B_b = G(U)$ とし、$z \in D_{i, m} \cap G(U)$ をとる。$z = x_i$ なら $a = x_i \in G(U) = B_b$。$z = p_{i, k}$（$k \ge m$）なら ($\star$) より $a = x_i \in G(U) = B_b$。
     - 場合 5：$a = \infty,\ b = x_i$。場合 4 と対称に $b \in B_a$。
     - 場合 6：$a = \infty,\ b = \infty$。$a = \infty \in B_b$。
     以上より $\{\mathcal{B}_a\}_{a \in X}$ は (S) 型（よって (W) 型）の開いた magnetic 基である。∎

### D-L7
- **主張**: $C_k(\mathbb{P}, \mathbb{R})$（`[L-0030]`、`[L-0269]` のコンパクト開位相空間）は無限非離散の $T_1$・$M_3$・$M_1$ 空間であり、`[L-0403]` の結論を満たすが、**(S) 型の開いた magnetic 基を一切持たない**。（(W) 型の成否は本草稿では未判定。）
- **依存**: `[L-0006]`（形式検証済み）、`[L-0030]`(1)(3)（非形式検証済み）、`[L-0269]`(2)（非形式検証済み）、`[L-0403]`（非形式検証済み）、`[D-L4]`。
- **証明**:
  1. `[L-0269]`(2) より $C_k(\mathbb{P}, \mathbb{R})$ は $M_1$ 空間であり、`[L-0006]` より $M_3$ 空間（よって `[L-0403]` の結論が成り立つ）である。また `[L-0030]`(1) より $T_1$ 空間である。
  2. `[L-0030]`(3) より $C_k(\mathbb{P}, \mathbb{R})$ は弧状連結（したがって連結。また非離散かつ無限：定数関数 $t \mapsto t \cdot \mathbf{1}$ の族を含む）であり、相異なる 2 点として定数関数 $\mathbf{0}$ と定数関数 $\mathbf{1}$（$0^\omega \in \mathbb{P}$ で $\mathbf{0}(0^\omega) = 0 \neq 1 = \mathbf{1}(0^\omega)$）を含む。
  3. `[D-L4]`(2) を $C := C_k(\mathbb{P}, \mathbb{R})$ に適用すると、$C_k(\mathbb{P}, \mathbb{R})$ は (S) 型の開いた magnetic 基を一切持たない。∎

## 目標の証明（または反例）

### 1. 標的 T1（(W) 版の最終標的および P2-M (W) 版）の証明
1. $(X, \tau)$ を `Type 0` の $M_3$ 空間とし、(W) 型の開いた magnetic 基 $\{\mathcal{B}_x\}_{x \in X}$ を持つとする。
2. `[L-0002]`（形式検証済み）より $(X, \tau)$ は $T_3$ 空間（$T_1$ かつ正則）である。
3. **`[D-L2]`（P2-M (W) 版の証明）**：ステップ 2 より、すべての $x \in X$ に対し $\mathcal{B}_x$ 自体が $x$ の単一 CP 開近傍基をなし、$C_{\mathrm{CP}}(X) = X$ である。
4. **最終標的 (W) 版（`Proj.IsM1(X)`）の証明**：ステップ 2 の正則性と `[D-L1]` により、$(X, \tau)$ のすべての閉集合 $F \subseteq X$ は単一 CP 開外開基 $\mathcal{O}_F$ を持つ。したがって `[D-L3]` により、`Proj.IsM1(X)`（`SPEC.md` §2.4）が成り立つ。（別証明として、ステップ 3 と `[L-0281]`(1)（非形式検証済み）からも直ちに `Proj.IsM1(X)` が従い、逆に `Proj.IsM1(X)` と `[L-0280]`（形式検証済み）からも $C_{\mathrm{CP}}(X) = X$ が従う。）∎

### 2. 標的 T2（(S) 版の最終標的および P2-M (S) 版）の証明
1. $(X, \tau)$ を `Type 0` の $M_3$ 空間とし、(S) 型の開いた magnetic 基 $\{\mathcal{B}_x\}_{x \in X}$ を持つとする。
2. 任意の $A \subseteq X$ で $A \subseteq \operatorname{cl}_X(A)$ であるから、(S) 型は (W) 型を含意する。したがって上の T1 の証明により、$C_{\mathrm{CP}}(X) = X$ かつ `Proj.IsM1(X)` が成り立つ。
3. さらに任意の部分空間 $(Y, \tau_Y)$ について、`[L-0005]`（形式検証済み）より $(Y, \tau_Y)$ は $M_3$ 空間（かつ `Type 0`）であり、`[D-L4]`(3) より $(Y, \tau_Y)$ も (S) 型の開いた magnetic 基を持つため、T1 より `Proj.IsM1(Y)` が成り立つ（すなわち $(X, \tau)$ は遺伝的 $M_1$ である）。∎

### 3. 標的 T3（障害・`[L-0403]` との違い・具体例判定）の結論
1. **全 $M_3$ 空間・孤立点稠密な $M_3$ 空間が (S) 型を持つか**：**偽（反例あり）**。`[D-L5]`(a)(b) より蝶ネクタイ空間 $(B, \tau_B)$ は孤立点が稠密な第一可算 $M_3$（かつ $M_1$）空間であるが、(S) 型の開いた magnetic 基を一切持たない。同様に `[D-L7]` の $C_k(\mathbb{P}, \mathbb{R})$ および `[D-L5]`(b) の $\mathbb{R}$ も (S) 型を一切持たない。障害は `[D-L4]`(1)（$T_1$ 空間で (S) 型を課すと全基元が clopen になり、非自明な連結部分集合を分離できなくなること）である。
2. **`[L-0403]` との違い**：`[L-0403]` の $H(a, V)$ は $H(a, V) \cap H(b, U) \neq \emptyset \implies b \in V \lor a \in U$ と外側の開集合 $V, U$ に帰結するのに対し、(W) は $b \in \operatorname{cl}_X(B_a) \lor a \in \operatorname{cl}_X(B_b)$、(S) は $b \in B_a \lor a \in B_b$ と基元自身の閉包または基元自身に帰結する。$B$、$\mathbb{R}$、$C_k(\mathbb{P}, \mathbb{R})$ はいずれも `[L-0403]` を満たすが (S) 型を一切持たないため、`[L-0403]` から (S) 型の存在は導けない（もし `[L-0403]`(iii) を $b \in H(a, V) \lor a \in H(b, U)$ に強めれば、族 $\{H(a, V) : a \in V \in \tau\}$ が (S) 型をなすため、`[D-L4]`(2) より $B, \mathbb{R}, C_k(\mathbb{P}, \mathbb{R})$ 上にはそのような作用素 $H$ は存在しない）。
3. **具体例まとめ（退化チェック：いずれも無限非離散 $T_1$ 空間であり、1 点・離散・定数関数などの退化例ではない）**：

| 空間 | $M_3$ / $M_1$ | 孤立点稠密 | `[L-0403]` | (S) 型 | (W) 型 | 根拠 |
|---|---|---|---|---|---|---|
| $S_2$（Arens 空間） | $M_3$・$M_1$（$\infty$ 非第一可算） | はい（$\{p_{i,j}\}$ が稠密） | 成立 | **持つ** | **持つ** | `[D-L6]` |
| $B$（蝶ネクタイ空間） | $M_3$・$M_1$（第一可算） | はい（`[D-L5]`(a)） | 成立 | **持たない** | **持つ** | `[D-L5]`(b)(c) |
| $\mathbb{R}$（通常位相） | $M_3$・$M_1$（第一可算） | いいえ | 成立 | **持たない** | **持つ** | `[D-L5]`(b)(c) |
| $C_k(\mathbb{P}, \mathbb{R})$ | $M_3$・$M_1$ | いいえ | 成立 | **持たない** | 未判定 | `[D-L7]` |

（$S_2$ の孤立点稠密性：各 $x_i$ の基本近傍 $D_{i, m}$ は $p_{i, m}$ を含み、$\infty$ の基本近傍 $U$ も定義よりある $i$ の無限個の $p_{i, j}$ を含むため $\{p_{i, j}\}$ は $S_2$ で稠密である。）

## 行き詰まった箇所（あれば）
主標的（T1・T2・T3）および中間主張（P2-M の (S)・(W) 両版）はすべて証明済みで、行き詰まりはない。以下は本草稿では**未判定**として残した周辺の問いである（いずれも本草稿の結論には影響しない）：
1. **（未判定）** すべての `Type 0` の $M_3$ 空間 $(X, \tau)$ が **(W) 型**の開いた magnetic 基を持つか（肯定なら本草稿の T1 より主定理 $M_3 \Rightarrow M_1$ が従う）。
2. **（未判定）** $C_k(\mathbb{P}, \mathbb{R})$ が **(W) 型**の開いた magnetic 基を持つか。
3. **（未判定）** (W) 型の開いた magnetic 基を持つ位相空間 $(X, \tau)$ の任意の（非開）部分空間 $(Y, \tau_Y)$ が、何らかの (W) 型の開いた magnetic 基を持つか。

## 探索の記録（短く）
- 最初は `[L-0146]` の $\sigma$-CP 閉準基や `[L-0034]` の $g$-関数と (S)/(W) を組み合わせようとしたが、(W) と正則性だけで任意の閉集合 $F$ に対する $U(F, W)$ の族 $\mathcal{O}_F$ が単一 CP 外開基になること（`[D-L1]`）および $\mathcal{B}_x$ 自体が単一 CP 開近傍基になること（`[D-L2]`）を見つけたため捨てた。
- 次に $\mathbb{R}$ 上で (S) 型の開いた magnetic 基を作ろうとしたが（2 進格子・有理数列挙・端点回避）、境界点が障害になり、`T_1` + (S) が全基元の clopen 性を強制する `[D-L4]`(1) に気付いて捨てた。これが $B$・$\mathbb{R}$・$C_k(\mathbb{P}, \mathbb{R})$ の非 (S) 性の一撃証明になった。
- その後、2 進格子 $G_n = 2^{-n}\mathbb{Z}$ の点で幅 $2^{-n}$ の両側開区間、非格子点で連結成分をとる構成（`[D-L5]`(c)）が $\mathbb{R}$ 上の (W) 条件を満たすことを見つけ、さらにそれを蝶ネクタイ $W_n(x)$ に持ち上げて $B$ の (W) 性を証明した。
- $C_k(\mathbb{P}, \mathbb{R})$ の (W) 性については、$\mathbb{R}^k$ のように同一レベル $n$ の 2 進区間積をとる素朴な方法はコンパクト集合 $K_b$ が比較不能になる組でそのままは使えなかったため、本草稿では未判定とした。

## 形式化メモ
- **主定理 T1（`M_3` + `(W)` $\Rightarrow$ `M_1` $\land$ `C_CP = X`）の形式化は極めて容易**と見積もられる：
  - 定義 `OpenMagneticBaseW (ℬ : X → Set (Set X))` と `OpenMagneticBaseS` は 4 行で書ける。
  - `[D-L1]` は 30〜50 行の純粋な集合・閉包・正則性操作で Lean 4 に直接翻訳できる（`RegularSpace`、`closure_mono`、`mem_closure_iff`、`sUnion` の操作）。選択公理も不要。
  - `[D-L2]` は 20 行程度で、`C_CP(X) = X` を `[L-0280]` すら使わず直接示せる。
  - `[D-L3]` はすでに形式検証済みの `[L-0002]`、`[L-0025]`(b)、`[L-0026]`(a)、`[L-0035]` をそのまま組み合わせるだけ（約 40 行）。特に `[D-L1]` の構成的 $\mathcal{O}_D$ を代入すれば選択公理も最小限で済む。
  - `[D-L4]` も 20 行程度で、`IsClopen` と `IsConnected`（`isConnected_iff`）から直ちに書ける。
- **具体例 `[D-L5]`・`[D-L6]`・`[D-L7]`**：
  - `[D-L6]`（$S_2$）は離散・有限集合の操作のみなので素直に形式化できる（前提 `[L-0018]` は現在形式未着手）。
  - `[D-L5]`（$B$）の `[D-L5]`(b) は `isConnected_Icc` / `isConnected_univ`（$\mathbb{R}$）と連続像 `IsConnected.image` で短く書ける。`[D-L5]`(c) は `Int.floor` と `2 ^ n` の実数不等式処理（`linarith`, `nlinarith`, `push_cast`）で形式化可能。
  - `[D-L7]` は `[L-0030]` と `[L-0269]` が形式未着手のため、先にそれらの形式化が必要。
- **注意**: 上記の Mathlib 宣言名（`RegularSpace`, `closure_mono`, `mem_closure_iff`, `IsClopen`, `IsConnected`, `Int.floor`）は記憶に基づくものであり、本セッションでは Lean 検索を行っていないため `[要確認]`。
