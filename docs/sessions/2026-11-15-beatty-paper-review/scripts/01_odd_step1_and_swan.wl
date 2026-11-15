(* Run: wolframscript -file 01_odd_step1_and_swan.wl — part of the paper review of 2026-11-15, see ../README.md *)
nPoly[p_, q_] := PolynomialQuotient[y^(p + q) - 2 y^q + 1, y - 1, y];
pairs = Select[Flatten[Table[{p, q}, {p, 2, 60}, {q, 1, p - 1}], 1], CoprimeQ @@ # && OddQ[Total[#]] && Total[#] <= 61 && # != {5, 2} &];
Print["odd p+q <= 61, coprime pairs: ", Length[pairs]];
(* Swan's trinomial discriminant, divided by N(1)^2 = (p-q)^2 *)
swan[p_, q_] := ((p + q)^(p + q) - 2^(p + q) p^p q^q)/(p - q)^2;
okDisc = AllTrue[pairs, Abs[Discriminant[nPoly @@ #, y]] == Abs[swan @@ #] &];
Print["|disc N| == |(p+q)^(p+q) - 2^(p+q) p^p q^q|/(p-q)^2 : ", okDisc];
Print["disc N odd for all: ", AllTrue[pairs, OddQ[swan @@ #] &]];
(* Step 1 at every prime r < 20000 dividing disc N *)
bad = {}; cnt = 0;
Do[Module[{p = pq[[1]], q = pq[[2]], d, f, rs},
   d = Abs[swan[p, q]]; rs = Select[Prime[Range[2, PrimePi[20000]]], Divisible[d, #] &];
   Do[cnt++;
     f = FactorList[nPoly[p, q], Modulus -> r];
     (* expected: exactly one repeated factor, linear, with exponent 2 *)
     With[{rep = Select[Rest[f], #[[2]] > 1 &]},
      If[! (Length[rep] == 1 && rep[[1, 2]] == 2 && Exponent[rep[[1, 1]], y] == 1 && ! Divisible[p q (p + q) (p - q), r]),
       AppendTo[bad, {p, q, r, f}]]], {r, rs}]], {pq, pairs}];
Print["(slope, ramified prime) cases tested: ", cnt, "   violations of Step 1: ", Length[bad]];
(* a prime not dividing disc must leave N squarefree; spot check *)
Print["squarefree mod 2 for all: ", AllTrue[pairs, FreeQ[FactorList[nPoly @@ #, Modulus -> 2][[All, 2]], _?(# > 1 &)] &]];
(* even p+q for contrast: disc even *)
Print["even p+q examples, v_2(disc N): ", Table[{pq, IntegerExponent[swan @@ pq, 2]}, {pq, {{3, 1}, {5, 1}, {5, 3}, {7, 3}, {9, 5}}}]];
