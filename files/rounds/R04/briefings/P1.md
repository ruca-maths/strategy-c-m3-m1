<ブリーフィング R04-P1>
## 目標
R03 で軽微な欠陥（1 件は重大欠陥を含む）により台帳未登録となった 4 件――`C-R03-10`（$C_k(\mathbb{P}, \mathbb{R})$ の `Proj.IsM3` 等）、`C-R03-14`（$Y = C_k(\mathbb{P}, \{0, 1\})$ の非可算・非 $\sigma$-離散・全点非第一可算・標準近傍基非 CP 性および CP 同値条件）、`C-R03-16`（$C_{\mathcal{I}_{\mathrm{ctbl}}}(\mathbb{P}), C_{\mathcal{I}_{\mathrm{ctbl}}}(2^\omega), C_{\mathcal{I}_{\mathrm{ctbl}}}(\mathbb{P}, \{0, 1\})$ の `Proj.IsM3` 等）、`C-R03-18`（$C_{\mathcal{K}_P}(\mathbb{P})$ のコンパクトイデアル性・真包含・`Proj.IsM3` 等）――について、既定着台帳補題 `[L-0002]`, `[L-0005]`, `[L-0029]`, `[L-0030]`, `[L-0039]`, `[L-0040]`, `[L-0042]`, `[L-0044]` を圧縮再記述せず直接引用し、`cand_C-R03-{10,14,16,18}.json` で指摘された全欠陥を解消した自己完結な補題群として確定する。

**禁止事項**：
- 台帳既定着補題（とくに `[L-0032]`〜`[L-0045]`）の再証明は行わない。
- 新規未解決定理の探索は行わない。
- 不採択草稿 `C-R03-10`, `C-R03-14`, `C-R03-16`, `C-R03-18` は台帳未登録のため前提として使用できない。

## 使える結果（状態つき）
以下の 8 件はいずれも `unverified_premises` なし（`[]`）で検証済みである。公開主張をそのまま転記するので、圧縮再記述や再証明を行わず直接引用すること。

### 形式検証済み補題
- **`[L-0002]`**（非形式：非形式検証済み／形式：形式検証済み）：
  任意の位相空間 $(X, \tau)$ が $M_3$ 空間（すなわち $T_1$ 空間であり、かつ各開集合 $U \in \tau$ に開集合列 $\{S(U, n)\}_{n \in \mathbb{N}} \in \tau^{\mathbb{N}}$ を対応させる写像 $S$ で、(i) $U = \bigcup_{n \in \mathbb{N}} S(U, n) = \bigcup_{n \in \mathbb{N}} \overline{S(U, n)}$、(ii) $U \subseteq V \implies \forall n \in \mathbb{N},\ S(U, n) \subseteq S(V, n)$ を満たすものが存在する）であるならば、$(X, \tau)$ は $T_3$ 空間（すなわち $T_1$ 空間かつ正則空間）である。

### 非形式検証済み補題
- **`[L-0005]`**（非形式：非形式検証済み／形式：未着手）：
  任意の位相空間 $(X, \tau)$ が $M_3$ 空間であり、$Y \subseteq X$ が任意の部分集合であるとき、部分空間 $(Y, \tau_Y)$（ここで $\tau_Y := \{U \cap Y : U \in \tau\}$）も $M_3$ 空間である。
