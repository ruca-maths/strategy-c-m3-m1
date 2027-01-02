# 草稿 R47-P3
## 結果の分類
部分結果

## 目標（明示形）と SPEC との関係
次の存在命題 $(\star)$ の真偽を ZFC（`SPEC.md` §10 の `Type 0` 固定）で決定することを目標とする：
$$(\star)\quad \exists (Z, \tau_Z), (Y, \tau_Y) : \mathrm{Type\ 0},\ \exists f : Z \to Y,\ \bigl(\mathrm{Proj.IsM1}(Z) \land f\text{ は閉連続全射} \land \mathrm{Proj.IsM3}(Y) \land K_H(Y) \neq \emptyset\bigr).$$
ここで $\mathrm{Proj.IsM1}$ は `SPEC.md` §2.4、$\mathrm{Proj.IsM3}$ は `SPEC.md` §2.6、$K_H(Y) = Y \setminus A_H(Y)$ は `[L-0188]` の定義である。

SPEC の主張との関係：
- `[L-0006]`、`[L-0158]`(3)、`[L-0281]`(1) により、$(\star)$ は「$\mathrm{Proj.IsM1}$ な `Type 0` 空間 $Z$ からの閉連続全射像 $Y$ であって $\neg\mathrm{Proj.IsM1}(Y)$ を満たすものが存在する」ことと同値である（`[D-L1]`）。したがって主定理（肯定命題 $\forall X : \mathrm{Type\ 0},\ \mathrm{Proj.IsM3}(X) \to \mathrm{Proj.IsM1}(X)$）が真ならば $(\star)$ は偽である。
- 逆に $(\star)$ の否定が主定理と同値であることは文献上 `[Q-0036]`（`[T01]` Thm 5；原論文未読のため本草稿では前提に使わない）が報告している。なお、この前提がない場合、本草稿が ZFC で確定したのは $(\star)$ が偽となる広いクラスの除外定理であり、一般の $(\star)$ の真偽は未決着である。

本草稿は $(\star)$ を満たす反例の候補を排除する方向で、以下の完全証明付きの部分結果を与える：
1. 閉連続全射による **WAP 性** および **$\sigma$-閉 WAP 性** の無条件保存（`[D-L2]`, `[D-L3]`；`[L-0397]` 非依存）。
2. **除外定理 A**：非離散・非コンパクトを含む完全に任意の繊維を持つ閉連続全射 $f : Z \to Y$ において、$Z$ が `Proj.IsM3(Z)`（特に `Proj.IsM1(Z)`）であり、かつ $f(S) = Y$ を満たす部分集合 $S = \bigcup_{n \in \mathbb{N}} F_n \subseteq Z$（各 $F_n$ は $Z$ の閉部分空間で、$n$ ごとに WAP・逐次・Fréchet–Urysohn・$k$-空間・第一可算のいずれか）が存在すれば、`Proj.IsM3(Y)`（`[L-0397]` 非依存）、および `Proj.IsM1(Y)`・$K_H(Y) = \emptyset$・全閉集合の CP 開外開基保有（`[L-0436]`(2) 経由で `[L-0397]` 依存）が成り立つ（`[D-L4]`）。
3. **除外定理 B**：`Proj.IsM1(Z)` からの**開閉**連続全射像（繊維任意）は常に `Proj.IsM3(Y)` かつ `Proj.IsM1(Y)` かつ $K_H(Y) = \emptyset$ であり、一般の閉連続全射 $f : Z \to Y$ でも局所開写像域 $O_{\mathrm{open}}(f)$ は $C_{\mathrm{CP}}(Y) \subseteq A_H(Y)$ に含まれるため $K_H(Y) \subseteq Y \setminus O_{\mathrm{open}}(f)$（`[D-L5]`；`[L-0397]` 非依存）。
4. **具体候補定義域の網羅的除外**：$B \times \mathbb{N}$（および全第一可算 $M_3$ 空間）、CW ハリネズミ $W_I$（任意無限 $I$）、$W_I \times K$（任意コンパクト $T_2$ $M_3$ 空間 $K$）、$W_I \times \mathbb{R}$、$W_\omega \times W_\omega$、接着空間 $Z_{\mathrm{adj}}$、非 WAP・非逐次・非第一可算な $Y_0 = Y(\mathbb{R}, \mathbb{Q}, \mathcal{N}_{\mathbb{Q}})$、および任意 $\sigma$-閉 WAP $M_2$ 空間 $X$ 上の $Z_0(X)$（`[L-0108]`）からのすべての閉連続全射像は `Proj.IsM1` かつ $K_H = \emptyset$（`[D-L6]`）。
5. **閉かつ開な clopen 集合族縮約商の $M_0$ 保存**：$M_0$ 空間 $Z$ において互いに素な非空 clopen 集合族 $\{U_\alpha\}$ を各 1 点に潰す閉商 $q : Z \to Y$（補集合上は単元繊維）は開写像にもなり、$Y$ は再び $M_0$（特に `Proj.IsM1(Y)` かつ $K_H(Y) = \emptyset$）（`[D-L7]`；`[L-0397]` 非依存）。

## 概略（5〜10行）
まず $(\star)$ が $\mathrm{Proj.IsM1}(Z)$ からの閉連続全射像に非 $M_1$ 空間があることと同値であることを確認する（`[D-L1]`）。次に、閉連続全射 $f : Z \to Y$ の閉包公式 $\operatorname{cl}_Y(f(E)) = f(\operatorname{cl}_Z(E))$ のみから WAP 性が無条件に保存されることを 6 行で証明し（`[D-L2]`）、閉部分空間への制限により、ある可算個の閉 WAP（または逐次・Fréchet–Urysohn・$k$-空間・第一可算）部分空間列 $\{F_n\}$ が $f(\bigcup_n F_n) = Y$ を満たせば $Y$ が $\sigma$-閉 WAP となることを得る（`[D-L3]`）。これに `[L-0433]`・`[L-0436]`(2)・`[L-0281]`(1) を合わせると、繊維のコンパクト性・既約性・離散性を一切仮定せずに `Proj.IsM1(Y)` と $K_H(Y) = \emptyset$ が従う（`[D-L4]`）。さらに、閉かつ開な連続全射が $\sigma$-CP 開基を直接保存する局所版（`[D-L5]`）と、$M_0$ 空間の clopen 族縮約閉商の $M_0$ 保存（`[D-L7]`）を `[L-0397]` 非依存で証明する。これによりブリーフィングの候補定義域（$B \times \mathbb{N}$、$W_I$、$W_I \times K$、$W_I \times \mathbb{R}$、$W_\omega \times W_\omega$、$Z_{\mathrm{adj}}$、$Y_0$、$\sigma$-閉 WAP $M_2$ 空間上の $Z_0(X)$）はすべて $(\star)$ の反例源から除外され（`[D-L6]`）、残る候補は非 $\sigma$-閉 WAP かつ非開写像な閉商（例：$C_k(\mathbb{P}, \mathbb{R})$ 等の非 clopen 非離散閉族縮約、ただし連結性より $|Y| \ge 2$ で $\mathrm{Iso}(Y) = \emptyset$）へ厳密に絞り込まれる。

## 補題と証明

