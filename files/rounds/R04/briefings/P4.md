<ブリーフィング R04-P4>
## 目標
閉部分空間における $M_1$ 性の成否（Heath–Junnila 1981 枠組み）について、先入観なく次の 2 点を判定・証明・構成すること：
1. $F_S := \{f \in C_k(\mathbb{P}, \mathbb{R}) : f(\mathbb{P}) \subseteq S\} = C_k(\mathbb{P}, S)$（$\mathbb{P} = \mathbb{N}^{\mathbb{N}}$、$S := \{0\} \cup \{1/m : m \in \mathbb{N}_{\ge 1}\}$）が `Proj.IsM1(F_S)` を満たすか否か（$\neg\mathrm{Proj.IsM1}(F_S)$ か否か）の決定と証明。
2. $F_S$ 以外も含め、$M_1$ 空間（`[L-0044]` で確定済みの $Y = C_k(\mathbb{P}, \{0, 1\})$、他の $M_0$ 空間、あるいは `Proj.IsM1` を明示仮定とした $C_k(\mathbb{P}, \mathbb{R})$ 等）の閉部分空間 $F$ で $\neg\mathrm{Proj.IsM1}(F)$ を満たす具体例の探索・構成（または当該クラスにおける $M_1$ 性の確定）。

**構造的整理（`literature/requests/Q-0012.md`）**：`[L-0044]` により $Y = C_k(\mathbb{P}, \{0, 1\})$ は $M_0$ 空間（$\sigma$-CP clopen 開基を持つ $T_3$ 空間）として確定済みであり、$S \hookrightarrow \{0, 1\}^{\mathbb{N}}$ より $F_S$ は可算積 $Y^{\mathbb{N}}$ の閉部分空間へ埋め込める。したがって「$M_0$ 空間の可算積・閉部分空間で $M_1$ 性（あるいは $M_0$ 性）が保たれるか否か」が $F_S$ の運命を決める（もし $M_0 \implies \mu\text{-空間} \implies \text{hereditarily } M_1$ が成り立つなら $F_S$ は $M_1$ になり得、逆にそこで破綻するなら決定的な $M_1$ 閉部分空間反例を与える；ただし文献上のこの含意の原典細部は `[未確認]` のためブラックボックス援用は不可）。

**再検証厳禁**：$Y = C_k(\mathbb{P}, \{0, 1\})$（`[L-0044]`）、$\mathcal{K}^{(<n)}$（`[L-0045]`）、蝶ネクタイ空間 $B$（`[L-0015]`, `[X-0020]`）、$S_2$（`[L-0018]`）、$W_I$（`[L-0019]`）、$X_1$〜$X_4$（`[L-0031]` 等）、および $F_S$ の標準基本近傍への `[L-0027]` 単純適用（`[X-0019]`）の再検証は行わないこと。

## 使える結果（状態つき）
**形式検証済み**
- `[L-0006]`（非形式：非形式検証済み、形式：形式検証済み）：任意の $M_1$ 空間は $M_3$ 空間である。

**非形式検証済み（形式：未着手）**
- `[L-0005]`：$M_3$ 空間の任意の部分空間は $M_3$ 空間である。
- `[L-0027]`：$M_1$ 空間 $(X, \tau)$ とその $\sigma$-CP 開基 $\mathcal{B}$ に対し、部分集合 $F \subseteq X$ がすべての $B \in \mathcal{B}$ で境界保存条件 $\overline{B}^X \cap F \subseteq \overline{B \cap F}^F$ を満たすならば、$(F, \tau_F)$ も $M_1$ 空間である（特に開部分空間・稠密部分空間は $M_1$）。
- `[L-0030]`：$C_k(\mathbb{P})$ において $\{f + B(K, \varepsilon) : K \in \mathcal{K}^*(\mathbb{P}),\ \varepsilon > 0\}$ は基本開近傍系をなし、$T_3$ 空間、可算 $k$-ネットワーク・可算閉ネットワークを持ち、弧状連結である。
- `[L-0039]`：$\mathbb{P} = \mathbb{N}^{\mathbb{N}}$ の基本円筒 $[s]$ は clopen かつ階層的であり、clopen 分離定理（閉 $F \subseteq$ 開 $W$ に対し clopen $V$ で $F \subseteq V \subseteq W$）およびコンパクト性特徴付け（閉かつ $K_b := \prod_i \{0, \dots, b(i)\}$ 有界）が成り立つ。
- `[L-0040]`：コンパクトイデアル空間 $C_{\mathcal{K}}(\mathbb{P}, \mathbb{R})$ は有効な $T_3$・非可算・非 $\sigma$-離散・$\mathbf{0}$ 非第一可算であり、写像対 $(\varphi, \Phi)$ による $M_3$ 特徴付けを持つ。
- `[L-0043]`：$C_k(\mathbb{P}, \mathbb{R})$ における連続レトラクション閉包条件（(1)）、$\varphi$-反復和族の非 CP 性（(2)）、および 2 値遮断と逃避列条件（(3)）。
- `[L-0044]`：$Y = C_k(\mathbb{P}, \{0, 1\})$ は clopen 集合からなる $\sigma$-CP 開基を持つ $T_3$ 空間（$M_0$ 空間）であり、特に `Proj.IsM1(Y)` かつ `Proj.IsM3(Y)` を満たす。

