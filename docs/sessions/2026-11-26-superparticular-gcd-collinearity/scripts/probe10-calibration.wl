(* Calibration for probe 10 (README section 32), exploratory and in-sample only: the pool Psi (forced line, X = 1 excluded
   automatically since B = k, A = q - k) and the points of the integer-c pencil lines already examined in section 29
   (c <= 28 and odd c <= 59), at N = 4000; plus the regression of the integer-c lengths at N = 16000 on class indicators.
   No non-integer c is read here. *)
dir = DirectoryName[$InputFileName]; data = FileNameJoin[{DirectoryName[dir], "data"}];
PacletDirectoryLoad[DirectoryName[$InputFileName, 5]]; << Orbit`;
n0 = 4000;
cs = Table[SuperparticularCoordinates[n], {n, n0}];
e2 = Lookup[#, 2, 0] & /@ cs;
sg[k_, b_] := With[{c1 = cs[[k]], c2 = cs[[b]]}, Times @@ KeyValueMap[(#1/(#1 - 1))^Min[#2, Lookup[c2, #1, 0]] &, KeyIntersection[{c1, c2}][[1]]]];
inC[c_] := IntegerQ[c] && (c <= 28 || (OddQ[c] && c <= 59));
bd[r_] := {Denominator[r], Numerator[r]};   (* psi = Delta/B  ->  {B, Delta} *)
{pool, pts} = Reap[Do[Do[If[CoprimeQ[k, q], With[{b = q - k}, With[{g = sg[k, b]},
        If[g == k, Sow[{k, b - k, e2[[b]] > e2[[k]]}, "pool"],     (* {B, Delta, n even?} of the pool element n = T(b/k) *)
         With[{c = (b - g)/(k - g)}, If[inC[c], Sow[<|"c" -> c, "px" -> bd[(k - g)/g], "py" -> bd[(b - g)/g], "q" -> q,
              "par" -> {If[e2[[k]] > e2[[b]], "e", "o"], If[e2[[b]] > e2[[k]], "e", "o"]}|>, "line"]]]]]]], {k, 1, Ceiling[q/2] - 1}], {q, 3, n0}], {"pool", "line"}][[2, All, 1]];
Print["N = ", n0, ": pool ", Length[pool], " elements, ", Length[pts], " points on the ", Length@Union[#c & /@ pts], " integer lines"];
(* --- structure lemma (Prop. 2) on the integer lines *)
u2[r_] := r["px"][[1]]/r["py"][[1]]; u1[r_] := r["py"][[2]]/r["px"][[2]];
Print["Prop. 2 on these points: types integral ", AllTrue[pts, IntegerQ[u1[#]] && IntegerQ[u2[#]] &], ", u1 u2 = c ", AllTrue[pts, u1[#] u2[#] == #c &],
  ", u2 = gcd(B_X, c) ", AllTrue[pts, u2[#] == GCD[#px[[1]], #c] &], ", q = 2 B_X + (c + 1) Delta_X ", AllTrue[pts, #q == 2 #px[[1]] + (#c + 1) #px[[2]] &]];
Print["prime c: {c, points with u2 = 1, points with u2 = c}: ", Table[{c, Count[pts, r_ /; r["c"] == c && u2[r] == 1], Count[pts, r_ /; r["c"] == c && u2[r] == c]}, {c, Select[Range[3, 59], PrimeQ]}]];
(* --- parity types by v_2(c) *)
Print["v_2(c): lines, points, share odd-odd, share X odd Y even, share X even"];
Do[With[{r = Select[pts, IntegerExponent[#c, 2] == v &]}, Print["  ", v, ": ", Length@Union[#c & /@ r], " ", Length[r], " ", Round[N@Count[r, x_ /; x["par"] == {"o", "o"}]/Length[r], .001], " ",
    Round[N@Count[r, x_ /; x["par"] == {"o", "e"}]/Length[r], .001], " ", Round[N@Count[r, x_ /; x["par"][[1]] == "e"]/Length[r], .001]]], {v, 0, 4}];
(* --- strata at odd l *)
strat[l_][{bb_, dd_}] := Which[Divisible[bb, l], "inf", Divisible[dd, l], "one", Divisible[bb + dd, l], "zero", True, "star"];
show[l_, name_, cond_] := With[{r = Select[pts, cond[#c] &]}, With[{cc = Counts[{strat[l][#px], strat[l][#py]} & /@ r]}, With[{diag = Lookup[cc, Key[{"inf", "inf"}], 0] + Lookup[cc, Key[{"one", "one"}], 0]},
     With[{ss = N@Lookup[cc, Key[{"star", "star"}], 0]/diag, cr = N[Lookup[cc, Key[{"star", "zero"}], 0] + Lookup[cc, Key[{"zero", "star"}], 0]]/diag},
      Print["  l = ", l, " ", name, " (", Length[r], " points, ", Length@Union[#c & /@ r], " lines): pairs ", Reverse@SortBy[Normal@cc, Last], "; (star,star)/diag = ", Round[ss, .001], ", cross/diag = ", Round[cr, .001]]; {ss, cr}]]]];
Print["stratum pairs (X, Y) by class of c:"];
Do[With[{sp = show[l, "l | c - 1", Function[c, Divisible[c - 1, l]]], ge = show[l, "generic", Function[c, ! Divisible[c (c - 1), l]]]},
   Print["    ratio of (star,star)/diag special : generic = ", If[ge[[1]] > 0, Round[sp[[1]]/ge[[1]], .001], "-"], " (P^1 count: ", If[l > 3, N[(l - 2)/(l - 3), 4], "-"], "); t = ", Round[If[l > 3, (l - 3) ge[[2]]/ge[[1]], ge[[2]]/sp[[1]]], .01],
    "; R_l = (1 + ss_special)/(1 + ss_generic + cross) = ", Round[(1 + sp[[1]])/(1 + ge[[1]] + ge[[2]]), .001]]], {l, {3, 5, 7, 11, 13}}];
Do[show[l, "l || c", Function[c, IntegerExponent[c, l] == 1]], {l, {3, 5, 7}}];
(* --- pool: density law and strata *)
dens = Flatten[Table[With[{n = Count[pool, p_ /; 2^i <= p[[1]] < 2^(i + 1) && 2^j <= p[[2]] < 2^(j + 1)]}, {i Log[2.], j Log[2.], Log[n/(6/Pi^2 2.^(i + j))]}], {i, 3, 9}, {j, 3, 9}], 1];
fit = LinearModelFit[dens, {x, y}, {x, y}];
Print["pool density in dyadic boxes 8 <= B, Delta < 1024: log density = ", Round[fit["BestFitParameters"], .01], " . {1, log B, log Delta}, R^2 = ", Round[fit["RSquared"], .001]];
haar[l_][s_] := If[s == "star", (l - 2)/(l + 1), 1/(l + 1)];
small = Select[pool, 3 #[[2]] < #[[1]] &];
Do[Print["pool strata relative to Haar, l = ", l, ": all ", KeyValueMap[#1 -> Round[N[#2/Length[pool]/haar[l][#1]], .01] &, KeySort@Counts[strat[l][Most[#]] & /@ pool]],
   ";  small side (3 Delta < B) ", KeyValueMap[#1 -> Round[N[#2/Length[small]/haar[l][#1]], .01] &, KeySort@Counts[strat[l][Most[#]] & /@ small]]], {l, {3, 5, 7}}];
Print["pool: share of even n ", Round[N@Count[pool, {_, _, True}]/Length[pool], .001], "; small side: ", Length[small], " elements, even ", Count[small, {_, _, True}]];
tail = Table[N@Count[small, p_ /; IntegerExponent[p[[1]], 2] >= v + 1]/Length[small], {v, 1, 6}];
Print["small side: r_v = share with v_2(B) >= v + 1, v = 1..6: ", Round[tail, .01]];
Print["Phi_2(v) = 1 - 0.40 (1 - r_v): log Phi_2 = ", Round[Log[1 - 0.40 (1 - tail)], .01], ";  predicted odd-odd share 0.40 r_v/Phi_2: ", Round[0.40 tail/(1 - 0.40 (1 - tail)), .01]];
(* --- in-sample regression of the integer-c lengths at N = 16000 (data of probe 6) *)
tot = Get[FileNameJoin[{data, "probe6-pencil16000.m"}]];
ci = Select[Range[2, 60], Max[Numerator[#], Denominator[#]] <= 30 &[(# + 1)/(# - 1)] &];
len[c_] := Total[Lookup[tot, Key[{(c + 1)/(c - 1), #}], 0] & /@ {1, 2, 3}];
row[c_] := {1, Log[c], Boole[Divisible[c, 3]], Boole[Divisible[c - 1, 3]], Boole[Divisible[c, 5]], Boole[Divisible[c - 1, 5]], Boole[Divisible[c, 7]], Boole[Divisible[c - 1, 7]], Min[IntegerExponent[c, 2], 4]};
lm = LinearModelFit[{row /@ ci, N@Log[len /@ ci]}];
Print["integer c, N = 16000 (43 lines): log L ~ {1, log c, [3|c], [3|c-1], [5|c], [5|c-1], [7|c], [7|c-1], min(v_2(c),4)}:"];
Print["  coefficients ", Round[lm["BestFitParameters"], .01], "  standard errors ", Round[lm["ParameterErrors"], .01], "  R^2 ", Round[lm["RSquared"], .001]];
sing[c_] := Times @@ ((# - 1)/(# - 2) & /@ Select[FactorInteger[c (c - 1)][[All, 1]], # > 2 &]);
lm2 = LinearModelFit[{{1, Log[#], Log[sing[#]]} & /@ ci, N@Log[len /@ ci]}];
Print["  for comparison {1, log c, log S(c)}: ", Round[lm2["BestFitParameters"], .01], "  R^2 ", Round[lm2["RSquared"], .001]];