### D-L1
- 主張: 次の 2 命題は同値である（`Type 0` 固定）：
  - $(\star)$：$\exists (Z, \tau_Z), (Y, \tau_Y) : \mathrm{Type\ 0},\ \exists f : Z \to Y,\ (\mathrm{Proj.IsM1}(Z) \land f\text{ は閉連続全射} \land \mathrm{Proj.IsM3}(Y) \land K_H(Y) \neq \emptyset)$。
  - $(\star')$：$\exists (Z, \tau_Z), (Y, \tau_Y) : \mathrm{Type\ 0},\ \exists f : Z \to Y,\ (\mathrm{Proj.IsM1}(Z) \land f\text{ は閉連続全射} \land \neg\mathrm{Proj.IsM1}(Y))$。
  さらに、主定理（$\forall (X, \tau) : \mathrm{Type\ 0},\ \mathrm{Proj.IsM3}(X) \to \mathrm{Proj.IsM1}(X)$）が真ならば $(\star)$ は偽である。
- 依存: `[L-0006]`, `[L-0158]`, `[L-0281]`
- 証明:
  1. $(Z, \tau_Z), (Y, \tau_Y) : \mathrm{Type\ 0}$ と閉連続全射 $f : Z \to Y$ が $\mathrm{Proj.IsM1}(Z)$ を満たすとする。`[L-0006]` より $\mathrm{Proj.IsM3}(Z)$ であり、`[L-0158]`(3) より $\mathrm{Proj.IsM3}(Y)$ が自動的に成り立つ。
  2. $\mathrm{Proj.IsM3}(Y)$ の下で `[L-0281]`(1) より $\mathrm{Proj.IsM1}(Y) \iff K_H(Y) = \emptyset$ であるから、否定をとって $K_H(Y) \neq \emptyset \iff \neg\mathrm{Proj.IsM1}(Y)$ を得る。
  3. ステップ 1・2 により $(\star) \iff (\star')$ が成り立つ。
  4. 主定理を仮定すると、$(\star)$ の証人 $(Z, Y, f)$ があれば $\mathrm{Proj.IsM3}(Y)$ より $\mathrm{Proj.IsM1}(Y)$ が従い、`[L-0281]`(1) より $K_H(Y) = \emptyset$ となって $K_H(Y) \neq \emptyset$ に矛盾する。よって $(\star)$ は偽である。∎

### D-L2
- 主張: 位相空間 $(X, \tau)$ が **WAP** であるとは、`[L-0432]`・`[L-0433]` の定義の通り、$X$ で閉でない任意の部分集合 $A \subseteq X$ に対し、点 $p \in \operatorname{cl}_X(A) \setminus A$ と部分集合 $F \subseteq A$ が存在して $\operatorname{cl}_X(F) = F \cup \{p\}$ を満たすことをいう。いま $(Z, \tau_Z), (Y, \tau_Y) : \mathrm{Type\ 0}$（空空間を許す）を位相空間、$f : Z \to Y$ を閉連続全射とする。もし $(Z, \tau_Z)$ が WAP であるならば、$(Y, \tau_Y)$ も WAP である。
  （注：本補題は $T_1$ 性・`Proj.IsM3`・繊維のコンパクト性／既約性／離散性・選択公理・`[L-0397]` のいずれも使用しない。）
- 依存: なし
- 証明:
  1. $Y = \emptyset$ のとき、部分集合は $\emptyset$ のみであり閉集合であるため、$(Y, \tau_Y)$ は空に WAP である。以下 $Y \neq \emptyset$（よって $f$ の全射性より $Z \neq \emptyset$）とする。
  2. 閉包公式 $\operatorname{cl}_Y(f(E)) = f(\operatorname{cl}_Z(E))$（任意の部分集合 $E \subseteq Z$）を確認する：$f$ の閉性より $f(\operatorname{cl}_Z(E))$ は $f(E)$ を含む $Y$ の閉集合なので $\operatorname{cl}_Y(f(E)) \subseteq f(\operatorname{cl}_Z(E))$。逆に $f$ の連続性より $f^{-1}(\operatorname{cl}_Y(f(E)))$ は $E$ を含む $Z$ の閉集合なので $\operatorname{cl}_Z(E) \subseteq f^{-1}(\operatorname{cl}_Y(f(E)))$、すなわち $f(\operatorname{cl}_Z(E)) \subseteq \operatorname{cl}_Y(f(E))$。（$E = \emptyset$ でも $\emptyset = \emptyset$ で成立。）
  3. $(Y, \tau_Y)$ で閉でない任意の部分集合 $A \subseteq Y$ をとる。もし $f^{-1}(A)$ が $Z$ で閉であれば、$f$ の閉性と全射性より $A = f(f^{-1}(A))$ が $Y$ で閉となり矛盾する。したがって $f^{-1}(A)$ は $Z$ で閉でない。
  4. $(Z, \tau_Z)$ の WAP 性より、点 $z \in \operatorname{cl}_Z(f^{-1}(A)) \setminus f^{-1}(A)$ と部分集合 $E \subseteq f^{-1}(A)$ が存在して $\operatorname{cl}_Z(E) = E \cup \{z\}$ を満たす。
  5. $p := f(z) \in Y$ および $F := f(E) \subseteq Y$ とおく。$E \subseteq f^{-1}(A)$ より $F = f(E) \subseteq f(f^{-1}(A)) = A$ である。$z \notin f^{-1}(A)$ より $p = f(z) \notin A$ である。
  6. ステップ 2 を $E$ に適用すると、
     $$\operatorname{cl}_Y(F) = \operatorname{cl}_Y(f(E)) = f(\operatorname{cl}_Z(E)) = f(E \cup \{z\}) = f(E) \cup \{f(z)\} = F \cup \{p\}.$$
  7. さらに $F \subseteq A$ より $p \in \operatorname{cl}_Y(F) \subseteq \operatorname{cl}_Y(A)$ であるから、$p \notin A$ と合わせて $p \in \operatorname{cl}_Y(A) \setminus A$ を得る。よって $(Y, \tau_Y)$ は WAP である。∎

### D-L3
- 主張: $(Z, \tau_Z), (Y, \tau_Y) : \mathrm{Type\ 0}$（空空間を許す）を位相空間、$f : Z \to Y$ を閉連続全射とする。$Z$ の閉部分集合の列 $(F_n)_{n \in \mathbb{N}}$（空集合を許す）であって、(i) $f(\bigcup_{n \in \mathbb{N}} F_n) = Y$（特に $Z = \bigcup_{n \in \mathbb{N}} F_n$ の場合を含む）、かつ (ii) 各 $n \in \mathbb{N}$ について部分空間 $(F_n, \tau_{F_n})$ が WAP（`[D-L2]` の定義）であるものが存在するとする。このとき、各 $n \in \mathbb{N}$ について像 $E_n := f(F_n)$ は $Y$ の閉集合であり、部分空間 $(E_n, \tau_{E_n})$ は WAP であり、かつ $Y = \bigcup_{n \in \mathbb{N}} E_n$ が成り立つ。
- 依存: `[D-L2]`
- 証明:
  1. 仮定 (i) より $Y = f(\bigcup_{n \in \mathbb{N}} F_n) = \bigcup_{n \in \mathbb{N}} f(F_n) = \bigcup_{n \in \mathbb{N}} E_n$ である。
  2. 各 $n \in \mathbb{N}$ を固定する。$F_n$ は $Z$ で閉であり $f$ は閉写像であるから、$E_n = f(F_n)$ は $Y$ で閉である。
  3. 制限写像 $f_n := f|_{F_n} : (F_n, \tau_{F_n}) \to (E_n, \tau_{E_n})$ を考える（$F_n = \emptyset$ のときは $E_n = \emptyset$ で空写像）。
     - **全射性**：$E_n = f(F_n)$ の定義より全射である。
     - **連続性**：任意の $V \in \tau_{E_n}$ を $V = O \cap E_n$（$O \in \tau_Y$）と書くと、$f_n^{-1}(V) = \{z \in F_n : f(z) \in O \cap f(F_n)\} = f^{-1}(O) \cap F_n$ であり、$f$ の連続性より $f^{-1}(O) \in \tau_Z$ ゆえ $f_n^{-1}(V) \in \tau_{F_n}$。
     - **閉写像性**：$(F_n, \tau_{F_n})$ で閉な任意の部分集合 $C \subseteq F_n$ をとると、$F_n \setminus C = U \cap F_n$（$U \in \tau_Z$）と書けるため $C = (Z \setminus U) \cap F_n$ は $Z$ の 2 つの閉集合の交わりとして $Z$ で閉である。$f$ が閉写像なので $f(C)$ は $Y$ で閉であり、$f(C) \subseteq f(F_n) = E_n$ より $f_n(C) = f(C) = f(C) \cap E_n$ は $(E_n, \tau_{E_n})$ で閉である。
  4. $F_n, E_n$ は `Type 0` の部分型として `Type 0` であり、仮定 (ii) より $(F_n, \tau_{F_n})$ は WAP であるから、`[D-L2]` を $f_n$ に適用して $(E_n, \tau_{E_n})$ が WAP であることを得る。∎

### D-L4
- 主張: $(Z, \tau_Z), (Y, \tau_Y) : \mathrm{Type\ 0}$（空空間を許す）を位相空間、$f : Z \to Y$ を閉連続全射、`Proj.IsM3(Z)`（特に `[L-0006]` より `Proj.IsM1(Z)` の場合を含む）とする。$Z$ の閉部分集合の列 $(F_n)_{n \in \mathbb{N}}$（空集合を許す）であって、(i) $f(\bigcup_{n \in \mathbb{N}} F_n) = Y$（特に $Z = \bigcup_{n \in \mathbb{N}} F_n$ の場合を含む）、かつ (ii) 各 $n \in \mathbb{N}$ について部分空間 $(F_n, \tau_{F_n})$ が（$n$ ごとに違ってよい）次の 5 条件のいずれか 1 つを満たすものが存在するとする：
  - WAP（`[D-L2]` の定義）
  - 逐次（列閉な部分集合はすべて閉、`[L-0433]` の定義）
  - Fréchet–Urysohn（$x \in \operatorname{cl}(B)$ ならば $B$ の点列で $x$ に収束するものがある、`[L-0433]` の定義）
  - $k$-空間（すべてのコンパクト部分集合 $C$ で $A \cap C$ が $C$ で閉ならば $A$ は閉、`[L-0433]` の定義）
  - 第一可算（各点が可算開近傍基を持つ）
  このとき次が成り立つ：
  1. （`[L-0397]` 非依存）`Proj.IsM3(Y)`（`[L-0002]` より $T_3$ かつ `[L-0025]` よりパラコンパクト）であり、$Y = \bigcup_{n \in \mathbb{N}} f(F_n)$ の各 $f(F_n)$ は $Y$ の閉集合かつ WAP である。
  2. （`[L-0436]`(2) 経由で `[L-0397]` 依存）`Proj.IsM1(Y)`、$K_H(Y) = \emptyset$（`[L-0188]` の定義）、かつ $Y$ のすべての閉集合は $Y$ において CP 開外開基を持つ。
  （補足：本補題は (a) 第一可算 $\implies$ 逐次、および (b) 逐次空間の任意の商空間は逐次、という 2 事実も以下で用いるため、ここで 2 行の確認を独立に主張へ含めておく：(a) 第一可算空間 $X$ で $A \subseteq X$ が列閉かつ $x \in \operatorname{cl}_X(A)$ とすると、可算開近傍基 $\{U_k : k \in \mathbb{N}\}$ から減少列 $V_k := \bigcap_{j \le k} U_j$ を作り、可算選択公理により $a_k \in V_k \cap A$ を選べば $a_k \to x$ ゆえ $x \in A$ となり $A$ は閉である；(b) 商写像 $q : S \to T$ で $S$ が逐次かつ $A \subseteq T$ が列閉とすると、$q^{-1}(A)$ 内の任意の収束点列 $s_k \to s$ は連続性により $q(s_k) \to q(s)$ を満たし $q(s) \in A$ すなわち $s \in q^{-1}(A)$ となるため $q^{-1}(A)$ は列閉ゆえ閉、したがって商位相より $A$ は閉である。）
- 依存: `[L-0002]`, `[L-0005]`, `[L-0025]`, `[L-0158]`, `[L-0188]`, `[L-0281]`, `[L-0433]`, `[L-0436]`, `[D-L3]`
- 証明:
  1. （各 $F_n$ の WAP 性）各 $n \in \mathbb{N}$ を固定する。`Proj.IsM3(Z)` と `[L-0005]` より部分空間 $(F_n, \tau_{F_n})$ は `Type 0` の $M_3$ 空間である。$(F_n, \tau_{F_n})$ が WAP ならそのまま。逐次・Fréchet–Urysohn・$k$-空間のいずれかなら `[L-0433]` より $(F_n, \tau_{F_n})$ は WAP である。第一可算なら本補題の補足 (a)（可算選択公理 `Classical.choice` を使用）により $(F_n, \tau_{F_n})$ は逐次であり、`[L-0433]` より WAP である。
  2. （(1) の証明）`Proj.IsM3(Z)` と `[L-0158]`(3) より `Proj.IsM3(Y)`（`[L-0002]` より $T_3$ かつ `[L-0025]` よりパラコンパクト）である。ステップ 1 と `[D-L3]` より、$Y = \bigcup_{n \in \mathbb{N}} f(F_n)$ であり、各 $E_n := f(F_n)$ は $Y$ の閉集合かつ部分空間として WAP である。
  3. （(2) の証明：空空間・空集合の端点処理）まず $Y = \emptyset$ のとき、`SPEC.md` §2.1・§2.4 より $T_1$ 性・正則性・$\mathcal{B}_k := \emptyset$ による $\sigma$-CP 開基性がすべて空に成り立つため `Proj.IsM1(Y)` である。また `[L-0188]` の定義より $K_H(\emptyset) = \emptyset \setminus A_H(\emptyset) = \emptyset$ である。閉集合は $\emptyset$ のみであり、単元族 $\{\emptyset\}$ が $\emptyset$ の CP 開外開基をなす（任意の部分族は $\emptyset$ または $\{\emptyset\}$ でいずれも閉包は $\emptyset$）。
  4. 以下 $Y \neq \emptyset$ とする。$Y = \bigcup_{n \in \mathbb{N}} E_n$ より、ある $n_0 \in \mathbb{N}$ が存在して $E_{n_0} \neq \emptyset$ である。各 $n \in \mathbb{N}$ に対し、$E_n \neq \emptyset$ なら $E'_n := E_n$、$E_n = \emptyset$ なら $E'_n := E_{n_0}$ と定義する。すると $Y = \bigcup_{n \in \mathbb{N}} E'_n$ であり、すべての $n \in \mathbb{N}$ で $E'_n$ は**非空**かつ $Y$ の閉集合かつ部分空間として WAP である。
  5. `[L-0436]`(2) を非空 $M_3$ 空間 $Y$ と非空閉 WAP 列 $(E'_n)_{n \in \mathbb{N}}$ に適用すると、`Proj.IsM1(Y)` であり、かつ $Y$ のすべての閉集合は $Y$ で CP 開外開基を持つ。さらに `Proj.IsM3(Y)` と `[L-0281]`(1) より $K_H(Y) = \emptyset$ を得る。∎

（注記：`[L-0436]`(2) は `[L-0432]` を経由して `[L-0397]`（形式検証済み `FT-0054`）に依存する。また `[L-0436]` および `[L-0433]` は非形式検証済み・形式未着手である。直接引用した主張には `[L-0423]` は含まれない。なおステップ 1 の第一可算性 $\implies$ 逐次では可算選択公理 `Classical.choice` を用い、`[L-0158]`(3) 経由でも `Classical.choice` を用いる。）

### D-L5
- 主張: $(Z, \tau_Z), (Y, \tau_Y) : \mathrm{Type\ 0}$（空空間を許す）を位相空間、`Proj.IsM1(Z)`、$f : Z \to Y$ を閉連続全射とする。
  1. （大域版）もし $f$ がさらに**開写像**（任意の $U \in \tau_Z$ に対し $f(U) \in \tau_Y$）であるならば、`Proj.IsM3(Y)`、`Proj.IsM1(Y)`、および $K_H(Y) = \emptyset$（`[L-0188]`）が成り立つ。
  2. （局所版）$O_{\mathrm{open}}(f) := \{y \in Y : \exists W \in \tau_Y,\ y \in W \land f|_{f^{-1}(W)} : (f^{-1}(W), \tau_{f^{-1}(W)}) \to (W, \tau_W)\text{ は開写像}\}$ と定めると、$O_{\mathrm{open}}(f) \subseteq C_{\mathrm{CP}}(Y) \subseteq A_H(Y)$（`[L-0188]` の定義）であり、したがって $K_H(Y) \subseteq Y \setminus O_{\mathrm{open}}(f)$ が成り立つ。
  （注：本補題は `[L-0397]` に依存しない。また繊維のコンパクト性・既約性・離散性を一切仮定しない。）
- 依存: `[L-0002]`, `[L-0006]`, `[L-0158]`, `[L-0188]`, `[L-0281]`
- 証明:
  1. （(1) の証明）`[L-0006]` より `Proj.IsM3(Z)`、よって `[L-0158]`(3) より `Proj.IsM3(Y)`、さらに `[L-0002]` より $(Y, \tau_Y)$ は $T_3$ 空間である。$Z = \emptyset$ のときは全射性より $Y = \emptyset$ であり、`SPEC.md` §2.4 より $\mathcal{B}_n := \emptyset$ が $\sigma$-CP 開基を与えて `Proj.IsM1(Y)`、`[L-0281]`(1) より $K_H(Y) = \emptyset$ である。以下 $Z \neq \emptyset$（よって $Y \neq \emptyset$）とする。
  2. `Proj.IsM1(Z)` より $Z$ の $\sigma$-CP 開基 $\mathcal{B} = \bigcup_{n \in \mathbb{N}} \mathcal{B}_n$（各 $\mathcal{B}_n \subseteq \tau_Z$ は閉包保存族）をとる。各 $n \in \mathbb{N}$ に対し $\mathcal{O}_n := \{f(B) : B \in \mathcal{B}_n\}$ と定める。
  3. （開性）$f$ が開写像かつ各 $B \in \mathcal{B}_n$ が開集合ゆえ $\mathcal{O}_n \subseteq \tau_Y$。
  4. （閉包保存性）各 $n \in \mathbb{N}$ と任意の部分族 $\mathcal{O}' \subseteq \mathcal{O}_n$ をとる。$\mathcal{O}' = \emptyset$ のときは $\operatorname{cl}_Y(\emptyset) = \emptyset = \bigcup_{O \in \emptyset} \operatorname{cl}_Y(O)$ で成り立つ。$\mathcal{O}' \neq \emptyset$ のとき、選択公理（`Classical.choice`）により各 $O \in \mathcal{O}'$ に対し $O = f(B_O)$ を満たす $B_O \in \mathcal{B}_n$ を 1 つ固定する。$\mathcal{B}' := \{B_O : O \in \mathcal{O}'\} \subseteq \mathcal{B}_n$ とおくと、`[L-0158]`(1) の閉包公式と $\mathcal{B}_n$ の CP 性より、
     $$\operatorname{cl}_Y\left(\bigcup_{O \in \mathcal{O}'} O\right) = \operatorname{cl}_Y\left(f\left(\bigcup_{O \in \mathcal{O}'} B_O\right)\right) = f\left(\operatorname{cl}_Z\left(\bigcup_{B \in \mathcal{B}'} B\right)\right) = f\left(\bigcup_{B \in \mathcal{B}'} \operatorname{cl}_Z(B)\right) = \bigcup_{O \in \mathcal{O}'} f(\operatorname{cl}_Z(B_O)) = \bigcup_{O \in \mathcal{O}'} \operatorname{cl}_Y(f(B_O)) = \bigcup_{O \in \mathcal{O}'} \operatorname{cl}_Y(O).$$
     よって各 $\mathcal{O}_n$ は閉包保存族である。
  5. （開基性）任意の $y \in Y$ と $W \in \tau_Y$（$y \in W$）をとる。$f$ の全射性より $z \in Z$ で $f(z) = y$ なるものをとり、連続性より $z \in f^{-1}(W) \in \tau_Z$ となる。$\mathcal{B}$ が開基であることから、ある $n \in \mathbb{N}$ と $B \in \mathcal{B}_n$ が存在して $z \in B \subseteq f^{-1}(W)$ を満たす。よって $y = f(z) \in f(B) \in \mathcal{O}_n$ かつ $f(B) \subseteq f(f^{-1}(W)) = W$ である。
  6. 以上と $T_3$ 性より `Proj.IsM1(Y)` であり、`Proj.IsM3(Y)` と `[L-0281]`(1) より $K_H(Y) = \emptyset$ を得る。
  7. （(2) の証明）まず (1) の途中と同様に `Proj.IsM3(Y)` かつ $(Y, \tau_Y)$ は $T_3$ 空間である。任意の $y \in O_{\mathrm{open}}(f)$ をとり、$y \in W \in \tau_Y$ であって $f_W := f|_{f^{-1}(W)} : (f^{-1}(W), \tau_{f^{-1}(W)}) \to (W, \tau_W)$ が開写像となる $W$ をとる。$U := f^{-1}(W) \in \tau_Z$ とおく。
  8. （開部分空間 $U$ の `Proj.IsM1(U)` 性）任意の部分空間 $U \subseteq Z$ と任意の部分集合 $S \subseteq U$ に対して $\operatorname{cl}_U(S) = \operatorname{cl}_Z(S) \cap U$ が成り立つ（$\operatorname{cl}_Z(S) \cap U$ は $S$ を含む $U$-閉集合ゆえ $\subseteq$；逆に $U \setminus \operatorname{cl}_U(S) = V \cap U$（$V \in \tau_Z$）とおけば $Z \setminus V$ は $S$ を含む $Z$-閉集合ゆえ $\operatorname{cl}_Z(S) \cap U \subseteq (Z \setminus V) \cap U = \operatorname{cl}_U(S)$）。また $U$ の $T_1$ 性：$u \in U$ に対し $U \setminus \{u\} = (Z \setminus \{u\}) \cap U \in \tau_U$。$U$ の正則性：$u \in V \in \tau_U$ に対し $U \in \tau_Z$ ゆえ $V \in \tau_Z$ であり、`Proj.IsM1(Z)` の正則性より $u \in V' \subseteq \operatorname{cl}_Z(V') \subseteq V \subseteq U$ なる $V' \in \tau_Z$ をとれば $V' \in \tau_U$ かつ $\operatorname{cl}_U(V') = \operatorname{cl}_Z(V') \cap U \subseteq V$。よって $U$ は $T_3$。さらに $Z$ の $\sigma$-CP 開基 $\mathcal{B} = \bigcup_{n \in \mathbb{N}} \mathcal{B}_n$ に対し $\mathcal{B}_n^U := \{B \in \mathcal{B}_n : B \subseteq U\}$ とおくと、$U \in \tau_Z$ より各 $B \in \mathcal{B}_n^U$ は $B \in \tau_U$、任意の部分族 $\mathcal{A}' \subseteq \mathcal{B}_n^U$ で $\operatorname{cl}_U(\bigcup \mathcal{A}') = \operatorname{cl}_Z(\bigcup \mathcal{A}') \cap U = (\bigcup_{B \in \mathcal{A}'} \operatorname{cl}_Z(B)) \cap U = \bigcup_{B \in \mathcal{A}'} (\operatorname{cl}_Z(B) \cap U) = \bigcup_{B \in \mathcal{A}'} \operatorname{cl}_U(B)$ より CP 性、任意の $u \in V \in \tau_U$ で $V \in \tau_Z$ よりある $B \in \mathcal{B}_n$ で $u \in B \subseteq V \subseteq U$ すなわち $B \in \mathcal{B}_n^U$ となるため開基性を満たす。よって `Proj.IsM1(U)`。
  9. （$f_W : U \to W$ への (1) の適用）$f_W$ は $f$ の全射性より全射、連続写像の制限ゆえ連続、仮定より開写像である。閉写像性を確かめる：$(U, \tau_U)$ で閉な任意の部分集合 $C \subseteq U$ を $C = F \cap U$（$F$ は $Z$ で閉）と書く。$U = f^{-1}(W)$ より $f_W(C) = f(F) \cap W$ が成り立つ（$\subseteq$ は自明；逆に $w \in f(F) \cap W$ なら $z \in F$ で $f(z) = w \in W$ すなわち $z \in F \cap f^{-1}(W) = C$ かつ $f_W(z) = w$）。$f$ が閉なので $f(F)$ は $Y$ で閉、よって $f_W(C) = f(F) \cap W$ は $(W, \tau_W)$ で閉である。したがって (1) を $f_W$ に適用して `Proj.IsM3(W)` かつ `Proj.IsM1(W)` を得る。
  10. `[L-0281]`(1) より $C_{\mathrm{CP}}(W) = W$ なので $y \in C_{\mathrm{CP}}(W)$ である。$Y$ は $T_3$ かつ $W \in \tau_Y$ より $y \in W = \operatorname{int}_Y(W)$ であるから、`[L-0188]`(2) により $y \in C_{\mathrm{CP}}(Y)$ を得る。さらに `C_CP(Y)` の任意の元 $a$ について、$a$ の単一 CP 開近傍基 $\mathcal{W}(a) \subseteq \tau_Y$ はすべての $V \in \mathcal{W}(a)$ で $a \in V \subseteq \operatorname{cl}_Y(V)$ を満たし、すべての $O \in \tau_Y$（$a \in O$）にある $V \in \mathcal{W}(a)$ で $V \subseteq O$ を満たすため、`[L-0188]` の定義より $a \in A_H(Y)$ である。したがって $O_{\mathrm{open}}(f) \subseteq C_{\mathrm{CP}}(Y) \subseteq A_H(Y)$ であり、補集合をとって $K_H(Y) = Y \setminus A_H(Y) \subseteq Y \setminus O_{\mathrm{open}}(f)$ を得る。∎

