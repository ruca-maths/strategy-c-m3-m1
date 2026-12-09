# Lemma Verification Input (mode: lemma)

- provisional_id: C-R11-15
- mode: lemma

## Statement
`(Z, τ_Z), (Y, τ_Y)` を位相空間、`f : Z → Y` を閉連続全射とする（とくに閉商空間への商写像を含む）。このとき次が成り立つ：
1. （閉連続全射の閉包公式と飽和核）：任意の `A ⊆ Z` に対し `cl_Y(f(A)) = f(cl_Z(A))`、任意の `B ⊆ Y` に対し `cl_Y(B) = f(cl_Z(f^{-1}(B)))`。また任意の `U ∈ τ_Z` に対し飽和核 `f^#(U) := Y ∖ f(Z ∖ U) = {y ∈ Y : f^{-1}({y}) ⊆ U}` は `τ_Y` に属し、`U₁ ⊆ U₂ ⇒ f^#(U₁) ⊆ f^#(U₂)` および `f^{-1}(f^#(U)) ⊆ U` を満たす。
2. （単調正規＋`σ`-CP 閉ネットワーク `⇒ M₃`）：`(Y, τ_Y)` が `T₁` 空間・単調正規（分離写像 `H_Y` を持つ）・`σ`-CP 閉ネットワーク `ℳ = ⋃_{n ∈ ℕ} ℳ_n` を持つならば、`(Y, τ_Y)` は `M₃` 空間（`Proj.IsM3(Y)`）である。
3. （`M₃` 空間の一般閉連続像の `M₃` 保存）：`Proj.IsM3(Z)` ならば `(Y, τ_Y)` は `Proj.IsM3(Y)`（とくに `[L-0002]` より `T₃` かつ `[L-0025]` よりパラコンパクト）である。

## Hypotheses
- `f : (Z, τ_Z) → (Y, τ_Y)` は閉連続全射である（(2) は一般の `T₁`・単調正規・`σ`-CP 閉ネットワーク空間 `(Y, τ_Y)` についての主張、(3) では `Proj.IsM3(Z)` を仮定する）。

## Unverified Premises Declared by Candidate
- 選択公理（`Classical.choice`：`[L-0013]`, `[L-0025]`, `[L-0035]` を経由）

