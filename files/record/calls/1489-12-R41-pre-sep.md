# 草稿 R41-pre-sep

## 結果の分類
完全な証明（ただし (3) は `[L-0397]` および `[L-0290]`、`[L-0317]`(1)、`[L-0332]`(c) を仮定する相対的証明）

## 目標（明示形）と SPEC との関係
以下、位相空間はすべて小宇宙 `Type 0` のものとし（`SPEC.md` §10 の G0 決定 A2）、空空間も許す。$M_3$ 空間は `SPEC.md` §2.6 / `Proj.IsM3`、$M_1$ 空間は `SPEC.md` §2.4 / `Proj.IsM1` で定義される。

- 集合 $S$ が **高々可算**（可算）であるとは、単射 $f : S \to \mathbb{N}$ が存在することとする（空集合 $S = \emptyset$、有限集合、可算無限集合をすべて含む）。
- 集合 $S$ が **可算無限** であるとは、全単射 $f : \mathbb{N} \to S$ が存在することとする（ZFC では「高々可算かつ無限」と同値）。
- 位相空間 $(Z, \tau_Z)$ が **可分** であるとは、高々可算かつ稠密な部分集合 $E \subseteq Z$（すなわち $\operatorname{cl}_Z(E) = Z$）が存在することとする。
- 位相空間 $(Z, \tau_Z)$ の孤立点全体を $\mathrm{Iso}(Z) := \{z \in Z : \{z\} \in \tau_Z\}$ とおく。

次の 3 命題を考える：
- ($\Phi_{\mathrm{sep}}$) 全ての可分な $M_3$ 空間 $(X, \tau)$（`Type 0`）は $M_1$ 空間である。
- ($\Psi_{\mathrm{sep}}$) 孤立点の全体 $\mathrm{Iso}(Y)$ が高々可算かつ $Y$ で稠密な全ての $M_3$ 空間 $(Y, \tau_Y)$（`Type 0`）は $M_1$ 空間である。
- ($\Psi_{\mathrm{sep}}^\infty$) 孤立点の全体 $\mathrm{Iso}(Y)$ が可算無限かつ $Y$ で稠密な全ての $M_3$ 空間 $(Y, \tau_Y)$（`Type 0`）は $M_1$ 空間である。

目標は次の 3 点を示すことである：
1. $\Phi_{\mathrm{sep}} \implies \Psi_{\mathrm{sep}}$（無条件、台帳補題不使用）。
2. $\Psi_{\mathrm{sep}} \iff \Psi_{\mathrm{sep}}^\infty$（無条件、台帳補題不使用）。
3. `[L-0397]` を仮定すれば（すなわち `[L-0370]` の `(H15)`：性質 (P) を持つ `Type 0` の $M_3$ 空間は全て $M_1$ 空間である）、$\Psi_{\mathrm{sep}} \implies \Phi_{\mathrm{sep}}$。したがって `[L-0397]` の下で $\Phi_{\mathrm{sep}} \iff \Psi_{\mathrm{sep}} \iff \Psi_{\mathrm{sep}}^\infty$ が成り立つ。

**SPEC との関係**：`SPEC.md` §1 の肯定命題 $\Phi$（全ての $M_3$ 空間は $M_1$ 空間である）を「可分」な空間へ制限した特殊ケース $\Phi_{\mathrm{sep}}$ と、その「孤立点が高々可算で稠密」（および「可算無限で稠密」）な空間への言い換えである。主定理の証明でも反例でもない。また `[L-0397]` は **非形式検証済み（LLM の検証のみ、形式は未着手）。文献で既知の定理の書き起こしで、主定理の証明ではない**。