### D-L6
- 主張: 次のいずれかの空間 $(Z, \tau_Z) : \mathrm{Type\ 0}$ と、任意の位相空間 $(Y, \tau_Y) : \mathrm{Type\ 0}$ および任意の閉連続全射 $f : Z \to Y$（繊維のコンパクト性・既約性・離散性を一切仮定しない）に対して、`Proj.IsM3(Y)`、`Proj.IsM1(Y)`、$K_H(Y) = \emptyset$、および $Y$ の全閉集合の CP 開外開基保有が成り立つ（したがってこれらはいずれも $(\star)$ の反例源にならない）：
  1. 任意の第一可算 $M_3$ 空間 $Z$（とくに $B \times \mathbb{N}$；ここで $B$ は `[L-0015]` の蝶ネクタイ空間、$\mathbb{N}$ は離散空間）。
  2. 任意の無限集合 $I : \mathrm{Type\ 0}$ に対する CW ハリネズミ $W_I$（`[L-0019]`）。
  3. 任意の無限集合 $I : \mathrm{Type\ 0}$ と任意のコンパクト $M_3$ 空間 $K : \mathrm{Type\ 0}$ の直積 $W_I \times K$、ならびに $W_I \times \mathbb{R}$ および $W_\omega \times W_\omega$（$\omega := \mathbb{N}$）。
  4. 接着空間 $Z_{\mathrm{adj}}$（`[L-0104]`）。
  5. 非 WAP・非逐次・非 Fréchet–Urysohn・非 $k$-空間・非第一可算な `M_1` 空間 $Y_0 := Y(\mathbb{R}, \mathbb{Q}, \mathcal{N}_{\mathbb{Q}})$（`[L-0531]`）。
  6. `[L-0108]` の構成 $Z_0(X) := (X \times \{\infty\}) \cup (X \times \mathbb{N})$。ただし $X : \mathrm{Type\ 0}$ は任意の $M_2$ 空間であって、閉部分空間の列 $(E_m)_{m \in \mathbb{N}}$（空を許す）により $X = \bigcup_{m \in \mathbb{N}} E_m$ かつ各 $(E_m, \tau_{E_m})$ が WAP・逐次・Fréchet–Urysohn・$k$-空間・第一可算のいずれかであるもの（とくに $X \in \{\mathbb{R}, B, W_I, Z_{\mathrm{adj}}, Y_0\}$ を含む）。
