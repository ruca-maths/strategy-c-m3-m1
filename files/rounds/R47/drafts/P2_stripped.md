# 草稿 R47-P2
## 結果の分類
完全な証明（標的の反例存在主張の否定・完全除外定理）

## 目標（明示形）と SPEC との関係
`[L-0531]` の空間 $Y_0 := Y(\mathbb{R}, \mathbb{Q}, \mathcal{N}_{\mathbb{Q}}) \in \mathrm{Type\ 0}$ と、$X_2 \in \{Y_0, \mathbb{R}, B\}$（$\mathbb{R}$ は標準 Euclid 距離位相、$B$ は `[L-0015]` の蝶ネクタイ空間）の直積位相空間 $W := Y_0 \times X_2$ について、次の反例存在主張の真偽を ZFC で決定する：

- **主張 $(E_{\mathrm{RC}})$**：ある $X_2 \in \{Y_0, \mathbb{R}, B\}$ について、$W := Y_0 \times X_2$ の開集合 $V \in \tau_W$ が存在して、$V \subseteq \mathrm{Iso}(W)$ かつ $K_H(\operatorname{cl}_W(V)) \neq \emptyset$。
- **主張 $(E_{\mathrm{CL}})$**：ある $X_2 \in \{Y_0, \mathbb{R}, B\}$ について、$W := Y_0 \times X_2$ の閉集合 $F \subseteq W$ が存在して、$K_H(F) \neq \emptyset$。
（ここで $\mathrm{Iso}(Z) := \{z \in Z : \{z\} \in \tau_Z\}$、$A_H(Z), K_H(Z), C_{\mathrm{CP}}(Z)$ は `[L-0188]` の定義。）

**本草稿の結論**：$(E_{\mathrm{RC}})$ および $(E_{\mathrm{CL}})$ はともに ZFC で **偽** である。さらに強く、すべての $X_2 \in \{Y_0, \mathbb{R}, B\}$、$W := Y_0 \times X_2$、および **任意の部分集合** $F \subseteq W$（部分空間位相 $\tau_F := \{O \cap F : O \in \tau_W\}$；$F = W$、任意の閉部分空間、任意の正則閉部分空間 $R = \operatorname{cl}_W(V)$ をすべて含む）に対して、
$$\mathrm{Proj.IsM3}(F) \;\land\; C_{\mathrm{CP}}(F) = F \;\land\; \mathrm{Proj.IsM1}(F) \;\land\; K_H(F) = \emptyset \;\land\; A_H(F) = F$$
が ZFC で成り立つ。

**SPEC との関係**：`SPEC.md` §1 の肯定命題 $\Phi$（すべての `Type 0` の $M_3$ 空間は $M_1$ 空間である）に対し、`[L-0471]`(1)(2)（無条件）より $\neg\Psi_{\mathrm{sep}}^\infty \implies \neg\Phi_{\mathrm{sep}}$、`[L-0529]`(2)（無条件；強形 $\mathcal{S}$ の定義は `[L-0529]` の定義のみ参照し `[L-0397]` 依存部分は不使用）より $\mathcal{S} \iff \neg\Psi$、`[L-0446]`(1)（`[L-0397]`・`[L-0400]` 非依存）より $\neg(\mathrm{RC}) \implies \neg\Phi$ および $\neg(\mathrm{CL}) \implies \neg\Phi$ が成り立つ。本草稿は $Y_0 \times \mathbb{R}$・$Y_0 \times B$・$Y_0 \times Y_0$（およびそれらの任意部分空間）を $\Psi_{\mathrm{sep}}^\infty$・$\Psi$・$\mathcal{S}$・$\mathrm{RC}$・$\mathrm{CL}$ の反例候補から完全に除外する（主定理 $\Phi$ 自体の真偽は未決着のままである）。

なお、既存の `[L-0174]` が直接使えるかを確かめると、$\mathbb{R} \times \{0\} \subseteq Y_0$ は連結空間 $\mathbb{R}$ と同相である（`[L-0530]` の定義より $\{O \cap (\mathbb{R} \times \{0\}) : O \in \tau_{Y_0}\} = \{U \times \{0\} : U \in \tau_{\mathbb{R}}\}$）ため、$Y_0$ の任意の clopen 集合 $C$ は $C \cap (\mathbb{R} \times \{0\}) \in \{\emptyset, \mathbb{R} \times \{0\}\}$ を満たし、$(0, 0) \in W((-1, 1), \emptyset)$ の内部に収まる $(0, 0)$ の clopen 近傍が存在しない。したがって $Y_0$ は clopen 開基を持たず（とくに $M_0$ 空間ではなく）、`[L-0174]` の仮定を満たさない。本草稿では $M_0$ 性を一切使わず、直接 $C_{\mathrm{CP}}(F) = F$ を証明する。

また孤立点集合の退化性を確かめると、直積空間 $W = Y_0 \times X_2$ では $(a, b) \in \mathrm{Iso}(W) \iff a \in \mathrm{Iso}(Y_0) \land b \in \mathrm{Iso}(X_2)$ である（`[D-L4]` で証明）：
- $X_2 = \mathbb{R}$ のときは $\mathrm{Iso}(\mathbb{R}) = \emptyset$ ゆえ $\mathrm{Iso}(Y_0 \times \mathbb{R}) = \emptyset$ であり、$V \subseteq \mathrm{Iso}(Y_0 \times \mathbb{R})$ を満たす $V$ は $\emptyset$ に退化する（ただし $(E_{\mathrm{CL}})$ の任意閉部分空間 $F$ については退化せず、本草稿はそれも完全に除外する）。
- $X_2 = B$ のときは $\mathrm{Iso}(Y_0 \times B) = (\mathbb{Q} \times \{1\}) \times (\mathbb{R} \times (\mathbb{R} \setminus \{0\}))$ が非空（非可算）かつ真部分集合であり、退化しない。
- $X_2 = Y_0$ のときは $\mathrm{Iso}(Y_0 \times Y_0) = (\mathbb{Q} \times \{1\}) \times (\mathbb{Q} \times \{1\})$ が可算無限かつ真部分集合であり、退化しない。

## 概略（5〜10行）
1. `[L-0530]` の構成を (I2)・(I4) を要しない形（$\emptyset \in \mathcal{J}$・有限和閉・単元所属の (J1), (J2), (J3) のみ）で $Y(X, D, \mathcal{J})$ として整理し、$D = \emptyset, \mathcal{J} = \{\emptyset\}$ が $(X, \tau_X)$ と同相であることと、開集合 $O$ に対する基本公式 $\operatorname{cl}_F(E) \cap (O \cap F) \subseteq \operatorname{cl}_F(E \cap O)$ を用意する（`[D-L1]`）。
2. $C_{\mathrm{CP}}$ の同相不変性と clopen 部分空間からの遺伝性を示す（`[D-L2]`）。
3. **主補題 `[D-L3]`**：$(X_1, \tau_{X_1}), (X_2, \tau_{X_2})$ がともに第一可算 $T_3$ 空間で $\mathcal{J}_1, \mathcal{J}_2$ が (J1), (J2), (J3) を満たすならば、$Y_1 \times Y_2$ の **任意の** 部分空間 $F$ が $C_{\mathrm{CP}}(F) = F$ を満たすことを示す。
4. 鍵となる仕組みは、$p = ((x_1, 0), (x_2, 0))$ における単一開近傍基 $\mathcal{U} = \{(W_1(I_{1,k}, N_1) \times W_2(I_{2,k}, N_2)) \cap F\}$（$I_{i,k}$ は $x_i$ の減少開近傍基）において、任意の部分族 $\mathcal{S} \subseteq \mathcal{U}$ の和の閉包点 $z$ が $p$ 以外の第 $0$ 層座標を持てば $k < K$ に有限切断でき、固定した $k$ の各元 $A_0 = (W_1(I_{1,k}, N_{1,0}) \times W_2(I_{2,k}, N_{2,0})) \cap F$ に対し、第 $0$ 層座標では $W_i(X_i, N_{i,0})$・第 $1$ 層座標では $\{(d_i, 1)\}$ をとる開集合 $O_0$ が $(\bigcup \mathcal{S}^*_k) \cap O_0 \subseteq A_0$ を満たすため、直ちに $z \in \operatorname{cl}_F(A_0)$ となる点である。
5. これにより $Y_0 \times Y_0$（$\mathcal{J}_1 = \mathcal{J}_2 = \mathcal{N}_{\mathbb{Q}}$）、および $Y_0 \times \mathbb{R}$・$Y_0 \times B$（$\mathcal{J}_2 = \{\emptyset\}$ との同相）の任意部分空間 $F$ が $C_{\mathrm{CP}}(F) = F$ を満たし、`[L-0453]`・`[L-0005]`・`[L-0281]`(1)（形式検証済み）よりすべて `Proj.IsM1(F)`・$K_H(F) = \emptyset$・$A_H(F) = F$ となって $(E_{\mathrm{RC}})$・$(E_{\mathrm{CL}})$ がともに否定される（`[D-L4]`）。

