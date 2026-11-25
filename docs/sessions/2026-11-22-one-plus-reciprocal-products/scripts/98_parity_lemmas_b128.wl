(* §11 Q1: parity lemmas along paclet T_h orbits ("Constrained" -> False), 200 random r with 128-bit n, m < 4n *)
PacletDirectoryLoad["/home/jan/github/orbit"]; Needs["Orbit`"];
SeedRandom[20261125]; viol = 0; worst = 0; cnt = 0;
H[r_] := Max[Numerator[r], Denominator[r]]; evenQ[r_] := EvenQ[Numerator[r]] || EvenQ[Denominator[r]];
While[cnt < 200, With[{n = RandomInteger[{2^127, 2^128 - 1}]}, With[{m = RandomInteger[{n + 1, 4 n - 1}]},
  If[GCD[m, n] == 1, cnt++;
   Module[{x = m/n, y, k = 0, bad = False},
    While[x != 1, y = Orbit`Private`heightStep[x, False][[2]]; k++;
      If[evenQ[x], If[2 H[y] > H[x], bad = True], If[y != 1 && ! evenQ[y], bad = True]]; x = y];
    If[k > 2 Log2[H[m/n]], bad = True]; worst = Max[worst, N[k/Log2[H[m/n]]]]; If[bad, viol++]]]]]];
Print["b=128, 200 random (m < 4n): orbits with a violation: ", viol, ", max depth/log2 H = ", NumberForm[worst, 3]];