- 依存: `[L-0002]`, `[L-0005]`, `[L-0006]`, `[L-0015]`, `[L-0019]`, `[L-0100]`, `[L-0104]`, `[L-0108]`, `[L-0146]`, `[L-0150]`, `[L-0157]`, `[L-0453]`, `[L-0530]`, `[L-0531]`, `[D-L4]`
- 証明:
  いずれの場合も $Z$ が `Proj.IsM3(Z)` であり、かつ `[D-L4]` の仮定 (i)(ii) を満たす閉部分空間列 $(F_n)_{n \in \mathbb{N}}$（$Z = \bigcup_{n \in \mathbb{N}} F_n$）を持つことを示し、`[D-L4]`(1)(2) を適用する。なお 2 つの第一可算空間 $X_1, X_2$ の直積は第一可算である（各 $x_i$ の可算開近傍基 $\mathcal{U}_i$ に対し $\{U_1 \times U_2 : U_1 \in \mathcal{U}_1, U_2 \in \mathcal{U}_2\}$ は可算開近傍基をなす）。

  1. （場合 1）定数列 $F_n := Z$ で `[D-L4]` を適用する。特に $B \times \mathbb{N}$ については、`[L-0015]`(a)(b) より $B$ は第一可算かつ `Proj.IsM3(B)`、$\mathbb{N}$ は離散距離（$d(a, b) = 0$ if $a = b$, $1$ if $a \neq b$；開球 $B_d(a, 1/2) = \{a\}$ より離散位相を誘導し第一可算）により `[L-0100]` から `Proj.IsM3(ℕ)`、よって `[L-0453]` より `Proj.IsM3(B × ℕ)` かつ $B \times \mathbb{N}$ は第一可算である。

  2. （場合 2：$W_I$）`[L-0019]`(2) より `Proj.IsM3(W_I)`。$W_I$ が Fréchet–Urysohn であることを示す。$A \subseteq W_I$ と $p \in \operatorname{cl}_{W_I}(A)$ をとる。
     - $p = (\alpha, t)$（$\alpha \in I, t \in (0, 1]$）のとき：各 $n \in \mathbb{N}$ で $V_n := \{\alpha\} \times ((t - \frac{1}{n+1}, t + \frac{1}{n+1}) \cap (0, 1])$ は `[L-0019]` の位相定義より $p$ を含む開集合ゆえ可算選択公理（`Classical.choice`）で $a_n \in V_n \cap A$ を選ぶ。任意の $O \in \tau_{W_I}$（$p \in O$）で $O_\alpha$ が $(0, 1]$ で開よりある $N \in \mathbb{N}$ で $(t - \frac{1}{N+1}, t + \frac{1}{N+1}) \cap (0, 1] \subseteq O_\alpha$ となり、全 $n \ge N$ で $a_n \in V_n \subseteq O$ すなわち $a_n \to p$。
     - $p = 0$ かつ $0 \in A$ のとき：定数列 $a_n := 0 \in A$ が $0$ に収束する。
     - $p = 0$ かつ $0 \notin A$ のとき：もし全 $\alpha \in I$ に対しある $r_\alpha \in (0, 1]$ で $(0, r_\alpha) \cap A_\alpha = \emptyset$（ここで $A_\alpha := \{t \in (0, 1] : (\alpha, t) \in A\}$）ならば、$U := \{0\} \cup \bigcup_{\alpha \in I} (\{\alpha\} \times (0, r_\alpha))$ は `[L-0019]` より $0$ の開近傍であり $U \cap A = \emptyset$ となって $0 \in \operatorname{cl}_{W_I}(A)$ に矛盾する。よってある $\alpha_0 \in I$ が存在して全 $n \in \mathbb{N}$ で $(0, \frac{1}{n+1}) \cap A_{\alpha_0} \neq \emptyset$ である。可算選択公理で $t_n \in (0, \frac{1}{n+1}) \cap A_{\alpha_0}$ をとり $a_n := (\alpha_0, t_n) \in A$ とおけば、任意の $O \in \tau_{W_I}$（$0 \in O$）に対し `[L-0019]` よりある $r_{\alpha_0} \in (0, 1]$ で $(0, r_{\alpha_0}) \subseteq O_{\alpha_0}$、$\frac{1}{N+1} \le r_{\alpha_0}$ なる $N$ をとれば全 $n \ge N$ で $t_n < \frac{1}{n+1} \le r_{\alpha_0}$ すなわち $a_n \in O$ となり $a_n \to 0$。
     以上より $W_I$ は Fréchet–Urysohn なので、定数列 $F_n := W_I$ で `[D-L4]` を適用する。

  3. （場合 3：$W_I \times K$、$W_I \times \mathbb{R}$、$W_\omega \times W_\omega$）
     - まず $S := I \times [0, 1]$（$I$ は離散、$[0, 1]$ は通常 Euclid 位相）に距離 $d_S((\alpha, t), (\beta, s)) := |t - s|$（$\alpha = \beta$）、$1$（$\alpha \neq \beta$）を入れる。$|t - s| \le 1$ より三角不等式が成立し、$\varepsilon \in (0, 1)$ で開球 $B_{d_S}((\alpha, t), \varepsilon) = \{\alpha\} \times ((t - \varepsilon, t + \varepsilon) \cap [0, 1])$ が直積位相を誘導するため $S$ は距離空間（特に第一可算）。写像 $q : S \to W_I$ を $q(\alpha, 0) := 0$、$q(\alpha, t) := (\alpha, t)$（$t \in (0, 1]$）と定めると $q$ は全射であり、任意の $U \subseteq W_I$ に対し $q^{-1}(U) \in \tau_S \iff (\forall \alpha \in I,\ \{t \in [0, 1] : (\alpha, t) \in q^{-1}(U)\}\text{ が } [0, 1]\text{ で開}) \iff U \in \tau_{W_I}$（`[L-0019]` の定義）ゆえ $q$ は商写像である。
     - $W_I \times K$（$K$ はコンパクト $M_3$）：$K = \emptyset$ のときは $W_I \times K = \emptyset$ で自明（`F_n := ∅`）。$K \neq \emptyset$ とする。`[L-0157]`(1) より $K$ は距離化可能（よって $T_2$ かつ第一可算）であり、`[L-0019]`(2) と `[L-0453]` より `Proj.IsM3(W_I × K)`。`[L-0150]`(2)(a) より $q \times \mathrm{id}_K : S \times K \to W_I \times K$ は商写像である。$S \times K$ は第一可算ゆえ `[D-L4]` 補足 (a) より逐次であり、`[D-L4]` 補足 (b) より $W_I \times K$ も逐次である。よって定数列 $F_n := W_I \times K$ で `[D-L4]` を適用する。
     - $W_I \times \mathbb{R}$：`[L-0019]`(2)、`[L-0100]`、`[L-0453]` より `Proj.IsM3(W_I × ℝ)`。全単射 $\varphi : \mathbb{N} \to \mathbb{Z}$ を固定し $F_n := W_I \times [\varphi(n), \varphi(n) + 1]$ とおく。各 $[\varphi(n), \varphi(n) + 1]$ は $\mathbb{R}$ の閉集合なので $F_n$ は $W_I \times \mathbb{R}$ の閉集合であり、$(U \times V) \cap F_n = U \times (V \cap [\varphi(n), \varphi(n) + 1])$ より部分空間位相は直積位相と一致し、$[\varphi(n), \varphi(n) + 1]$ はコンパクト距離空間（よって `[L-0100]` より $M_3$）であるから直前の結果より各 $F_n$ は逐次である。また $\mathbb{R} = \bigcup_{k \in \mathbb{Z}} [k, k + 1]$ より $W_I \times \mathbb{R} = \bigcup_{n \in \mathbb{N}} F_n$。よって `[D-L4]` を適用する。
     - $W_\omega \times W_\omega$：`[L-0019]`(2) と `[L-0453]` より `Proj.IsM3(W_ω × W_ω)`。各 $k \in \mathbb{N}$ に対し $S_k := \{0\} \cup (\{k\} \times (0, 1]) \subseteq W_\omega$ は補集合 $\bigcup_{j \neq k} (\{j\} \times (0, 1])$ が `[L-0019]` より開なので閉であり、写像 $\phi_k : [0, 1] \to S_k$（$\phi_k(0) := 0, \phi_k(t) := (k, t)$ for $t > 0$）は位相同型である（連続性：$U \in \tau_{W_\omega}$ で $\phi_k^{-1}(U \cap S_k)$ は $U_k$ または $\{0\} \cup U_k$（$(0, r_k) \subseteq U_k$）ゆえ $[0, 1]$ で開；開性：$V \subseteq [0, 1]$ 開で $0 \notin V$ なら $\widetilde{V} := \phi_k(V)$、$0 \in V$ なら $\widetilde{V} := \phi_k(V) \cup \bigcup_{j \neq k} (\{j\} \times (0, 1])$ とおくと $\widetilde{V} \in \tau_{W_\omega}$ かつ $\widetilde{V} \cap S_k = \phi_k(V)$）。全単射 $\psi : \mathbb{N} \to \mathbb{N} \times \mathbb{N}$ を固定し、$\psi(n) = (k, m)$ に対し $F_n := S_k \times S_m$ とおくと、各 $F_n$ は $W_\omega \times W_\omega$ の閉集合（補集合 $((W_\omega \setminus S_k) \times W_\omega) \cup (W_\omega \times (W_\omega \setminus S_m))$ が開）、$[0, 1]^2$ と同相（よって第一可算）、かつ $\bigcup_{n \in \mathbb{N}} F_n = W_\omega \times W_\omega$ である。よって `[D-L4]` を適用する。

  4. （場合 4：$Z_{\mathrm{adj}}$）`[L-0104]`(1) より `Proj.IsM3(Z_{\mathrm{adj}})`。`[L-0104]` の定義の通り $Z_{\mathrm{adj}}$ は商写像 $q : M \sqcup \mathbb{R} \to Z_{\mathrm{adj}}$ の像であり、$M = (\mathbb{R} \setminus \mathbb{Q}) \times [0, 1]$ と $\mathbb{R}$ はともに距離空間（第一可算）なので、非交和 $M \sqcup \mathbb{R}$（2 成分がともに開でそれぞれ $M, \mathbb{R}$ に同相）も第一可算である。したがって `[D-L4]` 補足 (a) より $M \sqcup \mathbb{R}$ は逐次、`[D-L4]` 補足 (b) より $Z_{\mathrm{adj}}$ は逐次である。定数列 $F_n := Z_{\mathrm{adj}}$ で `[D-L4]` を適用する。

  5. （場合 5：$Y_0 = Y(\mathbb{R}, \mathbb{Q}, \mathcal{N}_{\mathbb{Q}})$）`[L-0531]`(1) より `Proj.IsM3(Y_0)`（`[L-0002]` より $T_1$）、かつ $Y_0 = (\mathbb{R} \times \{0\}) \cup (\mathbb{Q} \times \{1\})$（`[L-0530]` の定義）。$\mathbb{Q} \times \{1\} = \bigcup_{q \in \mathbb{Q}} \{(q, 1)\}$ は `[L-0530]`(2) より孤立点（開単元集合）の和ゆえ開なので、$F_0 := \mathbb{R} \times \{0\}$ は $Y_0$ で閉である。さらに $\iota : \mathbb{R} \to F_0, \iota(x) := (x, 0)$ は位相同型である（全単射；任意の $U \in \tau_{\mathbb{R}}$ で `[L-0530]`(0) の $\emptyset \in \mathcal{N}_{\mathbb{Q}}$ より $W(U, \emptyset) \in \tau_{Y_0}$ かつ $W(U, \emptyset) \cap F_0 = \iota(U)$ ゆえ開写像；逆に任意の $O \in \tau_{Y_0}$ と $x \in \iota^{-1}(O \cap F_0)$ に対し `[L-0530]` の $\tau_Y$ 定義より $x \in U \in \tau_{\mathbb{R}}, N \in \mathcal{N}_{\mathbb{Q}}$ で $W(U, N) \subseteq O$ すなわち $U \subseteq \iota^{-1}(O \cap F_0)$ ゆえ連続）。$\mathbb{R}$ は Euclid 距離で第一可算なので $F_0$ は第一可算である。$\mathbb{Q}$ の全単射列挙 $k \mapsto q_k$（$k \in \mathbb{N}$）を固定し $F_{k+1} := \{(q_k, 1)\}$ とおくと、$Y_0$ の $T_1$ 性より各 $F_{k+1}$ は閉、かつ 1 点空間として第一可算（$\{\{(q_k, 1)\}\}$ が可算開近傍基）である。$Y_0 = \bigcup_{n \in \mathbb{N}} F_n$ より `[D-L4]` を適用する。

  6. （場合 6：$Z_0(X)$）`[L-0108]`(2) と `[L-0006]` より `Proj.IsM3(Z_0(X))`。$X = \emptyset$ なら $Z_0(X) = \emptyset$ であり、`F_n := ∅` で `[D-L4]` を適用する。以下 $X \neq \emptyset$ とする。`[L-0108]`(1) より $F := X \times \{\infty\}$ は $Z_0(X)$ の閉集合であり、$\iota : X \to F, \iota(x) := (x, \infty)$ は位相同型である。よって各 $m \in \mathbb{N}$ で $E_m \times \{\infty\} = \iota(E_m)$ は $F$ の閉集合（従って $Z_0(X)$ の閉集合）であり、部分空間として $(E_m, \tau_{E_m})$ と同相であるため仮定の 5 条件の対応するものを満たす。また各 $k \in \mathbb{N}$ に対し、補集合 $Z_0(X) \setminus (X \times \{k\}) = (X \times \{\infty\}) \cup \bigcup_{j \neq k} (X \times \{j\})$ は各 $(x, \infty)$ の基本近傍 $W(X, k+1)$ および各 $(y, j)$（$j \neq k$）の単元近傍 $\{(y, j)\}$ を含むため `[L-0108]` の定義より開集合であり、よって $X \times \{k\}$ は $Z_0(X)$ で閉集合である。さらに `[L-0108]`(1) より全 $(y, k)$ が孤立点なので $X \times \{k\}$ は離散空間（従って第一可算）である。$F_{2m} := E_m \times \{\infty\}$、$F_{2k+1} := X \times \{k\}$（$m, k \in \mathbb{N}$）と交互配列すれば $Z_0(X) = \bigcup_{n \in \mathbb{N}} F_n$ であり、`[D-L4]` を適用する。最後に、$X \in \{\mathbb{R}, B, W_I, Z_{\mathrm{adj}}, Y_0\}$ の各々は `Proj.IsM3(X)`（`[L-0100]`, `[L-0015]`(b), `[L-0019]`(2), `[L-0104]`(1), `[L-0531]`(1)）なので `[L-0146]` より $M_2$ 空間であり、かつ上の場合 1・2・4・5 の通り上記の閉分解 $(E_m)_{m \in \mathbb{N}}$ を持つ。∎

