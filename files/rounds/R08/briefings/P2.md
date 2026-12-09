# ブリーフィング R08-P2

## 目標
4 組 $(X, \mathcal{K}) \in \{(\mathbb{P}, \mathcal{K}(\mathbb{P})), (\mathbb{P}, \mathcal{I}_{\mathrm{ctbl}}(\mathbb{P})), (2^\omega, \mathcal{I}_{\mathrm{ctbl}}(2^\omega)), (\mathbb{P}, \mathcal{K}_P)\}$ に対する関数空間 $Z := C_{\mathcal{K}}(X, \mathbb{R})$（`[L-0047]`〜`[L-0049]`）および値域制限閉部分空間 $F_{[0, 1]} := \{f \in Z : \forall x \in X, f(x) \in [0, 1]\}$（`[L-0092]`）について、$Z$ の $\mathbf{0}$（および $F_{[0, 1]}$ の $\mathbf{0}$ または $\frac{1}{2}\mathbf{1}_X$）における $\sigma$-閉包保存（$\sigma$-CP）開近傍基または CP 開近傍基の有無を ZFC で決着させる。

特に次のいずれか（または双方）を目指す：
- **(a)** `[L-0105]`, `[L-0106]`(1)/(3)(i) が与える補空間 $Y \setminus \{p\}$ 上の推移的開近傍割当 $W$ による CP 開近傍基の非存在判定（任意の推移的 $W$ に対し $p \in \overline{\bigcup_{g \in K} W(g)}$ となる閉集合 $K \subseteq Y \setminus \{p\}$ の存在、あるいは条件を満たす $W$ の具体構成）により、球半径 $r_j < R$ のギャップ A および有限個基本開球共通部分の否定（`[X-0038]`）を迂回した真偽判定を行う。
- **(b)** 有限個の基本開球の共通部分以外の形（無限添字・凸評価・区間分割等）を持つ一般開近傍 $U_x$ に含まれる領域で $\neg \mathrm{Proj.IsM1}(Z)$ / $\neg \mathrm{Proj.IsM1}(F_{[0, 1]})$ あるいは $\mathrm{Proj.IsM1}$ の成立を確定する。

既に除外済みの対象（単元 $\{x\}$ 近傍のみ、固定 $\Gamma$-拡大球族、非単元 $K'_m \to z$ 拡張、有限個基本開球共通部分のみからなる $\sigma$-CP 開近傍基）は再訪しない。なお証明記述時は、標準 ZFC 外部事実（Baire の範疇定理・選択公理・Cantor の対角線論法・区間の連結性等）の直接・経由を問わない明記、公開主張のみへの参照（非公開内部記号・ステップ番号の禁止）、および空集合・有限集合・殻構成での非空性保証を必ず 1 行添えること。

## 使える結果（状態つき）
前提として使用可能なのは以下の台帳登録済み補題のみである。

**形式検証済み（14 件）**
- `[L-0002]`（$M_3 \implies T_3$）、`[L-0003]`（単調増大層化）、`[L-0004]`（部分空間閉包と開延長）、`[L-0005]`（$M_3$ の部分空間遺伝性）、`[L-0006]`（$M_1 \implies M_3$）、`[L-0007]`（閉集合層化 $G(F, n)$）、`[L-0013]`（$M_3$ の完全正規・単調正規性）、`[L-0020]`・`[L-0021]`（可算正規・可算 $M_3 \implies M_1$）、`[L-0029]`（$\sigma$-クッション対開基 $\implies M_3$）、`[L-0034]`（Heath–Hodel 条件 (C), (B)）、`[L-0037]`（閉部分集合上の単調・素性保存開延長 $\kappa$）。
- `[L-0039]`：$\mathbb{P} = \mathbb{N}^{\mathbb{N}}$ の基本円筒 $[s]$ の clopen 性、clopen 分離定理、コンパクト性特徴付け（閉かつ $K \subseteq K_b$）。
- `[L-0042]`：$\mathcal{I}_{\mathrm{ctbl}}(\mathbb{P})$ による位相 $\tau_{\mathcal{I}_{\mathrm{ctbl}}}$ の $T_3$ 性（$\tau_p \subsetneq \tau_{\mathcal{I}_{\mathrm{ctbl}}} \subsetneq \tau_k$）と累積最大値箱型写像 $\varphi$ の非閉性。

