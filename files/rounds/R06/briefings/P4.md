<ブリーフィング R06-P4>
## 目標
非 $M_0$・`Proj.IsM3` 実数値空間 $C_k(\mathbb{P},\mathbb{R})$ (`[L-0047]`), $C_{\mathcal{I}_{\mathrm{ctbl}}}(\mathbb{P},\mathbb{R})$, $C_{\mathcal{I}_{\mathrm{ctbl}}}(2^\omega,\mathbb{R})$ (`[L-0048]`), $C_{\mathcal{K}_P}(\mathbb{P})$ (`[L-0049]`) と非 $M_0$ 閉部分空間（$F_{[0,1]}$ 等；$F_{\mathrm{prod}}$・除外 $M_0$ 除く）で `¬Proj.IsM1` 反例または不可能条件を確定せよ（定義は `SPEC.md` §2・台帳準拠；$M_0$: $T_3\land$ clopen $\sigma$-CP 開基）。

### 提出前チェックリスト（厳守）
1. **`[X-*]`・内部番号厳禁**: 主張・証明に `[X-*]` 引用厳禁（`[L-*]` か自己証明を使用）。他補題の内部ステップ番号も引用禁止。
2. **推敲跡削除**: 「待て」「ちょっと待って」「厳密に修正しよう」等を消去し、自己点検の飛躍は本文修正後に提出。
3. **数値検算**: `δ/2`, `r+2` 等の定数・不等式は具体値 1 組で検算。開集合に $U=\overline{U}$ 誤記禁止。
4. **添字・定義域**: 帰納上限（$N-2$ vs $N-1$）、部分/全体開基の別、中間ケースを点検。

## 使える結果（状態つき）
- **`[L-0005]`**（形式検証済み）: $M_3$ 性は任意の部分空間に遺伝。

### 非形式検証済み（形式: 未着手）
- **`[L-0047]`–`[L-0049]`**: $C_k(\mathbb{P},\mathbb{R})$ (`[L-0047]`, $\mathbf{0}$ 非第一可算), $C_{\mathcal{I}_{\mathrm{ctbl}}}(\mathbb{P},\mathbb{R})$・閉レトラクト $C_{\mathcal{I}_{\mathrm{ctbl}}}(2^\omega,\mathbb{R})$ (`[L-0048]`), $C_{\mathcal{K}_P}(\mathbb{P})$ (`[L-0049]`)（後二者は全点非第一可算）は全て `Proj.IsM3`・非可算・非 $\sigma$-離散・$T_3$。
- **`[L-0057]`**, **`[L-0058]`**: `[L-0048]`, `[L-0049]` の 3 空間は非 $F_\sigma$-距離化可 (`[L-0057]`), $\mathcal{U}_{\Gamma,\varepsilon}=\{B(\mathbf{0};\Gamma(K),\varepsilon)\}$ は非 CP (`[L-0058]`)。
- **`[L-0066]`**, **`[L-0070]`**, **`[L-0088]`**: $Z_2:=C_{\mathcal{I}_{\mathrm{ctbl}}}(2^\omega,\{0,1\})$ (`[L-0066]`), $Z_{2^\omega}:=C_{\mathcal{I}_{\mathrm{ctbl}}}(2^\omega,2^\omega)\cong\prod_n Z_2$ (`[L-0070]`) は $M_0$・`Proj.IsM1`・`Proj.IsM3`・$\mu$-空間、$Z_{2^\omega}$ は非 $F_\sigma$-距離化可 (`[L-0088]`)。
- **`[L-0076]`(2)**: $M_3\land\neg M_1$ は (i) 非 CP 点近傍基あり（非第一可算）か (ii) 任意 $\sigma$-離散閉ネットのある $N$ で $\operatorname{Bd}(N)$ に $\sigma$-CP 閉近傍基なし。
- **`[L-0084]`**: $0$ 次元可分距離 $X$, 閉・有限和・単元閉 $\mathcal{K}\subseteq\mathcal{K}(X)$, $Z=C_{\mathcal{K}}(X,\mathbb{R})$ で $K_r(U):=\{x:\forall g\in U,|g(x)|\le r\}\in\mathcal{K}$。$U\subseteq B(\mathbf{0};K,r)\implies K\subseteq K_r(U)$, $f\in\overline{U}\land x\in K_r(U)\implies |f(x)|\le r$。
- **`[L-0085]`**: $X\in\{\mathbb{P},2^\omega\}$, $\mathcal{K}$ が $(*)$（$K_n\subseteq[z|_n]\implies\{z\}\cup\bigcup_n K_n\in\mathcal{K}$；`[L-0047]`–`[L-0049]` の 4 空間充足）で $Z$ が $\mathbf{0}$ に $\sigma$-CP 開基 $\bigcup_n\mathcal{B}_n$ を持てば $\forall z,R>0,\exists n,k,\forall K\subseteq[z|_k],\exists U_K\in\mathcal{B}_n, U_K\subseteq B(\mathbf{0};K,R)\land K\subseteq K_R(U_K)$。
- **`[L-0086]`**: $\mathbf{0}$ の $\sigma$-CP 開基 $\mathcal{B}$ は $\bigcup_j\mathcal{C}_j$（各 $\mathcal{C}_j$ CP, $\exists r_j>0,\forall U\in\mathcal{C}_j,\exists L_U\in\mathcal{K}, B(\mathbf{0};L_U,r_j)\subseteq U$）と分解可。
- **`[L-0087]`**: $\mathbf{0}$ の開近傍列 $\{U_m\}$, $\varepsilon^*>0$, $z$, $\{e_m\}$, $\{L_m\}\subseteq\mathcal{K}$, 素な clopen $\{W_m\}$ が (1) $B(\mathbf{0};L_m,\varepsilon^*)\subseteq U_m$, (2) $e_m\in W_m\cap K_{\varepsilon^*}(U_m)$, (3) $\forall k<m,W_k\cap L_m=\emptyset$, (4) $W_m\to z$ なら $\{U_m\}$ は非 CP。

