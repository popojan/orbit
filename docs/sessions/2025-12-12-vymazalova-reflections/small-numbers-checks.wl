(* ::Package:: *)

(* Verification script for small-numbers-conjecture.md (revision of 2026-11-15)
   Run: wolframscript -file small-numbers-checks.wl *)

report[label_, val_] := Print[If[TrueQ[val], "  PASS  ", "  FAIL  "], label]
lcmUpTo[m_] := LCM @@ Range[m]

(* --- S1: Fermat's two-square theorem --- *)
report["S1  odd prime p < 20000 is a sum of two squares  <=>  p == 1 (mod 4)",
  AllTrue[Prime[Range[2, PrimePi[20000]]], (SquaresR[2, #] > 0) == (Mod[#, 4] == 1) &]]

(* --- S2: quadratic reciprocity, stated correctly --- *)
classConst[a_, m_, pmax_] := AllTrue[
   GatherBy[Select[Prime[Range[2, PrimePi[pmax]]], ! Divisible[2 a, #] &], Mod[#, m] &],
   Length[Union[JacobiSymbol[a, #] & /@ #]] == 1 &]
report["S2  (a|q) depends only on q mod 4|a|, for a = -1, 2, 3, 5, 6, 7, 10, 13 and primes q < 2*10^5",
  AllTrue[{-1, 2, 3, 5, 6, 7, 10, 13}, classConst[#, 4 Abs[#], 2 10^5] &]]
report["S2  (7|q) is NOT a function of q mod 4 (the 2025 wording)", ! classConst[7, 4, 2 10^5]]
report["S2  1000003 is prime, == 11 (mod 28), and (7|1000003) = -1",
  PrimeQ[1000003] && Mod[1000003, 28] == 11 && JacobiSymbol[7, 1000003] == -1 && JacobiSymbol[7, 11] == -1]

(* --- S3: Pell --- *)
report["S3  (3 + 2 Sqrt[2])^k gives (3,2), (17,12), (99,70)",
  Table[{#[[1]], #[[2]]/Sqrt[2]} &[List @@ Expand[(3 + 2 Sqrt[2])^k]], {k, 3}] === {{3, 2}, {17, 12}, {99, 70}}]
negPell[n_] := AnyTrue[Range[1, 10^4], IntegerQ[Sqrt[n #^2 - 1]] &]
report["S3  x^2 - n y^2 = -1 has a solution with y <= 10^4  <=>  the CF period of Sqrt[n] is odd (nonsquare n <= 100)",
  AllTrue[Select[Range[2, 100], ! IntegerQ[Sqrt[#]] &], negPell[#] == OddQ[Length[Last[ContinuedFraction[Sqrt[#]]]]] &]]

(* --- S4: Miller-Rabin, small witnesses --- *)
sprpQ[n_, a_] := Module[{d = n - 1, s = 0, x},
  While[EvenQ[d], d = d/2; s++];
  x = PowerMod[a, d, n];
  x == 1 || x == n - 1 || AnyTrue[NestList[PowerMod[#, 2, n] &, x, s - 1], # == n - 1 &]]
firstLiar[bases_, nmax_] := Catch[Do[If[! PrimeQ[n] && AllTrue[bases, sprpQ[n, #] &], Throw[n]], {n, 9, nmax, 2}]; None]
report["S4  least composite passing base 2 is 2047", firstLiar[{2}, 3000] === 2047]
report["S4  least composite passing bases 2, 3 is 1373653", firstLiar[{2, 3}, 1400000] === 1373653]
report["S4  3215031751 is composite and passes bases 2, 3, 5, 7",
  ! PrimeQ[3215031751] && AllTrue[{2, 3, 5, 7}, sprpQ[3215031751, #] &]]
leastNonResidue[p_] := NestWhile[# + 1 &, 2, JacobiSymbol[#, p] != -1 &]
lnr = {leastNonResidue[#], #} & /@ Prime[Range[2, PrimePi[10^6]]];
report["S4  least quadratic non-residue mod p is below 2 ln(p)^2 for all primes 3 <= p < 10^6 (the GRH bound, here observed)",
  AllTrue[lnr, #[[1]] < 2. Log[#[[2]]]^2 &]]
Print["      largest least non-residue below 10^6: ", First[MaximalBy[lnr, First]], " (non-residue, p)"]

(* --- S5: the 15 theorem is sharp at 15 --- *)
Module[{vals = Union@Flatten@Table[w^2 + 2 x^2 + 5 y^2 + 5 z^2, {w, 0, 15}, {x, 0, 11}, {y, 0, 7}, {z, 0, 7}]},
  report["S5  w^2 + 2x^2 + 5y^2 + 5z^2 represents every n in 1..200 except 15",
    Complement[Range[200], vals] === {15}]]
report["S5  w^2 + x^2 + y^2 + z^2 represents 1, 2, 3, 5, 6, 7, 10, 14, 15",
  AllTrue[{1, 2, 3, 5, 6, 7, 10, 14, 15}, SquaresR[4, #] > 0 &]]

(* --- S6: a number is determined by its residues modulo prime powers up to about ln n --- *)
mNeeded[n_] := NestWhile[# + 1 &, 2, lcmUpTo[#] <= n &]
Print["      n, least M with lcm(1..M) > n, ln n: ",
  {10^#, mNeeded[10^#], Round[Log[10.^#]]} & /@ {3, 6, 12, 24}]
SeedRandom[1];
report["S6  n < 10^30 is recovered from its residues modulo the prime powers <= M (200 random n)",
  AllTrue[RandomInteger[{1, 10^30}, 200], Function[n, Module[{m = mNeeded[n], mods},
      mods = Select[Table[q^Floor[Log[q, m]], {q, Prime[Range[PrimePi[m]]]}], # > 1 &];
      ChineseRemainder[Mod[n, mods], mods] == n]]]]

(* --- S7: exceptional objects are small --- *)
report["S7  2^n - 7 is a square only for n = 3, 4, 5, 7, 15  (n <= 3000)",
  Select[Range[3, 3000], IntegerQ[Sqrt[2^# - 7]] &] === {3, 4, 5, 7, 15}]
report["S7  class number 1 among Q(Sqrt[-d]), squarefree d <= 2000: exactly 1, 2, 3, 7, 11, 19, 43, 67, 163",
  Select[Select[Range[2000], SquareFreeQ], NumberFieldClassNumber[Sqrt[-#]] == 1 &] === {1, 2, 3, 7, 11, 19, 43, 67, 163}]

(* --- S8: small numbers mislead --- *)
report["S8  Moser's circle problem: 1, 2, 4, 8, 16, then 31",
  Table[Binomial[n, 4] + Binomial[n, 2] + 1, {n, 1, 6}] === {1, 2, 4, 8, 16, 31}]
report["S8  cyclotomic polynomials have coefficients in {-1, 0, 1} for n < 105, and Phi_105 has a coefficient -2",
  AllTrue[Range[104], Max[Abs[CoefficientList[Cyclotomic[#, x], x]]] == 1 &] &&
   MemberQ[CoefficientList[Cyclotomic[105, x], x], -2]]

(* --- S9: what was numerology in the 2025 version --- *)
gam[t_] := Cos[3 Pi/4 + Pi t]
report["S9  2 gam[-11/20] = 2 cos(pi/5) = phi and 2 gam[-7/20] = 2 cos(2 pi/5) = 1/phi",
  FullSimplify[2 gam[-11/20] - GoldenRatio] === 0 && FullSimplify[2 gam[-7/20] - 1/GoldenRatio] === 0]
report["S9  gam[-1/2] + 1 is 1 + Sqrt[2]/2, not Sqrt[2] (the 2025 version said Sqrt[2])",
  FullSimplify[gam[-1/2] + 1 - (1 + Sqrt[2]/2)] === 0 && N[gam[-1/2] + 1] != N[Sqrt[2]]]
Print["      7/11 = ", N[7/11], ",  Sqrt[phi]/2 = ", N[Sqrt[GoldenRatio]/2], ",  2/pi = ", N[2/Pi]]
pellFund[n_] := Module[{c = Convergents[Sqrt[n], 2 Length[Last[ContinuedFraction[Sqrt[n]]]] + 1]},
  {Numerator[#], Denominator[#]} &[SelectFirst[c, Numerator[#]^2 - n Denominator[#]^2 == 1 &]]]
Module[{f = Association[# -> pellFund[#] & /@ Select[Range[2, 200], ! IntegerQ[Sqrt[#]] &]], pairs},
  pairs = Select[Subsets[Keys[f], {2}], f[#[[1]]][[2]] == f[#[[2]]][[1]] || f[#[[2]]][[2]] == f[#[[1]]][[1]] &];
  Print["      pairs n < m <= 200 whose fundamental Pell solutions chain like (3,2),(2,1): ", Length[pairs],
    ", the first ones ", Take[pairs, 8]];
  report["S9  the (3,2) <-> (2,1) chaining of n = 2, 3 is not unique", Length[pairs] > 1]]