## 補題と証明

### D-L1
- 主張:
  1. $(X, \tau_X)$ を `Type 0` の位相空間（$X = \emptyset$ を許す）、$D \subseteq X$、$\mathcal{J} \subseteq \mathcal{P}(D)$ を次の 3 条件を満たす族とする：
     - (J1) $\emptyset \in \mathcal{J}$、
     - (J2) $\forall A, B \in \mathcal{J},\ A \cup B \in \mathcal{J}$、
     - (J3) $\forall d \in D,\ \{d\} \in \mathcal{J}$。
     台集合 $Y := (X \times \{0\}) \cup (D \times \{1\}) \in \mathrm{Type\ 0}$ 上に、$U \in \tau_X$ と $N \subseteq D$ に対し
     $$W(U, N) := (U \times \{0\}) \cup (((U \cap D) \setminus N) \times \{1\})$$
     とおき、
     $$\tau_Y := \{O \subseteq Y : \forall (x, 0) \in O,\ \exists U \in \tau_X,\ \exists N \in \mathcal{J},\ (x \in U \land W(U, N) \subseteq O)\}$$
     を定め、$(Y, \tau_Y)$ を $Y(X, D, \mathcal{J})$ と書く。このとき次が成り立つ：
     - (a) 任意の $U_1, U_2 \in \tau_X$ および $N_1, N_2 \subseteq D$ に対して：
       - (a1) $W(U_1, N_1) \cap W(U_2, N_2) = W(U_1 \cap U_2, N_1 \cup N_2)$、
       - (a2) $U_1 \subseteq U_2 \implies W(U_1, N_1) \subseteq W(U_2, N_1)$、
       - (a3) $N_1 \subseteq N_2 \implies W(U_1, N_2) \subseteq W(U_1, N_1)$、
       - (a4) $W(\emptyset, N_1) = \emptyset$、
       - (a5) $W(U_1, N_1) \subseteq Y$。
     - (b) $\tau_Y$ は $Y$ 上の位相をなす。さらにすべての $U \in \tau_X, N \in \mathcal{J}$ で $W(U, N) \in \tau_Y$、すべての $d \in D$ で $\{(d, 1)\} \in \tau_Y$ かつ $Y \setminus \{(d, 1)\} = W(X, \{d\}) \in \tau_Y$（ゆえに $\{(d, 1)\}$ は $Y$ の開閉集合）である。
     - (c) $D = \emptyset$ かつ $\mathcal{J} = \{\emptyset\}$ のとき、$\mathcal{J}$ は (J1), (J2), (J3) を満たし、写像 $\varphi : X \to Y$, $\varphi(x) := (x, 0)$ は $(X, \tau_X)$ から $Y(X, \emptyset, \{\emptyset\})$ への同相写像である。
  2. (d) 任意の位相空間 $(Z, \tau_Z)$、任意の部分集合 $F \subseteq Z$（部分空間位相 $\tau_F := \{O \cap F : O \in \tau_Z\}$）、任意の開集合 $O \in \tau_Z$、および任意の部分集合 $E \subseteq F$ に対して、
     $$\operatorname{cl}_F(E) \cap (O \cap F) \subseteq \operatorname{cl}_F(E \cap O)$$
     が成り立つ（$Z = \emptyset, F = \emptyset, E = \emptyset, O = \emptyset$ を許す）。
- 依存: なし（$Y(X, D, \mathcal{J})$ の表記は `[L-0530]` の定義に揃えているが、(I2)・(I4) を使わないため直接証明する）。
- 証明:
  1. ((a1)) $0 \neq 1$ により、$Y$ の元は $(y, 0)$（$y \in X$）と $(d, 1)$（$d \in D$）に排他的に分かれる。
     - $(y, 0) \in W(U_1, N_1) \cap W(U_2, N_2) \iff y \in U_1 \land y \in U_2 \iff y \in U_1 \cap U_2 \iff (y, 0) \in W(U_1 \cap U_2, N_1 \cup N_2)$。
     - $(d, 1) \in W(U_1, N_1) \cap W(U_2, N_2) \iff d \in (U_1 \cap D) \setminus N_1 \land d \in (U_2 \cap D) \setminus N_2 \iff d \in ((U_1 \cap U_2) \cap D) \setminus (N_1 \cup N_2) \iff (d, 1) \in W(U_1 \cap U_2, N_1 \cup N_2)$。
     （$W(U, N)$ の元はいずれも $(y, 0)$ または $(d, 1)$ の形なので、両辺は集合として一致する。）
  2. ((a2), (a3), (a4), (a5)) $U_1 \subseteq U_2$ なら $U_1 \times \{0\} \subseteq U_2 \times \{0\}$ かつ $(U_1 \cap D) \setminus N_1 \subseteq (U_2 \cap D) \setminus N_1$ ゆえ (a2)。$N_1 \subseteq N_2$ なら $(U_1 \cap D) \setminus N_2 \subseteq (U_1 \cap D) \setminus N_1$ ゆえ (a3)。$\emptyset \times \{0\} = \emptyset$ かつ $(\emptyset \cap D) \setminus N_1 = \emptyset$ ゆえ (a4)。$U_1 \subseteq X$ かつ $(U_1 \cap D) \setminus N_1 \subseteq D$ ゆえ (a5)。
  3. ((b) 位相公理)
     - $\emptyset \in \tau_Y$：$\emptyset$ は $(x, 0)$ の形の元を持たないため空に成立。
     - $Y \in \tau_Y$：$D \subseteq X$ より $X \cap D = D$ ゆえ $W(X, \emptyset) = (X \times \{0\}) \cup (D \times \{1\}) = Y$。$X \in \tau_X$ と (J1) の $\emptyset \in \mathcal{J}$ により、任意の $(x, 0) \in Y$ は $x \in X$ かつ $W(X, \emptyset) \subseteq Y$ を満たすので $Y \in \tau_Y$。
     - 任意和閉性：$\mathcal{O} \subseteq \tau_Y$ とし $(x, 0) \in \bigcup \mathcal{O}$ をとる（$\mathcal{O} = \emptyset$ なら $\bigcup \mathcal{O} = \emptyset \in \tau_Y$）。ある $O \in \mathcal{O}$ で $(x, 0) \in O$ なので、ある $U \in \tau_X, N \in \mathcal{J}$ で $x \in U$ かつ $W(U, N) \subseteq O \subseteq \bigcup \mathcal{O}$。よって $\bigcup \mathcal{O} \in \tau_Y$。
     - 二項交叉閉性：$O_1, O_2 \in \tau_Y$ とし $(x, 0) \in O_1 \cap O_2$ をとる。各 $i \in \{1, 2\}$ に対し $x \in U_i \in \tau_X, N_i \in \mathcal{J}$ で $W(U_i, N_i) \subseteq O_i$ をとる。$x \in U_1 \cap U_2 \in \tau_X$、(J2) より $N_1 \cup N_2 \in \mathcal{J}$、かつ (a1) より $W(U_1 \cap U_2, N_1 \cup N_2) = W(U_1, N_1) \cap W(U_2, N_2) \subseteq O_1 \cap O_2$。よって $O_1 \cap O_2 \in \tau_Y$（有限交叉閉性は $Y \in \tau_Y$ と二項交叉閉性からの帰納法で従う）。
  4. ((b) 基本集合と単元の開閉性) 任意の $U \in \tau_X, N \in \mathcal{J}$ について、(a5) より $W(U, N) \subseteq Y$ であり、任意の $(x, 0) \in W(U, N)$ は $0 \neq 1$ より $x \in U$ かつ $W(U, N) \subseteq W(U, N)$ を満たすため $W(U, N) \in \tau_Y$。任意の $d \in D$ について、$\{(d, 1)\} \subseteq Y$ は $0 \neq 1$ より $(x, 0)$ の形の元を持たないため空に $\{(d, 1)\} \in \tau_Y$。また $X \cap D = D$ と $0 \neq 1$ より $W(X, \{d\}) = (X \times \{0\}) \cup ((D \setminus \{d\}) \times \{1\}) = Y \setminus \{(d, 1)\}$ であり、$X \in \tau_X$ と (J3) の $\{d\} \in \mathcal{J}$ より $W(X, \{d\}) \in \tau_Y$、ゆえに $\{(d, 1)\}$ は $Y$ の閉集合でもある。
  5. ((c)) $D = \emptyset, \mathcal{J} = \{\emptyset\}$ のとき、(J1) は $\emptyset \in \{\emptyset\}$、(J2) は $\emptyset \cup \emptyset = \emptyset \in \{\emptyset\}$、(J3) は $D = \emptyset$ により空に成立する。また $Y = (X \times \{0\}) \cup (\emptyset \times \{1\}) = X \times \{0\}$ であり、$\varphi(x) = (x, 0)$ は全単射（逆写像 $\varphi^{-1}(x, 0) = x$）。任意の部分集合 $O \subseteq Y$ に対し、$N \in \{\emptyset\} \iff N = \emptyset$ かつ $W(U, \emptyset) = U \times \{0\} = \varphi(U)$ であるから、
     $$O \in \tau_Y \iff \forall (x, 0) \in O,\ \exists U \in \tau_X,\ (x \in U \land \varphi(U) \subseteq O) \iff \forall x \in \varphi^{-1}(O),\ \exists U \in \tau_X,\ (x \in U \land U \subseteq \varphi^{-1}(O)) \iff \varphi^{-1}(O) \in \tau_X$$
     （$X = \emptyset$ のときは $Y = \emptyset, O = \emptyset$ でともに真）。とくに $O \in \tau_Y \implies \varphi^{-1}(O) \in \tau_X$（$\varphi$ は連続）、かつ任意の $U \in \tau_X$ で $\varphi^{-1}(\varphi(U)) = U \in \tau_X$ より $\varphi(U) \in \tau_Y$（$\varphi^{-1}$ は連続）。ゆえに $\varphi$ は同相写像である。
  6. ((d)) 任意の $z \in \operatorname{cl}_F(E) \cap (O \cap F)$ と、$z$ を含む任意の $V_F \in \tau_F$ をとる（該当点がなければ空に成立）。$O \in \tau_Z$ より $O \cap F \in \tau_F$ であるから、$V_F \cap (O \cap F) \in \tau_F$ は $z$ を含む $F$ の開近傍である。$z \in \operatorname{cl}_F(E)$ より $(V_F \cap (O \cap F)) \cap E \neq \emptyset$。$E \subseteq F$ より $(V_F \cap (O \cap F)) \cap E = V_F \cap (E \cap O)$ であるから $V_F \cap (E \cap O) \neq \emptyset$。$V_F$ は任意だったので $z \in \operatorname{cl}_F(E \cap O)$。∎