**非形式検証済み（形式未着手）**
- 対象空間：`[L-0047]`（$C_k(\mathbb{P}, \mathbb{R}) = C_{\mathcal{K}(\mathbb{P})}(\mathbb{P}, \mathbb{R})$ の `Proj.IsM3`・$T_3$・非可算・非 $\sigma$-離散・$\mathbf{0}$ 非第一可算性）、`[L-0048]`（$C_{\mathcal{I}_{\mathrm{ctbl}}}(\mathbb{P}, \mathbb{R})$・$C_{\mathcal{I}_{\mathrm{ctbl}}}(2^\omega, \mathbb{R})$ の `Proj.IsM3`・全点非第一可算性・閉レトラクト埋め込み）、`[L-0049]`（$C_{\mathcal{K}_P}(\mathbb{P})$ の `Proj.IsM3`・全点非第一可算性）、`[L-0092]`（$F_{[0, 1]}$ の非 $M_0$・弧状連結・`Proj.IsM3` な閉部分空間性と $0 < \varepsilon \le 1/2$ での $\mathcal{U}_{\Gamma, \varepsilon}|_{F_{[0, 1]}}$ 非 CP 性）。
- 位相・局所評価：`[L-0056]`（$C_{\mathcal{K}}(X_\Sigma, \mathbb{R})$ の閉球 $\overline{B(f; K, \varepsilon)}$ 表示・平行移動同相・CP 性の点別条件 $y \notin \overline{\bigcup\{A \in \mathcal{A} : y \notin \overline{A}\}}$）、`[L-0084]`（$K_r(U) \in \mathcal{K}$ と閉包評価）、`[L-0085]`（収束列閉性 $(*)$ による単一 CP 層への包摂）、`[L-0086]`（$\sigma$-CP 開近傍基の共通下限半径 $r_j > 0$ 分解）、`[L-0087]`（片側逃避条件による非 CP 判定）、`[L-0099]`（非単元拡張 $U_m = B(\mathbf{0}; K'_m \cup C, R) \cap B(\mathbf{0}; C \cup \{y_0, \dots, y_m\}, r)$ の CP 性）。
- 障害還元・推移的近傍割当：`[L-0035]`（$M_3$ の $\sigma$-離散閉ネットワーク）、`[L-0054]`（第一可算 $\implies$ 全点 CP 開近傍基）、`[L-0075]`・`[L-0076]`（非 $M_1$ なら CP 開近傍基を持たない点または $\sigma$-CP 閉近傍基を持たない疎閉境界の存在）、`[L-0105]`（閉集合 $M$ の $\sigma$-CP/$1$-CP 閉近傍基と $X \setminus M$ 上の推移的開近傍割当 $\{W_n\}$ の同値性）、`[L-0106]`（(1) $T_3$ の点 $p$ における CP 開近傍基存在 $\implies$ 全閉集合 $K \subseteq X \setminus \{p\}$ で $p \notin \overline{\bigcup_{z \in K} W(z)}$ なる推移的割当 $W$ の存在と対偶、(2) 正規 $T_1$ での $\sigma$-CP 開外開基 $\implies \sigma$-CP 閉近傍基、(3) `[L-0076]`(2) の推移的割当版）。

**使用不可（台帳未定着・参考のみ）**
- `rounds/R07/audit.json` の `C-R07-01`〜`09`, `11`〜`13`（現在 R08-P1 で修復中）。台帳未定着のため前提として使用不可（必要な内容は自己完結に証明すること）。

## 関係する行き止まり
- `[X-0034]`（Barrier 1：入れ子下限半径列）：$0 < r < R$、$e_m \in W_m \to z$、$L_m = \{y_0, \dots, y_m\}$（前後逃避かつ $z \notin L_m$）による $U_m = B(\mathbf{0}; \{e_m\}, R) \cap B(\mathbf{0}; L_m, r)$ は `[L-0085]`–`[L-0087]` 類似条件を満たすが、$|f(y_k)| \le r$ の集積から $|f(z)| \le r < R$ が強制され $(1 - \theta)f$ 近似で CP になる。
- `[X-0035]`（Barrier 2：$K_r(U_m) = \emptyset$ の非凸振動列）：$B(\mathbf{0}; \{e_m, z\}, r) \subseteq U_m \subseteq B(\mathbf{0}; \{e_m\}, R)$ で全 $m$ にわたり $K_r(U_m) = \emptyset$ となる非凸近傍列も、三角不等式から $|f(z)| \le r < R$ が強制され CP になりうる。
- `[X-0036]`（固定 $\Gamma$-拡大球族）：$F_{[0, 1]}$ でも $0 < \varepsilon \le 1/2$ に対する $\mathcal{U}_{\Gamma, \varepsilon}|_{F_{[0, 1]}}$ は非 CP（`[L-0092]`；$Z$ 版は `[X-0023]`/`[L-0058]`）。
- `[X-0037]`（非単元 $K'_m \to z$ 拡張）：`[L-0099]` の通り $K_m = K'_m \cup C \to z$ と $L_m = C \cup \{y_0, \dots, y_m\}$ の組でも $|f(z)| \le r < R$ が強制され CP となり、ギャップ A を閉じられない。
- `[X-0038]`（有限個基本開球共通部分のみの $\sigma$-CP 近傍基）：$Z$ 全点および $F_{[0, 1]}$ の $\mathbf{0}, \frac{1}{2}\mathbf{1}_X$ において、全元が $\bigcap_{t=1}^{d_U} B(f; L_{U, t}, r_{U, t})$（$F_{[0, 1]}$ 交わり含む）の形である $\sigma$-CP 開近傍基は存在しない（R07-P2 の結果は未定着候補 `C-R07-11`〜`13` として整理中）。

## これまでの試行（視点に沿って）
1. **$\{0, 1\}$ 値空間・積分離空間での肯定的部分成功**：`[L-0044]`（$C_k(\mathbb{P}, \{0, 1\})$）、`[L-0098]`（$C_{\mathcal{I}_{\mathrm{ctbl}}}(\mathbb{P}, \{0, 1\})$）、`[L-0070]`（$C_{\mathcal{I}_{\mathrm{ctbl}}}(2^\omega, 2^\omega)$）、`[L-0093]`（$F_{\mathrm{prod}} = \{t \cdot g : t \in [0, 1], g \in C(2^\omega, \{0, 1\})\}$）ではいずれも `Proj.IsM1` が確定した。しかしこれらは値域が $\{0, 1\}$（またはその 1 次元実数倍）に制限されており、実数値空間 $Z$ や全連続 $[0, 1]$-値空間 $F_{[0, 1]}$ には拡張できていない。
2. **$\mathbf{0}$ 周りの層分解と一部ケースの否定（ギャップ A の残存）**：`[L-0084]`–`[L-0087]` により、$\mathbf{0}$ の $\sigma$-CP 開近傍基は共通下限半径 $r_j > 0$ の CP 族 $\mathcal{C}_j$ に分解でき、各 $x \in [z_0|_k]$ に対する包摂 $U_x \subseteq B(\mathbf{0}; \{x\}, R)$ が得られる。さらに未定着の `C-R07-04`, `C-R07-07` では $r_j \ge R$ の場合や強制集合 $\{x \in [z_0|_k] \cap Q : x \in K_{r_j}(U_x)\}$ が非痩の場合に矛盾が出ることが示され、未定着の `C-R07-11`〜`13`（`[X-0038]`）は有限個基本開球の共通部分のみからなる $\sigma$-CP 開近傍基を否定した。しかし「$r_j < R$ かつ有限個基本開球共通部分で表せない一般開近傍」の領域（ギャップ A）が残っている。
3. **ギャップ A を阻む壁と新ルート**：`[X-0034]`, `[X-0035]`, `[X-0037]` により、$r_j < R$ では点列の集積による $|f(z)| \le r_j < R$ の強制と $(1 - \theta)f$ 近似が CP 性を生じさせるため、2 半径の包含関係だけでは一般開近傍の $\sigma$-CP 性を否定も肯定もできない。これに対し R07-P4 の `[L-0105]`, `[L-0106]` は、点 $p$ における CP 開近傍基の有無を補空間 $Y \setminus \{p\}$ 上の推移的開近傍割当 $W$ による閉集合分離（$p \notin \overline{\bigcup_{g \in K} W(g)}$）と同値化・還元したが、4 組の $Z$ や $F_{[0, 1]}$ への適用はまだ行われていない。

## まだ答えの出ていない小さな問い
1. $Z$ の $\mathbf{0}$（または $F_{[0, 1]}$ の $\mathbf{0}$・$\frac{1}{2}\mathbf{1}_X$）において、補空間上の任意の推移的開近傍割当 $W$ に対し $p \in \overline{\bigcup_{g \in K} W(g)}$ となる閉集合 $K$ を構成できるか、それとも条件を満たす推移的割当 $W$ が存在するか？
2. $F_{[0, 1]}$ の端点 $\mathbf{0}$ と内点 $\frac{1}{2}\mathbf{1}_X$ で、推移的割当 $W$ による閉集合分離や一般開近傍の $\sigma$-CP 性に違いが生じるか？
3. 有限個基本開球共通部分以外の一般開近傍（無限添字・凸結合評価・区間分割等）を用いたとき、$\sigma$-CP 開近傍基を構成できるか、あるいは $(1 - \theta)f$ 近似が破綻する条件を特定して $\neg\mathrm{Proj.IsM1}$ を確定できるか？
4. $r_j < R$ の領域で、$U_x \subseteq B(\mathbf{0}; \{x\}, R)$ を満たす開近傍族が CP になり得るための「値域強制」の境界はどこにあるか？

## 参照ファイル
- `problem/PROBLEM.md`, `problem/SPEC.md`
- `ledger/ledger.jsonl`（`L-0002`〜`L-0007`, `L-0013`, `L-0020`, `L-0021`, `L-0029`, `L-0034`, `L-0035`, `L-0037`, `L-0039`, `L-0042`, `L-0047`〜`L-0049`, `L-0054`, `L-0056`, `L-0075`, `L-0076`, `L-0084`〜`L-0087`, `L-0092`, `L-0099`, `L-0105`, `L-0106`）および `ledger/proofs/`
- `ledger/dead_ends.jsonl`（`X-0023`, `X-0032`〜`X-0038`）
- `rounds/R07/audit.json`, `rounds/R07/cross.json`, `rounds/R07/drafts/P1.md`, `rounds/R07/drafts/P2.md`, `rounds/R07/drafts/P4.md`
- `literature/SURVEY.md`, `literature/MATHLIB_MAP.md`, `record/attempts.jsonl`
