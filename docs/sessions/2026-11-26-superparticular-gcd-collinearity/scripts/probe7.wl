(* Pre-registered probe 7 (README section 27): actual counts on pencil lines vs the exact null C expectation; distribution of D/k *)
PacletDirectoryLoad[DirectoryName[$InputFileName, 5]]; << Orbit`;
n = 2000; cs = Table[SuperparticularCoordinates[k], {k, n}];
sg[k_, b_] := With[{c1 = cs[[k]], c2 = cs[[b]]}, Times @@ KeyValueMap[(#1/(#1 - 1))^Min[#2, Lookup[c2, #1, 0]] &, KeyIntersection[{c1, c2}][[1]]]];
cs2 = Range[2, 10];
act = AssociationThread[cs2, 0]; ex = AssociationThread[cs2, 0.]; dk = <||>;
Do[Module[{ks = Select[Range[1, Ceiling[q/2] - 1], CoprimeQ[#, q] &], s, nq, tot},
   If[ks =!= {}, s = sg[#, q - #] & /@ ks; nq = Counts[s]; tot = Length@ks;
    Scan[(dk[#] = Lookup[dk, #, 0] + 1) &, 1 - s/ks];
    Do[With[{t = ks - (q - 2 ks)/(c - 1)},
      act[c] += Count[s - t, 0];
      ex[c] += Total[Lookup[nq, #, 0] & /@ t]/N[tot]], {c, cs2}]]], {q, 3, n}];
Print["N = ", n, ": line c, actual count, exact null expectation, ratio"];
Do[Print["  c=", c, "  actual ", act[c] + 1, "  null E ", Round[ex[c] + 1, .1], "  ratio ", Round[(act[c] + 1)/(ex[c] + 1), .001]], {c, cs2}];
Print["D/k = 1 - 1/f(X): top values {value, share}: ", Take[{#[[1]], Round[N[#[[2]]/Total@dk], .0001]} & /@ SortBy[Normal@dk, -Last[#] &], 12]];