### D-L2
- 主張: 位相空間について $C_{\mathrm{CP}}$ は `[L-0188]` の定義とする（空空間を許す）。次が成り立つ：
  - (a) $(A, \tau_A), (B, \tau_B)$ を位相空間、$h : A \to B$ を同相写像とする。任意の $a \in A$ に対し $a \in C_{\mathrm{CP}}(A) \implies h(a) \in C_{\mathrm{CP}}(B)$。とくに $C_{\mathrm{CP}}(B) = B \implies C_{\mathrm{CP}}(A) = A$。
  - (b) $(F, \tau_F)$ を位相空間、$C \subseteq F$ を $F$ において開かつ閉な部分集合（部分空間位相 $\tau_C := \{O \cap C : O \in \tau_F\}$）とする。このとき $C_{\mathrm{CP}}(C) \subseteq C_{\mathrm{CP}}(F)$。
- 依存: `[L-0004]`, `[L-0188]`
- 証明:
  1. ((a)) $h : A \to B$ は全単射で $h, h^{-1}$ が連続であるから、$h$ は開写像（任意の $U \in \tau_A$ で $h(U) = (h^{-1})^{-1}(U) \in \tau_B$）であり、任意の $E \subseteq A$ で $\operatorname{cl}_B(h(E)) = h(\operatorname{cl}_A(E))$ が成り立つ（実際、$y = h(x) \in B$ について $y \in \operatorname{cl}_B(h(E)) \iff \forall V \in \tau_B,\ (h(x) \in V \implies V \cap h(E) \neq \emptyset) \iff \forall V \in \tau_B,\ (x \in h^{-1}(V) \implies h^{-1}(V) \cap E \neq \emptyset) \iff \forall U \in \tau_A,\ (x \in U \implies U \cap E \neq \emptyset) \iff x \in \operatorname{cl}_A(E) \iff y \in h(\operatorname{cl}_A(E))$；$h$ の全単射性による）。
  2. いま $a \in C_{\mathrm{CP}}(A)$ とし、$a$ の $(A, \tau_A)$ における単一 CP 開近傍基 $\mathcal{U} \subseteq \tau_A$ をとる。$\mathcal{U}' := \{h(U) : U \in \mathcal{U}\}$ とおく。
     - 開性と点所属：各 $U \in \mathcal{U}$ で $h(U) \in \tau_B$ かつ $a \in U \implies h(a) \in h(U)$。
     - 細分性：任意の $O \in \tau_B$（$h(a) \in O$）に対し $a \in h^{-1}(O) \in \tau_A$ ゆえある $U \in \mathcal{U}$ で $U \subseteq h^{-1}(O)$、よって $h(U) \in \mathcal{U}'$ かつ $h(U) \subseteq h(h^{-1}(O)) \subseteq O$。
     - CP 性：任意の部分族 $\mathcal{S}' \subseteq \mathcal{U}'$ に対し $\mathcal{S} := \{U \in \mathcal{U} : h(U) \in \mathcal{S}'\} \subseteq \mathcal{U}$ とおくと、$\mathcal{S}' = \{h(U) : U \in \mathcal{S}\}$ であり（$\mathcal{S}' = \emptyset$ のとき $\mathcal{S} = \emptyset$）、$\mathcal{U}$ の CP 性とステップ 1 より
       $$\operatorname{cl}_B\Bigl(\bigcup \mathcal{S}'\Bigr) = \operatorname{cl}_B\Bigl(h\Bigl(\bigcup \mathcal{S}\Bigr)\Bigr) = h\Bigl(\operatorname{cl}_A\Bigl(\bigcup \mathcal{S}\Bigr)\Bigr) = h\Bigl(\bigcup_{U \in \mathcal{S}} \operatorname{cl}_A(U)\Bigr) = \bigcup_{U \in \mathcal{S}} h(\operatorname{cl}_A(U)) = \bigcup_{U \in \mathcal{S}} \operatorname{cl}_B(h(U)) = \bigcup_{V \in \mathcal{S}'} \operatorname{cl}_B(V).$$
     よって $h(a) \in C_{\mathrm{CP}}(B)$。さらに $C_{\mathrm{CP}}(B) = B$ なら、同相写像 $h^{-1} : B \to A$ と任意の $a \in A$（$h(a) \in B = C_{\mathrm{CP}}(B)$）に対し前半を適用して $a = h^{-1}(h(a)) \in C_{\mathrm{CP}}(A)$ を得るので $C_{\mathrm{CP}}(A) = A$（$A = \emptyset$ のときは $B = \emptyset$ でともに $\emptyset = \emptyset$）。
  3. ((b)) $p \in C_{\mathrm{CP}}(C)$ をとり（$C = \emptyset$ のときは空に成立）、$p$ の $(C, \tau_C)$ における単一 CP 開近傍基 $\mathcal{U} \subseteq \tau_C$ をとる。
     - 開性と点所属：各 $U \in \mathcal{U}$ は $U = O \cap C$（$O \in \tau_F$）と書け、$C \in \tau_F$ より $U \in \tau_F$（$\mathcal{U} \subseteq \tau_F$）。また各 $U \in \mathcal{U}$ で $p \in U$。
     - 細分性：任意の $O \in \tau_F$（$p \in O$）に対し $p \in O \cap C \in \tau_C$ ゆえある $U \in \mathcal{U}$ で $U \subseteq O \cap C \subseteq O$。
     - CP 性：任意の部分集合 $E \subseteq C$ に対し、`[L-0004]`(1) と $C$ の閉性より $\operatorname{cl}_C(E) = \operatorname{cl}_F(E) \cap C = \operatorname{cl}_F(E)$（$E \subseteq C$ で $C$ が $F$ で閉ゆえ $\operatorname{cl}_F(E) \subseteq C$）。任意の部分族 $\mathcal{S} \subseteq \mathcal{U}$ に対し $\bigcup \mathcal{S} \subseteq C$ かつ各 $U \in \mathcal{S}$ で $U \subseteq C$ であるから、$\mathcal{U}$ の $C$-CP 性より
       $$\operatorname{cl}_F\Bigl(\bigcup \mathcal{S}\Bigr) = \operatorname{cl}_C\Bigl(\bigcup \mathcal{S}\Bigr) = \bigcup_{U \in \mathcal{S}} \operatorname{cl}_C(U) = \bigcup_{U \in \mathcal{S}} \operatorname{cl}_F(U).$$
     よって $p \in C_{\mathrm{CP}}(F)$。∎

### D-L3
- 主張: 各 $i \in \{1, 2\}$ について、$(X_i, \tau_{X_i})$ を `Type 0` の第一可算 $T_3$ 空間（$X_i = \emptyset$ を許す）、$D_i \subseteq X_i$、$\mathcal{J}_i \subseteq \mathcal{P}(D_i)$ を `[D-L1]` の (J1), (J2), (J3) を満たす族とし、$(Y_i, \tau_{Y_i}) := Y(X_i, D_i, \mathcal{J}_i)$ とおく。直積空間 $Y_1 \times Y_2$（直積位相 $\tau_{Y_1 \times Y_2}$）の **任意の** 部分集合 $F \subseteq Y_1 \times Y_2$（部分空間位相 $\tau_F := \{O \cap F : O \in \tau_{Y_1 \times Y_2}\}$）に対して、$C_{\mathrm{CP}}(F) = F$（`[L-0188]` の定義）が成り立つ。
- 依存: `[D-L1]`, `[D-L2]`, `[L-0188]`, `Classical.choice`
- 証明:
  1. （空の場合）$F = \emptyset$ なら $C_{\mathrm{CP}}(\emptyset) = \emptyset = F$（とくに $X_1 = \emptyset$ または $X_2 = \emptyset$ なら $Y_1 \times Y_2 = \emptyset$ で $F = \emptyset$）。以下 $F \neq \emptyset$ とし、任意の $p = (p_1, p_2) \in F$ をとる。定義より $C_{\mathrm{CP}}(F) \subseteq F$ なので $p \in C_{\mathrm{CP}}(F)$ を示せば足りる。各 $Y_i = (X_i \times \{0\}) \cup (D_i \times \{1\})$ は $0 \neq 1$ により第 $0$ 層と第 $1$ 層に排他的に分かれる。
  2. （主ケース：$p_1 = (x_1, 0)$ かつ $p_2 = (x_2, 0)$、$x_1 \in X_1, x_2 \in X_2$）このケースを、主張の仮定を満たすすべての $(X_1, D_1, \mathcal{J}_1), (X_2, D_2, \mathcal{J}_2)$ とすべての $F \subseteq Y_1 \times Y_2$ に対して一括して証明する。各 $i \in \{1, 2\}$ について、$X_i$ の第一可算性から $x_i$ の可算開近傍基 $(B_{i, m})_{m \in \mathbb{N}}$ をとり（`Classical.choice`）、$I_{i, k} := \bigcap_{m = 0}^{k} B_{i, m} \in \tau_{X_i}$（$k \in \mathbb{N}$）とおく。すると各 $I_{i, k}$ は $x_i$ を含み、$k \le k' \implies I_{i, k'} \subseteq I_{i, k}$ であり、任意の $U \in \tau_{X_i}$（$x_i \in U$）に対してある $k \in \mathbb{N}$ で $I_{i, k} \subseteq B_{i, k} \subseteq U$ となる（減少開近傍基）。
  3. $\mathcal{U} := \bigl\{(W_1(I_{1, k}, N_1) \times W_2(I_{2, k}, N_2)) \cap F : k \in \mathbb{N},\ N_1 \in \mathcal{J}_1,\ N_2 \in \mathcal{J}_2\bigr\}$ と定める（ここで $W_i$ は $Y_i$ における `[D-L1]` の $W$ 集合）。
     - **開性と点所属**：`[D-L1]`(b) より各 $W_i(I_{i, k}, N_i) \in \tau_{Y_i}$ ゆえ $W_1(I_{1, k}, N_1) \times W_2(I_{2, k}, N_2) \in \tau_{Y_1 \times Y_2}$、したがって $\mathcal{U} \subseteq \tau_F$。また各 $k, N_1, N_2$ で $x_i \in I_{i, k}$ より $p_i = (x_i, 0) \in I_{i, k} \times \{0\} \subseteq W_i(I_{i, k}, N_i)$、これと $p \in F$ よりすべての $A \in \mathcal{U}$ で $p \in A$。
     - **細分性**：$p$ を含む任意の $O_F \in \tau_F$ をとり $O_F = O \cap F$（$O \in \tau_{Y_1 \times Y_2}$）と書く。直積位相の定義よりある $O_1 \in \tau_{Y_1}, O_2 \in \tau_{Y_2}$ で $p_1 \in O_1, p_2 \in O_2$ かつ $O_1 \times O_2 \subseteq O$。各 $i \in \{1, 2\}$ で $p_i = (x_i, 0) \in O_i \in \tau_{Y_i}$ ゆえ $\tau_{Y_i}$ の定義より $x_i \in U_i \in \tau_{X_i}$ と $N_i \in \mathcal{J}_i$ で $W_i(U_i, N_i) \subseteq O_i$。減少開近傍基性よりある $k_i \in \mathbb{N}$ で $I_{i, k_i} \subseteq U_i$。$k := \max(k_1, k_2) \in \mathbb{N}$ とおくと、$k_i \le k$ より $I_{i, k} \subseteq I_{i, k_i} \subseteq U_i$、したがって `[D-L1]`(a2) より $W_i(I_{i, k}, N_i) \subseteq W_i(U_i, N_i) \subseteq O_i$（$i = 1, 2$）。ゆえに $A := (W_1(I_{1, k}, N_1) \times W_2(I_{2, k}, N_2)) \cap F \in \mathcal{U}$ かつ $A \subseteq (O_1 \times O_2) \cap F \subseteq O \cap F = O_F$。
  4. （ステップ 3 の $\mathcal{U}$ の CP 性）任意の部分族 $\mathcal{S} \subseteq \mathcal{U}$ をとる。包含 $\bigcup_{A \in \mathcal{S}} \operatorname{cl}_F(A) \subseteq \operatorname{cl}_F(\bigcup \mathcal{S})$ は閉包の単調性から常に成り立つ。逆包含を示す。$\mathcal{S} = \emptyset$ のときは $\operatorname{cl}_F(\emptyset) = \emptyset = \bigcup_{A \in \emptyset} \operatorname{cl}_F(A)$。以下 $\mathcal{S} \neq \emptyset$ とし、任意の $z = (z_1, z_2) \in \operatorname{cl}_F(\bigcup \mathcal{S})$（とくに $z \in F$）をとる。
     `Classical.choice` により、各 $A \in \mathcal{S}$ に対して $(k_A, N_{1, A}, N_{2, A}) \in \mathbb{N} \times \mathcal{J}_1 \times \mathcal{J}_2$ で
     $$A = (W_1(I_{1, k_A}, N_{1, A}) \times W_2(I_{2, k_A}, N_{2, A})) \cap F$$
     を満たすものを 1 つずつ選ぶ。
  5. （第 $1$ 層座標の絞り込み）各 $i \in \{1, 2\}$ に対し、$z_i = (a_i, 0)$（$a_i \in X_i$）のときは $Q_i := Y_i$、$z_i = (d_i, 1)$（$d_i \in D_i$）のときは $Q_i := \{(d_i, 1)\}$ とおく。`[D-L1]`(b) より $Q_i \in \tau_{Y_i}$ であるから $Q := Q_1 \times Q_2 \in \tau_{Y_1 \times Y_2}$ であり、$z \in Q \cap F$。ここで
     $$\mathcal{S}^* := \bigl\{A \in \mathcal{S} : \forall i \in \{1, 2\},\ (\exists d_i \in D_i,\ z_i = (d_i, 1)) \implies z_i \in W_i(I_{i, k_A}, N_{i, A})\bigr\}$$
     とおく。$(\bigcup \mathcal{S}) \cap Q \subseteq \bigcup \mathcal{S}^*$ を確かめる：任意の $v = (v_1, v_2) \in A \cap Q$（$A \in \mathcal{S}$）をとると、$z_i = (d_i, 1)$ である各 $i \in \{1, 2\}$ について $v_i \in Q_i = \{z_i\}$ ゆえ $z_i = v_i \in W_i(I_{i, k_A}, N_{i, A})$、よって $A \in \mathcal{S}^*$ であり $v \in \bigcup \mathcal{S}^*$。したがって `[D-L1]`(d) と閉包の単調性より、
     $$z \in \operatorname{cl}_F\Bigl(\bigcup \mathcal{S}\Bigr) \cap (Q \cap F) \subseteq \operatorname{cl}_F\Bigl(\Bigl(\bigcup \mathcal{S}\Bigr) \cap Q\Bigr) \subseteq \operatorname{cl}_F\Bigl(\bigcup \mathcal{S}^*\Bigr).$$
  6. （排中律による 2 つの場合分け）
     - **副場合 A**：すべての $i \in \{1, 2\}$ と $a_i \in X_i$ に対し、$z_i = (a_i, 0) \implies a_i = x_i$ であるとき。
       $z \in \operatorname{cl}_F(\bigcup \mathcal{S}^*)$ と $\operatorname{cl}_F(\emptyset) = \emptyset$ より $\mathcal{S}^* \neq \emptyset$。任意の $A_0 \in \mathcal{S}^*$ をとる。各 $i \in \{1, 2\}$ について、$z_i = (a_i, 0)$ なら $a_i = x_i \in I_{i, k_{A_0}}$ より $z_i \in I_{i, k_{A_0}} \times \{0\} \subseteq W_i(I_{i, k_{A_0}}, N_{i, A_0})$；$z_i = (d_i, 1)$ なら $A_0 \in \mathcal{S}^*$ の定義より $z_i \in W_i(I_{i, k_{A_0}}, N_{i, A_0})$。これと $z \in F$ より $z = (z_1, z_2) \in A_0 \subseteq \operatorname{cl}_F(A_0) \subseteq \bigcup_{A \in \mathcal{S}} \operatorname{cl}_F(A)$。
     - **副場合 B**：ある $i_0 \in \{1, 2\}$ と $a_{i_0} \in X_{i_0}$ が存在して、$z_{i_0} = (a_{i_0}, 0)$ かつ $a_{i_0} \neq x_{i_0}$ であるとき。
       $(X_{i_0}, \tau_{X_{i_0}})$ は $T_3$ 空間（$T_1$ かつ正則）ゆえ、$\{x_{i_0}\}$ は閉集合であり $a_{i_0} \in X_{i_0} \setminus \{x_{i_0}\}$。正則性より互いに素な開集合 $G, H \in \tau_{X_{i_0}}$ で $a_{i_0} \in G$ かつ $x_{i_0} \in H$ を満たすものが存在する。減少開近傍基性よりある $K \in \mathbb{N}$ で $I_{i_0, K} \subseteq H$。したがってすべての $k \ge K$ で $I_{i_0, k} \subseteq I_{i_0, K} \subseteq H$ ゆえ $G \cap I_{i_0, k} = \emptyset$。
       $i_0 = 1$ なら $V_G := W_1(G, \emptyset) \times Y_2$、$i_0 = 2$ なら $V_G := Y_1 \times W_2(G, \emptyset)$ とおく。$G \in \tau_{X_{i_0}}$、(J1) の $\emptyset \in \mathcal{J}_{i_0}$、および `[D-L1]`(b) より $V_G \in \tau_{Y_1 \times Y_2}$ であり、$a_{i_0} \in G$ と $z \in F$ より $z \in V_G \cap F$。さらに $k_A \ge K$ を満たす任意の $A \in \mathcal{S}^*$ に対して、`[D-L1]`(a1)(a4) より $W_{i_0}(G, \emptyset) \cap W_{i_0}(I_{i_0, k_A}, N_{i_0, A}) = W_{i_0}(G \cap I_{i_0, k_A}, N_{i_0, A}) = W_{i_0}(\emptyset, N_{i_0, A}) = \emptyset$ となるため $V_G \cap A = \emptyset$。
       各 $k \in \mathbb{N}$ に対し $\mathcal{S}^*_k := \{A \in \mathcal{S}^* : k_A = k\}$ とおくと、$(\bigcup \mathcal{S}^*) \cap V_G \subseteq \bigcup_{k < K} \bigcup \mathcal{S}^*_k$ が成り立つ（$v \in A \cap V_G$ なら $V_G \cap A \neq \emptyset$ ゆえ $k_A < K$）。`[D-L1]`(d)、閉包の単調性、および有限和に対する閉包の分配律（$\operatorname{cl}_F(\emptyset) = \emptyset$ と $\operatorname{cl}_F(E_1 \cup E_2) = \operatorname{cl}_F(E_1) \cup \operatorname{cl}_F(E_2)$ による $K$ に関する帰納法）から、
       $$z \in \operatorname{cl}_F\Bigl(\bigcup \mathcal{S}^*\Bigr) \cap (V_G \cap F) \subseteq \operatorname{cl}_F\Bigl(\Bigl(\bigcup \mathcal{S}^*\Bigr) \cap V_G\Bigr) \subseteq \operatorname{cl}_F\Bigl(\bigcup_{k < K} \bigcup \mathcal{S}^*_k\Bigr) = \bigcup_{k < K} \operatorname{cl}_F\Bigl(\bigcup \mathcal{S}^*_k\Bigr).$$
       （$K = 0$ のときは右辺が $\emptyset$ で矛盾するため $K \ge 1$。）よってある $k \in \{0, \dots, K - 1\}$ が存在して $z \in \operatorname{cl}_F(\bigcup \mathcal{S}^*_k)$。とくに $\operatorname{cl}_F(\emptyset) = \emptyset$ より $\mathcal{S}^*_k \neq \emptyset$。$A_0 \in \mathcal{S}^*_k$ を 1 つ固定する（$k_{A_0} = k$）。
       各 $i \in \{1, 2\}$ に対し、$z_i = (a_i, 0)$（$a_i \in X_i$）のときは $O_{i, 0} := W_i(X_i, N_{i, A_0})$、$z_i = (d_i, 1)$（$d_i \in D_i$）のときは $O_{i, 0} := \{(d_i, 1)\}$ とおく。$X_i \in \tau_{X_i}$、$N_{i, A_0} \in \mathcal{J}_i$、および `[D-L1]`(b) より $O_{i, 0} \in \tau_{Y_i}$ であり、$O_0 := O_{1, 0} \times O_{2, 0} \in \tau_{Y_1 \times Y_2}$ は $z \in O_0 \cap F$ を満たす（$z_i = (a_i, 0)$ なら $a_i \in X_i$ より $z_i \in W_i(X_i, N_{i, A_0})$）。
       $(\bigcup \mathcal{S}^*_k) \cap O_0 \subseteq A_0$ を示す：任意の $v = (v_1, v_2) \in A' \cap O_0$（$A' \in \mathcal{S}^*_k$）をとると、$v \in F$ かつ $k_{A'} = k = k_{A_0}$ である。各 $i \in \{1, 2\}$ について：
       - $z_i = (a_i, 0)$ のとき：$v_i \in O_{i, 0} \cap W_i(I_{i, k}, N_{i, A'}) = W_i(X_i, N_{i, A_0}) \cap W_i(I_{i, k}, N_{i, A'}) = W_i(X_i \cap I_{i, k}, N_{i, A_0} \cup N_{i, A'}) = W_i(I_{i, k}, N_{i, A_0} \cup N_{i, A'}) \subseteq W_i(I_{i, k}, N_{i, A_0})$（`[D-L1]`(a1)(a3)、$I_{i, k} \subseteq X_i$、$N_{i, A_0} \subseteq N_{i, A_0} \cup N_{i, A'}$、および $\mathcal{J}_i \subseteq \mathcal{P}(D_i)$ による $N_{i, A_0}, N_{i, A'} \subseteq D_i$ を使用）。
       - $z_i = (d_i, 1)$ のとき：$v_i \in O_{i, 0} = \{z_i\}$ より $v_i = z_i$ であり、$A_0 \in \mathcal{S}^*_k \subseteq \mathcal{S}^*$ の定義より $v_i = z_i \in W_i(I_{i, k}, N_{i, A_0})$。
       よって $v \in (W_1(I_{1, k}, N_{1, A_0}) \times W_2(I_{2, k}, N_{2, A_0})) \cap F = A_0$。
       最後に `[D-L1]`(d) と閉包の単調性より、
       $$z \in \operatorname{cl}_F\Bigl(\bigcup \mathcal{S}^*_k\Bigr) \cap (O_0 \cap F) \subseteq \operatorname{cl}_F\Bigl(\Bigl(\bigcup \mathcal{S}^*_k\Bigr) \cap O_0\Bigr) \subseteq \operatorname{cl}_F(A_0) \subseteq \bigcup_{A \in \mathcal{S}} \operatorname{cl}_F(A).$$
     以上で $\mathcal{U}$ の CP 性が示され、ステップ 2〜6 により主ケースの $p \in C_{\mathrm{CP}}(F)$ が成り立つ。
  7. （残り 3 ケース）
     - **ケース $(1, 1)$**：$p_1 = (d_1, 1), p_2 = (d_2, 1)$（$d_i \in D_i$）。`[D-L1]`(b) より $\{(d_i, 1)\} \in \tau_{Y_i}$ ゆえ $\{p\} = (\{(d_1, 1)\} \times \{(d_2, 1)\}) \cap F \in \tau_F$。単元族 $\mathcal{U}_p := \{\{p\}\}$ は開集合族で $p$ を含み、任意の $O_F \in \tau_F$（$p \in O_F$）で $\{p\} \subseteq O_F$、部分族は $\emptyset$（$\operatorname{cl}_F(\emptyset) = \emptyset$）と $\{\{p\}\}$（$\operatorname{cl}_F(\{p\}) = \operatorname{cl}_F(\{p\})$）のみゆえ CP 族。よって $p \in C_{\mathrm{CP}}(F)$。
     - **ケース $(0, 1)$**：$p_1 = (x_1, 0), p_2 = (d_2, 1)$（$x_1 \in X_1, d_2 \in D_2$）。$C := (Y_1 \times \{(d_2, 1)\}) \cap F \subseteq F$ とおく。`[D-L1]`(b) より $\{(d_2, 1)\}$ は $Y_2$ で開かつ閉なので、$Y_1 \times \{(d_2, 1)\}$ は $Y_1 \times Y_2$ で開かつ閉、したがって $C$ は $F$ で開かつ閉（部分空間位相 $\tau_C$ は $Y_1 \times Y_2$ からの部分空間位相と一致）。一点空間 $P := \{*\} \in \mathrm{Type\ 0}$（唯一の位相 $\{\emptyset, \{*\}\}$）は第一可算かつ $T_3$ 空間であり、`[D-L1]`(c) より $Y'_2 := Y(P, \emptyset, \{\emptyset\}) = \{(*, 0)\}$ も (J1), (J2), (J3) を満たす。$F' := \{y_1 \in Y_1 : (y_1, (d_2, 1)) \in F\} \subseteq Y_1$ とおけば、写像 $h : C \to F' \times \{(*, 0)\}$, $(y_1, (d_2, 1)) \mapsto (y_1, (*, 0))$ は同相写像である（直積位相の同相写像 $\mathrm{id}_{Y_1} \times c : Y_1 \times \{(d_2, 1)\} \to Y_1 \times \{(*, 0)\}$（$c(d_2, 1) := (*, 0)$ は一点空間間の同相）の制限）。$F' \times \{(*, 0)\} \subseteq Y_1 \times Y'_2$ における点 $h(p) = ((x_1, 0), (*, 0))$ は主ケース（ステップ 2〜6）の仮定を満たすので $h(p) \in C_{\mathrm{CP}}(F' \times \{(*, 0)\})$。`[D-L2]`(a)（$h^{-1}$ に適用）より $p \in C_{\mathrm{CP}}(C)$、`[D-L2]`(b) より $p \in C_{\mathrm{CP}}(F)$。
     - **ケース $(1, 0)$**：$p_1 = (d_1, 1), p_2 = (x_2, 0)$（$d_1 \in D_1, x_2 \in X_2$）。座標交換の同相写像 $\sigma : Y_1 \times Y_2 \to Y_2 \times Y_1$, $(y_1, y_2) \mapsto (y_2, y_1)$ により、$\sigma(F) \subseteq Y_2 \times Y_1$ における $\sigma(p) = ((x_2, 0), (d_1, 1))$ はケース $(0, 1)$（$Y_1$ と $Y_2$ を入れ替えたもの）により $\sigma(p) \in C_{\mathrm{CP}}(\sigma(F))$。制限同相写像 $(\sigma|_F)^{-1} : \sigma(F) \to F$ と `[D-L2]`(a) より $p \in C_{\mathrm{CP}}(F)$。
  以上 4 ケースで網羅されており、すべての $p \in F$ で $p \in C_{\mathrm{CP}}(F)$、すなわち $C_{\mathrm{CP}}(F) = F$。∎

