import math

def phi(t, eta):
    if t <= 2.0:
        return (1.0 - eta) * t
    return 2.0 * (1.0 - eta) + (1.0 + 5.0 * eta) * (t - 2.0)

def check_phi():
    etas = [1e-6, 1e-3, 0.05, 0.1, 0.25, 0.49]
    ts = [i * 0.1 for i in range(-100, 101)]
    ts.extend([-1.0, 0.0, 1.0, 1.5, 1.75, 1.999999, 2.0, 2.000001, 2.5, 3.0, 10.0, 100.0])
    for eta in etas:
        assert abs(phi(0.0, eta)) == 0.0
        # Continuity at t=2
        assert abs(phi(2.0 - 1e-12, eta) - phi(2.0 + 1e-12, eta)) < 1e-9
        # Strict monotonicity
        ts_sorted = sorted(set(ts))
        for a, b in zip(ts_sorted, ts_sorted[1:]):
            assert phi(a, eta) < phi(b, eta), (eta, a, b, phi(a, eta), phi(b, eta))
        # Convexity on R (check midpoints)
        for a in [-5.0, -1.0, 0.0, 1.5, 2.0, 2.5, 3.0, 5.0]:
            for b in [-5.0, -1.0, 0.0, 1.5, 2.0, 2.5, 3.0, 5.0]:
                assert phi(0.5 * (a + b), eta) <= 0.5 * (phi(a, eta) + phi(b, eta)) + 1e-12
        # Lower bound for t >= -1
        for t in ts_sorted:
            if t >= -1.0:
                assert phi(t, eta) >= -(1.0 - eta) - 1e-12
                assert phi(t, eta) > -1.0
        # Upper bound for u in (0, 2], t <= u
        for u in [1e-6, 1.0, 1.5, 1.75, 1.99, 2.0]:
            for t in ts_sorted:
                if t <= u:
                    assert phi(t, eta) <= (1.0 - eta) * u + 1e-12
                    assert phi(t, eta) < u
        # Lower bound for t >= 3
        for t in ts_sorted:
            if t >= 3.0:
                assert phi(t, eta) >= 3.0 + 3.0 * eta - 1e-12
                assert phi(t, eta) > 3.0
        # Difference bound
        for t in ts_sorted:
            lhs = abs(phi(t, eta) - t)
            rhs = 5.0 * eta * max(2.0, abs(t))
            assert lhs <= rhs + 1e-12, (eta, t, lhs, rhs)
    print("phi checks PASSED")

def check_s_r():
    seen = {}
    for r in range(10):
        for k in range(10):
            v = (2 ** r) * (2 * k + 1)
            assert v >= 1
            assert v >= k
            assert v not in seen
            seen[v] = (r, k)
    # Check t_{r,k,j} in U^{(r')}_{k',j'}
    b = [i % 3 + 1 for i in range(max(seen.keys()) + 2)]
    def s(r, k):
        return (2 ** r) * (2 * k + 1)
    for r in range(4):
        for k in range(4):
            for j in range(3):
                for r2 in range(4):
                    for k2 in range(4):
                        for j2 in range(3):
                            # compute t_{r,k,j} at 0 and s(r2,k2)
                            t0 = b[0] + r + 1
                            ts = b[s(r, k)] + j + 1 if s(r2, k2) == s(r, k) else 0
                            cond = (t0 >= b[0] + r2 + 1) and (ts >= b[s(r2, k2)] + j2 + 1)
                            expected = (r2 == r and k2 == k and j2 <= j)
                            assert cond == expected
    print("s_r and t/U checks PASSED")

if __name__ == "__main__":
    check_phi()
    check_s_r()
