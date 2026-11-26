PacletDirectoryLoad[DirectoryName[$InputFileName, 5]]; << Orbit`;
med = SuperparticularMedian;
abc = Flatten[Table[If[CoprimeQ[k, q], {k, q - k, q}, Nothing], {q, 3, 400}, {k, 1, Floor[q/2]}], 1];
bad = Select[abc, ! IntegerQ[med @@ #] &];
Print["abc triples (k, q-k, q), q <= 400: ", Length@abc, ", non-integer medians: ", Length@bad, " ", Take[bad, UpTo[5]]];
pc = Select[Subsets[Range[2, 60], {3}], CoprimeQ @@ # && #[[1]] + #[[2]] != #[[3]] &];
badpc = Select[pc, ! IntegerQ[med @@ #] &];
Print["pairwise coprime non-abc triples <= 60: ", Length@pc, ", non-integer medians: ", Length@badpc, " e.g. ", {#, med @@ #} & /@ Take[badpc, UpTo[5]]];