### D-L4
- 主張: $Y_0 := Y(\mathbb{R}, \mathbb{Q}, \mathcal{N}_{\mathbb{Q}}) \in \mathrm{Type\ 0}$（`[L-0531]`、ここで $\mathbb{R}$ は標準 Euclid 距離位相、$\mathcal{N}_{\mathbb{Q}} := \{N \subseteq \mathbb{Q} : \operatorname{int}_{\mathbb{R}}(\operatorname{cl}_{\mathbb{R}}(N)) = \emptyset\}$）、$B \in \mathrm{Type\ 0}$ を `[L-0015]` の蝶ネクタイ空間とする。このときすべての $X_2 \in \{Y_0, \mathbb{R}, B\}$ と直積空間 $W := Y_0 \times X_2$ について次が成り立つ：
  1. `Proj.IsM3(W)`。
  2. **任意の** 部分集合 $F \subseteq W$（部分空間位相 $\tau_F := \{O \cap F : O \in \tau_W\}$；$F = \emptyset$ および $F = W$ を許す）に対して、`Proj.IsM3(F)`、$C_{\mathrm{CP}}(F) = F$、`Proj.IsM1(F)`、$K_H(F) = \emptyset$、および $A_H(F) = F$（$A_H, K_H, C_{\mathrm{CP}}$ は `[L-0188]` の定義）が成り立つ。
  3. 孤立点集合について、$\mathrm{Iso}(Y_0 \times \mathbb{R}) = \emptyset$、$\mathrm{Iso}(Y_0 \times B) = (\mathbb{Q} \times \{1\}) \times \{(u, v) \in \mathbb{R}^2 : v \neq 0\}$（非空かつ真部分集合）、$\mathrm{Iso}(Y_0 \times Y_0) = (\mathbb{Q} \times \{1\}) \times (\mathbb{Q} \times \{1\})$（可算無限かつ真部分集合）である。
