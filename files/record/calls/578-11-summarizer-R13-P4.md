# ブリーフィング R13-P4

## 目標
主定理 $M_3 \implies M_1$ における非閉・非可算・非閉離散な非 CP 点集合 $E_{\neg\mathrm{CP}} := \{p \in X : p \text{ は } X \text{ で CP 開近傍基を持たない}\}$ の境界蓄積ギャップを埋めるため、R12 不採択候補 `C-R12-18`（`R12-P2/D-L4`）と `C-R12-14`（`R12-P4/D-L4`）の境界蓄積十分条件のみを、台帳確定済みの `[L-0164]`–`[L-0167]` 等へ接続して自己完結に修復する。疎閉境界 $M_N := \operatorname{Bd}_X(N)$ 上の交差 $K_M := M_N \cap \operatorname{cl}_X(E_{\neg\mathrm{CP}})$ と外部からの局所蓄積 $F_{\mathrm{loc}} \subseteq \operatorname{cl}_X((E_{\neg\mathrm{CP}} \setminus M_N) \cap U_0)$ を許容し、一般 $M_3$ 空間を $M_1$ 化する統一条件へ直結させる（副目標拡張や他領域の `C-R12-07, 09, 10, 11, 13, 19` は回収しない）。

## 使える結果（状態つき）

### 形式検証済み
- `[L-0002]`（非形式検証済み/形式検証済み）：$M_3 \implies T_3$（$T_1$ かつ正則）。
- `[L-0004]`（形式検証済み/検証済み）：部分空間 $Y \subseteq X$ での閉包公式 $\overline{A}^Y = \overline{A}^X \cap Y$。
- `[L-0005]`（非形式検証済み/形式検証済み）：$M_3$ 性の任意部分空間への遺伝。
- `[L-0007]`（非形式検証済み/形式検証済み）：閉層化写像 $G(F, n)$ の存在と条件 (1)–(4)（(4) は点外尾部排除）。
- `[L-0013]`（形式検証済み/検証済み）：$M_3$ 空間の完全正規性・単調正規分離写像 $H(A, B)$。
- `[L-0023]`（非形式検証済み/形式検証済み）：$M_3$ 空間の開被覆の $\sigma$-離散閉精密化。
- `[L-0035]`（非形式検証済み/形式検証済み）：$M_3$ 空間の $\sigma$-離散閉ネットワーク $\mathcal{N} = \bigcup_r \mathcal{N}_r$ の存在。
- `[L-0053]`（非形式検証済み/形式検証済み）：(a) 正則閉 CP 族の内部族の CP 性、(b) 境界 $\operatorname{Bd}(H)$ から $H$ への外開基継承。
- `[L-0054]`（非形式検証済み/形式検証済み）：第一可算空間の全点での CP 開近傍基。
- `[L-0105]`（形式検証済み/検証済み）：閉集合の $\sigma$-CP / 1-CP 閉近傍基と推移的開近傍割当列の同値。

### 非形式検証済み（形式: 未着手）
- `[L-0022]`, `[L-0024]`, `[L-0025]`：$\sigma$-閉離散 $\iff \sigma$-離散、集団正規性、パラコンパクト性・局所有限開拡大。
- `[L-0026]`：CP 性の局所有限貼合せ (a) と $G(F, n)$ 階層貼合せ (b)。
- `[L-0032]`, `[L-0033]`：外開基の可算閉和・局所有限和保存、$\sigma$-局所有限閉網全元の $\sigma$-CP 外開基による $M_1$ 化。
- `[L-0073]`：閉 CP 族 $\mathcal{B}$ に対する同時稠密 $\sigma$-閉離散列 $D = \bigcup_n D_n$（$\overline{B \cap D} = B$）。
- `[L-0129]`, `[L-0139]`, `[L-0143]`, `[L-0146]`：$M_3 = M_2$、全点 CP 開近傍基下での $M_1$ 性、$X \setminus E$ が $M_1$ のときの $\mathcal{O}_{\mathrm{ext}}$ 存在、余コンパクト一様分離。
- `[L-0151]`, `[L-0152]`：非 $M_1$ な $M_3$ 空間での $E_{\neg\mathrm{CP}} \neq \emptyset$、$\sigma$-CP 閉近傍基の 1-CP 昇格、コンパクト集合の 1-CP 閉近傍基。
- `[L-0155]`：(1) $\operatorname{cl}_X(E_{\neg\mathrm{CP}} \setminus M) \cap M = \emptyset$ 下での疎閉境界変換、(2) 局所孤立補空間。
- `[L-0157]`：(1) コンパクト $M_3$ 空間の第 2 可算性・距離化可能性・$M_1$ 性。
- `[L-0164]`（旧 `C-R12-12`）：疎閉境界の (1) 局所高々可算コンパクト許容型変換、(2) 疎境界密度許容型変換、(3b) $M_1$ 十分条件。
- `[L-0165]`（旧 `C-R12-15`）：$X \setminus E$ が $M_1$ な閉特異点 $E$ の局所 $\sigma$-離散 / $\sigma$-局所有限閉網 / 分解による $M_1$ 化。
- `[L-0166]`（旧 `C-R12-16`）：$X \setminus E$ 全点 CP な閉集合 $E$ に対し $M \subseteq X \setminus E$ の閉近傍基から開外開基への変換。
- `[L-0167]`（旧 `C-R12-17`）：(1)(a) 可算外・閉近傍基の 1-CP 化、(1)(b) $\sigma$-CP 外開基の有限和保存、(2) 直接 $M_1$ 版 `[L-0144]`。

