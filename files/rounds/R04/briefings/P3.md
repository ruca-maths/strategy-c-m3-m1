<ブリーフィング R04-P3>
## 目標
Tamano (2022) 系の中間位相関数空間 $C_{\mathcal{I}_{\mathrm{ctbl}}}(2^\omega)$、$C_{\mathcal{I}_{\mathrm{ctbl}}}(\mathbb{P})$、$C_{\mathcal{K}_P}(\mathbb{P})$（$Q_0 := \{s^\frown 0^\omega : s \in \mathbb{N}^{<\mathbb{N}}\}$、$P \subseteq \mathbb{P} \setminus Q_0$ は非空完全コンパクト集合、$\mathcal{K}_P := \{K \in \mathcal{K}(\mathbb{P}) : K \cap P \text{ は高々可算}\}$）および $\{0, 1\}$ 値閉部分空間 $C_{\mathcal{I}_{\mathrm{ctbl}}}(\mathbb{P}, \{0, 1\})$、$C_{\mathcal{I}_{\mathrm{ctbl}}}(2^\omega, \{0, 1\})$ について、各空間が `Proj.IsM1` を満たすか否か（可能であれば $\mu$-空間か否かも）を判定・証明する。

**参照境界と厳禁事項**：前提参照は既に台帳登録済みの `[L-0001]`〜`[L-0045]` のみに限定する。上記空間の `Proj.IsM3` 性は R04-P1（未登録修復案件）と独立させるため、必要なら明示的な仮定として分離し、`Proj.IsM3` の再証明は行わない。また $Y = C_k(\mathbb{P}, \{0, 1\})$（`[L-0044]`）、$\mathcal{K}^{(<n)}$（`[L-0045]`）、$B, S_2, W_I, X_1$〜$X_4$ の再検証は**厳禁**とする。

## 使える結果（状態つき）
**形式検証済み**：
- `[L-0006]`：$M_1 \implies M_3$。

**非形式検証済み**：
- `[L-0005]`：$M_3$ 性の任意部分空間への遺伝性。
- `[L-0027]`：$M_1$ 空間の境界保存条件付き部分空間（特に開・稠密部分空間）への遺伝性。
- `[L-0030]`：$C_k(\mathbb{P}, \mathbb{R})$ の基本開近傍系・$T_3$ 性・可算閉ネットワーク・弧状連結性。
- `[L-0039]`：$\mathbb{P} = \mathbb{N}^{\mathbb{N}}$ の clopen 開基、clopen 分離、コンパクト性特徴付け（$K \subseteq K_b$）。
- `[L-0040]`：一般コンパクトイデアル空間 $C_{\mathcal{K}}(\mathbb{P}, \mathbb{R})$ の $T_3$・非可算・非 $\sigma$-離散・$\mathbf{0}$ 非第一可算性、および $(\varphi, \Phi) \implies M_3 \implies \sigma$-層化 $(\varphi_{n, m}, \Phi_{n, m})$。
- `[L-0042]`：$\mathcal{I}_{\mathrm{ctbl}}$ のイデアル性、$\tau_p \subsetneq \tau_{\mathcal{I}_{\mathrm{ctbl}}} \subsetneq \tau_k$、および累積最大値箱型写像 $\varphi$ の $\mathcal{I}_{\mathrm{ctbl}}$ 内非閉性。
- `[L-0043]`：(1) $C_k(\mathbb{P}, \mathbb{R})$ での連続レトラクション閉包条件：$f \in \overline{\bigcup_\alpha B(K_\alpha, \varepsilon_\alpha)} \iff \forall M \in \mathcal{K}^*(\mathbb{P}), \forall \delta > 0, \exists \alpha, \forall x \in M \cap K_\alpha, |f(x)| < \varepsilon_\alpha + \delta$；(2) $\varphi$-反復和族 $U(K_{b_m}, 1)$ の非閉包保存（非 CP）性；(3)(a) $2 \cdot \mathbf{1}_W$ による $\mathcal{U}_{\mathrm{box}}$ 反証の不可能性（固定点 $p_0$ 共有）；(3)(b) **逃避列条件**（共通半径 $\varepsilon_{\alpha_m} = \varepsilon^* > 0$、収束列 $e_m \in K_{\alpha_m},\ e_m \to z$、互いに素な clopen 列 $U_m \ni e_m$ で $U_m \cap K_{\alpha_k} = \emptyset$（$k \neq m$）かつ $z$ の各近傍に有限個を除き含まれるなら非 CP）。
- `[L-0044]`：$Y = C_k(\mathbb{P}, \{0, 1\}) \in M_0 \subseteq M_1$（かつ $M_3$）。
- `[L-0045]`：有限 CB 階数イデアル $\mathcal{K}^{(<n)}$（$n \ge 1$）および局所 $C_p$ 型イデアルに対する非 $M_3$ 性。