- 依存: `[D-L1]`, `[D-L2]`, `[D-L3]`, `[L-0002]`, `[L-0005]`, `[L-0015]`, `[L-0100]`, `[L-0188]`, `[L-0281]`, `[L-0453]`, `[L-0530]`, `[L-0531]`, `Classical.choice`（`[D-L3]` 経由）
- 証明:
  1. （基底空間の第一可算 $T_3$ 性と `Proj.IsM3` 性）
     - $\mathbb{R}$：標準 Euclid 距離 $d(x, y) = |x - y|$ を備える `Type 0` の距離空間ゆえ `[L-0100]` より `Proj.IsM3(ℝ)`、`[L-0002]` より $T_3$ 空間。また各 $x \in \mathbb{R}$ は可算開近傍基 $\{(x - \frac{1}{n+1}, x + \frac{1}{n+1}) : n \in \mathbb{N}\}$ を持つため第一可算。
     - $B$：`[L-0015]`(a)(b) より `Type 0`（$B = \mathbb{R}^2$）の第一可算 $M_3$ 空間、`[L-0002]` より $T_3$ 空間。
     - $Y_0$：`[L-0531]`(1) より `Type 0` の $M_3$ 空間。
  2. （(J1), (J2), (J3) の確認）
     - $(\mathbb{R}, \mathbb{Q}, \mathcal{N}_{\mathbb{Q}})$：
       - (J1)：$\emptyset \subseteq \mathbb{Q}$ かつ $\operatorname{int}_{\mathbb{R}}(\operatorname{cl}_{\mathbb{R}}(\emptyset)) = \operatorname{int}_{\mathbb{R}}(\emptyset) = \emptyset$ ゆえ $\emptyset \in \mathcal{N}_{\mathbb{Q}}$。
       - (J2)：$N_1, N_2 \in \mathcal{N}_{\mathbb{Q}}$ とすると $N_1 \cup N_2 \subseteq \mathbb{Q}$。任意の $U \in \tau_{\mathbb{R}}$ が $U \subseteq \operatorname{cl}_{\mathbb{R}}(N_1 \cup N_2) = \operatorname{cl}_{\mathbb{R}}(N_1) \cup \operatorname{cl}_{\mathbb{R}}(N_2)$ を満たせば、開集合 $U \setminus \operatorname{cl}_{\mathbb{R}}(N_1) \in \tau_{\mathbb{R}}$ は $\operatorname{cl}_{\mathbb{R}}(N_2)$ に含まれるため $\operatorname{int}_{\mathbb{R}}(\operatorname{cl}_{\mathbb{R}}(N_2)) = \emptyset$ より空、すなわち $U \subseteq \operatorname{cl}_{\mathbb{R}}(N_1)$。よって $\operatorname{int}_{\mathbb{R}}(\operatorname{cl}_{\mathbb{R}}(N_1)) = \emptyset$ より $U = \emptyset$。したがって $\operatorname{int}_{\mathbb{R}}(\operatorname{cl}_{\mathbb{R}}(N_1 \cup N_2)) = \emptyset$、すなわち $N_1 \cup N_2 \in \mathcal{N}_{\mathbb{Q}}$。
       - (J3)：任意の $q \in \mathbb{Q}$ について、$\mathbb{R}$ の $T_1$ 性（ステップ 1）より $\operatorname{cl}_{\mathbb{R}}(\{q\}) = \{q\}$。もし $x \in \operatorname{int}_{\mathbb{R}}(\{q\})$ ならある $\varepsilon > 0$ で $(x - \varepsilon, x + \varepsilon) \subseteq \{q\}$ となるが、$x - \varepsilon/2$ と $x + \varepsilon/2$ は $(x - \varepsilon, x + \varepsilon)$ に属する相異なる 2 点ゆえ矛盾。よって $\operatorname{int}_{\mathbb{R}}(\operatorname{cl}_{\mathbb{R}}(\{q\})) = \emptyset$、すなわち $\{q\} \in \mathcal{N}_{\mathbb{Q}}$。
       - なお `[L-0530]` の定義における $Y_0 = Y(\mathbb{R}, \mathbb{Q}, \mathcal{N}_{\mathbb{Q}})$ の台集合・基本集合 $W(U, N)$・位相 $\tau_{Y_0}$ は、`[D-L1]` の $Y(\mathbb{R}, \mathbb{Q}, \mathcal{N}_{\mathbb{Q}})$ と字義どおり一致する。
     - $(\mathbb{R}, \emptyset, \{\emptyset\})$ および $(B, \emptyset, \{\emptyset\})$：`[D-L1]`(c) より (J1), (J2), (J3) を満たし、各空間 $X_2 \in \{\mathbb{R}, B\}$ から $Y(X_2, \emptyset, \{\emptyset\})$ への同相写像 $\varphi_{X_2} : X_2 \to Y(X_2, \emptyset, \{\emptyset\})$ が存在する。
  3. （主張 1）ステップ 1 より $Y_0$ および各 $X_2 \in \{Y_0, \mathbb{R}, B\}$ はいずれも `Type 0` の $M_3$ 空間であるから、`[L-0453]` より `Proj.IsM3(W)` が成り立つ。
  4. （主張 2）任意の $X_2 \in \{Y_0, \mathbb{R}, B\}$ と任意の部分集合 $F \subseteq W := Y_0 \times X_2$ をとる。主張 1 と `[L-0005]` より `Proj.IsM3(F)`。
     次に $C_{\mathrm{CP}}(F) = F$ を示す：
     - $X_2 = Y_0$ のとき：ステップ 1・2 と `[D-L3]` を $(Y_1, Y_2) = (Y_0, Y_0)$ に適用して直ちに $C_{\mathrm{CP}}(F) = F$。
     - $X_2 \in \{\mathbb{R}, B\}$ のとき：ステップ 2 の同相写像 $\varphi_{X_2} : X_2 \to Y(X_2, \emptyset, \{\emptyset\})$ から、直積写像 $H := \mathrm{id}_{Y_0} \times \varphi_{X_2} : Y_0 \times X_2 \to Y_0 \times Y(X_2, \emptyset, \{\emptyset\})$ は同相写像である（全単射であり、基本開矩形 $U_1 \times U_2$ と $U_1 \times \varphi_{X_2}(U_2)$ が相互に対応するため $H, H^{-1}$ ともに連続）。したがって制限写像 $H|_F : F \to H(F)$ は部分空間位相に関する同相写像である。ステップ 1・2 と `[D-L3]` を $(Y_1, Y_2) = (Y_0, Y(X_2, \emptyset, \{\emptyset\}))$ と部分集合 $H(F) \subseteq Y_0 \times Y(X_2, \emptyset, \{\emptyset\})$ に適用して $C_{\mathrm{CP}}(H(F)) = H(F)$ を得るので、`[D-L2]`(a) より $C_{\mathrm{CP}}(F) = F$。
     以上より `Proj.IsM3(F)` かつ $C_{\mathrm{CP}}(F) = F$ であるから、`[L-0281]`(1)（形式検証済み）より `Proj.IsM1(F)` かつ $K_H(F) = \emptyset$ を得る。`[L-0188]` の定義（$A_H(F) \subseteq F$ かつ $K_H(F) = F \setminus A_H(F)$）より $A_H(F) = F$。
  5. （主張 3）一般の直積空間 $A \times B$ において $(a, b) \in \mathrm{Iso}(A \times B) \iff a \in \mathrm{Iso}(A) \land b \in \mathrm{Iso}(B)$ である（$\{(a, b)\} \in \tau_{A \times B}$ ならある $U \in \tau_A, V \in \tau_B$ で $(a, b) \in U \times V \subseteq \{(a, b)\}$ ゆえ $U = \{a\} \in \tau_A, V = \{b\} \in \tau_B$；逆は $\{a\} \times \{b\} = \{(a, b)\} \in \tau_{A \times B}$）。`[L-0531]`(1) より $\mathrm{Iso}(Y_0) = \mathbb{Q} \times \{1\}$（可算無限）かつ $(0, 0) \in Y_0 \setminus \mathrm{Iso}(Y_0)$。
     - $X_2 = \mathbb{R}$：任意の $x \in \mathbb{R}$ と任意の $U \in \tau_{\mathbb{R}}$（$x \in U$）に対しある $\varepsilon > 0$ で $(x - \varepsilon, x + \varepsilon) \subseteq U$ となり $x + \varepsilon/2 \in U \setminus \{x\}$ ゆえ $\mathrm{Iso}(\mathbb{R}) = \emptyset$。したがって $\mathrm{Iso}(Y_0 \times \mathbb{R}) = \emptyset$。
     - $X_2 = B$：`[L-0015]` の定義より $v \neq 0$ の各 $\{(u, v)\}$ は開集合であり、各 $(x, 0)$ の任意の開近傍はある $T(x, r)$（$r > 0$）を含み $(x + r/2, 0) \in T(x, r) \setminus \{(x, 0)\}$ ゆえ $\mathrm{Iso}(B) = \{(u, v) \in \mathbb{R}^2 : v \neq 0\}$。したがって $\mathrm{Iso}(Y_0 \times B) = (\mathbb{Q} \times \{1\}) \times \{(u, v) \in \mathbb{R}^2 : v \neq 0\}$。$((0, 1), (0, 1)) \in \mathrm{Iso}(Y_0 \times B)$ かつ $((0, 0), (0, 0)) \notin \mathrm{Iso}(Y_0 \times B)$ ゆえ非空かつ真部分集合。
     - $X_2 = Y_0$：$\mathrm{Iso}(Y_0 \times Y_0) = (\mathbb{Q} \times \{1\}) \times (\mathbb{Q} \times \{1\})$。可算無限集合同士の直積は可算無限であり（`[標準: 可算無限集合同士の直積は可算無限]`）、$((0, 0), (0, 0)) \notin \mathrm{Iso}(Y_0 \times Y_0)$ ゆえ真部分集合。∎

