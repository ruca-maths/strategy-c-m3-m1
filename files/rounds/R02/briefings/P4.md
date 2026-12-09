<ブリーフィング R02-P4>
## 目標
`problem/SPEC.md`（§1, §2, §10）および `lean/Proj/Defs.lean` の定義に従い、$C_k(\mathbb{P})$（$\mathbb{P} = \mathbb{N}^{\mathbb{N}}$）以外の具体的な非可算・非 $\sigma$-離散・非第一可算な位相空間 $(X, \tau)$（`X : Type`）を構成し、`Proj.IsM3 X` かつ `¬ Proj.IsM1 X`（または少なくとも `Proj.IsM3 X` かつある点 $x_0 \in X$ で閉包保存な開近傍基が非存在）となる反例が成立するか否かを自己完結に検証する。

主な探索方向：
- $M_1$ 空間（または $M_0$ 空間）の閉部分空間・完全写像（perfect retraction 等）による像（[文献: Heath–Junnila 1981, *Stratifiable spaces as subspaces and continuous images of $M_1$-spaces*, Proc. Amer. Math. Soc. 83, 146–148]）
- $C_k(\mathbb{P})$ の閉部分空間、または $C_p(\mathbb{P})$ と $C_k(\mathbb{P})$ の中間位相 $C_{\mathcal{K}}(\mathbb{P})$（[文献: Tamano 2022, *Stratifiability and the $\mu$-space property of function spaces with intermediate topologies*, Topology Proc. 59, 243–262]）
- 連続体濃度の集積構造を持つ空間、あるいは任意の開近傍基が閉包保存にならないよう層化条件を保ちつつ設計した空間

## 使える結果（状態つき）

### 形式検証済み（非形式状態：非形式検証済み）
- `[L-0002]`：任意の $M_3$ 空間は $T_3$ 空間（$T_1$ かつ正則）である。
- `[L-0003]`：任意の $M_3$ 空間は、定義の条件 (i)(ii) に加えて単調増大性 $S'(U, n) \subseteq S'(U, n+1)$ を満たす層化写像 $S'$ を持つ。

### 非形式検証済み（形式状態：未着手）
- `[L-0005]`：任意の $M_3$ 空間 $(X, \tau)$ の任意の部分空間 $(Y, \tau_Y)$ は $M_3$ 空間である（`[L-0004]` に部分空間閉包公式・最大開拡張あり）。
- `[L-0006]`：任意の $M_1$ 空間は $M_3$ 空間である。
- `[L-0007]`・`[L-0012]`：$M_3$ 空間は閉集合に対する単調減少開近傍列 $G(F, n)$（$F = \bigcap_n G(F, n) = \bigcap_n \overline{G(F, n)}$ 等）および $\sigma$-クッション対開基を持つ。
- `[L-0013]`：任意の $M_3$ 空間は完全正規（全開集合が $F_\sigma$ かつ正規）かつ単調正規である。
- `[L-0011]`・`[L-0016]`：有限 $T_1$ 空間（特に有限 $M_3$ 空間）は離散で $M_1$。有限空間上で弱層化可能性は全開集合 clopen と同値。
- `[L-0015]`：標準蝶ネクタイ空間 $(B, \tau_B)$（$B = \mathbb{R}^2$、$v \neq 0$ 孤立、$(x, 0)$ の近傍は $|u-x|<r, |v|<r|u-x|$）は第一可算・$T_1$・$M_3$・$M_1$ であり、$\sigma$-局所有限開基を持たない（注：Baire の範疇定理・Nagata–Smirnov 定理を未検証の前提として使用）。
- `[L-0017]`：(1) $M_3$ 空間は正規；(2) Michael 直線 $\mathbb{R}_M$ は非 $M_3$；(3) Heath の $V$ 空間と $0 < |v|$ 非標準蝶ネクタイ空間は非正規かつ非 $M_3$（注：Baire の範疇定理を未検証の前提として使用）。
- `[L-0018]`：Arens 空間 $S_2$ は $T_1$・$\infty$ で非第一可算・$M_3$・$M_1$ である。
- `[L-0019]`：任意の無限集合 $I$ に対する CW ハリネズミ $W_I$ は $T_1$・連結・非第一可算・$M_3$・$M_1$ である。

### 文献上の既知事項（台帳外：証明の前提とする場合は仮定と明記するか自己完結に証明すること）
- 以下のクラスは文献上すべて $M_1$ とされ、反例候補から回避すべき対象である（`literature/SURVEY.md`, `Q-0003.md`, `Q-0005.md`）：
  - $\sigma$-離散（特に可算）$M_3$ 空間（[文献: Gruenhage 1978, *Stratifiable $\sigma$-discrete spaces are $M_1$*, Proc. Amer. Math. Soc. 72, 189–190]、定理番号[要確認]）
  - Lašnev 空間（距離空間の閉連続像）（[文献: Slaughter 1973, *The closed image of a metrizable space is $M_1$*, Proc. Amer. Math. Soc. 37, 309–314]、定理番号[要確認]）
  - Polish 空間 $X$（特に $\mathbb{P} = \mathbb{N}^{\mathbb{N}}$）に対する $C_k(X)$（[文献: Tamano 2008, *A base, a quasi-base, and a monotone normality operator for $C_k(P)$*, Topology Proc. 32, 277–290]；Gruenhage サーベイ Thm 7.3 経由で確認、原論文細部[要確認]）
