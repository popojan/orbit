#!/usr/bin/env python3
"""Exact extremals of n^k | lcm(1..n) by Theorems A and B of the session README.

b(k) = least n >= 2 with n^k | lcm(1..n)            (all integers,   seq = lcm(1..M))
s(k) = least squarefree n with n^k | lcm(1..n)      (squarefree,     seq = primorials)

Theorem A:  b(k) = min over prime powers M of g(M,k),
            g(M,k) = least divisor of L(M) exceeding M^k.
Theorem B:  M0 = least M with L(M) > M^k;  M0^k < b(k) <= (1+1/J0) M0^k,
            J0 = ceil(L(M0)/M0^k) - 1 < M0;  only M with M^k < g(M0,k) can compete.

Usage: python3 01_bk_exact.py [KMAX]      (default 2000)
Writes ../data/bk_structure.tsv and ../data/sk_structure.tsv
"""
import os
import sys
from math import isqrt

KMAX = int(sys.argv[1]) if len(sys.argv) > 1 else 2000
LIMIT = 40000          # prime powers up to here; M0(2000) is about 2*10^4

# values of the July session (README section 5), k = 1..12
JULY = [2, 30, 420, 27720, 1531530, 58198140, 5354228880, 582272390700,
        36100888223400, 5342931457063200, 941958815880242160,
        147573547821237938400]


def sieve(limit):
    s = bytearray([1]) * (limit + 1)
    s[0:2] = b"\0\0"
    for i in range(2, isqrt(limit) + 1):
        if s[i]:
            s[i * i::i] = bytearray(len(s[i * i::i]))
    return s


IS_PRIME = sieve(LIMIT)
PRIMES = [p for p in range(2, LIMIT + 1) if IS_PRIME[p]]


def lcm_sequence():
    """[(M, q, L(M))] over prime powers M = q^e, ascending."""
    pp = []
    for q in PRIMES:
        M = q
        while M <= LIMIT:
            pp.append((M, q))
            M *= q
    pp.sort()
    out, L = [], 1
    for M, q in pp:
        L *= q
        out.append((M, q, L))
    return out


def primorial_sequence():
    out, L = [], 1
    for q in PRIMES:
        L *= q
        out.append((q, q, L))
    return out


def least_divisor_above(L, bound):
    """least divisor d of L with d > bound, as (d, j, steps), d = L/j; None if L <= bound."""
    J = (L - 1) // bound
    if J < 1:
        return None
    j, steps = J, 0
    while L % j:
        j -= 1
        steps += 1
    return L // j, j, steps


def extremals(seq, kmax, all_small_divide=True):
    """all_small_divide: every integer <= M divides seq value (true for lcm, false for primorials)."""
    rows, i0 = [], 0
    for k in range(2, kmax + 1):
        while seq[i0][2] <= seq[i0][0] ** k:
            i0 += 1
        M0, q0, L0 = seq[i0]
        J0 = (L0 - 1) // M0 ** k
        best, j0, _ = least_divisor_above(L0, M0 ** k)
        assert 1 <= J0 < q0 <= M0, (k, M0, J0)                  # Theorem B
        assert M0 ** k < best <= 2 * M0 ** k
        if all_small_divide:
            assert j0 == J0 and best * J0 <= (J0 + 1) * M0 ** k
        win, jwin, window = i0, j0, 0
        i = i0 + 1
        while seq[i][0] ** k < best:
            window += 1
            r = least_divisor_above(seq[i][2], seq[i][0] ** k)
            if r and r[0] < best:
                best, jwin, win = r[0], r[1], i
            i += 1
        rows.append(dict(k=k, i0=i0, iwin=win, M0=M0, q0=q0, J0=J0, window=window,
                         Mwin=seq[win][0], qwin=seq[win][1], jwin=jwin, b=best))
    return rows


def july_formula(seqL, k, i0):
    """July's closed form: least prime P with L(P) >= P^k - 1, value L(P)/floor(L(P)/(P^k-1)),
    and whether Lemma 3's hypothesis j <= P-1 holds.  (No M < M0 qualifies: P | L(P).)"""
    for M, q, L in seqL[i0:]:
        if M == q and L >= M ** k - 1:
            j = L // (M ** k - 1)
            return M, j, L // j, j <= M - 1
    raise RuntimeError


def conj_C_part_i(seqL, b, iwin):
    """does b divide lcm(1..P) for P = largest prime factor of b?"""
    for M, q, L in reversed(seqL[:iwin + 1]):
        if M == q and b % M == 0:
            return M, L % b == 0
    raise RuntimeError


