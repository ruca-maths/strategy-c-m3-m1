# ブリーフィング R13-P1

## 目標
主問題（すべての $M_3$ 空間は $M_1$ 空間か：`problem/PROBLEM.md`）の核心等価還元である、`[L-0109]`(iii)・`[L-0126]`・`[L-0027]`（および `[L-0146]`）の次の命題を ZFC で決着せよ：

> すべての $M_1$ 空間 $(Z, \tau_Z)$ と、補空間 $Z \setminus F$ のすべての点が $Z$ の孤立点となる任意の疎閉部分集合 $F \subseteq Z$ に対し、$(Z, \tau_Z)$ は境界保存条件 $\overline{B}^Z \cap F \subseteq \overline{B \cap F}^F$ を満たす $\sigma$-CP 開基 $\mathcal{B}$ を持つか（同値に $(F, \tau_F)$ は $M_1$ 空間か）。

`[L-0127]`, `[L-0146]`, `[L-0151]`, `[L-0155]`, `[L-0164]`–`[L-0167]` を組み合わせて、肯定的証明（境界保存 $\sigma$-CP 開基、または $F$ 上の $\sigma$-離散閉ネットワーク外開基の構成）か、不成立時に生じる最小障害の構造特徴付けを ZFC で確立すること（問題や仮定の勝手な変更は不可）。

## 使える結果（状態つき）

### 形式検証済み（非形式検証済み・形式検証済み）
- **`[L-0035]`**: 任意の $M_3$ 空間は $\sigma$-離散な閉ネットワーク $\mathcal{N} = \bigcup_{r \in \mathbb{N}} \mathcal{N}_r$ を持つ。
- **`[L-0037]`**: $M_3$ 空間 $(X, \tau)$ の任意の閉部分集合 $F$ に対し、開拡大写像 $\kappa : \tau_F \to \tau$ で $\kappa(V) \cap F = V$、互いに素性保存（$V_1 \cap V_2 = \emptyset \implies \kappa(V_1) \cap \kappa(V_2) = \emptyset$）、単調性を持つものが存在する。
- **`[L-0053]`**: 位相空間 $(X, \tau)$ において、(a) 正則閉集合（$\overline{\operatorname{int}(W)} = W$）からなる CP 族 $\mathcal{W}$ に対し $\{\operatorname{int}(W) : W \in \mathcal{W}\}$ は CP 開族；(b) 閉集合 $H$ の境界 $M := H \setminus \operatorname{int}(H)$ は疎閉であり、$M$ が CP（resp. $\sigma$-CP）外開基を持てば $H$ も持つ。
- **`[L-0107]`**: $M_2$ 空間 $(Z, \tau_Z)$ は (1) 閉集合からなる $\sigma$-CP 準基 $\mathcal{Q} = \bigcup_{n \in \mathbb{N}} \mathcal{Q}_n$ を持ち、(2) 任意の部分空間 $(Y, \tau_Y)$ も $M_2$ 空間である。
- **`[L-0127]`**: (1) 任意の $M_2$ 空間は $M_3$ 空間である。(2) $T_3$ 空間が $M_1$ であることと、正則閉集合（$W = \overline{\operatorname{int}(W)}$）からなる $\sigma$-CP 準基を持つことは同値。

（全 24 件の形式検証済み補題の一覧は `record/scratch/ledger_view_R13.txt` を参照。）

