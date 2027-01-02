# 草稿 R44-P3

## 結果の分類
**正確な部分結果**（副主張の完全証明＋主中間主張の無条件な同値還元＋孤立点除去による $\sigma$-mosaical 開基の完全特徴付け＋境界が $\sigma$-mosaical 開基を持つ場合の性質 `(P)` の十分条件。主中間主張自体の真偽は未決着であり、既知の未解決問題 `C_k(\mathbb{P}, \mathbb{R})` の $\mu$-空間性／$\sigma$-mosaical 開基の存在と同値であることを無条件に示した）。

- 確信度（証明した補題群 `D-L1`〜`D-L5` の正しさ）: **0.95**
- 確信度（主中間主張の真偽そのもの）: **未決定**（肯定・否定とも本草稿の方法では未決着）

## 目標（明示形）と SPEC との関係

本枠（R44-P3、`rounds/R44/plan.json` の `slots[2]`）の目標は、次の副主張と主中間主張を調べ、`L-0450` の原子分割と `L-0494`・`L-0472` の $\sigma$-mosaical 開基を接続することである。

- **副主張（完全証明：`D-L1`(1)）**：
  $$\forall (Y, \tau_Y) : \mathrm{Type\ 0},\ \forall \mathcal{Q} \subseteq \mathcal{P}(Y),\quad \bigl(\mathrm{Proj.IsM3}(Y) \land Y\text{ が可算ネットワークを持つ} \land \mathcal{Q}\text{ が閉集合の単一 CP 族}\bigr) \implies \mathcal{Q}\text{ は [L-0378] の意味で mosaical}.$$
- **主中間主張（$\Psi_{\mathrm{sep}}^{\infty,\mathrm{mos}}$、本草稿では無条件な同値還元 `D-L4` まで達成し、真偽自体は未決着）**：
  $$\forall (Y, \tau_Y) : \mathrm{Type\ 0},\quad \bigl(\mathrm{Proj.IsM3}(Y) \land \mathrm{Iso}(Y)\text{ が可算無限} \land \operatorname{cl}_Y(\mathrm{Iso}(Y)) = Y\bigr) \implies \exists (\mathcal{B}_n)_{n \in \mathbb{N}}\ (\forall n \in \mathbb{N},\ \mathcal{B}_n \subseteq \tau_Y\text{ は mosaical}),\ \bigcup_{n \in \mathbb{N}} \mathcal{B}_n\text{ は }\tau_Y\text{ の開基}.$$

**SPEC との関係**：
- 本問題（`SPEC.md` §1・§10）は肯定命題 $\Phi : \forall (X : \mathrm{Type\ 0}),\ \mathrm{Proj.IsM3}(X) \to \mathrm{Proj.IsM1}(X)$ と否定命題 $\neg \Phi$ の決定である。
- `[L-0471]`(1)(2)（非形式検証済み・形式未着手）は無条件に $\Phi_{\mathrm{sep}} \implies \Psi_{\mathrm{sep}} \iff \Psi_{\mathrm{sep}}^\infty$ を与え、`[L-0471]`(3) は `[L-0397]`（形式検証済み FT-0054）の下で $\Phi_{\mathrm{sep}} \iff \Psi_{\mathrm{sep}} \iff \Psi_{\mathrm{sep}}^\infty$ を与える。
- `[L-0494]`（非形式検証済み・形式未着手；直接引用する主張には `[L-0397]`・`[L-0423]` は含まれない）により、主中間主張が真ならば $\Psi_{\mathrm{sep}}^\infty$ に属する全空間が `[L-0472]`(c)(b)(a) を満たし、さらに `[L-0423]`(1)（非形式検証済み・文献既知定理の書き起こし）を仮定すれば $\Psi_{\mathrm{sep}}^\infty$ が従い、`[L-0471]`(3) を経由して可分主定理 $\Phi_{\mathrm{sep}}$（`[L-0324]`・`[L-0443]`(1) により $C_k(\mathbb{P}, \mathbb{R})$ の全部分空間を含む）が従う。
- なお、`[L-0494]`・`[L-0472]`・`[L-0450]`・`[L-0378]`・`[L-0471]`・`[L-0423]` はいずれも非形式検証済み（LLM 検証のみ・形式未着手）であり、`[L-0002]`・`[L-0004]`・`[L-0005]`・`[L-0006]`・`[L-0013]`・`[L-0035]`・`[L-0107]`・`[L-0146]`・`[L-0397]` は形式検証済みである。

## 概略（5〜10行）
1. **`D-L1`（副主張＋双対開族＋$M_0$ への系）**：可算ネットワークを持つ $M_3$ 空間 $Y$ の単一閉 CP 族 $\mathcal{Q}$ は、`[L-0450]`(1)(2)(3) の原子分割・`[L-0013]`（開集合は $F_\sigma$）・`[L-0378]`(2) から直ちに mosaical である。双対として、原子半順序 $P$ の上向き集合の引き戻し開族 $\mathcal{W}_{\mathcal{Q}}$ と補集合開族 $\mathcal{Q}^c$ も mosaical である。系として、可算ネットワークを持つ $M_0$ 空間（非退化例：$C_k(\mathbb{P}, \{0, 1\})$ とその全部分空間）は $\sigma$-mosaical 開基を持ち、`[L-0494]` により `[L-0472]`(c)(b)(a) を満たす。
2. **`D-L2`（Lindelöf 空間での mosaical 性の特徴付け）**：Lindelöf 空間（とくに `[L-0332]`(a)(c) により可分 $M_3$ 空間およびその任意の部分空間）において、mosaical 性は「型写像の値が高々可算かつ各等位集合が $F_\sigma$」「高々可算な $F_\sigma$ 分割で各元が飽和される」「高々可算な閉被覆で各元が飽和される」と互いに同値である。
3. **`D-L3`（孤立点除去による完全還元）**：任意の `Type 0` の $M_3$ 空間 $Y$ と $M := Y \setminus \mathrm{Iso}(Y)$ について、「$Y$ が $\sigma$-mosaical 開基を持つ $\iff$ $M$ が $\sigma$-mosaical 開基を持つ」が成り立つ（孤立点側は `[L-0035]` と `[L-0495]` で $\sigma$-離散に覆え、非孤立点側の $\sigma$-mosaical 開基を $\{B \in \tau_Y : B \cap M \in \mathcal{B}_{M, n}\}$ に持ち上げると型写像が $M$ 上で $\mathcal{B}_{M, n}$ に依存し孤立点上で自明なため）。
4. **`D-L4`（主中間主張の無条件同値還元）**：`D-L3`・`[L-0108]`・`[L-0450]`(2)(3) により、主中間主張 $\Psi_{\mathrm{sep}}^{\infty,\mathrm{mos}}$ は、(B) 全可分 `Type 0` $M_3$ 空間が $\sigma$-mosaical 開基を持つ、(C) 可算ネットワークを持つ全 `Type 0` $M_3$ 空間が $\sigma$-mosaical 開基を持つ（$C_k(\mathbb{P}, \mathbb{R})$ を含む）、(D) 全 `Type 0` の $M_1$ 空間で $\mathrm{Iso}(Y)$ が可算無限かつ稠密なものが $\sigma$-mosaical 開基を持つ、の全てと無条件に同値である。非可分版についても 4 命題の無条件同値を得る。
5. **`D-L5`（境界 $\partial O$ に対する性質 `(P)` の十分条件）**：`D-L3`・`[L-0290]`・`[L-0494]`・`[L-0317]`(1) により、$M_3$ 空間 $X$ の開集合 $O$ と $p \in \partial O$ について $\partial O$ が $\sigma$-mosaical 開基を持てば、$Y = D \cup \partial O$ は無条件に $\sigma$-mosaical 開基と `[L-0472]`(a)(b)(c) を持ち、`[L-0423]`(1) を仮定すれば $(O, p)$ で性質 `(P)` が成り立つ。
6. **主中間主張の決着状況**：`D-L4` により、主中間主張は $C_k(\mathbb{P}, \mathbb{R})$ の $\sigma$-mosaical 開基の存在（`Q-0036` が伝える未解決問題 `[T01] Question 3(2)` と関連）や「可分 $M_1$ 空間の $\sigma$-mosaical 開基存在」を無条件に含む。本草稿では肯定証明も反例構成（`[L-0379]` による $C_k(\mathbb{P}, \mathbb{R})$ テスト等）も決着に至らなかった。

## 補題と証明

※本草稿の「高々可算」「可算無限」「可分」は `[L-0471]` の定義に従い、$M_1, M_2, M_3$ は `SPEC.md` §2（`Proj.IsM1`, `Proj.IsM2`, `Proj.IsM3`）、mosaical / $\sigma$-mosaical と型写像 $\tau_{\mathcal{A}}(x) := \{A \in \mathcal{A} : x \in A\}$ は `[L-0378]` の定義による。また $\mathbb{N} = \{0, 1, 2, \dots\}$、$\mathrm{Iso}(Y) := \{y \in Y : \{y\} \in \tau_Y\}$ とする。文献上の定理（`Q-0036`〜`Q-0041` の Siwiec–Nagata、Tamano 1985/1989、Leibo 2026 等）はいずれも証明の前提に使用していない。

---

### D-L1（単一閉 CP 族の mosaical 性・双対開族・可算ネットワーク $M_0$ 空間の系）

**主張**：$(Y, \tau_Y)$ を可算ネットワークを持つ `Type 0` の $M_3$ 空間（$Y = \emptyset$ を許す）とし、$\mathcal{Q} \subseteq \mathcal{P}(Y)$ を閉集合からなる単一 CP 族（$\mathcal{Q} = \emptyset$ を許す）とする。
1. $\mathcal{Q}$ は `[L-0378]` の意味で mosaical である。
2. `[L-0450]`(5) の原子半順序 $(P, \le)$（$P = Y / {\sim_{\mathcal{Q}}}$）と連続射影 $q : Y \to P$（$q(x) := [x]$）に対し、上向き集合の引き戻しからなる開集合族 $\mathcal{W}_{\mathcal{Q}} := \{q^{-1}(W) : W \subseteq P\text{ は上向き}\} \subseteq \tau_Y$ および補集合開族 $\mathcal{Q}^c := \{Y \setminus Q : Q \in \mathcal{Q}\} \subseteq \tau_Y$ はいずれも `[L-0378]` の意味で mosaical である。
3. 任意の `Type 0` の $M_0$ 空間（$T_3$ 空間であり、かつ全元が clopen である $\sigma$-CP 開基を持つ空間、$Y = \emptyset$ を許す）で可算ネットワークを持つものは、`[L-0378]` の意味で $\sigma$-mosaical 開基を持ち、したがって `[L-0472]`(c), (b), (a) を満たす。とくに $\mathbb{P} = \mathbb{N}^{\mathbb{N}}$ 上の $C_k(\mathbb{P}, \{0, 1\})$ の任意の部分空間（全体を含む）は $\sigma$-mosaical 開基を持ち、`[L-0472]`(c), (b), (a) を満たす。

