# R28-P4: random sanity checks for the bow-tie (P*) construction (D-L5).
# Not a proof; checks the elementary inequalities used in D-L5 on random samples.
import random
from fractions import Fraction as Fr

def in_T(x, r, u, v):
    # T(x,r) = {(x,0)} U {(u,v): |u-x|<r, |v|<r|u-x|}
    if u == x and v == 0: return True
    return abs(u-x) < r and abs(v) < r*abs(u-x)

def in_B(x, p, q, k, u, v):
    # B(x,I,k) with I=(p,q)
    if not (p < u < q): return False
    if v == 0: return True
    return abs(v) < Fr(1,k)*min(abs(u-x), u-p, q-u)

random.seed(1)
bad = 0
for trial in range(20000):
    j = random.randint(0, 8)
    d = Fr(1, 2**(j+3))
    i = random.randint(-50, 50)
    p, q = i*d, (i+2)*d
    x = p + (q-p)*Fr(random.randint(1, 999), 1000)
    k = 2**j
    r = Fr(1, 2**j)
    # points of U
    u = p + (q-p)*Fr(random.randint(1, 999), 1000)
    m = min(abs(u-x), u-p, q-u)
    v = m*Fr(1,k)*Fr(random.randint(-999, 999), 1000)
    if in_B(x,p,q,k,u,v) and not in_T(x,r,u,v): bad += 1
    # boundary axis points [p,q]x{0}
    z = p + (q-p)*Fr(random.randint(0, 1000), 1000)
    if not in_T(x, r, z, 0): bad += 1
print("U or cl-axis outside T(x,2^-j):", bad)

# separation check: (z,0) notin E, |x-z|>=r for (x,0) in E, m with 2^-m<=r/2:
bad2 = 0
for trial in range(20000):
    r = Fr(random.randint(1, 1000), 1000)
    m = 0
    while Fr(1, 2**m) > r/2: m += 1
    z = Fr(0)
    x = (r + Fr(random.randint(0, 1000), 1000)) * random.choice([-1, 1])
    # random point of T(x,2^-m)
    s = Fr(1, 2**m)
    u = x + s*Fr(random.randint(-999, 999), 1000)
    v = s*abs(u-x)*Fr(random.randint(-999, 999), 1000)
    if in_T(z, r/2, u, v): bad2 += 1
print("T(x,2^-m) meets T(z,r/2):", bad2)
