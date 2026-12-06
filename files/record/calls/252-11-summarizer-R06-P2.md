<ブリーフィング R06-P2>
## 目標
`problem/SPEC.md` §2（`Type 0`, ZFC）の下、`[L-0048]`(2) より `Proj.IsM3`・非可算・非 $\sigma$-離散・全点非第一可算な $Y_{\mathrm{ctbl}}:=C_{\mathcal{I}_{\mathrm{ctbl}}}(\mathbb{P},\{0,1\})$ につき $\neg\mathrm{Proj.IsM1}(Y_{\mathrm{ctbl}})$ の ZFC 真偽（独立性があればその仮定）を決着する。既定着補題の再証明は不要。

## 使える結果（状態つき）
- **形式検証済み**: `[L-0002]`（$M_3\Rightarrow T_3$）, `[L-0005]`（$M_3$ 部分空間遺伝）, `[L-0006]`（$M_1\Rightarrow M_3$）。
- **非形式検証済み（形式未着手）**:
  - `[L-0039]`: $[s]$ clopen 可算開基、閉開分離、コンパクト $\iff$ 閉かつ $K\subseteq K_b$。
  - `[L-0042]`: $\mathcal{I}_{\mathrm{ctbl}}(\mathbb{P})$ イデアル性・有効 $T_3$ 位相；累積最大値 $\varphi$ は非閉。
  - `[L-0048]`(2): $Y_{\mathrm{ctbl}}$ は `Proj.IsM3`・非可算・非 $\sigma$-離散・全点非第一可算 $T_3$、$C_{\mathcal{I}_{\mathrm{ctbl}}}(2^\omega,\{0,1\})$ を閉レトラクト埋込。
  - `[L-0055]`: $\Gamma(K)=K\cup\{s^\frown 0^\omega:[s]\cap K\neq\emptyset\}$ はコンパクト・冪等で $\mathcal{I}_{\mathrm{ctbl}}$ に閉。
  - `[L-0056]`: $N(f;K)$ clopen、$T_A(B)=B\triangle A$ 同相；(3) $\mathcal{A}$ CP $\iff\forall y,\,y\notin\overline{\bigcup\{A\in\mathcal{A}:y\notin\overline{A}\}}$。
  - `[L-0059]`: (1) $\mathcal{F}_{\mathrm{cyl}}$ 可算稠密；(2) $N(\emptyset;L)$ 型 $\sigma$-CP 基 $\Rightarrow M_0\subseteq\mathrm{IsM1}$；(3) 一般 $\sigma$-CP 開近傍基 $\Rightarrow \exists K_{n,W}\in\mathcal{I}_{\mathrm{ctbl}}$ で $\forall K\in\mathcal{I}_{\mathrm{ctbl}},\,\exists n,L\in\mathcal{I}_{\mathrm{ctbl}},\,\forall W\in\mathrm{CO},\,(W\cap K\neq\emptyset\Rightarrow W\cap K_{n,W}\cap L\neq\emptyset)$。
  - `[L-0060]`: $[t_0]$ 稠密・非可算 $Y_0$ と非可算 $Y_1$ の $L_z\in\mathcal{I}_{\mathrm{ctbl}}$ に $x\notin L_y\land y\notin L_x$ 対あり。
  - `[L-0065]`: 全コンパクト版 $C_k(\mathbb{P},\{0,1\})$ の $2^\omega$ 閉埋込・非 $\sigma$-離散・$\mathcal{N}_{\mathbf{0}}$ 非 CP 性。
  - `[L-0080]`: `[L-0059]`(3) の $\{x\}$ 条件で $(n^*,t_0)$ 存在、$A=\{x\in[t_0]:n(x)=n^*\}$ は全 $s\succeq t_0$ で $A\cap[s]$ 非第一類（非可算・稠密）。
  - `[L-0081]`: 全円筒と非可算交差する $Y_j\subseteq[t_0^\frown j]$ と $L_z\in\mathcal{I}_{\mathrm{ctbl}}$ で任意有限 $N\ge 1$・相異なる $j_i$ に $x_i\in Y_{j_i},[s_i]\subseteq[t_0^\frown j_i],\,i\neq k\Rightarrow[s_k]\cap L_{x_i}=\emptyset$。
  - `[L-0082]`: 単元割当に対する近傍無限自由列の ZFC 反例。
  - `[L-0083]`: `[L-0080]`・`[L-0081]` より $\sup_{W\in\mathrm{CO}}|K_{n^*,W}|=\infty$。
- **使用不可（草稿・修復中）**: `C-R05-20`（深枝強制・$\omega$-重み否定）, `C-R05-21`（交差枝数非有界性・$C_p$ 非 $M_1$）は R06-P1 修復中のため使用不可。