**依存**：`[L-0004]`, `[L-0006]`, `[L-0013]`, `[L-0044]`, `[L-0378]`, `[L-0443]`, `[L-0450]`, `[L-0472]`, `[L-0494]`, `Classical.choice`

**証明**：
1. （(1) の証明）`[L-0450]` を $(Y, \tau_Y)$ と $\mathcal{Q}$ に適用する。各 $x \in Y$ に対し $\tau_{\mathcal{Q}}(x) = \{Q \in \mathcal{Q} : x \in Q\} = \mathcal{Q}(x)$ であり、同値関係 $x \sim_{\mathcal{Q}} y \iff \mathcal{Q}(x) = \mathcal{Q}(y)$ の同値類全体が $P$ である。
2. `[L-0450]`(2) より $P$ は高々可算である。各 $E \in P$ に対し代表元 $x_E \in E$ をとると $\tau_{\mathcal{Q}}(x) = \mathcal{Q}(x_E)$（全 $x \in E$）であるため、写像 $E \mapsto \mathcal{Q}(x_E)$ は $P$ から $\operatorname{im}(\tau_{\mathcal{Q}})$ への全射であり、$\tau_{\mathcal{Q}}$ の値は高々可算個である（$Y = \emptyset$ のときは $P = \emptyset$ かつ $\operatorname{im}(\tau_{\mathcal{Q}}) = \emptyset$ で高々可算）。
3. 任意の $t \in \operatorname{im}(\tau_{\mathcal{Q}})$ をとる。ある $x_0 \in Y$ で $t = \tau_{\mathcal{Q}}(x_0) = \mathcal{Q}(x_0)$ となるため、等位集合は $\tau_{\mathcal{Q}}^{-1}(t) = \{y \in Y : \mathcal{Q}(y) = \mathcal{Q}(x_0)\} = [x_0]_{\sim_{\mathcal{Q}}} =: E \in P$ である。`[L-0450]`(1)(3) より $H_E$ は $Y$ の閉集合、$V_{\mathcal{Q}}(x_0)$ は $Y$ の開集合で $E = H_E \cap V_{\mathcal{Q}}(x_0)$ を満たす。
4. $(Y, \tau_Y)$ は $M_3$ 空間なので、`[L-0013]`（完全正規性）より開集合 $V_{\mathcal{Q}}(x_0)$ は $F_\sigma$ 集合、すなわち閉集合の高々可算族 $\{F_j : j \in J\}$ による和 $V_{\mathcal{Q}}(x_0) = \bigcup_{j \in J} F_j$ として表せる。すると
   $$E = H_E \cap \bigcup_{j \in J} F_j = \bigcup_{j \in J} (H_E \cap F_j)$$
   であり、各 $H_E \cap F_j$ は閉集合の交わりとして閉集合であるため、$E$ は $F_\sigma$ 集合である（$J = \emptyset$ なら空和 $\emptyset$ で $F_\sigma$）。
