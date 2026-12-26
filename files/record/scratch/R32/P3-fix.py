import io,re
p='record/calls/1248-12-P3.md'
s=io.open(p,encoding='utf-8').read()
def cut(a,b,new):
    global s
    i=s.index(a); j=s.index(b)
    s=s[:i]+new+s[j:]
cut('  6. $\\tau$ は $T_1$（D-L1(g)', '## '.strip()+'# D-L4',
'''  6. $\\tau$ は $T_1$（D-L1(g)、$g_l(y)$ は開）で、開閉集合の開基をもつ。(R-a) では準開基が補集合で閉じている。(R-b) では開基の元が閉であることを示す。$E$ は開閉である（$E$ の点には $g_r\\cap E$、外の点には $g_r-E$ の形の近傍がある）。$g_\\ell(x)$ は閉である。実際、$z\\notin g_\\ell(x)$ なら、ある座標 $k$ で $z_k$ が $g_\\ell(x)$ の第 $k$ 区間（順序区間 $[c,ca)$）に入らない。(A1)(iv) より $[z_k,z_kb)$ は $b$ が大きければこの区間と素なので、大きい $l$ で $g_l(z)\\cap g_\\ell(x)=\\emptyset$。よって $g_\\ell(x)\\cap E$、$g_\\ell(x)-E$ は閉。
  7. 第二可算な正則 $T_1$ 空間は距離化可能 [標準: Urysohn の距離化定理]。$H_{m_3}$ 類は可算個で、D-L1(h) より $Y$ を覆う。∎

''')
cut('     証明: $w$ を交点、$i_c\\le i_t$', '     したがって、$g_q(c)\\subset g_q(t)\\subset A$',
'''     証明: $w$ を交点とする。$c,t$ は対称なので $i_c\\le i_t$ としてよい。固定座標 $k\\le q$ で $t_k\\ne c_k$ とする。順序区間 $[c_k,c_k(q+i_c))$ と $[t_k,t_k(q+i_t))$ が $w_k$ を共有するので、一方の左端が他方の内部にある。$c_k\\in(t_k,t_k(q+i_t))$ なら (A1)(iii)(v) より $i_c\\ge(c_k\\text{ の番号})>q+i_t>i_t$ となり矛盾。よって $t_k\\in(c_k,c_k(q+i_c))$。区間座標 $q+r$（$r\\le i_c$）では、$J_r(t)$ と $J_r(c)$ が $w_{q+r}$ を共有し、(i)($i_c=i_t$)または (ii)($i_c<i_t$)より $J_r(t)\\subset J_r(c)$。よって $t\\in g_q(c)$ で、D-L1(a) より $g_q(t)\\subset g_q(c)$。∎
''')
s=s.replace("- (iv) $b\\ge a$ なら $[c,cb)\\subset[c,ca)$ で、$b\\to\\infty$ で $c$ に縮む。",
"- (iv) $[c,ca)=\\{q\\in Q: c\\le q<ca\\}$ は順序区間で、$b\\ge a$ なら $[c,cb)\\subset[c,ca)$、$b\\to\\infty$ で $cb\\to c$。")
s=s.replace("D-L3 段 6 は、段 7 の直接の証明を使えば足りる（段 6 の括弧内の議論は不要）。","D-L3 段 6 は (R-b) の読みにだけ要る。")
s=s.replace("$T_1$ は D-L3 段 6。","$T_1$ は D-L1(g) と $g_l(y)$ が開であることから出る。")
io.open(p,'w',encoding='utf-8',newline='\n').write(s)