## Depends On (Public Statements Only)
### L-0002 (formal_status: 形式検証済み)
**Statement**: 任意の位相空間 $(X, \tau)$ が $M_3$ 空間（すなわち $T_1$ 空間であり、かつ各開集合 $U \in \tau$ に開集合列 $\{S(U, n)\}_{n \in \mathbb{N}} \in \tau^{\mathbb{N}}$ を対応させる写像 $S$ で、(i) $U = \bigcup_{n \in \mathbb{N}} S(U, n) = \bigcup_{n \in \mathbb{N}} \overline{S(U, n)}$、(ii) $U \subseteq V \implies \forall n \in \mathbb{N},\ S(U, n) \subseteq S(V, n)$ を満たすものが存在する）であるならば、$(X, \tau)$ は $T_3$ 空間（すなわち $T_1$ 空間かつ正則空間）である。
**Hypotheses**:
- $(X, \tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。

### L-0013 (formal_status: 検証済み)
**Statement**: 任意の $M_3$ 空間 $(X, \tau)$ は完全正規（すべての開集合が $F_\sigma$ 集合、すなわち閉集合の可算和であり、かつ正規空間）であり、さらに単調正規である。すなわち、互いに素な閉集合の組 $(A, B)$ に開集合 $H(A, B) \in \tau$ を割り当てる写像が存在して、(i) $A \subseteq H(A, B) \subseteq \overline{H(A, B)} \subseteq X \setminus B$、(ii) 閉集合の組 $(A, B), (A', B')$ が $A \cap B = \emptyset$, $A' \cap B' = \emptyset$, $A \subseteq A'$, $B' \subseteq B$ を満たせば $H(A, B) \subseteq H(A', B')$ が成り立つ。
**Hypotheses**:
- $(X, \tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。

### L-0025 (formal_status: 未着手)
**Statement**: 任意の $M_3$ 空間 $(X, \tau)$ について次が成り立つ：(a)（パラコンパクト性）任意の開被覆 $\mathcal{W} \subseteq \tau$（$\bigcup \mathcal{W} = X$）は、局所有限な開精密化 $\mathcal{O} \subseteq \tau$（$\bigcup \mathcal{O} = X$、各 $O \in \mathcal{O}$ に対しある $W \in \mathcal{W}$ で $O \subseteq W$、かつ任意の $z \in X$ に対し有限個の $O \in \mathcal{O}$ としか交わらない開近傍 $Q_z \in \tau$ が存在）を持つ；(b)（局所有限開拡大）添字付けられた局所有限な部分集合族 $\{D_\alpha : \alpha \in A\}$（任意の $z \in X$ に対し $\{\alpha \in A : P_z \cap D_\alpha \neq \emptyset\}$ が有限となる開近傍 $P_z \in \tau$ が存在）に対し、局所有限な開集合族 $\{W_\alpha : \alpha \in A\}$ であってすべての $\alpha \in A$ で $D_\alpha \subseteq W_\alpha$ を満たすものが存在する。
**Hypotheses**:
- $(X, \tau)$ は $M_3$ 空間（SPEC.md §2.6 / Proj.IsM3）である。

### L-0035 (formal_status: 未着手)
**Statement**: 任意の $M_3$ 空間 $(X, \tau)$（`Proj.IsM3`）は $\sigma$-離散な閉ネットワーク $\mathcal{N} = \bigcup_{r \in \mathbb{N}} \mathcal{N}_r$ を持つ。すなわち、各 $r \in \mathbb{N}$ に対して $\mathcal{N}_r$ は離散な閉集合族（各 $D \in \mathcal{N}_r$ は閉集合であり、任意の $z \in X$ に対し $\{D \in \mathcal{N}_r : O_z \cap D \neq \emptyset\}$ の濃度が $\le 1$ となる開近傍 $O_z \in \tau$ が存在する）であり、かつ任意の $p \in X$ と任意の開集合 $U \in \tau$（$p \in U$）に対してある $r \in \mathbb{N}$ と $D \in \mathcal{N}_r$ が存在して $p \in D \subseteq U$ を満たす。
**Hypotheses**:
- $(X, \tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）である。

## Proof
1. （(1) の証明）：閉商空間への商写像 `q : Z → Z / M`（より一般に飽和閉集合の補集合が飽和開集合となる閉同値関係の商写像）は定義より閉連続全射である。一般の閉連続全射 `f : Z → Y` と任意の `A ⊆ Z` に対し、`f` の閉性より `f(cl_Z(A))` は `f(A)` を含む閉集合ゆえ `cl_Y(f(A)) ⊆ f(cl_Z(A))`、連続性より `f^{-1}(cl_Y(f(A)))` は `A` を含む閉集合ゆえ `cl_Z(A) ⊆ f^{-1}(cl_Y(f(A)))` すなわち `f(cl_Z(A)) ⊆ cl_Y(f(A))`。全射性より `A := f^{-1}(B)` に適用すれば `cl_Y(B) = f(cl_Z(f^{-1}(B)))` を得る。`U ∈ τ_Z` に対し `Z ∖ U` は閉、よって `f(Z ∖ U)` は閉ゆえ `f^#(U) = Y ∖ f(Z ∖ U) ∈ τ_Y` であり、`y ∈ f^#(U) ⇔ f^{-1}({y}) ⊆ U` より単調性と `f^{-1}(f^#(U)) ⊆ U` が従う。
2. （(2) の証明）：各 `W ∈ τ_Y` と `n ∈ ℕ` に対し `ℳ_n(W) := {M ∈ ℳ_n : M ⊆ W}` とおき `S_Y(W, n) := ⋃_{M ∈ ℳ_n(W)} H_Y(M, Y ∖ W) ∈ τ_Y` と定める（`ℳ_n(W) = ∅` なら `∅`、`W = Y` なら `Y ∖ W = ∅` と対をなす）。`W₁ ⊆ W₂` なら `H_Y` の単調性より `S_Y(W₁, n) ⊆ S_Y(W₂, n)`。各 `M ∈ ℳ_n(W)` で `H_Y(M, Y ∖ W) ⊆ W` より `S_Y(W, n) ⊆ W`、逆にネットワーク性より任意の `y ∈ W` で `y ∈ M ⊆ W`（`M ∈ ℳ_n(W)`）がとれ `y ∈ S_Y(W, n)` ゆえ `W = ⋃_{n ∈ ℕ} S_Y(W, n)`。さらに `M_{W, n} := ⋃_{M ∈ ℳ_n(W)} M` は `ℳ_n` の CP 閉性より `W` に含まれる閉集合であり、`S_Y(W, n) ⊆ H_Y(M_{W, n}, Y ∖ W)` より `cl_Y(S_Y(W, n)) ⊆ cl_Y(H_Y(M_{W, n}, Y ∖ W)) ⊆ W` を得る。よって `Proj.IsM3(Y)` である。
3. （(3) の証明）：`Proj.IsM3(Z)` とする。`Z = ∅` なら全射性より `Y = ∅` であり空に `Proj.IsM3(Y)`、`[L-0002]` より `T₃`、`[L-0025]` よりパラコンパクトである。以下 `Z ≠ ∅` とする。任意の `y ∈ Y` に `z ∈ f^{-1}({y})` をとれば `{z}` 閉より `{y} = f({z})` も閉ゆえ `Y` は `T₁` である。`[L-0013]` より `Z` の単調正規分離写像 `H_Z` をとり、互いに素な閉対 `(A, B)`（`A, B ⊆ Y`）に対し `H_Y(A, B) := f^#(H_Z(f^{-1}(A), f^{-1}(B))) ∈ τ_Y` と定めれば、`A ⊆ H_Y(A, B)`、`cl_Y(H_Y(A, B)) = f(cl_Z(f^{-1}(H_Y(A, B)))) ⊆ f(cl_Z(H_Z(f^{-1}(A), f^{-1}(B)))) ⊆ f(Z ∖ f^{-1}(B)) = Y ∖ B`、および単調性が成り立つ。続いて `[L-0035]` より `Z` の `σ`-離散閉ネットワーク `𝒩 = ⋃_{n ∈ ℕ} 𝒩_n` をとり `ℳ_n := {f(D) : D ∈ 𝒩_n}` とおくと、各 `f(D)` は閉集合、任意部分族 `ℳ' ⊆ ℳ_n` と `𝒩' := {D ∈ 𝒩_n : f(D) ∈ ℳ'}` に対し離散閉族 `𝒩_n` の CP 性および (1) より `cl_Y(⋃ ℳ') = f(cl_Z(⋃ 𝒩')) = f(⋃ 𝒩') = ⋃ ℳ' = ⋃_{M ∈ ℳ'} cl_Y(M)` となり、かつネットワーク性も `f^{-1}(W)` で成立する。よって (2) より `Proj.IsM3(Y)`、さらに `[L-0002]` より `T₃` かつ `[L-0025]` よりパラコンパクトである。
