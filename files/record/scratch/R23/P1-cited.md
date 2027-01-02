## L-0021 [非形式検証済み/形式検証済み] 証明: ledger/proofs/L-0021.md
仮定: ['$(X, \\tau)$ は台集合 $X$ が可算（単射 $f : X \\to \\mathbb{N}$ が存在）な $M_3$ 空間（SPEC.md §2.6 / Proj.IsM3）である。']
台集合 $X$ が可算（有限または可算無限、すなわち単射 $f : X \to \mathbb{N}$ が存在）である任意の $M_3$ 空間 $(X, \tau)$ は、各元が clopen（開かつ閉）集合である $\sigma$-閉包保存開基 $\mathcal{B} = \bigcup_{n \in \mathbb{N}} \mathcal{B}_n$ を持ち、したがって $M_1$ 空間である。

## L-0127 [非形式検証済み/形式検証済み] 証明: ledger/proofs/L-0127.md
仮定: ['(1) では $(X, \\tau)$ は任意の $M_2$ 空間、(2) では任意の $T_3$ 空間である。']
(1) 任意の $M_2$ 空間 $(X, \tau)$（`SPEC.md` §2.5：$T_3$ 空間かつ $\sigma$-閉包保存準基を持つ位相空間）は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3(X)`）である。(2) 任意の $T_3$ 空間 $(X, \tau)$（`SPEC.md` §2.1：$T_1$ かつ正則）について、次の 2 条件は同値である：(a) $(X, \tau)$ は $M_1$ 空間（`SPEC.md` §2.4 / `Proj.IsM1(X)`）である；(b) $(X, \tau)$ は、すべての元 $W \in \mathcal{W}$ が正則閉集合（すなわち $W = \overline{\operatorname{int}(W)}$）であるような $\sigma$-閉包保存（$\sigma$-CP）準基 $\mathcal{W} = \bigcup_{n \in \mathbb{N}} \mathcal{W}_n$ を持つ。(3) したがって ZFC において、正則閉集合からなる $\sigma$-CP 準基を持たない $M_2$ 空間が存在することと、$\exists (X, \tau),\ \mathrm{Proj.IsM2}(X) \land \neg\,\mathrm{Proj.IsM1}(X)$ が成り立つことは同値であり（そのような空間は (1) より特に $\mathrm{Proj.IsM3}(X) \land \neg\,\mathrm{Proj.IsM1}(X)$ を満たす）。

## L-0146 [非形式検証済み/形式検証済み] 証明: ledger/proofs/L-0146.md
仮定: ['`(X, τ)` は任意の `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）である。']
任意の `M₃` 空間 `(X, τ)`（`SPEC.md` §2.6 / `Proj.IsM3`）は `M₂` 空間（`SPEC.md` §2.5：`T₃` 空間（`T₁` かつ正則）であり、`σ`-閉包保存（`σ`-CP）準基を持つ位相空間）である。したがって `(X, τ)` は、`[L-0129]`(1) の条件 (i)(ii) を満たす減少推移的開近傍割当列 `{V_n}_{n ∈ ℕ}`、および `[L-0107]`(1) による閉集合からなる `σ`-CP 準基 `𝒬 = ⋃_{n ∈ ℕ} 𝒬_n` を持つ。