※ **使用不可（台帳未登録・草稿）**：R03 不採択の `C-R03-16`・`C-R03-18`（$C_{\mathcal{I}_{\mathrm{ctbl}}}, C_{\mathcal{K}_P}$ の `IsM3` 証明）および `R03-P4/D-L4(1)`（非 $F_\sigma$-距離化可能性）は台帳未登録のため前提にできない。

## 関係する行き止まり
- `[X-0009]`：$C_p(\mathbb{P}) \notin M_3$（単元集合族への $\Delta$-システム補題で矛盾）。
- `[X-0012]`：累積最大値写像 $\varphi$ は $\mathcal{I}_{\mathrm{ctbl}}$ 内に閉じない（$\varphi(\{\mathbf{1}\}) = \{0, 1\}^{\mathbb{N}} \notin \mathcal{I}_{\mathrm{ctbl}}$）。
- `[X-0013]`：$Y = C_k(\mathbb{P}, \{0, 1\})$ の標準近傍族 $\{N(\emptyset; \{x\})\}$・$\{N(\emptyset; K)\}$ 自体は非 CP（$\mathbb{P} = \mathbf{1}_{\mathbb{P}}$ が閉包に入り各閉元に属さない。$M_0$ 性は `[L-0044]` の別開基による）。
- `[X-0018]`：$\mathcal{K}^{(<n)}$（$n \ge 1$）および局所 $C_p$ 型空間は非 $M_3$（対角線木構成による CB 階数上昇矛盾）。
- `[X-0019]`：$F_S = C_k(\mathbb{P}, S)$ で標準近傍 $B(\mathbf{0}; K, 1/m)$ は全半径で `[L-0027]` 境界保存を破る（$g_0 = \mathbf{1/m}$ で破綻）。
- `[X-0020]`：蝶ネクタイ空間 $(B, \tau_B)$（`[L-0015]`）の任意部分集合が $\sigma$-離散という誤認（$\mathbb{R} \times \{0\} \cong \mathbb{R}$）。

## これまでの試行（視点に沿って）
1. **Tamano (2022) の中間位相空間と $M_1$・$\mu$-空間性の未解決性（`Q-0009`, `Q-0011`, `Q-0012`）**：
   - Itō–Tamano (1983)・Tamano (1989) による既知連鎖は「$\text{層状 }\mu\text{-空間} \implies \text{正則層状} \implies \sigma\text{-ALF 基} \implies \text{遺伝的 }M_1$」であり、$\dim = 0$ では層状 $\mu$-空間と $M_0$ 空間が一致する（Tamano 2001）。
   - Tamano (2022) は、$\mathbb{P}$ 上の厳密中間位相 $C_{\mathcal{K}}(\mathbb{P})$ で $M_1$（かつ引用断片では $C_{\mathcal{K}}(\mathbb{P}, 2)$ が $\mu$-空間）となる肯定的例を構成し、拡大作用素 $\Gamma(K) = K \cup \{x(B) : B \in \mathcal{B},\ B \cap K \neq \emptyset\}$ を用いていることが確認された。一方、有限 CB 階数 $< n$ では層状性も $\mu$-空間性も同時に破れる。
   - **未確認・援用禁止**：肯定的例の具体的 $\mathcal{K}$ 定義式、Theorem 2.3 の $E(K), k(U)$ の厳密定義・量化子配置、および Theorem 3.3/3.4 の正確な主張（`M`-space 文字化け・仮定不整合あり）は原論文未取得のため**未確認**であり、**ブラックボックス援用を厳禁**とする。また $C_{\mathcal{I}_{\mathrm{ctbl}}}(2^\omega)$, $C_{\mathcal{I}_{\mathrm{ctbl}}}(\mathbb{P})$, $C_{\mathcal{K}_P}(\mathbb{P})$ の $M_1$ 性・$\mu$-空間性への直接言及も文献上見つかっていない（Nyikos や Tsaban–Zdomskyy の非層状性定理は全コンパクトが可算な定義域 $X$ 上の $C_k(X)$ に関する結果であり設定が異なる）。