**使用不可**：`C-R12-14`, `C-R12-18`（および `C-R12-07, 09, 10, 11, 13, 19`）は R12 不採択のため前提に使えない。

## 関係する行き止まり
- `[X-0024]`：$X \setminus F$ 上の固定単一局所有限開被覆だけでは外開基構成が破綻し、$G(F, n)$ 等の層別制御が必要。
- `[X-0025]`：一般閉集合 $M$ で $G(M, n)$ 内の局所有限閉族の任意和をとると $M = \{p\}$ でも第一可算性を強制し、$S_\omega$ 等で破綻する。
- `[X-0026]`：$\mathcal{U}(p) \mid G := \{U \cap G : U \in \mathcal{U}(p)\}$ は $\mathbb{R}^2$ でも CP 性を失うため、包含制限 $\{U \in \mathcal{U}(p) : U \subseteq G\}$ が必要。
- `[X-0027]`：稠密集合 $D$ に対する $\bigcup_{p \in D} G(\{p\}, n)$ が全体や任意閉集合を覆うとは限らない。
- `[X-0057]`, `[X-0070]`：全点 CP な $M_2$・コンパクト $M_3$・局所コンパクト／$k_\omega$ な $M_3$ はすべて $M_1$ であり、未決着領域は $E_{\neg\mathrm{CP}} \neq \emptyset$ かつ非 $k_\omega$ の場合に限られる。

## これまでの試行（視点に沿って）
部分成功として、非 $M_1$ 空間には $E_{\neg\mathrm{CP}} \neq \emptyset$ が必須であり（`[L-0151]`）、高々可算閉 $E_{\neg\mathrm{CP}}$（`[L-0143]`(3), `[L-0151]`(3)）や疎閉境界からの閉離条件 $\operatorname{cl}_X(E_{\neg\mathrm{CP}} \setminus M) \cap M = \emptyset$（`[L-0155]`(1)）は肯定解決済みである。さらに R12 では非閉・非可算・非閉離散 $E_{\neg\mathrm{CP}}$ の基盤 `[L-0164]`–`[L-0167]` が確定した（文献照会 `[Q-0018]` でも `E_{\neg\mathrm{CP}}` 分離型の局所条件は台帳独自と確認）。

これらを統合して一般 $M_3 \implies M_1$ 統一条件を目指した `C-R12-18` と `C-R12-14` は、当時未検証の `C-R12-12, 15, 16, 17` への依存と以下の不備により「軽微な欠陥」と判定され不採択となった。

1. **`C-R12-18`（`R12-P2/D-L4`）の到達点と不足**：
   - 1 個の $\sigma$-CP 成分を許す可算閉和保存 (1)、$K_M := M \cap \operatorname{cl}_X(E_{\neg\mathrm{CP}})$ の閉層化切り分け $M_k := M \setminus G_X(K_M, k)$ による外開基定理 (2)、$M_1$ 十分条件 (3)(A)–(C) が構成された。
   - 不足点：(i) 旧 `C-R12-15, 16, 17` 依存の確定補題（`[L-0165]`, `[L-0166]`, `[L-0167]`）または自己完結導出（減少列化・有限和、および (3)(B)(ii) の疎閉集合に対する `[L-0155]`(1) 直接適用）への置換；(ii) (2)(b) 例示「$K_M \setminus C_0$ が高々可算または $\sigma$-閉離散」について、残余集合が $X \setminus E_{\neg\mathrm{CP}}$ に属すること（$K_M \cap E_{\neg\mathrm{CP}} \subseteq C_0$ の明示、または $C_0 := K_M \cap E_{\neg\mathrm{CP}}$ 固定）の補記。