## 関係する行き止まり
- **`[X-0021]`**: $F_S$, 可算 clopen 基 $T_1$ 空間 $M$ の $C_k(\mathbb{P},M)$, $M_0$ 可算積の部分空間は全て $M_0\subseteq\mathrm{Proj.IsM1}$。
- **`[X-0022]`**: $C_{\mathcal{I}_{\mathrm{ctbl}}}(2^\omega,\{0,1\}), C_{\mathcal{I}_{\mathrm{ctbl}}}(2^\omega,2^\omega)$ は $M_0\land\mu$（反例不可）。
- **`[X-0023]`**: 固定 $\varepsilon>0$ の $\Gamma$-球族 $\mathcal{U}_{\Gamma,\varepsilon}$ は非 CP。
- **`[X-0030]`**: $e_m=m^\frown 0^\omega, L_m=\{e_0,\dots,e_m\}$ の単調減少列 $B(\mathbf{0};L_m,1)$ は CP。
- **`[X-0031]`**: $Z_{2^\omega}$ は $M_0\land\mu$ だが非 $F_\sigma$-距離化可。

## これまでの試行（視点に沿って）
（最小限視点のため経緯省略）

## まだ答えの出ていない小さな問い
1. **ギャップ A（$r_n<R$）**: `[L-0085]` は任意 $R>0$ で $K\subseteq K_R(U_K)$ を得るが `[L-0086]` の共通下限半径 $r_n$ は $r_n<R$ になり得る。`[L-0087]` の同一半径 $\varepsilon^*$ へ接続可否・障害を確定せよ。
2. **ギャップ B（片側逃避・非可算破綻・閉部分空間）**: `[L-0087]` (3) $\forall k<m,W_k\cap L_m=\emptyset$ と (4) $W_m\to z$ を満たす列や非可算 CP 破綻を ZFC で構成可か。$F_{[0,1]}$ 等非 $M_0$ 閉部分空間の `[L-0076]`(2) 経由反例/不可能性も検証せよ。

## 参照ファイル
- `problem/SPEC.md`
- `rounds/R06/plan.json`
- `rounds/R05/advisor.json`
- `ledger/ledger.jsonl`
- `ledger/dead_ends.jsonl`
</ブリーフィング R06-P4>
