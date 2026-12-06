<ブリーフィング R05-P1>
## 目標
R04 で不採択となった 3 件と未候補化の `P4/D-L7, D-L8` を、下記 12 件の既定着補題を**再証明せず直接引用**して独立な自己完結補題群として確定する。**【絶対原則】ZFC 完結の分離補題 A と Morita 定理依存の分離補題 B は絶対に同一補題に抱き合わせず、明確に別補題へ分離すること。**

1. **`C-R04-03` 修復**：$Y = C_k(\mathbb{P}, \{0, 1\})$ の位相・閉性・clopen 基本近傍基・Cantor 空間閉埋め込み・非可算・非 $\sigma$-離散・全点非第一可算・孤立点なし・$\mathbf{0}$ 近傍族非 CP 性・CP 同値条件。
2. **`C-R04-13` 修復**：$Z_2 := C_{\mathcal{I}_{\mathrm{ctbl}}}(2^\omega, \{0, 1\})$ の $M_0$ / `Proj.IsM1` / `Proj.IsM3` 性、および可算 $T_3$・パラコンパクト $F_\sigma$-距離化可能・$\mu$-空間性（Morita 定理依存）。
3. **分離補題 A（ZFC 完結・Morita 非依存）**：$M_0$ 空間（clopen $\sigma$-CP 開基を持つ $T_3$ 空間）の $\sigma$-CP 開基単調化と閉 CP 族分離（`P4/D-L2`）、および $M_0$ 空間の可算積の $M_0$ / `Proj.IsM1` / `Proj.IsM3` 性（`P4/D-L3`）。
4. **分離補題 B（Morita 依存）**：$\mu$-空間の可算積安定性と、$2^\omega$ 値 $\mathcal{I}_{\mathrm{ctbl}}$-一様位相（距離 $d$ による）を明記した $C_{\mathcal{I}_{\mathrm{ctbl}}}(2^\omega, 2^\omega)$ の $M_0$ / `Proj.IsM1` / `Proj.IsM3` / $\mu$-空間性（`P3/D-L4`）。
5. **収穫補題（`P4/D-L7, D-L8`）**：`[L-0044]`, `[L-0061]`〜`[L-0064]` と分離補題 A を参照し、$F_S = C_k(\mathbb{P}, S)$ と可算 clopen 基 $T_1$ 空間 $M$ に対する $C_k(\mathbb{P}, M)$ の $M_0$ / `Proj.IsM1` / `Proj.IsM3` 性、および $M_0$ 空間の可算積・任意部分空間における $\neg\mathrm{Proj.IsM1}$ 反例の非存在を確定。

**閲覧・前提制限**：本ブリーフィングと `problem/SPEC.md` 以外は読まないこと。下記 12 補題以外は前提として使用できない。

## 使える結果（状態つき）
以下 12 件はいずれも `unverified_premises: []`。再証明せず直接引用すること。

### 形式検証済み補題（非形式：非形式検証済み／形式：形式検証済み）
- **`[L-0002]`**：$M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）は $T_3$ 空間（$T_1$ かつ正則）である。
- **`[L-0006]`**：$M_1$ 空間（`SPEC.md` §2.4 / `Proj.IsM1`）は $M_3$ 空間である。