## 関係する行き止まり
- `[X-0023]`（後半）: 有限重み $w(s),\mu(s)$・辞書順最小 $\alpha(W)$ 選択は閉離散列を生じ $\mathcal{I}_{\mathrm{ctbl}}$ 外へ逸脱（前半は $C_{\mathcal{K}}(X_\Sigma,\mathbb{R})$ の $\Gamma$-球非 CP）。
- `[X-0028]`（台帳 `[L-0082]`）: $[t_0^\frown j]$ の稠密列 $D_j=\{d_{j,m}\}$ で $L_z:=\{z\}\cup\{d_{j,m}:j<i,m\le i\}$（$z\in[t_0^\frown i]$）とおくと無限 $I$ の最小 $k$ の $[s_k]$ が $d_{k,m_0}\in L_{x_i}$ を含み単元由来無限自由列は ZFC 不可能。
- `[X-0029]`: 層別・有限原像の $\omega$-型重み $w_n$ と定数上界 $M_n$ の選択は $W_{k,l}(y)=[y|_{|t_0|+1+l}]\cup\bigcup_{j\ge k}[t_0^\frown j]$ での必須配置 $[y|_{|t_0|+1+l}]\cap K_{n^*,W_{k,l}(y)}\neq\emptyset$ と矛盾（R05-P3/D-L5(2)）。

## これまでの試行（視点に沿って）
- **部分成功**: `[L-0059]`(3) に単元 $\{x\}$ のみを入れても ZFC で `[L-0080]`（Baire 局所化 $(n^*,t_0)$ と非第一類 $A$）、`[L-0081]`（任意有限 $N$ 分離）、`[L-0083]`（$\sup_W|K_{n^*,W}|=\infty$）が得られた。
- **不足点**: `[L-0082]`（`[X-0028]`）により単元 $\{x\}$ のみから近傍版無限自由列は構成不能で、`[X-0029]` で $\omega$-重み戦略も否定されたが、一般の $K_{n,W}$ 割当を単元のみで否定できるかは未決。
- **未活用の強み**: `[L-0059]`(3) は**非単元を含む全 $K\in\mathcal{I}_{\mathrm{ctbl}}$**（収束列、CB 階数 $\ge 2$、深枝と無限枝交差の結合族等）に $(n(K),L_K)$ 条件を課す。非単元強制で $K_{n,W},L_K$ のコンパクト性・高々可算性との矛盾（または ZFC 独立性）を突く道が未開拓。

## まだ答えの出ていない小さな問い
1. 非単元の $K\in\mathcal{I}_{\mathrm{ctbl}}$（収束列、CB 階数 $\ge 2$、$A$ 内点列閉包等）を `[L-0059]`(3) に適用し、$K_{n,W},L_K$ のコンパクト性・高々可算性に矛盾を導けるか？
2. `[L-0080]`〜`[L-0083]` から `[L-0082]` を回避する強対角線強制は ZFC で閉じるか、基数不変量（$\mathfrak{b},\mathfrak{d},\mathrm{MA},\mathrm{CH}$）への独立性が現れるか？
3. `[X-0023]`・`[X-0029]` を免れる $\omega_1$ 階数依存選択等で $K_{n,W}$ や $\sigma$-CP 開近傍基を構成し得る障害は何か？

## 参照ファイル
- `problem/SPEC.md`, `ledger/ledger.jsonl`（`L-0039,L-0042,L-0048,L-0055,L-0056,L-0059,L-0060,L-0065,L-0080`〜`L-0083`）, `ledger/dead_ends.jsonl`（`X-0023,X-0028,X-0029`）
- `ledger/proofs/L-0059.md`, `L-0080.md`〜`L-0083.md`；参考（使用不可）：`rounds/R05/drafts/P3.md`, `rounds/R05/verdicts/P3.json`
- **提出前自己点検チェックリスト（R05 顧問提言 #5・厳守）**:
  1. `[X-xxxx]`（`dead_ends.jsonl`）は補題の主張・証明に**引用厳禁**（必要なら `[L-0082]` 等を引くか草稿内証明）。`[L-0080]` 等の内部ステップ番号参照も禁止。
  2. 「待て：」「ちょっと待って」「厳密に修正しよう：」等の下書きメモを完全削除し、自己点検で見つけた論理飛躍は必ず本文を修正して提出。
  3. 定数・開包摂不等式は具体数値を 1 組代入して検算し、一般開集合 $U$ を $U=\overline{U}$ と誤記していないか点検。
  4. 帰納添字上限（$k=1..N-2$ か $N-1$ か）、部分空間と全体空間の開基の区別、中間長切片（$l\ge 2$ の $v=y|_{|t_0|+l}$ 等）を全走査。
</ブリーフィング R06-P2>
