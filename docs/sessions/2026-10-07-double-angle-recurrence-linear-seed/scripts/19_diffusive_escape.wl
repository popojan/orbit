(* 19: H20(b) refined — median escape time from defect Delta0 at a random angle, 2000 samples, larger range of Delta0;
   compare with the zero-drift random-walk scale (L/sigma)^2, L = -ln Delta0, sigma^2 = pi^2/3, and with the lower bound L/ln 4 (max step). *)
esc = Compile[{{x0, _Real}, {y0, _Real}, {nmax, _Integer}},
  Module[{x = x0, y = y0, n = 0, xn = 0.}, While[n < nmax && x^2 + y^2 < 100., xn = 1 - 2 y^2; y = 2 x y; x = xn; n++]; n]];
SeedRandom[5];
Print["k, Delta0=10^-k, median T, mean T, quartiles, (L/sigma)^2, L/ln4"];
Do[Module[{r = Sqrt[1 + 10.^-k], ts, L = k Log[10.]},
  ts = Table[esc[r Cos[th], r Sin[th], 100000], {th, RandomReal[{0, 2 Pi}, 2000]}];
  Print[k, "  median ", Median[ts], "  mean ", N[Mean[ts], 4], "  quartiles ", Quantile[ts, {0.25, 0.75}], "   (L/sigma)^2 = ", N[L^2/(Pi^2/3), 3], "   L/ln4 = ", N[L/Log[4], 3], "   capped ", Count[ts, 100000]]], {k, {2, 4, 6, 8, 10, 12, 14}}];
Print["ratio median(k=14)/median(k=4) = ", N[Median[Table[esc[Sqrt[1 + 10.^-14] Cos[th], Sqrt[1 + 10.^-14] Sin[th], 100000], {th, RandomReal[{0, 2 Pi}, 2000]}]]/Median[Table[esc[Sqrt[1 + 10.^-4] Cos[th], Sqrt[1 + 10.^-4] Sin[th], 100000], {th, RandomReal[{0, 2 Pi}, 2000]}]], 3], "   quadratic law predicts (14/4)^2 = 12.3, linear 3.5"];
