PacletDirectoryLoad[FileNameJoin[{DirectoryName[$InputFileName], "..", "..", "..", "..", "Orbit"}]];
Needs["Orbit`"];
ms[r_] := ms[r] = SuperparticularRepresentation[r, Method -> "MinimalSum"];
Do[Module[{L = LCM @@ Range[m], classes, res},
   classes = Select[Range[0, L - 1], CoprimeQ[#, m] &];
   res = Table[Module[{ns = Select[Range[40, 220], Mod[#, L] == rho && CoprimeQ[#, m] &], ls, aff, slope},
      If[Length[ns] < 3, Nothing,
       ls = ms[1 + m/#] & /@ Take[ns, 3];
       aff = SameQ @@ (Length /@ ls) && (ls[[2]] - ls[[1]]) == (ls[[3]] - ls[[2]]);
       slope = (Total[ls[[2]]] - Total[ls[[1]]])/L;
       {rho, aff, slope, ls[[1]]}]], {rho, classes}];
   Print["m=", m, " L=", L, ": classes tested ", Length[res], ", affine ", Count[res, {_, True, _, _}],
    ", slopes ", Union[res[[All, 3]]], ", example {class, list at first n}: ", res[[1, {1, 4}]]]], {m, 1, 6}];