- Chen–Wang (2018, `arXiv:1809.03763`) は未査読プレプリントかつ本文未取得のため利用不可（`literature/requests/Q-0002.md`）。

## 関係する行き止まり
- `[X-0001]`（偽：「第一可算 $M_3$ 空間は距離化可能／$\sigma$-局所有限開基を持つ」）：標準蝶ネクタイ空間 $(B, \tau_B)$ が第一可算・$M_3$・$M_1$ だが Baire 範疇定理と鳩ノ巣原理により $\sigma$-局所有限開基を持たない。
- `[X-0005]`（偽：「有限 $T_0$ 非 $T_1$ 空間に弱層化写像を持つものがある」）：有限弱層化空間は最小開近傍の閉性から全開集合 clopen となり、$T_0$ 性から離散（$T_1$）になる。
- `[X-0006]`（偽：「$\mathbb{R}_M$・Heath の $V$ 空間・$0<|v|$ 蝶ネクタイ空間は $M_3$ または正規」）：$\mathbb{R}_M$ は $\mathbb{R}\setminus\mathbb{Q}$ の層化が疎となり Baire 範疇定理に反する。後二者は $\mathbb{Q}\times\{0\}$ と $(\mathbb{R}\setminus\mathbb{Q})\times\{0\}$ が Baire 範疇定理より開分離不能で非正規。
- `[X-0002]`・`[X-0003]`・`[X-0004]`・`[X-0008]`（閉包保存性の誤った保存則）：層化像 $\{S(U, n)\}$ や $\{G(\{x\}, n)\}$（`[X-0002]`）、閉包保存閉族の内部や正則閉包の族（`[X-0003]`）、点の閉包保存開近傍基の点ごと和（`[X-0004]`）、閉包保存開族と開集合・閉部分空間との交差（`[X-0008]`）は、いずれも一般には閉包保存性を保たない（$\mathbb{R}$ 上で反例あり）。
- `[X-0007]`（偽：「$C_k(\mathbb{P})$ の標準コンパクト開近傍基・箱型近傍基は閉包保存」）：$\mathbf{0} \in C_k(\mathbb{P})$ の標準基・箱型基は閉包保存でない（単体では非 $M_1$ 性の証明にならない）。

## これまでの試行（視点に沿って）
（「最小限」視点のため経緯は省略する。確定した利用可能補題・文献状況・行き止まりは上節の通り。）

## まだ答えの出ていない小さな問い
1. **$M_1$ 空間の閉部分空間・完全像**：具体的な $M_1$ 空間（例：$C_k(\mathbb{P})$ や $M_0$ 空間、あるいは直積・極限構成）の閉部分空間 $Y \subseteq X$ や perfect retraction 像において、`[L-0005]` により $M_3$ 性を保ちつつ、ある点で閉包保存開近傍基（または $\sigma$-閉包保存開基全体）が破綻する具体例はあるか（`[X-0008]` 参照）。
2. **中間位相関数空間**：$C_p(\mathbb{P})$ と $C_k(\mathbb{P})$ の間の中間位相 $C_{\mathcal{K}}(\mathbb{P})$ において、層状性を保ちつつ非 $M_1$ となるイデアル $\mathcal{K}$ は構成できるか。
3. **非可算・非 $\sigma$-離散・非第一可算の設計**：`[L-0013]`（完全正規・単調正規）を満たしながら、ある点 $x_0$ で開近傍基の任意の可算分割が必ず非閉包保存な部分族を含むような具体的空間を構成できるか。

## 参照ファイル
- 定義・仕様：`problem/SPEC.md`, `lean/Proj/Defs.lean`, `lean/Proj/Problem.lean`
- 台帳・証明：`ledger/ledger.jsonl`, `ledger/dead_ends.jsonl`, `ledger/proofs/L-0005.md`, `ledger/proofs/L-0006.md`, `ledger/proofs/L-0013.md`, `ledger/proofs/L-0015.md`, `ledger/proofs/L-0017.md`, `ledger/proofs/L-0018.md`, `ledger/proofs/L-0019.md`
- 文献調査：`literature/SURVEY.md`, `literature/requests/Q-0002.md`, `literature/requests/Q-0003.md`, `literature/requests/Q-0005.md`
</ブリーフィング R02-P4>