# 問題: すべての $M_3$ 空間（stratifiable 空間）は $M_1$ 空間か？

## 問題文

すべての $M_3$ 空間（stratifiable 空間）は $M_1$ 空間か？

### Strict Definitions (All spaces are assumed $T_1$ and regular, i.e., $T_3$)

- **閉包保存族（closure-preserving family）**: 集合族 $\mathcal{A}$ が、任意の部分族 $\mathcal{A}' \subseteq \mathcal{A}$ に対して $\overline{\bigcup \mathcal{A}'} = \bigcup \{\overline{A} : A \in \mathcal{A}'\}$ を満たすこと。
- **$M_1$ 空間**: $\sigma$-closure-preserving な開基（open base）を持つ $T_3$ 空間。
- **$M_2$ 空間**: $\sigma$-closure-preserving な準基（quasi-base）を持つ $T_3$ 空間。ここで $\mathcal{B}$ が準基とは、任意の $x \in X$ と開近傍 $U \ni x$ に対し、$x \in \operatorname{int}(B) \subseteq B \subseteq U$ を満たす $B \in \mathcal{B}$ が存在すること。
- **$M_3$ 空間（層状空間, stratifiable space）**: 各開集合 $U$ に開集合列 $\{U_n\}_{n \in \omega}$ を対応させ、(i) $U = \bigcup_n U_n = \bigcup_n \overline{U_n}$、(ii) $U \subseteq V \implies U_n \subseteq V_n$ を満たす $T_1$ 空間。

### 方針に関する注記

真偽はどちらもありうるので、証明と反例構成の両方の方針を試すこと。

## 出典

- Ceder 1961
- Borges 1966
- Gruenhage の survey

## 既知の結果

- $M_3 \implies M_2$ は Gruenhage と Junnila が独立に示した。