## L-0160 [非形式検証済み/未着手] 証明: ledger/proofs/L-0160.md
仮定: ['`f : (Z, τ_Z) → (Y, τ_Y)` は閉連続全射かつ完全写像（(1) ではさらに `Proj.IsM1(Z)` かつ `f` が既約、(2) では `Z` の全閉部分空間が `M₁` 空間）。']
`f : (Z, τ_Z) → (Y, τ_Y)` を位相空間の間の閉連続全射とする（`Y_{≥ 2} := {y ∈ Y : |f^{-1}({y})| ≥ 2}` は非離散・非閉離散・非可算を許す）。
1. （`M₁` 空間の既約完全像は `M₁` 空間）：`(Z, τ_Z)` が `M₁` 空間（`Proj.IsM1(Z)`）であり、`f` が既約（任意の真閉集合 `F ⊊ Z` に対し `f(F) ⊊ Y`）かつ完全写像（すべての `y ∈ Y` に対し繊維 `f^{-1}({y})` がコンパクト集合；とくに任意の既約な有限対一閉連続全射を含む）であるならば、`(Y, τ_Y)` は `M₁` 空間（`Proj.IsM1(Y)`）かつ `M₃` 空間（`Proj.IsM3(Y)`）である。
2. （全閉部分空間が `M₁` な空間の任意完全像は `M₁` 空間）：`(Z, τ_Z)` のすべての閉部分空間 `(F, τ_F)` が `M₁` 空間であり（とくに `[L-0143]`(2) より任意の第一可算 `M₁`／`M₂` 空間、`[L-0061]` より任意の `M₀` 空間、`[L-0159]`(1)(2) より任意の局所コンパクト `M₃` 空間および `k_ω` な `M₃` 空間を含む）、`f` が完全写像（とくに任意の有限対一閉連続全射）であるならば、`(Y, τ_Y)` は常に `Proj.IsM1(Y)` かつ `Proj.IsM3(Y)` である。

## L-0216 [非形式検証済み/形式検証済み] 証明: ledger/proofs/L-0216.md
仮定: ['$(X, \\tau)$ は $M_1$ 空間（`SPEC.md` §2.4 / `Proj.IsM1`、$X = \\emptyset$ を許す）である。']
$(X, \tau)$ を $M_1$ 空間（`SPEC.md` §2.4 / `Proj.IsM1`、$X = \emptyset$ を許す、$\mathbb{N} := \{0, 1, 2, \dots\}$）とし、$$Z_0(X) := \{x \in X : \forall O \in \tau,\ (x \in O \implies \exists H \subseteq X,\ H \in \tau \land (X \setminus H) \in \tau \land x \in H \subseteq O)\},$$ $$C_{\mathrm{CP}}(X) := \{a \in X : \exists\,\text{単一 CP 開族 } \mathcal{U} \subseteq \tau,\ (\forall U \in \mathcal{U},\ a \in U) \land (\forall O \in \tau,\ (a \in O \implies \exists U \in \mathcal{U},\ U \subseteq O))\},$$ $$A_H(X) := \{a \in X : \exists\,\text{単一 CP 開族 } \mathcal{W} \subseteq \tau,\ (\forall W \in \mathcal{W},\ a \in \operatorname{cl}_X(W)) \land (\forall O \in \tau,\ (a \in O \implies \exists W \in \mathcal{W},\ W \subseteq O))\},$$ $E_{\neg\mathrm{CP}}(X) := X \setminus C_{\mathrm{CP}}(X)$、$K_H(X) := X \setminus A_H(X)$ と定める（単一 CP 族とは任意の部分族 $\mathcal{S}$ で $\operatorname{cl}_X(\bigcup \mathcal{S}) = \bigcup_{A \in \mathcal{S}} \operatorname{cl}_X(A)$ を満たす族であり、$\sigma$-CP 族とは単一 CP 族の $\mathbb{N}$-添字列の和である）。このとき $Z_0(X) \subseteq C_{\mathrm{CP}}(X) \subseteq A_H(X)$ が成り立つ（したがって $Z_0(X) \cap E_{\neg\mathrm{CP}}(X) = Z_0(X) \cap K_H(X) = \emptyset$）。とくに、任意の $0$ 次元 $M_1$ 空間（$Z_0(X) = X$）および（`[L-0021]` により）任意の可算 $M_3$ 空間は $C_{\mathrm{CP}}(X) = A_H(X) = X$ を満たす（なお前半 $Z_0(X) \subseteq C_{\mathrm{CP}}(X)$ は形式検証済み補題 `[L-0002]`, `[L-0006]`, `[L-0007]` のみから `[L-0146]`・`[L-0203]` を経由せず直接証明される）。

