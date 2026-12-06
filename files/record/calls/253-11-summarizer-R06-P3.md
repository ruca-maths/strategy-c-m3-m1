<ブリーフィング R06-P3>
## 目標
$Y_{\mathrm{ctbl}}:=C_{\mathcal{I}_{\mathrm{ctbl}}}(\mathbb{P},\{0,1\})$（`[L-0048]`(2) より `Proj.IsM3`・$T_3$）で、`[X-0023]`・`[X-0029]` による固定 $\omega$-型重み戦略の ZFC 否定を受け、各 $W\in\mathrm{CO}(\mathbb{P})$ の補集合木／$\mathcal{M}(W)$ 整礎木の CB・Lusin–Sierpiński 階数 $\alpha<\omega_1$ 依存の代表元選択写像（または $M_0$/$M_1$ 開基）が `[L-0059]`(2),(3) を満たし得るか ZFC で決着させる（肯定構成、または高階戦略も含む不可能性／$\neg\,\mathrm{Proj.IsM1}(Y_{\mathrm{ctbl}})$ を証明；独立なら仮定を特定）。

### 自己点検チェックリスト（`rounds/R05/advisor.json` #5）
1. **引用厳禁**：`[X-*]` を主張・証明の前提/根拠に絶対引用しない（必要事実は `[L-*]` か草稿内証明）。他補題の内部ステップ番号も引用せず公開主張適用か自己完結記述にする。
2. **清書**：推敲メモ（「待て：」「ちょっと待って」等）を全削除し、自己点検で見つけた飛躍は必ず本文修正して提出。
3. **階数・検算**：基底($0$)・後続($\alpha+1$)・極限($\lambda<\omega_1$)の全階数/順序数ケースを明示検証し、定数・不等式を具体例で検算。一般開集合を $U=\overline{U}$ と誤記しない。
4. **帰納・切片**：帰納上限のオフバイワン、部分/全体空間の開基混同、中間切片（$l\ge 2$ 等）の極大性確認を走査。

## 使える結果（状態つき）
既定着補題は再証明不要。
- **形式検証済み**：`[L-0005]`（$M_3$ 遺伝性）、`[L-0006]`（$M_1\implies M_3$）。
- **非形式検証済み**：
  - `[L-0039]`：$[s]$ clopen・木構造 (1)、clopen 分離 (2)、コンパクト $\iff$ 閉かつ $\subseteq K_b$ (3)。
  - `[L-0042]`：$\mathcal{I}_{\mathrm{ctbl}}(\mathbb{P})$ イデアル性・$\tau_p\subsetneq\tau_{\mathcal{I}_{\mathrm{ctbl}}}\subsetneq\tau_k$ (1)、$\varphi$ 非閉性 (2)。
  - `[L-0048]`：$C_{\mathcal{I}_{\mathrm{ctbl}}}(\mathbb{P},\mathbb{R})$ の `Proj.IsM3`・非可算・非 $\sigma$-離散・全点非第一可算 (1)、$Y_{\mathrm{ctbl}}$ の `Proj.IsM3`・$2^\omega$ 版閉レトラクト埋込 (2)。
  - `[L-0055]`：$\Gamma(K)$ の $\mathcal{I}_{\mathrm{ctbl}}(\mathbb{P})$ 閉性・冪等性。
  - `[L-0056]`：$Y_{\mathrm{ctbl}}$ の $T_3$・$N(f;K)$ clopen・$T_A$ 同相 (1)、CP 点別同値条件 (3)。
  - `[L-0059]`：$\mathcal{F}_{\mathrm{cyl}}$ 可算稠密 (1)、$N(\emptyset;L)$ 型 $\sigma$-CP 基 $\implies M_0$ (2)、一般 $\sigma$-CP 開基 $\implies\exists K_{n,W}\in\mathcal{I}_{\mathrm{ctbl}}(\mathbb{P}),\,\forall K,\,\exists n,L,\,\forall W\in\mathrm{CO}(\mathbb{P}),\,(W\cap K\neq\emptyset\implies W\cap K_{n,W}\cap L\neq\emptyset)$ (3)。
  - `[L-0065]`：$C_k(\mathbb{P},\{0,1\})$ の $\mathrm{CO}(\mathbb{P})$ 表示・CP 特徴付け (5)。
  - `[L-0080]`：`[L-0059]`(3) 単元版 $\implies\exists n^*,t_0,\,A=\{x\in[t_0]:n(x)=n^*\}$ が $\forall s\succeq t_0$ で $A\cap[s]$ 非第一類（非可算・稠密）。
  - `[L-0081]`：各 $Y_j\subseteq[t_0^\frown j]$ 非可算交差 $\implies$ 任意有限 $N\ge 1$ の近傍版有限自由列存在。
  - `[L-0082]`：単元割当 $z\mapsto L_z$ への近傍版無限自由列の反例。
  - `[L-0083]`：`[L-0080]` の $n^*$ で $\sup_{W\in\mathrm{CO}(\mathbb{P})}|K_{n^*,W}|=\infty$。