## 目標の証明（または反例）
1. 任意の $X_2 \in \{Y_0, \mathbb{R}, B\}$ をとり $W := Y_0 \times X_2$ とおく。
2. `[D-L4]`(1)(2) を $F := W$ に適用すると、`Proj.IsM3(W)`、`Proj.IsM1(W)`、$C_{\mathrm{CP}}(W) = W$、$K_H(W) = \emptyset$、$A_H(W) = W$ を得る。
3. 任意の開集合 $V \in \tau_W$（とくに $V \subseteq \mathrm{Iso}(W)$ を満たすもの）について、正則閉部分空間 $R := \operatorname{cl}_W(V) \subseteq W$ に `[D-L4]`(2) を適用すると、`Proj.IsM3(R)`、$C_{\mathrm{CP}}(R) = R$、`Proj.IsM1(R)`、$K_H(R) = \emptyset$、および $A_H(R) = R$ が成り立つ。したがって主張 $(E_{\mathrm{RC}})$ は ZFC で **偽** である。
4. 任意の閉集合 $F \subseteq W$（さらには任意の部分集合 $F \subseteq W$）について、`[D-L4]`(2) より `Proj.IsM3(F)`、$C_{\mathrm{CP}}(F) = F$、`Proj.IsM1(F)`、$K_H(F) = \emptyset$、および $A_H(F) = F$ が成り立つ。したがって主張 $(E_{\mathrm{CL}})$ も ZFC で **偽** である。
5. **残った主張**：本草稿で完全に除外されたのは、第一可算 $T_3$ 空間 $X_1, X_2$ と (J1), (J2), (J3) を満たす $\mathcal{J}_1, \mathcal{J}_2$ に対する $Y(X_1, D_1, \mathcal{J}_1) \times Y(X_2, D_2, \mathcal{J}_2)$（とくに $Y_0 \times \mathbb{R}$・$Y_0 \times B$・$Y_0 \times Y_0$）の任意部分空間である。標的の否定（$Y_0 \times X_2$ の部分空間で $K_H(F) \neq \emptyset$ となるものが存在するか）のうち残る場合は存在しない。なお、非第一可算な基底空間 $X_i$ 上の $Y(X_i, D_i, \mathcal{J}_i)$ の積や、$Y_0$ の可算無限直積 $Y_0^{\mathbb{N}}$ の任意部分空間の $M_1$ 性については、本草稿では調べていない。∎

