(* 01_prime_cycle_certificates.wl  --  S2, S3 of README section 1.

   For every coprime p > q >= 1 with p + q <= NMAX, N = (y^(p+q) - 2 y^q + 1)/(y - 1),
   n = p + q - 1, certify Gal(N) >= A_n (and = S_n) rigorously:

     * N irreducible over Q                          ==> Gal transitive          (Schinzel, or
                                                                                  IrreduciblePolynomialQ)
     * prime r, N squarefree mod r (<=> r does not divide disc N), whose factorisation type
       contains a part c with c prime and n/2 < c <= n - 3
                                                    ==> Frobenius element sigma has a c-cycle and
                                                        the other parts sum to n - c < c, so
                                                        sigma^lcm(other parts) is a c-cycle;
                                                        transitive + prime cycle > n/2 ==> primitive
                                                        (README lemma); primitive + c-cycle with
                                                        c <= n-3 ==> Gal >= A_n (Jordan).
     * any type with n - (#parts) odd                ==> an odd Frobenius element ==> Gal = S_n.

   For n <= 7 no prime lies in (n/2, n-3]; there the 2026-09-21 certificate is used:
   type (1, n-1) [2-transitive] + a transposition [Jordan ==> S_n] or a prime c-cycle,
   c <= n-3 [Jordan ==> A_n].

   Everything is exact; the only inputs are FactorList mod r and IrreduciblePolynomialQ over Z. *)

NMAX = 200; RMAX = 10^5;
(* Transitivity of Gal(N) is Schinzel 1962, Theoreme 1 (N irreducible except 5/2).  The
   independent IrreduciblePolynomialQ check is kept up to IRREDCHECKMAX; beyond it the theorem is used. *)
IRREDCHECKMAX = 100;

kerPoly[p_, q_] := Cancel[(y^(p + q) - 2 y^q + 1)/(y - 1)];

facType[poly_, r_] := Sort[Exponent[#[[1]], y] & /@
    Select[FactorList[poly, Modulus -> r], Exponent[#[[1]], y] > 0 &]];

squareFreeModQ[poly_, r_] :=
  Exponent[PolynomialGCD[poly, D[poly, y], Modulus -> r], y] == 0;

oddTypeQ[ty_, nn_] := OddQ[nn - Length[ty]];

(* certificate part c: prime, n/2 < c <= n-3 *)
bigPrimePart[ty_, nn_] := SelectFirst[ty, PrimeQ[#] && 2 # > nn && # <= nn - 3 &, None];

(* small-n fallback (2026-09-21 style) *)
smallCycleQ[ty_, nn_] := Module[{big = Select[ty, # > 1 &]},
  Length[big] == 1 && (First[big] == 2 || (PrimeQ[First[big]] && First[big] <= nn - 3))];

certify[p_, q_] := Module[{poly, nn, irr, ty, bigR = None, bigC = None, oddR = None,
    cycR = None, smallR = None, smallC = None, tried = 0, t0},
  poly = kerPoly[p, q]; nn = Exponent[poly, y];
  t0 = AbsoluteTime[];
  irr = If[p + q <= IRREDCHECKMAX, IrreduciblePolynomialQ[poly], {p, q} =!= {5, 2}];
  If[! irr, Return[<|"slope" -> p/q, "n" -> nn, "status" -> "N reducible"|>]];
  Do[
   If[squareFreeModQ[poly, r],
    tried++;
    ty = facType[poly, r];
    If[oddR === None && oddTypeQ[ty, nn], oddR = r];
    If[nn >= 8,
     If[bigR === None && bigPrimePart[ty, nn] =!= None,
      bigR = r; bigC = bigPrimePart[ty, nn]];
     If[bigR =!= None && oddR =!= None, Break[]],
     (* nn <= 7 *)
     If[cycR === None && ty === Sort[{1, nn - 1}], cycR = r];
     If[smallR === None && smallCycleQ[ty, nn],
      smallR = r; smallC = First[Select[ty, # > 1 &]]];
     If[cycR =!= None && smallR =!= None && oddR =!= None, Break[]]]],
   {r, Prime[Range[PrimePi[RMAX]]]}];
  <|"slope" -> p/q, "n" -> nn,
   "status" -> Which[
     nn >= 8 && bigR =!= None, "contains A_n",
     nn <= 7 && cycR =!= None && smallR =!= None, "contains A_n",
     True, "not certified"],
   "Sn" -> (oddR =!= None),
   "r" -> If[nn >= 8, bigR, {cycR, smallR}], "c" -> If[nn >= 8, bigC, smallC],
   "rOdd" -> oddR, "tried" -> tried, "sec" -> Round[AbsoluteTime[] - t0, 0.01]|>];

pairs = Select[Flatten[Table[If[GCD[p, q] == 1 && p > q, {p, q}, Nothing],
     {q, 1, NMAX - 1}, {p, 2, NMAX - 1}], 1], Total[#] <= NMAX &];
Print["coprime slopes p > q >= 1 with p + q <= ", NMAX, ": ", Length[pairs]];
Print["n in [3, ", NMAX - 1, "] with no prime in (n/2, n-3] (these use the small-n certificate): ",
  Select[Range[3, NMAX - 1], Function[nn, ! AnyTrue[Range[Ceiling[(nn + 1)/2], nn - 3], PrimeQ]]]];
Print[""];

tStart = AbsoluteTime[];
res = certify @@@ pairs;
Print["total time: ", Round[AbsoluteTime[] - tStart], " s"];
Print[""];

byStatus = GroupBy[res, #status &];
Print["contains A_n certified : ", Length[Lookup[byStatus, "contains A_n", {}]]];
Print["N reducible            : ", Lookup[byStatus, "N reducible", {}][[All, "slope"]]];
Print["not certified          : ", Lookup[byStatus, "not certified", {}][[All, "slope"]]];
ok = Lookup[byStatus, "contains A_n", {}];
Print["of the certified, Gal = S_n (odd Frobenius found): ", Count[ok, KeyValuePattern["Sn" -> True]],
  " of ", Length[ok]];
Print["max primes tried (squarefree ones) : ", Max[ok[[All, "tried"]]],
  ";  mean: ", N[Mean[ok[[All, "tried"]]], 3]];
Print["max seconds per slope: ", Max[res[[All, "sec"]] /. _Missing -> 0]];
big = Select[ok, #n >= 8 &]; small = Select[ok, #n <= 7 &];
Print["certified with n >= 8 (long-prime-cycle certificate): ", Length[big],
  ";  largest certifying prime r: ", Max[big[[All, "r"]]],
  ";  largest prime giving an odd type: ", Max[big[[All, "rOdd"]]]];
Print["certified with p + q <= 100 / 101..200: ", Count[ok, KeyValuePattern["n" -> nn_ /; nn <= 99]], " / ", Count[ok, KeyValuePattern["n" -> nn_ /; nn >= 100]]];
Print["certified with n <= 7 (2026-09-21 certificate): ", Length[small], " -> ", small[[All, "slope"]],
  ";  largest prime used: ", Max[Flatten[small[[All, "r"]]]], ", odd: ", Max[small[[All, "rOdd"]]]];
Print[""];

prev = {23/3, 21/4, 21/5, 13/7, 19/7, 11/9, 15/11, 19/11};
Print["the eight slopes left uncertified on 2026-09-21:"];
Do[Print["  ", First[Select[res, #slope == s &]]], {s, prev}];
Print[""];
Print["largest n certified: ", First[MaximalBy[ok, #n &]]];
Print[""];
Print[If[Lookup[byStatus, "not certified", {}] === {} && Lookup[byStatus, "N reducible", {}][[All, "slope"]] === {5/2},
  "S2 CONFIRMED: Gal(N) contains A_n for every coprime slope with p + q <= " <> ToString[NMAX] <>
   " except 5/2 (N reducible).",
  "S2: see the lists above."]];
Print[If[Count[ok, KeyValuePattern["Sn" -> True]] == Length[ok],
  "S3 CONFIRMED: Gal(N) = S_n at every certified slope.",
  "S3: not all certified slopes have an odd Frobenius element: " <>
   ToString[Select[ok, ! #Sn &][[All, "slope"]]]]];
Print[""];
Print["sample {slope, n, r, c, rOdd}:"];
Print[Column[{#slope, #n, #r, #c, #rOdd} & /@ Take[ok, UpTo[12]]]];
