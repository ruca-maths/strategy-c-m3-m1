<ブリーフィング R02-P3>
## 目標
1. 関数空間 $C_k(\mathbb{P})$（$\mathbb{P} = \mathbb{N}^{\mathbb{N}}$、コンパクト開位相）が $M_3$ 空間（`Proj.IsM3`）であることを自己完結に証明する。
2. $\mathbf{0} \in C_k(\mathbb{P})$ の閉包保存（CP）開近傍基の非存在または $\neg\,\mathrm{Proj.IsM1}(C_k(\mathbb{P}))$ の成否を判定・検証し、あわせて「$M_1$ 空間で各点または各閉集合が CP 外開基を持つか」という橋渡し補題の成否を検証する。
3. **最新文献調査による重要な方針修正**：文献調査 `[Q-0005]`（Gruenhage サーベイ Theorem 7.3）は **Tamano (2008) により $C_k(\mathbb{P})$ 自体はすでに $M_1$ 空間である**と報告しており、`[Q-0004]`（Mizokami 2004）は**任意の $M_1$ 空間の全閉集合（特に各点 $\{x\}$）が CP 外開基を持つ**と報告している。ゆえに「$C_k(\mathbb{P})$ 自体が非 $M_1$」という不可能目標に固執せず、(a) 標準近傍基の破綻 `[X-0007]` を超えてなぜ $C_k(\mathbb{P})$ が $M_1$（あるいは CP 開近傍基許容）になり得るのかの検証、および (b) Gruenhage サーベイが未解決とする「**$C_k(\mathbb{P})$ の閉部分空間が $M_1$ か（遺伝的 $M_1$ 性）**」「**$\mu$-空間性**」「**中間位相 $C_{\mathcal{K}}(\mathbb{P})$**」への展開まで扱うこと。

## 使える結果（状態つき）
**形式検証済み（非形式検証済み・形式検証済み）**
- `[L-0002]`：$M_3 \implies T_3$。
- `[L-0003]`：$M_3$ 空間は単調増大列（$S'(U, n) \subseteq S'(U, n+1)$）を与える層化写像を持つ。

**非形式検証済み（形式状態: 未着手）**
- `[L-0005]`：$M_3$ 性は任意の部分空間に遺伝する。
- `[L-0006]`：$M_1 \implies M_3$。
- `[L-0007]`：$M_3$ 空間の閉集合に対する減少開近傍列 $G(F, n)$ と点分離条件 $\overline{\bigcup_{y \in F} G(\{y\}, n)}$。
- `[L-0012]`：$M_3 \implies$ 閉層化 $G$ および $\sigma$-クッション対開基。
- `[L-0013]`：$M_3 \implies$ 完全正規かつ単調正規。
- `[L-0017]`：$M_3 \implies$ 正規空間、および Michael 直線・Heath の $V$ 空間・$0 < |v|$ 蝶ネクタイ空間の非 $M_3$ 性。
- `[L-0018]`：Arens 空間 $S_2$（可算・非第一可算）は $M_3$ かつ $M_1$。
- `[L-0019]`：CW ハリネズミ $W_I$（任意無限集合 $I$・非第一可算）は $M_3$ かつ $M_1$。

**草稿（前提として使用不可）**
- `[R01-P4/D-L5]`(1)(3)（$C_k(\mathbb{P})$ の $T_3$ 性・非第一可算性、閉包条件の必要十分条件）および `[R01-P4/D-L6]`(2)（素朴切捨て $G(U)$ の破綻）は「草稿（形式状態: 未着手）」であり、前提としては使えない。