**そのまま前提に使えない結果・除外対象**
- $C_k(\mathbb{P}, \mathbb{R})$ の `Proj.IsM3`（`C-R03-10` は台帳未登録で R04-P1 にて修復中＝草稿相当）および `Proj.IsM1`（Tamano 2008 は台帳未登録）：使う場合は必ず「仮定」と明記して切り離すこと（`[L-0044]` の $Y$ のみ台帳確定済み）。
- `[L-0015]`（非形式：非形式検証済み、形式：未着手、`unverified_premises`: Nagata–Smirnov, Baire）および `[L-0045]`（非形式：非形式検証済み、形式：未着手）：再検証対象から除外。
- `literature/requests/Q-0012.md` 所載の文献定理（Tamano 1989 の stratifiable $\mu$-空間 $\implies$ hereditarily $M_1$、Mizokami 2004 等）：原典細部 `[未確認]` のため直接前提にせず、用いる場合は「仮定」と明記すること。

## 関係する行き止まり
- `[X-0019]`：**偽の主張**：$F_S = C_k(\mathbb{P}, S)$ において標準基本開近傍 $B := B(\mathbf{0}; K, 1/m)$（$K \in \mathcal{K}^*(\mathbb{P}),\ m \ge 1$）が `[L-0027]` の境界保存条件 $\overline{B}^{C_k(\mathbb{P})} \cap F_S \subseteq \overline{B \cap F_S}^{F_S}$ を満たす。**理由**：定数関数 $g_0 := \mathbf{1/m} \in F_S$ は定数関数 $h_\eta := \mathbf{1/m - \eta}$ により $\overline{B}^{C_k(\mathbb{P})} \cap F_S$ に属する一方、$S \cap (-1/m, 1/m) = S \cap [0, 1/(m+1)]$ より $B \cap F_S$ の元は $K$ 上で値 $\le 1/(m+1)$ をとり、$x_0 \in K$ に対する開近傍 $B(g_0; \{x_0\}, \frac{1}{m(m+1)}) \cap F_S$ と交わらないため $g_0 \notin \overline{B \cap F_S}^{F_S}$。
- `[X-0013]`：**偽の主張**：$Y = C_k(\mathbb{P}, \{0, 1\}) \cong \mathcal{O}(\mathbb{P})$ において $\mathbf{0} = \emptyset$ の単元標準近傍族 $\{N(\emptyset; \{x\}) : x \in \mathbb{P}\}$ および標準基本近傍基 $\{N(\emptyset; K)\}$ は CP である。**理由**：各元は clopen だが和の閉包が $\mathbb{P} = \mathbf{1}_{\mathbb{P}}$ を含む。
- `[X-0020]`：**偽の主張**：蝶ネクタイ空間 $(B, \tau_B)$（`[L-0015]`）の任意の部分集合 $F$ が $(F \cap (\mathbb{R} \times \{0\})) \cup (F \cap \{(u, v) : v \neq 0\})$ として $\sigma$-離散となる。**理由**：基本近傍 $T(x, r)$ は $v = 0$ の点を含むため、閉部分空間 $\mathbb{R} \times \{0\}$ は通常の $\mathbb{R}$ と同相（非可算・第二可算ゆえ非 $\sigma$-離散）である。