2. **`C-R12-14`（`R12-P4/D-L4`）の到達点と不足**：
   - 統合境界分解による $M_1$ 十分条件 (1)、コンパクト $K$ の距離化 (2a)（`[L-0157]`(1) 確定）、$F_{\mathrm{loc}} \subseteq K := \operatorname{cl}_X((E_{\neg\mathrm{CP}} \setminus M) \cap U_0)$ の「可算 CP 局所被覆表現条件」と 2 拡張クラス (2b)(i)(ii) が構成された。
   - 不足点：(i) 旧 `C-R12-12` 依存の `[L-0164]`（および自己完結証明）への置換；(ii) 手順 4 の $Y := X \setminus (M \cup F_{\mathrm{bad}})$ 内の閉離散代表点が $Y$ 境界に集積し得るため、検証記録では $T_j := X \setminus G_X(X \setminus Y, j)$ による切り出し（$D_{m, a} \cap T_j$ の $X$-閉離散化）の欠落が指摘された；(iii) 手順 4 の $\mathcal{W}_{m, \vec{r}}$ の CP 性で良好部分 $W^{\mathrm{good}}$ 単独の CP 性に頼る飛躍があり、$x \in F'$ と $x \notin F'$ に分けて `[L-0007]`(4) の尾部除去と有限個例外 CP 族を用いる全体直接証明が必要とされた；(iv) (2b)(i) 括弧内の高々可算 $K$ の代替条件にコンパクト性が抜けており、「高々可算かつコンパクト」の明記（および手順 3 を自己完結維持する場合は距離化の細部補完）が必要とされた。

なお両者を統合しても、$K_M$ や $F_{\mathrm{loc}}$ が非可算・非コンパクトで可算 CP 局所被覆表現を欠く一般ケースは主定理の未決着ギャップとして残る。

## まだ答えの出ていない小さな問い
1. `C-R12-18`(2)(b) で $K_M \cap E_{\neg\mathrm{CP}} \subseteq C_0$ を明記した上、確定済みの `[L-0165]`–`[L-0167]` と `[L-0155]`(1) へ接続したとき、境界分解 (3)(A)–(C) のうちどの範囲まで重複なく簡潔化できるか。
2. `C-R12-14`(2b) で $T_j := X \setminus G_X(X \setminus Y, j)$ による $X$-閉離散代表点構成と `[L-0007]`(4) の尾部除去を用いて $\mathcal{W}_{m, \vec{r}}$ の CP 性を完結させたとき、`C-R12-18`(2) の層化切り分けと単一の統一境界条件に融合できるか。
3. 上記統一条件の外側（$M_N \cap \operatorname{cl}_X(E_{\neg\mathrm{CP}})$ と $F_{\mathrm{loc}}$ が非可算・非コンパクトかつ局所被覆表現を持たない場合）に残る最小の障害は何か。

## 参照ファイル
- 問題・仕様：[PROBLEM.md](file:///c:/strategy-c/m3-m1/problem/PROBLEM.md), [SPEC.md](file:///c:/strategy-c/m3-m1/problem/SPEC.md)
- 台帳要約・正本：[ledger_view_R13.txt](file:///c:/strategy-c/m3-m1/record/scratch/ledger_view_R13.txt), [ledger.jsonl](file:///c:/strategy-c/m3-m1/ledger/ledger.jsonl)
- 行き止まり：[dead_ends_view_R13.txt](file:///c:/strategy-c/m3-m1/record/scratch/dead_ends_view_R13.txt)
- R12 原文・判定：[r12_rejected_R13.txt](file:///c:/strategy-c/m3-m1/record/scratch/r12_rejected_R13.txt), [audit.json](file:///c:/strategy-c/m3-m1/rounds/R12/audit.json), [C-R12-14.json](file:///c:/strategy-c/m3-m1/rounds/R12/verdicts/C-R12-14.json), [C-R12-18.json](file:///c:/strategy-c/m3-m1/rounds/R12/verdicts/C-R12-18.json)
- 文献情報：[SURVEY.md](file:///c:/strategy-c/m3-m1/literature/SURVEY.md), [Q-0018.md](file:///c:/strategy-c/m3-m1/literature/requests/Q-0018.md)
