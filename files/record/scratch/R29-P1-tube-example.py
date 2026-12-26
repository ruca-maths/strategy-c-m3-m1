# R29-P1 D-L4 sanity check (finite truncation; not a proof).
# Y = (R x {0}) u I,  I = {(a/2^k, 2^-k): a in Z, k>=1}.  M = R x {0}.
# G(F,n) = {y : d(y,F) < 2^-n}.  T_nu(B) = {i in I : d(i,B) < 2^-nu(i)}.
# nu1(i) = least n with 2^-n <= d(i,M)  -> tube should be empty.
# nu2(i) = least n with 4^-n <= d(i,M)  -> every b in M approached by tube points.
import math, random
def nu1(h):  # h = d(i,M) = 2^-k
    n = 0
    while 2.0**-n > h: n += 1
    return n
def nu2(h):
    n = 0
    while 4.0**-n > h: n += 1
    return n
K = 10
pts = [(a/2**k, 2.0**-k, k) for k in range(1, K+1) for a in range(-2**k, 2*2**k+1)]
random.seed(1)
# B: random finite subsets of M within [0,1] (closed); check tube for nu1 is empty
bad = 0
for trial in range(50):
    B = [random.random() for _ in range(5)]
    for (x, h, k) in pts:
        dB = min(math.hypot(x-b, h) for b in B)
        if dB < 2.0**-nu1(h): bad += 1
print("nu1: tube points found (expected 0):", bad)
# nu2: for random b, find tube points of {b} at each level k>=2 within distance < 2^-(k-1)
ok = True
for trial in range(50):
    b = random.random()
    for k in range(2, K+1):
        a = round(b*2**k); x = a/2**k; h = 2.0**-k
        d = math.hypot(x-b, h)
        if not (d < 2.0**-nu2(h)): ok = False
print("nu2: covering at every level k>=2 (expected True):", ok)