## 概略（5〜10行）
1. (1) $\Phi_{\mathrm{sep}} \implies \Psi_{\mathrm{sep}}$ は、`Iso(Y)` 自体を高々可算な稠密部分集合として採用すれば $\Phi_{\mathrm{sep}}$ から直ちに従う（空空間・有限空間・可算無限空間を統一に処理できる）。
2. (2) $\Psi_{\mathrm{sep}} \iff \Psi_{\mathrm{sep}}^\infty$ も無条件に成り立つ。`Iso(Y)` が有限（空を含む）かつ稠密な $M_3$ 空間は、$T_1$ 性より `Iso(Y)` が閉ゆえ $Y = \mathrm{Iso}(Y)$ となり、有限離散空間として $M_1$ になる。
3. (3) `[L-0397]`(c) の下で $\Psi_{\mathrm{sep}} \implies \Phi_{\mathrm{sep}}$ を対偶で示す。可分かつ非 $M_1$ な `Type 0` の $M_3$ 空間 $X$ があれば、`[L-0397]`(c) より (P) が成り立たない $(O, p)$（$O$ 開、$p \in \operatorname{cl}_X O \setminus O$）が存在する。
4. `[L-0290]` が与える $D \subseteq O$（$O$ で閉離散、$\operatorname{cl}_X D = D \cup \partial O$）に対し $Y := \operatorname{cl}_X D$（部分空間位相、型は `Type 0`）とおくと、`[L-0317]`(1) より $Y$ は $M_3$ かつ非 $M_1$ となる。
5. `[L-0290]` の「$D$ の各点が $D \cup \partial O$ の孤立点」と「$D$ が $D \cup \partial O$ で稠密」より $\mathrm{Iso}(Y) = D$ かつ $\mathrm{Iso}(Y)$ は $Y$ で稠密。
6. `[L-0332]`(c) より $Y \subseteq X$ は可分ゆえ高々可算な稠密集合 $E \subseteq Y$ を持つ。任意の稠密集合は全孤立点を含むため $\mathrm{Iso}(Y) \subseteq E$ となり、$\mathrm{Iso}(Y) = D$ は高々可算である。さらに $X$ の $T_1$ 性と $p \in \partial O \setminus O$ より $D$ は有限になり得ず、可算無限でもある。

## 補題と証明

### D-L1
- 主張: 位相空間はすべて `Type 0`（空空間を許す）とし、高々可算（単射 $S \to \mathbb{N}$ の存在；空・有限・可算無限を含む）、可算無限（全単射 $\mathbb{N} \to S$ の存在）、可分（高々可算な稠密部分集合の存在）、$\mathrm{Iso}(Z) := \{z \in Z : \{z\} \in \tau_Z\}$、および命題 ($\Phi_{\mathrm{sep}}$)・($\Psi_{\mathrm{sep}}$)・($\Psi_{\mathrm{sep}}^\infty$) は「目標（明示形）」の通りとする。また CP 族とは任意の部分族の和の閉包が各元の閉包の和に等しい族をいい、空間 $X$ が性質 (P) を持つとは、`[L-0370]` の定義（全ての開集合 $O \subseteq X$ と全ての $p \in \operatorname{cl}_X O \setminus O$ に対し、閉集合からなる CP 族 $\mathcal{B}_0$ で、$p$ の任意の開近傍 $U$ に対し $p \in B \subseteq U$ となる $B \in \mathcal{B}_0$ があり、全ての $B \in \mathcal{B}_0$ が $B = \operatorname{cl}_X(B \cap O)$ を満たすものが存在する）が成り立つことをいう。このとき次が成り立つ。
  1. **無条件に** $\Phi_{\mathrm{sep}} \implies \Psi_{\mathrm{sep}}$。
  2. **無条件に** $\Psi_{\mathrm{sep}} \iff \Psi_{\mathrm{sep}}^\infty$。
  3. **`[L-0397]` を仮定すれば**（とくにその (c)：性質 (P) を持つ `Type 0` の $M_3$ 空間は全て $M_1$ 空間である。これは `[L-0370]` の `(H15)` に一致し、非形式検証済み・LLM の検証のみ・形式未着手・文献で既知の定理の書き起こしであって主定理の証明ではない）、$\Psi_{\mathrm{sep}} \implies \Phi_{\mathrm{sep}}$。より詳しく、可分かつ非 $M_1$ な $M_3$ 空間 $(X, \tau)$（`Type 0`）が存在すれば、その部分空間 $(Y, \tau_Y)$（`Type 0`、$\tau_Y := \{U \cap Y : U \in \tau\}$）で、$M_3$ かつ非 $M_1$ であり、孤立点の全体 $\mathrm{Iso}(Y)$ が**可算無限**（したがって高々可算）かつ $Y$ で稠密なものが存在する。したがって `[L-0397]` の下で $\Phi_{\mathrm{sep}} \iff \Psi_{\mathrm{sep}} \iff \Psi_{\mathrm{sep}}^\infty$ が成り立つ。
