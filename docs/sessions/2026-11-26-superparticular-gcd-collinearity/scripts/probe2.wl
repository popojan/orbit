(* Pre-registered probe 2 (README section 7): which denominators q feed the long lines *)
dir = DirectoryName[$InputFileName];
Get[FileNameJoin[{dir, "collinear.wl"}]];
LaunchKernels[4]; ParallelEvaluate[Get[FileNameJoin[{dir, "collinear.wl"}]]];
(* denominators q of the points on generic lines with >= mmin points, one list per line *)
tailQs[pts_, mmin_] := Module[{cod, m, M, B, ty, sel, L, H = hom[pts], P},
  {cod, m, M, B} = lineTable[pts]; ty = lineTypes[cod, M, B];
  sel = Pick[Range@Length@cod, (1 - Unitize[ty - 4]) UnitStep[m - mmin], 1];
  L = IntegerDigits[cod[[sel]], B, 3] - M;
  P = Transpose[Unitize[H . Transpose[L]]];
  Table[H[[Flatten@Position[P[[i]], 0], 3]], {i, Length@L}]];
qClass[q_] := Which[q == 2^IntegerExponent[q, 2], "pow2", PrimeQ[q], "oddPrime", EvenQ[q] && PrimeQ[q/2], "2*prime",
   OddQ[q], "oddComposite", True, "evenOther"];
classes = {"oddPrime", "pow2", "2*prime", "oddComposite", "evenOther"};
shares[qs_] := With[{c = Counts[qClass /@ Flatten[qs]], t = Length@Flatten[qs]}, N[Lookup[c, classes, 0]/Max[1, t]]];
DistributeDefinitions[tailQs, qClass, classes, shares];
Do[With[{n = nr[[1]], reps = nr[[2]], mmin = nr[[3]]}, Module[{pts = fareyPoints[n], act, nul, sa, sn, z, base},
   act = tailQs[pts, mmin]; sa = shares[act];
   With[{p = pts}, ParallelEvaluate[mk = nullCMaker[p]]];
   nul = With[{n0 = n, mm = mmin}, ParallelTable[SeedRandom[5000 n0 + r]; With[{t = tailQs[mk[], mm]}, {Length@t, Length@Flatten@t, shares[t]}], {r, reps}, Method -> "FinestGrained"]];
   sn = nul[[All, 3]]; z = (sa - Mean[sn])/StandardDeviation[sn];
   base = shares[{pts[[All, 1]] // Denominator}];
   Print["N=", n, " tail m>=", mmin, ": lines actual ", Length@act, " null ", N@Mean@nul[[All, 1]], "; points actual ", Length@Flatten@act, " null ", N@Mean@nul[[All, 2]]];
   Print["  classes ", classes];
   Print["  share all points ", Round[base, .001]];
   Print["  share tail actual ", Round[sa, .001], "  null ", Round[Mean@sn, .001], "  z ", Round[z, .1]];
   Print["  hits per class actual/null ", Round[(sa Length@Flatten@act)/(Mean@sn Mean@nul[[All, 2]]), .01]];
   Print["  top actual line q's: ", Sort@First@SortBy[act, -Length@# &]]]],
 {nr, {{80, 60, 11}, {100, 40, 13}, {120, 30, 16}}}];
CloseKernels[];
