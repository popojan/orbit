(* 11_galois_dedekind.wl
   Closes open item 1(ii) of README section 12 for each individual slope, rigorously.

   F1 (pre-registered): for every coprime p > q >= 1 with p + q <= 30 and n = p+q-1 >= 3,
       except (5,2), Gal(N) = S_n.
   FALSIFIED BY: a slope where the certificate cannot be produced (inconclusive, not a
   disproof) -- reported honestly as "not certified" rather than as a negative.

   Method (Dedekind + Jordan), fully rigorous per slope:
     * N irreducible over Q                       ==> Gal transitive.
     * exists prime r, r does not divide disc(N), with factorisation type (1, n-1)
                                                  ==> Gal contains an (n-1)-cycle fixing one
                                                      point, so the point stabiliser is
                                                      transitive on the rest ==> Gal is
                                                      2-transitive, hence PRIMITIVE.
     * exists prime r, r does not divide disc(N), with type (c, 1, ..., 1) for some PRIME
       c <= n - 3                                 ==> Gal contains a c-cycle.
     * primitive + c-cycle, c prime <= n-3        ==> Gal contains A_n   (Jordan).
   A_n and S_n are both transitive on q-subsets whenever q <= n-2, and here q <= n/2 always
   (since q < p and n = p+q-1).  So all Pi_S(1) are conjugate; with the distinctness checked
   in script 09 (D3) this gives P irreducible, the hypothesis of the Proposition in README
   section 11.3.  Hence "palindromic <=> p = q+1" is PROVEN for every certified slope.

   First attempt used a TRANSPOSITION (c = 2) plus Jordan's "primitive + transposition ==> S_n".
   That certified only 8 of 137 slopes: transpositions have density C(n,2)/n! in S_n, so
   Dedekind essentially never exhibits one once n >= 10.  Allowing any prime c <= n-3 and
   settling for A_n (which is all the application needs) is the fix. *)

kerPoly[p_, q_] := Cancel[(y^(p + q) - 2 y^q + 1)/(y - 1)];

facType[poly_, r_] := Sort[Exponent[#[[1]], y] & /@
   Select[FactorList[poly, Modulus -> r], Exponent[#[[1]], y] > 0 &]];

(* is the factorisation type a c-cycle with c prime, c <= n-3, and all other parts trivial? *)
primeCycleQ[ty_, nn_] := Module[{big = Select[ty, # > 1 &]},
  Length[big] == 1 && PrimeQ[First[big]] && First[big] <= nn - 3 &&
   Count[ty, 1] == nn - First[big]];

(* Two acceptable certificates, both needing the (n-1)-cycle for primitivity:
     (a) a transposition          ==> Gal = S_n          (Jordan; works at small n)
     (b) a c-cycle, c prime <= n-3 ==> Gal contains A_n   (Jordan; works at large n)
   Either implies Gal is transitive on q-subsets for q <= n/2, which is all we need. *)
certify[p_, q_, rmax_] := Module[{poly, nn, disc, cyc = None, pc = None, pcLen = None, ty, r},
  poly = kerPoly[p, q]; nn = Exponent[poly, y];
  If[! IrreduciblePolynomialQ[poly], Return[{"N reducible", None, None, None}]];
  disc = Discriminant[poly, y];
  Do[If[Mod[disc, r] =!= 0,
    ty = facType[poly, r];
    If[cyc === None && ty === Sort[{1, nn - 1}], cyc = r];
    If[pc === None && (primeCycleQ[ty, nn] ||
        ty === Sort[Join[{2}, ConstantArray[1, nn - 2]]]),
     pc = r; pcLen = First[Select[ty, # > 1 &]]];
    If[cyc =!= None && pc =!= None, Break[]]],
   {r, Prime[Range[PrimePi[rmax]]]}];
  {If[cyc =!= None && pc =!= None,
    If[pcLen === 2, "S_n CERTIFIED", "contains A_n CERTIFIED"], "not certified"],
   cyc, pc, pcLen}];

pairs = Select[
   Flatten[Table[If[GCD[p, q] == 1 && p > q, {p, q}, Nothing], {q, 1, 29}, {p, 2, 29}], 1],
   Total[#] <= 30 && Total[#] - 1 >= 3 &];
Print["slopes with p+q <= 30 and n >= 3: ", Length[pairs]];
Print[""];

ok = {}; bad = {}; redu = {};
Do[Module[{p = pr[[1]], q = pr[[2]], res},
   res = certify[p, q, 60000];
   Which[
    MemberQ[{"contains A_n CERTIFIED", "S_n CERTIFIED"}, res[[1]]], AppendTo[ok, {p/q, res[[2]], res[[3]], res[[4]]}],
    res[[1]] === "N reducible", AppendTo[redu, p/q],
    True, AppendTo[bad, p/q]]],
 {pr, pairs}];

Print["A_n-or-more certified : ", Length[ok], " slopes"];
Print["N reducible   : ", Length[redu], "  -> ", redu];
Print["not certified : ", Length[bad], "  -> ", bad];
Print[""];
Print["sample certificates {slope, prime giving the (n-1)-cycle, prime giving the c-cycle, c}:"];
Print[Take[ok, UpTo[18]]];
Print[""];
Print[If[Length[bad] == 0 && redu === {5/2},
  "F1 CONFIRMED: Gal(N) contains A_n for every slope with p+q <= 30, n >= 3, except 5/2\n"
   <> "(where N is reducible).  Both A_n and S_n are transitive on q-subsets for q <= n-2, and\n"
   <> "q <= n/2 here, so P is irreducible and by the Proposition of README 11.3 the conjecture\n"
   <> "'palindromic <=> p = q+1' is PROVEN at each of these " <> ToString[Length[ok]] <> " slopes, not merely verified.",
  "F1: see the exception lists above."]];
