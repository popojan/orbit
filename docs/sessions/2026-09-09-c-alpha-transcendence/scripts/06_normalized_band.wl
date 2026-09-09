(* 06_normalized_band.wl -- normalized position t = (C - L)/(U - L) in the smooth
   band, t^- for left limits; tests H-N1..H-N3 of README.md and renders
   figures/normalized-band.png via a standalone TikZ document.
   Run: wolframscript -file 06_normalized_band.wl *)

Off[General::stop]; Off[N::precsm];
SetDirectory["/home/jan/github/orbit/docs/sessions/2026-09-09-c-alpha-transcendence"];

rho0[a_] := r /. FindRoot[r^(a + 1) - 2 r + 1 == 0, {r, 0.7, 0.5001, 0.9999}, WorkingPrecision -> 30];
uCurve[a_] := 1 - rho0[a];
lCurve[a_] := (1 - rho0[a]^a)/2;
hCol1[a_] := With[{r0 = rho0[a]}, (1 - r0^(1 - FractionalPart[a]))/(1 - r0)];
limitLaw[a_] := 2 - 2^FractionalPart[a];

bothSystems[pp_Integer, qq_Integer, wp_] := Module[
  {alpha = pp/qq, rise, poly, rts, amps, mat, matMod, cStd, cMod, s0 = Floor[pp/qq], j0},
  j0 = Mod[1, qq];
  rise = Table[Floor[alpha (j + 1)] - Floor[alpha j], {j, 0, qq - 1}];
  poly = (2 tVar - 1)^qq - tVar^(pp + qq);
  rts = Select[tVar /. NSolve[poly == 0, tVar, WorkingPrecision -> wp], Abs[#] < 1 - 10^-12 &];
  If[Length[rts] != qq, Return[$Failed]];
  amps = Table[If[j == 0, 1, Product[(2 rts[[i]] - 1)/rts[[i]]^(rise[[m + 1]] + 1), {m, 0, j - 1}]], {j, 0, qq - 1}, {i, qq}];
  mat = Table[amps[[j + 1, i]]/rts[[i]], {j, 0, qq - 1}, {i, qq}];
  cStd = LinearSolve[mat, ConstantArray[1, qq]];
  matMod = Table[If[j == 0, amps[[1, i]], amps[[j + 1, i]]/rts[[i]]], {j, 0, qq - 1}, {i, qq}];
  cMod = LinearSolve[matMod, ConstantArray[1, qq]];
  Re[{(1 - Sum[cStd[[i]] amps[[j0 + 1, i]] rts[[i]]^s0, {i, qq}])/2,
      (1 - Sum[cMod[[i]] amps[[j0 + 1, i]] rts[[i]]^s0, {i, qq}])/2}]];

tNorm[s_] := Module[{p = Numerator[s], q = Denominator[s], r, lo, up},
  lo = lCurve[s]; up = uCurve[s];
  r = If[q == 1, {up, lo}, bothSystems[p, q, 30]];
  {N[s, 6], N[(r[[1]] - lo)/(up - lo), 6], N[(r[[2]] - lo)/(up - lo), 6]}];

slopes = Sort[Select[DeleteDuplicates[Flatten[Table[p/q, {q, 1, 12}, {p, q + 1, Floor[51 q/10]}]]], 1 < # <= 51/10 &]];
Print["slopes: ", Length[slopes]];
vals = Table[tNorm[s], {s, slopes}];
nonInt = Select[vals, Denominator[Rationalize[#[[1]], 10^-8]] > 1 &];
Print["t range at non-integers: ", MinMax[nonInt[[All, 2]]], "   t^- range: ", MinMax[nonInt[[All, 3]]]];
Print["H-N1 sign: fraction of non-integer slopes with t > h(alpha): ",
  N[Count[nonInt, x_ /; x[[2]] > hCol1[Rationalize[x[[1]], 10^-8]]]/Length[nonInt], 3]];

Print["=== H-N2: t(k + f) for f = 1/2, 1/3, 2/3 ==="];
Do[Print["f = ", f, "  limit 2-2^f = ", N[2 - 2^f, 5], ":  ",
   Table[{k, N[tNorm[k + f][[2]], 4]}, {k, 1, 12}]], {f, {1/2, 1/3, 2/3}}];
Print["=== H-N3: normalized jump t - t^- at k+1/2 ==="];
Print[Table[{k, N[tNorm[k + 1/2][[2]] - tNorm[k + 1/2][[3]], 3]}, {k, 1, 8}]];

(* ---- figure ---- *)
fmt[x_] := ToString[NumberForm[N[x, 6], {7, 5}, ExponentFunction -> (Null &)]];
coord[pts_] := StringJoin[Riffle[Table["(" <> fmt[p[[1]]] <> "," <> fmt[p[[2]]] <> ")", {p, pts}], " "]];
wrap[s_, n_: 6] := StringJoin[Riffle[Map[StringJoin[Riffle[#, " "]] &, Partition[StringSplit[s, " "], UpTo[n]]], "\n    "]];
hSeg[k_] := Table[{N[k + f, 6], N[hCol1[k + f], 6]}, {f, 0, 99/100, 1/100}];
limSeg[k_] := Table[{N[k + f, 6], N[limitLaw[k + f], 6]}, {f, 0, 99/100, 1/100}];
hPlots = StringJoin[Table["\\addplot[red!60!black, thin] coordinates {\n    " <> wrap[coord[hSeg[k]]] <> "\n  };\n", {k, 1, 5}]];
limPlots = StringJoin[Table["\\addplot[gray, dashed, thin] coordinates {\n    " <> wrap[coord[limSeg[k]]] <> "\n  };\n", {k, 1, 5}]];
tex = "\\documentclass{article}\\usepackage{amsmath,amssymb}\\usepackage{tikz}\\usepackage{pgfplots}\\pgfplotsset{compat=1.18}\\usepackage[margin=1cm]{geometry}\\pagestyle{empty}
\\begin{document}
\\begin{tikzpicture}
\\begin{axis}[width=15cm, height=8cm, xlabel={slope $\\alpha$}, ylabel={$t = (C-L)/(U-L)$},
  xmin=1, xmax=5.1, ymin=0, ymax=1.02, xtick={1,1.5,2,2.5,3,3.5,4,4.5,5}, grid=major, grid style={gray!20}]
" <> hPlots <> limPlots <> "
\\addplot[only marks, mark=o, mark size=1.1pt, blue!50!black, mark options={line width=0.4pt}] coordinates {
    " <> wrap[coord[nonInt[[All, {1, 3}]]]] <> "
  };
\\addplot[only marks, mark=*, mark size=0.9pt, blue!70!black] coordinates {
    " <> wrap[coord[vals[[All, {1, 2}]]]] <> "
  };
\\node[red!60!black, font=\\footnotesize, anchor=west] at (axis cs:1.05,0.12) {red: column-1 heuristic $h(\\alpha)=\\frac{1-\\rho_0^{\\,1-\\{\\alpha\\}}}{1-\\rho_0}$};
\\node[gray, font=\\footnotesize, anchor=west] at (axis cs:1.05,0.05) {dashed: limit law $2-2^{\\{\\alpha\\}}$};
\\end{axis}
\\end{tikzpicture}
\\end{document}
";
Export["figures/normalized-band.tex", tex, "Text"];
Print["written figures/normalized-band.tex"];
