# ブリーフィング R10-P1
## 目標
既閉対象（$(\mathbb{P}, 2^\omega)$ 上の $C_{\mathcal{K}}(X, \mathbb{R})$・$F_{[0, 1]}$、`C_k(2^\omega, B)`・`C_k(\mathbb{P}, B)`、`C_p(X, \mathbb{R})` 等）から独立した関数空間フロンティアとして、可算・非局所コンパクト・非 Polish 距離空間 $\mathbb{Q}$（または $Q_0 := \{s^\frown 0^\omega : s \in \mathbb{N}^{<\mathbb{N}}\} \subseteq \mathbb{P}$）上のコンパクト開位相関数空間 $C_k(\mathbb{Q}, \{0, 1\})$ および $C_k(\mathbb{Q}, \mathbb{R})$（さらに必要に応じ一般の非 Polish 可分零次元距離空間 $X$ 上の $C_k(X, \{0, 1\})$ や $C_k(X, \mathbb{R})$）が ZFC において `Proj.IsM3`・$M_2$・`Proj.IsM1` のいずれを満たし、いずれを満たさないかを判定・証明する。とくに：
1. $C_k(\mathbb{Q}, \{0, 1\})$ が `Proj.IsM3`（または `[L-0012]`(b) の $\sigma$-クッション対開基）を満たすか否かを決定し証明する（否定なら `¬Proj.IsM3`、肯定なら層化写像や $M_0$ / `Proj.IsM1` 性の検証）。
2. `Proj.IsM3(C_k(\mathbb{Q}, \{0, 1\}))` または `Proj.IsM3(C_k(\mathbb{Q}, \mathbb{R}))` が成り立つ場合には、`Proj.IsM1` の成否（反例 `Proj.IsM3 ∧ ¬Proj.IsM1` となるか否か）を確定する。
- 制約：`[L-0122]`, `[L-0127]`, `[L-0132]`, `[L-0139]`, `[L-0140]` の既定着領域および `[X-0050]`–`[X-0057]` の既閉対象の再証明は行わない。

## 使える結果（状態つき）
### 形式検証済み（非形式検証済み・形式検証済み）
- `[L-0002]`：任意の $M_3$ 空間（`Proj.IsM3`）は $T_3$ 空間（$T_1$ かつ正則）である。
- `[L-0005]`：$M_3$ 空間の任意の部分空間は $M_3$ 空間である。
- `[L-0006]`：任意の $M_1$ 空間（`Proj.IsM1`）は $M_3$ 空間である。
- `[L-0013]`：任意の $M_3$ 空間は完全正規（全開集合が $F_\sigma$ かつ正規）かつ単調正規である。
- `[L-0021]`：台集合が可算な $M_3$ 空間は clopen $\sigma$-閉包保存開基を持ち、したがって $M_1$ 空間である。
- `[L-0029]`：$T_1$ 空間が $\sigma$-クッション対開基を持てば $M_3$ 空間（`Proj.IsM3`）である。
- `[L-0039]`：$\mathbb{P} = \mathbb{N}^{\mathbb{N}}$ の基本性質（基本円筒 $[s]$ による clopen 可算開基、clopen 分離定理、コンパクト性特徴付け $K \subseteq K_b$）。
- `[L-0042]`：$\mathcal{I}_{\mathrm{ctbl}}(\mathbb{P}) = \{K \in \mathcal{K}(\mathbb{P}) : K \text{ は高々可算}\}$ は単元集合を含み有限和・閉交わりで閉じ、$\tau_p \subsetneq \tau_{\mathcal{I}_{\mathrm{ctbl}}} \subsetneq \tau_k$。累積最大値箱型写像 $\varphi$ は $\mathcal{I}_{\mathrm{ctbl}}$ に閉じない。
- `[L-0061]`：$M_0$ 空間（clopen $\sigma$-閉包保存開基を持つ $T_3$ 空間）の任意の部分空間は $M_0$ 空間であり、特に `Proj.IsM1` かつ `Proj.IsM3` を満たす。

### 非形式検証済み（形式状態：未着手）
- `[L-0012]`：$M_3$ 空間ならば (a) 閉層化写像 $G(F, n)$ を持ち、(b) $\sigma$-クッション対開基を持つ。
- `[L-0030]`：$C_k(\mathbb{P}, \mathbb{R})$ の $T_3$ 性、可算 $k$-ネットワーク・可算閉ネットワーク、弧状連結性。
- `[L-0044]`：$C_k(\mathbb{P}, \{0, 1\})$ は $M_0$ 空間（よって `Proj.IsM1` かつ `Proj.IsM3`）である。
- `[L-0055]`：$X_\Sigma \in \{2^\omega, \mathbb{P}\}$ 上の拡大写像 $\Gamma(K)$ のコンパクト保存性および $\mathcal{I}_{\mathrm{ctbl}}, \mathcal{K}_P$ への閉性。
- `[L-0062]`：距離空間 $(M, d)$ を終域とする $C_k(X, M)$ の位相はコンパクト上の一様収束位相と一致し、閉部分空間 $A \subseteq M$ に対し $C_k(X, A)$ は $C_k(X, M)$ の閉部分空間となる。
- `[L-0095]`–`[L-0098]`：$Y_{\mathrm{ctbl}} := C_{\mathcal{I}_{\mathrm{ctbl}}}(\mathbb{P}, \{0, 1\})$ について、可算コンパクト集合 $L_K$（`[L-0095]`）、境界整礎木上の超限再帰による有限集合 $K_W \subseteq W$（`[L-0096]`）、交差条件 $W \cap L_K \neq \emptyset \implies W \cap K_W \cap L_K \neq \emptyset$（`[L-0097]`）、および $Y_{\mathrm{ctbl}}$ が $M_0$ 空間（`Proj.IsM1` かつ `Proj.IsM3`）であること（`[L-0098]`）。
- `[L-0127]`：(1) $M_2 \implies M_3$、(2) $T_3$ 空間が $M_1$ であることと正則閉集合からなる $\sigma$-CP 準基を持つことは同値。

