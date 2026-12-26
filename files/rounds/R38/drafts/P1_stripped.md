# 草稿 R38-P1
## 結果の分類
部分結果

## 目標（明示形）と SPEC との関係
以下の命題はいずれも `Type 0` の位相空間（`SPEC.md` §2）を対象とする。

- **最終の標的（RC）**：
  $$\forall (Y, \tau_Y) \in \mathrm{Type\ 0},\ \bigl(\mathrm{Proj.IsM1}(Y) \implies \forall V \in \tau_Y,\ \mathrm{Proj.IsM1}(\operatorname{cl}_Y(V))\bigr)$$
- **中間の主張（P1-M）**：
  $$\forall (Y, \tau_Y) \in \mathrm{Type\ 0},\ \bigl(\mathrm{Proj.IsM1}(Y) \implies \forall V \in \tau_Y,\ \forall p \in \operatorname{cl}_Y(V) \setminus V,\ (V, p)\text{ が } Y \text{ で性質 (P) を満たす}\bigr)$$
  ここで「$(V, p)$ が $Y$ で性質 (P) を満たす」とは、$Y$ の閉集合からなる CP（閉包保存）族 $\mathcal{B}$ が存在して、すべての $B \in \mathcal{B}$ が $B = \operatorname{cl}_Y(B \cap V)$ を満たし、かつ $p$ の任意の開近傍 $U \in \tau_Y$（$p \in U$）に対して $p \in B \subseteq U$ となる $B \in \mathcal{B}$ が存在することをいう（`[L-0299]`、`[L-0370]`）。
