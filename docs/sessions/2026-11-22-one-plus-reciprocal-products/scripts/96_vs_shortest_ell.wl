(* §8: least length ell(m/n) for data/96_samples.csv -> data/96_shortest.csv (m, n, ell or -1 on timeout) *)
PacletDirectoryLoad["/home/jan/github/orbit"]; Needs["Orbit`"];
dir = DirectoryName[$InputFileName];
rows = Import[FileNameJoin[{dir, "..", "data", "96_samples.csv"}], "CSV"];
out = Table[{r[[2]], r[[3]], With[{res = TimeConstrained[SuperparticularRepresentation[r[[2]]/r[[3]], Method -> "Shortest"], 30, $Aborted]},
    If[res === $Aborted, -1, Length[res]]]}, {r, rows}];
Export[FileNameJoin[{dir, "..", "data", "96_shortest.csv"}], out, "CSV"]; Print[Length[out], " done, timeouts: ", Count[out[[All, 3]], -1]];