## L-0279 [非形式検証済み/未着手] 証明: ledger/proofs/L-0279.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）である。', '$\\mathcal C$ は開集合からなる単一の CP 族である（元が開であることを証明で本質的に使う）。', '$p\\in G\\in\\tau$ である。']
部分集合族が CP とは、任意の部分族 $\mathcal S$ で $\operatorname{cl}\bigcup\mathcal S=\bigcup_{S\in\mathcal S}\operatorname{cl}S$ となることをいう。$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）、$\mathcal C\subseteq\tau$ を開集合からなる単一の CP 族（$\mathcal C=\emptyset$ と $\emptyset\in\mathcal C$ を許す）、$p\in G\in\tau$ とする。このとき開集合 $E\in\tau$ が存在して、$p\in E\subseteq G$ であり、全ての $C\in\mathcal C$ で $$\operatorname{cl}C\cap\operatorname{cl}E=\operatorname{cl}(C\cap E)$$ が成り立つ。さらに、この $E$ について $\{C\cap E:C\in\mathcal C\}$ は開集合からなる単一の CP 族である。
（$p\in C$ は仮定しない。与えられた $G$ そのものを $E$ にとれるとは主張しない。）

## L-0281 [非形式検証済み/未着手] 証明: ledger/proofs/L-0281.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\\emptyset$ を許す）である。']
$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とし、$A_H(X)$、$K_H(X)=X\setminus A_H(X)$、$C_{\mathrm{CP}}(X)$ は `[L-0188]`、述語 $I_X(\cdot)$ は `[L-0178]`、残余核 $R_X(X)=X\setminus\bigcup\{W\in\tau:I_X(W)\}$ は `[L-0179]` の定義による。このとき次が成り立つ。
(1) この $X$ について、次の 3 条件は互いに同値である：`Proj.IsM1(X)`（`SPEC.md` §2.4）；$C_{\mathrm{CP}}(X)=X$；$K_H(X)=\emptyset$。
(2) $R_X(X)=\operatorname{cl}_X(K_H(X))$。
（(1) は、与えられた $M_3$ 空間について 3 条件の真偽が一致することを述べるだけで、全ての $M_3$ 空間でこれらが成り立つかどうかは主張しない。$M_1$ 空間は `[L-0006]` より $M_3$ 空間なので、(1) から、$M_1$ 空間の全ての点は単一 CP 開近傍基を持つ。）

## L-0285 [非形式検証済み/未着手] 証明: ledger/proofs/L-0285.md
仮定: ['(1)(2) では $(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\\emptyset$ を許す）である。', '(1) では $s\\in K_H(X)$ である。', '(3) は仮定のない同値である。']
空間 $Z$ に対し、$A_H(Z)$ と $K_H(Z)=Z\setminus A_H(Z)$ は `[L-0188]` の定義による。部分集合には部分空間位相を入れる。$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とする。
(1) 各 $s\in K_H(X)$ に対し、$X$ の閉集合 $C$ で、$s\in C\subseteq K_H(X)$ かつ $A_H(C)=\emptyset$ となるものが存在する（$A_H(C)$ は部分空間 $C$ についてとる。$C$ は `[L-0005]` より空でない $M_3$ 空間である）。
(2) この $X$ について、次の 2 条件は同値である。(a) $X$ の全ての閉部分空間が $M_1$ 空間（`Proj.IsM1`）である。(b) $X$ の空でない全ての閉部分空間 $C$ で $A_H(C)\neq\emptyset$。
(3) 次の 2 命題は同値である（位相空間は `SPEC.md` §10 の通り `Type 0` に固定する）。(a) 全ての $M_3$ 空間は $M_1$ 空間である（`SPEC.md` §1 の肯定命題）。(b) 空でない全ての $M_3$ 空間 $Y$ で $A_H(Y)\neq\emptyset$。
（(2) と (3) は同値を述べるだけで、(a)、(b) のどれが成り立つかは主張しない。$K_H(X)\neq\emptyset$ となる $M_3$ 空間や、$A_H(Y)=\emptyset$ となる空でない $M_3$ 空間 $Y$ が存在するかどうかも主張しない。）

