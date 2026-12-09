<ブリーフィング R07-P1>
## 目標
R06-P4（`rounds/R06/drafts/P4.md`）で未採択となった 6 候補 `C-R06-14`〜`C-R06-19` を修復・分割し、既定着補題 `[L-0002]`, `[L-0005]`, `[L-0035]`, `[L-0039]`, `[L-0047]`〜`[L-0049]`, `[L-0076]`, `[L-0084]`〜`[L-0087]` を再証明せず引用して、**自己完結な 7 補題群**として確定・収穫する（主命題 `SPEC.md` §1 の $\neg P$: $\exists (X,\tau),\ \mathrm{IsM3}(X,\tau)\land\neg\mathrm{IsM1}(X,\tau)$ に向けた 4 空間群・閉部分空間 $F_{[0,1]}$ におけるギャップ B 解決およびギャップ A 障害の確定）。

確定すべき 7 補題の要件は以下の通りである：
1. **`C-R06-14`（`D-L1`）修復**：ステップ 1 の前に $d_X$ の距離（超距離）公理および $B_{d_X}(x, 2^{-m}) = [x|_{m+1}]$ による誘導位相と直積位相の一致を 2〜3 行で明記し、ステップ 3 を「$(Q, d_X|_Q)$ が完備距離空間ゆえ Baire 空間であり、その空でない開部分集合 $W$ は $Q$ で非痩」に維持・統一し、ステップ 4(1) の $L = \emptyset$ ケースに $U \neq \emptyset$ から $[s] \subseteq U$ となる $s \in \mathbb{N}^{<\mathbb{N}}$ の存在根拠および $s^\frown 0^\omega \in [s] \cap \mathbb{P} \neq \emptyset$ を明記する。
2. **`C-R06-15`, `C-R06-16`, `C-R06-17`（`D-L2`–`D-L4`）継承確定**：盲検検証合格済みの内容をそのまま clean に接続する。`C-R06-16` では「可算族による可算被覆」表現を維持し、`C-R06-17` では固定した $\mathcal{B}$ に対する矛盾と「任意の $\sigma$-CP 開近傍基で (A1)–(A3) のいずれかが成立すれば $\neg\mathrm{Proj.IsM1}(Z)$」の量化明確化、ステップ 3 の「$C$ は $[z_0|_k] \cap Q$ で補痩」、およびステップ 4 の $z \notin \bigcup_m W_m$ の 1 行根拠（互いに素な非空開集合列 $W_m \to z$）を維持・明記する。
3. **`C-R06-18`（`D-L5`）修復**：Barrier 2 末尾の誤記「$g \in B(\mathbf{0}; \{e_m, z\}, r) \cap B(f; M', \eta)$」を「$g \in B(\mathbf{0}; \{e_m\}, R) \cap B(\mathbf{0}; \{z\}, r) \cap B(f; M', \eta) \subseteq U_m \cap B(f; M', \eta)$」へ修正し、$M'$ に対する $C_{M'}$ の使用を明記する。
4. **`C-R06-19`（`D-L6`）強制 2 分割**：
   - **前半補題**（(1)–(3)）：$F_{[0,1]}$ の閉性・`Proj.IsM3`・$T_3$・非可算・非 $\sigma$-離散・非 $M_0$・全点非第一可算・後 3 組での非 $F_\sigma$-距離化可能性。
   - **後半補題**（(4)）：`[L-0076]`(2) 帰結と $F_{[-1/2, 1/2]}$ 並進版。`depends_on` に `[L-0035]` を追加し、`[L-0084]`–`[L-0087]`・ギャップ B・(A1)–(A3)・Barrier 1/2 の $F_{[-1/2, 1/2]}$ 版の証明内で元補題の非公開内部記号（$f_0, g, g_m, c$, (i)–(iv) 等）を暗黙参照せず、Barrier 1 条件 (i)–(iv)、Barrier 2 の 4 値関数 $g_m$（値 $\pm R, c \in (-1/2, 1/2)$）、(A1)–(A3) の $f_0$ と $g$ の定義式・値域（$[0, 1/2]$ または $[-1/2, 1/2]$ への収束）、$r_j \ge 1/2$ 時の $\varepsilon^* = R < 1/2$ 採用、および $m \ge m_0$ 制限をすべて当該証明内に自己完結に明記する。

**記述上の厳守事項**：位相一致と退化ケース・固定対象と全称量化・部分空間の明示、移植構成の自己完結化、背理法・半径の数値検算の明記を徹底すること。草稿残存（下書きや作業メモの残留）をゼロにし、**提出する証明・草稿中で `[X-*]` を引用しないこと**。

## 使える結果（状態つき）
### 形式検証済み（非形式検証済み・Lean 検証済み）
- `[L-0002]`（`M_3 \implies T_3`）：任意の $M_3$ 空間（`Proj.IsM3`）は $T_3$ 空間（$T_1$ かつ正則）である。
- `[L-0005]`（$M_3$ 性の部分空間遺伝）：$M_3$ 空間の任意の部分空間も $M_3$ 空間である。

### 非形式検証済み（形式未着手）
- `[L-0035]`：任意の $M_3$ 空間は $\sigma$-離散な閉ネットワーク $\mathcal{N} = \bigcup_{r \in \mathbb{N}} \mathcal{N}_r$ を持つ。
- `[L-0039]`：$\mathbb{P} = \mathbb{N}^{\mathbb{N}}$ の基本円筒 $[s]$ の clopen 性・比較可能性・clopen 分離定理・コンパクト性特徴付け（閉集合かつ $K_b$ に含まれる）。
- `[L-0047]`：$C_k(\mathbb{P}, \mathbb{R}) = C_{\mathcal{K}(\mathbb{P})}(\mathbb{P}, \mathbb{R})$ は `Proj.IsM3`・$T_3$・非可算・非 $\sigma$-離散・$\mathbf{0}$ で非第一可算。
- `[L-0048]`：$C_{\mathcal{I}_{\mathrm{ctbl}}}(\mathbb{P}, \mathbb{R})$ および $C_{\mathcal{I}_{\mathrm{ctbl}}}(2^\omega, \mathbb{R})$ は `Proj.IsM3`・$T_3$・非可算・非 $\sigma$-離散・全点非第一可算。
- `[L-0049]`：空でない完全コンパクト集合 $P \subseteq \mathbb{P} \setminus Q_0$ に対する $\mathcal{K}_P$ のコンパクトイデアル性と $C_{\mathcal{K}_P}(\mathbb{P})$ の `Proj.IsM3`・$T_3$・非可算・非 $\sigma$-離散・全点非第一可算性。
- `[L-0076]`：(2) $M_3$ 空間が非 $M_1$ ならば、(i) CP 開近傍基を持たない点が存在（非第一可算）、または (ii) `[L-0035]` の任意の $\sigma$-離散閉ネットワーク $\mathcal{N}$ のある元の境界 $\operatorname{Bd}(N)$ が $\sigma$-CP 閉近傍基を持たない。
- `[L-0084]`：0 次元可分距離空間上の $Z = C_{\mathcal{K}}(X, \mathbb{R})$ における $K_r(U) := \{x \in X : \forall g \in U,\ |g(x)| \le r\}$ の性質（(1) $K_r(U) \in \mathcal{K}$、(2) $U \subseteq B(\mathbf{0}; K, r) \implies K \subseteq K_r(U)$、(3) $f \in \overline{U} \land x \in K_r(U) \implies |f(x)| \le r$）。
- `[L-0085]`：収束列閉性 $(*)$ を満たす $\mathcal{K}$（4 組すべて含む）に対し、$\mathbf{0}$ が $\sigma$-CP 開近傍基 $\bigcup_n \mathcal{B}_n$ を持つなら、各 $z \in X, R > 0$ に $\exists n, k,\ \forall K \in \mathcal{K}\ (K \subseteq [z|_k] \implies \exists U_K \in \mathcal{B}_n,\ U_K \subseteq B(\mathbf{0}; K, R))$。
- `[L-0086]`：$\mathbf{0}$ の $\sigma$-CP 開近傍基の、共通下限半径 $r_j > 0$ を持つ $\mathbb{N}$ 添字 CP 族列 $\bigcup_{j \in \mathbb{N}} \mathcal{C}_j$ への再分解。
- `[L-0087]`：共通半径 $\varepsilon^* > 0$ の $B(\mathbf{0}; L_m, \varepsilon^*) \subseteq U_m$、$e_m \in W_m \cap K_{\varepsilon^*}(U_m)$、片側逃避 $\forall k < m,\ W_k \cap L_m = \emptyset$、および $W_m \to z$ の下で $\{U_m\}$ は非 CP。

### 使用不可（未採択・草稿）
- `rounds/R06/drafts/P4.md` の `D-L1`–`D-L6`（`C-R06-14`–`C-R06-19`）は未採択草稿であり、既定事実として引用できない。

## 関係する行き止まり
- `[X-0007]`, `[X-0010]`, `[X-0011]`: $C_k(\mathbb{P})$ の標準／箱型／$\varphi$-反復和近傍族はいずれも非 CP（$U_m$ 上 $1+1/m$ や $2+1/m$ で反証）。また $2 \cdot \mathbf{1}_W$（$W = \{x(0) \ge 1\}$）では全 $K_b$ が $p_0 = (1, 0^\omega)$ を共有するため $\mathcal{U}_{\mathrm{box}}$ の非 CP 性を反証できない。
- `[X-0019]`, `[X-0021]`, `[X-0032]`, `[X-0033]`: $F_S = C_k(\mathbb{P}, S)$、$Y_{\mathrm{ctbl}} = C_{\mathcal{I}_{\mathrm{ctbl}}}(\mathbb{P}, \{0, 1\})$、さらに非 $M_0$・弧状連結な $F_{\mathrm{prod}} = \{t \cdot g : t \in [0, 1],\ g \in C(2^\omega, \{0, 1\})\}$ はいずれも `Proj.IsM1` であり、`Proj.IsM3 ∧ ¬Proj.IsM1` の反例にならない。
- `[X-0023]`, `[X-0036]`: $\Gamma$-拡大球族 $\mathcal{U}_{\Gamma, \varepsilon}$ は $C_{\mathcal{K}}(X_\Sigma, \mathbb{R})$ および $F_{[0, 1]}$ の双方で非 CP（$f_0(x) = \varepsilon \sum \min(x(k), 1) 2^{-k}$ で反証）。
- `[X-0028]`, `[X-0030]`: (1) 一般の $z \mapsto L_z \in \mathcal{I}_{\mathrm{ctbl}}(\mathbb{P})$ に対し両側無限自由列 $[s_k] \cap L_{x_i} = \emptyset$（$\forall i \neq k$）は一般には存在せず偽（稠密列挙を含む $L_z$ で最小添字 $k$ が破綻）。(2) 非 $\sigma$-コンパクト性を用いた累積単調減少列 $U_m = B(\mathbf{0}; \{e_0, \dots, e_m\}, 1)$ は任意部分族の和が最小添字元に一致するため自明に CP となる。
- `[X-0034]`, `[X-0035]`（**ギャップ A の構造障害**）：0 < $r < R$ の場合、`[L-0085]`–`[L-0087]` の全条件（前後逃避と $z \notin L_m$ を含む）を満たす入れ子列 $U_m = B(\mathbf{0}; \{e_m\}, R) \cap B(\mathbf{0}; \{y_0, \dots, y_m\}, r)$ が CP となる（Barrier 1：`[X-0034]`）。さらに全 $m$ で $K_r(U_m) = \emptyset$ でも非凸振動脱出列が CP となる（Barrier 2：`[X-0035]`）。いずれも $|f(z)| \le r < R$ が強制され $(1 - \theta)f$ で近似できるためであり、`[L-0085]`–`[L-0087]` 単体からは $r_j < R$ を閉じられない。

## これまでの試行（視点に沿って）
R06-P4 の失敗は、(A) 本体の無条件証明における壁と、(B) 草稿の各候補に対する査読欠陥に大別される：

1. **無条件 $\neg\mathrm{Proj.IsM1}$ 証明における失敗**：
   - $\mathcal{C}_j$ のスケール変換 $\frac{1}{r_j} U$ は $j$ が $R$ に依存するため $R/r_j > 1$ を回避できず、和が $\mathbf{0}$ の近傍基になる保証もないため破綻した。
   - 可算稠密集合上で $K_{1-1/j}(U_x \cap B_{\mathrm{unif}}(\mathbf{0}, 1+1/j))$ を避けても非凸振動脱出路を排除できず、単一関数 $f_0 \equiv 2$ テストも $L_x$ が共通点 $z_0$ 等を共有し得るため失敗した。
2. **R06-P4 候補群の査読で指摘された欠陥（未採択の直接原因）**：
   - **`C-R06-14`（軽微な欠陥, `C-R06-14.json`, `P4.json`）**：(1) $d_X$ の超距離公理および $B_{d_X}(x, 2^{-m}) = [x|_{m+1}]$ による誘導位相と直積位相の一致を証明せず暗黙に同一視し、閉性・無孤立点性・開集合への適用に飛躍が生じた。(2) ステップ 3 で開部分集合 $W \subseteq Q$ を「完備距離空間」と誤記した（$Q \setminus \{x_0\}$ のように制限距離で完備でない）。(3) ステップ 4(1) の $L = \emptyset$ ケースで $[s] \subseteq U$ の存在根拠と $[s] \cap \mathbb{P} \neq \emptyset$（$s^\frown 0^\omega \in [s]$）が欠落した。
   - **`C-R06-15`–`C-R06-17`（盲検合格, 草稿全体査読 `P4.json` で軽微指摘）**：`C-R06-16` ステップ 3(c) の $\mathcal{B}_m^{(0)}$ は互いに素でないため「可算分割」ではなく「可算族による可算被覆」と書くべき箇所があった。`C-R06-17` では固定 $\mathcal{B}$ への結論と全称量化（任意の $\sigma$-CP 開近傍基に対する (A1)–(A3) 仮定 $\implies \neg\mathrm{Proj.IsM1}(Z)$）の書き分け、ステップ 3 の「$[z_0|_k] \cap Q$ で補痩」（$Q$ で補痩ではない）、ステップ 4 の $z \notin \bigcup_m W_m$（`D-L3` の主張 $z \notin L_{e_m} = \{e_m\}$ からは直ちに出ないため $W_m \to z$ と互いに素性の 1 行根拠が必要）が指摘された。
   - **`C-R06-18`（軽微な欠陥, `C-R06-18.json`）**：Barrier 2 末尾で「$g \in B(\mathbf{0}; \{e_m, z\}, r) \cap B(f; M', \eta)$」と誤記した。$|f(e_m)| < R$ のみからは $|g(e_m)| = (1-\theta)|f(e_m)| < r$ は従わず、正しくは $B(\mathbf{0}; \{e_m\}, R) \cap B(\mathbf{0}; \{z\}, r)$ であり、$M'$ に対する $C_{M'}$ の使用明記も抜けていた。
   - **`C-R06-19`（重大な欠陥, `C-R06-19.json`, `P4.json`）**：(1)–(3) と (4) を 1 補題に統合した結果、(4) の証明が `C-R06-18`・`C-R06-17`・`[L-0087]` の**公開主張に含まれない内部記号・構成**（`C-R06-18` の `(i)–(iv)`, $g_m, c, g = (1-\theta)f$ や $f_0, g$）に依存し、盲検検証で致命的・重大な論理飛躍と判定された。さらに、`[L-0084]` の注記への $f_0, \delta$ 混入、$r_j \ge 1/2$ 時の $\varepsilon^* = R < 1/2$ 採用の欠落、(A3) での $R(1 + \frac{1}{m_0+1}) \le 1/2$ なる $m \ge m_0$ 制限および $V_0$ が基本円筒である確認の欠落、`depends_on` からの `[L-0035]` 漏れも重なった。

## まだ答えの出ていない小さな問い
- （主命題への残余課題）`[L-0085]` で $r_j < R$ かつ $\{x \in [z_0|_k] \cap Q : x \in K_{r_j}(U_x)\}$ が痩集合となるとき、単元集合だけでなく一般のコンパクト集合 $K \subseteq [z_0|_k]$ に対する $U_K \in \mathcal{C}_j$ を用いて Barrier 1・Barrier 2 を同時に破綻させられるか。
- （本修復での検算課題）分割後の後半補題（旧 `C-R06-19`(4)）において、$F_{[-1/2, 1/2]}$ 上で再記述する `[L-0084]`–`[L-0087]`・ギャップ B・(A1)–(A3)・Barrier 1/2 の各構成関数（$f_0, g, g_m$）の値域が、端点を含め完全に $[-1/2, 1/2]$ に収まることの明示的検算。

## 参照ファイル
- `problem/SPEC.md`
- `ledger/ledger.jsonl`（特に `[L-0002]`, `[L-0005]`, `[L-0035]`, `[L-0039]`, `[L-0047]`〜`[L-0049]`, `[L-0076]`, `[L-0084]`〜`[L-0087]`）
- `ledger/dead_ends.jsonl`（特に `[X-0007]`, `[X-0010]`, `[X-0011]`, `[X-0019]`, `[X-0021]`, `[X-0023]`, `[X-0028]`, `[X-0030]`, `[X-0032]`〜`[X-0036]`）
- `rounds/R06/drafts/P4.md`
- `rounds/R06/verdicts/P4.json`, `rounds/R06/verdicts/C-R06-14.json`, `rounds/R06/verdicts/C-R06-15.json`, `rounds/R06/verdicts/C-R06-16.json`, `rounds/R06/verdicts/C-R06-17.json`, `rounds/R06/verdicts/C-R06-18.json`, `rounds/R06/verdicts/C-R06-19.json`
</ブリーフィング R07-P1>