PacletDirectoryLoad[FileNameJoin[{DirectoryName[$InputFileName], "..", "..", "..", "..", "Orbit"}]];
Needs["Orbit`"];
intSqrt[n_] := Module[{s = Floor[Sqrt[N[n, IntegerLength[n] + 20]]]}, While[s^2 > n, s--]; While[(s + 1)^2 <= n, s++]; s];
methA[d_] := Module[{cf = ContinuedFraction[Sqrt[d]], l}, l = Length@Last@cf;
  Numerator@Last@Convergents[Join[{First@cf}, Flatten@ConstantArray[Last@cf, 2]], If[OddQ[l], 2 l, l]]];
methB[d_] := Module[{n = 64, hit = Missing[], c},
  While[MissingQ[hit], c = Convergents[intSqrt[d 4^n]/2^n];
    hit = SelectFirst[c, Numerator[#]^2 - d Denominator[#]^2 == 1 &, Missing[]]; n *= 2];
  Numerator[hit]];
greedyDigit[d_, p_] := Module[{a = Max[1, Floor[1/(N[Sqrt[d], 40 + 2 IntegerLength[Denominator[p]]]/p - 1)] + 1]},
  While[(1 + 1/a)^2 p^2 >= d, a++]; While[a > 1 && (1 + 1/(a - 1))^2 p^2 < d, a--]; a];
methC[d_] := Module[{p = 1, hit = Missing[]},
  While[MissingQ[hit], p = p (1 + 1/greedyDigit[d, p]);
    hit = SelectFirst[Convergents[p], Numerator[#]^2 - d Denominator[#]^2 == 1 &, Missing[]]];
  Numerator[hit]];
methD[d_] := First@PellSolve[d];
tm[f_, d_] := Module[{t, r}, {t, r} = AbsoluteTiming@TimeConstrained[f[d], 120, $Aborted]; {If[r === $Aborted, ">120 s", ToString@NumberForm[1000 t, {7, 1}] <> " ms"], r}];
ds = NextPrime[#, 1] & /@ {10^4, 10^5, 10^6, 10^7, 10^8, 10^9};
ds = Table[Module[{q = NextPrime[10^e]}, While[Mod[q, 4] != 3, q = NextPrime[q]]; q], {e, 4, 9}];
Do[Module[{a = tm[methA, d], b, c, dd, l = Length@Last@ContinuedFraction[Sqrt[d]]},
  b = tm[methB, d]; c = tm[methC, d]; dd = tm[methD, d];
  Print["D=", d, " L=", l, " x1 digits ", IntegerLength[a[[2]]], ":  A exact CF ", a[[1]], " | B approx+Convergents ", b[[1]],
   " | C Cantor ", c[[1]], " | D PellSolve ", dd[[1]], " | agree: ", Union@Select[{a[[2]], b[[2]], c[[2]], dd[[2]]}, IntegerQ] // Length]], {d, ds}];