## L-0286 [非形式検証済み/未着手] 証明: ledger/proofs/L-0286.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）、$p\\in X$ である。', '(ii) では、$\\mathcal L$ の全ての元 $L$ が $p\\in\\operatorname{cl}L$ を満たす。']
$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）、$p\in X$ とし、$A_H(X)$ は `[L-0188]` の定義による。次の 2 条件は同値である。
(i) $p\in A_H(X)$。すなわち、開集合からなる単一の CP 族 $\mathcal W$ で、全ての $W\in\mathcal W$ が $p\in\operatorname{cl}W$ を満たし、$p$ の任意の開近傍がある $W\in\mathcal W$ を含むものが存在する。
(ii) 開集合の族 $\mathcal L=\bigcup_{n\in\mathbb N}\mathcal L_n$（各 $\mathcal L_n$ は単一の CP 族。空族を許す）で、全ての $L\in\mathcal L$ が $p\in\operatorname{cl}L$ を満たし、$p$ の任意の開近傍がある $L\in\mathcal L$ を含むものが存在する。
（(ii) から条件 $p\in\operatorname{cl}L$ を外してよいとは主張しない。）

## X-0021 行き止まり
空間 $F_S = C_k(\mathbb{P}, S)$（$S = \{0\} \cup \{1/m : m \in \mathbb{N}_{\ge 1}\}$）、可算 clopen 開基を持つ $T_1$ 空間 $M$ に対する $C_k(\mathbb{P}, M)$、または $M_0$ 空間（clopen 集合からなる $\sigma$-閉包保存開基を持つ $T_3$ 空間）の可算積の任意の閉部分空間の中に、$\neg \mathrm{Proj.IsM1}$ を満たす反例（すなわち $M_3 \land \neg M_1$ 空間）が存在する。

## X-0032 行き止まり
$Y_{\mathrm{ctbl}} := C_{\mathcal{I}_{\mathrm{ctbl}}}(\mathbb{P}, \{0, 1\})$（$\mathbb{P} = \mathbb{N}^{\mathbb{N}}$）、または可算 clopen 開基を持つ $T_1$ 空間 $M$ に対する $C_{\mathcal{I}_{\mathrm{ctbl}}}(\mathbb{P}, M)$（およびそれらの任意の部分空間）の中に、`Proj.IsM3` かつ $\neg\mathrm{Proj.IsM1}$ を満たす反例空間が存在する（あるいは $Y_{\mathrm{ctbl}}$ において `[L-0059]`(2),(3) の交差条件を満たす代表元選択 $W \mapsto K_W$ が ZFC で不可能である）。

## X-0033 行き止まり
非 $M_0$・弧状連結・`Proj.IsM3` な閉部分空間 $F_{\mathrm{prod}} := \{t \cdot g : t \in [0, 1],\ g \in C(2^\omega, \{0, 1\})\} \subseteq C_{\mathcal{I}_{\mathrm{ctbl}}}(2^\omega, \mathbb{R})$（および同様に $Y_{\mathrm{ctbl}}$ の $M_0$ 性を用いた $\mathbb{P}$ 版 $F_{\mathrm{prod}}(\mathbb{P})$）は $\neg\mathrm{Proj.IsM1}$ を満たす反例空間である（すなわち $[0, 1]$ の閉埋め込みにより clopen 開基を失った非 $M_0$ な `Proj.IsM3` 空間であれば $\neg\mathrm{Proj.IsM1}$ となる）。

