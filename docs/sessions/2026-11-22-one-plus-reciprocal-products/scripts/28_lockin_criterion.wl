PacletDirectoryLoad[FileNameJoin[{DirectoryName[$InputFileName], "..", "..", "..", "..", "Orbit"}]];
Needs["Orbit`"];
(* finite admissible Cantor expansion of a rational T > 1: non-strict greedy. Digits square, so the full
   expansion can be astronomically large; stop once a digit exceeds bmax (then the last digit does too)
   and return the partial list with a marker. *)
finiteCantor[t_, bmax_] := Module[{r = t, out = {}, b},
  While[r > 1, b = Ceiling[1/(r - 1)]; AppendTo[out, b]; If[b > bmax, AppendTo[out, Infinity]; Break[]]; r = r b/(b + 1)]; out];
greedyDigit[d_, p_] := Module[{a = Max[1, Floor[1/(N[Sqrt[d], 40 + 2 IntegerLength[Denominator[p]]]/p - 1)] + 1]},
  While[(1 + 1/a)^2 p^2 >= d, a++]; While[a > 1 && (1 + 1/(a - 1))^2 p^2 < d, a--]; a];
observed[d_, ts_] := Module[{p = 1, hit = 0},
  While[p < Last[ts], If[MemberQ[ts, p], hit = First@FirstPosition[ts, p]; Break[]]; p = p (1 + 1/greedyDigit[d, p])];
  If[MemberQ[ts, p], First@FirstPosition[ts, p], hit]];
rows = Table[If[! SquareFreeQ[d] || IntegerQ@Sqrt[d], Nothing,
   Module[{x1, y1, xs, ys, ts, pred, obs, fc},
    {x1, y1} = PellSolve[d];
    xs = Table[ChebyshevT[n, x1], {n, 1, 3}]; ys = Table[y1 ChebyshevU[n - 1, x1], {n, 1, 3}];
    ts = (xs - 1)/ys;
    fc = MapThread[finiteCantor[#1, Floor@Sqrt[#2]] &, {ts, xs}];
    pred = FirstPosition[MapThread[#1 === {} || Last[#1]^2 <= #2 &, {fc, xs}], True, {0}][[1]];
    obs = observed[d, ts];
    {d, pred, obs, If[fc[[1]] === {}, -Infinity, If[Last[fc[[1]]] === Infinity, Infinity, N@Log10[Last[fc[[1]]]^2/x1]]], IntegerLength[x1], Length[fc[[1]]]}]], {d, 2, 1000}];
Print["squarefree D <= 1000: ", Length[rows], "; K1 agreement (lock-in index n or 0): ", Count[rows, r_ /; r[[2]] == r[[3]]], "/", Length[rows]];
Print["   disagreements: ", Select[rows, #[[2]] != #[[3]] &][[All, 1 ;; 3]]];
Print["   lock-in at n=1,2,3, none: ", Counts[rows[[All, 3]]]];
nl = Select[rows, #[[3]] == 0 &];
Print["K2 non-locked: the finite expansion of T_1 overshoots sqrt(x1) (early exit) in ", Count[nl, r_ /; r[[4]] === Infinity], " of ", Length[nl],
  "; the others have log10(b_m^2/x1) in ", MinMax@DeleteCases[nl[[All, 4]], Infinity]];
Print["   locked (n=1): log10(b_m^2/x1) range ", MinMax@N@DeleteCases[Select[rows, #[[3]] == 1 &][[All, 4]], -Infinity]];
Print["   length of the finite expansion of T_1: median locked ", Median@Select[rows, #[[3]] == 1 &][[All, 6]], ", non-locked ", Median[nl[[All, 6]]]];
