"""Sanity checks for inequalities in R08-P2 (D-L3 and D-L4)."""

def check_dl3():
    # Test various parameters Q0 >= 1, M0 >= 4, q in [1, Q0], a in [4, M0], c* in [4, M0]
    import math
    for Q0 in [1, 2, 5]:
        for M0 in [4, 10, 20]:
            for q in [1.0, (1.0 + Q0) / 2.0, float(Q0)]:
                for c_star in [4.0, (4.0 + M0) / 2.0, float(M0)]:
                    for a in [4.0, min(c_star, (4.0 + M0) / 2.0), c_star]:
                        for r in [0, 1, 10, 100]:
                            gamma_r = (4.0 / (r + 100)) * ((4.0 / M0) ** Q0)
                            eta_r = (2.0 / Q0) * gamma_r
                            # Worst case c < c* with |c - c*| < eta_r
                            c = max(4.0, c_star - 0.99 * eta_r)
                            # LHS lower bound:
                            lhs = (c / c_star) ** q + (((1.0 / c_star) + 1.0 / (r + 100)) ** q - (1.0 / c_star) ** q) * (a ** q)
                            assert lhs > 1.0 + 0.49 * gamma_r, f"Failed: {Q0}, {M0}, {q}, {c_star}, {a}, {r}, lhs={lhs}"
    print("D-L3 inequality check passed!")

def check_dl4():
    # Test finite/truncation check on U_x infinite shrinking balls
    for n in [1, 2, 5, 10, 20]:
        r_vals = [1.0 / (1.0 + 2.0 ** (-k)) for k in range(1, n + 10)]
        # f_0 on x_n = 0^n 1 1 0^omega:
        # y_{x_n, k} for k=1..n has f = r_k, y_{x_n, n+1} = 0^omega has f = 1 > r_{n+1}
        assert 1.0 > r_vals[n], "f(0^omega) must exceed r_{n+1}"
        for delta in [0.5, 0.1, 0.01, 1e-4]:
            # pick n large enough so r_{n+1} > 1 - delta/2
            if r_vals[n] > 1.0 - delta / 2.0:
                factor = 1.0 - delta / 2.0
                # Check all constraints for g = factor * f_0
                assert factor * r_vals[n] < 1.0
                for k in range(1, n + 1):
                    assert factor * r_vals[k - 1] < r_vals[k - 1]
                assert factor * 1.0 < r_vals[n]
                for k in range(n + 2, n + 10):
                    assert factor * r_vals[n] < r_vals[k - 1]
    print("D-L4 infinite shrinking ball check passed!")

if __name__ == "__main__":
    check_dl3()
    check_dl4()
