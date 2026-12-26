# Numerical & combinatorial sanity check for R20-P3 D-L3
# Checks disjointness and value bounds for:
# (1) W_osc(K; r, (r-t)/2) non-F_pt and non-B^X|_Y witness
# (2) W_add(K) non-single-CP witness and non-F_pt witness
# (3) W_dense(K) non-single-CP witness and non-F_pt witness

def cum_max(b):
    out = []
    m = 0
    for v in b:
        if v > m:
            m = v
        out.append(m)
    return out

def in_cyl(x, s):
    return all(x[i] == s[i] for i in range(len(s)))

def in_box(x, b):
    return all(x[i] <= b[i] for i in range(min(len(x), len(b))))

def test_dl3_2():
    # W_add(K) with r_n = 1 - 2^{-(n+1)}
    r = lambda n: 1.0 - 2.0 ** (-(n + 1))
    R = 1.0
    # Test non-single-CP for m = 1..5
    for m in range(1, 6):
        bm = [1] * (m + 4)
        bm[m] = 2
        tb = cum_max(bm)
        # q = 2^0^omega
        q = [2] + [0] * (m + 3)
        assert not in_box(q, tb), f"q should not be in phi(K_{m})"
        for n in range(1, 5):
            tb_n = [v + n for v in tb]
            assert in_box(q, tb_n), f"q should be in phi_{n}(K_{m})"
        # p_m = 1^m 2 0^omega
        pm = [1] * m + [2] + [0] * 3
        assert in_box(pm, tb), f"pm should be in phi(K_{m})"
        # U_j (1 <= j < m) disjoint from phi(K_m) and U_m
        for j in range(1, m):
            assert tb[j] == 1 < 2, f"U_{j} must miss phi(K_{m})"
    print("D-L3(2) combinatorial check: PASS")

def test_dl3_3():
    # Arbitrary dense sequence starting with d1=[0,0,...], d2=[1,0,...], d3=[3,0,...]
    d = [
        [0, 0, 0, 0, 0, 0],
        [1, 0, 0, 0, 0, 0],
        [3, 0, 0, 0, 0, 0],
    ]
    r = [None, 0.4, 0.6, 0.9]  # non-monotone or arbitrary bounded
    R = max(r[1:])
    H = max(1, d[0][0])
    N0 = next(i + 1 for i, di in enumerate(d) if di[0] > H)
    assert N0 == 3
    F = d[:N0 - 1]
    r_star = max(r[1:N0])
    assert r_star == 0.6
    # Find m_F >= 1 with (H+1)^m_F > |F|
    m_F = 1
    while (H + 1) ** m_F <= len(F):
        m_F += 1
    assert m_F == 2  # (2)^2 = 4 > 2
    # Pick s0 in {0..H}^m_F avoiding F
    import itertools
    s0 = None
    for cand in itertools.product(range(H + 1), repeat=m_F):
        if all(not in_cyl(fd, cand) for fd in F):
            s0 = list(cand)
            break
    assert s0 is not None
    q = d[N0 - 1]
    Vq = [q[0]]
    assert not in_cyl(s0 + [0] * 4, Vq)
    for fd in F:
        assert not in_cyl(fd, Vq)
        assert not in_cyl(fd, s0)
    for m in range(1, 5):
        bm = s0 + [H] * m + [H + 1] + [H] * 3
        tb = cum_max(bm)
        assert tb[0] <= H < q[0], "Vq must miss phi(K_m)"
        for j in range(1, m):
            assert tb[m_F + j] == H < H + 1, "U_j must miss phi(K_m)"
        pm = s0 + [H] * m + [H + 1] + [0] * 3
        assert in_box(pm, tb)
        # Check non-closure and closure inequalities for delta=0.1
        delta = 0.1
        eps = min(0.5, 1.0 / (2.0 * m))
        assert (r_star + 1.0 / m - eps) > r_star
        assert (R + 1.0 - eps) > R
    print(f"D-L3(3) combinatorial check (s0={s0}, m_F={m_F}, N0={N0}): PASS")

def test_dl3_1():
    # W_osc(K; 1, (1-t)/2), K = {1^0^omega}
    # Check g0, g1, g2, g3
    def in_wosc(vals, r=1.0):
        S = max(abs(v) for v in vals)
        osc = max(vals) - min(vals)
        return S < r and osc < (r - S) / 2.0
    assert in_wosc([0.0, 0.0]) is True       # g0 = 0
    assert in_wosc([0.6, 0.6]) is True       # g2 = 0.6 * 1
    assert in_wosc([0.6, 0.0]) is False      # g1 = 0.6 * 1_[0]
    assert in_wosc([0.0, 0.6]) is False      # g3 = 0.6 * 1_[1]
    print("D-L3(1) W_osc check: PASS")

if __name__ == "__main__":
    test_dl3_1()
    test_dl3_2()
    test_dl3_3()