### D-L7
- 主張: $(Z, \tau_Z) : \mathrm{Type\ 0}$（空空間を許す）を **$M_0$ 空間**（`T_3` 空間であって、clopen 集合のみからなる $\sigma$-CP 開基 $\mathcal{B} = \bigcup_{n \in \mathbb{N}} \mathcal{B}_n$ を持つ空間）とする。$\{U_\alpha\}_{\alpha \in A}$（$A : \mathrm{Type\ 0}$、空集合を許す）を $Z$ の互いに素な非空 **clopen** 集合族とし、$R := Z \setminus \bigcup_{\alpha \in A} U_\alpha$ とおく。各 $U_\alpha$ を相異なる新点 $d_\alpha \notin R$ へ潰し $R$ 上は恒等となる台集合 $Y := R \cup \{d_\alpha : \alpha \in A\}$ 上の全射 $q : Z \to Y$ に商位相 $\tau_Y := \{W \subseteq Y : q^{-1}(W) \in \tau_Z\}$ を入れる。もし $q$ が**閉写像**であるならば、$q$ は開閉連続全射であり、$(Y, \tau_Y)$ は再び **$M_0$ 空間**（特に `Proj.IsM3(Y)`、`Proj.IsM1(Y)`、かつ $K_H(Y) = \emptyset$）である。
  （注：本補題は `[L-0397]` に依存しない。また $\{U_\alpha\}_{\alpha \in A}$ は非離散・非コンパクト・非可算を許す。）
