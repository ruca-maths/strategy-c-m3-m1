<ブリーフィング R06-P1>
## 目標
R05 未定着 4 件を台帳補題の再証明なしに自己完結した独立補題 `D-L1`〜`D-L4` として修復する(`SPEC.md` §2 準拠、`[X-0022]`,`[X-0023]`,`[L-0080]` 内部ステップ参照禁止):
1. `D-L1`(`C-R05-20`): $Y_{\mathrm{ctbl}}$ 孤立枝強制・$\omega$ 型重み選択否定
2. `D-L2`(`C-R05-21`): $Y_{\mathrm{ctbl}}$ 交差枝非有界・$C_p(\mathbb{P},\{0,1\})$ 非 $M_1$
3. `D-L3`(`C-R05-26`): $2^\omega$ 可算閉族の自由集合
4. `D-L4`(`R05-P4/D-L7`): $F_{[0,1]}$ と $F_{\mathrm{prod}}$ の $M_0$/`Proj.IsM3`/`Proj.IsM1`/$\Gamma$ 球非 CP 判定

## 使える結果（状態つき）
### 形式検証済み
- `[L-0002]` $M_3\implies T_3$, `[L-0005]` $M_3$ 部分空間は $M_3$, `[L-0006]` $M_1\implies M_3$
### 非形式検証済み（再証明不要; $I_P:=\mathcal{I}_{\mathrm{ctbl}}(\mathbb{P}), I_2:=\mathcal{I}_{\mathrm{ctbl}}(2^\omega)$）
- `[L-0039]` $\mathbb{P}=\mathbb{N}^\mathbb{N}$: (1)$[s]$ clopen 可算開基・交わり包含, (2)閉$\subseteq$開の clopen 分離, (3)コンパクト$\iff$閉かつ $K\subseteq K_b$
- `[L-0042]` $I_P$ は単元・$\emptyset$・有限合併・閉交わり閉, $C_{I_P}(\mathbb{P},\mathbb{R})$ は $T_3$
- `[L-0047]`〜`[L-0049]` $C_k(\mathbb{P},\mathbb{R}), C_{I_P}(\mathbb{P},\mathbb{R}), C_{I_2}(2^\omega,\mathbb{R}), C_{\mathcal{K}_P}(\mathbb{P})$(非空完全コンパクト $P\subseteq\mathbb{P}\setminus Q_0$) は `Proj.IsM3`($T_3$); `[L-0048]`(2) $\{0,1\}$ 版も `IsM3` のみ($M_0$ なし)
- `[L-0056]` $\mathcal{K}\subseteq\mathcal{K}(X_\Sigma)$($X_\Sigma\in\{2^\omega,\mathbb{P}\}$, $\emptyset$・有限・有限合併閉) で (1)$C_{\mathcal{K}}(X_\Sigma,\{0,1\})$ は $T_3$・$N(f;K)$ clopen, (2)$C_{\mathcal{K}}(X_\Sigma,\mathbb{R})$ は $T_3$, (3)CP $\iff \forall y\notin\overline{\bigcup\{A:y\notin\overline{A}\}}$
- `[L-0058]` $(X_\Sigma,\mathcal{K})=(2^\omega,I_2),(\mathbb{P},I_P),(\mathbb{P},\mathcal{K}_P)$ の $C_{\mathcal{K}}(X_\Sigma,\mathbb{R})$ で $\mathcal{U}_{\Gamma,\varepsilon}$ 非 CP
- `[L-0059]`(3) $Y_{\mathrm{ctbl}}:=C_{I_P}(\mathbb{P},\{0,1\})$ が $\emptyset$ に $\sigma$-CP 開近傍基を持てば $(n,W)\mapsto K_{n,W}\in I_P$ があり各 $K\in I_P$ に $n,L$ があり $\forall W\in\mathrm{CO}(\mathbb{P})(W\cap K\neq\emptyset\implies W\cap K_{n,W}\cap L\neq\emptyset)$
- `[L-0061]` $M_0$ 部分空間は $M_0$(`Proj.IsM1`/`IsM3`)
- `[L-0066]` $Z_2:=C_{I_2}(2^\omega,\{0,1\})$ は (1)可算 $T_3$・$N(f;K)$ clopen, (2)$M_0$(clopen $\sigma$-CP 開基; `IsM1`/`IsM3`), (3)パラコンパクト・$F_\sigma$ 距離化可能・$\mu$ 空間
- `[L-0080]` 単元条件($x\in W\implies W\cap K_{n(x),W}\cap L_x\neq\emptyset$) から $n^*,t_0$ と $A:=\{x\in[t_0]:n(x)=n^*\}$ が存在し全 $s\succeq t_0$ で $A\cap[s]$ 非第一類(非可算・$[s]$ 稠密; 公開契約のみ)