### 非形式検証済み補題（非形式：非形式検証済み／形式：未着手）
- **`[L-0030]`**：$C_k(\mathbb{P}, \mathbb{R})$（$\mathbb{P} = \mathbb{N}^{\mathbb{N}}$、コンパクト開位相 $\tau_k$）で (1) $f + B(K, \varepsilon)$（$K \in \mathcal{K}^*(\mathbb{P})$ 非空コンパクト, $\varepsilon > 0$）が基本開近傍基をなし $T_3$、(2) $N(s, p, q)$ 有限交わり族 $\mathcal{N}$ が可算 $k$-ネットワーク・$\{\overline{N}\}$ が可算閉ネットワーク、(3) 弧状連結で非自明 clopen 集合なし。
- **`[L-0039]`**：$\mathbb{P} = \mathbb{N}^{\mathbb{N}}$ で (1) $[s]$（$s \in \mathbb{N}^{<\mathbb{N}}$）は clopen で $\{[s]\}$ は可算開基、$[s] \cap [t] \neq \emptyset$ なら短い方が長い方を含む、(2) clopen 分離（閉 $F \subseteq$ 開 $W \implies \exists$ clopen $V,\ F \subseteq V \subseteq W$）、(3) $K$ コンパクト $\iff K$ 閉かつ $\exists b \in \mathbb{N}^{\mathbb{N}},\ K \subseteq K_b := \prod_{i \in \mathbb{N}} \{0, \dots, b(i)\}$。
- **`[L-0042]`**：$\mathcal{I}_{\mathrm{ctbl}} := \{K \in \mathcal{K}(\mathbb{P}) : K\text{ 高々可算}\}$ は (1) 単元集合・有限和・閉集合との交わりで閉じ、$B(f; K, \varepsilon)$ が $T_3$ 位相 $\tau_p \subsetneq \tau_{\mathcal{I}_{\mathrm{ctbl}}} \subsetneq \tau_k$ を定める、(2) 累積最大値箱型写像 $\varphi$ は $\mathcal{I}_{\mathrm{ctbl}}$ に閉じない（$\varphi(\{\mathbf{1}\}) = \{0, 1\}^{\mathbb{N}}$）。
- **`[L-0044]`**：$Y := C_k(\mathbb{P}, \{0, 1\})$ は $M_0$ 空間であり、`Proj.IsM1(Y)` かつ `Proj.IsM3(Y)`。
- **`[L-0055]`**：$\Sigma \in \{\{0, 1\}, \mathbb{N}\}$, $X_\Sigma := \Sigma^{\mathbb{N}}$（超距離 $d$ が積位相を誘導）で $\Gamma(K) := K \cup \{s^\frown 0^\omega : s \in \Sigma^{<\mathbb{N}}, [s] \cap K \neq \emptyset\}$ は (1) $K \subseteq \Gamma(K) \subseteq K \cup Q_0(\Sigma)$ かつコンパクト、(2) $\Gamma^2 = \Gamma$、(3) $\mathcal{I}_{\mathrm{ctbl}}(2^\omega), \mathcal{I}_{\mathrm{ctbl}}(\mathbb{P}), \mathcal{K}_P$（$P \subseteq \mathbb{P} \setminus Q_0$）に閉じる。
- **`[L-0056]`**：$\Sigma \in \{\{0, 1\}, \mathbb{N}\}$ と $\emptyset$・有限集合を含み有限和で閉じる $\mathcal{K} \subseteq \mathcal{K}(X_\Sigma)$ で (1) $C_{\mathcal{K}}(X_\Sigma, \{0, 1\})$ は $T_3$、$N(f; K)$ は clopen、$T_A(B) = B \triangle A$（$A \in \mathrm{CO}(X_\Sigma)$）は同相、(2) $C_{\mathcal{K}}(X_\Sigma, \mathbb{R})$ は $T_3$、$\overline{B(f; K, \varepsilon)} = \{g : \forall x \in K, |g(x)-f(x)| \le \varepsilon\}$、平行移動は同相、(3) 任意空間 $Z$ で $\mathcal{A}$ が CP $\iff \forall y \in Z,\ y \notin \overline{\bigcup\{A \in \mathcal{A} : y \notin \overline{A}\}}$。
- **`[L-0061]`**：$M_0$ 空間の任意部分空間 $(F, \tau_F)$ は $M_0$、`Proj.IsM1(F)`、`Proj.IsM3(F)`。
- **`[L-0062]`**：非空空間 $X$ と距離空間 $(M, d)$ で (1) $C_k(X, M)$ の $\tau_{\mathrm{co}}$ は基本近傍 $B_M(f; K, \varepsilon)$（$K \in \mathcal{K}^*(X)$）による $\tau_{\mathrm{uc}}$ と一致、(2) $A \subseteq M$ で $\tau_{\mathrm{co}}(X, A)$ は $C_k(X, M)$ からの部分空間位相と一致し、$A$ 閉なら $C(X, A)$ 閉。
- **`[L-0063]`**：任意空間 $X$ と離散 $\{0, 1\}$ で $\Psi : C_k(X, \{0, 1\}^{\mathbb{N}_{\ge 1}}) \to C_k(X, \{0, 1\})^{\mathbb{N}_{\ge 1}}$（$g \mapsto (\pi_k \circ g)_k$）は位相同型。
- **`[L-0064]`**：(1) $S := \{0\} \cup \{1/m : m \in \mathbb{N}_{\ge 1}\} \subseteq \mathbb{R}$ は $\iota(s)(k) = \mathbf{1}_{s = 1/k}$ で $\{0, 1\}^{\mathbb{N}_{\ge 1}}$ の閉部分空間へ同相埋め込み、(2) 可算 clopen 基 $\{U_k\}_{k \ge 1}$ の $T_1$ 空間 $M$ は $\iota_M(x)(k) = \mathbf{1}_{x \in U_k}$ で $\{0, 1\}^{\mathbb{N}_{\ge 1}}$ へ同相埋め込み。