- 依存: `[L-0002]`, `[L-0006]`, `[L-0035]`, `[L-0158]`, `[L-0281]`
- 証明:
  1. $Z = \emptyset$ のときは $A = \emptyset, R = \emptyset, Y = \emptyset$ であり、空写像は開閉連続全射、空基 $\mathcal{B}_n := \emptyset$ により $Y$ は $M_0$ 空間（かつ `Proj.IsM3(Y)`、`Proj.IsM1(Y)`、$K_H(Y) = \emptyset$）である。以下 $Z \neq \emptyset$（よって $Y \neq \emptyset$）とする。
  2. （`Proj.IsM1(Z)`・`Proj.IsM3(Y)`・開写像性）$M_0$ の定義より `Proj.IsM1(Z)` であるから、`[L-0006]` より `Proj.IsM3(Z)`。$q$ は仮定より閉写像、商位相の定義より連続、かつ全射なので `[L-0158]`(3) より `Proj.IsM3(Y)`、さらに `[L-0002]` より $(Y, \tau_Y)$ は $T_3$ 空間（特に $T_1$）。また任意の $V \in \tau_Z$ に対し $q^{-1}(q(V)) = V \cup \bigcup \{U_\alpha : \alpha \in A,\ U_\alpha \cap V \neq \emptyset\}$ は開集合の和ゆえ $\tau_Z$ に属し、商位相の定義より $q(V) \in \tau_Y$。したがって $q$ は開写像でもある（特に各 $\alpha \in A$ で $\{d_\alpha\} = q(U_\alpha) \in \tau_Y$ は clopen）。
  3. （飽和核の clopen 性）各 $n \in \mathbb{N}$ に対し $\mathcal{O}_n := \{q^\#(B) : B \in \mathcal{B}_n\}$ とおく（$q^\#(B) := Y \setminus q(Z \setminus B) = \{y \in Y : q^{-1}(\{y\}) \subseteq B\}$）。`[L-0158]`(1) より $q^\#(B) \in \tau_Y$ である。$q^\#(B)$ が閉集合でもあることを示すため、$Z \setminus q^{-1}(q^\#(B))$ が開集合であることを確かめる。任意の $z \in Z \setminus q^{-1}(q^\#(B))$（すなわち $q^{-1}(\{q(z)\}) \not\subseteq B$）をとる：
     - $z \in Z \setminus B$ のとき：$B$ が閉ゆえ $Z \setminus B \in \tau_Z$ であり、任意の $w \in Z \setminus B$ は $w \in q^{-1}(\{q(w)\}) \setminus B$ より $w \in Z \setminus q^{-1}(q^\#(B))$。
     - $z \in B$ のとき：$q^{-1}(\{q(z)\}) \not\subseteq B$ より $q^{-1}(\{q(z)\}) \neq \{z\}$、よってある $\alpha_0 \in A$ で $z \in U_{\alpha_0}$ かつ $U_{\alpha_0} \not\subseteq B$。$U_{\alpha_0} \in \tau_Z$ であり、任意の $w \in U_{\alpha_0}$ は $q^{-1}(\{q(w)\}) = U_{\alpha_0} \not\subseteq B$ より $w \in Z \setminus q^{-1}(q^\#(B))$。
     よって $q^{-1}(q^\#(B))$ は $Z$ で閉であり、$q$ が閉全射ゆえ $q^\#(B) = q(q^{-1}(q^\#(B)))$ は $Y$ で閉、したがって clopen である。
  4. （$\mathcal{O}_n$ の CP 性）各 $n \in \mathbb{N}$ と任意の部分族 $\mathcal{O}' \subseteq \mathcal{O}_n$ をとる。$\mathcal{O}' = \emptyset$ なら自明。$\mathcal{O}' \neq \emptyset$ とし、選択公理（`Classical.choice`）で各 $O \in \mathcal{O}'$ に対し $O = q^\#(B_O)$ なる $B_O \in \mathcal{B}_n$ を固定する。任意の $y \in \operatorname{cl}_Y(\bigcup_{O \in \mathcal{O}'} O)$ をとる。
     - $y = d_\alpha$（$\alpha \in A$）のとき：$\{d_\alpha\} \in \tau_Y$ が $y$ を含むため $\{d_\alpha\} \cap \bigcup_{O \in \mathcal{O}'} O \neq \emptyset$、すなわちある $O_0 \in \mathcal{O}'$ で $y \in O_0 = \operatorname{cl}_Y(O_0)$。
     - $y \in R$ のとき：$q^{-1}(\{y\}) = \{y\}$（$y \in R$）である。`[L-0158]`(1) より $y \in \operatorname{cl}_Y(\bigcup_{O \in \mathcal{O}'} O) = q(\operatorname{cl}_Z(\bigcup_{O \in \mathcal{O}'} q^{-1}(O))) \subseteq q(\operatorname{cl}_Z(\bigcup_{O \in \mathcal{O}'} B_O))$。$q^{-1}(\{y\}) = \{y\}$ ゆえ $y \in \operatorname{cl}_Z(\bigcup_{O \in \mathcal{O}'} B_O)$ であり、$\mathcal{B}_n$ の CP 性と各 $B_O$ の閉性から $\operatorname{cl}_Z(\bigcup_{O \in \mathcal{O}'} B_O) = \bigcup_{O \in \mathcal{O}'} \operatorname{cl}_Z(B_O) = \bigcup_{O \in \mathcal{O}'} B_O$。よってある $O_0 \in \mathcal{O}'$ で $y \in B_{O_0}$、したがって $q^{-1}(\{y\}) = \{y\} \subseteq B_{O_0}$ すなわち $y \in q^\#(B_{O_0}) = O_0 = \operatorname{cl}_Y(O_0)$。
     以上より各 $\mathcal{O}_n$ は clopen CP 族である。
  5. （孤立点の $\sigma$-CP clopen 族）`Proj.IsM3(Y)` と `[L-0035]` より $Y$ の $\sigma$-離散閉ネットワーク $\mathcal{N} = \bigcup_{r \in \mathbb{N}} \mathcal{N}_r$ をとる。各 $r \in \mathbb{N}$ に対し $\mathcal{O}_{\mathrm{iso}, r} := \{\{d_\alpha\} : \alpha \in A,\ \{d_\alpha\} \in \mathcal{N}_r\}$ とおく。各元はステップ 2 より clopen である。任意の部分族 $\mathcal{A}' \subseteq \mathcal{O}_{\mathrm{iso}, r}$ と $y \in \operatorname{cl}_Y(\bigcup \mathcal{A}')$ をとると、$\mathcal{N}_r$ の離散性より $O_y \in \tau_Y$（$y \in O_y$）で $\{D \in \mathcal{N}_r : O_y \cap D \neq \emptyset\}$ の濃度が $\le 1$ となるものが存在し、$O_y \cap \bigcup \mathcal{A}' \neq \emptyset$ より一意な $D_0 \in \mathcal{A}'$ のみが $O_y$ と交わるため、任意の $y \in V \in \tau_Y$ で $V \cap O_y \cap D_0 = V \cap O_y \cap \bigcup \mathcal{A}' \neq \emptyset$ すなわち $y \in \operatorname{cl}_Y(D_0)$。よって各 $\mathcal{O}_{\mathrm{iso}, r}$ は clopen CP 族である。また各 $\alpha \in A$ に対し $d_\alpha \in \{d_\alpha\} \in \tau_Y$ とネットワーク性よりある $r \in \mathbb{N}$ と $D \in \mathcal{N}_r$ で $d_\alpha \in D \subseteq \{d_\alpha\}$ すなわち $\{d_\alpha\} = D \in \mathcal{O}_{\mathrm{iso}, r}$ である。
  6. （開基性と結論）交互配列 $\mathcal{V}_{2n} := \mathcal{O}_n$、$\mathcal{V}_{2r+1} := \mathcal{O}_{\mathrm{iso}, r}$ により $\mathcal{V} := \bigcup_{k \in \mathbb{N}} \mathcal{V}_k$ は clopen $\sigma$-CP 族である。任意の $y \in W \in \tau_Y$ に対し、$y = d_\alpha$ ならステップ 5 の $\{d_\alpha\} \in \mathcal{O}_{\mathrm{iso}, r}$ が $y \in \{d_\alpha\} \subseteq W$ を満たす。$y \in R$ なら $y \in q^{-1}(W) \in \tau_Z$ よりある $n \in \mathbb{N}$ と $B \in \mathcal{B}_n$ で $y \in B \subseteq q^{-1}(W)$ がとれ、$q^{-1}(\{y\}) = \{y\} \subseteq B$ より $y \in q^\#(B) \in \mathcal{O}_n$、かつ `[L-0158]`(1) の単調性と $q$ の全射性より $q^\#(B) \subseteq q^\#(q^{-1}(W)) = W$ を満たす。よって $Y$ は $M_0$ 空間（特に `Proj.IsM1(Y)`、`Proj.IsM3(Y)`、および `[L-0281]`(1) より $K_H(Y) = \emptyset$）である。∎

## 目標の証明（または反例）
本草稿は部分結果（除外定理）を与える。目標 $(\star)$ 全体の真偽は未決着である。

1. `[D-L1]` により、$(\star)$ は「$\mathrm{Proj.IsM1}(Z)$ なる `Type 0` 空間 $Z$ からの閉連続全射像 $Y$ が $\neg\mathrm{Proj.IsM1}(Y)$ となる例の存在」$(\star')$ と同値である。
2. `[D-L2]`・`[D-L3]`・`[D-L4]` により、$Z$ が `Proj.IsM3(Z)`（特に `Proj.IsM1(Z)`）であり、かつ $f(\bigcup_{n \in \mathbb{N}} F_n) = Y$ を満たす閉部分空間列 $(F_n)_{n \in \mathbb{N}}$（各 $F_n$ は WAP・逐次・Fréchet–Urysohn・$k$-空間・第一可算のいずれか）を持つすべての閉連続全射 $f : Z \to Y$（非離散・非コンパクトな繊維を任意に許す）に対して、`Proj.IsM3(Y)`、`Proj.IsM1(Y)`、および $K_H(Y) = \emptyset$ が成り立つため、$(\star)$ の証人とはなり得ない。
3. `[D-L5]` により、`Proj.IsM1(Z)` からのすべての閉かつ開な連続全射 $f : Z \to Y$ に対して `Proj.IsM3(Y)`、`Proj.IsM1(Y)`、および $K_H(Y) = \emptyset$ が成り立つ（さらに一般の閉連続全射でも $K_H(Y) \subseteq Y \setminus O_{\mathrm{open}}(f)$）。また `[D-L7]` により、$M_0$ 空間の互いに素な非空 clopen 集合族を各 1 点に潰す閉商（補集合上は単元繊維）は $M_0$ 空間（特に `Proj.IsM1` かつ $K_H = \emptyset$）になる。
4. `[D-L6]` により、ブリーフィングに列挙された非距離化可能・非第一可算の具体候補定義域 $B \times \mathbb{N}$、$W_I$（任意無限 $I$）、$W_I \times K$（任意コンパクト $M_3$ 空間 $K$）、$W_I \times \mathbb{R}$、$W_\omega \times W_\omega$、$Z_{\mathrm{adj}}$、$Y_0 = Y(\mathbb{R}, \mathbb{Q}, \mathcal{N}_{\mathbb{Q}})$、および任意 $\sigma$-閉 WAP $M_2$ 空間 $X$ 上の $Z_0(X)$（`[L-0108]`）は、いずれも任意の閉連続全射 $f : Z \to Y$ について `Proj.IsM1(Y)` かつ $K_H(Y) = \emptyset$ を満たし、$(\star)$ から除外される。
5. **残った主張（$(\star)$ が成り立つために同時に満たされねばならない条件）**：$(\star)$ の証人 $(Z, Y, f)$ が存在するとすれば、
   - (R1) $Z$ は `Proj.IsM1(Z)` かつ $f(\bigcup_{n \in \mathbb{N}} F_n) = Y$ を満たすいかなる可算閉部分空間列 $(F_n)_{n \in \mathbb{N}}$（各 $F_n$ が WAP・逐次・Fréchet–Urysohn・$k$-空間・第一可算のいずれか）も持たない（特に $Z$ 自身は $\sigma$-閉 WAP ではない）；
   - (R2) $f$ は開写像でなく、より強く $Y \setminus O_{\mathrm{open}}(f) \neq \emptyset$ を満たす（とくに $Z$ の互いに素な非空 clopen 族だけを各 1 点に潰す閉商ではない）；
   - (R3) さらに $\neg\Psi$（$Y$ の孤立点全体 $\mathrm{Iso}(Y)$ が稠密）も同時に要求する場合、$|Y| \ge 2$ の下で $Z$ は連結でない（連結なら $y \in \mathrm{Iso}(Y)$ に対する clopen 原像 $f^{-1}(\{y\})$ が $Z$ 全体となり $|Y| = 1$ に退化する。たとえば $C_k(\mathbb{P}, \mathbb{R})$ は連続道 $t \mapsto t g$ により弧状連結・連結である：任意のコンパクト $K \subseteq \mathbb{P}$ で $K = \emptyset$ なら自明、$K \neq \emptyset$ なら $M := \sup_{x \in K} |g(x)| < \infty$ により $|t - s| < \varepsilon / (M + 1)$ で $\sup_{x \in K} |t g(x) - s g(x)| < \varepsilon$）。

退化確認（挙げた具体空間について）：
- $B \times \mathbb{N}$：非距離化可能（`[L-0015]`(d) の $B$ を閉部分空間として含む）・無限（退化しないことを確かめた）。
- $W_I$（$I$ 無限）：非第一可算・連結・無限（`[L-0019]`(1)、退化しないことを確かめた）。
- $Z_{\mathrm{adj}}$：非第一可算・非 Fréchet–Urysohn・非 $M_0$・非 Lašnev（`[L-0104]`(2)、退化しないことを確かめた）。
- $Y_0$：非可算・非離散・非 WAP・非逐次・非 Fréchet–Urysohn・非 $k$-空間・非第一可算（`[L-0531]`(1)(3)、退化しないことを確かめた）。
- $Z_0(X)$（$X$ 非空非離散）：疎閉 $F \cong X$ と孤立点補空間 $X \times \mathbb{N}$ を持つ（`[L-0108]`(1)、退化しないことを確かめた）。

## 行き詰まった箇所（あれば）
1. **目標 $(\star)$ の完全決定（特に $C_k(\mathbb{P}, \mathbb{R})$ 等の非 $\sigma$-閉 WAP $M_1$ 空間からの非開な閉連続全射）**：
   - なぜ行き詰まったか：`[D-L4]` の方法は定義域に可算閉 WAP 被覆を要求し、`[D-L5]` の方法は写像の開性を要求する。$Z = C_k(\mathbb{P}, \mathbb{R})$ や $Z = W_I \times W_I$（非可算 $I$）は $\sigma$-閉 WAP であるかどうかも、またそれらの中に非自明に非離散集積する非コンパクト閉繊維族 $\{M_\alpha\}$ を作って閉連続全射 $f : Z \to Y$ の $K_H(Y) \neq \emptyset$ を示せるかどうかも、本草稿の方法では示せなかった（止まった段は `[D-L4]` の仮定 (ii) および `[D-L5]` の開性仮定）。
   - 必要だが示せなかった主張（自己完結形）：
     - 肯定側突破口の例：「$Z$ が `Proj.IsM1(Z)`、$f : Z \to Y$ が閉連続全射、$Y$ が `Proj.IsM3(Y)` のとき、各繊維 $f^{-1}(\{y\})$ が飽和な $\sigma$-CP 開外開基を持たない場合でも $y \in A_H(Y)$（または $K_H(Y) = \emptyset$）となるか」（とくに $Y = Z \cup_g (\omega + 1)$ のような最も単純な非離散閉繊維族縮約において、$M_\infty$ が $\sigma$-CP 開外開基を持てば $p_\infty$ が $\sigma$-CP 開近傍基を持つか否かは、逐次縮小の無限後退 $m_0 < m_1 < \dots$ を止められず未決着）。
     - 否定側突破口の例：「非 $\sigma$-閉 WAP な具体的 `Proj.IsM1` 空間 $Z$（例：$C_k(\mathbb{P}, \mathbb{R})$ や非可算 $I$ に対する $W_I \times W_I$）と、互いに素な閉集合族 $\{M_\alpha\}$ であって商写像 $q : Z \to Z / \{M_\alpha\}$ が閉写像かつ非開写像となり、ある $y \in Z / \{M_\alpha\}$ で $y \in K_H(Z / \{M_\alpha\})$ が成り立つ構成」。

## 探索の記録（短く）
- **試して捨てた方法 1（$Y = Z \cup_g (\omega + 1)$ において $M_\infty$ の $\sigma$-CP 開外開基のみから $p_\infty$ の $\sigma$-CP 開近傍基を出す試み）**：$M_\infty \subseteq U \subseteq q_Z^{-1}(W)$ をとると $g$ の閉性から $M_n \subseteq U$（$n \ge m_0$）は従うが、$U$ が有限個の $M_0, \dots, M_{m_0 - 1}$ と部分的に交わり得る。$W' := W \setminus \{p_0, \dots, p_{m_0 - 1}\}$ に縮めて新しい $U_1$ をとり直しても $M_n \subseteq U_1$ は $n \ge m_1$（$m_1 > m_0$ になり得る）までしか保証されず、飽和化のための無限後退が止まらなかったため捨てた。各尾部 $F_N := M_\infty \cup \bigcup_{n \ge N} M_n$ の $\sigma$-CP 開外開基（あるいは 0 次元第一可算 $T$ の可算 clopen 基の原像 $g^{-1}(C)$ の $\sigma$-CP 開外開基）を仮定すれば飽和化できて通ることは確認したが、単一閉集合縮約 `[L-0140]` に近づきすぎるため本草稿の主結果からは外した。
- **試して捨てた方法 2（$C_k(\mathbb{P}, 2)$ の閉商による $\neg\Psi$ 反例探索）**：互いに素な非空 clopen 族 $\{U_\alpha\}$ を潰して補集合 $R$ を固定する閉商 $q : Z \to Y$ を試みたが、$q$ が自動的に開写像にもなってしまい、`[D-L5]`（および `[D-L7]` の $M_0$ 保存）で必ず $M_1$（$M_0$ なら $M_0$）に崩壊したため捨てた。なお $C_k(\mathbb{P}, 2)$ が $M_0$ 空間であることは `[Q-0036]`（`[T01]` Thm 11(a)）の報告（仮定・原論文未読）であり、この仮定がなければ $C_k(\mathbb{P}, 2)$ の $M_0$ 性は本台帳の範囲で未確認だが、`[D-L7]` 自体は任意の $M_0$ 空間 $Z$ について無条件に成り立つ。
- **試して捨てた方法 3（制限写像 $r_K : C_k(\mathbb{P}, \mathbb{R}) \to C_k(K, \mathbb{R})$ の閉性）**：非コンパクト閉 $K \subsetneq \mathbb{P}$ に対し、$x_0 \in \mathbb{P} \setminus K$ で $f_n(x_0) = n$ かつ $K$ 上のコンパクト集合上で $0$ へ収束する点列 $\{f_n\}$ をとると、$\{f_n\}$ は $C_k(\mathbb{P}, \mathbb{R})$ で閉だが $\{r_K(f_n)\}$ は $C_k(K, \mathbb{R})$ で閉でないため閉写像にならないことが分かり捨てた。

## 形式化メモ
- `[D-L1]` は依存先 `[L-0006]`, `[L-0281]` が形式検証済みであり、`[L-0158]`(3) が形式化されれば即座に形式化できる（数行）。
- `[D-L2]`（閉連続全射による WAP 保存）は**依存補題ゼロ・選択公理ゼロ・分離公理ゼロ**の純粋位相的補題であり、Lean 4 では `IsClosedMap.closure_image_eq` や `image_preimage_eq` を用いて 10 行程度で即形式化できる最良の候補である。
- `[D-L3]`（閉部分空間制限による $\sigma$-閉 WAP 保存）も `[D-L2]` 以外の依存ゼロで、`Set.restrict` / `IsClosed.isClosedMap_subtypeVal` から短く形式化できる。
- `[D-L5]`（開閉連続全射による `Proj.IsM1` 保存と局所版 $K_H(Y) \subseteq Y \setminus O_{\mathrm{open}}(f)$）は `[L-0002]`, `[L-0006]`, `[L-0188]`, `[L-0281]` がすべて形式検証済みで、`[L-0158]`(1)(3) 完了後に即形式化できる。`Classical.choice` は部分族の各元 $O$ に対し $B_O$ を選ぶ `Exists.choose` でそのまま対応する。
- `[D-L4]`・`[D-L6]` は非形式検証済みの `[L-0433]`, `[L-0436]`（さらに `[L-0397]` 鎖）に依存するため、形式化は `[L-0432]`, `[L-0433]`, `[L-0436]` の形式化待ちとなる。また `[D-L6]` の $W_I \times K$ における $d_S$ の `MetricSpace` インスタンス構成は、`t, s ∈ Set.Icc (0 : ℝ) 1` の評価と場合分けが少し手間だが標準的である。
- `[D-L7]`（$M_0$ 空間の clopen 族縮約閉商の $M_0$ 保存）は `[L-0002]`, `[L-0006]`, `[L-0035]`, `[L-0281]` が形式検証済みであり、`[L-0158]`(1)(3) が済めば直ちに形式化できる。