## 関係する行き止まり
- `[X-0032]`：$Y_{\mathrm{ctbl}} = C_{\mathcal{I}_{\mathrm{ctbl}}}(\mathbb{P}, \{0, 1\})$ や可算 clopen 開基を持つ $T_1$ 空間 $M$ に対する $C_{\mathcal{I}_{\mathrm{ctbl}}}(\mathbb{P}, M)$ およびその任意部分空間には `Proj.IsM3 ∧ ¬Proj.IsM1` 反例は存在しない（ZFC で $M_0 \subseteq \mathrm{Proj.IsM1}$）。
- `[X-0053]`：$C_k(2^\omega, B)$ および $C_k(\mathbb{P}, B)$（$B$ は `[L-0015]` の蝶ネクタイ空間）はいずれも `¬Proj.IsM3`（`[L-0138]`）。
- `[X-0054]`：全点が $G_\delta$ である非可算正規 $T_1$ 空間（特に非可算 $M_3$ 空間・非可算距離空間）上の $C_p(X, \mathbb{R})$ は `¬Proj.IsM3`。
- その他の既閉対象（再試行不可）：$(\mathbb{P}, 2^\omega)$ 上の 4 組 $(X, \mathcal{K})$ における $C_{\mathcal{K}}(X, \mathbb{R})$・$F_{[0, 1]}$ の特定構成・近傍基候補（`[X-0034]`–`[X-0042]`, `[X-0047]`–`[X-0049]`）、および `[X-0050]`–`[X-0052]`, `[X-0055]`–`[X-0057]`。

## これまでの試行（視点に沿って）
（最小限の視点のため過去の試行経緯は省略する。既閉対象 `[X-0034]`–`[X-0042]`, `[X-0047]`–`[X-0057]` との重複を回避すること。）

## まだ答えの出ていない小さな問い
- 文献調査（`literature/requests/Q-0016.md`・`literature/SURVEY.md`）の状況：
  - **Gartside–Reznichenko (2000)**（*Fund. Math.* **164**, 97–114）：Polish 空間 $X$ で $C_k(X, \mathbb{R})$ は $M_3$。逆予想（可分距離空間で層状 $\implies$ Polish か）の完全解決は文献調査上**[未確認]**。
  - **Nyikos（2007–2008 頃, *Topology Appl.*；原論文細部未閲覧）**：全コンパクト部分集合が可算な 0 次元可分距離空間 $X$ で $C_k(X, \mathbb{R})$ が層状ならば $X$ は散在的（scattered）。$\mathbb{Q}$ は可算・非散在的なので **$C_k(\mathbb{Q}, \mathbb{R})$ は非 $M_3$（よって非 $M_2$・非 $M_1$）** と報告されている（**Christensen 1974** のコンパクト解像障害、**Tsaban–Zdomskyy 2008 頃**の拡張と関連；本台帳では未証明）。
  - **Gabriyelyan (2015, `arXiv:1504.04198`)**：$C_k(\mathbb{Q}, \{0, 1\})$ は正規かつ可算緊密性を持つが、Ascoli 空間・$k_\mathbb{R}$-空間・$k$-空間・sequential 空間・Fréchet–Urysohn 空間・Polish 空間のいずれでもない。
  - **$C_k(\mathbb{Q}, \{0, 1\})$ の $M_3$・$M_2$・$M_1$ 性**：$C_k(\mathbb{Q}, \{0, 1\})$ は $C_k(\mathbb{Q}, \mathbb{R})$ の閉部分空間であるため、$C_k(\mathbb{Q}, \mathbb{R})$ の非 $M_3$ 性からは直ちには従わず、文献上も確定主張は**[未確認]**。
- 本スロットで決着をつけるべき問い：
  1. $C_k(\mathbb{Q}, \mathbb{R})$ が ZFC で `¬Proj.IsM3` であることの自己完結的証明。
  2. $C_k(\mathbb{Q}, \{0, 1\})$ における `Proj.IsM3`（`[L-0012]`(b) 等）の成否。
  3. もし `Proj.IsM3(C_k(\mathbb{Q}, \{0, 1\}))` が成り立つ場合、$M_0$ 性・`Proj.IsM1` 性の成否。
  4. 一般の非 Polish 可分零次元距離空間 $X$ 上の $C_k(X, \{0, 1\})$・$C_k(X, \mathbb{R})$ における $M_3$・$M_2$・$M_1$ の境界。

## 参照ファイル
- 定義・問題仕様：`lean/Proj/Defs.lean`, `problem/SPEC.md`
- 台帳・補題一覧：`ledger/ledger.jsonl`, `record/scratch/ledger_view_R10.txt`
- 行き止まり：`ledger/dead_ends.jsonl`, `record/scratch/dead_ends_view_R10.txt`
- 文献調査：`literature/SURVEY.md`, `literature/requests/Q-0016.md`
