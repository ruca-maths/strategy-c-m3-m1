# ブリーフィング R11-P1

## 目標
`[L-0141]` を基盤に、可算非局所コンパクト距離空間 $\mathbb{Q}$（および $Q_0 := \{s^\frown 0^\omega : s \in \mathbb{N}^{<\mathbb{N}}\} \subseteq \mathbb{P}$、$Q_1 := \{s^\frown 0^\omega : s \in \{0, 1\}^{<\mathbb{N}}\} \subseteq 2^\omega$、対照空間 $X_0 \subseteq \mathbb{P}$）上の $C_k(\mathbb{Q}, \{0, 1\})$ と $C_k(\mathbb{Q}, \mathbb{R})$ が ZFC において `Proj.IsM3`・$M_2$・`Proj.IsM1` を満たすか否かを決定する（R11 撤退基準付き決着集中：R11 で `Proj.IsM3 ∧ ¬Proj.IsM1` の見込みが立たなければ R12 では終了）。具体的には次の 3 点を行う：
1. `R10-P1/D-L3`（仮定への非空性 $X \neq \emptyset$ 明示、ステップ 7(i) の添字 $G_{k_z}/G_k$ 整理）および `R10-P1/D-L4`（1(b) 主張の有限集合値 $\Phi_0(V)$（$1 \le |\Phi_0(V)| < \infty$）への同期と作業メモ削除、1(c) の `N(1_U; K)` 誤記訂正・基本円筒有限被覆・$K_b$ 上での $A_n$ 近似による $\mathcal{B}$ 開基性確認・$V \neq \emptyset$・$T_n$ 同相性補完、2(c) の非公開参照 $\{C_m\}$ 除去と自己完結化、$d_{\mathbb{P}}$ 直接定義）の誤りを修復・確定する。
2. 一般分割 $\mathcal{K}^*(\mathbb{Q}) = \bigcup_{n \in \mathbb{N}} \mathcal{K}_n$ を許した上で $\mathbb{Q}$（または $Q_0, Q_1$）が `[L-0141]`(c) の組合せ被覆条件 $(*)$ を満たすか否かを ZFC で証明し、`Proj.IsM3(C_k(\mathbb{Q}, \{0, 1\}))` および `Proj.IsM3(C_k(\mathbb{Q}, \mathbb{R}))` の真偽を確定する。
3. もし `Proj.IsM3` が成立する場合には `Proj.IsM1` の成否（`Proj.IsM3 ∧ ¬Proj.IsM1` 反例となるか否か）を判定する。

**制約**：既閉領域（`[X-0034]`–`[X-0042]`, `[X-0047]`–`[X-0054]`, `[X-0058]`–`[X-0060]`）および `[L-0141]` 自体の再証明は行わない。提出前に作業メモ・非公開参照の除去、空空間処理、対偶と逆の区別を確認すること（`rounds/R11/plan.json` の `process_notes.prover` 参照）。

