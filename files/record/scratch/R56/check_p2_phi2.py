import math
import random
from fractions import Fraction

def phi2_frac(t: Fraction) -> Fraction:
    assert t >= 0
    q = int(t // 2)
    r = t - 2 * q
    assert 0 <= r < 2
    return Fraction(q) + min(Fraction(1), r)

def psi_tilde_frac(t: Fraction, eta: Fraction) -> Fraction:
    return (1 - eta) * t + Fraction(8, 5) * eta * phi2_frac(t)

def test_phi2():
    # Exact grid test on [0, 10] step 1/20
    pts = [Fraction(k, 20) for k in range(0, 201)]
    # Boundary points
    pts += [Fraction(k) for k in range(0, 15)]
    pts += [Fraction(k) - Fraction(1, 1000) for k in range(1, 10)]
    pts += [Fraction(k) + Fraction(1, 1000) for k in range(0, 10)]
    pts = sorted(set(p for p in pts if p >= 0))

    assert phi2_frac(Fraction(0)) == 0
    # Monotonicity and bounds t/2 <= phi2(t) <= t
    for i in range(len(pts)):
        t = pts[i]
        v = phi2_frac(t)
        assert t / 2 <= v <= t, f"Bound failed at {t}: {v}"
        if i > 0:
            assert phi2_frac(pts[i-1]) <= v, f"Mono failed at {pts[i-1]}, {t}"

    # Subadditivity exact check on grid
    grid = [Fraction(k, 8) for k in range(0, 65)]
    for a in grid:
        va = phi2_frac(a)
        for b in grid:
            assert phi2_frac(a + b) <= va + phi2_frac(b), f"Subadd failed: {a}, {b}"

    # Random exact fraction subadditivity
    rng = random.Random(42)
    for _ in range(5000):
        a = Fraction(rng.randint(0, 200), rng.randint(1, 30))
        b = Fraction(rng.randint(0, 200), rng.randint(1, 30))
        assert phi2_frac(a + b) <= phi2_frac(a) + phi2_frac(b)

    # Check continuity at integer points
    for m in range(0, 20):
        eps = Fraction(1, 10**6)
        assert abs(phi2_frac(Fraction(m) + eps) - phi2_frac(Fraction(m))) <= eps
        if m >= 1:
            assert abs(phi2_frac(Fraction(m) - eps) - phi2_frac(Fraction(m))) <= eps
        # Exact formula on [2p, 2p+1] and [2p+1, 2p+2]
        p = m // 2
        if m % 2 == 0:
            assert phi2_frac(Fraction(m)) == p
            assert phi2_frac(Fraction(m) + Fraction(1, 3)) == Fraction(m) + Fraction(1, 3) - p
        else:
            assert phi2_frac(Fraction(m)) == p + 1
            assert phi2_frac(Fraction(m) + Fraction(1, 3)) == p + 1
    print("phi2 exact tests: PASS")

def test_psi_tilde():
    etas = [Fraction(1, 1000), Fraction(1, 10), Fraction(1, 4), Fraction(49, 100)]
    us = [Fraction(15, 8) + Fraction(k, 80) for k in range(0, 11)]  # [15/8, 2]
    assert us[0] == Fraction(15, 8) and us[-1] == Fraction(2)
    for eta in etas:
        assert psi_tilde_frac(Fraction(0), eta) == 0
        # Error bound |psi(t) - t| <= (3/5) eta t
        for k in range(0, 401):
            t = Fraction(k, 20)
            diff = abs(psi_tilde_frac(t, eta) - t)
            assert diff <= Fraction(3, 5) * eta * t, f"Err bound failed: t={t}, eta={eta}, diff={diff}"
        # Strict monotonicity
        for k in range(0, 200):
            t1 = Fraction(k, 10)
            t2 = Fraction(k + 1, 10)
            assert psi_tilde_frac(t1, eta) < psi_tilde_frac(t2, eta)
        # Upper bound on u in [15/8, 2]
        for u in us:
            assert phi2_frac(u) == 1
            vu = psi_tilde_frac(u, eta)
            assert vu <= u - Fraction(11, 40) * eta, f"Upper bound 11/40 failed: u={u}, eta={eta}"
            assert vu < u - Fraction(1, 5) * eta, f"Upper bound 1/5 failed: u={u}, eta={eta}"
            for j in range(0, 11):
                t = u * Fraction(j, 10)
                assert psi_tilde_frac(t, eta) <= vu
        # Lower bound for t >= 3
        v3 = psi_tilde_frac(Fraction(3), eta)
        assert v3 == Fraction(3) + Fraction(1, 5) * eta, f"v3 exact mismatch: {v3}"
        assert v3 > Fraction(3)
        for t in [Fraction(3), Fraction(31, 10), Fraction(4), Fraction(10), Fraction(100)]:
            assert psi_tilde_frac(t, eta) >= Fraction(3) + Fraction(1, 5) * eta
    # Subadditivity check
    rng = random.Random(123)
    for eta in etas:
        for _ in range(2000):
            a = Fraction(rng.randint(0, 200), rng.randint(1, 20))
            b = Fraction(rng.randint(0, 200), rng.randint(1, 20))
            assert psi_tilde_frac(a + b, eta) <= psi_tilde_frac(a, eta) + psi_tilde_frac(b, eta)
    print("psi_tilde exact tests: PASS")

def A(ell: int) -> int:
    return math.factorial(ell + 1)

def p_point(s, m, ell):
    assert len(s) < m <= ell
    v = [0] * (m + 1)
    for i, val in enumerate(s):
        v[i] = val
    v[m] = A(ell)
    return tuple(v)

def normalize_u(u):
    # strip trailing zeros to canonical representation of z_u
    u = list(u)
    while u and u[-1] == 0:
        u.pop()
    return tuple(u)

def get_coord(u, idx):
    return u[idx] if idx < len(u) else 0

def test_enumeration():
    test_s_list = [(), (0,), (5,), (0, 0), (10, 2), (3, 7, 1)]
    for s in test_s_list:
        max_ell = len(s) + 3
        if max(s, default=0) >= 6:
            max_ell = len(s) + 2  # keep finite set manageable
        seen = set()
        seq = []
        blocks = []
        for ell in range(0, max_ell + 1):
            # P_ell^s
            P_ell = []
            for m in range(len(s) + 1, ell + 1):
                pt = normalize_u(p_point(s, m, ell))
                assert pt not in seen, f"P_ell collision with earlier: s={s}, m={m}, ell={ell}, pt={pt}"
                assert all(get_coord(pt, i) == s[i] for i in range(len(s))), "Not in [s]"
                seen.add(pt)
                P_ell.append(pt)
                seq.append(pt)
            # Check R_ell^s only for small A(ell)
            if A(ell) <= 24 and ell <= 3:
                R_ell = []
                def gen(prefix, target_len):
                    if len(prefix) == target_len:
                        # check in [s]
                        if all(get_coord(prefix, i) == s[i] for i in range(len(s))):
                            pt = normalize_u(prefix)
                            if pt not in seen:
                                R_ell.append(pt)
                        return
                    for val in range(A(ell) + 1):
                        if len(prefix) < len(s) and val != s[len(prefix)]:
                            continue
                        gen(prefix + (val,), target_len)
                for L in range(ell + 1):
                    gen((), L)
                # deduplicate within R_ell preserving order
                R_uniq = []
                rset = set()
                for pt in R_ell:
                    if pt not in rset:
                        rset.add(pt)
                        R_uniq.append(pt)
                for pt in R_uniq:
                    assert pt not in seen
                    seen.add(pt)
                    seq.append(pt)
                blocks.append((ell, P_ell, R_uniq))
            else:
                blocks.append((ell, P_ell, None))

        # Check the critical coordinate condition for all fully enumerated prefixes
        if max(s, default=0) <= 5 and len(s) <= 2:
            ell_test = 3
            assert ell_test >= len(s) + 1
            for m in range(len(s) + 1, ell_test + 1):
                target = normalize_u(p_point(s, m, ell_test))
                # locate target in seq
                n_star = seq.index(target)
                assert get_coord(seq[n_star], m) == A(ell_test)
                for i in range(n_star):
                    assert get_coord(seq[i], m) <= A(ell_test - 1) < A(ell_test), (
                        f"FAIL: s={s}, m={m}, ell={ell_test}, i={i}, pt={seq[i]}, coord={get_coord(seq[i], m)}"
                    )
                min_idx = min(i for i, pt in enumerate(seq) if get_coord(pt, m) >= A(ell_test))
                assert min_idx == n_star

        # Check algebraic claim for arbitrary large s (e.g. s=(10,2))
        m_big = len(s) + 1
        for ell in range(m_big, m_big + 4):
            # Any P_r^s for r < ell
            for r in range(0, ell):
                for m2 in range(len(s) + 1, r + 1):
                    pt = p_point(s, m2, r)
                    coord = get_coord(pt, m_big)
                    assert coord <= A(ell - 1) < A(ell)
            # Any P_ell^s \ {p_{s, m_big, ell}}
            for m2 in range(len(s) + 1, ell + 1):
                if m2 == m_big:
                    continue
                pt = p_point(s, m2, ell)
                assert get_coord(pt, m_big) == 0 <= A(ell - 1) < A(ell)
            # Target
            tgt = p_point(s, m_big, ell)
            assert get_coord(tgt, m_big) == A(ell)

    print("enumeration tests: PASS")

def test_thresholds():
    for k in range(0, 50):
        th = Fraction(2) - Fraction(1, 2**(k + 3))
        et = Fraction(2) - Fraction(1, 2**(k + 4))
        th_next = Fraction(2) - Fraction(1, 2**(k + 4))
        assert Fraction(15, 8) <= th < et == th_next < 2
    assert Fraction(2) - Fraction(1, 2**3) == Fraction(15, 8)
    assert Fraction(2) - Fraction(1, 2**4) == Fraction(31, 16)
    print("thresholds tests: PASS")

def test_h_function():
    # Test h(x) = 5 min(1, x(m)/A(ell)) subadditivity and bounds
    for ell in [1, 2, 3, 5]:
        Al = Fraction(A(ell))
        Al_prev = Fraction(A(ell - 1))
        assert Al_prev / Al == Fraction(1, ell + 1)
        for a in range(0, A(ell) + 5):
            for b in range(0, min(15, A(ell) + 5)):
                ha = 5 * min(Fraction(1), Fraction(a) / Al)
                hb = 5 * min(Fraction(1), Fraction(b) / Al)
                hab = 5 * min(Fraction(1), Fraction(a + b) / Al)
                assert hab <= ha + hb
        # At a = A(ell - 1)
        assert 5 * min(Fraction(1), Al_prev / Al) == Fraction(5, ell + 1)
        # At a = A(ell)
        assert 5 * min(Fraction(1), Al / Al) == Fraction(5)
    print("h function tests: PASS")

if __name__ == "__main__":
    test_phi2()
    test_psi_tilde()
    test_thresholds()
    test_enumeration()
    test_h_function()
    print("ALL TESTS PASSED")
