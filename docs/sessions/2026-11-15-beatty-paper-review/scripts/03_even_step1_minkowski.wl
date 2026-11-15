(* Run: wolframscript -file 03_even_step1_minkowski.wl — part of the paper review of 2026-11-15, see ../README.md *)
nPoly[p_, q_] := PolynomialQuotient[y^(p + q) - 2 y^q + 1, y - 1, y];
ev = Select[Flatten[Table[{p, q}, {p, 3, 79, 2}, {q, 1, p - 2, 2}], 1], CoprimeQ @@ # && Total[#] <= 80 &];
uOf[{p_, q_}] := With[{h = (p + q)/2, d = (p - q)/2}, (p^p q^q - h^(2 h))/d^2];
bad = {}; cnt = 0;
Do[Module[{p = pq[[1]], q = pq[[2]], u, rs, f},
   u = uOf[pq]; rs = Select[Prime[Range[2, PrimePi[20000]]], Divisible[u, #] &];
   Do[cnt++; f = FactorList[nPoly[p, q], Modulus -> r];
     With[{rep = Select[Rest[f], #[[2]] > 1 &]},
      If[! (Length[rep] == 1 && rep[[1, 2]] == 2 && Exponent[rep[[1, 1]], y] == 1), AppendTo[bad, {p, q, r}]]], {r, rs}]], {pq, ev}];
Print["even p+q <= 80: ", Length[ev], " slopes, ", cnt, " (slope, odd prime | disc) cases; violations of Step 1: ", Length[bad]];
(* Minkowski: (m^m/m!)^2 (Pi/4)^m > 2^(m-1) for m = 2..400 *)
Print["Minkowski bound exceeds 2^(m-1) for 2 <= m <= 400: ", AllTrue[Range[2, 400], N[(#^#/#!)^2 (Pi/4)^#, 30] > 2^(# - 1) &]];
