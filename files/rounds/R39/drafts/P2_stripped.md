# 草稿 R39-P2
## 結果の分類
完全な証明（修復対象の 3 補題 `D-L1`・`D-L2`・`D-L3` の最小修復・自己完結化。ただし `D-L2`(c) および `D-L3` は台帳上「非形式検証済み（LLM の検証のみ、形式は未着手）。文献で既知の定理の書き起こしで、主定理の証明ではない」である `[L-0397]`(b)(c) に依存する；`D-L1` および `D-L2`(a)(b) は `[L-0397]` に依存しない）

## 目標（明示形）と SPEC との関係
R38 の不採用・見送り 3 候補 `C-R38-13`・`C-R38-14`・`C-R38-15` を最小修復・消化し、次の目標を確立する：
> すべての $(Y_1, \tau_1), (M, \tau_M) \in \mathrm{Type\ 0}$ に対し、`Proj.IsM3(Y_1)` であり $Y_1$ が局所閉 Fréchet–Urysohn 部分空間の高々可算被覆を持ち、かつ $M$ が第一可算な $M_3$ 空間（または距離化可能空間）であるならば、直積空間 $Y_1 \times M$ の任意の部分空間 $X \subseteq Y_1 \times M$（部分空間位相、$X = \emptyset$ を許す）は `Proj.IsM1(X)` である。

- **SPEC との関係**：`SPEC.md` §1 の肯定命題 $\Phi$（全 $M_3$ 空間が $M_1$）に対する**特殊クラスの肯定証明（副目標 / 途中の補題）**であり、主定理の残る場合から上記の積の部分空間を除くものである。なお `D-L2`(c) および `D-L3` は `[L-0397]`(b)(c) を前提とするため、無条件の形式検証済み結果ではなく、`[L-0397]` 依存を明示した結果である（一方 `D-L1`・`D-L2`(a)(b) は `[L-0397]` 非依存）。
- **R38 からの修復内容**：
  1. `D-L1`（修復版 `C-R38-13`、`R38-P4/D-L2, D-L3` 統合）：`rounds/R38/verdicts/C-R38-13.json` の全 5 件の指摘を反映し、`[L-0002]`・`[L-0007]`・`[L-0188]`（主張文のみ）および `Classical.choice` を依存に明記。
  2. `D-L2`（修復版 `C-R38-14`、`R38-P4/D-L4`）：旧仮ID `C-R38-12` を採択済み `[L-0453]` に、`C-R38-13` を `[D-L1]` に差し替え、`[L-0002]`・`[L-0005]`・`[L-0100]`・`[L-0188]`・`[L-0281]`・`[L-0290]`・`[L-0317]`・`[L-0370]`（主張文のみ）を点検。(a)(b) は `[L-0397]` 非依存のまま分離維持し、(c) のみが `[L-0397]`(b)(c) 依存であることを明記。
  3. `D-L3`（修復版 `C-R38-15`、`R38-P4/D-L5`）：旧仮ID `C-R38-12` を `[L-0453]` に、`C-R38-14` を `[D-L2]` に差し替え、`[L-0005]`・`[L-0100]`（横断検証で指摘された引用漏れを解消）・`[L-0441]`(iv)（主張文のみ）および `[L-0397]`(b)(c) への推移的依存の明記を反映。

## 概略（5〜10行）
1. **`D-L1`（孤立点稠密な部分空間での $p \in A_H(Y)$）**：Fréchet–Urysohn $M_3$ 空間 $Y_1$ と第一可算 $T_3$ 空間 $M$ の積の部分空間 $Y \subseteq Y_1 \times M$ において、孤立点からなる稠密集合 $D \subseteq Y$ の境界点 $p = (x, y) \in Y \setminus D$ を考える。$y$ の減少正則開近傍列 $\{V_n\}$ と $x$ の層化開近傍列 $\{G_n\}$ で層 $E_n := D \cap (Y_1 \times (V_n \setminus V_{n+1}))$ を切り、$D_\infty := D \cap (Y_1 \times \{y\})$ と $S := \{n : x \in \operatorname{cl}_{Y_1}(\pi_1(E_n))\}$ に応じて 3 場合に分ける。Case 1（$p \in \operatorname{cl}_Y(D_\infty)$）と Case 3（$p \notin \operatorname{cl}_Y(D_\infty)$ かつ $S$ 有限）では $D$ の点列が $p$ に収束して段 0 から $p \in A_H(Y)$ を得、Case 2（$p \notin \operatorname{cl}_Y(D_\infty)$ かつ $S$ 無限）では斜め族 $\mathcal{W} = \{W_{N, f}\}$ を直接構成して単一 CP 開族性を示す。
2. **`D-L2`（単一 Fréchet–Urysohn $M_3$ 因子の場合）**：`[L-0453]`・`[L-0005]`・`[L-0100]`・`[L-0002]` より全部分空間 $X \subseteq Y_1 \times M$ が $M_3$ かつ $M$ が $T_3$。孤立点が稠密な部分空間 $Y$ では `[D-L1]` と `[L-0281]`(1) から $K_H(Y) = \emptyset$ かつ `Proj.IsM1(Y)`（これが (b)）。次に `[L-0290]` と `[L-0317]`(1) により、$X$ で性質 (P) が破綻すれば孤立点稠密な部分空間 $Y \subseteq X$ で $p \in K_H(Y)$ が生じて (b) に矛盾するため $X$ は (P) を持つ（これが (a)；(a)(b) は `[L-0397]` 非依存）。さらに `[L-0397]`(b)(c) から `Proj.IsM1(X)` と全閉集合の CP 外開基を得る（これが (c)）。
3. **`D-L3`（局所閉 Fréchet–Urysohn 高々可算被覆の場合）**：$Y_1 = \bigcup_{k \in \mathbb{N}} S_k$（各 $S_k$ 局所閉 Fréchet–Urysohn）に対し $X_k := X \cap (S_k \times M)$ は $X$ の局所閉集合で部分空間位相が $S_k \times M$ からの部分空間位相と一致するため、`[L-0005]` と `[D-L2]`(c) より各 `Proj.IsM1(X_k)` を得、`[L-0441]`(iv) より `Proj.IsM1(X)` を得る。

## 補題と証明

### D-L1（修復版 `C-R38-13`：`R38-P4/D-L2, D-L3`）
- **主張**:
  $(Y_1, \tau_1), (M, \tau_M) \in \mathrm{Type\ 0}$ とし、`Proj.IsM3(Y_1)`（`SPEC.md` §2.6）かつ $(Y_1, \tau_1)$ は Fréchet–Urysohn 空間（任意の $B \subseteq Y_1$ と $a \in \operatorname{cl}_{Y_1}(B)$ に対し $Y_1$ で $a$ に収束する $B$ の点列が存在する）、$(M, \tau_M)$ は $T_3$ 空間（`SPEC.md` §2.1：$T_1$ かつ正則）かつ第一可算空間（各点に高々可算な開近傍基が存在する）であるとする。$Y \subseteq Y_1 \times M$ に直積位相 $\tau_{\mathrm{prod}}$ からの部分空間位相 $\tau_Y := \{O \cap Y : O \in \tau_{\mathrm{prod}}\}$ を入れ、$D \subseteq Y$ が
  - (i) $\forall d \in D,\ \{d\} \in \tau_Y$
  - (ii) $\operatorname{cl}_Y(D) = Y$
  を満たし、$p = (x, y) \in Y \setminus D$ であるとする。このとき $p \in A_H(Y)$（`[L-0188]` の主張文における定義：単一 CP 開族 $\mathcal{W}(p) \subseteq \tau_Y$ が存在し、$\forall W \in \mathcal{W}(p),\ p \in \operatorname{cl}_Y(W)$ かつ $\forall O \in \tau_Y,\ (p \in O \implies \exists W \in \mathcal{W}(p),\ W \subseteq O)$）である。