## 関係する行き止まり
- `[X-0007]`：$C_k(\mathbb{P})$ の $\mathbf{0}$ における標準近傍基 $\mathcal{U}_0 = \{B(K, \frac{1}{n+1})\}$ および箱型族 $\mathcal{U}_{\mathrm{box}} = \{B(K_b, \frac{1}{n+1})\}$ が CP であるとの主張は偽。$b_m(i) = 1 + \delta_{i,m}$、$U_m = \{x : x(0)=\dots=x(m-1)=1, x(m)=2\}$ 上で $1+1/m$・他で $1$ をとる連続関数 $f$ が $\overline{\bigcup_{m \ge 1} B(K_{b_m}, 1)} \setminus \bigcup_{m \ge 1} \overline{B(K_{b_m}, 1)}$ に属する。
- `[X-0008]`：CP 開族の開集合 $V$ との交差や閉部分空間 $F$ へのトレースが CP 性を保つとの主張は偽。$\mathbb{R}$ 上の修正版 CP 開族 $B_m = (-1/m, 0) \cup (1/(m+1), 1/m) \cup (10+m, 10+m+1/2)$ と $V=(0,1)$（または $F=[0,1]$）の交差が $0$ で CP 性を破る。
- `[X-0003]`：CP 閉集合族の内部族 $\{\operatorname{int}(F)\}$ や正則閉包族 $\{\overline{\operatorname{int}(F)}\}$ が常に CP であるとの主張は偽（$\mathbb{R}$ 上の $\{0\} \cup [1/(m+1), 1/m]$ が反例）。
- `[X-0004]`：標準開球族や、点の CP 開近傍基からの単純な点ごと和族 $\mathcal{O}_F^{\mathrm{naive}}$ が CP であるとの主張は偽。
- `[X-0006]`：Michael 直線・Heath の $V$ 空間・$0<|v|$ 蝶ネクタイ空間が $M_3$（または正規）との主張は偽。

## これまでの試行（視点に沿って）
1. **Gartside–Reznichenko (2000) の $C_k(\mathbb{P})$ 層状性機構**：[文献: P. M. Gartside and E. A. Reznichenko 2000, *Fund. Math.* **164**, 97–114, Thm A, Prop 27(1), Lem 29] は、可分 0 次元距離空間 $X$ の非空コンパクト集合族 $\mathcal{K}^*(X)$ と非空 clopen 集合族 $\mathcal{O}^*(X)$ の間の写像対 $\varphi : \mathcal{K}^*(X) \to \mathcal{K}^*(X)$、$\Phi : \mathcal{O}^*(X) \to \mathcal{K}^*(X)$ で (i) $\Phi(U) \subseteq U$、(ii) $V \cap K \neq \emptyset \implies \varphi(K) \cap \Phi(V) \neq \emptyset$ を満たすものの存在により $C_k(X)$ の層状性を特徴付け、Polish 空間（特に $\mathbb{P}$）の $M_3$ 性を示した（原論文 PDF 未読のため $\mathbb{P}$ 上の具体的構成式は [要確認]）。しかし Gruenhage の指摘通り、この機構自体は $M_3$ 性を与えるものの $\sigma$-CP 開基の構成手掛かりを与えない。
2. **R01-P4 の実験と Tamano (2008) による $M_1$ 性の確立**：R01-P4 では `[X-0007]` により標準近傍基を反証したが、任意の近傍基を否定しようとすると、各 $p \in \mathbb{P}$ に対し下界錐 $K_p = \prod_i \{0, \dots, p(i)\}$ を含む近傍族では単純な台関数による反証が阻止される障壁に行き当たった。実際、[文献: K. Tamano 2008, *Topology Proc.* **32**, 277–290] は $C_k(\mathbb{P})$（さらに一般の Polish 空間 $X$ に対する $C_k(X)$）が $M_1$ であることを示した（Gruenhage サーベイ *"Generalized Metrizable Spaces"* Sec. 7, Thm 7.3 で確認済み、Tamano 原論文本文・構成細部は [要確認]）。なお [文献: G. Gruenhage and K. Tamano 2005, *Topology Appl.* **151**, 99–106] は $\sigma$-compact Polish 空間 $X$ で $C_k(X)$ が $\mu$-空間かつ遺伝的 $M_1$ になることも示している。
3. **外開基への橋渡し問題（Itō 1985・Mizokami 2004）**：[文献: M. Itō 1985, *Topology Appl.* **19**, 65–69] は「各点が CP 外開基を持つ $M_3$ 空間は $M_1$」を示し（中間補題の詳細は [要確認]）、[文献: T. Mizokami and N. Shimane 2000, *Topology Appl.* **105**, 1–13] は Property (P) 等で精密化した。逆方向については [文献: T. Mizokami 2004, *Topology Appl.* **141**, 197–206] が「任意の $M_1$ 空間の任意の閉集合（特に各点）は CP 外開基を持つ」ことを証明した（二次文献で確認済み、原論文本文と外開基定義の微細一致は [要確認]）。R01-P4 で $\sigma$-CP 開基からの素朴切捨て $G(U)$ が `[X-0008]` で破綻したのは、境界制御なしの切捨てが Mizokami の構成と異なるためと整理できる。
4. **残る未解決領域（閉部分空間と中間位相）**：[文献: R. W. Heath and H. J. K. Junnila 1981, *Proc. Amer. Math. Soc.* **83**, 146–148] より任意の $M_3$ 空間はある $M_1$ 空間の閉部分空間である。Gruenhage サーベイ Sec. 7（Thm 7.3 直後）は、Polish 空間 $X$ に対し **$C_k(X)$ が遺伝的 $M_1$ か**および **$\mu$-空間か**は未解決と明記しており、[文献: K. Tamano 2022, *Topology Proc.* **59**, 243–262] は $C_p(\mathbb{P})$ と $C_k(\mathbb{P})$ の間の中間位相 $C_{\mathcal{K}}(\mathbb{P})$ へ探索を広げている（細部は [要確認]）。

