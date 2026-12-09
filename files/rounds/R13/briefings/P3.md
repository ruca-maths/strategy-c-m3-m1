# ブリーフィング R13-P3

## 目標
否定命題 $\exists (X : \mathrm{Type}),\ \mathrm{Proj.IsM3}(X) \land \neg\,\mathrm{Proj.IsM1}(X)$ の構成に向け、`[X-0001]`〜`[X-0070]` で排除済みの領域を厳密に回避しつつ `[L-0157]`(2b) の制約を満たす未決着領域から具体反例を探索（または非存在を確定）すること。具体的には：
1. `[L-0141]`・`[L-0147]`・`[L-0148]`・`[L-0149]` を組み合わせ、$\mathbb{Q}$（または $Q_0, Q_1$）が `[L-0141]`(c) の組合せ被覆条件 $(*)$ を満たすか否かを ZFC で決着し、成立するなら $C_k(\mathbb{Q}, \{0, 1\})$ が $\neg\,\mathrm{Proj.IsM1}$ を満たすか判定する（`[X-0065]` の $\Phi_{\mathrm{min}}$ と `[X-0066]` の $\Phi_{\mathrm{short}}$ は再試行禁止）。
2. `[L-0108]`・`[L-0109]`・`[L-0126]`・`[L-0155]`・`[L-0161]`(4)・`[L-0164]`・`[L-0165]` を組み合わせ、非第一可算・非 $k_\omega$ な $M_1$ 空間（例：$C_{\mathcal{I}_{\mathrm{ctbl}}}(\mathbb{P}, \{0, 1\}) \times B$ 等）の非コンパクト境界閉商、`[L-0108]` 型疎閉部分空間、または $E_{\neg\mathrm{CP}}$ が稠密蓄積する構成において $\mathrm{Proj.IsM3} \land \neg\,\mathrm{Proj.IsM1}$ 空間を構成する。

## 使える結果（状態つき）
**形式検証済み（非形式検証済み／形式検証済み：計 24 件）**
- 基礎・構造：`[L-0002]`（$M_3 \Rightarrow T_3$）、`[L-0003]`、`[L-0004]`（部分空間閉包公式）、`[L-0005]`（$M_3$ の任意部分空間遺伝）、`[L-0006]`（$M_1 \Rightarrow M_3$）、`[L-0007]`（閉層化写像 $G$）、`[L-0013]`（$M_3 \Rightarrow$ 単調・完全正規）、`[L-0020]`、`[L-0021]`（可算 $M_3 \Rightarrow M_0 \Rightarrow M_1$）、`[L-0023]`、`[L-0029]`（$\sigma$-クッション対開基 $\Leftrightarrow M_3$）、`[L-0034]`、`[L-0035]`（$\sigma$-離散閉ネットワーク）、`[L-0037]`、`[L-0053]`（$\sigma$-CP 外開基）、`[L-0054]`（第一可算 $\Rightarrow$ 全点 CP 開近傍基）、`[L-0061]`（$M_0$ の任意部分空間遺伝）、`[L-0105]`（$1$-CP 閉近傍基と推移的割当）、`[L-0107]`（$M_2$ 基礎）、`[L-0127]`（$M_2 \Leftrightarrow M_3$ 等）。
- 関数空間基礎：`[L-0039]`（$\mathbb{P} = \mathbb{N}^{\mathbb{N}}$ 基礎）、`[L-0042]`（$\mathcal{I}_{\mathrm{ctbl}}(\mathbb{P})$）、`[L-0084]`・`[L-0086]`（$C_{\mathcal{K}}(X, \mathbb{R})$ 位相基礎）。

