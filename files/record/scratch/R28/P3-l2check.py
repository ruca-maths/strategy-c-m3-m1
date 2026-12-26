# R28-P3: D-L4 の ell^2 の例の数値確認（有限次元への切り詰め、N 座標）
# q = 3 e_0, p_i = q + (1+1/i) e_i (i>=1), V = 開単位球, B_i = {p_i}
# 確かめること: (a) |p_i - p_j| >= sqrt(2) (i != j), (b) |q - p_i| = 1+1/i > 1,
# (c) y_i = q + (2/i) e_i は |y_i - p_i| < 1 (i>=2) かつ |y_i - q| = 2/i -> 0
from fractions import Fraction as Fr
N = 60
def vec(d):
    v = [Fr(0)]*(N+1)
    for k, x in d.items(): v[k] += x
    return v
def sq(u, w): return sum((a-b)**2 for a, b in zip(u, w))
q = vec({0: Fr(3)})
p = {i: vec({0: Fr(3), i: 1+Fr(1, i)}) for i in range(1, N+1)}
ok = True
for i in range(1, N+1):
    for j in range(i+1, N+1):
        if sq(p[i], p[j]) < 2: ok = False
    if not sq(q, p[i]) == (1+Fr(1, i))**2 or not sq(q, p[i]) > 1: ok = False
    if i >= 2:
        y = vec({0: Fr(3), i: Fr(2, i)})
        if not sq(y, p[i]) < 1: ok = False
        if sq(y, q) != Fr(4, i*i): ok = False
print("all checks passed:", ok)
