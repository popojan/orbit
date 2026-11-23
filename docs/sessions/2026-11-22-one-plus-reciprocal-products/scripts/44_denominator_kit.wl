PacletDirectoryLoad[FileNameJoin[{DirectoryName[$InputFileName], "..", "..", "..", "..", "Orbit"}]];
Needs["Orbit`"];
ms[r_] := ms[r] = SuperparticularRepresentation[r, Method -> "MinimalSum", "Solver" -> "ILP"];
fOf[r_] := Total@KeyValueMap[(#1 - 1) #2 &, SuperparticularCoordinates[r]];
Do[Module[{m = Ceiling@Log2[p], kit, Ns, res},
   kit = ms[2^m/p];
   Ns = Select[Range[p + 1, 150], CoprimeQ[#, p] && Count[ms[#], 1] >= m &];
   res = Table[With[{pred = Sort@Join[kit, Drop[ms[n], m]]}, {n, pred === ms[n/p], Total[ms[n/p]] - fOf[n/p]}], {n, Ns}];
   Print["p=", p, " m=", m, " kit MinSum[2^m/p] = ", kit, " (defect ", Total[kit] - fOf[2^m/p], "); N tested ", Length[Ns],
    ", prediction exact in ", Count[res, {_, True, _}], ", defects seen ", Union[res[[All, 3]]],
    If[Count[res, {_, False, _}] > 0, ", first miss N=" <> ToString[SelectFirst[res, ! #[[2]] &][[1]]], ""]]], {p, {3, 5, 13, 37, 47, 59, 61, 97}}];