*注記*：`C-R04-{03,13,19}` および `R04-P1/D-L2`, `R04-P3/D-L3, D-L4`, `R04-P4/D-L2, D-L3, D-L7, D-L8` は草稿（台帳未登録・不採択）のため前提として使用できない。

## 関係する行き止まり
- **`[X-0021]`**：$F_S$、可算 clopen 基 $T_1$ 空間 $M$ の $C_k(\mathbb{P}, M)$、および $M_0$ 空間可算積の閉部分空間に $\neg\mathrm{Proj.IsM1}$ 反例は存在しない（すべて $M_0 \subseteq \mathrm{Proj.IsM1}$ となるため偽。本枠(5)で補題確定する）。
- **`[X-0022]`**：$C_{\mathcal{I}_{\mathrm{ctbl}}}(2^\omega, \{0, 1\})$ と $C_{\mathcal{I}_{\mathrm{ctbl}}}(2^\omega, 2^\omega)$ は非 `Proj.IsM1`（または非 $\mu$-空間）反例ではない（$\Gamma, T_A$ で $M_0$、可算 $T_3$ で $\mu$-空間となるため偽。本枠(2),(4)で確定する）。

## これまでの試行（視点に沿って）
R04 では数学的骨子は正しかったが、微小な論理飛躍・記述省略・異種抱き合わせにより不採択となった。**全指摘を漏れなく修復すること**：
- **`C-R04-03` 失敗原因（3 点）**：
  - ステップ 4(a)：clopen 集合 $[(n)]$ の可算和のみでは $\iota(\alpha)$ の閉性は従わない。$\{[(n)] : n \in \mathbb{N}\}$ が $\mathbb{P}$ の**互いに素な開分割**ゆえ補集合 $\mathbb{P} \setminus \iota(\alpha) = \bigcup\{[(n)] : \alpha(n)=0\}$ も開和として開（よって $\iota(\alpha)$ は閉）と明記すること。
  - ステップ 4(b)：`[L-0039]`(3) 適用のため $K_{\mathbf{1}} = \{0, 1\}^{\mathbb{N}}$ の閉性（補集合 $\bigcup\{[s] : \exists i < |s|,\ s(i) \ge 2\}$ の開性、または各座標 $\{0, 1\} \subseteq \mathbb{N}$ の閉性の積）を補うこと。
  - ステップ 5：一般の可算開近傍基 $\{W_n\}$ から基本近傍列 $\{N(U; K_n)\}$ への還元（$U \in N(U; K_n) \subseteq W_n$ となる $K_n$ の選択）を補うこと。
- **`C-R04-13` 失敗原因（3 点）**：
  - ステップ 6：$2^\omega = K_{\mathbf{1}}$ が $\mathbb{P}$ で閉ゆえ `[L-0039]`(3) で $2^\omega$ がコンパクト（よって $A \in \mathrm{CO}(2^\omega)$ もコンパクト）であること、および `[L-0039]`(1) の $2^\omega$ への部分空間制限（または距離 $d$ の開球 $B_d(x, 2^{-n}) = [x|_{n+1}]$）を明記すること。
  - ステップ 4：基本開近傍系公理 $N(f; K_1) \cap N(f; K_2) = N(f; K_1 \cup K_2)$（$K_1 \cup K_2 \in \mathcal{I}_{\mathrm{ctbl}}(2^\omega)$）と $g \in N(f; K) \implies N(g; K) = N(f; K)$ を補うこと。
  - ステップ 10：1 因子積に加え可算無限積解釈にも対応する対角埋め込み $f \mapsto (f, f, \dots) \in \prod_{n \in \mathbb{N}} Z_2$ を明記すること（Morita 定理を `unverified_premises` に計上）。