2. **`{0, 1}` 値空間での `M_0` 技法 vs 非 $M_1$ 障害（`Q-0007`, `Q-0011`, `Q-0012`, `[L-0044]`）**：
   - Tamano (2001, RIMS 1188 Thm 11(a)) の $C_k(\mathbb{P}, 2) \in M_0$ 構想は、`[L-0044]` で支配箱型コンパクト族 $\mathcal{K}_{\mathrm{box}} = \{T_b\}$、有限選択写像 $m : \mathcal{O}^*(\mathbb{P}) \to [\mathbb{P}]^{<\omega}$、対合同相写像 $T_{A_n}(W) = W \triangle A_n$ により ZFC 内で完全証明された（Gartside–Reznichenko 2000 出版版に該当記載がなく、Tamano 2008 の $C_k(\mathbb{P}) \in M_1$ 構成細部および一般 $M_0$ 空間の閉部分空間問題も原典未確認）。
   - しかし $C_{\mathcal{I}_{\mathrm{ctbl}}}(\mathbb{P}, \{0, 1\})$・$C_{\mathcal{I}_{\mathrm{ctbl}}}(2^\omega, \{0, 1\})$ では非可算な $T_b$ が $\mathcal{I}_{\mathrm{ctbl}}$ に属さないため、`[L-0044]` の支配族をそのまま流用できない。$\mathcal{I}_{\mathrm{ctbl}}$ 内に代替の $(m, \mathcal{K})$ 型機構または Theorem 2.3 型の $C_{\mathcal{K}}(X, \mathbb{R}) \leftrightarrow C_{\mathcal{K}}(X, 2)$ 構造が存在するか、逆に可算制限が非 $M_1$ 障害を生むかが焦点となる。
3. **$\mathbf{0}$ における $\sigma$-CP 近傍基テストと残余ギャップ（`[L-0043]`, `R03-P4`）**：
   - `[L-0043]`(1)(3)(b) の連続レトラクション閉包条件と逃避列条件は、単一球族 $\{B(K_\alpha, \varepsilon_\alpha)\}$ の非 CP 性を与える。しかし R03-P4 では、$2^\omega$ の非可算性を背景に単一空間としての非 $F_\sigma$-距離化可能性を調べたものの、任意開近傍基 $\bigcup_n \mathcal{U}_n$（一般開集合族）から一様に CP 性を破る単一関数 $f$ を組む手法、および可算積 $\prod_n Z_n$ への埋め込み可否（$\mu$-空間性）の判定は未達成である。

## まだ答えの出ていない小さな問い
1. $C_{\mathcal{I}_{\mathrm{ctbl}}}(2^\omega)$・$C_{\mathcal{I}_{\mathrm{ctbl}}}(\mathbb{P})$・$C_{\mathcal{K}_P}(\mathbb{P})$ において、$\mathbf{0}$ に一般の開集合からなる $\sigma$-CP 開近傍基が存在するか？（`[L-0043]` の閉包条件・逃避列条件を任意開集合族へ拡張し単一関数 $f$ で破れるか、逆に $\Gamma$ 型の閉包保存開近傍基が組めるか）
2. $\{0, 1\}$ 値空間 $C_{\mathcal{I}_{\mathrm{ctbl}}}(2^\omega, \{0, 1\})$・$C_{\mathcal{I}_{\mathrm{ctbl}}}(\mathbb{P}, \{0, 1\})$ で、`[L-0044]` の `M_0` 技法（有限選択写像＋可算生成対称差）に代わる閉包保存 clopen 近傍基構成が可能か、あるいは非 CP 性が生じるか？
3. これらの中間位相空間は可算個のパラコンパクト $F_\sigma$-距離化可能空間の積に位相的に埋め込み可能（$\mu$-空間）か？

## 参照ファイル
- `problem/SPEC.md`
- `rounds/R04/plan.json`、`rounds/R03/drafts/P4.md`
- `ledger/ledger.jsonl`、`ledger/dead_ends.jsonl`
- `ledger/proofs/L-0005.md`, `L-0006.md`, `L-0027.md`, `L-0030.md`, `L-0039.md`, `L-0040.md`, `L-0042.md`, `L-0043.md`, `L-0044.md`, `L-0045.md`
- `literature/requests/Q-0007.md`, `Q-0009.md`, `Q-0011.md`, `Q-0012.md`

## 証明者自己点検チェックリスト
1. **定義式の照合**：既知空間へ部分空間・離散性補題を適用する際は、必ず `ledger/ledger.jsonl` の `statement` にある近傍定義式を 1 行書き下して相対位相を確認したか。
2. **添字・分岐検算**：有限接頭辞 $x|_m$ や距離 $2^{-k}$ を用いる箇所を最小具体例（$m = 0, 1$ 等）でオフバイワン検算し、分岐条件と条件付き選択の順序が逆転していないか。
3. **境界遵守と推敲メモ削除**：`L-0001`〜`L-0045` 外の未登録補題や Tamano (2022) 第 3 節等の未確認外部定理を援用していないか（`IsM3` 性は仮定分離したか）、また「?」「注意：」「正確には…」等の推敲メモを削除したか。
4. **未検証前提の計上**：引用した台帳補題の `unverified_premises` と使用した古典定理（Baire 範疇定理・Tychonoff 等）を `unverified_premises` 欄へ漏れなく記載したか。
</ブリーフィング R04-P3>