def main():
    seqL = lcm_sequence()
    rows = extremals(seqL, KMAX)

    print("== H1: agreement with the July table (k = 2..12)")
    ok = all(rows[k - 2]["b"] == JULY[k - 1] for k in range(2, 13))
    print("   all 11 values equal:", ok)

    print("== b(k), k = 2..40:  k  M0  J0  window  Mwin  jwin  [flags]")
    stats = dict(n=0, win_is_M0=0, M0_proper=0, win_proper=0, Ci_fail=0, july_fail=0,
                 lemma3_hyp_fail=0)
    first = {}
    lines = []
    for r in rows:
        k, b = r["k"], r["b"]
        P, ci = conj_C_part_i(seqL, b, r["iwin"])
        PJ, jJ, vJ, hyp = july_formula(seqL, k, r["i0"])
        flags = []
        stats["n"] += 1
        if r["Mwin"] == r["M0"]:
            stats["win_is_M0"] += 1
        else:
            flags.append("WINDOW")
        if r["M0"] != r["q0"]:
            stats["M0_proper"] += 1
            flags.append("M0=%d^e" % r["q0"])
        if r["Mwin"] != r["qwin"]:
            stats["win_proper"] += 1
        if not ci:
            stats["Ci_fail"] += 1
            flags.append("C(i)-FAILS")
            first.setdefault("Ci", k)
        if vJ != b:
            stats["july_fail"] += 1
            flags.append("JULY-FORMULA-FAILS(P=%d,j=%d)" % (PJ, jJ))
            first.setdefault("july", k)
        if not hyp:
            stats["lemma3_hyp_fail"] += 1
        r.update(P=P, Ci=ci, july_ok=(vJ == b), flags=" ".join(flags))
        if k <= 40 or (flags and k <= 120):
            print("   %4d %6d %5d %2d %6d %6d  %s" % (k, r["M0"], r["J0"], r["window"],
                                                      r["Mwin"], r["jwin"], r["flags"]))
        lines.append("\t".join(str(x) for x in (k, r["M0"], r["q0"], r["J0"], r["window"],
                                                 r["Mwin"], r["qwin"], r["jwin"], P,
                                                 int(ci), int(vJ == b))))
    print("== summary for k = 2..%d" % KMAX)
    for key, v in stats.items():
        print("   %-16s %d" % (key, v))
    print("   first failure of C(i):", first.get("Ci"), "  of the July formula:", first.get("july"))
    for K in (100, 500, 2000):
        sub = [r for r in rows if r["k"] <= K]
        if sub and K <= KMAX:
            print("   k<=%4d: Mwin==M0 %5.1f%%   C(i) fails %d   July formula fails %d   J0==1 %5.1f%%"
                  % (K, 100 * sum(r["Mwin"] == r["M0"] for r in sub) / len(sub),
                     sum(not r["Ci"] for r in sub), sum(not r["july_ok"] for r in sub),
                     100 * sum(r["J0"] == 1 for r in sub) / len(sub)))
    print("== new values b(13..20):")
    for r in rows[11:19]:
        print("   b(%d) = %d = lcm(1..%d)/%d" % (r["k"], r["b"], r["Mwin"], r["jwin"]))

    here = os.path.dirname(os.path.abspath(__file__))
    os.makedirs(os.path.join(here, "..", "data"), exist_ok=True)
    with open(os.path.join(here, "..", "data", "bk_structure.tsv"), "w") as f:
        f.write("k\tM0\tq0\tJ0\twindow\tMwin\tqwin\tjwin\tP\tCi\tjuly_ok\n")
        f.write("\n".join(lines) + "\n")

    # ---- squarefree analogue (H4)
    KS = min(KMAX, 300)
    seqP = primorial_sequence()
    srows = extremals(seqP, KS, all_small_divide=False)
    prim = [r for r in srows if r["jwin"] == 1]
    print("== H4 squarefree: s(k) = P#/j;  k  P0  J0  Pwin  jwin")
    for r in srows[:24]:
        print("   %4d %5d %4d %5d %4d   %s" % (r["k"], r["M0"], r["J0"], r["Mwin"], r["jwin"],
                                                r["b"] if r["k"] <= 8 else ""))
    print("   s(k) is a primorial for %d of %d values of k (%.1f%%); those k: %s"
          % (len(prim), len(srows), 100 * len(prim) / len(srows), [r["k"] for r in prim][:40]))
    print("   Pwin == P0 for %.1f%%" % (100 * sum(r["Mwin"] == r["M0"] for r in srows) / len(srows)))
    with open(os.path.join(here, "..", "data", "sk_structure.tsv"), "w") as f:
        f.write("k\tP0\tJ0\twindow\tPwin\tjwin\n")
        for r in srows:
            f.write("%d\t%d\t%d\t%d\t%d\t%d\n" % (r["k"], r["M0"], r["J0"], r["window"],
                                                  r["Mwin"], r["jwin"]))


if __name__ == "__main__":
    main()