## 行き詰まった箇所（あれば）
なし（標的の反例存在主張 $(E_{\mathrm{RC}})$・$(E_{\mathrm{CL}})$ がともに偽であることを完全に証明した）。

## 探索の記録（短く）
1. 当初 `[L-0174]` の適用可否を確認したが、$\mathbb{R} \times \{0\}$ の連結性により $Y_0$ は $M_0$ 空間でなく適用できないと判明。
2. 次に $Y_0 \times Y_0$ の孤立点部分集合 $V = \{((p, 1), (q, 1)) : (p, q) \in S\}$ の閉包 $R = \operatorname{cl}(V)$ で非積な $S \subseteq \mathbb{Q}^2$（例：対角線 $q = p$、平行移動対角線列 $S = \bigcup_{n \ge 1}\{(p, p + 1/n) : p \in \mathbb{Q}\}$、単射グラフ）を試したが、どの例でも $z = ((a, 0), (b, 0)) \in R$ の基本近傍の閉包が削除集合 $N, N' \in \mathcal{N}_{\mathbb{Q}}$ に依存せず、CP 性を壊すことができなかった。
3. その理由を追ったところ、そもそも正則閉性 $R = \operatorname{cl}(V)$ すら不要であり、$W(X, N_0) \cap W(I_k, N') = W(I_k, N_0 \cup N') \subseteq W(I_k, N_0)$ という集合算の等式だけで任意の部分空間 $F \subseteq Y_1 \times Y_2$ の $C_{\mathrm{CP}}(F) = F$ が 10 行程度で従うことに気付き、本草稿の定理 `[D-L3]`・`[D-L4]` に至った。