- **依存**:
  - `[L-0002]`（非形式検証済み/形式検証済み。主張文のみ使用：`M_3 ⇒ T_3`（特に $T_1$））
  - `[L-0007]`（非形式検証済み/形式検証済み。主張文のみ使用：閉集合の減少開近傍列 $G(F, n)$ の (1) と (3)）
  - `[L-0188]`（非形式検証済み/形式検証済み。主張文中の $A_H(Z)$ の定義のみを使用）
  - `Classical.choice`（選択公理：段 1 の再帰的選択関数、段 5 の点列・$y_{n, k}$・表現 $(N_W, f_W)$ の選択、段 6 の対 $(n_k, y_k)$ の選択）
  - （※ `[L-0397]` に依存しない。）
- **証明**:
  0. **（補助、`R38-P4/D-L2`：$D$ の点列 $(d_k)_{k \in \mathbb{N}}$ が $Y$ で $p$ に収束するならば $p \in A_H(Y)$）**
     各 $m \in \mathbb{N}$ に対し $W_m := \{d_k : k \ge m\}$ とおき、$\mathcal{W} := \{W_m : m \in \mathbb{N}\}$ と定める。
     - (0a 開性)：各 $d_k \in D$ より条件 (i) で $\{d_k\} \in \tau_Y$ であるから、$W_m = \bigcup_{k \ge m} \{d_k\} \in \tau_Y$。よって $\mathcal{W} \subseteq \tau_Y$。
     - (0b 閉包所属と細分性)：任意の $O \in \tau_Y$（$p \in O$）に対し、$d_k \to p$ より $\forall k \ge K,\ d_k \in O$ を満たす $K \in \mathbb{N}$ が存在する。任意の $m \in \mathbb{N}$ について $d_{\max(m, K)} \in W_m \cap O$ であるから $W_m \cap O \neq \emptyset$、ゆえに $p \in \operatorname{cl}_Y(W_m)$。また $W_K = \{d_k : k \ge K\} \subseteq O$ かつ $W_K \in \mathcal{W}$ である。
     - (0c CP 性)：任意の部分族 $\mathcal{W}' \subseteq \mathcal{W}$ をとる。$\mathcal{W}' = \emptyset$ なら $\operatorname{cl}_Y(\bigcup \emptyset) = \operatorname{cl}_Y(\emptyset) = \emptyset = \bigcup_{W \in \emptyset} \operatorname{cl}_Y(W)$。$\mathcal{W}' \neq \emptyset$ なら $I := \{m \in \mathbb{N} : W_m \in \mathcal{W}'\}$ は非空の自然数部分集合ゆえ最小元 $m_0 := \min I$ を持つ。任意の $m \in I$ で $m \ge m_0$ より $W_m \subseteq W_{m_0}$ であり、$W_{m_0} \in \mathcal{W}'$ であるから $\bigcup \mathcal{W}' = W_{m_0}$。したがって $\operatorname{cl}_Y(\bigcup \mathcal{W}') = \operatorname{cl}_Y(W_{m_0}) \subseteq \bigcup_{W \in \mathcal{W}'} \operatorname{cl}_Y(W)$。逆包含 $\bigcup_{W \in \mathcal{W}'} \operatorname{cl}_Y(W) \subseteq \operatorname{cl}_Y(\bigcup \mathcal{W}')$ は常に成立するので等号が成り立つ。
     - (0a)〜(0c) と `[L-0188]` の定義より $p \in A_H(Y)$。

  1. **（$y \in M$ の減少正則開近傍列 $\{V_n\}_{n \in \mathbb{N}}$ の構成）**
     - $M$ の第一可算性より、$y \in M$ に高々可算な開近傍基 $\mathcal{U} \subseteq \tau_M$（$\forall U \in \mathcal{U},\ y \in U$ かつ $\forall O \in \tau_M,\ (y \in O \implies \exists U \in \mathcal{U},\ U \subseteq O)$）が存在する。$M \in \tau_M$ かつ $y \in M$ より、ある $U \in \mathcal{U}$ で $U \subseteq M$ となるため $\mathcal{U}$ は非空である。よって重複を許す全射列挙 $\mathbb{N} \to \mathcal{U}$ により、$\mathbb{N}$ 添字列 $\{U_n\}_{n \in \mathbb{N}}$（各 $U_n \in \tau_M$ かつ $y \in U_n$、さらに $\forall O \in \tau_M,\ (y \in O \implies \exists n \in \mathbb{N},\ U_n \subseteq O)$）を得る。
     - $\mathcal{N}_y := \{W \in \tau_M : y \in W\}$ とおく。$M$ の正則性（`SPEC.md` §2.1）より、各 $W \in \mathcal{N}_y$ に対し $y \in U' \subseteq \operatorname{cl}_M(U') \subseteq W$ を満たす開集合 $U' \in \tau_M$ が存在する。`Classical.choice` により、各 $W \in \mathcal{N}_y$ にそのような開集合 $c(W) \in \mathcal{N}_y$（すなわち $c(W) \in \tau_M$ かつ $y \in c(W) \subseteq \operatorname{cl}_M(c(W)) \subseteq W$）を割り当てる選択関数 $c : \mathcal{N}_y \to \mathcal{N}_y$ を固定する。
     - $n \in \mathbb{N}$ に関する再帰で $V_0 := M$、$V_{n+1} := c(V_n \cap U_n)$ と定義する。
     - 帰納法により全ての $n \in \mathbb{N}$ で $V_n \in \mathcal{N}_y$（とくに $V_n \in \tau_M$ かつ $y \in V_n$）である：$n = 0$ は $M \in \tau_M$ かつ $y \in M$；$n \to n+1$ は $V_n \in \mathcal{N}_y$ と $U_n \in \mathcal{N}_y$ より $V_n \cap U_n \in \mathcal{N}_y$、したがって $V_{n+1} = c(V_n \cap U_n) \in \mathcal{N}_y$。
     - 構成条件より全ての $n \in \mathbb{N}$ で
       $$y \in V_{n+1} \subseteq \operatorname{cl}_M(V_{n+1}) \subseteq V_n \cap U_n$$
       が成り立つ。とくに $V_{n+1} \subseteq V_n$ であるから、帰納法により $m \ge n \implies V_m \subseteq V_n$（単調減少）。
     - **(V1)**：任意の $O \in \tau_M$（$y \in O$）に対し、$\{U_n\}_{n \in \mathbb{N}}$ の開近傍基性より $U_n \subseteq O$ なる $n \in \mathbb{N}$ が存在し、$V_{n+1} \subseteq V_n \cap U_n \subseteq U_n \subseteq O$ が成り立つ。
     - **(V2)**：$\bigcap_{n \in \mathbb{N}} \operatorname{cl}_M(V_n) = \{y\}$。
       - ($\supseteq$)：全ての $n \in \mathbb{N}$ で $y \in V_n \subseteq \operatorname{cl}_M(V_n)$ である。
       - ($\subseteq$)：任意の $u \in M \setminus \{y\}$ をとる。$M$ の $T_1$ 性（`SPEC.md` §2.1）より $M \setminus \{u\} \in \tau_M$ かつ $y \in M \setminus \{u\}$ であるから、(V1) より $V_{n+1} \subseteq M \setminus \{u\}$ なる $n \in \mathbb{N}$ が存在する。構成条件（添字 $n+1$）より $\operatorname{cl}_M(V_{n+2}) \subseteq V_{n+1} \cap U_{n+1} \subseteq V_{n+1} \subseteq M \setminus \{u\}$ であるから、$u \notin \operatorname{cl}_M(V_{n+2})$。よって $u \notin \bigcap_{m \in \mathbb{N}} \operatorname{cl}_M(V_m)$。
     - **(V3)**：全ての $N \in \mathbb{N}$ に対し $V_N \setminus \{y\} = \bigcup_{n \ge N} (V_n \setminus V_{n+1})$。
       - ($\supseteq$)：任意の $n \ge N$ に対し、単調減少性より $V_n \subseteq V_N$、また $y \in V_{n+1}$ より $y \notin V_n \setminus V_{n+1}$ であるから $V_n \setminus V_{n+1} \subseteq V_N \setminus \{y\}$。
       - ($\subseteq$)：任意の $u \in V_N \setminus \{y\}$ をとる。$u \neq y$ と (V2) より、ある $m \in \mathbb{N}$ で $u \notin \operatorname{cl}_M(V_m)$、とくに $u \notin V_m$ である。したがって $\{m \in \mathbb{N} : u \notin V_m\}$ は非空の自然数部分集合であり最小元 $m_0$ を持つ。任意の $j \in \mathbb{N}$（$j \le N$）に対し、単調減少性より $u \in V_N \subseteq V_j$ であるから $j \notin \{m \in \mathbb{N} : u \notin V_m\}$。ゆえに $m_0 > N$（とくに $m_0 \ge 1$）である。$n := m_0 - 1 \in \mathbb{N}$ とおくと $n \ge N$ であり、$m_0$ の最小性より $u \in V_n$ かつ $u \notin V_{n+1}$、すなわち $u \in V_n \setminus V_{n+1}$。

  2. **（$x \in Y_1$ の減少開近傍列 $\{G_n\}_{n \in \mathbb{N}}$ の構成）**
     `Proj.IsM3(Y_1)` より `[L-0002]` から $Y_1$ は $T_3$（とくに $T_1$）であるから $\{x\}$ は $Y_1$ の閉集合である。`[L-0007]` の写像 $G$ を閉集合 $F := \{x\}$ に適用して各 $n \in \mathbb{N}$ に $G_n := G(\{x\}, n)$ とおくと、`[L-0007]`(1) より各 $G_n \in \tau_1$ かつ $x \in G_{n+1} \subseteq G_n$（帰納法により $m \ge n \implies G_m \subseteq G_n$）、`[L-0007]`(3) より $\bigcap_{n \in \mathbb{N}} \operatorname{cl}_{Y_1}(G_n) = \{x\}$ が成り立つ。

  3. **（層の定義と場合分け）**
     $\pi_1 : Y_1 \times M \to Y_1$ を第 1 射影 $\pi_1(a, b) := a$ とする。$D_\infty := D \cap (Y_1 \times \{y\})$、各 $n \in \mathbb{N}$ に対し $E_n := D \cap (Y_1 \times (V_n \setminus V_{n+1}))$、$A_n := \pi_1(E_n) \subseteq Y_1$、および $S := \{n \in \mathbb{N} : x \in \operatorname{cl}_{Y_1}(A_n)\}$ とおく。排中律により、次の互いに排反かつ網羅的な 3 場合に分ける：
     - Case 1：$p \in \operatorname{cl}_Y(D_\infty)$。
     - Case 2：$p \notin \operatorname{cl}_Y(D_\infty)$ かつ $S$ は無限集合。
     - Case 3：$p \notin \operatorname{cl}_Y(D_\infty)$ かつ $S$ は有限集合（$S = \emptyset$ を含む）。

  4. **（Case 1：$p \in \operatorname{cl}_Y(D_\infty)$）**
     任意の $U_1 \in \tau_1$（$x \in U_1$）に対し、$U_1 \times M \in \tau_{\mathrm{prod}}$ ゆえ $(U_1 \times M) \cap Y \in \tau_Y$ かつ $p = (x, y) \in (U_1 \times M) \cap Y$ である。$p \in \operatorname{cl}_Y(D_\infty)$ と $D_\infty \subseteq Y$ より $(U_1 \times M) \cap D_\infty = ((U_1 \times M) \cap Y) \cap D_\infty \neq \emptyset$。元 $(a, b) \in (U_1 \times M) \cap D_\infty$ をとると $a = \pi_1(a, b) \in U_1 \cap \pi_1(D_\infty)$ であるから $x \in \operatorname{cl}_{Y_1}(\pi_1(D_\infty))$。$Y_1$ の Fréchet–Urysohn 性より、$\pi_1(D_\infty)$ の点列 $(x_k)_{k \in \mathbb{N}}$ で $Y_1$ において $x_k \to x$ となるものが存在する。各 $k \in \mathbb{N}$ について $x_k \in \pi_1(D_\infty)$ かつ $D_\infty \subseteq Y_1 \times \{y\}$ であるから $d_k := (x_k, y) \in D_\infty \subseteq D$ である。任意の $O \in \tau_Y$（$p \in O$）に対し、部分空間位相と直積位相の定義より $p = (x, y) \in (U_1 \times U_2) \cap Y \subseteq O$ なる $U_1 \in \tau_1, U_2 \in \tau_M$ が存在する。$x_k \to x$ より全 $k \ge K$ で $x_k \in U_1$ なる $K \in \mathbb{N}$ をとると、$y \in U_2$ かつ $d_k \in D \subseteq Y$ より全 $k \ge K$ で $d_k = (x_k, y) \in (U_1 \times U_2) \cap Y \subseteq O$。よって $Y$ で $d_k \to p$ となり、段 0 より $p \in A_H(Y)$。

  5. **（Case 2：$p \notin \operatorname{cl}_Y(D_\infty)$ かつ $S$ は無限集合）**
     各 $n \in S$ について、$x \in \operatorname{cl}_{Y_1}(A_n)$ かつ $x \in G_n \in \tau_1$（段 2）である。任意の $U_1 \in \tau_1$（$x \in U_1$）に対し $U_1 \cap G_n \in \tau_1$ も $x$ を含むため $U_1 \cap (A_n \cap G_n) = (U_1 \cap G_n) \cap A_n \neq \emptyset$。よって $x \in \operatorname{cl}_{Y_1}(A_n \cap G_n)$。$Y_1$ の Fréchet–Urysohn 性と `Classical.choice` により、各 $n \in S$ に対して $A_n \cap G_n$ の点列 $(x_{n, k})_{k \in \mathbb{N}}$（$Y_1$ で $x_{n, k} \to x$）を選ぶ。さらに各 $n \in S$ と各 $k \in \mathbb{N}$ について $x_{n, k} \in A_n = \pi_1(E_n)$ であるから、`Classical.choice` により $(x_{n, k}, y_{n, k}) \in E_n$ を満たす $y_{n, k} \in V_n \setminus V_{n+1}$ を選び、$d_{n, k} := (x_{n, k}, y_{n, k}) \in E_n \subseteq D$ とおく（したがって常に $x_{n, k} \in G_n$ かつ $y_{n, k} \in V_n$ である）。
     各 $N \in \mathbb{N}$ と各 $f \in \mathbb{N}^S$（$f : S \to \mathbb{N}$）に対し、
     $$W_{N, f} := \bigcup_{\substack{n \in S \\ n \ge N}} \{d_{n, k} : k \ge f(n)\}$$
     とおき、$\mathcal{W} := \{W_{N, f} : N \in \mathbb{N},\ f \in \mathbb{N}^S\}$ と定める。
     - **(5a 開性)**：全ての $d_{n, k} \in D$ より $W_{N, f} \subseteq D$ であるから、条件 (i) より $W_{N, f} = \bigcup_{d \in W_{N, f}} \{d\} \in \tau_Y$。よって $\mathcal{W} \subseteq \tau_Y$。
     - **(5b 閉包所属)**：任意の $W_{N, f} \in \mathcal{W}$ と任意の $O \in \tau_Y$（$p \in O$）をとる。$p = (x, y) \in (U_1 \times U_2) \cap Y \subseteq O$ なる $U_1 \in \tau_1, U_2 \in \tau_M$ をとる。(V1) より $V_{n_1 + 1} \subseteq U_2$ なる $n_1 \in \mathbb{N}$ をとり $N_1 := n_1 + 1$ とおく。$S$ は無限集合（ゆえに $\mathbb{N}$ の非有界部分集合）であるから、$n \in S$ かつ $n \ge \max(N, N_1)$ を満たす $n$ が存在する。$x_{n, k} \to x$ より全 $k \ge K$ で $x_{n, k} \in U_1$ なる $K \in \mathbb{N}$ をとり、$k := \max(f(n), K)$ とおく。すると $n \in S$、$n \ge N$、$k \ge f(n)$ より $d_{n, k} \in W_{N, f}$ であり、また $x_{n, k} \in U_1$、$n \ge N_1$ と段 1 の単調減少性より $y_{n, k} \in V_n \subseteq V_{N_1} \subseteq U_2$、さらに $d_{n, k} \in D \subseteq Y$ より $d_{n, k} \in (U_1 \times U_2) \cap Y \subseteq O$。よって $W_{N, f} \cap O \neq \emptyset$ であり $p \in \operatorname{cl}_Y(W_{N, f})$。
     - **(5c 細分性)**：任意の $O \in \tau_Y$（$p \in O$）に対し $p = (x, y) \in (U_1 \times U_2) \cap Y \subseteq O$ なる $U_1 \in \tau_1, U_2 \in \tau_M$ をとる。(V1) より $V_{n_1 + 1} \subseteq U_2$ なる $n_1 \in \mathbb{N}$ をとり $N := n_1 + 1$ とおく。各 $n \in S$ で $x_{n, k} \to x$ より $\{K \in \mathbb{N} : \forall k \ge K,\ x_{n, k} \in U_1\}$ は非空ゆえ、その最小元を $f(n)$ と定義して $f \in \mathbb{N}^S$ を得る。任意の $d_{n, k} \in W_{N, f}$（$n \in S, n \ge N, k \ge f(n)$）に対し $x_{n, k} \in U_1$、$y_{n, k} \in V_n \subseteq V_N \subseteq U_2$（$n \ge N$ と段 1 の単調減少性）、および $d_{n, k} \in D \subseteq Y$ より $d_{n, k} \in (U_1 \times U_2) \cap Y \subseteq O$。よって $W_{N, f} \in \mathcal{W}$ かつ $W_{N, f} \subseteq O$。
     - **(5d CP 性)**：任意の部分族 $\mathcal{W}' \subseteq \mathcal{W}$ をとる。包含 $\bigcup_{W \in \mathcal{W}'} \operatorname{cl}_Y(W) \subseteq \operatorname{cl}_Y(\bigcup \mathcal{W}')$ は常に成り立つ。逆包含を示す。
       - $\mathcal{W}' = \emptyset$ のとき：$\operatorname{cl}_Y(\bigcup \emptyset) = \operatorname{cl}_Y(\emptyset) = \emptyset = \bigcup_{W \in \emptyset} \operatorname{cl}_Y(W)$ が成り立つ。
       - $\mathcal{W}' \neq \emptyset$ のとき：任意の $z = (a, b) \in \operatorname{cl}_Y(\bigcup \mathcal{W}')$ をとる。
         - $z = p$ ならば、$\mathcal{W}' \neq \emptyset$ よりある $W \in \mathcal{W}'$ をとれば (5b) より $z = p \in \operatorname{cl}_Y(W) \subseteq \bigcup_{W' \in \mathcal{W}'} \operatorname{cl}_Y(W')$。
         - $z \neq p$ ならば、$b \neq y$ または（$b = y$ かつ $a \neq x$）のいずれかである。
           - $b \neq y$ のとき：(V2) より $b \notin \operatorname{cl}_M(V_{M_0})$ なる $M_0 \in \mathbb{N}$ をとり、$Q := Y_1 \times (M \setminus \operatorname{cl}_M(V_{M_0}))$ とおく。$Q \in \tau_{\mathrm{prod}}$ ゆえ $Q \cap Y \in \tau_Y$ かつ $z \in Q \cap Y$。また任意の $n \in S$（$n \ge M_0$）と任意の $k \in \mathbb{N}$ に対し、段 1 の単調減少性より $y_{n, k} \in V_n \subseteq V_{M_0} \subseteq \operatorname{cl}_M(V_{M_0})$ ゆえ $d_{n, k} \notin Q$。
           - $b = y$ かつ $a \neq x$ のとき：段 2 の $\bigcap_{n \in \mathbb{N}} \operatorname{cl}_{Y_1}(G_n) = \{x\}$ より $a \notin \operatorname{cl}_{Y_1}(G_{M_0})$ なる $M_0 \in \mathbb{N}$ をとり、$Q := (Y_1 \setminus \operatorname{cl}_{Y_1}(G_{M_0})) \times M$ とおく。$Q \in \tau_{\mathrm{prod}}$ ゆえ $Q \cap Y \in \tau_Y$ かつ $z \in Q \cap Y$。また任意の $n \in S$（$n \ge M_0$）と任意の $k \in \mathbb{N}$ に対し、段 2 の単調減少性より $x_{n, k} \in G_n \subseteq G_{M_0} \subseteq \operatorname{cl}_{Y_1}(G_{M_0})$ ゆえ $d_{n, k} \notin Q$。
           - いずれの場合も、$z$ の任意の開近傍 $H \in \tau_Y$ に対して $H \cap (Q \cap Y) \in \tau_Y$ も $z$ の開近傍であり、$z \in \operatorname{cl}_Y(\bigcup \mathcal{W}')$ と $\bigcup \mathcal{W}' \subseteq Y$ より $H \cap (Q \cap \bigcup \mathcal{W}') = (H \cap (Q \cap Y)) \cap \bigcup \mathcal{W}' \neq \emptyset$。よって $z \in \operatorname{cl}_Y(Q \cap \bigcup \mathcal{W}')$。
           - `Classical.choice` により、各 $W \in \mathcal{W}'$ について $W = W_{N_W, f_W}$ となる表現 $(N_W, f_W) \in \mathbb{N} \times \mathbb{N}^S$ を 1 つ選ぶ。$F := \{n \in S : n < M_0\}$ とおき、各 $n \in F$ に対し
             $$R_n := \bigcup\bigl\{\{d_{n, k} : k \ge f_W(n)\} : W \in \mathcal{W}',\ N_W \le n\bigr\}$$
             とおく。任意の $q \in Q \cap \bigcup \mathcal{W}'$ に対し、ある $W \in \mathcal{W}'$・$n \in S$（$n \ge N_W$）・$k \ge f_W(n)$ で $q = d_{n, k}$ であるが、$Q$ が $n \ge M_0$ の全ての $d_{n, k}$ を避けるため $n < M_0$、すなわち $n \in F$ かつ $q \in R_n$。よって $Q \cap \bigcup \mathcal{W}' \subseteq \bigcup_{n \in F} R_n$。
           - $F \subseteq \{m \in \mathbb{N} : m < M_0\}$ は有限集合であるから、有限和に対する閉包の分配より $z \in \operatorname{cl}_Y(\bigcup_{n \in F} R_n) = \bigcup_{n \in F} \operatorname{cl}_Y(R_n)$。もし $F = \emptyset$ なら $z \in \emptyset$ で矛盾（とくに $M_0 = 0$ は起こらない）。よって $F \neq \emptyset$ であり、ある $n_0 \in F$ で $z \in \operatorname{cl}_Y(R_{n_0})$ となる。
           - $\operatorname{cl}_Y(\emptyset) = \emptyset$ より $R_{n_0} \neq \emptyset$ であるから、$\{W \in \mathcal{W}' : N_W \le n_0\} \neq \emptyset$ であり、$K := \{f_W(n_0) : W \in \mathcal{W}',\ N_W \le n_0\} \subseteq \mathbb{N}$ は非空で最小元 $m_0 := \min K$ を持つ。$N_{W_0} \le n_0$ かつ $f_{W_0}(n_0) = m_0$ を満たす $W_0 \in \mathcal{W}'$ をとると、任意の $W \in \mathcal{W}'$（$N_W \le n_0$）で $f_W(n_0) \ge m_0 = f_{W_0}(n_0)$ であり、また $n_0 \in F \subseteq S$ かつ $n_0 \ge N_{W_0}$ であるから、
             $$R_{n_0} \subseteq \{d_{n_0, k} : k \ge m_0\} = \{d_{n_0, k} : k \ge f_{W_0}(n_0)\} \subseteq W_{N_{W_0}, f_{W_0}} = W_0。$$
           - 閉包の単調性より $z \in \operatorname{cl}_Y(R_{n_0}) \subseteq \operatorname{cl}_Y(W_0) \subseteq \bigcup_{W \in \mathcal{W}'} \operatorname{cl}_Y(W)$。
     - (5a)〜(5d) と `[L-0188]` の定義より $p \in A_H(Y)$。

  6. **（Case 3：$p \notin \operatorname{cl}_Y(D_\infty)$ かつ $S$ は有限集合）**
     $S = \emptyset$ なら $N_0 := 0$、$S \neq \emptyset$ なら $N_0 := \max S + 1$ とおく。いずれの場合も、全ての $n \in \mathbb{N}$（$n \ge N_0$）に対し $n \notin S$、すなわち $x \notin \operatorname{cl}_{Y_1}(A_n)$ である。
     - $p \notin \operatorname{cl}_Y(D_\infty)$ より $O' := Y \setminus \operatorname{cl}_Y(D_\infty)$ とおくと、$O' \in \tau_Y$、$p \in O'$、かつ $O' \cap D_\infty = \emptyset$ である。
     - **$p \in \operatorname{cl}_Y(\bigcup_{n \ge N_0} E_n)$ の証明**：任意の $O \in \tau_Y$（$p \in O$）をとる。$O \cap O' \in \tau_Y$ かつ $p \in O \cap O'$ より、$p = (x, y) \in (U_1 \times U_2) \cap Y \subseteq O \cap O'$ なる $U_1 \in \tau_1, U_2 \in \tau_M$ が存在する。(V1) より $V_{n_1 + 1} \subseteq U_2$ なる $n_1 \in \mathbb{N}$ をとり $N_1 := n_1 + 1$、$N_2 := \max(N_0, N_1)$ とおく。段 1 より $V_{N_2} \in \tau_M$ かつ $y \in V_{N_2}$ であるから $(U_1 \times V_{N_2}) \cap Y \in \tau_Y$ は $p$ の開近傍であり、条件 (ii)（$\operatorname{cl}_Y(D) = Y$）より、ある $d = (a, b) \in D \cap ((U_1 \times V_{N_2}) \cap Y)$ が存在する。単調減少性より $V_{N_2} \subseteq V_{N_1} \subseteq U_2$ であるから $d \in (U_1 \times U_2) \cap Y \subseteq O \cap O'$、すなわち $d \in O$ かつ $d \in O'$。もし $b = y$ ならば $d \in D \cap (Y_1 \times \{y\}) = D_\infty$ となり $d \in O' \cap D_\infty = \emptyset$ に矛盾するため、$b \neq y$ である。よって $b \in V_{N_2} \setminus \{y\}$ であり、(V3) よりある $n \in \mathbb{N}$（$n \ge N_2 \ge N_0$）で $b \in V_n \setminus V_{n+1}$ となる。したがって $d \in O \cap E_n \subseteq O \cap \bigcup_{m \ge N_0} E_m$。よって $p \in \operatorname{cl}_Y(\bigcup_{n \ge N_0} E_n)$。
     - **$x \in \operatorname{cl}_{Y_1}(\bigcup_{n \ge N_0} A_n)$ の証明**：任意の $U_1 \in \tau_1$（$x \in U_1$）に対し、$U_1 \times M \in \tau_{\mathrm{prod}}$ より $(U_1 \times M) \cap Y \in \tau_Y$ は $p = (x, y)$ の開近傍である。上で示した $p \in \operatorname{cl}_Y(\bigcup_{n \ge N_0} E_n)$ より、ある $n \ge N_0$ と $q = (a, b) \in E_n \cap ((U_1 \times M) \cap Y)$ が存在する。すると $a = \pi_1(q) \in U_1 \cap A_n \subseteq U_1 \cap \bigcup_{m \ge N_0} A_m$。よって $x \in \operatorname{cl}_{Y_1}(\bigcup_{n \ge N_0} A_n)$。
     - **点列の構成**：$Y_1$ の Fréchet–Urysohn 性より、$\bigcup_{n \ge N_0} A_n$ の点列 $(x_k)_{k \in \mathbb{N}}$ で $Y_1$ において $x_k \to x$ となるものが存在する。各 $k \in \mathbb{N}$ について $x_k \in \bigcup_{n \ge N_0} A_n$ より、ある $n \ge N_0$ と $y' \in V_n \setminus V_{n+1}$ で $(x_k, y') \in E_n$ となる対 $(n, y')$ が存在するので、`Classical.choice` によりそのような対 $(n_k, y_k)$ を選び、$d_k := (x_k, y_k) \in E_{n_k} \subseteq D$ とおく。
     - **$\{k \in \mathbb{N} : n_k < M_0\}$ の有限性**：任意の $M_0 \in \mathbb{N}$ をとり $J_{M_0} := \{k \in \mathbb{N} : n_k < M_0\}$ とおく。$M_0 \le N_0$ のときは全 $k \in \mathbb{N}$ で $n_k \ge N_0 \ge M_0$ より $J_{M_0} = \emptyset$（有限）。$M_0 > N_0$ のとき、背理法で $J_{M_0}$ が無限と仮定する。$J_{M_0} = \bigcup_{n \in \{N_0, \dots, M_0 - 1\}} \{k \in \mathbb{N} : n_k = n\}$ は有限個の集合の和であるから、ある $n^* \in \{N_0, \dots, M_0 - 1\}$ について $K^* := \{k \in \mathbb{N} : n_k = n^*\}$ は無限集合（ゆえに $\mathbb{N}$ の非有界部分集合）である。任意の $U_1 \in \tau_1$（$x \in U_1$）に対し $x_k \to x$ より全 $k \ge K_1$ で $x_k \in U_1$ なる $K_1 \in \mathbb{N}$ が存在し、$K^*$ の非有界性より $k^* \in K^*$（$k^* \ge K_1$）をとれば $x_{k^*} \in U_1 \cap A_{n^*}$。よって $x \in \operatorname{cl}_{Y_1}(A_{n^*})$、すなわち $n^* \in S$ となるが、$n^* \ge N_0$ と $N_0$ の取り方に矛盾する。したがって $J_{M_0}$ は有限である。
     - **$d_k \to p$ の確認**：任意の $O \in \tau_Y$（$p \in O$）に対し、$p = (x, y) \in (U_1 \times U_2) \cap Y \subseteq O$ なる $U_1 \in \tau_1, U_2 \in \tau_M$ をとる。$x_k \to x$ より全 $k \ge K_1$ で $x_k \in U_1$ なる $K_1 \in \mathbb{N}$ をとる。また (V1) より $V_{m_0 + 1} \subseteq U_2$ なる $m_0 \in \mathbb{N}$ をとり $M_0 := m_0 + 1$ とおく。$J_{M_0}$ は有限であるから、$J_{M_0} = \emptyset$ なら $K_2 := 0$、$J_{M_0} \neq \emptyset$ なら $K_2 := \max J_{M_0} + 1$ とおけば、全 $k \ge K_2$ で $n_k \ge M_0$ となり、段 1 の単調減少性より $y_k \in V_{n_k} \subseteq V_{M_0} \subseteq U_2$。したがって $K := \max(K_1, K_2)$ とおけば、全 $k \ge K$ で $x_k \in U_1$、$y_k \in U_2$、および $d_k \in D \subseteq Y$ より $d_k = (x_k, y_k) \in (U_1 \times U_2) \cap Y \subseteq O$。よって $Y$ で $d_k \to p$ となり、段 0 より $p \in A_H(Y)$。

  Case 1〜3 のすべてで $p \in A_H(Y)$ が示された。∎

### D-L2（修復版 `C-R38-14`：`R38-P4/D-L4`）
- **主張**:
  $(Y_1, \tau_1), (M, \tau_M) \in \mathrm{Type\ 0}$ とし、`Proj.IsM3(Y_1)`、$Y_1$ は Fréchet–Urysohn 空間（任意の $B \subseteq Y_1$ と $a \in \operatorname{cl}_{Y_1}(B)$ に対し $Y_1$ で $a$ に収束する $B$ の点列が存在する）、かつ $M$ は第一可算な $M_3$ 空間または距離化可能空間とする。直積空間 $Y_1 \times M$ の任意の部分空間 $X \subseteq Y_1 \times M$（直積位相からの部分空間位相、$X = \emptyset$ を許す）について、次が成り立つ。
  - (a) `Proj.IsM3(X)` であり、$X$ は性質 (P)（`[L-0370]` の主張文における定義）を持つ。
  - (b) $Y \subseteq Y_1 \times M$ が孤立点の全体が稠密な部分空間（部分空間位相、$Y = \emptyset$ を許す）であるならば、`Proj.IsM3(Y)`、$K_H(Y) = \emptyset$（`[L-0188]` の主張文における定義）、かつ `Proj.IsM1(Y)` である。
  - (c) `Proj.IsM1(X)` であり、かつ $X$ の全ての閉集合は $X$ で CP 外開基（開集合の CP 族で、全ての元がその閉集合を含み、その閉集合を含む任意の開集合がある元を含むもの）を持つ。
  - （**`[L-0397]` 依存の分離注記**：(a) と (b) は `[L-0397]` に依存しない。(c) のみが `[L-0397]`(b)(c)（非形式検証済みだが、**LLM の検証のみ・形式未着手・文献で既知の定理の書き起こし**であり、主定理の証明ではない）に依存する。）
- **依存**:
  - `[D-L1]`（(b) で使用；これにより `Classical.choice` に推移依存）
  - `[L-0453]`（非形式検証済み/形式未着手。ステップ 2：`Type 0` の $M_3$ 空間 2 つの直積は $M_3$）
  - `[L-0002]`（非形式検証済み/形式検証済み。ステップ 2：$M_3 \implies T_3$）
  - `[L-0005]`（非形式検証済み/形式検証済み。ステップ 2：$M_3$ 空間の任意部分空間は $M_3$）
  - `[L-0100]`（非形式検証済み/形式未着手。ステップ 1：任意の距離空間（空を含む）は $M_3$）
  - `[L-0188]`（非形式検証済み/形式検証済み。主張文中の $A_H(Z), K_H(Z)$ の定義のみを使用）
  - `[L-0281]`（非形式検証済み/形式未着手。ステップ 3：(1) $M_3$ 空間で `Proj.IsM1(Y)` $\iff K_H(Y) = \emptyset$）
  - `[L-0290]`（非形式検証済み/形式未着手。ステップ 4：$M_3$ の開 $O$ に部分空間 $O$ の閉離散 $D \subseteq O$ で $\operatorname{cl}_X(D) = D \cup (\operatorname{cl}_X(O) \setminus O)$ を満たすものが存在）
  - `[L-0317]`（非形式検証済み/形式未着手。ステップ 4：(1) $(O, p)$ で (P) 不成立なら $Y := \operatorname{cl}_X(D)$ は孤立点が稠密な $M_3$ 空間で $p \in K_H(Y)$）
  - `[L-0370]`（非形式検証済み/形式未着手。主張文中の性質 (P) の定義のみを使用）
  - `[L-0397]`（**ステップ 5＝(c) のみで使用**。非形式検証済み/形式未着手・LLM 検証のみ・文献書き起こし。(a)(b) では不使用）
  - `Classical.choice`（`[D-L1]` 経由で (a)(b)(c) に推移依存；距離化可能 $M$ で距離 $d_M$ を取る場合にも使用）
- **証明**:
  1. **（距離化可能 $M$ の確認）**
     $M$ が距離化可能空間ならば、`Classical.choice` により $M$ の位相を誘導する距離 $d_M$ をとる。`[L-0100]` より `Proj.IsM3(M)` である（$M = \emptyset$ を含む）。また各 $q \in M$ に対し、開球族 $\mathcal{U}_q := \{B_M(q, 1/(n+1)) : n \in \mathbb{N}\}$（$B_M(q, r) := \{z \in M : d_M(q, z) < r\}$）は高々可算であり、各元が開集合かつ $q$ を含み（$d_M(q, q) = 0 < 1/(n+1)$）、$q$ の任意の開近傍 $O$ に対して $B_M(q, r) \subseteq O$ なる $r > 0$ をとればアルキメデスの性質により $1/(n+1) < r$ なる $n \in \mathbb{N}$ が存在して $B_M(q, 1/(n+1)) \subseteq O$ となるため、$M$ は第一可算である（$M = \emptyset$ では空に成立）。したがってどちらの仮定の下でも $M$ は第一可算な $M_3$ 空間である。
  2. **（全部分空間の $M_3$ 性と $M$ の $T_3$ 性）**
     `[L-0453]` より `Proj.IsM3(Y_1 × M)` であり、`[L-0005]` より任意の部分空間 $Z \subseteq Y_1 \times M$（とくに $X$ および (b) の $Y$）について `Proj.IsM3(Z)` が成り立つ。またステップ 1 と `[L-0002]` より $M$ は $T_3$ 空間である。
  3. **（(b) の証明；`[L-0397]` 非依存）**
     $Y \subseteq Y_1 \times M$ の孤立点全体 $D^* := \{d \in Y : \{d\} \in \tau_Y\}$ が $\operatorname{cl}_Y(D^*) = Y$ を満たすとする。ステップ 2 より `Proj.IsM3(Y)` である。
     - $Y = \emptyset$ のとき：$K_H(\emptyset) = \emptyset \setminus A_H(\emptyset) = \emptyset$ であり、空族 $\mathcal{B} = \emptyset$（$\mathcal{B}_n := \emptyset$）により `Proj.IsM1(∅)` が成り立つ。
     - $Y \neq \emptyset$ のとき：任意の $p \in Y$ をとる。
       - $p \in D^*$ ならば、単元族 $\mathcal{W} := \{\{p\}\}$ は $\{p\} \in \tau_Y$、$p \in \{p\} \subseteq \operatorname{cl}_Y(\{p\})$、任意の $O \in \tau_Y$（$p \in O$）で $\{p\} \subseteq O$、かつ部分族 $\mathcal{W}' \subseteq \mathcal{W}$ は $\emptyset$ か $\{\{p\}\}$ のいずれかでともに $\operatorname{cl}_Y(\bigcup \mathcal{W}') = \bigcup_{W \in \mathcal{W}'} \operatorname{cl}_Y(W)$ を満たすため、`[L-0188]` の定義より $p \in A_H(Y)$。
       - $p \in Y \setminus D^*$ ならば、$D := D^*$ が (i) $\forall d \in D^*,\ \{d\} \in \tau_Y$ と (ii) $\operatorname{cl}_Y(D^*) = Y$ を満たすため、`[D-L1]` より $p \in A_H(Y)$。
       - したがって $A_H(Y) = Y$、すなわち $K_H(Y) = Y \setminus A_H(Y) = \emptyset$。`Proj.IsM3(Y)` と `[L-0281]`(1) より `Proj.IsM1(Y)`。
  4. **（(a) の証明；`[L-0397]` 非依存）**
     ステップ 2 より `Proj.IsM3(X)` である。$X = \emptyset$ のときは $p \in \operatorname{cl}_X(O) \setminus O = \emptyset$ が存在しないため性質 (P) は空に成立する。以下、背理法で $X$ が性質 (P) を持たないと仮定する。`[L-0370]`（主張文）の定義（`[L-0317]` の定義と一致）より、開集合 $O \subseteq X$ と点 $p \in \operatorname{cl}_X(O) \setminus O$ が存在して $(O, p)$ で (P) が成り立たない。`[L-0290]` を $(X, O)$ に適用すると、部分空間 $O$ の閉かつ離散な部分集合 $D \subseteq O$ で $\operatorname{cl}_X(D) = D \cup (\operatorname{cl}_X(O) \setminus O)$ を満たすものが存在する。$Y := \operatorname{cl}_X(D)$ とおく。$Y \subseteq X \subseteq Y_1 \times M$ より、任意の $W \in \tau_{\mathrm{prod}}$ で $(W \cap X) \cap Y = W \cap Y$ であるから、$Y$ が $X$ から受け継ぐ部分空間位相は $Y_1 \times M$ から受け継ぐ部分空間位相と一致する。`[L-0317]`(1) より $Y$ は孤立点の全体が稠密な $M_3$ 空間で $p \in K_H(Y)$ である（なお $D$ の $Y$ での稠密性は $Y = \operatorname{cl}_X(D)$ から、各 $d \in D$ の $Y$ での孤立性は $O$ での $D$ の離散性から $Q \subseteq O$（$X$ で開）を $Q \cap D = \{d\}$ ととれば $Q \cap (\operatorname{cl}_X(O) \setminus O) = \emptyset$ より $Q \cap Y = \{d\}$ となることから直接も確かめられる）。しかしこれは (b) による $K_H(Y) = \emptyset$ に矛盾する。よって $X$ は性質 (P) を持つ。
  5. **（(c) の証明；`[L-0397]`(b)(c) に依存）**
     (a) より $X$ は性質 (P) を持つ $M_3$ 空間であるから、`[L-0397]`(b)(c)（非形式検証済み・LLM 検証のみ・形式未着手・文献書き起こし）により、$X$ の全ての閉集合は $X$ で CP 外開基を持ち、かつ `Proj.IsM1(X)` である。∎

### D-L3（修復版 `C-R38-15`：`R38-P4/D-L5`）
- **主張**:
  $(Y_1, \tau_1), (M, \tau_M) \in \mathrm{Type\ 0}$ とし、`Proj.IsM3(Y_1)`、$Y_1 = \bigcup_{k \in \mathbb{N}} S_k$（各 $S_k$ は $Y_1$ の局所閉集合、すなわち閉集合と開集合の共通部分で空集合を許し、部分空間として Fréchet–Urysohn 空間）、かつ $M$ は第一可算な $M_3$ 空間または距離化可能空間とする。このとき $Y_1 \times M$ の任意の部分空間 $X \subseteq Y_1 \times M$（直積位相からの部分空間位相、$X = \emptyset$ を許す）は `Proj.IsM1(X)` である。
  - （**`[L-0397]` 推移的依存の注記**：本補題は `[D-L2]`(c) 経由で `[L-0397]`(b)(c)（非形式検証済みだが、**LLM の検証のみ・形式未着手・文献で既知の定理の書き起こし**であり、主定理の証明ではない）に推移的に依存する。）
- **依存**:
  - `[D-L2]`（ステップ 4：(c) を使用；これにより `[D-L1]`・`Classical.choice` および **`[L-0397]`(b)(c)** に推移依存）
  - `[L-0453]`（非形式検証済み/形式未着手。ステップ 1：`Type 0` の $M_3$ 空間 2 つの直積は $M_3$）
  - `[L-0005]`（非形式検証済み/形式検証済み。ステップ 1・4：$M_3$ 空間の任意部分空間は $M_3$）
  - `[L-0100]`（非形式検証済み/形式未着手。ステップ 1：任意の距離空間（空を含む）は $M_3$）
  - `[L-0441]`（非形式検証済み/形式未着手。ステップ 5：(iv) $M_3$ 空間が高々可算個の局所閉 $M_1$ 部分空間で覆われれば $M_1$）
  - `Classical.choice`（`[D-L2]` 経由で推移依存；距離化可能 $M$ で距離 $d_M$ を取る場合にも使用）
- **証明**:
  1. **（$M$ の第一可算 $M_3$ 性と `Proj.IsM3(X)`）**
     $M$ が距離化可能空間ならば、`Classical.choice` でその位相を誘導する距離 $d_M$ をとると、`[L-0100]` より `Proj.IsM3(M)`（$M = \emptyset$ を含む）であり、各 $q \in M$ で高々可算開球族 $\{B_M(q, 1/(n+1)) : n \in \mathbb{N}\}$ が開近傍基をなすため第一可算である（$M = \emptyset$ では空に成立）。よっていずれの仮定でも $M$ は第一可算な $M_3$ 空間である。`[L-0453]` より `Proj.IsM3(Y_1 × M)`、したがって `[L-0005]` より `Proj.IsM3(X)` である。
  2. **（$X$ の局所閉被覆の構成）**
     各 $k \in \mathbb{N}$ に対し、$S_k$ は $Y_1$ の局所閉集合であるから $S_k = C_k \cap O_k$（$C_k$ は $Y_1$ の閉集合、$O_k \in \tau_1$）と書ける。$Y_1 \times M$ において $C_k \times M$ は閉集合（補集合 $(Y_1 \setminus C_k) \times M \in \tau_{\mathrm{prod}}$）かつ $O_k \times M \in \tau_{\mathrm{prod}}$ である。したがって $X_k := X \cap (S_k \times M) = (X \cap (C_k \times M)) \cap (X \cap (O_k \times M))$ は $X$ の閉集合と開集合の共通部分、すなわち $X$ の局所閉集合である（$X_k = \emptyset$ を許す）。また
     $$\bigcup_{k \in \mathbb{N}} X_k = X \cap \bigcup_{k \in \mathbb{N}} (S_k \times M) = X \cap \Bigl(\Bigl(\bigcup_{k \in \mathbb{N}} S_k\Bigr) \times M\Bigr) = X \cap (Y_1 \times M) = X。$$
  3. **（部分空間位相の一致）**
     各 $k \in \mathbb{N}$ について、$S_k \times M$ 上の 2 つの位相（$Y_1 \times M$ からの部分空間位相 $\tau_{S_k \times M}$ と、部分空間 $(S_k, \tau_{S_k})$ および $(M, \tau_M)$ の直積位相 $\tau_{\mathrm{prod}(S_k, M)}$）は一致する：
     - 任意の $U_1 \in \tau_1, U_2 \in \tau_M$ で $(U_1 \cap S_k) \times U_2 = (U_1 \times U_2) \cap (S_k \times M)$ であり、任意和は $S_k \times M$ との共通部分と可換であるから $\tau_{\mathrm{prod}(S_k, M)} \subseteq \tau_{S_k \times M}$。
     - 逆に任意の $W \in \tau_{\mathrm{prod}}$ は $W = \bigcup_{i \in I} (U_{1, i} \times U_{2, i})$（$U_{1, i} \in \tau_1, U_{2, i} \in \tau_M$）と書けるため $W \cap (S_k \times M) = \bigcup_{i \in I} ((U_{1, i} \cap S_k) \times U_{2, i}) \in \tau_{\mathrm{prod}(S_k, M)}$ となり $\tau_{S_k \times M} \subseteq \tau_{\mathrm{prod}(S_k, M)}$。
     さらに $X_k \subseteq X \subseteq Y_1 \times M$ かつ $X_k \subseteq S_k \times M \subseteq Y_1 \times M$ より、任意の $W \in \tau_{\mathrm{prod}}$ で $(W \cap X) \cap X_k = W \cap X_k = (W \cap (S_k \times M)) \cap X_k$ であるから、$X_k$ が $X$ から受け継ぐ部分空間位相は $(S_k, \tau_{S_k}) \times (M, \tau_M)$ から受け継ぐ部分空間位相と一致する。
  4. **（各 $X_k$ の $M_1$ 性）**
     各 $k \in \mathbb{N}$ に対し、$S_k \in \mathrm{Type\ 0}$ は `[L-0005]` より `Proj.IsM3(S_k)` かつ仮定より Fréchet–Urysohn 空間であり、$M$ は第一可算な $M_3$ 空間（ステップ 1）、$X_k \subseteq S_k \times M$ である（位相はステップ 3 で一致、$X_k = \emptyset$ を許す）。よって `[D-L2]`(c) を $(S_k, M, X_k)$ に適用して `Proj.IsM1(X_k)` を得る。
  5. **（結論）**
     ステップ 1・2・4 より、$M_3$ 空間 $X \in \mathrm{Type\ 0}$ は高々可算個（$\mathbb{N}$ 添字列）の局所閉な $M_1$ 部分空間 $\{X_k\}_{k \in \mathbb{N}}$ で覆われる（空片を許す）。したがって `[L-0441]`(iv) より `Proj.IsM1(X)` である。∎

## 目標の証明（または反例）
$(Y_1, \tau_1), (M, \tau_M) \in \mathrm{Type\ 0}$ が `Proj.IsM3(Y_1)` を満たし、$Y_1$ が局所閉 Fréchet–Urysohn 部分空間の高々可算被覆 $\mathcal{S}$ を持ち、$M$ が第一可算な $M_3$ 空間（または距離化可能空間）であり、$X \subseteq Y_1 \times M$（部分空間位相、$X = \emptyset$ を許す）とする。
- $\mathcal{S} = \emptyset$ の場合は $Y_1 = \emptyset$ ゆえ、全ての $k \in \mathbb{N}$ で $S_k := \emptyset$ とおく。
- $\mathcal{S} \neq \emptyset$ で高々可算の場合は、重複を許す全射列挙 $\mathbb{N} \to \mathcal{S}$ により $Y_1 = \bigcup_{k \in \mathbb{N}} S_k$（各 $S_k \in \mathcal{S}$）と $\mathbb{N}$ 添字化する。
（空集合 $\emptyset = \emptyset \cap \emptyset$ は $Y_1$ で局所閉かつ空に Fréchet–Urysohn である。）
これにより `[D-L3]` の仮定がすべて満たされるため、`[D-L3]` を適用して `Proj.IsM1(X)` を得る。∎

（※ なおこの結論は `[D-L2]`(c) 経由で `[L-0397]`(b)(c)（LLM 検証のみ・形式未着手・文献書き起こし）および `Classical.choice` に推移的に依存する。`[L-0397]` を仮定しない場合に本草稿から無条件に得られる最良の結果は、`[D-L2]`(a)(b)（単一 Fréchet–Urysohn $M_3$ 因子 $Y_1$ と第一可算 $M_3$ 空間 $M$ の積 $Y_1 \times M$ の全部分空間 $X$ が性質 (P) を持つこと、および孤立点が稠密な任意部分空間 $Y \subseteq Y_1 \times M$ が $K_H(Y) = \emptyset$ かつ `Proj.IsM1(Y)` であること）である。）

## 行き詰まった箇所（あれば）
数学的な行き詰まりはない（R38 の全指摘を解消した）。残る課題は形式化・無条件化に関する次の 2 点のみである：
1. **`[L-0397]` 依存鎖（`L-0393`〜`L-0397`）の形式未着手**：`[D-L2]`(c) と `[D-L3]` から `[L-0397]` への依存を取り除けるかどうか、あるいは `L-0393`〜`L-0397` をそのまま Lean 形式化するかどうかは本草稿では扱っていない。
2. **「$Y_1$ が Fréchet–Urysohn $M_3$ 空間ならば $\mu$-空間か」等のより広いクラス（`Q-0036`・`Q-0037`）**：本草稿の修復対象外であり、未読文献の結果は一切前提にしていない。

## 探索の記録（短く）
- **`[D-L3]` における `[D-L2]`(c) の代わりに `[D-L2]`(b) を直接使って `[L-0397]` 依存を消せないか？**：`[L-0441]`(iv) は各局所閉片 $X_k$ が $M_1$（または `(E)`）であることを要求するため、`[D-L2]`(a)(b) の「$X_k$ が性質 (P) を持つ」「孤立点稠密な部分空間が $M_1$」だけでは、この草稿の方法では `Proj.IsM1(X_k)` を示せなかった（止まった段は「性質 (P) $\implies M_1$」であり、これがまさに `[L-0397]`(c)）。
- **なお `[D-L3]` の依存整理の副次的確認**：`[D-L3]` は `[D-L2]`(c) のうち `Proj.IsM1(X_k)` のみを使っており、`[L-0397]`(b)（CP 外開基）は `[L-0441]`(iv) 内部の `[L-0438]` で賄われているが、主張の最小修復のため `[D-L2]`(c) は元の `C-R38-14`(c) の形のまま維持した。

## 形式化メモ
- **`[D-L1]`**:
  - `Nat.rec` で `V : ℕ → {W : Set M // IsOpen W ∧ y ∈ W}` を定義し、`Classical.choice`（または `Classical.choose`）による選択関数 `c` を適用すると、部分関数や依存性の煩雑さを回避できる。
  - `ℕ` 添字列 `U_n` は `Set.Countable.exists_surjective`（または `Encodable` / `Countable` と非空性）で得られる。
  - 段 5 の `f : S → ℕ`（または `Subtype (· ∈ S) → ℕ`）と `W_{N, f}` は、`d` の定義を `∀ n : S, ℕ → Y` にしておけばそのまま扱える。`(5d)` の表現選択は `∃ N f, W = W_{N, f}` に対する `Classical.choose` で 1 行。
  - `S` の無限性からの「任意の $L \in \mathbb{N}$ で $\exists n \in S,\ n \ge L$」は `Set.Infinite.exists_gt`（または `Set.Infinite.natEmbedding`）で簡潔に形式化できる。
  - 段 6 の `J_{M_0}` 有限性は `Finset.range M_0` 上の有限和分解と `Set.Finite.biUnion`（背理法は `Set.Infinite`）で直接書ける。
- **`[D-L2]`・`[D-L3]`**:
  - `[L-0002]`・`[L-0005]`・`[L-0007]`・`[L-0188]` はすでに形式検証済み。一方、`[L-0453]`・`[L-0100]`・`[L-0281]`・`[L-0290]`・`[L-0317]`・`[L-0370]`・`[L-0441]`・`[L-0397]` は形式未着手。
  - 部分空間位相の一致（`[D-L2]` ステップ 4、`[D-L3]` ステップ 3）は、`Homeomorph` / `IsInducing`（`IsInducing.subtypeVal` や `Set.prod_inter_prod`）で形式化するのが簡潔。
  - 距離化可能空間 $M$ に対する可算開近傍基は `Metric.isOpen_ball`・`Metric.mem_ball_self`・`exists_nat_one_div_lt`（アルキメデスの性質）で構成できる。