## まだ答えの出ていない小さな問い
1. $\mathbb{P} = \mathbb{N}^{\mathbb{N}}$ 上で Gartside–Reznichenko 型 $(\varphi, \Phi)$ 写像対（または直接の層化写像 $S$）を明示的に構成し、$C_k(\mathbb{P})$ が `Proj.IsM3` であることを自己完結に証明できるか？
2. $[0, 1]$ 値や下界錐 $K_p$ を用いるなどして、$\mathbf{0} \in C_k(\mathbb{P})$ に「標準近傍基 `[X-0007]` とは異なる」CP 開近傍基、あるいは $C_k(\mathbb{P})$ の $\sigma$-CP 開基を自己完結に構成できるか？
3. Mizokami (2004) の定理（$M_1$ 空間の各点または各閉集合が CP 外開基を持つこと）を、素朴切捨て `[X-0008]` を避けて自己完結に証明できるか？
4. $C_k(\mathbb{P})$ の閉部分空間 $F \subseteq C_k(\mathbb{P})$ や中間位相空間 $C_{\mathcal{K}}(\mathbb{P})$ において、層状性 `[L-0005]` を保ったまま CP 開近傍基や $\sigma$-CP 開基の障害が生じる具体例は存在するか？

## 参照ファイル
- 仕様・定義：`problem/SPEC.md`、`lean/Proj/Defs.lean`
- 台帳・証明：`ledger/ledger.jsonl`、`ledger/proofs/L-0002.md`、`L-0003.md`、`L-0005.md`、`L-0006.md`、`L-0007.md`、`L-0012.md`、`L-0013.md`、`L-0017.md`、`L-0018.md`、`L-0019.md`
- 行き止まり：`ledger/dead_ends.jsonl`（特に `X-0003`, `X-0004`, `X-0006`, `X-0007`, `X-0008`）
- 草稿：`rounds/R01/drafts/P4.md`（特に `D-L5`, `D-L6`）
- 文献調査（必読）：`literature/requests/Q-0004.md`、`literature/requests/Q-0005.md`
</ブリーフィング R02-P3>