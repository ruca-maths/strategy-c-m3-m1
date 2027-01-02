"""Numerical sanity checks for R18-P3 drafts D-L1 and D-L2."""
import math
from fractions import Fraction


def check_dl2_inequalities():
    """Verify all numeric inequalities in D-L2 steps 4-8 using exact Fractions."""
    # Check k = 0..10: lengths, margins, Step 7, Step 8
    for k in range(11):
        # I_k length bound: 2^{-k-2}
        len_I_k = Fraction(1, 2 ** (k + 2))
        len_I_kp1 = Fraction(1, 2 ** (k + 3))
        assert len_I_k / 2 == len_I_kp1

        # I'_k length bound: 2^{-3k-5}
        len_Ip_k = Fraction(1, 2 ** (3 * k + 5))
        len_Ip_kp1 = Fraction(1, 2 ** (3 * k + 8))
        assert len_Ip_k / 8 == len_Ip_kp1

        # J_k length: 8^{-k}
        len_J_k = Fraction(1, 8 ** k)
        len_J_kp1 = Fraction(1, 8 ** (k + 1))
        assert len_J_k / 8 == len_J_kp1

        # Endpoint margin: (1/4)*(1/4)*8^{-k} = 2^{-3k-4}
        margin = Fraction(1, 4) * Fraction(1, 4) * len_J_k
        assert margin == Fraction(1, 2 ** (3 * k + 4))

    # Step 5 (Q6), Step 7, Step 8 for k_p = 0..10
    for kp in range(11):
        delta_p = Fraction(1, 2 ** (3 * kp + 8))
        margin_kp1 = Fraction(1, 2 ** (3 * (kp + 1) + 4))
        assert margin_kp1 == Fraction(1, 2 ** (3 * kp + 7))
        assert margin_kp1 - delta_p == delta_p
        assert delta_p > 0

        # Step 7: 2^{-kp-2} - 2*delta_p > 2^{-kp-3}
        lhs = Fraction(1, 2 ** (kp + 2)) - 2 * delta_p
        rhs = Fraction(1, 2 ** (kp + 3))
        assert 2 * delta_p == Fraction(1, 2 ** (3 * kp + 7))
        assert Fraction(1, 2 ** (3 * kp + 7)) < rhs
        assert lhs > rhs

        # Step 8: 2^{-3kp-8} + 2^{-kp-3} < 2^{-kp-2}
        assert delta_p + rhs < Fraction(1, 2 ** (kp + 2))

        # Step 8 worst-case t_p with t* - alpha = 2^{-kp-2} + eps, alpha = t*/2, c* - cx = +-delta_p
        # Test concrete t* = 2^{-kp-1} (small) and t* = 1/4 (large)
        for t_star in [Fraction(1, 2 ** (kp + 1)), Fraction(1, 4)]:
            t_minus_alpha = min(Fraction(1, 2 ** (kp + 2)) + Fraction(1, 10 ** 6), t_star / 2)
            # Only cases where 2^{-kp-2} < t_star - alpha
            if Fraction(1, 2 ** (kp + 2)) < t_minus_alpha:
                alpha = t_star - t_minus_alpha
                assert Fraction(1, 2 ** (3 * kp + 8)) < Fraction(1, 2 ** (kp + 3))
                assert Fraction(1, 2 ** (kp + 3)) < t_minus_alpha / 2
                assert t_minus_alpha / 2 <= t_star / 4
                assert t_star / 4 <= alpha / 2
                # Worst-case c* - cx = -delta_p
                assert alpha - delta_p > alpha / 2 > 0
                # Worst-case c* - cx = +delta_p
                assert alpha + delta_p < t_star - Fraction(1, 2 ** (kp + 3))

        # Step 8 worst-case on W'_i (i < p => k_i < k_p => k_i <= k_p - 1 if kp >= 1)
        for ki in range(kp):
            assert Fraction(1, 2 ** (ki + 2)) > Fraction(1, 2 ** (kp + 2)) > delta_p
            # t* + 2^{-ki-2} + (c* - cx) <= 1/4 + 1/4 = 1/2 < 1
            assert Fraction(1, 4) + Fraction(1, 2 ** (ki + 2)) <= Fraction(1, 2) < 1

    print("All D-L2 exact Fraction inequalities PASSED.")


def check_dl1_example():
    """Verify Y_{0,P3} strictly contains Y on Example: f = 1 - 1/k on [1^k 2] (k>=1), 1 elsewhere."""
    def f(seq):
        # Find first index i where seq[i] != 1
        for i, v in enumerate(seq):
            if v != 1:
                if i >= 1 and v == 2:
                    return Fraction(1) - Fraction(1, i)
                return Fraction(1)
        return Fraction(1)

    # Check level sets {|f| > r} match complement of finite union of [1^k 2]
    test_seqs = (
        [(1, 1, 1, 1, 1), (0, 0, 0, 0, 0), (2, 0, 0, 0, 0)]
        + [(1,) * k + (2, 0, 0) for k in range(1, 8)]
        + [(1,) * k + (0, 0, 0) for k in range(1, 8)]
        + [(1,) * k + (3, 0, 0) for k in range(1, 8)]
    )
    for r in [Fraction(0), Fraction(1, 4), Fraction(1, 2), Fraction(2, 3), Fraction(9, 10), Fraction(1), Fraction(2)]:
        for s in test_seqs:
            val = abs(f(s))
            if r >= 1:
                expected = False
            else:
                k_bound = math.floor(1 / (1 - r))
                in_bad = False
                for k in range(1, k_bound + 1):
                    if len(s) > k and s[:k] == (1,) * k and s[k] == 2:
                        in_bad = True
                        break
                expected = not in_bad
            assert (val > r) == expected, f"Mismatch for r={r}, s={s}, val={val}"

    print("All D-L1 Y_{0,P3} example checks PASSED.")


if __name__ == "__main__":
    check_dl2_inequalities()
    check_dl1_example()