- **使用不可**：`C-R05-20`・`C-R05-21` は R05 軽微欠陥で未採択（R06-P1 修復中）につき引用不可。

## 関係する行き止まり
- `[X-0023]`（R04-P3）：有限重み $w(s)=\max(\{|s|\}\cup\{s(i)\}),\,\mu(s)=\max\{s(i)\}$ や辞書順最小点による代表元選択が $\mathcal{I}_{\mathrm{ctbl}}(\mathbb{P})$ の $\mathbf{0}$-CP 族を与える主張は偽。$y(i)=i$ の $W_l=[(l-1,0)]\cup[y|_l]$（$l\ge 1$）と $W_j=[(0,j)]\cup[(1)]$ に対する代表元列が閉離散列となり非コンパクト化するため。
- `[X-0029]`（R05-P3）：層別・有限原像の $\omega$-型重み $w_n:\mathbb{N}^{<\mathbb{N}}\to\mathbb{N}$ と定数上界 $M_n$ で $\mathcal{M}(W)$ から最小重み高々 $M_n$ 個と交わる $K_{n,W}$ を選ぶ `[L-0059]`(3) 戦略は偽。`[L-0080]` の $n^*$ と $y\in A\cap[t_0^\frown 0]$ に対し $k=k_0(y)$ と $w_{n^*}(y|_{|t_0|+1+l})>\max_{k\le j<k+M_{n^*}}w_{n^*}(t_0^\frown j)$ なる $l\ge 1$ で $W_{k,l}(y):=[y|_{|t_0|+1+l}]\cup\bigcup_{j\ge k}[t_0^\frown j]$ をとると、$\mathcal{M}(W_{k,l}(y))=\{y|_{|t_0|+1+l}\}\cup\{t_0^\frown j:j\ge k\}$ で $[y|_{|t_0|+1+l}]\cap K_{n^*,W_{k,l}(y)}=\emptyset$ となり交差条件に矛盾するため。
- `[X-0028]`（R05-P3 / `[L-0082]`）：単元割当 $z\mapsto L_z$ のみから常に近傍版無限自由列を得る主張は偽。稠密列 $\{d_{j,m}\}$ による $L_z:=\{z\}\cup\{d_{j,m}:j<i,m\le i\}$ が最小添字近傍と必ず交わるため。

## これまでの試行（視点に沿って）
- R02〜R04 で $C_k(\mathbb{P},\{0,1\})$・$Z_2$ は $M_0$ となったが、$Y_{\mathrm{ctbl}}$ では $\varphi$ が閉じず（`[L-0042]`(2)）、有限重み・辞書順規則も閉離散列で失敗（`[X-0023]`）。
- R05-P3 で `[L-0080]`・`[L-0083]` を得た一方、単元無限自由列化は `[X-0028]` で封じられ、層別 $\omega$-重み $w_n$＋定数上界 $M_n$ 戦略も深い孤立枝 $y|_{|t_0|+1+l}$ と無数の浅い枝 $t_0^\frown j$ の競合で破綻した（`[X-0029]`）。
- R05-P3 草稿は未宣言 `[L-0059]`(3) 参照・内部ステップ引用・`U=\overline{U}` 誤記・$l\ge 2$ 中間切片の極大性省略で不採択（`C-R05-20`, `C-R05-21`）。**敗因**：$W\in\mathrm{CO}(\mathbb{P})$ の整礎木階数 $\alpha<\omega_1$ を有限原像 $\omega$-重みに潰した点。

## まだ答えの出ていない小さな問い
1. $W\in\mathrm{CO}(\mathbb{P})$（$\operatorname{Bd}(W)=\emptyset$）の補集合木／$\mathcal{M}(W)$ 整礎木の CB・LS 階数 $\alpha<\omega_1$ 依存の代表元選択や開基構成は `[L-0059]`(2),(3) を満たし得るか？
2. 逆に、`[L-0080]` の Baire 局所化や非単元 $K$ への `[L-0059]`(3) 適用で、全階数 $\alpha<\omega_1$（基底・後続・極限）依存戦略も ZFC で破綻するか、特定の極限階数で障害回避可能か？
3. $Y_{\mathrm{ctbl}}$ で `[L-0059]`(2)（$N(\emptyset;L)$ 型基）と (3)（一般開基）に真の乖離はあるか？

## 参照ファイル
- `problem/SPEC.md`, `rounds/R06/plan.json`, `rounds/R05/advisor.json`
- `ledger/ledger.jsonl`（`L-0039`, `L-0042`, `L-0048`, `L-0055`, `L-0056`, `L-0059`, `L-0065`, `L-0080`〜`L-0083`）
- `ledger/dead_ends.jsonl`（`X-0023`, `X-0028`, `X-0029`）
- `rounds/R05/verdicts/C-R05-20.json`, `rounds/R05/verdicts/C-R05-21.json`
</ブリーフィング R06-P3>
