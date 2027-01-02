import pathlib
src = pathlib.Path('record/scratch/R50/cands/C-R50-04.md').read_text(encoding='utf-8')
dst = src
dst = dst.replace(
    '（コンパクト開位相；$\\mathbb{P}$ 上で `[L-0030]`(1) および `[L-0047]`(2) により $C_k(\\mathbb{P}, \\mathbb{R}) = C_{\\mathcal{K}(\\mathbb{P})}(\\mathbb{P}, \\mathbb{R})$、基本開近傍は $B(f; K, \\varepsilon) := \\{g \\in E : \\forall x \\in K,\\ |g(x) - f(x)| < \\varepsilon\\}$）',
    '（コンパクト開位相；$\\mathbb{P}$ 上で `[L-0047]`(2) により $C_k(\\mathbb{P}, \\mathbb{R}) = C_{\\mathcal{K}(\\mathbb{P})}(\\mathbb{P}, \\mathbb{R})$、各 $f \\in E$ の基本開近傍系は $\\{B(f; K, \\varepsilon) : K \\in \\mathcal{K}(\\mathbb{P}),\\ \\varepsilon > 0\\}$、ただし $B(f; K, \\varepsilon) := \\{g \\in E : \\forall x \\in K,\\ |g(x) - f(x)| < \\varepsilon\\}$；非空 $K \\in \\mathcal{K}^*(\\mathbb{P})$ については `[L-0030]`(1) の $f + B(K, \\varepsilon)$ と一致）'
)
dst = dst.replace(
    '$K_b := \\prod_{i \\in \\mathbb{N}} \\{0, \\dots, b(i)\\}$（$b \\in \\mathbb{N}^{\\mathbb{N}}$）とおく。',
    '$K_b := \\prod_{i \\in \\mathbb{N}} \\{0, \\dots, b(i)\\}$（$b \\in \\mathbb{N}^{\\mathbb{N}}$）、$0^\\omega \\in \\mathbb{P}$ をすべての $i \\in \\mathbb{N}$ で $0^\\omega(i) = 0$ を満たす定数 $0$ 列、$\\mathcal{K}(\\mathbb{P})$ を $\\mathbb{P}$ のコンパクト部分集合全体、$\\mathcal{K}^*(\\mathbb{P}) := \\mathcal{K}(\\mathbb{P}) \\setminus \\{\\emptyset\\}$ とおく。'
)
dst = dst.replace(
    "また任意の $c > 0$ と $C' \\subseteq C_{\\mathrm{cw}}$ が $f \\in C' \\iff cf \\in C'$ を満たすとき、",
    "また任意の $c > 0$ と部分集合 $C' \\subseteq C_{\\mathrm{cw}}$ が $\\forall f \\in C_{\\mathrm{cw}},\\ (f \\in C' \\iff cf \\in C')$ を満たすとき（$c > 0$ より $f \\in C_{\\mathrm{cw}} \\iff cf \\in C_{\\mathrm{cw}}$ ゆえ $\\forall f \\in E,\\ (f \\in C' \\iff cf \\in C')$ と同値）、"
)
dst = dst.replace(
    "1. （1 の証明）$\\mathbb{P}$ 上の単元集合 $\\{z\\}$ はコンパクトであり、`[L-0030]`(1) の基本開近傍基 $\\{f + B(K, \\varepsilon) : K \\in \\mathcal{K}^*(\\mathbb{P}), \\varepsilon > 0\\}$ で $K = \\{z\\}$ をとれば、任意の $f \\in E$ と $\\varepsilon > 0$ に対し $g \\in f + B(\\{z\\}, \\varepsilon) \\implies |g(z) - f(z)| < \\varepsilon$ となるため、$f \\mapsto f(z)$ は $E$ 上連続である。また任意の $x \\in \\mathbb{P}$ で $0^\\omega \\le x$、さらに $x \\in K_b$ なら $x \\le b$ であるため、$f \\in C_{\\mathrm{cw}}$ の定義より $f(0^\\omega) \\le f(x) \\le f(b)$ が成り立つ。",
    "1. （1 の証明）任意の $z \\in \\mathbb{P}$ に対する単元集合 $\\{z\\}$ は非空コンパクト（$\\{z\\} \\in \\mathcal{K}^*(\\mathbb{P})$）であり、`[L-0030]`(1) より任意の $f \\in E$ と $\\varepsilon > 0$ に対し $f + B(\\{z\\}, \\varepsilon)$ は $f$ の $\\tau_k$-開近傍をなし、$g \\in f + B(\\{z\\}, \\varepsilon) \\implies |g(z) - f(z)| < \\varepsilon$ が成り立つため、評価写像 $f \\mapsto f(z)$ は $E$ 上連続である。また任意の $x \\in \\mathbb{P}$ に対しすべての $i \\in \\mathbb{N}$ で $0^\\omega(i) = 0 \\le x(i)$ ゆえ $0^\\omega \\le x$ であり、さらに $x \\in K_b$ ならすべての $i \\in \\mathbb{N}$ で $x(i) \\le b(i)$ ゆえ $x \\le b$ であるから、$f \\in C_{\\mathrm{cw}}$ の定義より $f(0^\\omega) \\le f(x) \\le f(b)$（とくに全 $x \\in \\mathbb{P}$ で $f(0^\\omega) \\le f(x)$）が成り立つ。"
)
dst = dst.replace(
    "連続関数 $t \\mapsto (1 - \\eta)t$ と $t \\mapsto \\max(0, t - 2)$ の正結合ゆえ連続かつ凸である。",
    "$t \\mapsto (1 - \\eta)t$ はアフィン関数ゆえ連続かつ凸であり、$t \\mapsto \\max(0, t - 2)$ は 2 つのアフィン関数 $t \\mapsto 0$ と $t \\mapsto t - 2$ の最大値ゆえ連続かつ凸である。$\\eta \\in (0, 1/2)$ より $6\\eta > 0$ であるから、その正結合 $\\tilde{\\phi}_\\eta(t) = (1 - \\eta)t + 6\\eta \\max(0, t - 2)$ も連続かつ凸である。"
)
dst = dst.replace(
    "次に $c > 0$ と $f \\in C' \\iff cf \\in C'$ を仮定すると、$m_c : C' \\to C'$ は逆写像 $m_{c^{-1}} : C' \\to C'$ を持つ全単射である。任意の $f \\in C', K \\in \\mathcal{K}(\\mathbb{P}), \\varepsilon > 0$ に対し、$g \\in C'$ について $(\\forall x \\in K, |g(x) - f(x)| < \\varepsilon) \\iff (\\forall x \\in K, |cg(x) - cf(x)| < c\\varepsilon)$ が成り立つため $m_c(B(f; K, \\varepsilon) \\cap C') = B(cf; K, c\\varepsilon) \\cap C'$ であり、`[L-0047]`(2)（$\\mathbb{P}$ 上の基本開近傍系）より $m_c$ と $m_{c^{-1}}$ はともに連続、すなわち $m_c$ は自己同相写像である。（なお $K = \\emptyset$ でも両辺とも $C'$ となり成立。）",
    "次に $c > 0$ と $C' \\subseteq C_{\\mathrm{cw}}$ が $\\forall f \\in C_{\\mathrm{cw}},\\ (f \\in C' \\iff cf \\in C')$ を満たすと仮定する。任意の $h \\in C'$ に対し $h \\in C_{\\mathrm{cw}}$ と $c^{-1} > 0$ より $c^{-1}h \\in C_{\\mathrm{cw}}$ であり、$c(c^{-1}h) = h \\in C'$ と仮定から $c^{-1}h \\in C'$ となるため $m_{c^{-1}} : C' \\to C'$ が well-defined であり、$m_c : C' \\to C'$ は逆写像 $m_{c^{-1}}$ を持つ全単射である。任意の $f \\in C', K \\in \\mathcal{K}(\\mathbb{P}), \\varepsilon > 0$ および任意の $h \\in C'$ に対し $h \\in m_c(B(f; K, \\varepsilon) \\cap C') \\iff c^{-1}h \\in B(f; K, \\varepsilon) \\iff (\\forall x \\in K,\\ |c^{-1}h(x) - f(x)| < \\varepsilon) \\iff (\\forall x \\in K,\\ |h(x) - cf(x)| < c\\varepsilon) \\iff h \\in B(cf; K, c\\varepsilon) \\cap C'$ が成り立つ（$K = \\emptyset$ の場合も両辺とも $C'$ となり成立）。`[L-0047]`(2) より $\\{B(h; K, \\delta) \\cap C' : K \\in \\mathcal{K}(\\mathbb{P}),\\ \\delta > 0\\}$ は部分空間 $C'$（$E$ からの部分空間位相と $\\tau_{\\mathrm{cw}}$ からの部分空間位相は一致）の基本開近傍系であり、任意の $h \\in C', K \\in \\mathcal{K}(\\mathbb{P}), \\delta > 0$ に対し $m_c^{-1}(B(h; K, \\delta) \\cap C') = B(c^{-1}h; K, c^{-1}\\delta) \\cap C'$ および $m_{c^{-1}}^{-1}(B(h; K, \\delta) \\cap C') = B(ch; K, c\\delta) \\cap C'$ がともに $C'$ の開近傍となるため、$m_c$ と $m_{c^{-1}}$ はともに連続、すなわち $m_c$ は自己同相写像である。"
)
assert dst != src
assert dst.count('0^\\omega') > src.count('0^\\omega')
pathlib.Path('record/scratch/R50/cands/C-R50-04r.md').write_text(dst, encoding='utf-8', newline='\n')
print('Wrote C-R50-04r.md', len(dst))