## これまでの試行（視点に沿って）
（「最小限」視点のため経緯の詳述は省略する。既決事項として、`[X-0019]` により $F_S$ の標準近傍への `[L-0027]` 単純適用は破綻済みであり、`[L-0044]` の $M_0$ 空間 $Y$ と埋め込み $F_S \hookrightarrow Y^{\mathbb{N}}$ を経て、$M_0$ 空間の可算積・閉部分空間における $M_1$ 性／非 $M_1$ 性の成否が未決着の分岐点として残っている。）

## まだ答えの出ていない小さな問い
1. **$M_0$ 空間の可算積・閉部分空間の安定性**：`[L-0044]` の $Y = C_k(\mathbb{P}, \{0, 1\})$ の可算積 $Y^{\mathbb{N}}$ は $M_0$（あるいは $M_1$）を保つか？また一般の $M_0$ 空間（または $Y$・$Y^{\mathbb{N}}$）の閉部分空間は常に $M_0$／$M_1$ となるか、それとも $\sigma$-CP 開基を失う閉部分空間を構成できるか？
2. **$F_S = C_k(\mathbb{P}, S)$ 自身の $M_1$ 性判定**：標準基本近傍での `[L-0027]` 失敗（`[X-0019]`）を回避して $F_S$ に直接 $\sigma$-CP 開基（たとえば clopen 開基や離散値近傍基）を構成できるか、あるいは $F_S$ 上に $\sigma$-CP 開基が存在しないこと（$\neg\mathrm{Proj.IsM1}(F_S)$）を示せるか？
3. **他の $M_0$／$M_1$ 閉部分空間における反例構成**：$Y = C_k(\mathbb{P}, \{0, 1\})$ や $C_k(\mathbb{P}, \mathbb{R})$（$M_1$ 性を仮定として分離）の別の閉部分空間、あるいは `Proj.IsM1(Z)` と「ある閉部分空間 $F \subseteq Z$ での $\neg\mathrm{Proj.IsM1}(F)$」を同時に直接構成できるモデルがあるか？

## 参照ファイル
- `problem/PROBLEM.md`, `problem/SPEC.md`, `lean/Proj/Defs.lean`
- `ledger/ledger.jsonl`, `ledger/dead_ends.jsonl`
- `ledger/proofs/L-0005.md`, `ledger/proofs/L-0006.md`, `ledger/proofs/L-0027.md`, `ledger/proofs/L-0030.md`, `ledger/proofs/L-0039.md`, `ledger/proofs/L-0040.md`, `ledger/proofs/L-0043.md`, `ledger/proofs/L-0044.md`
- `literature/requests/Q-0012.md`, `rounds/R04/plan.json`
- `rounds/R03/drafts/P4.md`, `rounds/R03/verdicts/P4.json`

## 証明者自己点検チェックリスト
1. **近傍定義式の 1 行確認**：既知空間へ部分空間・離散性補題を適用する際、`ledger/ledger.jsonl` の `statement` に書かれた近傍定義式を必ず 1 行書き下して部分空間位相を確認したか（`[X-0020]` 型の混同防止）。
2. **座標・添字・分岐順序の検算**：有限接頭辞 $x|_m$ や距離評価 $2^{-k}$ 等を使う箇所を、最小具体例（$s = \langle\rangle, j = 0$ や座標 $m$ の不一致）で 1 回検算し、「分岐が先、条件付き選択が後」の順序になっているか確認したか。
3. **推敲メモの削除**：草稿内に「`?`」「注意：」「正確には…」等の推敲途中のメモが残っていないか確認したか。
4. **未検証前提・未登録仮定の明示**：引用した台帳補題が持つ `unverified_premises`、使用した古典定理（Tychonoff・Baire・Nagata–Smirnov 等）、および台帳未登録の上位空間の性質（`C_k(\mathbb{P}, \mathbb{R})` の `Proj.IsM3` / `Proj.IsM1` 等）をすべて `unverified_premises` または明示的な「仮定」として切り離したか。
</ブリーフィング R04-P4>