## 使える結果（状態つき）
### 形式検証済み（前提として使用可）
- `[L-0002]`：$M_3 \implies T_3$（$T_1$ かつ正則）。
- `[L-0003]`：$M_3$ 空間の単調増大層化写像 $S'(U, n)$。
- `[L-0004]`：部分空間における閉包・開拡張の基本性質。
- `[L-0005]`：$M_3$ 性の任意部分空間への遺伝性。
- `[L-0006]`：$M_1 \implies M_3$。
- `[L-0007]`：$M_3$ 空間の閉層化写像 $G(F, n)$。
- `[L-0013]`：$M_3 \implies$ 完全正規・単調正規。
- `[L-0020]`：可算正規空間における互いに素な閉集合の clopen 分離。
- `[L-0021]`：可算 $M_3$ 空間は clopen $\sigma$-CP 開基を持ち $M_1$（$C_k(\mathbb{Q}, \{0, 1\})$ は非可算ゆえ適用外）。
- `[L-0023]`：$M_3$ 空間の開被覆の $\sigma$-離散閉細分。
- `[L-0029]`：$\sigma$-クッション対開基を持つ $T_1$ 空間は $M_3$。
- `[L-0034]`：$M_3$ 空間の $g(n, x) := G(\{x\}, n)$ による収束条件 (C), (B)。
- `[L-0037]`：$M_3$ 空間の閉部分集合上の開拡張写像 $\kappa$。
- `[L-0039]`：$\mathbb{P} = \mathbb{N}^{\mathbb{N}}$ の基本円筒性質、clopen 分離、コンパクト性特徴付け（$K \subseteq K_b$）。
- `[L-0042]`：$\mathcal{I}_{\mathrm{ctbl}}(\mathbb{P})$ による $C_{\mathcal{I}_{\mathrm{ctbl}}}(\mathbb{P}, \mathbb{R})$ の $T_3$ 位相と $\varphi(\{\mathbf{1}\}) = \{0, 1\}^{\mathbb{N}}$。
- `[L-0054]`：第一可算空間の全点 CP 開近傍基。
- `[L-0061]`：$M_0$ 空間の任意部分空間への遺伝性。
- `[L-0084]`：$C_{\mathcal{K}}(X, \mathbb{R})$ の臨界集合 $K_r(U) \in \mathcal{K}$ と閉包性質。
- `[L-0086]`：$C_{\mathcal{K}}(X, \mathbb{R})$ の $\mathbf{0}$ における $\sigma$-CP 開近傍基の共通下限半径分解。
- `[L-0105]`：閉集合の $\sigma$-CP / $1$-CP 閉近傍基と推移的開近傍割当列の同値性。

### 非形式検証済み・形式未着手（前提として使用可）
- `[L-0141]`：非空 $0$ 次元可分距離空間 $X$（とくに $\mathbb{Q}, Q_0, Q_1$）に対し、`Proj.IsM3(C_k(X, ℝ))`、`Proj.IsM3(C_k(X, {0, 1}))`、および組合せ被覆条件 $(*)$（可算分割 $\mathcal{K}^*(X) = \bigcup_{n \in \mathbb{N}} \mathcal{K}_n$、写像列 $\varphi_n : \mathcal{K}_n \to \mathcal{K}^*(X)$、$\Phi_n : \mathcal{O}^*(X) \to \mathcal{K}(X)$ で $\Phi_n(V) \subseteq V$ かつ $V \cap K \neq \emptyset \implies \varphi_n(K) \cap \Phi_n(V) \neq \emptyset$）の 3 者は ZFC で同値。また $M_2$・`Proj.IsM1` からも $(*)$ が従う。
- `[L-0012]`：$M_3 \implies$ 閉層化 $G$ かつ $\sigma$-クッション対開基の存在。
- `[L-0062]`：非空位相空間 $X$ と距離空間 $M$ に対する $C_k(X, M)$ の一様収束位相一致と部分空間・閉部分空間一致。
- `[L-0127]`：$M_2 \implies M_3$、および $T_3$ 空間で $M_1 \iff$ 正則閉 $\sigma$-CP 準基。

### 草稿（未採択・使用不可）
- `R10-P1/D-L3`（検証判定：誤り）、`R10-P1/D-L4`（検証判定：重大な欠陥）、`R10-P1/D-L1`（検証判定：軽微な欠陥；要部は `[L-0141]` に統合済み）。前提として引用不可。

