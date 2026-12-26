# R27-P2: pointwise check of the case analysis (step D-L3, 24-type) with V decided by collision.
# For random small-integer values (ties frequent) with |f(q)|>=|f(k)|, |p(q)|>=|p(k)|,
# f(q)!=0, u_f(q)>0, check u_g(q) < u_f(q), where k in V iff q is collision type
# (or k in V arbitrarily when allowed: other q' in the same fibre may force k in V).
import random
def c(a,v): return max(-abs(a),min(abs(a),v))
def sgn(x): return (x>0)-(x<0)
def g1(a,b,t,scaled): return (1-t)*a if scaled else a+t*c(a,b-a)
bad=0; n=0
random.seed(1)
for _ in range(400000):
    fq,fk,pq,pk=[random.randint(-4,4) for _ in range(4)]
    if abs(fq)<abs(fk) or abs(pq)<abs(pk): continue
    uq=abs(fq-pq)
    if fq==0 or uq==0: continue
    coll = fq*pq<0 and abs(fq)==abs(fk) and fk*pk>0 and abs(pk)>=abs(fk)
    for kinV in ([True] if coll else [False,True]):
        # t satisfying (s4)
        t=0.5
        if abs(fq)>abs(fk): t=min(t,(abs(fq)-abs(fk))/(abs(fq)+abs(fk)))
        t*=random.choice([1,0.5,0.01])
        a=g1(fq,pq,t,False); b=g1(fk,pk,t,kinV)
        g=sgn(fq)*max(abs(a),abs(b))
        n+=1
        if not abs(g-pq)<uq-1e-12:
            bad+=1
            if bad<5: print("FAIL",fq,fk,pq,pk,kinV,t,g)
print("checked",n,"failures",bad)