### 非形式検証済み（形式状態: 未着手）
- **`[L-0027]`**: $M_1$ 空間 $(X, \tau)$ の $\sigma$-CP 開基 $\mathcal{B}$ と部分集合 $F \subseteq X$ について、全 $B \in \mathcal{B}$ が $\overline{B}^X \cap F \subseteq \overline{B \cap F}^F$ を満たせば $(F, \tau_F)$ は $M_1$（特に開部分空間・稠密部分空間は $M_1$）。
- **`[L-0108]`**: 任意の $M_2$ 空間 $(X, \tau)$ に対し、$Z := (X \times \{\infty\}) \cup (X \times \mathbb{N})$ 上に基本近傍 $W(U, m)$ と孤立点 $\{(y, k)\}$ で定めた空間 $(Z, \tau_Z)$ は $M_1$ であり、$F := X \times \{\infty\}$ は $X$ と同相な疎閉集合で $Z \setminus F$ の全点が孤立点となる。
- **`[L-0109]`**: ZFC において、(i) 全 $M_2$ 空間が $M_1$ $\iff$ (ii) 全 $M_1$ 空間の全閉部分空間が $M_1$ $\iff$ (iii) 全 $M_1$ 空間 $(Z, \tau_Z)$ と $Z \setminus F$ の全点が孤立点となる全疎閉部分空間 $F \subseteq Z$ に対し $(F, \tau_F)$ が $M_1$。
- **`[L-0126]`**: $M_2$ 空間 $(Z, \tau_Z)$（特に $M_1$ 空間）と $Z \setminus F$ の全点が孤立点となる閉集合 $F \subseteq Z$ に対し、ZFC で「$(F, \tau_F)$ が $M_1$ $\iff$ $(Z, \tau_Z)$ は $M_1$ かつ全 $C \in \mathcal{C}$ が $\overline{C}^Z \cap F \subseteq \overline{C \cap F}^F$ を満たす $\sigma$-CP 開基 $\mathcal{C}$ を持つ」。
- **`[L-0139]`(2)**: `[L-0126]` の同値条件に「$(F, \tau_F)$ が正則閉 $\sigma$-CP 準基を持つ」「$Z$ において各 $\mathcal{O}_n$ が CP かつ境界保存条件を満たし、$F$ の全点に $Z$ の開近傍基を与える開族列 $\{\mathcal{O}_n\}$ が存在する」を加えた 4 条件同値。
- **`[L-0146]`**: 任意の $M_3$ 空間は $M_2$ 空間である（`[L-0109]` と合わせ主定理は孤立点補空間問題と同値）。
- **`[L-0151]`**: (1) 全点が CP 開近傍基を持つ $M_3$ 空間は $M_1$（対偶：非 $M_1$ な $M_3$ 空間は $M_2$ かつ CP 開近傍基を持たない点 $p$ を少なくとも 1 つ含む）。(2) 第一可算 $M_3$ 空間は遺伝的 $M_1$。(3) 高々可算閉集合 $E$ の外で全点が CP 開近傍基、$E$ の各点が $\sigma$-CP 開近傍基を持つ $M_3$ 空間は $M_1$。
- **`[L-0155]`**: $M_3$ 空間 $X$、$E_{\neg\mathrm{CP}} := \{p \in X : p \text{ は } X \text{ で CP 開近傍基を持たない}\}$ に対し、(1) 疎閉集合 $M$ が $\operatorname{cl}_X(E_{\neg\mathrm{CP}} \setminus M) \cap M = \emptyset$ かつ $\sigma$-CP（resp. $1$-CP）閉近傍基を持てば $\sigma$-CP（resp. $1$-CP）開外開基を持つ；(2) 正規 $T_1$ で $\operatorname{cl}_X(X' \setminus M) \cap M = \emptyset$ なら clopen $1$-CP 開外開基を持つ；(3) `[L-0035]` のある $\mathcal{N}$ の全境界 $M = \operatorname{Bd}(N)$ が (1) の分離条件とコンパクト性または `[L-0139]`(1)(a) を満たせば $M_1$。
- **`[L-0164]`**: $\operatorname{cl}_X(E_{\neg\mathrm{CP}} \setminus M) \cap M = \emptyset$ なしの境界変換：(1) 疎閉集合 $M$ が $\sigma$-CP 閉近傍基を持ち、ある開集合 $U_0 \supseteq M$ で $K := \operatorname{cl}_X((E_{\neg\mathrm{CP}} \setminus M) \cap U_0)$ が高々可算コンパクトかつ全 $p \in K$ が $\sigma$-CP 開近傍基を持つとき、または (2) $F_{\mathrm{bad}} := \operatorname{cl}_X(E_{\neg\mathrm{CP}} \setminus M)$ が疎閉で $M$ の閉近傍基 $\mathcal{B}$ が $\forall B \in \mathcal{B},\ B \cap (F_{\mathrm{bad}} \setminus M) \subseteq \operatorname{cl}_X(B \setminus (M \cup F_{\mathrm{bad}}))$ を満たすとき、$M$ は $\sigma$-CP 開外開基を持つ。(3b) $\mathcal{N}$ の全境界が `[L-0155]` または (1),(2) を満たせば $M_1$。
- **`[L-0165]`**: $M_3$ 空間 $X$ の閉集合 $E$ に対し $X \setminus E$ が $M_1$ のとき、(1) $E$ が局所 $\sigma$-離散かつ全点 $\sigma$-CP 開近傍基を持つ、(2) $(E, \tau_E)$ が全元 $X$ で $\sigma$-CP 開外開基を持つ $\sigma$-局所有限閉ネットワークを持つ、(3) $E$ がこれらの可算和または局所有限閉和である、のいずれかなら $X$ は $M_1$。
- **`[L-0166]`**: $M_3$ 空間 $X$ と閉集合 $E$ で $X \setminus E$ の全点が $X$ で CP 開近傍基を持つとき、(1) $X$ の閉 CP 族 $\mathcal{B}$ の $E$ 外部分族 $\mathcal{B}_{\mathrm{disj}}$ に対し $\forall B \in \mathcal{B}_{\mathrm{disj}}, \forall O \in \tau\ (B \subseteq O \implies \exists U \in \mathcal{O},\ \operatorname{int}_X(B) \subseteq U \subseteq O)$ なる CP 開族 $\mathcal{O}$ が存在し、(2) $M \subseteq X \setminus E$ の閉集合の CP／$\sigma$-CP 閉近傍基は CP／$\sigma$-CP 開外開基へ変換できる。
- **`[L-0167]`**: (1)(a) 可算外開近傍基または可算閉近傍基を持つ部分集合は $1$-CP 開外開基を持つ；(b) $\sigma$-CP 開外開基は有限和で閉じる。(2) $M_3$ 空間の $\sigma$-局所有限閉ネットワーク $\mathcal{N}$ の全非空元が可算外／閉近傍基または $\sigma$-CP 開外開基を持てば $M_1$。

（補足：`L-0001`〜`L-0167` に草稿・反証済み・失効の補題はない；`L-0010`, `L-0031` は形式化保留。）

## 関係する行き止まり
- **`[X-0003]`**: 閉包保存な閉集合族 $\mathcal{F}$ に対し $\{\operatorname{int}(F) : F \in \mathcal{F}\}$ や $\{\overline{\operatorname{int}(F)} : F \in \mathcal{F}\}$ は一般に CP でない（$\mathbb{R}$ 上 $\{\{0\} \cup [1/k, 1] : k \ge 1\}$ で $0$ が破綻；正則閉性が必要）。
- **`[X-0008]`**: CP 開族と開集合（または閉部分空間）の単純な交差は一般に CP 性を保たない（境界保存条件なしでは制限できない）。
- **`[X-0024]`**: $M_3$ 空間の閉集合 $F$ の補空間に単一の局所有限開被覆 $\mathcal{E}$ を固定し、$X \setminus O$ と交わる元を除くだけでは $\overline{\bigcup \{E \in \mathcal{E} : E \cap (X \setminus O) \neq \emptyset\}} \cap F = \emptyset$ を保てない（$\mathbb{R}, \mathbb{Z}$ や $\mathbb{R}^2, \mathbb{R} \times \{0\}$ で破綻）。
- **`[X-0026]`**: 第一可算 $M_3$ 空間（$\mathbb{R}^2$ でも）において、点 $p$ の CP 開近傍基 $\mathcal{U}(p)$ を開近傍 $G$ に単純制限した族 $\mathcal{U}(p)|G$ は一般に CP でない。
- **`[X-0043]`**: 孤立点補空間 $M_2$ 空間 $Z$ の閉部分空間 $F$ が $M_1$ なのに $Z$ に境界保存 $\sigma$-CP 開基が存在しない例は構成できない（`[L-0126]` により同値）。
- **`[X-0057]`**: 全点 CP 開近傍基を持つ $M_2$ 空間、第一可算 $M_2$ 空間、第一可算 $M_1$ 空間の任意部分空間、およびコンパクト $M_2$ 空間の中に $M_3 \land \neg M_1$ 反例は存在しない（反例は非コンパクトかつ非第一可算でなければならない）。
- **`[X-0064]`**: 非孤立点集合 $X'$ が閉離散である非空 $M_3$ 空間が全点非第一可算になることはない（$X \setminus X' \neq \emptyset$ で孤立点が存在する）。
- **`[X-0070]`**: 局所コンパクト $M_3$ 空間（およびその完全像）や $k_\omega$ な $M_3$ 空間（およびその閉連続全射像）の中に $M_3 \land \neg M_1$ 反例は存在しない。

## これまでの試行（視点に沿って）
最小限視点のため過去の個別試行の経緯は記さない。主定理は `[L-0146]`・`[L-0109]`(iii)・`[L-0126]` により孤立点補空間 $M_1$ 空間 $(Z, \tau_Z)$ と疎閉部分空間 $F \subseteq Z$ の組に関する上記目標命題へ同値還元されており、`[X-0001]`〜`[X-0070]` により第一可算・局所コンパクト・$k_\omega$・可算・具体的関数空間や閉接着空間等の多数クラスは肯定的または非 $M_3$ として除外済みである。

## まだ答えの出ていない小さな問い
1. $M_1$ 空間 $(Z, \tau_Z)$ の $\sigma$-CP 開基 $\mathcal{B}$ と孤立点補空間を持つ疎閉集合 $F \subseteq Z$ に対し、$(Z, \tau_Z)$ 側の情報（孤立点 $Z \setminus F$ への $\mathcal{B}$ の広がり方）を用いて $\overline{B}^Z \cap F \subseteq \overline{B \cap F}^F$ を満たす開基または `[L-0139]`(2)(iv) の族を構成できるか、あるいはどの点・境界で破綻するか。
2. $(F, \tau_F)$ に対して `[L-0155]`・`[L-0164]`・`[L-0165]`・`[L-0166]`・`[L-0167]` を適用しようとするとき、未処理のまま残る最小の非 CP 点構造（例えば $E_{\neg\mathrm{CP}}(F)$ が非可算・非 $\sigma$-離散かつ $F_{\mathrm{bad}}$ の閉包がネットワーク境界 $M$ と交わる場合）は $M_1$ 空間 $(Z, \tau_Z)$ の疎閉部分空間 $F$ 上で実現可能か。
3. もし命題が不成立ならば、`[L-0151]`(1) が保証する非 CP 点 $p \in F$ および `[L-0127]`(2) による正則閉 $\sigma$-CP 準基の不在は、$Z \setminus F$ の孤立点からの閉包滲出とどのような最小障害構造で結びつくか。

## 参照ファイル
- `problem/PROBLEM.md`
- `problem/SPEC.md`
- `record/scratch/ledger_view_R13.txt`
- `ledger/proofs/L-0027.md`, `L-0035.md`, `L-0037.md`, `L-0053.md`, `L-0107.md`, `L-0108.md`, `L-0109.md`, `L-0126.md`, `L-0127.md`, `L-0139.md`, `L-0146.md`, `L-0151.md`, `L-0155.md`, `L-0164.md`, `L-0165.md`, `L-0166.md`, `L-0167.md`
- `record/scratch/dead_ends_view_R13.txt`（詳細：`ledger/dead_ends.jsonl`）
- `record/scratch/attempts_recent_R13.txt`