## 関係する行き止まり
- `[X-0058]`：孤立点なし可算 $0$ 次元可分距離空間に $X \neq \emptyset$ を仮定しないと $X = \emptyset$ で $C_k(\emptyset, \{0, 1\})$ が $1$ 点空間となり、`D-L3`(1)–(3)（開基性・非可算性・非第一可算性）がすべて偽。
- `[X-0059]`：$X_0 \subseteq \mathbb{P}$ で $\varphi_0(K) = K_{b_K}$ に対し辞書式最小 $1$ 点選択 $\Phi_0(V)$ をとると、$V = \{u_{0, 1}, u_{1, 0}\}$, $K = \{u_\infty, u_{1, 0}\}$ で $b_K(0) = 0$ より $\varphi_0(K) \cap \Phi_0(V) = \emptyset$ となり破綻（$i < N$ ごとの最小 $j_i$ の有限集合値が必要）。
- `[X-0060]`：$Y_0 = C_k(X_0, \{0, 1\})$ で $f = \mathbf{1}_U$ に対し $K$ 上のみ $A_n \cap K = U \cap K$ と一致させても、$K = \{u_\infty\}, U = \{u_{0, j}\}$ で $A_n = \emptyset$ となり $T_n(f) \notin N(\mathbf{0}; K_b)$ となる（$K_b$ 上の一致が必要）。
- `[X-0053]`：$C_k(2^\omega, B)$ と $C_k(\mathbb{P}, B)$ はいずれも $\neg\mathrm{Proj.IsM3}$。
- `[X-0054]`：全点 $G_\delta$ の非可算正規 $T_1$ 空間 $X$ 上の $C_p(X, \mathbb{R})$ は $\neg\mathrm{Proj.IsM3}$。
- `[X-0034]`–`[X-0042]`, `[X-0047]`–`[X-0052]`：4 組の $(\mathbb{P}, 2^\omega)$ 上 $C_{\mathcal{K}}(X, \mathbb{R}), F_{[0, 1]}$ の局所構成および箱積・非可算 Tychonoff 積・$\sigma^{\mathrm{box}}$ 積の既閉対象（再試行禁止）。

## これまでの試行（視点に沿って）
- `R10-P1/D-L2` は `[L-0141]` として確定済み。`R10-P1/D-L3`, `D-L4` は目標 1 に挙げた欠陥を修復すれば確定可能と評価されている（`rounds/R10/verdicts/P1.json`）。
- 文献背景（`literature/requests/Q-0017.md` §1）：Nyikos（全コンパクト集合が可算な $0$ 次元可分距離空間 $X$ で $C_k(X, \mathbb{R})$ が $M_3 \iff X$ が散在的 [確認済み、巻号要確認]）および Reznichenko (2008)（可分距離空間 $X$ で $C_k(X, \mathbb{R})$ が $M_3 \iff X$ が Polish [確認済み、細部要確認]）によれば $C_k(\mathbb{Q}, \mathbb{R})$ は非 $M_3$ であり、`[L-0141]` と合わせると $\mathbb{Q}, Q_0, Q_1$ 上で条件 $(*)$ は不成立と見込まれる。ただし原論文証明細部は未閲覧のため、ZFC による自己完結証明が必要である。

## まだ答えの出ていない小さな問い
1. `R10-P1/D-L3` および `R10-P1/D-L4` の全欠陥を修復した自己完結版が検証に合格するか。
2. $X \in \{\mathbb{Q}, Q_0, Q_1\}$ において、任意の可算分割 $\mathcal{K}^*(X) = \bigcup_{n \in \mathbb{N}} \mathcal{K}_n$ と写像列 $\varphi_n, \Phi_n$ に対し条件 $(*)$ が成立するか否か（とくに一般分割下での対角線／非散在性による $(*)$ 否定を ZFC で構成できるか）。
3. もし $(*)$ が成立する場合、$C_k(\mathbb{Q}, \{0, 1\})$ は `Proj.IsM1` を満たすか否か。

## 参照ファイル
- `c:/strategy-c/m3-m1/problem/PROBLEM.md`
- `c:/strategy-c/m3-m1/problem/SPEC.md`
- `c:/strategy-c/m3-m1/rounds/R11/plan.json`
- `c:/strategy-c/m3-m1/rounds/R10/drafts/P1.md`
- `c:/strategy-c/m3-m1/rounds/R10/verdicts/P1.json`
- `c:/strategy-c/m3-m1/ledger/ledger.jsonl`
- `c:/strategy-c/m3-m1/ledger/dead_ends.jsonl`
- `c:/strategy-c/m3-m1/literature/SURVEY.md`
- `c:/strategy-c/m3-m1/literature/requests/Q-0017.md`