**非形式検証済み（形式状態：未着手等；主要関連項目）**
- 課題 (1) 関連：`[L-0141]`（非空 $0$ 次元可分距離空間 $X$ 上で $\mathrm{Proj.IsM3}(C_k(X, \mathbb{R})) \Leftrightarrow \mathrm{Proj.IsM3}(C_k(X, \{0, 1\})) \Leftrightarrow (*)$）、`[L-0147]`（$\mathbb{Q}, Q_0, Q_1$ の無孤立可算 $0$ 次元距離性・clopen 分離・コンパクト疎性）、`[L-0148]`（$C_k(X, \{0, 1\})$ の $T_3$・$2^{\mathbb{N}}$ 閉埋込・$\mathbf{0}$ 非第一可算・cosmic 性）、`[L-0149]`（Polish 散在的 $X_0$ での単一層 $(*)$ 成立と $Q_0, Q_1$ の部分境界）、`[L-0095]`〜`[L-0098]`（$\mathcal{I}_{\mathrm{ctbl}}(\mathbb{P})$ の単一層 $(*)$ 成立と $C_{\mathcal{I}_{\mathrm{ctbl}}}(\mathbb{P}, \{0, 1\})$ の $M_0$ 性）。
- 課題 (2) 関連：`[L-0157]`(2b)（反例制約：非コンパクト・非可算・非第一可算・$E_{\neg\mathrm{CP}} \neq \emptyset$・任意 $\sigma$-離散閉網の疎閉境界に $\sigma$-CP 開外開基を欠く元が存在・`[L-0108]` 疎閉埋込で `[L-0126]` 等が破綻）、`[L-0108]`（$M_2$ の孤立点補空間 $M_1$ への疎閉埋込）、`[L-0109]`（$M_2 = M_1 \Leftrightarrow M_1$ 閉遺伝 $\Leftrightarrow$ 孤立点補空間疎閉遺伝）、`[L-0126]`（孤立点補空間 $M_2$ での閉部分空間 $M_1$ 性と境界保存 $\sigma$-CP 開基の同値）、`[L-0143]`・`[L-0146]`（$M_3 = M_2$、全点 CP 開近傍基 $M_2 \Rightarrow M_1$）、`[L-0155]`（$\overline{E_{\neg\mathrm{CP}} \setminus M} \cap M = \emptyset$ の疎閉境界変換）、`[L-0161]`（境界コンパクト閉連続像の Vaĭnšteĭn 還元と (4) 障害；※(4) 末尾の Heath–Junnila 1981 `Thm 1` 引用は原文表記 [要確認] の前提つき合格）、`[L-0162]`（第一可算 $M_3$ 有限積と閉商 $Z_i / M$ の全閉部分空間 $M_1$ 性・境界コンパクト閉連続像保存）、`[L-0163]`（$(X \cup_f Y) \times [0, 1]$ の接着空間の $M_1 \land M_3$ 性）、`[L-0164]`（局所高々可算コンパクト許容型・疎境界密度許容型の境界変換）、`[L-0165]`（閉特異点集合の局所 $\sigma$-離散・$\sigma$-局所有限閉網・可算/局所有限分解条件）。

**使えない結果（草稿・不採択）**
- `R12-P1/D-L5`（$M_0 \times B$・$W_I \times B$ 閉商の除外案）および `R12-P1/D-L6`（非単元繊維閉包外の保存案；`E_{\neg\mathrm{CP}}(Y)` 非閉性への `[L-0151]`(3) 適用という重大な欠陥で不採択）は未採択の草稿であり、前提に使えない。

