(* Pre-registered control run (twin-control.md, D2): the three sides of the median triangle, the size of the meet, the 2-coordinate.
   Usage: wolframscript -file twin-side.wl Nmax kLo bHi nLo nHi     (test: 400 100 300 1000 20000) *)
Get[FileNameJoin[{DirectoryName[$InputFileName], "twin-lib.wl"}]];
{nMax, kLo, bHi, nLo, nHi} = ToExpression /@ $ScriptCommandLine[[2 ;; 6]];
snaps = Select[{50, 100, 200, 400}, # <= nMax &]; If[! MemberQ[snaps, nMax], AppendTo[snaps, nMax]];
data = FileNameJoin[{DirectoryName[DirectoryName[$InputFileName]], "data"}]; res = <|"args" -> {nMax, kLo, bHi, nLo, nHi}|>;
Do[Module[{ps, E, logs, tot = {0, 0, 0, 0}, snap = <||>, pairs, th, F, e2, legs},
   {ps, E, logs} = dense[sys, Max[nMax, bHi]];
   (* sides: g = a (k between b and q), g = 1 - a (b between k and q), g = 1 (q between k and b); all a in (0, 1) *)
   Do[Module[{ks = Select[Range[q - 1], CoprimeQ[#, q] &], rk, rb, rq, btw},
     rk = E[[ks]]; rb = E[[q - ks]]; rq = ConstantArray[E[[q]], Length@ks];
     btw[x_, y_, z_] := Total[UnitStep[(Min /@ ((y - x) (z - y)))]];
     tot += {btw[rb, rk, rq], btw[rk, rb, rq], btw[rk, rq, rb], Length@ks};
     If[MemberQ[snaps, q], snap[q] = tot]], {q, 2, nMax}];
   Print[sys, ": {g = a, g = 1 - a, g = 1, |F_N|} at N = ", snaps, ": ", snap /@ snaps, "; local exponents of |S_N| (g = 1 - a): ", N[Log2 /@ Ratios[(snap /@ Select[snaps, MemberQ[{50, 100, 200, 400}, #] &])[[All, 2]]], 3]];
   (* size of the meet of coprime integers kLo <= k < b <= bHi: theta = log(meet)/log k (float product of the coordinatewise minimum) *)
   pairs = Select[Flatten[Table[{k, b}, {k, kLo, bHi - 1}, {b, k + 1, bHi}], 1], CoprimeQ @@ # &];
   th = With[{rk = E[[pairs[[All, 1]]]], rb = E[[pairs[[All, 2]]]]}, ((rk + rb - Abs[rk - rb])/2) . logs/Log[N[pairs[[All, 1]]]]];
   F = Table[Lookup[coordsOf[sys, m], 2, 0], {m, nLo, nHi}]; e2 = N[F Log[sysReg[sys]["lam"][2]]/Log[Range[nLo, nHi]]];
   res[sys] = <|"sides" -> snap, "theta" -> Quantile[th, {1/4, 1/2, 3/4}], "thetaMin" -> Min[th], "thetaNeg" -> N@Mean[Boole[# < 0] & /@ th], "pairs" -> Length@pairs,
     "FoverLog" -> Mean[N[F/Log[Range[nLo, nHi]]]], "share2" -> Mean[e2], "share2quartiles" -> Quantile[e2, {1/4, 1/2, 3/4}]|>;
   Print["   theta = log(k meet b)/log k, coprime ", kLo, " <= k < b <= ", bHi, " (", Length@pairs, " pairs): quartiles ", Round[res[sys]["theta"], .001], ", min ", Round[Min[th], .001],
    ", share of meets < 1: ", res[sys]["thetaNeg"], ";  e_2(n)/log n mean ", Round[res[sys]["FoverLog"], .001], ", share of log n in the 2-coordinate: mean ", Round[res[sys]["share2"], .001],
    " quartiles ", Round[res[sys]["share2quartiles"], .001], " (", nLo, " <= n <= ", nHi, ")"];
   Put[res, FileNameJoin[{data, "twin-side-N" <> ToString[nMax] <> ".m"}]]], {sys, {"pratt", "rand", "twin"}}];