- **`[L-0029]`**（非形式：非形式検証済み／形式：未着手）：
  $(X, \tau)$ を $T_1$ 位相空間とする。$(X, \tau)$ が $\sigma$-クッション対開基（$\sigma$-cushioned pair-base）、すなわち列 $\{\mathcal{P}_n\}_{n \in \mathbb{N}}$（各 $\mathcal{P}_n \subseteq \tau \times \mathcal{P}(X)$）であって次の 3 条件を満たすものを持つならば、$(X, \tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）である：(i) すべての $n \in \mathbb{N}$ と $(P_1, P_2) \in \mathcal{P}_n$ に対して $P_1 \in \tau$ かつ $P_1 \subseteq P_2$；(ii) 任意の $x \in X$ と任意の $U \in \tau$（$x \in U$）に対して、ある $n \in \mathbb{N}$ と $(P_1, P_2) \in \mathcal{P}_n$ が存在して $x \in P_1 \subseteq P_2 \subseteq U$；(iii) すべての $n \in \mathbb{N}$ と任意の部分族 $\mathcal{P}' \subseteq \mathcal{P}_n$ に対して、$\overline{\bigcup_{(P_1, P_2) \in \mathcal{P}'} P_1} \subseteq \bigcup_{(P_1, P_2) \in \mathcal{P}'} P_2$。
- **`[L-0030]`**（非形式：非形式検証済み／形式：未着手）：
  $C_k(\mathbb{P})$ を連続関数 $f : \mathbb{P} \to \mathbb{R}$（$\mathbb{P} = \mathbb{N}^{\mathbb{N}}$）全体の集合 $C(\mathbb{P})$ にコンパクト開位相 $\tau_k$（準基 $\{W(K, U) : K \subseteq \mathbb{P}\text{ コンパクト},\ U \subseteq \mathbb{R}\text{ 開}\}$、ただし $W(K, U) = \{f \in C(\mathbb{P}) : f(K) \subseteq U\}$）を入れた空間とし、$B(K, \epsilon) := \{g \in C(\mathbb{P}) : \forall x \in K,\ |g(x)| < \epsilon\}$ とおく。このとき：(1) 任意の $f \in C(\mathbb{P})$ に対し $\{f + B(K, \epsilon) : K \in \mathcal{K}^*(\mathbb{P}),\ \epsilon > 0\}$（$\mathcal{K}^*(\mathbb{P})$ は $\mathbb{P}$ の非空コンパクト集合全体）は $f$ における $\tau_k$-開近傍基をなし、$C_k(\mathbb{P})$ は $T_1$ かつ正則（$T_3$）空間である；(2) 各 $s \in \mathbb{N}^{<\mathbb{N}}$ と $p, q \in \mathbb{Q}$（$p < q$）に対する $N(s, p, q) := \{f \in C(\mathbb{P}) : f([s]) \subseteq (p, q)\}$ の有限交わり全体 $\mathcal{N}$ は可算集合であり、$C_k(\mathbb{P})$ の $k$-ネットワーク（任意のコンパクト $\mathcal{F} \subseteq C_k(\mathbb{P})$ と開集合 $W \supseteq \mathcal{F}$ に対し有限個の $N_1, \dots, N_m \in \mathcal{N}$ で $\mathcal{F} \subseteq \bigcup_{j=1}^m N_j \subseteq W$）、特にネットワークをなし、また $\mathcal{F}_{\mathrm{net}} := \{\overline{N} : N \in \mathcal{N}\}$ は可算閉ネットワークをなす；(3) $C_k(\mathbb{P})$ は弧状連結であり、自明でない（$\emptyset$ と全体以外の）clopen 集合を持たない。
- **`[L-0039]`**（非形式：非形式検証済み／形式：未着手）：
  $\mathbb{P} := \mathbb{N}^{\mathbb{N}}$ を離散位相を持つ $\mathbb{N} = \{0, 1, 2, \dots\}$ の可算直積空間とし、有限列集合 $\mathbb{N}^{<\mathbb{N}} := \bigcup_{n \in \mathbb{N}} \mathbb{N}^n$（長さ $0$ の空列を $\langle\rangle$ と記す）の各元 $s \in \mathbb{N}^{<\mathbb{N}}$（長さ $|s| \in \mathbb{N}$）に対し基本円筒集合を $[s] := \{x \in \mathbb{P} : \forall i < |s|,\ x(i) = s(i)\}$（とくに $[\langle\rangle] = \mathbb{P}$）とおく。各 $x \in \mathbb{P}$ と $m \in \mathbb{N}$ に対し $x|_m := (x(0), \dots, x(m-1)) \in \mathbb{N}^m$（$x|_0 := \langle\rangle$）とおく。このとき以下が成り立つ：(1) 各 $[s]$（$s \in \mathbb{N}^{<\mathbb{N}}$）は $\mathbb{P}$ の clopen（開かつ閉）集合であり、$\{[s] : s \in \mathbb{N}^{<\mathbb{N}}\}$ は $\mathbb{P}$ の可算開基をなす。また任意の $s, t \in \mathbb{N}^{<\mathbb{N}}$ に対し $[s] \cap [t] \neq \emptyset$ ならば $|s| \le |t| \implies [t] \subseteq [s]$ かつ $|t| \le |s| \implies [s] \subseteq [t]$ が成り立つ；(2)（clopen 分離定理）$\mathbb{P}$ の任意の閉集合 $F$ と開集合 $W$ が $F \subseteq W$ を満たすならば、clopen 集合 $V \subseteq \mathbb{P}$ が存在して $F \subseteq V \subseteq W$ が成り立つ；(3)（コンパクト性特徴付け）部分集合 $K \subseteq \mathbb{P}$ がコンパクトであることと、$K$ が $\mathbb{P}$ の閉集合かつある $b \in \mathbb{N}^{\mathbb{N}}$ が存在して $K \subseteq K_b := \prod_{i \in \mathbb{N}} \{0, \dots, b(i)\}$ となることは同値である。
- **`[L-0040]`**（非形式：非形式検証済み／形式：未着手）：
  $\mathbb{P} = \mathbb{N}^{\mathbb{N}}$（離散空間 $\mathbb{N} = \{0, 1, 2, \dots\}$ の可算直積位相空間）、$\mathcal{K}(\mathbb{P})$ を $\mathbb{P}$ のコンパクト部分集合全体、$\mathcal{O}^*(\mathbb{P})$ を $\mathbb{P}$ の非空 clopen 部分集合全体とする。$\mathcal{K} \subseteq \mathcal{K}(\mathbb{P})$ を、(a) すべての単元集合 $\{x\}$（$x \in \mathbb{P}$）を含み、(b) 有限合併（$K_1, K_2 \in \mathcal{K} \implies K_1 \cup K_2 \in \mathcal{K}$）および (c) 閉部分集合との交わり（$K \in \mathcal{K},\ F \subseteq \mathbb{P}\text{ 閉} \implies K \cap F \in \mathcal{K}$）で閉じた族とし、$\mathcal{K}^* := \mathcal{K} \setminus \{\emptyset\}$ とおく（(a) と (c) の $F = \emptyset$ より $\emptyset \in \mathcal{K}$）。$C(\mathbb{P}, \mathbb{R})$ 上に各 $f \in C(\mathbb{P}, \mathbb{R})$、$K \in \mathcal{K}$、$\varepsilon > 0$ に対する $B(f; K, \varepsilon) = f + B(K, \varepsilon) := \{g \in C(\mathbb{P}, \mathbb{R}) : \forall x \in K,\ |g(x) - f(x)| < \varepsilon\}$ を基本開近傍として生成される位相空間を $C_{\mathcal{K}}(\mathbb{P}, \mathbb{R})$ と表す。このとき次が成り立つ：(1) $C_{\mathcal{K}}(\mathbb{P}, \mathbb{R})$ は有効な $T_3$ 空間（$T_1$ かつ正則）であり、定数関数全体 $R_0 \cong \mathbb{R}$ を閉部分空間として含むため非可算かつ非 $\sigma$-離散（離散部分空間の可算和でない）であり、さらに定数 $0$ 関数 $\mathbf{0}$ において非第一可算である；(2) 写像対 $\varphi : \mathcal{K}^* \to \mathcal{K}^*$、$\Phi : \mathcal{O}^*(\mathbb{P}) \to \mathcal{K}^*$ が存在して (i) $\forall V \in \mathcal{O}^*(\mathbb{P}),\ \Phi(V) \subseteq V$ かつ (ii) $\forall V \in \mathcal{O}^*(\mathbb{P}),\ \forall K \in \mathcal{K}^*,\ V \cap K \neq \emptyset \implies \varphi(K) \cap \Phi(V) \neq \emptyset$ を満たすならば、$C_{\mathcal{K}}(\mathbb{P}, \mathbb{R})$ は $M_3$ 空間（`Proj.IsM3`）である；(3) 逆に $C_{\mathcal{K}}(\mathbb{P}, \mathbb{R})$ が $M_3$ 空間（`Proj.IsM3`）ならば、可算分割 $\mathcal{K}^* = \bigcup_{n \in \mathbb{N},\ m \in \mathbb{N}_{\ge 1}} \mathcal{K}_{n, m}$ と写像対 $\varphi_{n, m} : \mathcal{K}_{n, m} \to \mathcal{K}^*$、$\Phi_{n, m} : \mathcal{O}^*(\mathbb{P}) \to \mathcal{K}$ が存在して、すべての $(n, m) \in \mathbb{N} \times \mathbb{N}_{\ge 1}$ に対し (i) $\forall V \in \mathcal{O}^*(\mathbb{P}),\ \Phi_{n, m}(V) \subseteq V$ かつ (ii) $\forall V \in \mathcal{O}^*(\mathbb{P}),\ \forall K \in \mathcal{K}_{n, m},\ V \cap K \neq \emptyset \implies \varphi_{n, m}(K) \cap \Phi_{n, m}(V) \neq \emptyset$ を満たす。
- **`[L-0042]`**（非形式：非形式検証済み／形式：未着手）：
  $\mathbb{P} = \mathbb{N}^{\mathbb{N}}$ 上の高々可算なコンパクト部分集合全体 $\mathcal{I}_{\mathrm{ctbl}} := \{K \in \mathcal{K}(\mathbb{P}) : K\text{ は高々可算}\}$ に対し次が成り立つ：(1) $\mathcal{I}_{\mathrm{ctbl}}$ はすべての単元集合 $\{x\}$（$x \in \mathbb{P}$）を含み、有限合併および $\mathbb{P}$ の閉部分集合との交わりで閉じている（とくに $\emptyset \in \mathcal{I}_{\mathrm{ctbl}}$）。したがって基本開近傍系 $\{B(f; K, \varepsilon) : K \in \mathcal{I}_{\mathrm{ctbl}},\ \varepsilon > 0\}$（$B(f; K, \varepsilon) = f + B(K, \varepsilon) := \{g \in C(\mathbb{P}, \mathbb{R}) : \forall x \in K,\ |g(x) - f(x)| < \varepsilon\}$）は $C(\mathbb{P}, \mathbb{R})$ 上の有効な $T_3$ 位相 $\tau_{\mathcal{I}_{\mathrm{ctbl}}}$ を定め、各点収束位相 $\tau_p$ とコンパクト開位相 $\tau_k$ の間に真の包含関係 $\tau_p \subsetneq \tau_{\mathcal{I}_{\mathrm{ctbl}}} \subsetneq \tau_k$ を満たす；(2) $\mathcal{K}(\mathbb{P}) \setminus \{\emptyset\}$（および $\mathcal{I}_{\mathrm{ctbl}} \setminus \{\emptyset\}$）上で定義された累積最大値箱型写像 $\varphi(K) := \prod_{i \in \mathbb{N}} \{0, \dots, \max_{0 \le j \le i} \max_{x \in K} x(j)\}$ は well-defined であるが $\mathcal{I}_{\mathrm{ctbl}}$ 内に閉じない（とくに $\mathbf{1} := (1, 1, \dots)$ に対し $\{\mathbf{1}\} \in \mathcal{I}_{\mathrm{ctbl}} \setminus \{\emptyset\}$ だが $\varphi(\{\mathbf{1}\}) = \{0, 1\}^{\mathbb{N}} \notin \mathcal{I}_{\mathrm{ctbl}}$）。
- **`[L-0044]`**（非形式：非形式検証済み／形式：未着手）：
  $\mathbb{P} := \mathbb{N}^{\mathbb{N}}$ を離散位相を持つ $\mathbb{N} = \{0, 1, 2, \dots\}$ の可算直積位相空間とし、$Y := C_k(\mathbb{P}, \{0, 1\}) = \{f \in C_k(\mathbb{P}, \mathbb{R}) : f(\mathbb{P}) \subseteq \{0, 1\}\}$ をコンパクト開位相空間 $C_k(\mathbb{P}, \mathbb{R})$ の閉部分空間（あるいは離散空間 $\{0, 1\}$ へのコンパクト開位相空間）とする。このとき $Y$ は clopen（開かつ閉）集合からなる $\sigma$-閉包保存開基を持つ $T_3$ 空間（$M_0$ 空間）であり、特に `Proj.IsM1(Y)` および `Proj.IsM3(Y)` を満たす（`problem/SPEC.md` §2.1〜2.6 / `lean/Proj/Defs.lean`）。

## 関係する行き止まり
- **`[X-0007]`**：$C_k(\mathbb{P})$ の $\mathbf{0}$ における標準近傍基 $\mathcal{U}_0$ および箱型近傍基 $\mathcal{U}_{\mathrm{box}}$ は閉包保存でない（$b_m(i) = 1 + \delta_{i,m}$ と階段関数で破綻）。
- **`[X-0009]`**：$C_p(\mathbb{P}) = C_{\mathcal{K}_{\mathrm{fin}}}(\mathbb{P})$ は $M_3$ 空間でない（有限 $\Delta$-システム補題により `[L-0012]`(b) の必要条件が破綻）。
- **`[X-0010]`**：$C_k(\mathbb{P})$ の $\varphi$-反復和族の部分族 $\{U(K_{b_m}, 1) : m \ge 1\}$ は閉包保存でない（$\varphi(K_{b_m})$ の不動点性により $2 + 1/m$ 階段関数で破綻）。
- **`[X-0011]`**：$2 \cdot \mathbf{1}_W$（$W = \{x : x(0) \ge 1\}$）で $\mathcal{U}_{\mathrm{box}}$ の非 CP 性を反証することは不可能（$K_b \cap W \neq \emptyset$ なら固定点 $p_0 = (1, 0^\omega)$ を共有するため）。
- **`[X-0012]`**：$\mathcal{I}_{\mathrm{ctbl}}$ において累積最大値箱型写像 $\varphi$ は閉じない（$\varphi(\{\mathbf{1}\}) = \{0, 1\}^{\mathbb{N}} \notin \mathcal{I}_{\mathrm{ctbl}}$）。このため `C-R03-16` では $A_d(x)$ を用いる別の $\varphi$ を構成している。
- **`[X-0013]`**：$Y = C_k(\mathbb{P}, \{0, 1\})$ において標準近傍族 $\{N(\emptyset; \{x\})\}$・$\{N(\emptyset; K)\}$ は閉包保存でない（$\mathbb{P} \in \overline{\bigcup N(\emptyset; \{x\})} \setminus \bigcup \overline{N(\emptyset; \{x\})}$）。
- **`[X-0018]`**：$C_{\mathcal{K}^{(<n)}}(\mathbb{P})$・$C_{\mathcal{K}^{(<n)}}(2^\omega)$ および局所 $C_p$ 型イデアル空間は $M_3$ でない（CB 階数上昇により $\varphi_{c^*}(K(n,\langle\rangle))^{(n)} \neq \emptyset$ となるため；`[L-0045]`）。

## これまでの試行（視点に沿って）
R03 ではこれら 4 件すべての数学的実質はほぼ正しかったにもかかわらず、**圧縮再記述による定義・根拠脱落**、**分岐と選択の順序逆転**、および**添字オフバイワン誤り**によって 4 件とも盲検検証（`cand_C-R03-{10,14,16,18}.json`）で不採択となった。特に `C-R03-10` と `14` は草稿検証（`P1.json`）を「合格」で通過し、`C-R03-18` の Cantor 添字誤りも草稿検証（`P4.json`）で見落とされた後、盲検検証で逆転却下されている。

以下に 4 件それぞれの**全欠陥チェックリスト**を列挙する（すべて漏れなく解消すること）：

### 1. `C-R03-10` の全欠陥（`cand_C-R03-10.json`）
- [ ] **主張文の記号定義欠落（`target_match_note`・Issue 2(a)）**：主張文（statement）中に $C_{\mathcal{K}(\mathbb{P})}(\mathbb{P}, \mathbb{R})$（基本近傍 $B(f; K, \varepsilon)$ による一様収束位相）、$\mathbf{0}$（恒等的に $0$ の定数関数）、および「非 $\sigma$-離散」（可算個の離散部分空間の和として表せないこと）の定義を自己完結に明記する。
- [ ] **`[s] \subseteq V` の分岐順序不整合（Issue 1：ステップ 5・8）**：元稿は先に任意の $[u] \subseteq V \cap [s]$ をとってから「$|u| \le |s| \implies t := \langle\rangle$、$|u| > |s| \implies u = s^\frown t$」と定めたため、$[s] \subseteq V$ でも $|u| > |s|$ の $u$ を選ぶ余地が残り、ステップ 8 の「$[x|_d] \subseteq V \implies z(i) = 0$」と矛盾した。必ず**「$[s] \subseteq V$ のときは $t := \langle\rangle$ とおき、$[s] \not\subseteq V$ のときは $[u] \subseteq V \cap [s]$ となる $u$ をとる（必然的に $|u| > |s|$ かつ $u = s^\frown t,\ |t| \ge 1$）」**順序に修正する。
- [ ] **$R_0 \cong \mathbb{R}$ の閉性・非 $\sigma$-離散性の理由省略（Issue 2(b)：ステップ 2）**：$f \notin R_0$ なら $f(x_1) \neq f(x_2)$ に対し $B(f; \{x_1, x_2\}, |f(x_1)-f(x_2)|/2) \cap R_0 = \emptyset$ より $R_0$ が閉であること、$\iota(r) \equiv r$ で $R_0 \cong \mathbb{R}$ であること、$\mathbb{R}$ が第2可算かつ非可算ゆえ離散部分空間は高々可算となり非 $\sigma$-離散であることを明記する（または `[L-0040]`(1) を直接引用して再証明を排す）。
- [ ] **準備 1・2 の圧縮再記述回避**：`[L-0039]` と `[L-0040]`（および `[L-0030]`）を圧縮再記述せず直接引用する。

### 2. `C-R03-14` の全欠陥（`cand_C-R03-14.json`）
- [ ] **`Proj.IsM3(Y)` の再証明回避（R04 計画・R03 助言役提言）**：ステップ 2（$C_k(\mathbb{P}, \mathbb{R})$ の $M_3$ 性の圧縮再証明）を削除し、**`[L-0044]`**（および `[L-0002]`, `[L-0030]`, `[L-0039]`）を直接引用して `Proj.IsM3(Y)` と $T_3$ 性を得る。
- [ ] **（参考：元ステップ 2 の欠陥 2 件）**：`cand_C-R03-14.json` は (i) ステップ 2 で $[s] \subseteq V \implies u = s$（$t = \langle\rangle$）の分岐先置きが抜け $V=\mathbb{P}, s=\langle\rangle, K=\{0^\omega\}, u=\langle 1\rangle$ で $z = 1^\frown 0^\omega \notin \varphi(K)$ となる反例（Issue 1）、(ii) $\mathcal{P}_n$ 定義と被覆性・クッション性の圧縮省略（Issue 2）を指摘している。`[L-0044]` の直接引用により元ステップ 2 ごと不要となるが、補題の記法として $\mathcal{O}^*(\mathbb{P})$ 等を用いる場合は未定義を残さない。
- [ ] **記号・全単射の確認省略（Issue 3：ステップ 1・3）**：$\mathcal{O}^*(\mathbb{P}) := \mathcal{O}(\mathbb{P}) \setminus \{\emptyset\}$ の定義、$\mathbb{P}$ の超距離 $d$ の明示、および $U \mapsto \mathbf{1}_U$ が $\mathcal{O}(\mathbb{P}) \to Y$ の全単射であること（$\{0, 1\} \subseteq \mathbb{R}$ の離散性より $f^{-1}(\{1\})$ が clopen であること）の 1 行確認を補う。

### 3. `C-R03-16` の全欠陥（`cand_C-R03-16.json`）
- [ ] **$\mathcal{O}^*(\mathbb{P})$ の定義欠落（Issue 1：ステップ 3, 5, 6, 9）**：**「$\mathcal{O}^*(\mathbb{P}) := \{V \subseteq \mathbb{P} : V \text{ は非空な開かつ閉（clopen）集合}\}$」**と明記する（単なる非空開集合族と解するとステップ 6 が偽になる）。
- [ ] **根拠省略 (a)：$R_0 \cong \mathbb{R}$ の閉性・非 $\sigma$-離散性（Issue 2(a)：ステップ 2）**：2 点分離により $R_0$ は閉、$\mathbb{R}$ の第2可算性より離散部分空間は高々可算、$\sigma$-離散性の部分空間遺伝により非 $\sigma$-離散であることの根拠を明記する（準備 1・2・イデアル性は `[L-0039]`, `[L-0040]`, `[L-0042]`, `[L-0005]` を圧縮せず直接引用する）。
- [ ] **根拠省略 (b)：$C_{\mathcal{I}_{\mathrm{ctbl}}}(2^\omega)$ の非第一可算性（Issue 2(b)：ステップ 10）**：$\bigcup_{n \in \mathbb{N}} K_n$ が高々可算であり $2^\omega$ が非可算ゆえ $y \in 2^\omega \setminus \bigcup_{n \in \mathbb{N}} K_n$ がとれることを明記する。
- [ ] **根拠省略 (c)：$C_{\mathcal{I}_{\mathrm{ctbl}}}(\mathbb{P}, \{0, 1\})$ の位相一致（Issue 2(c)：ステップ 10 末尾）**：$C_{\mathcal{I}_{\mathrm{ctbl}}}(\mathbb{P})$ の部分空間位相と $\{0, 1\}$ 上の $\mathcal{I}_{\mathrm{ctbl}}$-開位相が一致すること（$\varepsilon = 1/2$ で $K$ 上の一致に帰着）を 1 文補う。

### 4. `C-R03-18` の全欠陥（`cand_C-R03-18.json`）
- [ ] **【重大】$\mathcal{O}^*(\mathbb{P}), \mathcal{K}^*$ 未定義と $\sigma$-クッション対開基構成の省略（Issue 1：ステップ 1・2）**：$\mathcal{K}^* := \mathcal{K} \setminus \{\emptyset\}$ と $\mathcal{O}^*(\mathbb{P})$（非空 **clopen** 集合全体；単なる非空開集合とすると $V = \mathbb{P} \setminus \{0^\omega\}$ で $\overline{V} = \mathbb{P} \neq V$ かつ $L_D = \emptyset$ 不成立の反例）を明記し、$(\varphi, \Phi) \implies \mathrm{Proj.IsM3}(C_{\mathcal{K}}(\mathbb{P}))$ の圧縮記述を排して **`[L-0040]`(2)** を直接引用する。
- [ ] **単元集合包含条件と $T_3$・非 $\sigma$-離散・非第一可算性の証明省略（Issue 2：ステップ 1）**：「任意のコンパクトイデアル $\mathcal{K}$」に単元集合包含が抜けており $\mathcal{K} = \{\emptyset\}$（密着位相）が反例となった。**`[L-0040]`(1)**（条件 (a) により単元集合を含む）を直接引用し、$\mathcal{K}_P$ が全単元集合を含むことを明記して解決する。
- [ ] **clopen 分離の最小接頭辞分割 $M_1$ の定義と $V$ の閉性の省略（Issue 3：ステップ 1）**：圧縮再記述を排し **`[L-0039]`(2)** を直接引用する。
- [ ] **Cantor 構成の添字オフバイワン誤り（Issue 4：ステップ 4）**：元稿の「$p_0(m) \neq p_1(m)$ なる $m > |u_\sigma|$ で $u_{\sigma^\frown \epsilon} := p_\epsilon|_m$」は誤り（反例：$u_\sigma = \emptyset,\ p_0 = (0, 1, 0^\omega),\ p_1 = (0, 2, 0^\omega),\ m = 1$ で $u_{\sigma^\frown 0} = p_0|_1 = (0) = p_1|_1 = u_{\sigma^\frown 1}$）。正しくは**「$p_0, p_1 \in [u_\sigma],\ p_0 \neq p_1$ より $p_0(m) \neq p_1(m)$ となる $m \ge |u_\sigma|$ をとり、$u_{\sigma^\frown \epsilon} := p_\epsilon|_{m+1}$ とおく」**（長さ $m+1 \ge |u_\sigma|+1$ かつ座標 $m$ で異なり $[u_{\sigma^\frown 0}] \cap [u_{\sigma^\frown 1}] = \emptyset$）と修正する。

## まだ答えの出ていない小さな問い
- `C-R03-16` と `C-R03-18` がともに用いる「$A_d(x)$ を用いた $(\varphi, \Phi)$ の構成と性質（$\varphi(K) \subseteq K \cup Q_0$・$\varphi(K) \in \mathcal{K}^*(\mathbb{P})$・$\Phi(V) \subseteq V$ 有限・$\varphi(K) \cap \Phi(V) \neq \emptyset$）」は、先行の独立補題 1 本として切り出して共有するか、各補題内で自己完結に記述するか（いずれの場合も `audit.json` 抽出時に圧縮されないよう境界を明確に保つ必要がある）。
- `C-R03-14` で `[L-0044]` を直接引用してステップ 2 を除いた後、残る記述のすべての箇所で `[L-0002]`, `[L-0005]`, `[L-0030]`, `[L-0039]`, `[L-0044]` のみの境界に過不足なく収まっているか。

## 参照ファイル
- 問題定義：`problem/PROBLEM.md`, `problem/SPEC.md`
- 台帳・行き止まり：`ledger/ledger.jsonl`（特に `L-0002`, `L-0005`, `L-0029`, `L-0030`, `L-0039`, `L-0040`, `L-0042`, `L-0044`）、`ledger/dead_ends.jsonl`（特に `X-0007`, `X-0009`〜`X-0013`, `X-0018`, `X-0020`）
- R03 修復対象原文・検証結果：`rounds/R03/audit.json`（`C-R03-10`, `C-R03-14`, `C-R03-16`, `C-R03-18`）、`rounds/R03/verdicts/cand_C-R03-10.json`, `cand_C-R03-14.json`, `cand_C-R03-16.json`, `cand_C-R03-18.json`
- R03 助言・R04 計画：`rounds/R03/advisor.json`, `rounds/R04/plan.json`

## 証明者自己点検チェックリスト
草稿提出前に以下の 5 項目を必ず点検すること（R03 助言役提言 #5）：
- [ ] **近傍定義の逐語確認**：引用する空間・補題の定義式（`SPEC.md` および `ledger/ledger.jsonl` の `statement`、とくに $\mathcal{O}^*(\mathbb{P})$ が非空 clopen 集合族であること、$B(f; K, \varepsilon)$、$N(U; K)$ 等）を逐語確認したか。
- [ ] **$m = 0, 1$ での $x|_m$ / $2^{-k}$ 検算**：有限接頭辞 $x|_m = (x(0), \dots, x(m-1))$ や距離評価 $2^{-k}$ を用いる全箇所（とくに `C-R03-18` の $u_{\sigma^\frown \epsilon} := p_\epsilon|_{m+1}$ や $A_d(x)$ の長さ・座標境界）に $m = 0, 1$ 等の最小具体例を代入し、オフバイワンがないか検算したか。
- [ ] **分岐→選択の順序**：場合分け（例：$[s] \subseteq V$ か $[s] \not\subseteq V$ か）が先、条件付き選択（$t = \langle\rangle$ か $[u] \subseteq V \cap [s]$ か）が後の順序になっており、後段の記述と矛盾しないか。
- [ ] **推敲メモ削除**：草稿本文に「?」「注意：」「正確には…」等の推敲メモが残留していないか。
- [ ] **推移的未検証前提**：引用した台帳補題の `unverified_premises`（本枠指定の 8 補題はいずれも `[]`）および証明中で使った外部古典定理（Tychonoff・Baire・Nagata–Smirnov 等）をすべて `unverified_premises` 欄に漏れなく計上したか。
</ブリーフィング R04-P1>