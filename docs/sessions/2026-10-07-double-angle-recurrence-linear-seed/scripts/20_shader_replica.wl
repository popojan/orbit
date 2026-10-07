(* 20: Mathematica replica of fraktal.glsl (MODE 0, c = 0; and MODE 1, z0 = 0), with its orbit-trap interior colouring,
   so that the Shadertoy picture can be discussed; plus the distribution of the interior trap value. *)
figDir = DirectoryName[$InputFileName] <> "../figures/";
(* returns {iterations, r2 at exit, trap = min | |z|^2 - 1 |} *)
run = Compile[{{x0, _Real}, {y0, _Real}, {cr, _Real}, {ci, _Real}, {nmax, _Integer}},
  Module[{x = x0, y = y0, n = 0, xn = 0., r2 = x0^2 + y0^2, trap = 1.*^9},
    While[n < nmax && r2 < 4096., xn = 1 - 2 y^2 + cr; y = 2 x y + ci; x = xn; r2 = x^2 + y^2; trap = Min[trap, Abs[r2 - 1]]; n++]; {n, r2, trap}]];
palette[t_] := 0.5 + 0.5 Cos[2 Pi (t + {0, 0.33, 0.67})];
colour[{n_, r2_, trap_}, nmax_] := If[n < nmax,
  Module[{sn = n + 1 - Log2[0.5 Log[r2]/Log[64.]]}, palette[0.15 Sqrt[Max[sn, 0]] + 0.55] (0.6 + 0.4 Exp[-0.02 sn])],
  {0.02, 0.02, 0.04} + 0.6 palette[2 trap + 0.1] Exp[-3 trap]];
render[mode_, m_, zoom_, N0_, nmax_, name_] := Module[{img},
  img = Table[Module[{p = {zoom (2 (i - 1)/(N0 - 1) - 1), zoom (2 (j - 1)/(N0 - 1) - 1)}, res},
      res = If[mode == 0, run[p[[1]], p[[2]], m[[1]], m[[2]], nmax], run[m[[1]], m[[2]], p[[1]], p[[2]], nmax]];
      Clip[colour[res, nmax], {0, 1}]], {j, N0, 1, -1}, {i, 1, N0}];
  Export[figDir <> name, Image[img], ImageResolution -> 150]; Print["written ", name]];
render[0, {0., 0.}, 1.6, 700, 300, "shader-replica-mode0-c0.png"];       (* what Shadertoy shows without clicking *)
render[1, {0., 0.}, 1.6, 700, 300, "shader-replica-mode1-z0.png"];       (* MODE 1 without clicking: orbit of 0 = orbit of 1 + c *)
render[0, {-0.4, 0.3}, 1.6, 700, 300, "shader-replica-mode0-click.png"]; (* a click at c = -0.4 + 0.3 i, inside the fin *)
render[0, {0.2, 0.7}, 1.6, 700, 300, "shader-replica-mode0-click2.png"]; (* a click outside the fin *)
Print["interior trap statistics at c = 0 (points with r < 1, 300 steps): quantiles of min|Delta| ",
  Module[{vals}, SeedRandom[1]; vals = Table[Module[{r = Sqrt[RandomReal[]], th = RandomReal[{0, 2 Pi}]}, run[r Cos[th], r Sin[th], 0., 0., 300][[3]]], {4000}];
    {Quantile[vals, {0.1, 0.5, 0.9}], " fraction below 1e-6: ", N[Count[vals, _?(# < 1.*^-6 &)]/4000, 3], " fraction exactly 0 (hit the real axis / point 1): ", N[Count[vals, 0.]/4000, 3]}]];
Print["exterior points of the window never escaping within 300 steps at c = 0: ",
  Module[{cnt = 0, tot = 0}, Do[Module[{p = {1.6 (2 (i - 1)/399 - 1), 1.6 (2 (j - 1)/399 - 1)}}, If[p . p > 1, tot++; If[run[p[[1]], p[[2]], 0., 0., 300][[1]] == 300, cnt++]]], {j, 400}, {i, 400}]; {cnt, tot, N[cnt/tot, 3]}]];