## 関係する行き止まり
- `[X-0022]`,`[X-0023]`: `dead_ends.jsonl` の識別子で台帳外のため根拠引用不可(`R05-P4/D-L7` 重大欠陥因). $Z_2$ の $M_0$ 性は `[L-0066]` で解決済.

## これまでの試行（視点に沿って）
1. `C-R05-20`(`R05-P3/D-L5`):
   - 重大: 主張(2)末尾「(ひいては `[L-0059]`(3))」が `depends_on` 外・証明未接続で不採択(削除か `L-0059` 追加導出要).
   - 軽微: (2)の $\mathcal{M}(W_{k,l}(y))$ 同定で $l\ge 2$ 中間切片・真延長 $u$ が $[u|_{|u|-1}]\subseteq W_{k,l}(y)$ で極大性に反する根拠省略.
2. `C-R05-21`(`R05-P3/D-L6`):
   - 軽微: (2)で開集合 $U\in\mathcal{U}_{n(x)}$ を「$U=\overline{U}$」と誤記し「$U\not\subseteq N(\emptyset;\{x\})$ でも…」も前提矛盾(`[L-0056]`(1)で $\overline{U}\subseteq N(\emptyset;\{x\})$).
   - 軽微: `[L-0080]` 非公開手順(「ステップ5〜8」「同じ Baire 局所化」)依存. (1)最終段 $A\cap[s^*]$ 全体接続と (2)の `[L-0039]`(2)分離・単元条件注記不足.
3. `C-R05-26`(`R05-P4/D-L5`):
   - 軽微: Step 1 で $V$ 非可算から $B\subseteq V$ 非可算の根拠($B$ が $2^\omega$ 開で $[t]\subseteq B$)と $A=\emptyset$ 含む「高々可算」が欠落. Step 2 で $\{[t]\cap V\}$ を「$2^\omega$ 開基」と誤記(正は $V$ 開基), $[t]$ 未定義, $k=1..N-1$ が $D_N$ を作り $N=2$ で破綻(正は $k=1..N-2$; $N=1$ 整理).
4. `R05-P4/D-L7`:
   - 重大: Part 2 Step 2 で $Y=C_{I_2}(2^\omega,\{0,1\})$ の $M_0$ 性を `[X-0022]` 依存(`[L-0066]` を使うべき), $M_3\implies T_3$ も `[L-0006]` 誤記(正は `[L-0002]`).
   - 重大: Part 2 Step 4 で $I_2$ 位相なのに一様下界 $p>0$ のみで $\mathbf{0}\notin\overline{\bigcup_{W\in\mathcal{A}}\pi(I_m\times W)}$ を主張し $\mathcal{W}_n$ CP 性からの $\mathbf{0}\notin\overline{\bigcup_{W\in\mathcal{A}}W}^Y$ と $N(\mathbf{0};K_{\mathcal{A}})$ 分離が欠落. Step 5 $V_{k,W}$ 開性も $N(\mathbf{0};K_W)\subseteq W$ による $t_0=0$ 排除欠落.
   - 軽微: Part 1 主張で $(X,\mathcal{K})$ 4組・$\emptyset\in\mathcal{K}$・$P\subseteq\mathbb{P}\setminus Q_0$ 完全コンパクト仮定欠落. Step 3 で $O_j:=\{f_0<\varepsilon+\delta\}$ のまま $|g-f_0|<\frac{3}{2}\delta$ となる誤り($2^{-(j+1)}\varepsilon<\delta/2$, $O_j:=\{f_0<\varepsilon+\delta/2\}$ 要), 「$0^\omega$ 付近 $f_0<\varepsilon$ なら…」誤記, 「厳密に修正しよう:…」, `[X-0023]`, 「ちょっと待って！！」残存.
- 証明者チェックリスト(`advisor.json` #5): (1)`[X-xxxx]`・他補題内部ステップ番号の引用厳禁; (2)「待て:」「ちょっと待って」「厳密に修正しよう:」等下書き削除と自己点検気づきの本文反映; (3)不等式数値検算と一般開集合 $U=\overline{U}$ 誤記防止; (4)帰納添字上限($N=2$ 含む)・部分空間開基の対象空間・中間切片($l\ge 2$)走査.

## まだ答えの出ていない小さな問い
- `D-L1`(2) は交差仮定の否定に留めるか `[L-0059]`(3) 否定まで含めるか.
- `D-L2` の $A'$ 局所化は対関数 $\pi$ による `[L-0080]` 直接適用と明示的 Baire 局所化のどちらが簡潔か.

## 参照ファイル
- `rounds/R06/plan.json`, `problem/SPEC.md`, `rounds/R05/{advisor,cross}.json`
- `rounds/R05/verdicts/{C-R05-20,C-R05-21,C-R05-26,P4}.json`
- `rounds/R05/drafts/{P3,P4}.md`, `ledger/ledger.jsonl`(`L-0002,05,06,39,42,47..49,56,58,59,61,66,80`)
</ブリーフィング R06-P1>