- **`C-R04-19` 失敗原因（抱き合わせ＋添字・位相不備）**：
  - **抱き合わせ失策**：ZFC 完結の `P4/D-L2, D-L3` を Morita 依存の `P3/D-L4(1)` と単一候補に抱き合わせたため、後者の欠陥で前者も巻き添え不採択となり `P4/D-L7, D-L8` も未収録となった。**必ず分離補題 A・B に分離すること。**
  - 主張 (3)・仮定・ステップ 10：「可算個」と $\mathbb{N}$ 添字限定の不整合を解消し、空・有限添字を含む一般可算添字 $I, J_k$ と $J := \bigsqcup_{k \in I} J_k$ で $\prod_{k \in I} Y_k \hookrightarrow \prod_{k \in I}\prod_{j \in J_k} W_{k,j} \cong \prod_{(k,j) \in J} W_{k,j}$ を示す（埋め込みの積が埋め込みを保つこと・添字付け替え同相も明記）か、主張と $\mu$-空間定義に「（$\mathbb{N}$ 添字）」を明記すること。
  - 分離補題 B の $C_{\mathcal{I}_{\mathrm{ctbl}}}(2^\omega, 2^\omega)$ では、距離 $d$ による $2^\omega$ 値 $\mathcal{I}_{\mathrm{ctbl}}$-一様位相を主張・証明に明記すること。

## まだ答えの出ていない小さな問い
- 分離補題 B の $\mu$-空間可算積を「空・有限を含む一般可算添字」で示すか「（$\mathbb{N}$ 添字）」で統一するか。
- $C_{\mathcal{I}_{\mathrm{ctbl}}}(2^\omega, 2^\omega)$ の証明で `C-R04-13` 修復補題と分離補題 B の境界を圧縮不要な粒度に保てるか。

## 参照ファイル
- 閲覧許可：`problem/SPEC.md`（および本ブリーフィングのみ）
- 閲覧禁止（本ブリーフィングの典拠）：`rounds/R05/plan.json`, `ledger/ledger.jsonl`, `ledger/dead_ends.jsonl`, `rounds/R04/verdicts/cand_C-R04-{03,13,19}.json`, `rounds/R04/drafts/{P1,P3,P4}.md`, `rounds/R04/advisor.json`

## 証明者の自己点検チェックリスト（R04 改善提案 #5）
- [ ] $\mathbb{P}$ 上の補題（`[L-0039]` 等）を $2^\omega$ 等の部分空間へ適用する際は、必ずその部分空間が $\mathbb{P}$ で閉であること（$2^\omega = K_{\mathbf{1}}$）と基本円筒の制限を 1 行明記したか。
- [ ] 可算個の clopen 集合の和を clopen と述べるときは補集合の開性（互いに素な開分割等）を明記したか。
- [ ] 「可算」を扱う主張では空・有限添字を含めて証明するか、主張にも「（$\mathbb{N}$ 添字）」を明記したか。
- [ ] 基本近傍系による位相定義や非第一可算性の証明では、有限合併による閉性（$N(f; K_1 \cup K_2)$）と一般の可算開近傍基 $\{W_n\}$ からの還元を省略していないか。
- [ ] 引用補題の契約に含まれない不要な括弧注記（$H_n = \emptyset \implies W_{n, m+1} = \emptyset$ 等）を書かず、各補題の主張・仮定だけで記号（$P$、積空間位相など）が自己完結するよう記述したか（推敲メモ削除・オフバイワン検算・`unverified_premises` の推移的計上も確認）。
</ブリーフィング R05-P1>