## 形式化メモ
- 必要な Mathlib 概念：`TopologicalSpace`, `IsOpen`, `closure`, `interior`, `IsClosed`, `IsOpen.inter`, `closure_union`, `closure_empty`, `Homeomorph`, `TopologicalSpace.FirstCountableTopology`（または `IsCountablyGenerated (nhds x)`）, `T1Space`, `RegularSpace`, `T3Space`, `Classical.choice`, `Real.metricSpace`（または `Real.instMetricSpace`）, `Set.Countable`。
- 形式化のしやすさ：`[D-L1]`〜`[D-L3]` はすべて初等的な集合演算と開集合の閉包等式 `closure E ∩ O ⊆ closure (E ∩ O)`（Mathlib の `IsOpen.inter_closure` 付近と同型）のみで完結する。`[D-L3]` の副場合 B も `Finset.range K` 上の有限和閉包分配で短く書ける。
- 依存する既形式化補題：`[L-0002]`, `[L-0004]`, `[L-0005]`, `[L-0188]`, `[L-0281]` はすべて形式検証済み。`[D-L4]` の完全形式化には `[L-0015]`・`[L-0100]`・`[L-0453]`・`[L-0530]`・`[L-0531]` の形式化（あるいは `Y_0 × X_2` の $M_3$ 性の直接証明）が追加で必要になる。
- 注意点：Lean では `Y` を部分型 `{p : X × Bool // p.2 = false ∨ p.1 ∈ D}` あるいは直和型 `X ⊕ D` として定義すると、`0 ≠ 1` の場合分けが `Sum.inl` / `Sum.inr` のコンストラクタマッチに簡潔に落ちる。
