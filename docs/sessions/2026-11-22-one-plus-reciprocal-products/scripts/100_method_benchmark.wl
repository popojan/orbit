(* §13: time per rational and mean length of the paclet methods, random m/n in (1,2) with b-bit n, 20 per b *)
PacletDirectoryLoad["/home/jan/github/orbit"]; Needs["Orbit`"];
SeedRandom[20261125];
meths = {{"Signed", {}}, {"TwoAdic", {}}, {"ParityDescent", {}}, {"HeightDescent", {"Constrained" -> False}}};
Do[With[{rs = Table[With[{n = RandomInteger[{2^(b - 1), 2^b - 1}]}, RandomInteger[{n + 1, 2 n - 1}]/n], 20]},
   Print["b=", b, ":  ", StringRiffle[Table[With[{t = AbsoluteTiming[TimeConstrained[
          Length /@ (SuperparticularRepresentation[#, Method -> mm[[1]], Sequence @@ mm[[2]]] & /@ rs), 60, $Aborted]]},
       mm[[1]] <> " " <> If[t[[2]] === $Aborted, "timeout(60s)",
         ToString[Round[1000 t[[1]]/20, 0.01]] <> " ms, len " <> ToString[Round[N@Mean[t[[2]]], 0.1]]]], {mm, meths}], "  |  "]]],
  {b, {16, 32, 64, 128, 256, 512, 1024}}]