5. ステップ 2・4 より $\tau_{\mathcal{Q}}$ の値は高々可算個で各等位集合が $F_\sigma$ 集合であるから、`[L-0378]`(2) により $\mathcal{Q}$ は mosaical である（なお $\mathcal{Q} = \emptyset$ でも $\tau_{\emptyset} \equiv \emptyset$ としてそのまま成立する）。以上で (1) が示された。
6. （(2) の証明）`[L-0450]`(5) の Alexandrov 位相において上向き集合 $W \subseteq P$ はすべて開集合であり $q : Y \to P$ は連続ゆえ、$\mathcal{W}_{\mathcal{Q}} \subseteq \tau_Y$ である。任意の $x, y \in E \in P$ に対し $q(x) = [x] = [y] = q(y)$ であるため、任意の上向き集合 $W \subseteq P$ について $x \in q^{-1}(W) \iff q(x) \in W \iff q(y) \in W \iff y \in q^{-1}(W)$ が成り立つ。したがって $\tau_{\mathcal{W}_{\mathcal{Q}}}$ は各原子 $E \in P$ の上で定数である。
7. ゆえに $\operatorname{im}(\tau_{\mathcal{W}_{\mathcal{Q}}})$ は高々可算集合 $P$ の像として高々可算であり（$Y = \emptyset$ なら空）、各 $t \in \operatorname{im}(\tau_{\mathcal{W}_{\mathcal{Q}}})$ の等位集合 $\tau_{\mathcal{W}_{\mathcal{Q}}}^{-1}(t)$ は $P_t := \{E \in P : \exists x \in E,\ \tau_{\mathcal{W}_{\mathcal{Q}}}(x) = t\} \subseteq P$ 上の和 $\bigcup_{E \in P_t} E$ である。ステップ 4 より各 $E \in P$ は $F_\sigma$ 集合であり、$P_t$ は高々可算であるから、高々可算個の $F_\sigma$ 集合の和として $\tau_{\mathcal{W}_{\mathcal{Q}}}^{-1}(t)$ も $F_\sigma$ 集合である（$F_\sigma$ 集合の高々可算和が $F_\sigma$ であることは、`Classical.choice` で各 $E$ を閉集合の可算和として表し、高々可算集合の高々可算和が高々可算であることから従う）。よって `[L-0378]`(2) より $\mathcal{W}_{\mathcal{Q}}$ は mosaical である。
8. 次に各 $Q \in \mathcal{Q}$ に対し $W_Q := \{[x] \in P : x \notin Q\}$ とおく。もし $[x] = [y]$ ならば $\mathcal{Q}(x) = \mathcal{Q}(y)$ より $x \notin Q \iff y \notin Q$ ゆえ $W_Q$ は代表元に依らず well-defined である。また $[x] \in W_Q$ かつ $[x] \le [y]$ ならば、`[L-0450]`(5) より $\mathcal{Q}(y) \subseteq \mathcal{Q}(x)$ であり $Q \notin \mathcal{Q}(x)$ から $Q \notin \mathcal{Q}(y)$ すなわち $y \notin Q$ ゆえ $[y] \in W_Q$ となるため、$W_Q$ は上向き集合である。さらに $q^{-1}(W_Q) = \{x \in Y : x \notin Q\} = Y \setminus Q$ であるから $\mathcal{Q}^c \subseteq \mathcal{W}_{\mathcal{Q}}$（したがって $\mathcal{Q}^c \subseteq \tau_Y$）であり、`[L-0378]`(3) より $\mathcal{Q}^c$ も mosaical である。以上で (2) が示された。
9. （(3) の証明）$(Y, \tau_Y)$ を可算ネットワークを持つ `Type 0` の $M_0$ 空間とし、$\mathcal{B} = \bigcup_{n \in \mathbb{N}} \mathcal{B}_n$ をその clopen $\sigma$-CP 開基（各 $\mathcal{B}_n$ は clopen 集合からなる CP 族）とする。`[L-0006]` より $(Y, \tau_Y)$ は $M_3$ 空間である。各 $n \in \mathbb{N}$ について $\mathcal{B}_n$ の全元は閉集合でもあるから、$\mathcal{B}_n$ は閉集合の単一 CP 族であり、(1) より mosaical である。よって $\mathcal{B} = \bigcup_{n \in \mathbb{N}} \mathcal{B}_n$ は $\sigma$-mosaical 開基である。`[L-0494]` を適用すると、$(Y, \tau_Y)$ は `[L-0472]`(c), (b), (a) を満たす。
10. 最後に $C_k(\mathbb{P}, \{0, 1\})$ の任意の部分空間 $A$ を考える。`[L-0044]` より $C_k(\mathbb{P}, \{0, 1\})$ は `Type 0` の $M_0$ 空間（clopen $\sigma$-CP 開基 $\mathcal{B} = \bigcup_{n \in \mathbb{N}} \mathcal{B}_n$ を持つ $T_3$ 空間）かつ $C_k(\mathbb{P}, \mathbb{R})$ の閉部分空間である。よって $A$ も `Type 0` かつ $C_k(\mathbb{P}, \mathbb{R})$ の部分空間であり、`[L-0443]`(1) より可算ネットワークを持つ。また $A$ は $M_0$ 空間である（$T_1$ 性：$A \setminus \{a\} = (C_k(\mathbb{P}, \{0, 1\}) \setminus \{a\}) \cap A$ が相対開；正則性：$a \in U \cap A$（$U$ 開）に正則性で $a \in V \subseteq \operatorname{cl}(V) \subseteq U$ なる開 $V$ をとれば `[L-0004]`(1) より $\operatorname{cl}_A(V \cap A) = \operatorname{cl}(V \cap A) \cap A \subseteq \operatorname{cl}(V) \cap A \subseteq U \cap A$；clopen $\sigma$-CP 開基：$\mathcal{B}_n|_A := \{B \cap A : B \in \mathcal{B}_n\}$ は各元が $A$ で clopen、和は $A$ の開基をなし、任意部分族 $\mathcal{S}' \subseteq \mathcal{B}_n|_A$ に対し $\mathcal{S} := \{B \in \mathcal{B}_n : B \cap A \in \mathcal{S}'\}$ とおくと `[L-0004]`(1) と $\mathcal{B}_n$ の CP 性より $\operatorname{cl}_A(\bigcup \mathcal{S}') = \operatorname{cl}((\bigcup \mathcal{S}) \cap A) \cap A \subseteq \operatorname{cl}(\bigcup \mathcal{S}) \cap A = (\bigcup \mathcal{S}) \cap A = \bigcup \mathcal{S}' = \bigcup_{C \in \mathcal{S}'} \operatorname{cl}_A(C)$ となり逆包含は自明、$\mathcal{S}' = \emptyset$ でも成立）。よって前半を $A$ に適用して結論を得る。 $\square$

---

### D-L2（Lindelöf 空間・可分 $M_3$ 空間における mosaical 性の完全特徴付け）

**主張**：$(X, \tau)$ を Lindelöf な `Type 0` の位相空間（任意の開被覆が高々可算な部分被覆を持つ空間；分離公理不要、$X = \emptyset$ を許す。とくに `[L-0332]`(a)(c) により任意の可分 $M_3$ 空間およびその任意の部分空間）とし、$\mathcal{A} \subseteq \mathcal{P}(X)$（空族を許す）とする。次の 4 条件は互いに同値である：
- (i) $\mathcal{A}$ は `[L-0378]` の意味で mosaical である。
- (ii) 型写像 $\tau_{\mathcal{A}}(x) := \{A \in \mathcal{A} : x \in A\}$ の値域 $\operatorname{im}(\tau_{\mathcal{A}})$ は高々可算であり、全ての $t \in \operatorname{im}(\tau_{\mathcal{A}})$ について等位集合 $\tau_{\mathcal{A}}^{-1}(t)$ は $X$ の $F_\sigma$ 集合である。
- (iii) 互いに素な $X$ の $F_\sigma$ 集合からなる高々可算族 $\mathcal{E}$ で $\bigcup \mathcal{E} = X$ を満たし、全ての $E \in \mathcal{E}$ と全ての $A \in \mathcal{A}$ に対し $E \subseteq A \lor E \cap A = \emptyset$ が成り立つものが存在する。
- (iv) $X$ の閉集合からなる高々可算族 $\mathcal{C}$ で $\bigcup \mathcal{C} = X$ を満たし、全ての $C \in \mathcal{C}$ と全ての $A \in \mathcal{A}$ に対し $C \subseteq A \lor C \cap A = \emptyset$ が成り立つものが存在する。

**依存**：`[L-0332]`, `[L-0378]`, `Classical.choice`

**証明**：
1. （$X = \emptyset$ の場合）$\mathcal{F}_k := \emptyset$、$\operatorname{im}(\tau_{\mathcal{A}}) = \emptyset$、$\mathcal{E} := \emptyset$、$\mathcal{C} := \emptyset$ により (i)〜(iv) はすべて空に成立する。以下 $X \neq \emptyset$ とする。
2. （(i) $\implies$ (iv)）`[L-0378]` の定義より、$\tau$-離散な閉集合族の列 $(\mathcal{F}_k)_{k \in \mathbb{N}}$ で $\bigcup_{k \in \mathbb{N}} \bigcup \mathcal{F}_k = X$ かつ各 $F \in \mathcal{F}_k$ 上で $\tau_{\mathcal{A}}$ が定数となるものが存在する。
3. 各 $k \in \mathbb{N}$ を固定する。$\mathcal{F}_k$ の離散性と `Classical.choice` により、各 $z \in X$ に対し $\mathcal{F}_k$ の高々 1 個の元としか交わらない開近傍 $O_z \in \tau$（$z \in O_z$）を 1 つ選ぶ。$\{O_z : z \in X\}$ は $X$ の開被覆であるから、Lindelöf 性より高々可算な部分被覆 $\{O_{z_j} : j \in J\}$（単射 $\iota : J \to \mathbb{N}$ が存在）がとれる。
4. $\mathcal{F}_k^+ := \mathcal{F}_k \setminus \{\emptyset\}$ とおく。各 $F \in \mathcal{F}_k^+$ は空でないためある $x \in F$ を含み、$\{O_{z_j} : j \in J\}$ が $X$ を覆うことから集合 $S_F := \{\iota(j) : j \in J,\ F \cap O_{z_j} \neq \emptyset\} \subseteq \mathbb{N}$ は非空である。$\mathbb{N}$ の整列性により $m(F) := \min S_F \in \mathbb{N}$ とおく。もし $F, F' \in \mathcal{F}_k^+$ が $m(F) = m(F')$ を満たせば、$\iota$ の単射性より $\iota(j) = m(F)$ なる唯一の $j \in J$ に対して $F \cap O_{z_j} \neq \emptyset$ かつ $F' \cap O_{z_j} \neq \emptyset$ となるので、$O_{z_j}$ の選び方より $F = F'$ である。よって $m : \mathcal{F}_k^+ \to \mathbb{N}$ は単射であり、$\mathcal{F}_k^+$ は高々可算である。
5. $\mathcal{C} := \bigcup_{k \in \mathbb{N}} \mathcal{F}_k^+$ とおく。高々可算集合の可算和（`Classical.choice`）として $\mathcal{C}$ は高々可算であり、全元は閉集合、空集合を除いても和は変わらないため $\bigcup \mathcal{C} = \bigcup_{k \in \mathbb{N}} \bigcup \mathcal{F}_k = X$ である。任意の $C \in \mathcal{C}$ と $A \in \mathcal{A}$ について、もし $C \cap A \neq \emptyset$ ならば $x \in C \cap A$ をとると、任意の $y \in C$ に対し $\tau_{\mathcal{A}}$ の $C$ 上での定数性より $A \in \tau_{\mathcal{A}}(x) = \tau_{\mathcal{A}}(y)$ すなわち $y \in A$、よって $C \subseteq A$ を得る。したがって (iv) が成り立つ。
6. （(iv) $\implies$ (ii)）$\mathcal{C}^+ := \mathcal{C} \setminus \{\emptyset\}$ は高々可算である。`Classical.choice` により各 $C \in \mathcal{C}^+$ から点 $x_C \in C$ を 1 つ選ぶ。任意の $x \in X$ に対し $\bigcup \mathcal{C}^+ = \bigcup \mathcal{C} = X$ よりある $C \in \mathcal{C}^+$ で $x \in C$ となる。このとき任意の $A \in \mathcal{A}$ について、(iv) の条件 $C \subseteq A \lor C \cap A = \emptyset$ より $x \in A \iff C \subseteq A \iff x_C \in A$、すなわち $\tau_{\mathcal{A}}(x) = \tau_{\mathcal{A}}(x_C)$ である。
7. したがって $\operatorname{im}(\tau_{\mathcal{A}}) = \{\tau_{\mathcal{A}}(x_C) : C \in \mathcal{C}^+\}$ は高々可算集合 $\mathcal{C}^+$ の像として高々可算である。また各 $t \in \operatorname{im}(\tau_{\mathcal{A}})$ について、$\tau_{\mathcal{A}}^{-1}(t) = \bigcup \{C \in \mathcal{C}^+ : \tau_{\mathcal{A}}(x_C) = t\}$ が成り立つ（$x \in \tau_{\mathcal{A}}^{-1}(t)$ なら $x \in C \in \mathcal{C}^+$ をとって $\tau_{\mathcal{A}}(x_C) = \tau_{\mathcal{A}}(x) = t$；逆は $x \in C$ と $\tau_{\mathcal{A}}(x_C) = t$ から $\tau_{\mathcal{A}}(x) = t$）。$\{C \in \mathcal{C}^+ : \tau_{\mathcal{A}}(x_C) = t\} \subseteq \mathcal{C}^+$ は高々可算で各元が閉集合ゆえ、$\tau_{\mathcal{A}}^{-1}(t)$ は $F_\sigma$ 集合である。以上で (ii) が示された。
8. （(ii) $\implies$ (i)）`[L-0378]`(2) をそのまま適用する。
9. （(ii) $\implies$ (iii)）$\mathcal{E} := \{\tau_{\mathcal{A}}^{-1}(t) : t \in \operatorname{im}(\tau_{\mathcal{A}})\}$ とおく。高々可算集合 $\operatorname{im}(\tau_{\mathcal{A}})$ の像として高々可算、各元は (ii) より $F_\sigma$ 集合、もし $x \in \tau_{\mathcal{A}}^{-1}(t_1) \cap \tau_{\mathcal{A}}^{-1}(t_2)$ なら $t_1 = \tau_{\mathcal{A}}(x) = t_2$ ゆえ互いに素、かつ任意の $x \in X$ が $\tau_{\mathcal{A}}^{-1}(\tau_{\mathcal{A}}(x))$ に属するため $\bigcup \mathcal{E} = X$ である。任意の $E = \tau_{\mathcal{A}}^{-1}(t) \in \mathcal{E}$ と $A \in \mathcal{A}$ について、もし $E \cap A \neq \emptyset$ なら $x \in E \cap A$ をとると $A \in \tau_{\mathcal{A}}(x) = t$ ゆえ、任意の $y \in E$ で $A \in t = \tau_{\mathcal{A}}(y)$ すなわち $y \in A$、よって $E \subseteq A$ を得る。以上で (iii) が示された。
10. （(iii) $\implies$ (iv)）各 $E \in \mathcal{E}$ は $F_\sigma$ 集合（閉集合の可算和）であるから、空和・有限和は閉集合 $\emptyset$ で埋め可算無限和は $\mathbb{N}$ からの全射で添字付けることで、`Classical.choice` により閉集合列 $(F_{E, m})_{m \in \mathbb{N}}$ を $E = \bigcup_{m \in \mathbb{N}} F_{E, m}$ となるよう固定する。$\mathcal{C} := \{F_{E, m} : E \in \mathcal{E},\ m \in \mathbb{N}\}$ とおく。高々可算集合 $\mathcal{E} \times \mathbb{N}$ の像として高々可算、全元が閉集合、$\bigcup \mathcal{C} = \bigcup_{E \in \mathcal{E}} E = X$ である。任意の $F_{E, m} \in \mathcal{C}$ と $A \in \mathcal{A}$ について $F_{E, m} \subseteq E$ ゆえ、(iii) より $E \subseteq A$ なら $F_{E, m} \subseteq A$、$E \cap A = \emptyset$ なら $F_{E, m} \cap A = \emptyset$ となる。以上で (iv) が示され、全 4 条件の同値が確立された。 $\square$

---

### D-L3（孤立点除去による $\sigma$-mosaical 開基の完全還元）

**主張**：$(Y, \tau_Y)$ を `Type 0` の $M_3$ 空間（$Y = \emptyset$ を許す）とし、$I := \mathrm{Iso}(Y) = \{y \in Y : \{y\} \in \tau_Y\}$、$M := Y \setminus I$（部分空間位相 $\tau_M := \{U \cap M : U \in \tau_Y\}$）とおく。このとき次の 2 条件は同値である：
- (a) $(Y, \tau_Y)$ は `[L-0378]` の意味で $\sigma$-mosaical な開基を持つ（すなわち列 $(\mathcal{B}_n)_{n \in \mathbb{N}}$ で各 $\mathcal{B}_n \subseteq \tau_Y$ が $Y$ で mosaical かつ $\bigcup_{n \in \mathbb{N}} \mathcal{B}_n$ が $\tau_Y$ の開基となるものが存在する）。
- (b) $(M, \tau_M)$ は `[L-0378]` の意味で $\sigma$-mosaical な開基を持つ。

（注：(a) $\implies$ (b) は $M_3$ 性や $M = Y \setminus I$ を用いず、任意の位相空間 $(Y, \tau_Y)$ と任意の部分空間 $M \subseteq Y$ について成り立つ。）

**依存**：`[L-0035]`, `[L-0378]`, `[L-0495]`, `Classical.choice`

**証明**：
1. （(a) $\implies$ (b)）$(Y, \tau_Y)$ の $\sigma$-mosaical 開基 $\mathcal{B} = \bigcup_{n \in \mathbb{N}} \mathcal{B}_n$（各 $\mathcal{B}_n \subseteq \tau_Y$ は $Y$ で mosaical）をとる。各 $n \in \mathbb{N}$ に対し $\mathcal{B}_{M, n} := \{B \cap M : B \in \mathcal{B}_n\} \subseteq \tau_M$ とおく。
2. $\bigcup_{n \in \mathbb{N}} \mathcal{B}_{M, n}$ が $\tau_M$ の開基であることを確認する（$M = \emptyset$ なら空に成立）。任意の $x \in V \in \tau_M$ をとり $V = U \cap M$（$U \in \tau_Y$）と書くと、$x \in U$ よりある $n \in \mathbb{N}$ と $B \in \mathcal{B}_n$ で $x \in B \subseteq U$ となる。よって $B \cap M \in \mathcal{B}_{M, n}$ かつ $x \in B \cap M \subseteq U \cap M = V$。
3. 各 $n \in \mathbb{N}$ で $\mathcal{B}_{M, n}$ が $(M, \tau_M)$ において mosaical であることを確認する。$\mathcal{B}_n$ の $Y$ における $\tau_Y$-離散 $\tau_Y$-閉被覆 $(\mathcal{F}_k)_{k \in \mathbb{N}}$（各 $F \in \mathcal{F}_k$ 上で $\tau_{\mathcal{B}_n}$ が定数）をとり、$\mathcal{K}_k := \{F \cap M : F \in \mathcal{F}_k\}$ とおく。
   - 各 $F \cap M$ は $\tau_M$-閉集合である。
   - $\bigcup_{k \in \mathbb{N}} \bigcup \mathcal{K}_k = (\bigcup_{k \in \mathbb{N}} \bigcup \mathcal{F}_k) \cap M = Y \cap M = M$ である。
   - $\mathcal{K}_k$ の $\tau_M$-離散性：任意の $z \in M$ に対し $\mathcal{F}_k$ の高々 1 個の元としか交わらない $O_z \in \tau_Y$（$z \in O_z$）をとると、$O_z \cap M \in \tau_M$ は $z$ を含む。もし $K_1, K_2 \in \mathcal{K}_k$ がともに $O_z \cap M$ と交わるなら、$K_i = F_i \cap M$（$F_i \in \mathcal{F}_k$）について $F_1, F_2$ はともに $O_z$ と交わるため $F_1 = F_2$、したがって $K_1 = K_2$ である。
   - 型写像の定数性：任意の $K = F \cap M \in \mathcal{K}_k$（$F \in \mathcal{F}_k$）、任意の $x, y \in K$、および任意の $A = B \cap M \in \mathcal{B}_{M, n}$（$B \in \mathcal{B}_n$）に対し、$x, y \in F$ と $\tau_{\mathcal{B}_n}$ の $F$ 上での定数性より $x \in B \iff y \in B$ であり、$x, y \in M$ より $x \in B \cap M \iff x \in B \iff y \in B \iff y \in B \cap M$、すなわち $x \in A \iff y \in A$ である。よって $\tau_{\mathcal{B}_{M, n}}(x) = \tau_{\mathcal{B}_{M, n}}(y)$。
   以上で (a) $\implies$ (b) が示された（ここで $M_3$ 性および $M = Y \setminus I$ は使っていない）。
4. （(b) $\implies$ (a)）$(M, \tau_M)$ の $\sigma$-mosaical 開基 $\mathcal{B}_M = \bigcup_{n \in \mathbb{N}} \mathcal{B}_{M, n}$（各 $\mathcal{B}_{M, n} \subseteq \tau_M$ は $M$ で mosaical）をとる。$Y = \emptyset$ なら全 $n$ で $\mathcal{B}_n := \emptyset$ とすれば成立するので、以下 $Y \neq \emptyset$ とする。$I = \bigcup_{d \in I} \{d\} \in \tau_Y$ であるから（$I = \emptyset$ でも空和で開）、$M = Y \setminus I$ は $\tau_Y$-閉集合である。
5. `[L-0035]` を $M_3$ 空間 $(Y, \tau_Y)$ に適用し、$\sigma$-離散閉ネットワーク $\mathcal{N} = \bigcup_{r \in \mathbb{N}} \mathcal{N}_r$（各 $\mathcal{N}_r$ は $\tau_Y$-離散な $\tau_Y$-閉集合族）を得る。各 $r \in \mathbb{N}$ に対し
   $$\mathcal{D}_r := \{\{d\} : d \in I,\ \{d\} \in \mathcal{N}_r\} \subseteq \mathcal{N}_r$$
   とおく。$\mathcal{D}_r$ は $\mathcal{N}_r$ の部分族ゆえ $\tau_Y$-離散な $\tau_Y$-閉集合族であり、さらに全元が $d \in I$ に対する $\{d\} \in \tau_Y$ であるため $\mathcal{D}_r \subseteq \tau_Y$ である。また $\bigcup_{r \in \mathbb{N}} \bigcup \mathcal{D}_r = I$ が成り立つ（包含 $\subseteq$ は自明；逆に任意の $d \in I$ に対し $\{d\} \in \tau_Y$ かつ $d \in \{d\}$ ゆえネットワーク性からある $r \in \mathbb{N}$ と $N \in \mathcal{N}_r$ で $d \in N \subseteq \{d\}$、したがって $N = \{d\} \in \mathcal{D}_r$ となる）。
6. 各 $r \in \mathbb{N}$ で $\mathcal{D}_r$ は $M_3$ 空間 $(Y, \tau_Y)$ における $\tau_Y$-離散開集合族であるから、`[L-0495]` により $\mathcal{D}_r$ は $Y$ で mosaical である。
7. 各 $n \in \mathbb{N}$ に対し
   $$\widehat{\mathcal{B}}_n := \{B \in \tau_Y : B \cap M \in \mathcal{B}_{M, n}\} \subseteq \tau_Y$$
   と定義し、$\widehat{\mathcal{B}}_n$ が $Y$ で mosaical であることを示す。$\mathcal{B}_{M, n}$ は $(M, \tau_M)$ で mosaical であるから、`Classical.choice` により $\tau_M$-離散な $\tau_M$-閉集合族の列 $(\mathcal{K}_m)_{m \in \mathbb{N}}$ で $\bigcup_{m \in \mathbb{N}} \bigcup \mathcal{K}_m = M$ かつ各 $K \in \mathcal{K}_m$ 上で $\tau_{\mathcal{B}_{M, n}}$ が定数となるものを固定する。
   - 各 $K \in \mathcal{K}_m$ は $\tau_Y$-閉集合である（$K$ は $\tau_M$-閉ゆえ $K = F \cap M$ なる $\tau_Y$-閉集合 $F$ が存在し、$M$ も $\tau_Y$-閉ゆえ $K$ は $\tau_Y$-閉）。
   - 各 $\mathcal{K}_m$ は $\tau_Y$-離散である：任意の $z \in Y$ に対し、$z \notin M$ ならば開近傍 $Y \setminus M \in \tau_Y$ はどの $K \in \mathcal{K}_m$（$\subseteq M$）とも交わらない。$z \in M$ ならば $\tau_M$-離散性より $\mathcal{K}_m$ の高々 1 個の元としか交わらない $V \in \tau_M$（$z \in V$）があり、$V = O \cap M$（$O \in \tau_Y$）と書くと $z \in O$ かつ全 $K \in \mathcal{K}_m$ で $O \cap K = (O \cap M) \cap K = V \cap K$ ゆえ、$O$ は $\mathcal{K}_m$ の高々 1 個の元としか交わらない。
   - 各 $K \in \mathcal{K}_m$ 上で $\tau_{\widehat{\mathcal{B}}_n}$ は定数である：任意の $x, y \in K$（$\subseteq M$）および任意の $B \in \widehat{\mathcal{B}}_n$ に対し $B \cap M \in \mathcal{B}_{M, n}$ であり、$\tau_{\mathcal{B}_{M, n}}(x) = \tau_{\mathcal{B}_{M, n}}(y)$ から $x \in B \iff x \in B \cap M \iff y \in B \cap M \iff y \in B$ が成り立つ。
   - ステップ 5 の各 $\mathcal{D}_r$ の元 $\{d\}$ は単元集合であるから、$\tau_{\widehat{\mathcal{B}}_n}$ は各 $\{d\} \in \mathcal{D}_r$ 上で自明に定数である。
   - 列 $(\mathcal{G}_t)_{t \in \mathbb{N}}$ を $\mathcal{G}_{2m} := \mathcal{K}_m$、$\mathcal{G}_{2r+1} := \mathcal{D}_r$ と定める。各 $\mathcal{G}_t$ は $\tau_Y$-離散な $\tau_Y$-閉集合族であり、$\bigcup_{t \in \mathbb{N}} \bigcup \mathcal{G}_t = \bigl(\bigcup_{m \in \mathbb{N}} \bigcup \mathcal{K}_m\bigr) \cup \bigl(\bigcup_{r \in \mathbb{N}} \bigcup \mathcal{D}_r\bigr) = M \cup I = Y$（$M = \emptyset$ のときも $\bigcup_m \bigcup \mathcal{K}_m = \emptyset$、$\bigcup_r \bigcup \mathcal{D}_r = I = Y$ で成立）、かつ各元上で $\tau_{\widehat{\mathcal{B}}_n}$ が定数である。よって $\widehat{\mathcal{B}}_n$ は $Y$ で mosaical である。
8. 列 $(\mathcal{B}_t)_{t \in \mathbb{N}}$ を $\mathcal{B}_{2r} := \mathcal{D}_r$、$\mathcal{B}_{2n+1} := \widehat{\mathcal{B}}_n$ と定める。ステップ 6・7 より各 $\mathcal{B}_t \subseteq \tau_Y$ は $Y$ で mosaical である。最後に $\bigcup_{t \in \mathbb{N}} \mathcal{B}_t$ が $\tau_Y$ の開基であることを示す。任意の $p \in O \in \tau_Y$ をとる。
   - $p \in I$ のとき：ステップ 5 よりある $r \in \mathbb{N}$ で $\{p\} \in \mathcal{D}_r = \mathcal{B}_{2r}$ となり、$p \in \{p\} \subseteq O$。
   - $p \in M$ のとき：$p \in O \cap M \in \tau_M$ であるから、$\bigcup_{n \in \mathbb{N}} \mathcal{B}_{M, n}$ が $\tau_M$ の開基であることよりある $n \in \mathbb{N}$ と $U \in \mathcal{B}_{M, n}$ で $p \in U \subseteq O \cap M$ となる。$U \in \tau_M$ より $U = W \cap M$ なる $W \in \tau_Y$ をとり、$B := W \cap O \in \tau_Y$ とおく。$p \in U \subseteq W$ かつ $p \in O$ ゆえ $p \in B \subseteq O$ であり、さらに $B \cap M = (W \cap M) \cap (O \cap M) = U \cap (O \cap M) = U \in \mathcal{B}_{M, n}$ であるから $B \in \widehat{\mathcal{B}}_n = \mathcal{B}_{2n+1}$ である。
   よって $(Y, \tau_Y)$ は $\sigma$-mosaical な開基を持つ。以上で (b) $\implies$ (a) が示された。 $\square$

---

### D-L4（主中間主張の無条件同値還元）

**主張**：位相空間はすべて `Type 0`（空空間を許す）とし、`[L-0378]` の意味での $\sigma$-mosaical 開基について次の 4 命題を考える：
- **(A) ($\Psi_{\mathrm{sep}}^{\infty,\mathrm{mos}}$)**（本枠の主中間主張）：$\mathrm{Iso}(Y)$ が可算無限かつ $\operatorname{cl}_Y(\mathrm{Iso}(Y)) = Y$ である全ての $M_3$ 空間 $(Y, \tau_Y)$ は $\sigma$-mosaical 開基を持つ。
- **(B) ($\Phi_{\mathrm{sep}}^{\mathrm{mos}}$)**：全ての可分な $M_3$ 空間 $(X, \tau_X)$ は $\sigma$-mosaical 開基を持つ。
- **(C) ($\Phi_{\mathrm{net}}^{\mathrm{mos}}$)**：可算ネットワークを持つ全ての $M_3$ 空間 $(X, \tau_X)$ は $\sigma$-mosaical 開基を持つ。
- **(D) ($\Psi_{\mathrm{sep}, M_1}^{\infty,\mathrm{mos}}$)**：$\mathrm{Iso}(Y)$ が可算無限かつ $\operatorname{cl}_Y(\mathrm{Iso}(Y)) = Y$ である全ての $M_1$ 空間 $(Y, \tau_Y)$ は $\sigma$-mosaical 開基を持つ。

このとき次が成り立つ（直接引用した主張には `[L-0397]`・`[L-0423]`・`[L-0471]` は含まれない）：
1. **(A) $\iff$ (B) $\iff$ (C) $\iff$ (D)**。
2. (A)（したがって (B), (C), (D) のいずれか）が成り立つならば、全ての可分 $M_3$ 空間および可算ネットワークを持つ全ての $M_3$ 空間（とくに `[L-0324]`・`[L-0443]`(1) により $C_k(\mathbb{P}, \mathbb{R})$ およびその全部分空間）は `[L-0472]`(c), (b), (a) を満たす。
3. 可分性を外した次の 4 命題（すべて `Type 0` の空間に関する主張）も互いに同値である：
   - ($\Phi^{\mathrm{mos}}$) 全ての $M_3$ 空間は $\sigma$-mosaical 開基を持つ；
   - ($\Psi^{\mathrm{mos}}$) $\operatorname{cl}_Y(\mathrm{Iso}(Y)) = Y$ を満たす全ての $M_3$ 空間は $\sigma$-mosaical 開基を持つ；
   - ($\Phi_{M_1}^{\mathrm{mos}}$) 全ての $M_1$ 空間は $\sigma$-mosaical 開基を持つ；
   - ($\Psi_{M_1}^{\mathrm{mos}}$) $\operatorname{cl}_Y(\mathrm{Iso}(Y)) = Y$ を満たす全ての $M_1$ 空間は $\sigma$-mosaical 開基を持つ。

**依存**：`[L-0002]`, `[L-0005]`, `[L-0006]`, `[L-0107]`, `[L-0108]`, `[L-0146]`, `[L-0324]`, `[L-0332]`, `[L-0378]`, `[L-0443]`, `[L-0450]`, `[L-0472]`, `[L-0494]`, `D-L3`, `Classical.choice`

**証明**：
1. （(B) $\implies$ (A)）(B) を仮定し、$Y$ を `Type 0` の $M_3$ 空間で $\mathrm{Iso}(Y)$ が可算無限かつ $\operatorname{cl}_Y(\mathrm{Iso}(Y)) = Y$ とする。全単射 $\mathbb{N} \to \mathrm{Iso}(Y)$ の逆写像は単射ゆえ $\mathrm{Iso}(Y)$ は高々可算かつ稠密、すなわち $Y$ は可分である。(B) より $Y$ は $\sigma$-mosaical 開基を持つ。
2. （(A) $\implies$ (D)）`[L-0006]` より任意の $M_1$ 空間は $M_3$ 空間であるから直ちに従う。
3. （(B) $\iff$ (C)）(C) $\implies$ (B) は `[L-0332]`(b)（可分 $M_3$ 空間は可算ネットワークを持つ）より従う。(B) $\implies$ (C) は `[L-0332]`(d) を $A = X$ に適用する（可算ネットワークを持つ空間は可分）ことで従う。
4. （(D) $\implies$ (B)）(D) を仮定し、$(X, \tau_X)$ を可分な `Type 0` の $M_3$ 空間とする。$X = \emptyset$ のときは全 $n \in \mathbb{N}$ で $\mathcal{B}_n := \emptyset$ とおけばよい。以下 $X \neq \emptyset$ とする。
5. `[L-0146]` より $(X, \tau_X)$ は $M_2$ 空間であり、`[L-0107]`(1) により閉集合からなる $\sigma$-CP 準基 $\mathcal{Q} = \bigcup_{n \in \mathbb{N}} \mathcal{Q}_n$ を持つ。また `[L-0332]`(b) より $X$ は可算ネットワークを持つので、各 $n \in \mathbb{N}$ の $\mathcal{Q}_n$ に `[L-0450]`(2) を適用し、原子全体 $P_n := X / {\sim_{\mathcal{Q}_n}}$ は高々可算である。
6. `[L-0332]`(c) より各原子 $E \in P_n$（部分空間位相 $\tau_E$）は可分であるから、`Classical.choice` により各 $n \in \mathbb{N}$ と各 $E \in P_n$ に対し高々可算な稠密部分集合 $D_{n, E} \subseteq E$ を 1 つ選ぶ。さらに $X$ の可分性と $X \neq \emptyset$ より、非空かつ高々可算な稠密部分集合 $E_0 \subseteq X$ を 1 つ固定し、
   $$D' := E_0 \cup \bigcup_{n \in \mathbb{N}} \bigcup_{E \in P_n} D_{n, E} \subseteq X$$
   とおく。高々可算集合の高々可算和（`Classical.choice`）より $D'$ は非空かつ高々可算であり、$E_0 \subseteq D'$ より $X$ で稠密である。さらに任意の $n \in \mathbb{N}$ と $Q \in \mathcal{Q}_n$ に対し $Q \subseteq \operatorname{cl}_X(Q \cap D')$ が成り立つ：実際、任意の $x \in Q$ と $U \in \tau_X$（$x \in U$）に対し、`[L-0450]`(3) の $Q = \bigcup \{E \in P_n : E \subseteq Q\}$ より $x$ を含む原子 $E := [x]_{\sim_{\mathcal{Q}_n}} \in P_n$ は $E \subseteq Q$ を満たし、$x \in E \cap U \in \tau_E$ と $D_{n, E}$ の $E$ での稠密性からある $d \in D_{n, E} \cap U \subseteq Q \cap D' \cap U$ が存在する。
7. `[L-0108]` を $M_2$ 空間 $(X, \tau_X)$ に適用し、`Type 0` の空間 $(Z, \tau_Z)$（台集合 $Z = (X \times \{\infty\}) \cup (X \times \mathbb{N})$、基本近傍族 $\mathcal{N}(p)$ と集合 $W(U, m)$ は `[L-0108]` の主張の通り）を得る。その部分空間
   $$Y := (X \times \{\infty\}) \cup (D' \times \mathbb{N}) \subseteq Z$$
   （部分空間位相 $\tau_Y$）を考える。$X$ と $D'$ が `Type 0` ゆえ $Y$ も `Type 0` である。
8. （$Z$ および $Y$ の基本開近傍の確認）`[L-0108]` の定義 $\tau_Z = \{O \subseteq Z : \forall p \in O,\ \exists B \in \mathcal{N}(p),\ B \subseteq O\}$ より、各 $(y, k) \in X \times \mathbb{N}$ について $\{(y, k)\} \in \tau_Z$ であり、各 $U \in \tau_X$ と $m \in \mathbb{N}$ について $W(U, m) \in \tau_Z$ である（任意の $q \in W(U, m)$ に対し $q = (y, k)$ なら $\{(y, k)\} \subseteq W(U, m)$、$q = (x', \infty)$ なら $x' \in U$ で $W(U, m) \in \mathcal{N}(q)$）。したがって $Y$ の各 $(d, k) \in D' \times \mathbb{N}$ は $\{(d, k)\} \in \tau_Y$ を満たし、各 $(x, \infty) \in X \times \{\infty\}$ については $\{W(U, m) \cap Y : x \in U \in \tau_X,\ m \in \mathbb{N}\}$ が $\tau_Y$ の開近傍基をなす。
9. （$Y$ が $M_3$ かつ $T_3$ であること）`[L-0108]`(2) と `[L-0006]` より $Z$ は $M_3$ 空間、`[L-0005]` より $Y$ は $M_3$ 空間、したがって `[L-0002]` より $Y$ は $T_3$ 空間である。
10. （$Y$ が $M_1$ であること）各 $k \in \mathbb{N}$ に対し $\mathcal{B}_{\mathrm{iso}, k} := \{\{(d, k)\} : d \in D'\}$、各 $(n, m) \in \mathbb{N}^2$ と $Q \in \mathcal{Q}_n$ に対し
    $$O_{n, m}(Q) := (\operatorname{int}_X(Q) \times \{\infty\}) \cup \bigl((Q \cap D') \times \{k \in \mathbb{N} : k \ge m\}\bigr),\quad \mathcal{B}_{n, m} := \{O_{n, m}(Q) : Q \in \mathcal{Q}_n\}$$
    とおく。
    - **開集合性**：各 $\{(d, k)\} \in \tau_Y$。各 $O_{n, m}(Q)$ は、点 $(d, k) \in O_{n, m}(Q)$ に対し $\{(d, k)\} \subseteq O_{n, m}(Q)$、点 $(x, \infty) \in O_{n, m}(Q)$ に対し $x \in \operatorname{int}_X(Q)$ で $W(\operatorname{int}_X(Q), m) \cap Y \subseteq O_{n, m}(Q)$（$\operatorname{int}_X(Q) \subseteq Q$）が成り立つため $O_{n, m}(Q) \in \tau_Y$ である。
    - **閉包の計算**：$H_{n, m}(Q) := (Q \times \{\infty\}) \cup \bigl((Q \cap D') \times \{k \in \mathbb{N} : k \ge m\}\bigr)$ とおく。$H_{n, m}(Q)$ は $Y$ で閉である（$p \in Y \setminus H_{n, m}(Q)$ が $(d, k)$ なら $\{(d, k)\} \cap H_{n, m}(Q) = \emptyset$；$p = (x, \infty)$ なら $x \notin Q$ で $Q$ が閉ゆえ $W(X \setminus Q, 0) \cap Y$ が $p$ の $\tau_Y$-開近傍で $H_{n, m}(Q)$ と素）。よって $\operatorname{cl}_Y(O_{n, m}(Q)) \subseteq H_{n, m}(Q)$。逆に $(Q \cap D') \times \{k \ge m\} \subseteq O_{n, m}(Q)$ であり、任意の $x \in Q$ と任意の基本開近傍 $W(U, j) \cap Y$（$x \in U \in \tau_X, j \in \mathbb{N}$）に対しステップ 6 の $Q \subseteq \operatorname{cl}_X(Q \cap D')$ よりある $d \in Q \cap D' \cap U$ が存在し、$k := \max(j, m)$ とすれば $(d, k) \in (W(U, j) \cap Y) \cap O_{n, m}(Q)$ である。したがって $\operatorname{cl}_Y(O_{n, m}(Q)) = H_{n, m}(Q)$。
    - **$\mathcal{B}_{n, m}$ の CP 性**：任意の部分族 $\mathcal{B}' \subseteq \mathcal{B}_{n, m}$ に対し $\mathcal{S} := \{Q \in \mathcal{Q}_n : O_{n, m}(Q) \in \mathcal{B}'\}$ とおく（$\mathcal{B}' = \emptyset$ なら自明）。すると $\bigcup \mathcal{B}' = \bigcup_{Q \in \mathcal{S}} O_{n, m}(Q)$ および $\bigcup_{B \in \mathcal{B}'} \operatorname{cl}_Y(B) = \bigcup_{Q \in \mathcal{S}} H_{n, m}(Q) =: F$ である。$C := \bigcup_{Q \in \mathcal{S}} Q$ は $\mathcal{Q}_n$ が閉 CP 族であるため $X$ で閉集合である。任意の $p \in Y \setminus F$ に対し、$p = (d, k)$ なら $\{(d, k)\} \cap F = \emptyset$、$p = (x, \infty)$ なら $x \notin C$ ゆえ $W(X \setminus C, 0) \cap Y$ が $p$ の $\tau_Y$-開近傍で $F$ と素である。よって $F$ は $Y$ で閉であり、$\bigcup \mathcal{B}' \subseteq F$ から $\operatorname{cl}_Y(\bigcup \mathcal{B}') \subseteq F = \bigcup_{B \in \mathcal{B}'} \operatorname{cl}_Y(B)$ を得る（逆包含は常に成立）。
    - **$\mathcal{B}_{\mathrm{iso}, k}$ の CP 性**：任意の部分族 $\mathcal{B}' \subseteq \mathcal{B}_{\mathrm{iso}, k}$ に対し $F := \bigcup \mathcal{B}' \subseteq D' \times \{k\}$ は $Y$ で閉である（$p = (d', k') \notin F$ なら $\{(d', k')\} \cap F = \emptyset$、$p = (x, \infty)$ なら $(W(X, k + 1) \cap Y) \cap F = \emptyset$）。$Y$ は $T_1$ ゆえ各単元集合も閉であり、$\operatorname{cl}_Y(\bigcup \mathcal{B}') = F = \bigcup_{B \in \mathcal{B}'} \operatorname{cl}_Y(B)$。
    - **開基性**：任意の $p \in O \in \tau_Y$ に対し、$p = (d, k)$ なら $\{(d, k)\} \in \mathcal{B}_{\mathrm{iso}, k}$ で $p \in \{(d, k)\} \subseteq O$；$p = (x, \infty)$ ならステップ 8 よりある $U \in \tau_X$（$x \in U$）と $m \in \mathbb{N}$ で $W(U, m) \cap Y \subseteq O$ であり、準基性からある $n \in \mathbb{N}$ と $Q \in \mathcal{Q}_n$ で $x \in \operatorname{int}_X(Q) \subseteq Q \subseteq U$ ゆえ $p \in O_{n, m}(Q) \subseteq W(U, m) \cap Y \subseteq O$ かつ $O_{n, m}(Q) \in \mathcal{B}_{n, m}$。
    - Cantor 対関数 $p(n, m) := \frac{(n+m)(n+m+1)}{2} + m$（全単射 $\mathbb{N}^2 \to \mathbb{N}$）を用いて $\mathcal{E}_{2k} := \mathcal{B}_{\mathrm{iso}, k}$、$\mathcal{E}_{2p(n, m)+1} := \mathcal{B}_{n, m}$ と添字付ければ、$\bigcup_{t \in \mathbb{N}} \mathcal{E}_t$ は $\sigma$-CP 開基である。したがって `Proj.IsM1(Y)` である。
11. （$\mathrm{Iso}(Y) = D' \times \mathbb{N}$ が可算無限かつ稠密であること）ステップ 8 より $D' \times \mathbb{N} \subseteq \mathrm{Iso}(Y)$。任意の $(x, \infty) \in X \times \{\infty\}$ とその任意の基本開近傍 $W(U, m) \cap Y$（$x \in U \in \tau_X, m \in \mathbb{N}$）に対し、$U \neq \emptyset$ と $D'$ の稠密性よりある $d \in D' \cap U$ が存在し、$(d, m) \in (W(U, m) \cap Y) \cap (D' \times \mathbb{N})$ かつ $(d, m) \neq (x, \infty)$ である。これにより $(x, \infty) \notin \mathrm{Iso}(Y)$（ゆえに $\mathrm{Iso}(Y) = D' \times \mathbb{N}$）かつ $(x, \infty) \in \operatorname{cl}_Y(D' \times \mathbb{N})$（ゆえに $\operatorname{cl}_Y(\mathrm{Iso}(Y)) = Y$）である。さらに $D'$ は非空かつ高々可算、$\mathbb{N}$ は可算無限であるため $D' \times \mathbb{N}$ は可算無限である（$|D'| = N \ge 1$ なら全単射 $e : \{0, \dots, N-1\} \to D'$ から $k \mapsto (e(k \bmod N), \lfloor k / N \rfloor)$ が全単射 $\mathbb{N} \to D' \times \mathbb{N}$；$D'$ が可算無限なら全単射 $e : \mathbb{N} \to D'$ と Cantor 対関数の逆写像の合成が全単射 $\mathbb{N} \to D' \times \mathbb{N}$）。
12. ステップ 9〜11 より (D) を $Y$ に適用でき、$Y$ は $\sigma$-mosaical 開基を持つ。$Y$ は $M_3$ 空間ゆえ `D-L3`（(a) $\implies$ (b)）により $M := Y \setminus \mathrm{Iso}(Y) = X \times \{\infty\}$ は $\sigma$-mosaical 開基を持つ。`[L-0108]`(1) より $\iota : X \to X \times \{\infty\}$（$\iota(x) := (x, \infty)$）は位相同型写像であるから、逆写像 $\iota^{-1}$ と `[L-0378]`(4) により各層を移すことで、$(X, \tau_X)$ は $\sigma$-mosaical 開基を持つ。以上で (D) $\implies$ (B) が示され、(1) の全同値が完成した。
13. （(2) の証明）(A) が成り立てば (1) より (B) と (C) が成り立つ。可分 $M_3$ 空間または可算ネットワークを持つ $M_3$ 空間は $\sigma$-mosaical 開基を持つので、`[L-0494]` より `[L-0472]`(c), (b), (a) を満たす。$\mathbb{P} = \mathbb{N}^{\mathbb{N}}$ は標準超距離（$x \neq y$ で $\rho(x, y) := 2^{-\min\{i : x(i) \neq y(i)\}}$、$\rho(x, x) := 0$）により可分完備距離化可能、$\mathbb{R}$ は可分距離化可能ゆえ、`[L-0324]` より $C_k(\mathbb{P}, \mathbb{R})$ およびその全部分空間は `Type 0` の $M_3$ 空間であり、`[L-0443]`(1) より可算ネットワークを持つ。よってそれらすべてが `[L-0472]`(c), (b), (a) を満たす。
14. （(3) の証明）$\Phi^{\mathrm{mos}} \implies \Psi^{\mathrm{mos}}$ は自明、$\Psi^{\mathrm{mos}} \implies \Psi_{M_1}^{\mathrm{mos}}$ は `[L-0006]`、$\Phi^{\mathrm{mos}} \implies \Phi_{M_1}^{\mathrm{mos}} \implies \Psi_{M_1}^{\mathrm{mos}}$ も `[L-0006]` と特殊化から直ちに従う。残る $\Psi_{M_1}^{\mathrm{mos}} \implies \Phi^{\mathrm{mos}}$：任意の `Type 0` の $M_3$ 空間 $X$ に対し、`[L-0146]` で $M_2$ を得、`[L-0108]` の `Type 0` 空間 $Z = (X \times \{\infty\}) \cup (X \times \mathbb{N})$ を作る（$X = \emptyset$ のときは $Z = \emptyset$ で $\mathrm{Iso}(\emptyset) = \emptyset$ は稠密）。`[L-0108]`(1)(2) と `[L-0006]` より $Z$ は $M_1$ かつ $M_3$ であり、ステップ 8 と同じ確認により $\mathrm{Iso}(Z) = X \times \mathbb{N}$ かつ全 $(x, \infty)$ の基本近傍 $W(U, m)$ が $(x, m) \in X \times \mathbb{N}$ を含むため $\operatorname{cl}_Z(\mathrm{Iso}(Z)) = Z$ である。$\Psi_{M_1}^{\mathrm{mos}}$ より $Z$ は $\sigma$-mosaical 開基を持ち、`D-L3`（(a) $\implies$ (b)）より $Z \setminus \mathrm{Iso}(Z) = X \times \{\infty\}$ も $\sigma$-mosaical 開基を持ち、`[L-0108]`(1) の $\iota^{-1}$ と `[L-0378]`(4) により $X$ は $\sigma$-mosaical 開基を持つ。 $\square$

---

### D-L5（境界 $\partial O$ が $\sigma$-mosaical 開基を持つ場合の性質 `(P)` の十分条件）

**主張**：$(X, \tau)$ を `Type 0` の $M_3$ 空間、$O \in \tau$（$O = \emptyset$ を許す）、$\partial O := \operatorname{cl}_X(O) \setminus O$、$p \in \partial O$ とし、部分空間 $(\partial O, \tau_{\partial O})$ が `[L-0378]` の意味で $\sigma$-mosaical 開基を持つと仮定する。
1. **無条件に**（直接引用した主張には `[L-0397]`・`[L-0423]` は含まれない）、`[L-0290]` による $D \subseteq O$（部分空間 $O$ で閉離散、$\operatorname{cl}_X(D) = D \cup \partial O$、各 $d \in D$ は $D \cup \partial O$ の孤立点、$D$ は $D \cup \partial O$ で稠密）に対し、$Y := D \cup \partial O = \operatorname{cl}_X(D)$（部分空間位相 $\tau_Y$）は `Type 0` の $M_3$ 空間で $\mathrm{Iso}(Y) = D$ が稠密かつ $Y \setminus \mathrm{Iso}(Y) = \partial O$ であり、`[L-0378]` の意味で $\sigma$-mosaical 開基を持ち、したがって `[L-0472]`(c), (b), (a) を満たす。
2. **`[L-0423]`(1)（非形式検証済み・文献既知定理の書き起こし）を仮定すれば**（直接引用した主張には `[L-0397]` は含まれない）、$(Y, \tau_Y)$ は $M_1$ 空間であり、$(O, p)$ で性質 `(P)`（`[L-0317]` の定義）が成り立つ。
3. とくに $(\partial O, \tau_{\partial O})$ が次のいずれかを満たすとき、(1) および（`[L-0423]`(1) の下で）(2) が成り立つ：
   - (i) $\sigma$-局所有限な開基を持つ（とくに距離化可能な場合を含む）；
   - (ii) 閉離散部分空間の可算和である（とくに $\partial O$ が高々可算な場合を含む）；
   - (iii) 可算ネットワークを持つ $M_0$ 空間である。

**依存**：`[L-0002]`, `[L-0005]`, `[L-0290]`, `[L-0317]`, `[L-0378]`, `[L-0423]`, `[L-0472]`, `[L-0494]`, `[L-0495]`, `D-L1`, `D-L3`

**証明**：
1. （(1) の証明）`[L-0290]` により $D \subseteq O$ をとり、$Y := D \cup \partial O = \operatorname{cl}_X(D)$ に部分空間位相 $\tau_Y$ を入れる（`Type 0` の部分型ゆえ `Type 0`）。`[L-0005]` より $Y$ は $M_3$ 空間である。`[L-0290]` より $D \subseteq \mathrm{Iso}(Y)$ かつ $\operatorname{cl}_Y(D) = Y$ である。逆に任意の $y \in \mathrm{Iso}(Y)$ に対し $\{y\} \in \tau_Y$ かつ $y \in Y = \operatorname{cl}_Y(D)$ より $\{y\} \cap D \neq \emptyset$ すなわち $y \in D$ であるから、$\mathrm{Iso}(Y) = D$ である。また $D \subseteq O$ かつ $\partial O = \operatorname{cl}_X(O) \setminus O$ より $D \cap \partial O = \emptyset$ であるから、$Y \setminus \mathrm{Iso}(Y) = (D \cup \partial O) \setminus D = \partial O$ であり、部分空間位相も一致する。仮定より $(\partial O, \tau_{\partial O})$ は $\sigma$-mosaical 開基を持つので、`D-L3`（(b) $\implies$ (a)）により $(Y, \tau_Y)$ は $\sigma$-mosaical 開基を持ち、`[L-0494]` により `[L-0472]`(c), (b), (a) を満たす。
2. （(2) の証明）`[L-0423]`(1) を仮定する。(1) より $(Y, \tau_Y)$ は `Type 0` の $M_3$ 空間で `[L-0472]`(a)（パラコンパクト性・分離公理を課さない $F_\sigma$-距離化可能空間の高々可算積への位相埋め込み可能性）を満たすため、`[L-0423]`(1) により $(Y, \tau_Y)$ は $M_1$ 空間である。もし $(O, p)$ で `(P)` が成り立たなければ、`[L-0317]`(1)（$D \subseteq O$ は $O$ で閉離散かつ $\operatorname{cl}_X(D) = D \cup \partial O$）より $Y = \operatorname{cl}_X(D)$ は $M_1$ 空間でなくなり矛盾する。よって $(O, p)$ で `(P)` が成り立つ。
3. （(3) の証明）`[L-0005]` より $(\partial O, \tau_{\partial O})$ は `Type 0` の $M_3$ 空間（よって `[L-0002]` より $T_1$）である。
   - (i) の場合：`[L-0495]` により $\sigma$-mosaical 開基を持つ。
   - (ii) の場合：$\partial O = \bigcup_{k \in \mathbb{N}} F_k$（各 $F_k$ は $\partial O$ の閉離散部分空間）とする（$\partial O$ が高々可算なら単射 $\partial O \to \mathbb{N}$ を用い、像に $k$ が属すれば $F_k$ をその 1 点集合、属さなければ $F_k := \emptyset$ とおけば、`[L-0002]` の $T_1$ 性より各 $F_k$ は閉離散である）。各 $k \in \mathbb{N}$ に対し $\mathcal{F}_k := \{\{x\} : x \in F_k\}$ とおくと、各 $\{x\}$ は $T_1$ 性より $\partial O$ で閉である。また $\mathcal{F}_k$ は $\partial O$ で離散である：任意の $z \in \partial O$ に対し、$z \notin F_k$ なら開近傍 $\partial O \setminus F_k$ はどの $\{x\} \in \mathcal{F}_k$ とも交わらず、$z \in F_k$ なら $F_k$ の離散性より $O_z \cap F_k = \{z\}$ となる開近傍 $O_z \in \tau_{\partial O}$ が存在し、$O_z$ は $\{z\}$ とのみ交わる。さらに $\bigcup_{k \in \mathbb{N}} \bigcup \mathcal{F}_k = \partial O$ であり、各単元集合 $\{x\}$ 上で型写像 $\tau_{\tau_{\partial O}}$ は自明に定数である。よって $\mathcal{B}_0 := \tau_{\partial O}$ は mosaical であり、$\mathcal{B}_n := \emptyset$（$n \ge 1$）とおけば $(\mathcal{B}_n)_{n \in \mathbb{N}}$ は $\sigma$-mosaical 開基である。
   - (iii) の場合：`D-L1`(3) により $\sigma$-mosaical 開基を持つ。
   いずれの場合も (1), (2) が適用できる。 $\square$

---

## 目標の証明（または反例）

1. **副主張の証明**：`D-L1`(1) そのものにより**完全に証明された**（`[L-0450]`(1)(2)(3)・`[L-0013]`・`[L-0378]`(2) からの直接導出）。また副産物として、双対開族 $\mathcal{W}_{\mathcal{Q}}, \mathcal{Q}^c$ の mosaical 性（`D-L1`(2)）および可算ネットワークを持つ $M_0$ 空間（$C_k(\mathbb{P}, \{0, 1\})$ とその全部分空間）の $\sigma$-mosaical 開基性・`[L-0472]`(c)(b)(a) 成立（`D-L1`(3)）を得た。
2. **主中間主張（$\Psi_{\mathrm{sep}}^{\infty,\mathrm{mos}}$）についての結果**：本草稿では肯定証明も反例構成も得られなかった（**未決着**）。代わりに `D-L4`(1) により、主中間主張 (A) が次の 3 命題すべてと無条件に同値であることを証明した：
   - (B) 全ての可分 `Type 0` $M_3$ 空間が $\sigma$-mosaical 開基を持つ；
   - (C) 可算ネットワークを持つ全ての `Type 0` $M_3$ 空間（`[L-0324]`・`[L-0443]`(1) より $C_k(\mathbb{P}, \mathbb{R})$ の全部分空間を含む）が $\sigma$-mosaical 開基を持つ；
   - (D) $\mathrm{Iso}(Y)$ が可算無限かつ稠密な全ての `Type 0` の $M_1$ 空間が $\sigma$-mosaical 開基を持つ。
   （また (A) が真なら `[L-0494]`・`[L-0423]`(1) を経由して可分主定理 $\Phi_{\mathrm{sep}}$ が従い、さらに (C) から $C_k(\mathbb{P}, \mathbb{R})$ が $\sigma$-mosaical 開基を持つことが従う。）
3. **非退化性の確認（言及した具体空間）**：
   - $C_k(\mathbb{P}, \mathbb{R})$：非空（定数関数 $\mathbf{c}$ を含む）、非可算（$\mathbb{R}$ が埋め込まれる）、非離散（定数関数 $1/(n+1)$ が $\mathbf{0}$ に収束）で退化しないことを確かめた。
   - $C_k(\mathbb{P}, \{0, 1\})$：非空（$\mathbf{0}, \mathbf{1}$）、非可算（各 $S \subseteq \mathbb{N}$ に対し $f_S(x) := \mathbf{1}_{x(0) \in S}$ は各 $[k]$ が clopen ゆえ連続で単射 $\mathcal{P}(\mathbb{N}) \hookrightarrow C_k(\mathbb{P}, \{0, 1\})$ を与える）、非離散（任意のコンパクト $K \subseteq \mathbb{P}$ で第 $0$ 座標が有界ゆえ $f_{\{n\}} \to \mathbf{0}$）で退化しないことを確かめた。
   - `D-L4` の構成で $X := C_k(\mathbb{P}, \mathbb{R})$ に適用して得られる $Y := (X \times \{\infty\}) \cup (D' \times \mathbb{N})$：非空、非可算（$X \times \{\infty\}$ を含む）、非離散（$(f, \infty)$ は非孤立点）で退化しないことを確かめた。
4. **残った主張**：
   - 肯定側：主中間主張 (A)（`D-L4` により (B), (C), (D) のいずれかと同値）の証明、あるいは少なくとも非退化・非 $M_0$ な可分 $M_3$ 空間（特に $C_k(\mathbb{P}, \mathbb{R})$）に対する $\sigma$-mosaical 開基の存在証明。
   - 否定側：(A), (B), (C), (D) のいずれかの否定、すなわち $\sigma$-mosaical 開基を持たない可算ネットワーク $M_3$ 空間（候補：$C_k(\mathbb{P}, \mathbb{R})$ またはその部分空間）の反証。`D-L4` ステップ 4〜12 の構成により、そのような空間 $X$ が 1 つ見つかれば直ちに $Y := (X \times \{\infty\}) \cup (D' \times \mathbb{N})$ が主中間主張 (A) の（しかも $M_1$ な）反例になる。

## 行き詰まった箇所（あれば）
1. **閉 CP 層 $\mathcal{Q}_n$ の mosaical 性（`D-L1`）から開基の $\sigma$-mosaical 性への昇格が止まった段**：
   - `D-L1`(1)(2) により、単一閉 CP 族 $\mathcal{Q}_n$、その補集合開族 $\mathcal{Q}_n^c$、および原子半順序 $P_n$ の上向き集合引き戻し開族 $\mathcal{W}_{\mathcal{Q}_n}$ はすべて mosaical である。
   - しかし $\mathcal{Q}_n$ から開基を得るための開核族 $\{\operatorname{int}_Y(Q) : Q \in \mathcal{Q}_n\}$ は、`[X-0177]` により一般には非 mosaical であり、実際 $x \in \operatorname{int}_Y(Q)$ と $y \in Q \setminus \operatorname{int}_Y(Q)$ が同一の原子 $E \in P_n$ に属し得る。
   - また $\mathcal{W}_{\mathcal{Q}_n}$ の各点 $p$ における最小開近傍は $V_{\mathcal{Q}_n}(p)$（`[L-0450]`(1)(5)）であり、可算個の族 $\{\mathcal{W}_{\mathcal{Q}_n} : n \in \mathbb{N}\}$ の和が開基になることは $\{V_{\mathcal{Q}_n}(p) : n \in \mathbb{N}\}$ が $p$ の可算近傍基になることを要求する（非第一可算点ではこの方法では示せなかった）。
   - さらに `D-L3`・`D-L4` により、孤立点集合 $I = \mathrm{Iso}(Y)$ が可算無限かつ稠密という仮定は $\sigma$-mosaical 開基の存在問題において可分 $M_3$ 空間一般（さらには可算ネットワークを持つ $M_3$ 空間一般や可分 $M_1$ 空間一般）から簡単化されないことが判明した。
2. **反例側：$C_k(\mathbb{P}, \mathbb{R})$ が $\sigma$-mosaical 開基を持たないことの検証で止まった段**：
   - `[L-0380]`（特定の開近傍基 $\mathcal{U}$ が非 $\sigma$-mosaical）で用いられた `[L-0379]` と連続写像 $\Phi(x) := g_x$（$g_x(y) := 1 - \frac{1}{2}\rho(x, y)$）を任意の $\sigma$-mosaical な $\mathbf{0}$ の開近傍基 $\mathcal{U} = \bigcup_{n \in \mathbb{N}} \mathcal{U}_n$ に適用すると、各 $U \in \mathcal{U}$ について $B(\mathbf{0}; K_U, \varepsilon_U) \subseteq U$ なる $\varepsilon_U$ が $\frac{1}{2}$ 以下になり得るため、$\Phi^{-1}(U) = \emptyset$ となって境界が空になるケースを排除できなかった。
   - そこでスケール列 $\Phi_m(x)(y) := (1 - \rho(x, y))^m$（$m \ge 1$）に対して `[L-0379]` を適用し、$\mathbb{P} \setminus \bigcup_{n, m} \bigcup_{U \in \mathcal{U}_n} \operatorname{Bd}_{\mathbb{P}} \Phi_m^{-1}(U)$ の点 $x$ をとって $\mathbf{0} \in U \subseteq B(\mathbf{0}; \{x\}, 1)$ なる $U \in \mathcal{U}_n$ を選ぶと、各 $m$ で $[x|_{k_m}] \cap \Phi_m^{-1}(U) = \emptyset$ を得るが、$k_m$ が $m$ に依存して増大し得るため $x \in K_U$ 以上の情報は得られなかった。
   - なお `Q-0036` が伝える通り、「$C_k(\mathbb{P}, \mathbb{R})$ は $\mu$-空間か」は `[T01] Question 3(2)` で未解決と報告されており（原論文 `[T01]` は本環境では未読）、本草稿の方法では決着に至らなかった。

## 探索の記録（短く）
1. 最初に副主張を `[L-0450]`(1)(2)(3)・`[L-0013]`・`[L-0378]`(2) で確認し、さらに双対開族 $\mathcal{W}_{\mathcal{Q}}, \mathcal{Q}^c$ と $M_0$ 空間（`C_k(\mathbb{P}, \{0, 1\})` と全部分空間）への系（`D-L1`）を得た。
2. `[L-0332]`(a) の Lindelöf 性を用いて、可分 $M_3$ 空間での mosaical 性が「可算値かつ $F_\sigma$ 等位集合」等と完全同値であることを確認した（`D-L2`）。
3. 孤立点集合 $I = \mathrm{Iso}(Y)$ が可算かつ離散であることから、任意の族 $\mathcal{A}$ の mosaical 性が $M := Y \setminus I$ 上での挙動のみで決まることに気付き、`[L-0035]` と `[L-0495]` を使って任意の $M_3$ 空間 $Y$ での同値「$Y$ が $\sigma$-mosaical 開基を持つ $\iff$ $Y \setminus \mathrm{Iso}(Y)$ が $\sigma$-mosaical 開基を持つ」（`D-L3`）を得た。
4. `D-L3` を `[L-0108]` の構成および `[L-0450]`(2)(3) 由来の稠密集合 $D'$ に適用することで、主中間主張 (A) が可分 $M_3$ 一般 (B)・可算ネットワーク $M_3$ 一般 (C)・稠密可算無限孤立点 $M_1$ 空間 (D) の全てと無条件に同値であること（`D-L4`）を発見した（規則 1 の同値確認）。
5. 副産物として、`D-L3` を `[L-0290]`・`[L-0317]`(1)・`[L-0494]`・`[L-0423]`(1) に繋ぎ、境界 $\partial O$ が $\sigma$-mosaical 開基を持つ場合に `(O, p)` で性質 `(P)` が成り立つ十分条件（`D-L5`）を整理した。
6. 残る時間で `C_k(\mathbb{P}, \mathbb{R})` 上での $\sigma$-mosaical 開基の存在／不存在を `[L-0379]`（$\Phi(x) = g_x$ および $\Phi_m(x)(y) = (1 - \rho(x, y))^m$）で試したが、$\varepsilon_U$ と $k_m$ の $m$ 依存性で停止した。また `[L-0450]` 原子分割の開集合 $\mathcal{W}_{\mathcal{Q}_n}$ や $V_{\mathcal{Q}_n}(x)$ だけでは非第一可算点での開基条件が得られないことも確認した。
7. ブリーフィングと一覧の範囲では、`D-L3`（$\mathrm{Iso}(Y)$ 除去による $\sigma$-mosaical 開基の同値）・`D-L4`（主中間主張 $\Psi_{\mathrm{sep}}^{\infty,\mathrm{mos}}$ と $\Phi_{\mathrm{sep}}^{\mathrm{mos}}, \Phi_{\mathrm{net}}^{\mathrm{mos}}, \Psi_{\mathrm{sep}, M_1}^{\infty,\mathrm{mos}}$ の同値）・`D-L5`（$\partial O$ の $\sigma$-mosaical 開基性から `(O, p)` の性質 `(P)`）に対応する補題は見つからない（調べた語：`mosaical`、`σ-mosaical`、`原子`、`Iso`、`L-0450`、`L-0494`、`L-0495`、`L-0108`、`L-0442`）。

## 形式化メモ
- **`D-L1`(1)**（副主張）：`L-0450`(1)(2)(3)・`L-0013`（形式検証済み）・`L-0378`(2) のみで構成され短く形式化コストは低い（S）。ただし `L-0450`・`L-0378` は未形式化。
- **`D-L1`(3)**：`L-0004`・`L-0006` は形式検証済み。$M_0$ 空間の定義が `L-0061` 等と一致するよう揃えれば `L-0494` 抜きで $\sigma$-mosaical 開基部分まで独立に形式化できる。
- **`D-L2`**：Lindelöf 性（`IsLindelof` 相当の自前定義）と `L-0378`(2) のみで完結し、`ℕ` の整列性（`Nat.find`）で単射 $m : \mathcal{F}_k^+ \to \mathbb{N}$ を作れるため Lean 化しやすい（S）。
- **`D-L3`**：`L-0035` は形式検証済みであり、`L-0495` への依存も実は省略可能（$\mathcal{D}_r$ は閉離散族なので $Y \setminus \bigcup \mathcal{D}_r$ が開＝$F_\sigma$（`L-0013`）ゆえ閉集合列 $\{E_{r, m}\}$ で覆え、$\mathcal{D}_r$ と $\{E_{r, m}\}$ を交互配置すれば 3 行で $\mathcal{D}_r$ の mosaical 性が直接出る）。`L-0378` の定義さえ整えればコスト S〜M。
- **`D-L4`**：`D-L3` + `L-0108` + `L-0450` + `L-0332` + `L-0107` + `L-0146` + `L-0002` + `L-0005` + `L-0006`。`D-L4`(1) の構造部分（$\Psi^{\mathrm{mos}} \iff \Phi^{\mathrm{mos}} \iff \Phi_{M_1}^{\mathrm{mos}} \iff \Psi_{M_1}^{\mathrm{mos}}$）は可算性・`L-0450`・`L-0332` を一切使わずに `L-0108`・`L-0146`・`L-0006`・`D-L3`・`L-0378`(4) だけで完結し非常に短い。
- **次ラウンドへの示唆**：R44-P3 で `D-L4` により「`Ψ_sep^{∞,mos}`」が「`C_k(ℙ, ℝ)` の $\sigma$-mosaical 開基存在」を含むことが確定したため、`L-0450` 原子分割から直接 $\sigma$-mosaical 開基へ昇格させる路線は **方法の限界（R45 での継続優先度は低い）** と判断してよい。もし続けるなら、`[L-0442]`/`D-L4` の構成を踏まえて `C_k(ℙ, ℝ)` 自体の $\sigma$-mosaical 開基存在または非存在（`[T01] Question 3(2)`）に的を絞るか、逆に `L-0494` の逆向き（`L-0472`(a) $\implies$ $\sigma$-mosaical 開基）の自己完結証明（Tamano 定理の形式化準備）を行うのが明確である。