# R40-P3: sanity check for Example B (alpha(y)(i)=max(0,y(i)-1)).
# For z = t ^ 0^L ^ N ^ 0^omega with N > max(t) + b(|t|+L), check that every
# alpha^n(z) either has coordinate |t|+L > b(|t|+L) (so lies outside K_b) or
# lies in the cylinder [0^L].  Finite truncation of length |t|+L+3.
import random
def alpha(y): return [max(0,v-1) for v in y]
random.seed(1)
bad=0
for trial in range(3000):
    m=random.randint(0,4); L=random.randint(1,4)
    t=[random.randint(0,6) for _ in range(m)]
    b=[random.randint(0,8) for _ in range(m+L+3)]
    N=(max(t) if t else 0)+b[m+L]+1+random.randint(0,3)
    z=t+[0]*L+[N]+[0,0]
    y=z[:]
    for n in range(N+10):
        outside = y[m+L]>b[m+L]
        inzero = all(v==0 for v in y[:L])
        if not (outside or inzero): bad+=1; break
        y=alpha(y)
print("violations:",bad)
