(* Run: wolframscript -file 04_reviewer_numbers.wl — part of the paper review of 2026-11-15, see ../README.md *)
PacletDirectoryLoad[FileNameJoin[{DirectoryName[$InputFileName], "..", "..", "..", "..", "Orbit"}]]; << Orbit`
cc[a_] := BeattyBarrierConstant[a, WorkingPrecision -> 60];
Check[
 phi = cc[GoldenRatio];
 Print["C(phi) = ", N[phi, 30]];
 Do[Print[r, "  |C(r) - C(phi)| = ", ScientificForm[N[Abs[cc[r] - phi], 4]], "   ", If[r > GoldenRatio, "above", "below"]], {r, {144/89, 233/144, 377/233}}];
 Do[With[{c = cc[r], j = N[BeattyBarrierJump[r], 30]},
   Print[r, "  C = ", N[c, 7], "  C- = ", N[c - j, 7], "  J = ", N[j, 4], "  q^2 J = ", N[Denominator[r]^2 j, 4]]], {r, {3/2, 4/3, 5/3, 6/5, 7/5, 8/5, 10/7}}],
 Print["error in evaluation"]]
