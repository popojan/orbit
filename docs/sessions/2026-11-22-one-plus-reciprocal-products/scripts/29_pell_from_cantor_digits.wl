PacletDirectoryLoad[FileNameJoin[{DirectoryName[$InputFileName], "..", "..", "..", "..", "Orbit"}]];
Needs["Orbit`"];
greedyDigit[d_, p_] := Module[{a = Max[1, Floor[1/(N[Sqrt[d], 40 + 2 IntegerLength[Denominator[p]]]/p - 1)] + 1]},
  While[(1 + 1/a)^2 p^2 >= d, a++]; While[a > 1 && (1 + 1/(a - 1))^2 p^2 < d, a--]; a];
(* from the greedy partial products only: continued fraction of P_j, first convergent p/q with p^2 - d q^2 = 1 *)
pellFromDigits[d_, jmax_] := Module[{p = 1, j = 0, c, hit},
  While[j < jmax,
    p = p (1 + 1/greedyDigit[d, p]); j++;
    c = Convergents[p];
    hit = SelectFirst[c, Numerator[#]^2 - d Denominator[#]^2 == 1 &, Missing[]];
    If[! MissingQ[hit], Return[{j, Numerator[hit], IntegerLength@Denominator[p]}, Module]]];
  Missing[]];
Do[With[{x1 = PellSolve[d][[1]], r = pellFromDigits[d, 14]},
  Print["D=", d, " (period ", Length@Last@ContinuedFraction[Sqrt[d]], ", x1 has ", IntegerLength[x1], " digits): found after j = ", r[[1]],
   " greedy factors, equals x1: ", r[[2]] == x1, ", denominator of P_j has ", r[[3]], " digits"]], {d, {7, 94, 109, 151, 661, 919}}];