- 依存:
  - (1) および (2)：なし（`SPEC.md` §2.4・§2.6 の定義、および (2) の「高々可算かつ無限 $\implies$ 可算無限」での自然数の整列性のみ。台帳補題不使用）。
  - (3)：`[L-0290]`（非形式検証済み・形式未着手）、`[L-0317]`(1)（非形式検証済み・形式未着手）、`[L-0332]`(c)（非形式検証済み・形式未着手）、`[L-0397]`(c)（**非形式検証済み・LLM の検証のみ・形式未着手・文献で既知の定理の書き起こし**）、`[L-0005]`（形式検証済み；$Y \subseteq X$ の部分空間位相の $M_3$ 性の確認）、`[L-0370]`（非形式検証済み・形式未着手；性質 (P) および `(H15)` の定義対応）、および古典論理・選択公理（`Classical.choice`；(3) の背理法における `¬∀ → ∃`、および引用補題の依存を経由した使用を含む）。
- 証明:

  **(1) $\Phi_{\mathrm{sep}} \implies \Psi_{\mathrm{sep}}$ の証明（無条件）**
  - ステップ 1.1: $\Phi_{\mathrm{sep}}$ を仮定する。$(Y, \tau_Y)$ を `Type 0` の $M_3$ 空間とし、$I := \mathrm{Iso}(Y)$ が高々可算かつ $Y$ で稠密（$\operatorname{cl}_Y(I) = Y$）であるとする。
  - ステップ 1.2: 定義より $I \subseteq Y$ は高々可算かつ $\operatorname{cl}_Y(I) = Y$ を満たすので、$(Y, \tau_Y)$ は可分である（$Y = \emptyset$ のとき $I = \emptyset$ は空写像 $\emptyset \to \mathbb{N}$ を単射として持ち $\operatorname{cl}_\emptyset(\emptyset) = \emptyset = Y$ なので成立。$I$ が有限非空や可算無限のときも同様）。
  - ステップ 1.3: ステップ 1.1 の $\Phi_{\mathrm{sep}}$ を $(Y, \tau_Y)$ に適用し、$(Y, \tau_Y)$ は $M_1$ 空間である。したがって $\Psi_{\mathrm{sep}}$ が成り立つ。

  **(2) $\Psi_{\mathrm{sep}} \iff \Psi_{\mathrm{sep}}^\infty$ の証明（無条件）**
  - ステップ 2.1 ($\Psi_{\mathrm{sep}} \implies \Psi_{\mathrm{sep}}^\infty$): $\Psi_{\mathrm{sep}}$ を仮定する。$(Y, \tau_Y)$ を `Type 0` の $M_3$ 空間とし、$\mathrm{Iso}(Y)$ が可算無限かつ $Y$ で稠密であるとする。全単射 $f : \mathbb{N} \to \mathrm{Iso}(Y)$ が存在するので、その逆写像 $f^{-1} : \mathrm{Iso}(Y) \to \mathbb{N}$ は単射であり、$\mathrm{Iso}(Y)$ は高々可算である。よって $\Psi_{\mathrm{sep}}$ より $(Y, \tau_Y)$ は $M_1$ 空間である。
  - ステップ 2.2 ($\Psi_{\mathrm{sep}}^\infty \implies \Psi_{\mathrm{sep}}$): $\Psi_{\mathrm{sep}}^\infty$ を仮定する。$(Y, \tau_Y)$ を `Type 0` の $M_3$ 空間とし、$I := \mathrm{Iso}(Y)$ が高々可算（単射 $g : I \to \mathbb{N}$ が存在）かつ $Y$ で稠密（$\operatorname{cl}_Y(I) = Y$）であるとする。$I$ が無限か有限かで場合分けする（排中律）。
  - ステップ 2.3 ($I$ が無限の場合): 単射 $g : I \to \mathbb{N}$ による像 $g(I) \subseteq \mathbb{N}$ は無限集合である（もし $g(I)$ が有限なら、$g$ が単射ゆえ $I$ も有限になり矛盾）。$\mathbb{N}$ の整列性により、$a_0 := \min g(I)$、$a_{k+1} := \min (g(I) \setminus \{a_0, \dots, a_k\})$ と帰納的に定義できる（各段階で $g(I)$ は無限ゆえ差集合は非空）。定義より全ての $k \in \mathbb{N}$ で $a_k < a_{k+1}$ であるから $k \mapsto a_k$ は単射であり、帰納法で $a_k \ge k$ が成り立つ。全射性を確かめるため任意の $m \in g(I)$ をとる。$a_m \ge m$ より $a_k > m$ を満たす $k$（例：$k = m + 1$）が存在するので、そのような最小の $k$ をとる。もし $m \notin \{a_0, \dots, a_{k-1}\}$（$k = 0$ のときは $\{a_0, \dots, a_{k-1}\} = \emptyset$）なら $m \in g(I) \setminus \{a_0, \dots, a_{k-1}\}$ となり $a_k$ の最小性に反する（$k=0$ なら $a_0 \le m$、$k \ge 1$ なら $a_k \le m$ となって $a_k > m$ に矛盾）。よってある $j < k$ で $m = a_j$ となる。したがって $k \mapsto a_k$ は全単射 $\mathbb{N} \to g(I)$ であり、$g^{-1} : g(I) \to I$ との合成で全単射 $\mathbb{N} \to I$ を得る。ゆえに $I$ は可算無限かつ $Y$ で稠密なので、$\Psi_{\mathrm{sep}}^\infty$ より $(Y, \tau_Y)$ は $M_1$ 空間である。
  - ステップ 2.4 ($I$ が有限の場合、$I = \emptyset$ を含む): $(Y, \tau_Y)$ は $M_3$ 空間ゆえ $T_1$ 空間であり（`SPEC.md` §2.6 / `Proj.IsM3`）、任意の $y \in Y$ に対し単元集合 $\{y\}$ は $Y$ で閉である。$I$ は有限なので、濃度 $|I| \in \mathbb{N}$ に関する帰納法により $I$ は $Y$ で閉である（$|I| = 0$ のとき $I = \emptyset$ は閉、$|I| = k+1$ のとき閉な $k$ 元集合と閉な単元集合の和ゆえ閉）。$I$ は $Y$ で稠密なので $Y = \operatorname{cl}_Y(I) = I$ を得る。
  - ステップ 2.5: ステップ 2.4 より全ての $y \in Y$ は $y \in I = \mathrm{Iso}(Y)$ を満たすので、全ての単元集合 $\{y\}$ は $Y$ で開かつ閉である。したがって任意の部分集合 $A \subseteq Y$ は開集合（$A = \bigcup_{a \in A} \{a\}$、$A = \emptyset$ のとき空和として開）であり、補集合 $Y \setminus A$ も開ゆえ閉集合でもある（離散位相）。`SPEC.md` §2.4 / `Proj.IsM1` の条件を順に確かめる（$Y = \emptyset$ の場合も含めて成立する）：
    - $T_1$ 性：既知。
    - 正則性：任意の閉集合 $F \subseteq Y$ と任意の $x \in Y \setminus F$ に対し、$U := \{x\}$ と $V := F$ は互いに素な開集合で $x \in U$ かつ $F \subseteq V$ を満たす（$Y = \emptyset$ のときは空虚に成立）。
    - $\sigma$-閉包保存開基：$\mathcal{B}_0 := \{\{y\} : y \in Y\}$、$n \ge 1$ に対し $\mathcal{B}_n := \emptyset$、$\mathcal{B} := \bigcup_{n \in \mathbb{N}} \mathcal{B}_n = \mathcal{B}_0$ と定める。各元 $\{y\} \in \mathcal{B}$ は開であり、任意の $x \in Y$ と開集合 $U \subseteq Y$（$x \in U$）に対し $\{x\} \in \mathcal{B}$ かつ $x \in \{x\} \subseteq U$ である（$Y = \emptyset$ のときは空虚に成立）。また任意の部分族 $\mathcal{A}' \subseteq \mathcal{B}_0$ に対し、$\bigcup \mathcal{A}'$ および各 $A \in \mathcal{A}'$ はすべて $Y$ の部分集合ゆえ閉集合であるから、$\operatorname{cl}_Y(\bigcup \mathcal{A}') = \bigcup \mathcal{A}' = \bigcup_{A \in \mathcal{A}'} A = \bigcup_{A \in \mathcal{A}'} \operatorname{cl}_Y(A)$ が成り立つ（$\mathcal{A}' = \emptyset$ のとき両辺 $\emptyset$）。$n \ge 1$ では $\mathcal{B}_n = \emptyset$ であり、唯一の部分族 $\emptyset$ について $\operatorname{cl}_Y(\emptyset) = \emptyset = \bigcup_{A \in \emptyset} \operatorname{cl}_Y(A)$ が成り立つ。
    よって $(Y, \tau_Y)$ は $M_1$ 空間である。以上で $\Psi_{\mathrm{sep}}^\infty \implies \Psi_{\mathrm{sep}}$ が示された。

  **(3) `[L-0397]` の下での $\Psi_{\mathrm{sep}} \implies \Phi_{\mathrm{sep}}$ の証明**
  - ステップ 3.1: `[L-0397]` の (c) を仮定する（注意：これは非形式検証済み・LLM の検証のみ・形式未着手・文献で既知の定理の書き起こしであり、主定理の証明ではない）。$(X, \tau)$ を可分かつ非 $M_1$ な `Type 0` の $M_3$ 空間と仮定する（後半の「より詳しく…」の主張を直接証明し、そこから $\Psi_{\mathrm{sep}} \implies \Phi_{\mathrm{sep}}$ を導く）。
  - ステップ 3.2: もし $X$ が性質 (P) を持つならば、`[L-0397]`(c) より $X$ は $M_1$ 空間となり仮定に反する。したがって $X$ は性質 (P) を持たない。性質 (P)（`[L-0370]`）の否定（古典論理）により、開集合 $O \subseteq X$ と点 $p \in \operatorname{cl}_X O \setminus O$ が存在して、$(O, p)$ で (P) が成り立たない。ここで `[L-0317]` の「$(O, p)$ で (P) が成り立つ」の定義文は `[L-0370]` の性質 (P) の定義における $(O, p)$ の条件と（束縛変数 $\mathcal{B}$ と $\mathcal{B}_0$ の違いを除き）字義どおり一致する。なお $p \in \operatorname{cl}_X O \setminus O$ が存在することから、$X \neq \emptyset$ かつ $O \neq \emptyset$ である（$O = \emptyset$ なら $\operatorname{cl}_X O = \emptyset$ となり矛盾）。
  - ステップ 3.3: `[L-0290]` を $M_3$ 空間 $(X, \tau)$ と開集合 $O \subseteq X$ に適用する（$\partial O := \operatorname{cl}_X O \setminus O$、閉包は $X$ でとる）。これにより、部分空間 $O$ の閉かつ離散な部分集合 $D \subseteq O$ であって次を満たすものが存在する：
    - (i) $\operatorname{cl}_X D = D \cup \partial O$、
    - (ii) $D$ の各点は部分空間 $D \cup \partial O$ の孤立点である、
    - (iii) $D$ は部分空間 $D \cup \partial O$ で稠密である。
  - ステップ 3.4: $Y := \operatorname{cl}_X D$ とおき、部分空間位相 $\tau_Y := \{U \cap Y : U \in \tau\}$ を入れる。$X$ が `Type 0` であるため、部分型としての $Y$ も `Type 0` である。ステップ 3.3(i) より集合として $Y = D \cup \partial O$ であり、したがって位相空間 $(Y, \tau_Y)$ は部分空間 $D \cup \partial O$ と一致する。また $p \in \partial O \subseteq D \cup \partial O = Y$ ゆえ $Y \neq \emptyset$ である。
  - ステップ 3.5: `[L-0317]`(1) を $M_3$ 空間 $(X, \tau)$、$(O, p)$（$O$ 開、$p \in \operatorname{cl}_X O \setminus O$、$(O, p)$ で (P) 不成立）、およびステップ 3.3 の $D$（$D \subseteq O$ は部分空間 $O$ の閉離散集合で $\operatorname{cl}_X D = D \cup (\operatorname{cl}_X O \setminus O)$）、$Y := \operatorname{cl}_X D$ に適用する。これにより $(Y, \tau_Y)$ は $M_3$ 空間であり（部分空間位相での $M_3$ 性は `[L-0005]` とも整合する）、かつ $(Y, \tau_Y)$ は $M_1$ 空間でない。
  - ステップ 3.6 ($\mathrm{Iso}(Y) = D$ および $\mathrm{Iso}(Y)$ の $Y$ での稠密性の確認):
    - $D \subseteq \mathrm{Iso}(Y)$：ステップ 3.3(ii) とステップ 3.4 の一致 $(Y, \tau_Y) = (D \cup \partial O, \tau_{D \cup \partial O})$ より、全ての $d \in D$ は $(Y, \tau_Y)$ の孤立点である。すなわち $D \subseteq \mathrm{Iso}(Y)$。
    - $\mathrm{Iso}(Y) \subseteq D$：ステップ 3.3(iii) とステップ 3.4 より $D$ は $(Y, \tau_Y)$ で稠密、すなわち $\operatorname{cl}_Y(D) = Y$ である。任意の $y \in \mathrm{Iso}(Y)$ をとると、$\{y\}$ は $y$ を含む $Y$ の開集合（$y$ の $Y$ における開近傍）である。$y \in Y = \operatorname{cl}_Y(D)$ と閉包の定義より $\{y\} \cap D \neq \emptyset$、したがって $y \in D$。ゆえに $\mathrm{Iso}(Y) \subseteq D$。
    - 以上より $\mathrm{Iso}(Y) = D$ であり、$\operatorname{cl}_Y(\mathrm{Iso}(Y)) = \operatorname{cl}_Y(D) = Y$、すなわち $\mathrm{Iso}(Y)$ は $Y$ で稠密である。
  - ステップ 3.7 (一般事実：任意の位相空間の任意の稠密部分集合は全孤立点を含む): 位相空間 $(Y, \tau_Y)$ の任意の稠密部分集合 $E \subseteq Y$（$\operatorname{cl}_Y(E) = Y$）をとる。任意の $y \in \mathrm{Iso}(Y)$ に対し、$\{y\}$ は $y$ を含む $Y$ の開集合であるから、$y \in Y = \operatorname{cl}_Y(E)$ と閉包の定義より $\{y\} \cap E \neq \emptyset$、よって $y \in E$。したがって $\mathrm{Iso}(Y) \subseteq E$。
  - ステップ 3.8 ($\mathrm{Iso}(Y)$ が高々可算であることの確認): $(X, \tau)$ は可分な $M_3$ 空間であり $Y \subseteq X$ はその部分空間であるから、`[L-0332]`(c)（`[L-0332]` の記号 $Y, A$ をそれぞれ本証明の $X, Y$ に対応させる）により $(Y, \tau_Y)$ は可分である。`[L-0332]` における「可分」の定義より、高々可算（単射 $h : E \to \mathbb{N}$ が存在）かつ $Y$ で稠密な部分集合 $E \subseteq Y$ が存在する。ステップ 3.7 より $\mathrm{Iso}(Y) \subseteq E$ であるから、単射 $h$ の $\mathrm{Iso}(Y)$ への制限 $h|_{\mathrm{Iso}(Y)} : \mathrm{Iso}(Y) \to \mathbb{N}$ は単射である。したがって $\mathrm{Iso}(Y) = D$ は高々可算である。
  - ステップ 3.9 ($\mathrm{Iso}(Y)$ が無限、したがって可算無限であることの確認): もし $D$ が有限（$D = \emptyset$ を含む）であったとすると、$(X, \tau)$ は $M_3$ 空間ゆえ $T_1$ 空間であり、全ての単元集合は $X$ で閉であるから、有限個（0 個を含む）の閉集合の和集合である $D$ は $X$ で閉である（ステップ 2.4 と同様、$|D|$ に関する帰納法）。ゆえに $\operatorname{cl}_X D = D \subseteq O$ となる。しかしステップ 3.4 より $p \in \operatorname{cl}_X D$ かつステップ 3.2 より $p \notin O$ であるから矛盾する。したがって $D = \mathrm{Iso}(Y)$ は無限である。ステップ 3.8 より $\mathrm{Iso}(Y)$ は高々可算でもあるので、ステップ 2.3 と同じ構成（整列性により単射像 $h(\mathrm{Iso}(Y)) \subseteq \mathbb{N}$ を狭義単調に枚挙）により全単射 $\mathbb{N} \to \mathrm{Iso}(Y)$ が存在し、$\mathrm{Iso}(Y) = D$ は可算無限である。
  - ステップ 3.10: ステップ 3.4〜3.9 より、$(Y, \tau_Y)$ は `Type 0` の $M_3$ 空間で、$M_1$ 空間でなく、孤立点の全体 $\mathrm{Iso}(Y) = D$ が可算無限（したがって高々可算）かつ $Y$ で稠密である。これで後半の主張が示された。
  - ステップ 3.11: ここで $\Psi_{\mathrm{sep}}$ を仮定すれば、ステップ 3.10 の $(Y, \tau_Y)$ に $\Psi_{\mathrm{sep}}$ を適用して $(Y, \tau_Y)$ が $M_1$ 空間となり、ステップ 3.5（$Y$ は非 $M_1$）と矛盾する。したがって可分かつ非 $M_1$ な `Type 0` の $M_3$ 空間は存在しない、すなわち $\Phi_{\mathrm{sep}}$ が成り立つ。よって `[L-0397]` の下で $\Psi_{\mathrm{sep}} \implies \Phi_{\mathrm{sep}}$ が成り立ち、(1)・(2) と合わせて $\Phi_{\mathrm{sep}} \iff \Psi_{\mathrm{sep}} \iff \Psi_{\mathrm{sep}}^\infty$ を得る。 $\square$

## 目標の証明（または反例）
上記の補題 `[D-L1]` が、目標の主張 (1), (2), (3) をそのまま述べ、完全に証明している。

各確認事項への対応（まとめ）：
- (1) $\Phi_{\mathrm{sep}} \implies \Psi_{\mathrm{sep}}$（無条件）：`[D-L1]`(1)。
- (2) 可算無限版 $\Psi_{\mathrm{sep}}^\infty$ との比較：`[D-L1]`(2) により無条件で $\Psi_{\mathrm{sep}} \iff \Psi_{\mathrm{sep}}^\infty$（したがって真理値に差はない）。また `[D-L1]`(3) で構成される $Y = \operatorname{cl}_X D$ の孤立点全体 $D$ も実際に可算無限である。
- (3) `[L-0397]` の下での $\Psi_{\mathrm{sep}} \implies \Phi_{\mathrm{sep}}$ および $\Phi_{\mathrm{sep}} \iff \Psi_{\mathrm{sep}}$：`[D-L1]`(3)。`[L-0397]` は非形式検証済み（LLM の検証のみ、形式は未着手）であり、文献で既知の定理の書き起こしであって主定理の証明ではない。
- 「高々可算」の明記と空・有限ケース：$X = \emptyset$ の場合はステップ 3.2 で $p \in \operatorname{cl}_X O \setminus O$ が取れない（すなわち空空間は空虚に (P) を満たすため `[L-0397]`(c) より $M_1$）ので反例仮定から排除され、$D = \emptyset$ および $D$ 有限の場合はステップ 3.9 で排除され、(1)・(2) での $Y = \emptyset$ および $I$ 有限の場合はそれぞれステップ 1.2・ステップ 2.4〜2.5 で直接処理済み。

## 自己点検
- 最も弱いステップ（上位3つ）と、それぞれの確信度
  1. **`[L-0397]`(c) の前提としての使用（ステップ 3.1・3.2）**：確信度 `0.85`。理由：非形式検証済み（LLM 検証のみ・文献書き起こし）であり、依存鎖のうち `L-0395`〜`L-0397` が形式未着手のため。本草稿自身はその証明に立ち入らず仮定として明記している。
  2. **`[L-0317]`(1) の前提・結論との照合（ステップ 3.5）**：確信度 `0.92`。理由：非形式検証済み・形式未着手であり、主張文の (1) が直前の段落の「開集合 $O$ と点 $p \in \operatorname{cl} O \setminus O$」と $Y = \operatorname{cl} D$ への部分空間位相の付与を暗黙に引き継いでいるため（ただし `[L-0290]` の条件と字義どおり一致し、部分空間位相の $M_3$ 性は形式検証済みの `[L-0005]` でも裏付けられる）。
  3. **`[L-0332]`(c) の適用（ステップ 3.8）**：確信度 `0.95`。理由：非形式検証済み・形式未着手だが、主張文の直前で「可分＝高々可算な稠密部分集合を持つ」と明記されており、変数名対応（$Y \mapsto X$, $A \mapsto Y$）も正確。なお `[D-L1]` 内部の推論（ステップ 1.1〜2.5、3.3〜3.4、3.6〜3.7、3.9〜3.11）単体には隙間が見当たらない（確信度 `0.97`）。
- 全体の確信度：`0.85`（台帳補題 `[L-0290]`、`[L-0317]`(1)、`[L-0332]`(c)、`[L-0397]`(c) の主張文を仮定した相対的推論としては `0.96` だが、形式未着手かつ LLM 検証のみの `[L-0397]` を含むため全体としては低めに `0.85` とした）。

## 行き詰まった箇所（あれば）
なし（目標の主張 (1), (2), (3) はすべて証明された）。なお、`[L-0397]` を外した状態で $\Psi_{\mathrm{sep}} \implies \Phi_{\mathrm{sep}}$ が成り立つかどうかは本草稿では調べていない。

## 探索の記録（短く）
- 当初、`[L-0317]`(1) のみで「$Y$ の孤立点が $D$ 全体である」と言いそうになったが、`[L-0317]`(1) の主張文には「孤立点が稠密」としか書かれておらず、$D$ と孤立点全体の一致は明示されていなかった。そこで `[L-0290]` の主張文の後半（「$D$ の各点は $D \cup \partial O$ の孤立点であり、$D$ は $D \cup \partial O$ で稠密」）と $Y = \operatorname{cl}_X D = D \cup \partial O$ を組み合わせて、`D ⊆ Iso(Y)` と `Iso(Y) ⊆ D` の両包含を 1 行ずつ証明し直す形に修正した。
- `D` が有限になり得るかの点検を後回しにすると $\Psi_{\mathrm{sep}}^\infty$ との関係が曖昧になるため、`X` の $T_1$ 性と $p \in \partial O \setminus O$ による排除（ステップ 3.9）と、有限稠密な孤立点集合を持つ $M_3$ 空間が有限離散ゆえ $M_1$ になる証明（ステップ 2.4〜2.5）の両方を入れた。

## 形式化メモ
- `lean/Proj/Defs.lean` で確認済みの定義：`Proj.IsM3`、`Proj.IsM1`、`Proj.IsClosurePreserving`、`Proj.IsSigmaClosurePreserving`、`Proj.IsOpenBase`、`T1Space`、`RegularSpace`、`IsOpen`、`closure`。
- 本補題 `[D-L1]` のうち (1) と (2) は台帳補題に依存せず、`Proj.IsM3` と `Proj.IsM1` の定義から直接 Lean 4 で形式化できる（(2) の「高々可算かつ無限 $\implies$ $\mathbb{N}$ との全単射」と「有限 $T_1$ 空間は離散かつ $M_1$」は初等的）。
- (3) を完全に形式化するには、現在形式未着手の `[L-0290]`、`[L-0317]`、`[L-0332]`、`[L-0397]`（および `[L-0395]`〜`L-0397`）の形式化が先に必要となる。なお、主張 (3) の相対形（`[L-0290]`, `[L-0317]`, `[L-0332]`, `[L-0397]` の主張を仮定として受け取る形）であれば、部分型 `Y : Type` の位相・孤立点の定義・稠密集合が全孤立点を含むこと・単射の制限・$T_1$ 空間で有限集合が閉集合であること、のみで非常に短く形式化できる。
- （Mathlib の個別定理名は検索していないためここでは宣言名を書かない。）