## 関係する行き止まり
- **関数空間・選択規則**：`[X-0009]`（$C_p(\mathbb{P})$ 非 $M_3$）、`[X-0018]`（$C_{\mathcal{K}^{(<n)}}$ 非 $M_3$）、`[X-0019]`–`[X-0023]`, `[X-0031]`–`[X-0042]`, `[X-0047]`–`[X-0049]`（$C_k(\mathbb{P}, \{0, 1\}), C_{\mathcal{I}_{\mathrm{ctbl}}}(\mathbb{P}, \{0, 1\}), C_{\mathcal{I}_{\mathrm{ctbl}}}(2^\omega, 2^\omega)$ は $M_0$ ゆえ $M_1$；$C_k(\mathbb{P}, \mathbb{R})$ の箱型・測度型近傍族候補は CP 性破綻）、`[X-0050]`–`[X-0054]`（$\Box S$・非可算 $\sigma$-積・$C_k(2^\omega, B)$・$C_p(X, \mathbb{R})$ 非 $M_3$；$\sigma_{\mathbb{N}}^{\mathrm{box}}(\mathbb{P}, 0^\omega)$ は $M_0$）、`[X-0058]`（空空間見落とし）、`[X-0065]`（$\Phi_{\mathrm{min}}$ は無限コンパクト集合で破綻）、`[X-0066]`（$Q_1$ 上の $\Phi_{\mathrm{short}}$ は $V_m = ([0^m 1 0] \cup [1^{m+1}]) \cap Q_1$ で $1^{m+1} 0^\omega \to 1^\omega \notin Q_1$ となり破綻）。
- **閉商・第一可算・$k_\omega$・距離接着**：`[X-0043]`–`[X-0046]`（孤立点補空間境界保存の回避不能、距離空間反復接着極限と $\mathrm{Fin}(X)$ は $M_1$、$\mathcal{K}(B)$ は非 $M_3$）、`[X-0056]`–`[X-0057]`（$B$ の部分空間・閉商、全点 CP 開近傍基 $M_2$、第一可算 $M_1$ 部分空間、コンパクト $M_3$ はすべて $M_1$）、`[X-0061]`（$B \times [0, 1], B \times B$ の一様半径 $r(W_0)$ 破綻）、`[X-0064]`（$X'$ 閉離散・全点非第一可算の非存在）、`[X-0067]`（$W_{\mathbb{N}} \times [0, 1]$ は $k_\omega$）、`[X-0068]`–`[X-0070]`（$(B \times [0, 1]) / M, (B \times B) / M, (X \cup_f Y) \times [0, 1], M_0 \times$ 第 $2$ 可算 $T_3$、局所コンパクト $M_3$ とその完全像、$k_\omega$ な $M_3$ とその閉連続全射像はすべて $M_1$）。

## これまでの試行（視点に沿って）
1. **`R11-P1` の $C_k(\mathbb{Q}, \{0, 1\})$ 撤退と失敗原因**：`R11-P1` は `[L-0147]`–`[L-0149]` を確定したものの、一般分割の条件 $(*)$ 決着に至らず「主張不一致」で終わった（文献上は `Q-0017.md` の Nyikos / Reznichenko (2008) により $C_k(\mathbb{Q}, \mathbb{R})$ が非 $M_3$ であり、`[L-0141]` から $(*)$ 不成立が見込まれる）。失敗原因は次の 3 点である：
   - **$\mathcal{I}_{\mathrm{ctbl}}(\mathbb{P})$ との分離障害**：`[L-0095]`–`[L-0098]` より $\mathbb{P}$ 上の可算コンパクト族では単一層 $(*)$ が実際に成り立つため、「無孤立・全コンパクト可算疎閉・非空 clopen 非コンパクト」だけでは $(*)$ を否定できず、$Q_1 \subseteq 2^\omega$ の非完備性（無限枝 $2^\omega \setminus Q_1$）または Christensen の非 $\omega^\omega$-支配性を直接使う段で止まった。
   - **$\varphi_n(K)$ の自由拡大と単一枝の罠**：固定 $K$ への収束点列の近傍列では $\Phi_n(V_m)$ が $\varphi_n(K)$ に吸収され、逆に単一の境界枝 $1^\omega$ 周辺の分割和へ制限すると `[L-0149]`(2c) の $\Phi_{\mathrm{split}}$ が成立してしまい、全 $\mathcal{O}^*(Q_1)$ にわたる多段分岐の強制に失敗した。
   - **既知技法の破綻**：$\prod U_k$ 上の Baire 範疇定理適用は散在的 $X_0$ 型（`[L-0149]`(1) で肯定）と分離できず、CB 階数上昇帰納法は全可算順序数 $< \omega_1$ と縮小極限の $2^\omega \setminus Q_1$ への流出により破綻し、直接非 $F_\sigma$ 化も `[L-0148]`(4) の可算閉網（全開集合 $F_\sigma$）に阻まれた。
