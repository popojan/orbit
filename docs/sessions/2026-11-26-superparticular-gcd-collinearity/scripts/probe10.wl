(* Pre-registered probe 10, primary test (README section 32): the non-integer pencil lines of probe 6 (N = 16000).
   Does the dependence of the line length on c follow the type/strata heuristic or S(c) alone?  H46-H49, H61. *)
dir = DirectoryName[$InputFileName]; data = FileNameJoin[{DirectoryName[dir], "data"}];
tot = Get[FileNameJoin[{data, "probe6-pencil16000.m"}]];
len[s_] := Total[Lookup[tot, Key[{s, #}], 0] & /@ {1, 2, 3}];
slopes = DeleteCases[Union[Keys[tot][[All, 1]]], 1];
cOf[s_] := (s + 1)/(s - 1);
all = Select[slopes, ! IntegerQ[cOf[#]] &];
lines = Select[all, len[#] >= 30 &];
Print["non-integer lines: ", Length[all], ", with L >= 30: ", Length[lines], " (excluded: ", {cOf[#], len[#]} & /@ Complement[all, lines], ")"];
cv = cOf /@ lines; uu = Numerator[cv]; ww = Denominator[cv]; y = N@Log[len /@ lines];
(* 2-adic factor: Phi_2(v) = 1 - 0.40 (1 - r_v), r_v from the pool (calibration), v >= 4 treated as 4 *)
phi2[v_] := {1., 0.96, 0.896, 0.808, 0.732}[[Min[v, 4] + 1]];
ind[l_] := {Boole[Divisible[uu, l]], Boole[Divisible[ww, l]], Boole[Divisible[uu - ww, l]]};
{u3, w3, d3} = ind[3]; {u5, w5, d5} = ind[5]; {u7, w7, d7} = ind[7];
zp = Log[phi2 /@ IntegerExponent[uu, 2]]; zm = Log[phi2 /@ IntegerExponent[ww, 2]];
Print["class sizes {l | u, l | w, l | u - w}: l = 3 ", Total /@ {u3, w3, d3}, ", l = 5 ", Total /@ {u5, w5, d5}, ", l = 7 ", Total /@ {u7, w7, d7},
  "; v_2(u) = 1, 2, 3, 4: ", Table[Count[IntegerExponent[uu, 2], v], {v, 4}], "; v_2(w) = 1, 2, 3: ", Table[Count[IntegerExponent[ww, 2], v], {v, 3}]];
names = {"1", "log u", "log w", "a3 [3|u]", "b3 [3|w]", "d3 [3|u-w]", "a5", "b5", "d5", "a7", "b7", "d7", "kappa+ (log Phi_2(v_2 u))", "kappa- (log Phi_2(v_2 w))"};
x = Transpose[{1 + 0 uu, Log[N@uu], Log[N@ww], u3, w3, d3, u5, w5, d5, u7, w7, d7, zp, zm}];
lm = LinearModelFit[{x, y}];
beta = lm["BestFitParameters"]; cov = lm["CovarianceMatrix"];
Print["regression R1 (", Length[lines], " lines), R^2 = ", Round[lm["RSquared"], .001], ", residual sd = ", Round[Sqrt[lm["EstimatedVariance"]], .001]];
Do[Print["  ", names[[i]], " = ", Round[beta[[i]], .001], " +- ", Round[Sqrt[cov[[i, i]]], .001]], {i, Length[names]}];
lin[w_] := {Round[w . beta, .001], Round[Sqrt[w . cov . w], .001]};
vec[rules_] := ReplacePart[ConstantArray[0, 14], rules];
Print["H46  A  = mean_l (a_l - d_l) = ", lin[vec[{4 -> 1/3, 7 -> 1/3, 10 -> 1/3, 6 -> -1/3, 9 -> -1/3, 12 -> -1/3}]], "   (confirmed if >= 0.08, falsified if <= 0.03; S(c) alone: 0)"];
Print["H47  Bm = mean_l (b_l - d_l) = ", lin[vec[{5 -> 1/3, 8 -> 1/3, 11 -> 1/3, 6 -> -1/3, 9 -> -1/3, 12 -> -1/3}]], "   (confirmed if >= 0.08, falsified if <= 0.03)"];
Print["H48  d3 = ", lin[vec[{6 -> 1}]], ", (d5 + d7)/2 = ", lin[vec[{9 -> 1/2, 12 -> 1/2}]], "   (confirmed if d3 in [-0.05, 0.13] and (d5+d7)/2 in [-0.10, 0.035]; falsified if d3 >= 0.17 or (d5+d7)/2 >= 0.06)"];
Print["     also: (a5 + a7)/2 = ", lin[vec[{7 -> 1/2, 10 -> 1/2}]], ", a3 = ", lin[vec[{4 -> 1}]], ", (b5 + b7)/2 = ", lin[vec[{8 -> 1/2, 11 -> 1/2}]], ", b3 = ", lin[vec[{5 -> 1}]]];
Print["H49  kappa+ = ", lin[vec[{13 -> 1}]], "   (confirmed if in [0.5, 1.5]; falsified if <= 0.2 or >= 2);  kappa- = ", lin[vec[{14 -> 1}]], " (reported only)"];
(* H61: two fully specified predictors, trend {1, log u, log w} fitted to each *)
sing[c_] := Times @@ ((# - 1)/(# - 2) & /@ Select[FactorInteger[Numerator[c] Denominator[c] (Numerator[c] - Denominator[c])][[All, 1]], # > 2 &]);
mS = 0.29 Log[N[sing /@ cv]];
mT = 0.21 (u3 + w3) + 0.27 (u5 + w5) + 0.16 (u7 + w7) + 0.055 d3 - 0.03 d5 - 0.02 d7 + zp + zm;
tr = Transpose[{1 + 0 uu, Log[N@uu], Log[N@ww]}];
res[v_] := v - tr . LeastSquares[tr, v];
rss[v_] := Total[res[v]^2];
r0 = rss[y]; rS = rss[y - mS]; rT = rss[y - mT];
Print["H61  RSS after the trend: none ", Round[r0, .01], ", S(c) alone ", Round[rS, .01], ", type/strata ", Round[rT, .01], ";  RSS_T/RSS_S = ", Round[rT/rS, .001], "   (confirmed if <= 0.90, falsified if >= 1)"];
Print["     share of detrended variance explained: S alone ", Round[1 - rS/r0, .001], ", type/strata ", Round[1 - rT/r0, .001],
  ";  Spearman(resid log L, resid M_S) = ", Round[SpearmanRho[res[y], res[mS]], .01], ", Spearman(resid log L, resid M_T) = ", Round[SpearmanRho[res[y], res[mT]], .01]];
(* secondary: class means of the trend-only residuals *)
r = res[y];
Do[With[{i = ind[l]}, Print["  l = ", l, ": mean residual  l|u ", Round[Mean@Pick[r, i[[1]], 1], .001], "  l|w ", Round[Mean@Pick[r, i[[2]], 1], .001], "  l|u-w ", Round[Mean@Pick[r, i[[3]], 1], .001],
    "  generic ", Round[Mean@Pick[r, Total[i], 0], .001]]], {l, {3, 5, 7, 11, 13}}];
Print["  mean residual by v_2(u) = 0..4 (w odd): ", Table[With[{p = Pick[r, MapThread[#1 == v && OddQ[#2] &, {IntegerExponent[uu, 2], ww}]]}, If[p === {}, "-", Round[Mean[p], .001]]], {v, 0, 4}],
  ";  by v_2(w) = 1..3: ", Table[With[{p = Pick[r, IntegerExponent[ww, 2], v]}, If[p === {}, "-", Round[Mean[p], .001]]], {v, 1, 3}]];
