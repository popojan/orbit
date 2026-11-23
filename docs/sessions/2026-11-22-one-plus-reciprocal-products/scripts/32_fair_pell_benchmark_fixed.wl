PacletDirectoryLoad[FileNameJoin[{DirectoryName[$InputFileName], "..", "..", "..", "..", "Orbit"}]];
Needs["Orbit`"];
(* post hoc fix of method B (§24): the first CF term equal to 2 a0 closes the period of sqrt(d), so only one
   convergent is formed and checked; norm -1 (odd period) is squared: x1 = 2 p^2 + 1 *)
intSqrt[n_] := Module[{s = Floor[Sqrt[N[n, IntegerLength[n] + 20]]]}, While[s^2 > n, s--]; While[(s + 1)^2 <= n, s++]; s];
methA[d_] := Module[{cf = ContinuedFraction[Sqrt[d]], l}, l = Length@Last@cf;
  Numerator@Last@Convergents[Join[{First@cf}, Flatten@ConstantArray[Last@cf, 2]], If[OddQ[l], 2 l, l]]];
methBfix[d_] := Module[{n = 64, a0 = intSqrt[d], cf, pos, pq, res = Missing[]},
  While[MissingQ[res],
    cf = ContinuedFraction[intSqrt[d 4^n]/2^n];
    pos = FirstPosition[Rest[cf], 2 a0, {0}][[1]];      (* a_pos = 2 a0, L = pos *)
    If[pos > 0 && pos < Length[cf] - 3,
      pq = FromContinuedFraction[cf[[1 ;; pos]]];        (* p_{L-1}/q_{L-1} *)
      Switch[Numerator[pq]^2 - d Denominator[pq]^2, 1, res = Numerator[pq], -1, res = 2 Numerator[pq]^2 + 1]];
    n *= 2];
  res];
methD[d_] := First@PellSolve[d];
tm[f_, d_] := Module[{t, r}, {t, r} = AbsoluteTiming@TimeConstrained[f[d], 120, $Aborted];
  {If[r === $Aborted, ">120 s", ToString@NumberForm[1000 t, {7, 1}] <> " ms"], r}];
ds = Table[Module[{q = NextPrime[10^e]}, While[Mod[q, 4] != 3, q = NextPrime[q]]; q], {e, 4, 10}];
Do[Module[{a = tm[methA, d], b = tm[methBfix, d], dd = tm[methD, d]},
  Print["D=", d, " x1 digits ", IntegerLength[a[[2]]], ":  A exact CF ", a[[1]], " | B' approx + one convergent ", b[[1]],
   " | D PellSolve ", dd[[1]], " | agree: ", Length@Union@Select[{a[[2]], b[[2]], dd[[2]]}, IntegerQ]]], {d, ds}];
