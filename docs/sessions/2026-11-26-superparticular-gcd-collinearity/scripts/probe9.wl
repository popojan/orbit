(* Pre-registered probe 9 (README section 29): do pencil line lengths follow the prime-pair singular series? *)
dir = DirectoryName[$InputFileName]; data = FileNameJoin[{DirectoryName[dir], "data"}];
tot = Get[FileNameJoin[{data, "probe6-pencil16000.m"}]];
n = 16000;
(* line c has slope s = (c + 1)/(c - 1); probe 6 kept slopes of height <= 30 *)
cs = Select[Range[2, 60], Max[Numerator[#], Denominator[#]] <= 30 &[(# + 1)/(# - 1)] &];
len[c_] := Total[Lookup[tot, Key[{(c + 1)/(c - 1), #}], 0] & /@ {1, 2, 3}] + 1;
(* exact prime pairs on the line: X = p, Y = q primes, p - 1 = c (q - 1), Farey denominator <= n *)
den[p_, q_] := Denominator[(p/(p - 1))/(p/(p - 1) + q/(q - 1))];
pp[c_] := Count[Prime@Range[PrimePi[n]], q_ /; With[{p = c (q - 1) + 1}, p != q && PrimeQ[p] && den[p, q] <= n]];
sing[c_] := Times @@ ((# - 1)/(# - 2) & /@ Select[FactorInteger[c (c - 1)][[All, 1]], # > 2 &]);
w[c_] := N[sing[c] NIntegrate[1/(Log[t] Log[c t]), {t, 2, n/(2 c)}]];
rows = {#, len[#], pp[#], w[#]} & /@ cs;
Print["c, line length L_c, exact prime pairs P_c, Hardy-Littlewood weight w_c:"];
Do[Print["  ", r[[1]], "  ", r[[2]], "  ", r[[3]], "  ", Round[r[[4]], .1]], {r, rows}];
Print["Spearman(L, P) = ", Round[SpearmanRho[rows[[All, 2]], rows[[All, 3]]], .01], "   Spearman(L, w) = ", Round[SpearmanRho[rows[[All, 2]], rows[[All, 4]]], .01],
  "   Spearman(P, w) = ", Round[SpearmanRho[rows[[All, 3]], rows[[All, 4]]], .01], "   share of prime pairs in L: ", Round[N@Total[rows[[All, 3]]]/Total[rows[[All, 2]]], .001]];
(* post hoc: remove the common size trend (log-log fit in c) and correlate the residuals *)
resid[v_] := With[{x = N@Log[rows[[All, 1]]], y = N@Log[v]}, y - (Fit[Transpose[{x, y}], {1, z}, z] /. z -> x)];
rl = resid[rows[[All, 2]]]; rp = resid[rows[[All, 3]]]; rs = N@Log[sing /@ rows[[All, 1]]];
Print["detrended: Spearman(resid L, resid P) = ", Round[SpearmanRho[rl, rp], .01], "   Spearman(resid L, log S(c)) = ", Round[SpearmanRho[rl, rs], .01],
  "   Pearson(resid L, log S(c)) = ", Round[Correlation[rl, rs], .01]];
Print["largest positive / negative residuals of L (c, resid): ", Take[SortBy[Transpose[{rows[[All, 1]], Round[rl, .01]}], -Last[#] &], 4], " / ", Take[SortBy[Transpose[{rows[[All, 1]], Round[rl, .01]}], Last], 4]];
