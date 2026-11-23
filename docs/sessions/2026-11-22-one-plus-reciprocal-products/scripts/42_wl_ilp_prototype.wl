PacletDirectoryLoad[FileNameJoin[{DirectoryName[$InputFileName], "..", "..", "..", "..", "Orbit"}]];
Needs["Orbit`"];
(* candidate table: a <= amax, a+1 composite, some coordinate of (a+1)/a negative *)
amax = 2^17;
{tTab, tab} = AbsoluteTiming@Reap[Do[If[! PrimeQ[a + 1],
      With[{c = SuperparticularCoordinates[(a + 1)/a]},
        If[AnyTrue[Values[c], Negative], Sow[{a, c, a - Total@KeyValueMap[(#1 - 1) #2 &, c], 1 - Total[c]}]]]], {a, 1, amax}]][[2, 1]];
Print["candidate table: ", Length[tab], " entries in ", Round[tTab, 0.1], " s"];
fOf[e_] := Total@KeyValueMap[(#1 - 1) #2 &, e];
ilpRep[r_] := Module[{e = SuperparticularCoordinates[r], base, U, sel, primes, row, mat, ub, dvec, lvec, n, ineq, x1, dOpt, x2, xs, w, d, lst},
  base = fOf[e];
  If[AllTrue[Values[e], NonNegative], Return[SuperparticularRepresentation[r, Method -> "MinimalSum"]]];
  U = (Numerator[r] + Denominator[r] - 1) (Numerator[r] - Denominator[r])/2 - base;
  sel = Select[tab, #[[3]] <= U &];
  primes = Union[Flatten[Keys /@ sel[[All, 2]]], Keys[e]];
  row = AssociationThread[primes -> Range@Length@primes];
  n = Length[sel];
  mat = SparseArray[Flatten[MapIndexed[Function[{c, j}, KeyValueMap[{row[#1], j[[1]]} -> #2 &, c]], sel[[All, 2]]], 1], {Length[primes], n}];
  ub = Lookup[e, primes, 0]; dvec = sel[[All, 3]]; lvec = sel[[All, 4]];
  ineq = {Join[-mat, IdentityMatrix[n, SparseArray]], Join[ub, ConstantArray[0, n]]};   (* -mat.x + ub >= 0, x >= 0 *)
  (* stage 1: least defect; stage 2: least length among those *)
  x1 = LinearOptimization[dvec, ineq, Integers] // Quiet;
  If[! VectorQ[x1, IntegerQ], Return[$Failed]];
  dOpt = dvec . x1;
  x2 = LinearOptimization[lvec, ineq, {{dvec}, {-dOpt}}, Integers] // Quiet;     (* dvec.x - dOpt == 0 *)
  xs = If[VectorQ[x2, IntegerQ], x2, x1];
  d = Flatten[MapThread[ConstantArray[#1, #2] &, {sel[[All, 1]], xs}]];
  w = DeleteCases[Merge[{e, -Merge[(sel[[#, 2]] xs[[#]]) & /@ Flatten@Position[xs, _?Positive], Total]}, Total], 0];
  lst = Sort@Join[d, SuperparticularRepresentation[FromSuperparticularCoordinates[w], Method -> "Signed"]];
  If[SuperparticularProduct[lst] =!= r, $Failed, lst]];
Do[With[{res = AbsoluteTiming@TimeConstrained[ilpRep[r], 600, $Aborted]},
  Print[r, ": ", If[ListQ[res[[2]]], {Total@res[[2]], res[[2]]}, res[[2]]], "  ", Round[res[[1]], 0.01], " s"]], {r, {20/9, 22/7, 83/23, 25/22, 1001/997, 10007/9973, 123457/98765}}];
sample = {3/2, 5/3, 7/4, 12/7, 9/5, 22/13, 5/2, 7/3, 4/3, 20/9, 112/81, 135/52, 41/18, 23/12, 13/7, 17/9, 25/13, 19/11};
Print["sample agreement with SuperparticularRepresentation MinimalSum: ",
  Count[sample, r_ /; ilpRep[r] === SuperparticularRepresentation[r, Method -> "MinimalSum"]], "/", Length[sample]];