2. **非第一可算・非 $k_\omega$ 閉商・閉連続像・`[L-0108]` 疎閉部分空間の失敗**：
   - $B \times [0, 1], B \times B$ の閉商や $(X \cup_f Y) \times [0, 1]$ 等は `[L-0162]`・`[L-0163]`・`[X-0068]`–`[X-0070]` によりすべて $M_1$ に落ちた（非 $k_\omega$ でも第一可算 $M_1$ 閉商は全閉部分空間 $M_1$ となり完全像も $M_1$）。
   - `R12-P1` は $M_0 \times B$ の閉商で当初第 $2$ 可算因子向けの有限ブール原子分解を $B$ の非可算 $\sigma$-CP 開基に適用しようとして破綻した。また非コンパクト繊維・非閉離散 $Y_{\ge 2}$ の閉連続像では、$M_0$ 空間の clopen CP 族の飽和核 $C^{\#} = Y \setminus f(Z \setminus C)$ を直接押し出す試みが「単一層被覆失敗」と「繊維の部分交差による CP 性破綻」で失敗し、`D-L6` も $E_{\neg\mathrm{CP}}(Y)$ が非閉になり得る点を見落として `[L-0151]`(3) を適用したため不採択となった。
   - `[L-0161]`(4) の通り、境界コンパクト閉連続像でも Vaĭnšteĭn 還元が切り出す閉集合 $F$ は一般に $M_3$ しか従わず、`[L-0108]` 疎閉部分空間による `[L-0126]` 境界保存の破壊と同値の困難に直面している。

## まだ答えの出ていない小さな問い
- $Q_1 \subseteq 2^\omega$（または $\mathbb{Q}$）上で、一般の可算分割 $\mathcal{K}^*(Q_1) = \bigcup_{n \in \mathbb{N}} \mathcal{K}_n$ と写像 $\varphi_n, \Phi_n$ に対し、$2^\omega \setminus Q_1$ の非完備性（複数分岐・Christensen 障害）を用いて `[L-0141]`(c) の条件 $(*)$ の否定を ZFC で直接証明できるか？
- $C_{\mathcal{I}_{\mathrm{ctbl}}}(\mathbb{P}, \{0, 1\}) \times B$ 等の $M_0 \times B$ 空間の非コンパクト境界閉商や閉部分空間において、反例は存在するか（`R12-P1/D-L5` は不採択のため未確定）。
- 非遺伝的 $M_1$（非 $M_0$・非 $\mu$）かつ非第一可算・非 $k_\omega$ な空間や `[L-0108]` 構成において、$E_{\neg\mathrm{CP}}$ が疎閉境界に稠密蓄積し `[L-0155]`・`[L-0164]`・`[L-0165]` の十分条件を外す $\mathrm{Proj.IsM3} \land \neg\,\mathrm{Proj.IsM1}$ 空間は存在するか？
- 非既約・非コンパクト繊維・非可算 $\overline{Y_{\ge 2}}$ を持つ $M_1$ 空間の閉連続全射像（$Y$ が非 $k$-空間）に非 $M_1$ 例はあるか？

## 参照ファイル
- `problem/PROBLEM.md`, `problem/SPEC.md`
- `record/scratch/ledger_view_R13.txt`, `ledger/proofs/L-0108.md`, `L-0109.md`, `L-0126.md`, `L-0141.md`, `L-0147.md`, `L-0148.md`, `L-0149.md`, `L-0155.md`, `L-0157.md`, `L-0161.md`, `L-0162.md`, `L-0163.md`, `L-0164.md`, `L-0165.md`
- `record/scratch/dead_ends_view_R13.txt`, `record/scratch/attempts_recent_R13.txt`
- `rounds/R11/drafts/P1.md`, `rounds/R11/verdicts/P1.json`
- `rounds/R12/drafts/P1.md`, `rounds/R12/verdicts/P1.json`
- `literature/SURVEY.md`, `literature/requests/Q-0017.md`, `literature/requests/Q-0018.md`
