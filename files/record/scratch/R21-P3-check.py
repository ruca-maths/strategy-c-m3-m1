# R21-P3: finite sanity check of D-L3 (V_s misses W_b) and D-L4 (approximation) of the draft.
# f depends only on (min(x_i,2))_{i<3}; D is truncated to 3 coordinates with entries <= E. Exact rationals.
import random, itertools
from fractions import Fraction as Q
random.seed(1)
E=9; H=Q(1,2)
th=lambda k:2-Q(1,2**k)
eta=lambda k:2-Q(1,2**(k+1))
D=sorted(itertools.product(range(E+1),repeat=3),key=lambda p:(sum(p),p))
nodes=[t for l in range(4) for t in itertools.product(range(4),repeat=l)]
DS={s:[p for p in D if p[:len(s)]==s] for s in nodes if len(s)<3}
z=lambda s:s+(0,)*(3-len(s))
def first(a,s,k,mode):
    # mode 'N': index of witness of N_s^k or None ; mode 'L': same for L_s^k
    for i,p in enumerate(DS[s]):
        v=a[p]
        if mode=='N':
            if v>eta(k): return i
            if v<=H: return None
        else:
            if v<H: return i
            if v>=eta(k): return None
    return None
def kappa(a,s,bar):
    k=0
    for i in range(len(s)):
        w=first(a,s[:i],k,'N' if bar else 'L')
        if (w is None) if bar else (w is not None): k+=1
    return k
vals=[Q(0),Q(2,5),H,Q(3,5),Q(1),Q(5,4),Q(3,2),Q(8,5),Q(7,4),Q(9,5),Q(15,8),Q(2),Q(11,5)]
cA=cB=0; jumps=0
for trial in range(6000):
    pool=random.sample(vals,random.choice([2,3,4]))
    if random.random()<.8: pool+= [v for v in vals if v<=1][-3:]
    val={c:random.choice(pool) for c in itertools.product(range(3),repeat=3)}
    if random.random()<.7:
        for c in val:
            if c[0]==0: val[c]=random.choice([Q(1),Q(3,5),Q(4,5)])
    f={p:val[tuple(min(x,2) for x in p)] for p in D}
    b=sorted(random.choice(range(4)) for _ in range(3))
    T=[s for s in nodes if all(s[i]<=b[i] for i in range(len(s)))]
    kb={s:kappa(f,s,True) for s in T}
    bad=[s for s in T if f[z(s)]>th(kb[s])]
    if not bad:
        e=Q(1,1000); g={p:(1-e)*v for p,v in f.items()}
        for s in T:
            if len(s)<3 and first(f,s,kb[s],'N') is None and all(H<f[p]<=eta(kb[s]) for p in DS[s]):
                cand=[p for p in DS[s] if any(p[i]>b[i] for i in range(3))]
                g[random.choice(cand)]=Q(0); jumps+=1
        for s in T:
            assert kappa(g,s,False)>=kb[s] and g[z(s)]<th(kappa(g,s,False)),(val,b,s)
        cA+=1
    else:
        s=random.choice(bad); W={z(s)}
        for i in range(len(s)):
            n=first(f,s[:i],kb[s[:i]],'N')
            if n is not None: W|=set(DS[s[:i]][:n+1])
        for _ in range(5):
            g={p:(f[p]+Q(random.randint(-9,9),10000) if p in W else random.choice(vals)) for p in D}
            assert g[z(s)]>=th(kappa(g,s,False)),(val,b,s)
        cB+=1
print("approximation cases",cA,"(far lows inserted:",jumps,") separation cases",cB,"no failure")
