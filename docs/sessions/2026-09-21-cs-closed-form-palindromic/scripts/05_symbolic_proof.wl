(* 05_symbolic_proof.wl
   Machine-checks the PROOF of section 3 of README.md, exactly (no floating point).

   Step 1  kernel identity:        (y-1) nPoly(y) == y^(p+q) - 2 y^q + 1
   Step 2  division identity:      for GENERIC monic PiS (deg q) and PiSc (deg p-1),
                                   PiS * ((y-1) PiSc + 2) + (-2 (PiS - y^q) - 1)
                                     == (y-1) PiS PiSc + 2 y^q - 1
                                   identically in the coefficients, and
                                   deg(-2 (PiS - y^q) - 1) <= q-1.
           Together with step 1 and uniqueness of quotient+remainder this gives
                                   Q_S = (y-1) PiSc + 2,  hence  Q_S(1) = 2,
           hence  C_S = Q_S(1) PiS(1) / 2 = Prod_{i in S} (1 - y_i).
   Step 3  exact minimal polynomial of C(3/2) from the closed form, via Root objects. *)

kerPoly[p_, q_] := Cancel[(y^(p + q) - 2 y^q + 1)/(y - 1)];

Print["---- Step 1: (y-1) nPoly == y^(p+q) - 2 y^q + 1 ----"];
Do[Module[{p = Numerator[r], q = Denominator[r], ok},
   ok = Expand[(y - 1) kerPoly[p, q] - (y^(p + q) - 2 y^q + 1)] === 0;
   Print["  ", r, "   deg nPoly = ", Exponent[kerPoly[p, q], y],
     " (expect ", p + q - 1, ")   identity holds: ", ok]],
 {r, {2, 3, 3/2, 5/2, 4/3, 5/3, 7/2, 5/4, 7/3, 6/5}}];

Print[""];
Print["---- Step 2: generic division identity (coefficients indeterminate) ----"];
Do[Module[{p = Numerator[r], q = Denominator[r], piS, piSc, quo, rem, lhs, rhs, degRem},
   (* generic monic polynomials with indeterminate coefficients *)
   piS = y^q + Sum[aa[k] y^k, {k, 0, q - 1}];
   piSc = y^(p - 1) + Sum[bb[k] y^k, {k, 0, p - 2}];
   quo = (y - 1) piSc + 2;
   rem = -2 (piS - y^q) - 1;
   degRem = Exponent[Expand[rem], y];
   lhs = Expand[piS quo + rem];
   rhs = Expand[(y - 1) piS piSc + 2 y^q - 1];
   Print["  ", r, "   deg rem = ", degRem, " (need <= ", q - 1, "): ", degRem <= q - 1,
     "   Q*PiS+R == (y-1)N+2y^q-1: ", Expand[lhs - rhs] === 0,
     "   Q(1) = ", Simplify[quo /. y -> 1]]],
 {r, {2, 3, 3/2, 5/2, 4/3, 5/3, 7/2, 5/4, 7/3, 6/5}}];

Print[""];
Print["---- Step 3: exact minimal polynomials from C_S = Prod (1 - y_i), via Root objects ----"];
Do[Module[{p = Numerator[r], q = Denominator[r], yExact, idx, subs, cTrue, mp, cl,
   palQ, pairOK, unitOK},
   yExact = y /. Solve[kerPoly[p, q] == 0, y];
   idx = Range[Length[yExact]];
   subs = Subsets[idx, {q}];
   cTrue = RootReduce[Times @@ (1 - Select[yExact, Abs[N[#, 60]] < 1 &])];
   mp = MinimalPolynomial[cTrue, x];
   cl = CoefficientList[mp, x];
   palQ = (cl === Reverse[cl]) || (cl === -Reverse[cl]);
   Print["  alpha = ", r, "   p-q = ", p - q];
   Print["    C = ", N[cTrue, 22]];
   Print["    minimal polynomial (deg ", Exponent[mp, x], "): ", mp];
   Print["    palindromic: ", palQ, "    |const| = ", Abs[First[cl]],
     "    1/C is a conjugate: ", RootReduce[mp /. x -> 1/cTrue] === 0];
   (* exact complementation identity, only meaningful when |S^c| = q *)
   If[Length[yExact] - q === q,
    pairOK = AllTrue[subs,
      RootReduce[(Times @@ (1 - yExact[[#]])) (Times @@ (1 - yExact[[Complement[idx, #]]])) - 1] === 0 &];
    unitOK = AllTrue[subs,
      RootReduce[Times @@ ((1 - yExact[[#]])/(1 - yExact[[#]]^q))] =!= 0 &];
    Print["    EXACT: C_S * C_S^c == 1 for all ", Length[subs], " subsets: ", pairOK],
    Print["    |S^c| = ", Length[yExact] - q, " != q, no complementation pairing"]];
   Print[""]],
 {r, {2, 3, 3/2, 5/2, 4/3}}];
Print["  cross-check: C(3/2) from 2026-04-11 RUIN-THEORY-RATIONAL.md = 0.251848165836286"];
