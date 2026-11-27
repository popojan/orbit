PacletDirectoryLoad[DirectoryName[$InputFileName, 5]]; << Orbit`;
med = SuperparticularMedian; T = SuperparticularAddress; G = SuperparticularGCD;
pred[a_] := med[a, 1 - a, 1] == 1 - a;
Print["F_1 endpoints: ", {Quiet@Check[pred[0], "err"], Quiet@Check[pred[1], "err"]}];
sel[k_] := Select[FareySequence[k], pred];
Print["S_101 = ", sel[101]];
Print["ratios k=2..22: ", Exp[Differences[Log[Table[Times @@ sel[k], {k, 1, 22}]]]]];
(* new elements per denominator *)
new[q_] := Select[Range[q - 1], CoprimeQ[#, q] && pred[#/q] &];
Do[If[new[q] =!= {}, Print[q, If[PrimeQ[q], " P", "  "], " numerators ", new[q], "  product ", Times @@ (new[q]/q)]], {q, 2, 60}];
(* integer form: q-k between k and q *)
between[k_, q_] := med[k, q - k, q] == q - k;
Print["integer form agrees to 120: ", And @@ Flatten@Table[If[CoprimeQ[k, q], pred[k/q] === between[k, q], True], {q, 2, 120}, {k, 1, q - 1}]];
(* (X,Y) form: gcd(XY, num T(x+y)) == Y *)
xy[a_] := With[{m = G[a, 1 - a]}, {T[a/m], T[(1 - a)/m]}];
Print["(X,Y) of S_60: ", {#, xy[#]} & /@ Select[sel[60], 0 < # < 1 &]];
cnt = Table[{q, Length[new[q]]}, {q, 2, 400}];
Print["count per q (nonzero), q<=120: ", Select[cnt, #[[2]] > 0 && #[[1]] <= 120 &]];
Print["total to 400: ", Total[cnt[[All, 2]]], "; composite q with elements: ", Select[cnt, #[[2]] > 0 && ! PrimeQ[#[[1]]] &][[All, 1]]];
Print["primes q<=400 with only numerator 1: ", Select[Prime[Range[2, PrimePi[400]]], new[#] === {1} &]];
