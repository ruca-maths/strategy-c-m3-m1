import pathlib
src = pathlib.Path('record/scratch/R50/cands/C-R50-05.md').read_text(encoding='utf-8')
dst = src
# Issue 0: N_s^k definition i < n -> i <= n, and (F1) clarification
old_n = r"N_s^k := \{f \in C' : \exists n \in \mathbb{N},\ f(y_n^s) > \eta_k \ \land\ \forall i < n,\ f(y_i^s) < 3\}"
new_n = r"N_s^k := \{f \in C' : \exists n \in \mathbb{N},\ f(y_n^s) > \eta_k \ \land\ \forall i \le n,\ f(y_i^s) < 3\}"
assert old_n in dst, "old_n not found"
dst = dst.replace(old_n, new_n, 1)

old_f1 = r"$N_s^k$ も同様。"
new_f1 = r"$N_s^k$ の第 $n$ 項も $\{f \in C' : f(y_n^s) > \eta_k\} \cap \bigcap_{i \le n} \{f \in C' : f(y_i^s) < 3\}$（$n = 0$ のときは $\{f \in C' : \eta_k < f(y_0^s) < 3\}$）として有限交わりで開集合であり、その可算和 $N_s^k$ は開集合である。"
assert old_f1 in dst, "old_f1 not found"
dst = dst.replace(old_f1, new_f1, 1)

# Issue 1: step 6 third bullet
old_s6 = r"もしある $i \in \mathbb{N}$ で $f(y_i^{x|_n}) > \eta_{k_n}$ が成り立てば、その最小の $i$ について $y_j^{x|_n} \in [x|_n] \subseteq [x|_{n_0}]$（$j < i$）で $f(y_j^{x|_n}) < 3$ となるため $f \in N_{x|_n}^{k_n}$ となり矛盾する。"
new_s6 = r"もしある $i \in \mathbb{N}$ で $f(y_i^{x|_n}) > \eta_{k_n}$ が成り立てば、すべての $j \le i$ について $y_j^{x|_n} \in D_{x|_n} \subseteq [x|_n] \subseteq [x|_{n_0}]$ より $f(y_j^{x|_n}) < 3$ となるため $i$ が $f \in N_{x|_n}^{k_n}$ を証し矛盾する。"
assert old_s6 in dst, "old_s6 not found"
dst = dst.replace(old_s6, new_s6, 1)

# Issue 2: step 7 (α) and (β)
old_a = r"仮にある $r < n_s$ で $f(y_r^s) > \eta_{j_s}$ なら、$n_s$ の最小性より全 $i < r$ で $f(y_i^s) < 3$ となり $r$ が $f \in N_s^{j_s}$ を証して矛盾"
new_a = r"仮にある $r < n_s$ で $f(y_r^s) > \eta_{j_s}$ なら、$n_s$ の最小性より全 $i \le r$（$i \le r < n_s$）で $f(y_i^s) < 3$ となり $r$ が $f \in N_s^{j_s}$ を証して矛盾"
assert old_a in dst, "old_a not found"
dst = dst.replace(old_a, new_a, 1)

old_b = r"仮にある $r$ で $f(y_r^s) > \eta_{j_s}$ なら全 $i < r$ で $f(y_i^s) < 3$ ゆえ $f \in N_s^{j_s}$ で矛盾"
new_b = r"仮にある $r \in \mathbb{N}$ で $f(y_r^s) > \eta_{j_s}$ なら全 $i \le r$ で $f(y_i^s) < 3$ ゆえ $r$ が $f \in N_s^{j_s}$ を証して矛盾"
assert old_b in dst, "old_b not found"
dst = dst.replace(old_b, new_b, 1)

# Issue 3: step 1 density of D_s in [s]
old_d = r"また $D_s$ は $[s]$ で稠密である（任意の $[u] \subseteq [s]$（$|u| \ge |s|$）に $z_u \in D_s \cap [u]$ が属する；`[L-0039]`(1)）。"
new_d = r"また $D_s$ は $[s]$ で稠密である：$[s]$ の任意の非空開部分集合 $O$ は $[s]$ の開性より $\mathbb{P}$ で開集合ゆえ `[L-0039]`(1) よりある $u \in \mathbb{N}^{<\mathbb{N}}$ で $[u] \subseteq O \subseteq [s]$ を満たし（仮に $|u| < |s|$ なら $u(i)$（$i < |u|$）, $s(|u|) + 1$, $0$, $\dots$ なる点が $[u] \setminus [s]$ に属し矛盾するので $|u| \ge |s|$）、$z_u \in D \cap [u] \subseteq D_s \cap O$ となる。"
assert old_d in dst, "old_d not found"
dst = dst.replace(old_d, new_d, 1)

pathlib.Path('record/scratch/R50/cands/C-R50-05r.md').write_text(dst, encoding='utf-8', newline='\n')
print('Wrote C-R50-05r.md', len(dst))
