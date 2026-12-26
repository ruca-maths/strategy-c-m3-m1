# R26-P3: pointwise algebra check for the construction g1, g (D-L2).
# Random test (not a proof): fiber point q, base point k=h(q).
import random
def c(a,v): return max(-abs(a),min(abs(a),v))
def sgn(x): return (x>0)-(x<0)
def g1(f,p,s,shrink): return (1-s)*f if shrink else f+s*c(f,p-f)
random.seed(1)
bad=0;N=200000
for _ in range(N):
    r=lambda: random.choice([0.0,random.uniform(-2,2),random.choice([-1,1])*random.choice([0.5,1.0])])
    fk,pk=r(),r()
    fq=sgn(r() or 1)*abs(fk)*random.choice([1,1,1+random.random()])
    pq=random.choice([-1,1])*abs(pk)*random.choice([1,1+random.random()])
    s=random.uniform(0,0.5)*random.choice([1,1e-3])
    shrink_k=random.random()<0.5
    G1k=g1(fk,pk,s,shrink_k); G1q=g1(fq,pq,s,False)
    m=abs(G1k); phi=max(0,m-abs(G1q)); gq=G1q+sgn(fq)*phi
    # checks
    if abs(gq)<abs(G1k)-1e-12: bad+=1;print('F_h fail',fk,pk,fq,pq,s,shrink_k)
    if abs(gq-fq)>3*s*abs(fq)+1e-12: bad+=1;print('close fail',fk,pk,fq,pq,s)
    uf=abs(fq-pq); ug=abs(gq-pq)
    if fq!=0 and uf>0:
        prob=(fq*pq<0 and abs(fq)==abs(fk) and fk*pk>0 and abs(pk)>=abs(fk))
        small = abs(fq)==abs(fk) or s<=(abs(fq)-abs(fk))/(abs(fq)+abs(fk))
        if small and (shrink_k or not prob) and not ug<uf-1e-15:
            bad+=1;print('decrease fail',fk,pk,fq,pq,s,shrink_k,uf,ug)
print('cases',N,'failures',bad)