- **SPEC との関係**：`SPEC.md` §1 の肯定命題
  $$(\Phi)\quad \forall (X, \tau) \in \mathrm{Type\ 0},\ \bigl(\mathrm{Proj.IsM3}(X) \implies \mathrm{Proj.IsM1}(X)\bigr)$$
  に対し、本草稿では以下を示す。
  1. **主定理（`[L-0397]` を仮定しない範囲）**：孤立点が稠密な任意の `Type 0` の $M_3$ 空間は、ある `Type 0` の $M_1$ 空間の正則閉部分空間と同相である（`[D-L1]`）。これにより、`[L-0397]` を使わずに
     $$(\Phi) \iff (\mathrm{CL}) \implies (\mathrm{RC}) \implies (\text{P1-M'}) \iff (\text{P1-M}) \iff (\text{M1-P}) \implies (\Psi) \iff (\Pi)$$
     が成り立つ（各命題は `[D-L3]` で定義）。
  2. **`[L-0397]`（LLM 検証のみ・形式未着手・文献書き起こし）の下での完全同値**：`[L-0400]`(2) を合わせると、上記 8 命題すべてが互いに同値になる。したがって（文献書き起こしの `[L-0397]` を仮定する限り）最終の標的（RC）および中間主張（P1-M）の真偽確定は、`SPEC.md` §1 の未解決問題（$\Phi$）そのものの解決と同値である。
  3. **境界残余核による部分肯定条件（`[D-L4]`）**：`[L-0441]`(vi) の仮定「$M := \operatorname{cl}_Y(V) \setminus V$ が $M_1$」を、閉部分集合 $R_M(M) = \operatorname{cl}_M(K_H(M))$ に対する条件（局所閉 (E) 部分空間の可算被覆、特に $M_1$ 性、あるいは (P)/WAP/逐次/Fréchet–Urysohn/$k$/第一可算な閉部分空間の可算和）へ弱めた十分条件を示す。

  なお、`[L-0161]`、`Q-0019`、周囲空間が $M_1$ でない場合の `[L-0109]`(iii)、`[L-0246]`(1)、`[L-0252]`(2) は一切使用しない。`[D-L1]`〜`[D-L4]` 自体は（RC）・（P1-M）の真偽を決着させていないため「部分結果」と分類する。

## 概略（5〜10行）
1. 孤立点の全体 $D$ が稠密な `Type 0` の $M_3$ 空間 $X$ について、$M := X \setminus D$（閉）が非空ならば、`[L-0146]` より $X$ は $M_2$ ゆえ `[L-0108]` の Heath–Junnila 空間 $Z = (X \times \{\infty\}) \cup (X \times \mathbb{N})$ は `Type 0` の $M_1$ 空間になる。
2. `[L-0007]` の閉層化から $G_0 := X$、$G_{k+1} := G(M, k)$ とし、$A_k := D \cap (G_k \setminus G_{k+1})$（互いに素で $\bigcup_{k \ge m} A_k = D \cap G_m$）、$V := \bigcup_{k \in \mathbb{N}} (A_k \times \{k\})$ とおくと、$V$ は $Z$ で開、$\operatorname{cl}_Z(V) = (M \times \{\infty\}) \cup V$ となり、写像 $(x, \infty) \mapsto x,\ (d, k) \mapsto d$ は $\operatorname{cl}_Z(V) \to X$ の同相写像を与える（`[D-L1]`）。
3. `[L-0281]`(1)・`[L-0188]`(1)・`[L-0299]`(2) により、中間主張（P1-M）、（P1-M'）$\forall Y\ M_1,\ \forall V \in \tau_Y,\ A_H(\operatorname{cl}_Y V) = \operatorname{cl}_Y V$、および（M1-P）「全 $M_1$ 空間が性質 (P) を持つ」の 3 者は同値である（`[D-L2]`）。
4. `[D-L1]` と同相不変性（$M_1$ 性・$A_H$）および `[L-0109]`(i)⇔(ii)・`[L-0370]`(1) により、`[L-0397]` なしで $(\Phi) \iff (\mathrm{CL}) \implies (\mathrm{RC}) \implies (\text{P1-M'}) \iff (\text{P1-M}) \iff (\text{M1-P}) \implies (\Psi) \iff (\Pi)$ を得る。さらに `[L-0397]` / `[L-0400]`(2)（LLM 検証のみ・形式未着手・文献書き起こし）の下では全 8 命題が同値になる（`[D-L3]`）。
5. 付随的に、`[L-0441]`(vi) を境界 $M := \operatorname{cl}_Y(V) \setminus V$ の残余核 $R_M(M) = \operatorname{cl}_M(K_H(M))$ に対する局所閉 (E) 可算被覆条件に言い換えた十分条件を得る（`[D-L4]`）。

## 補題と証明

### D-L1
- 主張: $(X, \tau)$ を `Type 0` の $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X = \emptyset$ を許す）とし、孤立点の全体 $D := \{x \in X : \{x\} \in \tau\}$ が $X$ で稠密（$\operatorname{cl}_X(D) = X$）であるとする。このとき、`Type 0` の $M_1$ 空間 $(Z, \tau_Z)$（`SPEC.md` §2.4 / `Proj.IsM1`）と開集合 $V \in \tau_Z$ が存在して、正則閉部分空間 $R := \operatorname{cl}_Z(V)$（部分空間位相 $\tau_R := \{O \cap R : O \in \tau_Z\}$）は $(X, \tau)$ と同相である。
- 依存: `[L-0002]`（形式検証済み）、`[L-0007]`（形式検証済み）、`[L-0108]`（非形式検証済み/未着手）、`[L-0146]`（形式検証済み）。
- 証明:
  1. $M := X \setminus D$ とおく。各 $d \in D$ で $\{d\} \in \tau$ ゆえ $D = \bigcup_{d \in D} \{d\} \in \tau$ であり、$M$ は $(X, \tau)$ の閉集合である。
  2. **退化ケース $M = \emptyset$**（$X = \emptyset$ および任意の離散空間を含む）：このとき $X = D$ であり、すべての単元集合 $\{x\}$（$x \in X$）が $\tau$ に属する。
     - $(X, \tau)$ は $M_3$ ゆえ `[L-0002]` より $T_3$（$T_1$ かつ正則）である。
     - $\mathcal{B}_0 := \{\{x\} : x \in X\} \subseteq \tau$、$\mathcal{B}_n := \emptyset$（$n \ge 1$）とおく。任意の部分族 $\mathcal{S} \subseteq \mathcal{B}_0$ に対し、$X \setminus \bigcup \mathcal{S} = \bigcup_{y \in X \setminus \bigcup \mathcal{S}} \{y\} \in \tau$ ゆえ $\bigcup \mathcal{S}$ は閉集合であり、$\operatorname{cl}_X(\bigcup \mathcal{S}) = \bigcup \mathcal{S} \subseteq \bigcup_{B \in \mathcal{S}} \operatorname{cl}_X(B) \subseteq \operatorname{cl}_X(\bigcup \mathcal{S})$ より $\mathcal{B}_0$ は CP 族である。各 $\mathcal{B}_n$（$n \ge 1$）は空族ゆえ自明に CP 族である。また任意の $x \in U \in \tau$ に対し $x \in \{x\} \subseteq U$（$\{x\} \in \mathcal{B}_0$）ゆえ $\bigcup_{n \in \mathbb{N}} \mathcal{B}_n$ は $\sigma$-CP 開基をなす。よって $(X, \tau)$ は $M_1$ 空間である。
     - $(Z, \tau_Z) := (X, \tau) \in \mathrm{Type\ 0}$、$V := X \in \tau_Z$ とおくと、$R = \operatorname{cl}_X(X) = X$、$\tau_R = \tau$ であり、恒等写像 $\mathrm{id}_X : (R, \tau_R) \to (X, \tau)$ は同相写像である。
  3. **一般ケース $M \neq \emptyset$**（とくに $X \neq \emptyset$）：`[L-0146]` より $(X, \tau)$ は $M_2$ 空間である。`[L-0108]` に従い、$\mathbb{N} := \{0, 1, 2, \dots\}$、$\infty \notin \mathbb{N}$ として直和集合
     $$Z := (X \times \{\infty\}) \cup (X \times \mathbb{N})$$
     （型としては $X \times \mathrm{Option}\ \mathbb{N} \in \mathrm{Type\ 0}$ と同一視でき、`Type 0` に属する）上に、各 $U \in \tau$・$m \in \mathbb{N}$ に対する
     $$W(U, m) := (U \times \{\infty\}) \cup \bigcup_{k \ge m} (U \times \{k\}),$$
     各点 $p \in Z$ の基本近傍族
     $$\mathcal{N}(p) := \begin{cases} \{\{(y, k)\}\} & (p = (y, k) \in X \times \mathbb{N}), \\ \{W(U, m) : x \in U \in \tau,\ m \in \mathbb{N}\} & (p = (x, \infty) \in X \times \{\infty\}) \end{cases}$$
     を用いて位相 $\tau_Z := \{O \subseteq Z : \forall p \in O,\ \exists B \in \mathcal{N}(p),\ B \subseteq O\}$ を定める。`[L-0108]`(1)(2) より $(Z, \tau_Z)$ は $M_1$ 空間であり、各 $(y, k) \in X \times \mathbb{N}$ について $\{(y, k)\} \in \tau_Z$ である。
  4. 任意の $U \in \tau$ と $m \in \mathbb{N}$ に対して $W(U, m) \in \tau_Z$ を確認する。$p \in W(U, m)$ とする。$p = (y, k) \in X \times \mathbb{N}$ なら $\{(y, k)\} \in \mathcal{N}(p)$ かつ $\{(y, k)\} \subseteq W(U, m)$；$p = (x, \infty) \in X \times \{\infty\}$ なら $x \in U$ ゆえ $W(U, m) \in \mathcal{N}(p)$ かつ $W(U, m) \subseteq W(U, m)$。よって $\tau_Z$ の定義より $W(U, m) \in \tau_Z$ である（$U = \emptyset$ のときは $W(\emptyset, m) = \emptyset \in \tau_Z$ で空に成立）。
  5. `[L-0007]` の写像 $G$ を $(X, \tau)$ にとり、閉集合 $M$ に対して
     $$G_0 := X, \qquad G_{k+1} := G(M, k) \quad (k \in \mathbb{N})$$
     と定める。`[L-0007]`(1)(3) より、次が成り立つ：
     - (a) すべての $k \in \mathbb{N}$ で $G_k \in \tau$ かつ $M \subseteq G_{k+1} \subseteq G_k$（$k = 0$ は $M \subseteq G(M, 0) \subseteq X = G_0$、$k \ge 1$ は `[L-0007]`(1)）。
     - (b) $\bigcap_{k \in \mathbb{N}} G_k = \bigcap_{k \in \mathbb{N}} \overline{G_k}^X = M$（$\overline{G_0}^X = X \supseteq M$ および $\bigcap_{k \ge 1} \overline{G_k}^X = \bigcap_{j \in \mathbb{N}} \overline{G(M, j)}^X = M$、同様に $\bigcap_{k \in \mathbb{N}} G_k = M$）。
  6. 各 $k \in \mathbb{N}$ に対し $A_k := D \cap (G_k \setminus G_{k+1}) \subseteq D$ とおく。次の 3 性質を示す：
     - (c) **互いに素**：$k_1 < k_2$ ならば $k_1 + 1 \le k_2$ ゆえステップ 5(a) の帰納適用により $G_{k_2} \subseteq G_{k_1 + 1}$。したがって $A_{k_2} \subseteq G_{k_1 + 1}$ と $A_{k_1} \subseteq G_{k_1} \setminus G_{k_1 + 1}$ は互いに素である。
     - (d) **和集合**：$\bigcup_{k \in \mathbb{N}} A_k = D$。包含 $\subseteq$ は定義より従う。逆に $d \in D$ とすると $d \in X = G_0$ かつ $d \notin M = \bigcap_{n \in \mathbb{N}} G_n$（ステップ 5(b)）ゆえ $\{n \in \mathbb{N} : d \notin G_n\}$ は空でない。その最小元を $n_0$ とすると $d \in G_0$ より $n_0 \ge 1$。$k := n_0 - 1 \in \mathbb{N}$ とおけば最小性より $d \in G_k$ かつ $d \notin G_{k+1}$、すなわち $d \in A_k$ である。
     - (e) **末尾和**：任意の $m \in \mathbb{N}$ に対し $\bigcup_{k \ge m} A_k = D \cap G_m$。包含 $\subseteq$ は $k \ge m \implies A_k \subseteq D \cap G_k \subseteq D \cap G_m$（ステップ 5(a)）による。逆に $d \in D \cap G_m$ とすると (d) よりある $k \in \mathbb{N}$ で $d \in A_k$。もし $k < m$ ならば $k + 1 \le m$ ゆえ $G_m \subseteq G_{k+1}$ となり、$d \in G_m$ と $d \notin G_{k+1}$ に矛盾する。よって $k \ge m$ であり $d \in \bigcup_{k \ge m} A_k$ である。
  7. $V := \bigcup_{k \in \mathbb{N}} (A_k \times \{k\}) \subseteq X \times \mathbb{N} \subseteq Z$ と定める。$V = \bigcup_{(d, k) \in V} \{(d, k)\}$ であり、ステップ 3 より各 $\{(d, k)\} \in \tau_Z$ ゆえ $V \in \tau_Z$ である。
  8. $R := \operatorname{cl}_Z(V) = (M \times \{\infty\}) \cup V$ を示す。すべての点 $p \in Z$ について場合分けする（網羅的）：
     - **場合 1：$p = (y, k) \in X \times \mathbb{N}$**。$\{(y, k)\} \in \tau_Z$ より $p \in \operatorname{cl}_Z(V) \iff \{(y, k)\} \cap V \neq \emptyset \iff p \in V$。
     - **場合 2：$p = (x, \infty)$ かつ $x \in D$**。$x \notin M = \bigcap_{k \in \mathbb{N}} \overline{G_k}^X$（ステップ 5(b)）ゆえ、ある $m \in \mathbb{N}$ で $x \notin \overline{G_m}^X$。$U := X \setminus \overline{G_m}^X \in \tau$ とおくと $x \in U$ であり、ステップ 4 より $W(U, m) \in \tau_Z$ は $p$ の開近傍である。もし $q \in W(U, m) \cap V$ が存在すると、$V \subseteq X \times \mathbb{N}$ より $q = (d, k)$（$k \ge m,\ d \in U,\ d \in A_k$）の形をしているが、ステップ 5(a) より $d \in A_k \subseteq G_k \subseteq G_m \subseteq \overline{G_m}^X$ となり $d \in U = X \setminus \overline{G_m}^X$ に反する。よって $W(U, m) \cap V = \emptyset$ であり、$p \notin \operatorname{cl}_Z(V)$。
     - **場合 3：$p = (x, \infty)$ かつ $x \in M$**。任意の $O \in \tau_Z$（$p \in O$）をとると、$\tau_Z$ の定義より $x \in U \in \tau$ と $m \in \mathbb{N}$ が存在して $W(U, m) \subseteq O$。ステップ 5(a) より $x \in M \subseteq G_m \in \tau$ ゆえ $U \cap G_m$ は $(X, \tau)$ における $x$ の開近傍である。$D$ の稠密性より $d \in D \cap (U \cap G_m)$ が存在する。ステップ 6(e) よりある $k \ge m$ で $d \in A_k$ となるため、$(d, k) \in (U \times \{k\}) \cap (A_k \times \{k\}) \subseteq W(U, m) \cap V \subseteq O \cap V$。よって $p \in \operatorname{cl}_Z(V)$。
     以上より $\operatorname{cl}_Z(V) = (M \times \{\infty\}) \cup V$ である。
  9. 写像 $f : R \to X$ を
     $$f(p) := \begin{cases} x & (p = (x, \infty) \in M \times \{\infty\}), \\ d & (p = (d, k) \in V) \end{cases}$$
     で定める（$M \times \{\infty\}$ と $V \subseteq X \times \mathbb{N}$ は $\infty \notin \mathbb{N}$ より互いに素であり well-defined）。
     - **全射性**：$x \in M$ なら $(x, \infty) \in R$ で $f(x, \infty) = x$。$d \in D$ ならステップ 6(d) よりある $k \in \mathbb{N}$ で $d \in A_k$、よって $(d, k) \in V \subseteq R$ で $f(d, k) = d$。$X = M \cup D$ ゆえ全射である。
     - **単射性**：$p_1, p_2 \in R$ で $f(p_1) = f(p_2)$ とする。$M \cap D = \emptyset$ より、両方が $M \times \{\infty\}$ に属するか両方が $V$ に属する。前者なら直ちに $p_1 = p_2$。後者なら $p_1 = (d, k_1), p_2 = (d, k_2)$（$d \in A_{k_1} \cap A_{k_2}$）となり、ステップ 6(c)（互いに素）より $k_1 = k_2$、すなわち $p_1 = p_2$。
     - **連続性**：任意の $U \in \tau$ について
       $$f^{-1}(U) = ((U \cap M) \times \{\infty\}) \cup \bigcup_{k \in \mathbb{N}} ((U \cap A_k) \times \{k\}) = W(U, 0) \cap R$$
       が成り立つ（$p = (x, \infty) \in R$ のとき $x \in U \iff p \in W(U, 0)$；$p = (d, k) \in V$ のとき $k \ge 0$ ゆえ $d \in U \iff p \in W(U, 0)$）。ステップ 4 より $W(U, 0) \in \tau_Z$ ゆえ $f^{-1}(U) \in \tau_R$。
     - **開写像性**：任意の $O \in \tau_R$ と任意の $y \in f(O)$ をとり、$y \in U_y \subseteq f(O)$ なる $U_y \in \tau$ を構成する。
       - $y \in D$ のとき：$U_y := \{y\} \in \tau$ が $y \in U_y \subseteq f(O)$ を満たす。
       - $y \in M$ のとき：単射性より $y$ の逆像は $(y, \infty) \in O$。$O = \widetilde{O} \cap R$（$\widetilde{O} \in \tau_Z$）と書き、$(y, \infty) \in \widetilde{O}$ と $\tau_Z$ の定義より $y \in U \in \tau$ と $m \in \mathbb{N}$ を $W(U, m) \subseteq \widetilde{O}$ ととる。$U_y := U \cap G_m$ とおくと、ステップ 5(a) より $U_y \in \tau$ かつ $y \in U_y$ である。任意の $z \in U_y = U \cap G_m$ をとる。$z \in M$ なら $(z, \infty) \in W(U, m) \cap R \subseteq \widetilde{O} \cap R = O$ ゆえ $z = f(z, \infty) \in f(O)$。$z \in D$ なら $z \in D \cap G_m = \bigcup_{k \ge m} A_k$（ステップ 6(e)）ゆえある $k \ge m$ で $z \in A_k$、よって $(z, k) \in V \subseteq R$ かつ $(z, k) \in U \times \{k\} \subseteq W(U, m)$ であり、$(z, k) \in W(U, m) \cap R \subseteq O$ から $z = f(z, k) \in f(O)$。したがって $U_y \subseteq f(O)$。
     以上より $f : (R, \tau_R) \to (X, \tau)$ は同相写像である。∎

### D-L2
- 主張: $(Y, \tau_Y)$ を `Type 0` の $M_1$ 空間（`SPEC.md` §2.4 / `Proj.IsM1`、$Y = \emptyset$ を許す）とする。$A_H(\cdot)$ は `[L-0188]` の定義、性質 (P) は `[L-0370]` の定義とする。このとき次の 3 条件は互いに同値である：
  - (a) すべての $V \in \tau_Y$ とすべての $p \in \operatorname{cl}_Y(V) \setminus V$ について、$(V, p)$ で性質 (P) が成り立つ。
  - (b) すべての $V \in \tau_Y$ について、$A_H(\operatorname{cl}_Y(V)) = \operatorname{cl}_Y(V)$。
  - (c) $(Y, \tau_Y)$ は性質 (P) を持つ。
- 依存: `[L-0002]`（形式検証済み）、`[L-0006]`（形式検証済み）、`[L-0188]`（形式検証済み）、`[L-0281]`（非形式検証済み/未着手）、`[L-0299]`（非形式検証済み/未着手）、`[L-0370]`（定義参照）。
- 証明:
  1. **(a) $\iff$ (c)**：性質 (P) の定義（`[L-0370]`）そのものである。
  2. **(a) $\iff$ (b)**：任意の $V \in \tau_Y$ を固定し、$R := \operatorname{cl}_Y(V)$ とおく（$V = \emptyset$ のときは $R = \emptyset$ となり、$A_H(\emptyset) = \emptyset$ と $\operatorname{cl}_Y(\emptyset) \setminus \emptyset = \emptyset$ の空な全称がともに真）。
     - `[L-0006]` より $Y$ は $M_3$ 空間であり、`[L-0002]` より $T_3$ 空間である。
     - `[L-0281]`(1) より $K_H(Y) = Y \setminus A_H(Y) = \emptyset$、すなわち $A_H(Y) = Y$ である。とくに $V \subseteq A_H(Y)$。
     - 任意の $q \in V$ に対し、$V \in \tau_Y$ かつ $V \subseteq R$ より $q \in \operatorname{int}_Y(R)$。`[L-0188]`(1)（$T_3$ 空間 $Y$ と部分集合 $R$ に適用）より $q \in A_H(R) \iff q \in A_H(Y)$ であり、$A_H(Y) = Y$ より $q \in A_H(R)$。よって $V \subseteq A_H(R)$ は無条件に成り立つ。
     - 任意の $p \in R \setminus V = \operatorname{cl}_Y(V) \setminus V$ に対し、$Y$ が $M_3$ かつ $V \subseteq A_H(Y)$ であることから `[L-0299]`(2) を適用でき、「$(V, p)$ で性質 (P) が成り立つ $\iff p \in A_H(R)$」を得る。
     - $R = V \cup (R \setminus V)$ と $V \subseteq A_H(R) \subseteq R$ を合わせれば、$A_H(R) = R \iff R \setminus V \subseteq A_H(R) \iff \forall p \in \operatorname{cl}_Y(V) \setminus V,\ (V, p)$ で (P) が成り立つ。$V \in \tau_Y$ について全称化すれば (a) $\iff$ (b) を得る。∎

### D-L3
- 主張: 以下の 8 命題を `Type 0` の位相空間について定める（`Proj.IsM1`・`Proj.IsM3` は `SPEC.md` §2.4, §2.6、$A_H$ は `[L-0188]`、性質 (P) は `[L-0370]`）：
  - ($\Phi$) すべての $M_3$ 空間は $M_1$ 空間である（`SPEC.md` §1 の肯定命題）。
  - ($\mathrm{CL}$) すべての $M_1$ 空間のすべての閉部分空間は $M_1$ 空間である。
  - ($\mathrm{RC}$) すべての $M_1$ 空間 $Y$ とすべての $V \in \tau_Y$ について、正則閉部分空間 $\operatorname{cl}_Y(V)$ は $M_1$ 空間である。
  - ($\text{P1-M}$) すべての $M_1$ 空間 $Y$、すべての $V \in \tau_Y$、すべての $p \in \operatorname{cl}_Y(V) \setminus V$ について、$(V, p)$ で性質 (P) が成り立つ。
  - ($\text{P1-M'}$) すべての $M_1$ 空間 $Y$ とすべての $V \in \tau_Y$ について、$A_H(\operatorname{cl}_Y(V)) = \operatorname{cl}_Y(V)$。
  - ($\text{M1-P}$) すべての $M_1$ 空間は性質 (P) を持つ。
  - ($\Psi$) 孤立点の全体が稠密である $M_3$ 空間はすべて $M_1$ 空間である。
  - ($\Pi$) すべての $M_3$ 空間は性質 (P) を持つ。

  このとき次が成り立つ。
  1. **（`[L-0397]` を仮定しない）**
     $$(\Phi) \iff (\mathrm{CL}) \implies (\mathrm{RC}) \implies (\text{P1-M'}) \iff (\text{P1-M}) \iff (\text{M1-P}) \implies (\Psi) \iff (\Pi).$$
  2. **（`[L-0397]` を仮定する：`[L-0397]` は非形式検証済み［LLM 検証のみ・形式未着手・文献書き起こし］）**
     上記 8 命題 $(\Phi), (\mathrm{CL}), (\mathrm{RC}), (\text{P1-M}), (\text{P1-M'}), (\text{M1-P}), (\Psi), (\Pi)$ は互いに同値である。
- 依存: `[D-L1]`、`[D-L2]`、`[L-0005]`（形式検証済み）、`[L-0006]`（形式検証済み）、`[L-0109]`（(i)⇔(ii) のみ、非形式検証済み/未着手）、`[L-0146]`（形式検証済み）、`[L-0188]`（定義参照）、`[L-0281]`（非形式検証済み/未着手）、`[L-0297]`（形式検証済み）、`[L-0370]`（(1)、非形式検証済み/未着手）、(2) でのみ `[L-0397]` / `[L-0400]`(2)（LLM 検証のみ・形式未着手・文献書き起こし）。
- 証明:
  1. **（補助：同相不変性）** $f : (R, \tau_R) \to (X, \tau)$ を同相写像とする。任意の部分集合 $A \subseteq R$ で $\operatorname{cl}_X(f(A)) = f(\operatorname{cl}_R(A))$ が成り立つ（同相は閉集合と包含を保つため）。また任意の部分集合族 $\mathcal{S} \subseteq \mathcal{P}(R)$ で $f(\bigcup \mathcal{S}) = \bigcup_{S \in \mathcal{S}} f(S)$。よって $\mathcal{S} \subseteq \mathcal{P}(R)$ が $R$ で CP 族ならば $\{f(S) : S \in \mathcal{S}\}$ は $X$ で CP 族である（任意の部分族 $\mathcal{T}' \subseteq \{f(S) : S \in \mathcal{S}\}$ に対し $\mathcal{T} := \{S \in \mathcal{S} : f(S) \in \mathcal{T}'\}$ とおくと $\mathcal{T}' = \{f(S) : S \in \mathcal{T}\}$ であり、$\operatorname{cl}_X(\bigcup \mathcal{T}') = f(\operatorname{cl}_R(\bigcup \mathcal{T})) = f(\bigcup_{S \in \mathcal{T}} \operatorname{cl}_R(S)) = \bigcup_{S \in \mathcal{T}} \operatorname{cl}_X(f(S)) = \bigcup_{T' \in \mathcal{T}'} \operatorname{cl}_X(T')$；空部分族を含む）。したがって：
     - $A_H(R) = R \implies A_H(X) = X$：$x \in X$ に対し $a := f^{-1}(x) \in A_H(R)$ を証する単一 CP 開族 $\mathcal{W} \subseteq \tau_R$ をとると、$\mathcal{W}' := \{f(W) : W \in \mathcal{W}\} \subseteq \tau$（$f$ は開写像）は $X$ の単一 CP 開族であり、各 $W \in \mathcal{W}$ で $x = f(a) \in f(\operatorname{cl}_R(W)) = \operatorname{cl}_X(f(W))$、かつ任意の $O \in \tau$（$x \in O$）に対し $a \in f^{-1}(O) \in \tau_R$ よりある $W \in \mathcal{W}$ で $W \subseteq f^{-1}(O)$ すなわち $f(W) \subseteq O$ となる。よって $x \in A_H(X)$。
  2. **($\Phi \implies \mathrm{CL}$)**：$Y$ を $M_1$ 空間、$F \subseteq Y$ を閉集合とする。`[L-0006]` より $Y$ は $M_3$、`[L-0005]` より $F$ は $M_3$、($\Phi$) より $F$ は $M_1$ である。
  3. **($\mathrm{CL} \implies \Phi$)**：$X$ を $M_3$ 空間とする。`[L-0146]` より $X$ は $M_2$ 空間である。`[L-0109]`（(ii) $\implies$ (i) の向きのみ使用；(iii) は不使用）により、($\mathrm{CL}$) からすべての $M_2$ 空間が $M_1$ となるため、$X$ は $M_1$ 空間である。
  4. **($\mathrm{CL} \implies \mathrm{RC}$)**：任意の $V \in \tau_Y$ に対し $\operatorname{cl}_Y(V)$ は $Y$ の閉集合であるから、($\mathrm{CL}$) の特殊ケースである。
  5. **($\mathrm{RC} \implies \text{P1-M'}$)**：$Y$ を $M_1$ 空間、$V \in \tau_Y$、$R := \operatorname{cl}_Y(V)$ とおく。($\mathrm{RC}$) より $R$ は $M_1$、`[L-0006]` より $R$ は $M_3$、`[L-0281]`(1) より $K_H(R) = \emptyset$、すなわち $A_H(R) = R$。
  6. **($\text{P1-M'} \iff \text{P1-M} \iff \text{M1-P}$)**：`[D-L2]` をすべての `Type 0` の $M_1$ 空間 $Y$ について全称化する。
  7. **($\text{P1-M'} \implies \Psi$)**：$(X, \tau)$ を孤立点の全体が稠密な `Type 0` の $M_3$ 空間とする。`[D-L1]` により、`Type 0` の $M_1$ 空間 $(Z, \tau_Z)$、開集合 $V \in \tau_Z$、および同相写像 $f : R \to X$（$R := \operatorname{cl}_Z(V)$）を得る。($\text{P1-M'}$) より $A_H(R) = R$。ステップ 1 より $A_H(X) = X$、すなわち $K_H(X) = \emptyset$。$X$ は $M_3$ 空間であるから `[L-0281]`(1) より $X$ は $M_1$ 空間である。
  8. **($\Psi \iff \Pi$)**：`[L-0370]`(1)（(H15) を仮定しない同値）による。以上で (1) が示された。
  9. **(2) の証明**：`[L-0397]` を仮定すると、`[L-0400]`(2)（すなわち `[L-0370]`(3) と `[L-0397]`(c)）より $(\Psi) \implies (\Phi)$ が成り立つ。(1) の含意の鎖と合わせて 8 命題すべてが互いに同値になる。（なお ($\text{M1-P} \implies \mathrm{RC}$) は、$Y$ が $M_1$ なら ($\text{M1-P}$) より (P) を持ち `[L-0006]`・`[L-0002]` より正則ゆえ、`[L-0297]` より $\operatorname{cl}_Y(V)$ も (P) を持ち、`[L-0005]` より $M_3$ であるから `[L-0397]`(c) より $M_1$ となることからも直接従う。）∎

### D-L4
- 主張: $(Y, \tau_Y)$ を `Type 0` の $M_1$ 空間（`SPEC.md` §2.4 / `Proj.IsM1`）、$V \in \tau_Y$、$Z := \operatorname{cl}_Y(V)$、$M := Z \setminus V$（部分空間位相）、$F := R_M(M)$（残余核、`[L-0179]`）とする。もし部分空間 $F$ が、$F$ の高々可算個の局所閉部分空間であって各々が部分空間として (E)（全閉集合が CP 外開基を持つこと、`[L-0441]`）を持つものの和で表されるならば、$M$ は $M_1$ 空間であり、したがって $Z$ は $M_1$ 空間である。とくに、$F$ が次のいずれかを満たすとき $Z$ は $M_1$ 空間である：
  - (a) $F$ は $M_1$ 空間である（$F = \emptyset$ を含む）。
  - (b) $F$ は閉部分空間の列 $(F_k)_{k \in \mathbb{N}}$ の和であり、各 $F_k$ が性質 (P)（`[L-0370]`）、WAP（`[L-0432]`）、逐次、Fréchet–Urysohn、$k$-空間、第一可算のいずれかを満たす。
- 依存: `[L-0002]`（形式検証済み）、`[L-0005]`（形式検証済み）、`[L-0006]`（形式検証済み）、`[L-0188]`（形式検証済み）、`[L-0281]`（非形式検証済み/未着手）、`[L-0436]`（非形式検証済み/未着手）、`[L-0438]`（非形式検証済み/未着手）、`[L-0441]`（非形式検証済み/未着手）。
- 証明:
  1. `[L-0006]` より $Y$ は $M_3$ 空間、`[L-0005]` より部分空間 $Z$ と $M$ は $M_3$ 空間、`[L-0002]` より $M$ は $T_3$ 空間である。`[L-0281]`(2) より $F = R_M(M) = \operatorname{cl}_M(K_H(M))$ であり、$F$ は $M$ の閉集合である。
  2. $U := M \setminus F$ とおく。$U$ は $M$ の開集合（とくに局所閉集合）であり、`[L-0005]` より $M_3$ 空間である。`[L-0188]`(3) を $T_3$ 空間 $M$ と開集合 $U$ に適用すると、$K_H(U) = K_H(M) \cap U$。$K_H(M) \subseteq \operatorname{cl}_M(K_H(M)) = F$ より $K_H(U) = \emptyset$ である（$U = \emptyset$ のときも $\emptyset = \emptyset$ で成立）。`[L-0281]`(1) より $U$ は $M_1$ 空間であり、`[L-0438]` より $U$ は (E) を持つ（$U = \emptyset$ のときも閉集合は $\emptyset$ のみで $\{\emptyset\}$ が CP 外開基となり (E) を持つ）。
  3. 仮定より $F = \bigcup_{k \in I} S_k$（$I$ は高々可算、不足分は $\emptyset$ で補って $I = \mathbb{N}$ とみなす）で、各 $S_k$ は $F$ の局所閉集合かつ部分空間として (E) を持つ（$\emptyset$ は局所閉かつ (E) を持つ）。各 $S_k$ を $S_k = C_k \cap O_k$（$C_k$ は $F$ で閉、$O_k$ は $F$ で開）と書き、$O_k = \widetilde{O}_k \cap F$（$\widetilde{O}_k$ は $M$ で開）ととる。$F$ は $M$ で閉なので $C_k$ も $M$ で閉であり、$S_k = C_k \cap (\widetilde{O}_k \cap F) = (C_k \cap F) \cap \widetilde{O}_k = C_k \cap \widetilde{O}_k$ は $M$ の局所閉集合である。
  4. $T_0 := U$、$T_{k+1} := S_k$（$k \in \mathbb{N}$）とおくと、$M = \bigcup_{n \in \mathbb{N}} T_n$ で各 $T_n$ は $M$ の局所閉集合かつ部分空間として (E) を持つ。`[L-0441]`(iii) を $M_3$ 空間 $M$ に適用すると、$M$ は $M_1$ 空間である。
  5. `[L-0441]`(vi) を $(Y, V, Z)$ に適用すると、$Z$ は $M_1$ 空間である。
  6. **(a) の導出**：$F$ が $M_1$ ならば `[L-0438]` より $F$ は (E) を持ち、$S_0 := F$（$F$ で閉ゆえ局所閉）、$S_k := \emptyset$（$k \ge 1$）とおけば主仮定が満たされる（または直接 `[L-0441]`(v) を $(M, F)$ に適用して $M$ が $M_1$ となり、`[L-0441]`(vi) より $Z$ が $M_1$）。
  7. **(b) の導出**：`[L-0005]` より $F$ は $M_3$ 空間であるから、`[L-0436]` より $F$ は $M_1$ 空間となり、(a) に帰着する。∎

## 目標の証明（または反例）
最終の標的（RC）および中間主張（P1-M）の肯否そのものは未確定である。しかし、`[D-L1]`〜`[D-L3]` により次の構造が完全に確立された。

1. **`[L-0397]` を仮定しない確定結果**：
   $$(\Phi) \iff (\mathrm{CL}) \implies (\mathrm{RC}) \implies (\text{P1-M'}) \iff (\text{P1-M}) \iff (\text{M1-P}) \implies (\Psi) \iff (\Pi).$$
   すなわち：
   - （P1-M）と（P1-M'）と「全 $M_1$ 空間が性質 (P) を持つ」（M1-P）は同値である（`[D-L2]`）。
   - （RC）または（P1-M）を肯定できれば、孤立点稠密な $M_3$ 空間の $M_1$ 性（$\Psi$）と全 $M_3$ 空間の性質 (P)（$\Pi$）が `[L-0397]` なしで直ちに従う（`[D-L3]`(1)）。
   - （RC）または（P1-M）の反例を構成できれば、`[L-0317]`(1)・`[L-0320]`（および（RC）なら `[D-L3]`(1) の対偶）により $\neg\Psi$・$\neg\Phi$（主定理の否定）が `[L-0397]` なしで従う。
2. **`[L-0397]`（非形式検証済み・LLM 検証のみ・形式未着手・文献書き起こし）を仮定した確定結果**：
   `[L-0400]`(2) により $(\Psi) \implies (\Phi)$ が加わるため、$(\Phi), (\mathrm{CL}), (\mathrm{RC}), (\text{P1-M}), (\text{P1-M'}), (\text{M1-P}), (\Psi), (\Pi)$ の 8 命題すべてが互いに同値になる（`[D-L3]`(2)）。
   - なお、この同値は `Q-0037.md` が「根拠が AI 要約の誤りか既知定理か確定できない」としていた「全 $M_3$ 空間が (P) $\iff$ 全 $M_1$ 空間が (P) $\iff M_3 = M_1$」について、（`[L-0397]` 下で）肯定的に裏付けるものである。
3. **肯定側の部分的進展（`[D-L4]`）**：
   $Y$ が $M_1$、$V \in \tau_Y$、$Z := \operatorname{cl}_Y(V)$、$M := Z \setminus V$ のとき、`[L-0441]`(vi) の「$M$ が $M_1$」という条件を「残余核 $R_M(M) = \operatorname{cl}_M(K_H(M))$ が局所閉 (E) 部分空間の可算和（特に $M_1$、または (P)/WAP/逐次/Fréchet–Urysohn/$k$/第一可算な閉部分空間の可算和）」に弱めても $Z$ は $M_1$ になる。

（検索した語「正則閉」「L-0108」「性質 (P)」の範囲では、`[D-L1]`（孤立点稠密 $M_3$ の $M_1$ 空間への正則閉埋め込み）および `[D-L3]`（（RC）・（P1-M）と $(\Psi)$・$(\Phi)$ の同値）は `ledger_view_R38.txt` に見つからなかった。）

## 行き詰まった箇所（あれば）
最終の標的（RC）および中間主張（P1-M）の真偽そのものの解決は、`[D-L3]` が示すとおり、孤立点が稠密な $M_3$ 空間の $M_1$ 性（$\Psi$）の解決、すなわち（`[L-0397]` の下で）`SPEC.md` §1 の主問題（$\Phi$）そのものの解決と同値であった。本草稿の方法では、`[L-0397]` を用いずに $(\text{P1-M}) \implies (\mathrm{RC})$ や $(\Psi) \implies (\Phi)$ を閉じること、および $(\Psi)$ そのものを肯定または否定することはできなかった。

必要だが示せなかった主張（自己完結形）：
> 孤立点の全体 $D := \{x \in X : \{x\} \in \tau\}$ が稠密である任意の `Type 0` の $M_3$ 空間 $(X, \tau)$（`SPEC.md` §2.6）において、任意の $p \in X \setminus D$ に対し、開集合からなる単一 CP 族 $\mathcal{W} \subseteq \tau$ で、すべての $W \in \mathcal{W}$ が $p \in \operatorname{cl}_X(W)$ を満たし、$p$ の任意の開近傍 $U \in \tau$ に対して $W \subseteq U$ となる $W \in \mathcal{W}$ が存在するものが存在するか（肯否いずれも未解決）。

## 探索の記録（短く）
1. **Heath–Junnila 空間 $Z = (X \times \{\infty\}) \cup (X \times \mathbb{N})$ で $V = D \times \mathbb{N}$（$D$ 稠密）をとる反例候補**：$X$ が $M_3$ なら $O_k := S(X \setminus \{p\}, k)$ を用いて $B(U, m) := \{(p, \infty)\} \cup \bigcup_{k \ge m} (((U \cap D) \setminus O_k) \times \{k\})$ とおくと、各 $(x, \infty)$（$x \neq p$）はある $k_0$ で $W(O_{k_0}, k_0)$ が全 $B(U, m)$ と交わらないため、$\mathcal{B}$ は $Z$ で閉 CP 族かつ $B = \operatorname{cl}_Z(B \cap V)$ を満たす。よって $(D \times \mathbb{N}, (p, \infty))$ は常に (P) を満たし、この形の $V$ からは（P1-M）の反例は得られなかった。
2. **$M_1$ 空間 $Y$ の点 $p$ の単一 CP 開近傍基 $\mathcal{U}$ を $V$ で切る方法（$\mathcal{U}' = \{U \cap V : U \in \mathcal{U}\}$）**：$\mathbb{R}^2$ 上で $V = \{y > 0\}$ とし、$U \in \mathcal{U}$ が下部（$y < 0$）から $x \in \partial V$ に接して $x \in \operatorname{cl}(U) \setminus \operatorname{cl}(U \cap V)$ となり得るため、この族だけでは CP 性を保てなかった。また $O_k = S(Y \setminus \{p\}, k)$ で $W(U, k) := (U \cap V) \setminus \overline{O_k}$ としても、固定された $k < k_0$ ごとの $\partial U_i \cap \partial V$ の問題が残った。
3. **上の $V = D \times \mathbb{N}$ を $V = \bigcup_{k \in \mathbb{N}} ((D \cap (G_k \setminus G_{k+1})) \times \{k\})$（互いに素な層化分割）に改良**：これがそのまま $X$ 自身への同相写像を与え、`[D-L1]`（正則閉埋め込み）および `[D-L3]`（（RC）・（P1-M）と $(\Psi)$・$(\Phi)$ の同値）に至った。
4. **一般の稠密開集合 $O \subseteq X$ での `[D-L1]` 拡張の試み**：$f^{-1}(U) = W(U, 0) \cap R$ より連続全単射は保たれるが、$O$ の非孤立点では $V$ が離散位相を持つため $f$ が開写像にならない（孤立点性が必要）。
5. **具体例での退化確認**：`[D-L1]` の構成は $X = \emptyset$・離散空間 $\mathbb{N}$ をステップ 2 で処理し、非自明例 $\{0\} \cup \{1/n : n \ge 1\}$、Arens 空間 $S_2$、蝶ネクタイ空間 $B$（`[L-0015]`）について $R = \operatorname{cl}_Z(V)$ および同相性 $f(W(U, m) \cap R) = U \cap G_m$ を手計算で確認し、退化しないことを確かめた。

## 形式化メモ
- `[D-L1]` の依存先は `[L-0002]`・`[L-0007]`・`[L-0146]` が形式検証済み、`[L-0108]` が形式未着手である。`[L-0108]` を先に形式化すれば、`[D-L1]` は `Z := X × Option ℕ` 上の具体的な写像 `f : R → X` と `Nat.find`（`n_0 = min {n | d ∉ G_n}`）だけで短く Lean 4 に翻訳できる。
- `[D-L2]` の依存先は `[L-0002]`・`[L-0006]`・`[L-0188]` が形式検証済み、`[L-0281]`・`[L-0299]` が形式未着手。
- `[D-L3]`(1) の同相不変性は `Homeomorph.closure_image` や `Set.image_iUnion` に対応する標準 API で 10 行程度で書ける。`[L-0109]`(i)⇔(ii) と `[L-0370]`(1) を含め、`[L-0397]` を必要としない側 `(1)` は形式化の依存グラフが比較的小さい。
- `[D-L4]` は `[L-0441]`・`[L-0438]`・`[L-0436]`・`[L-0281]`（いずれも形式未着手）に依存する。
- 注意点：Lean での `Type 0` 固定に合わせるため、`[D-L1]` では `Z := X × Option ℕ`（`∞` を `none`、`k : ℕ` を `some k`）とすれば宇宙レベルが上がらず `Z : Type` に収まる。
