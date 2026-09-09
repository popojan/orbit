(* 05_figure_band.wl -- regenerate the C(alpha) figure of the merged paper:
   exact band L(a) = (1 - rho0^a)/2 <= C^- <= C <= U(a) = 1 - rho0(a), with
   values C(p/q) (filled) and left limits C^-(p/q) (open) at all coprime slopes
   with q <= 12 in (1, 4.1]. Writes docs/papers/figures/C-alpha-band-log.tex.
   Run: wolframscript -file 05_figure_band.wl *)

Off[General::stop]; Off[N::precsm];
SetDirectory["/home/jan/github/orbit/docs/papers"];

rho0[a_] := r /. FindRoot[r^(a + 1) - 2 r + 1 == 0, {r, 0.7, 0.5001, 0.9999}, WorkingPrecision -> 30];
uCurve[a_] := 1 - rho0[a];
lCurve[a_] := (1 - rho0[a]^a)/2;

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

slopes = Sort[Select[DeleteDuplicates[Flatten[Table[p/q, {q, 1, 12}, {p, q + 1, Floor[41 q/10]}]]], 1 < # <= 41/10 &]];
Print["slopes: ", Length[slopes]];
vals = Table[Module[{p = Numerator[s], q = Denominator[s], r},
    r = If[q == 1, {uCurve[s], lCurve[s]}, bothSystems[p, q, 30]];
    {N[s, 6], N[r[[1]], 6], N[r[[2]], 6]}], {s, slopes}];
Print["computed; sample: ", vals[[1 ;; 4]]];

fmt[x_] := ToString[NumberForm[N[x, 6], {7, 5}, ExponentFunction -> (Null &)]];
coord[pts_] := StringJoin[Riffle[Table["(" <> fmt[p[[1]]] <> "," <> fmt[p[[2]]] <> ")", {p, pts}], " "]];
wrap[s_, n_: 6] := StringJoin[Riffle[Map[StringJoin[Riffle[#, " "]] &, Partition[StringSplit[s, " "], UpTo[n]]], "\n    "]];

grid = Join[{1}, Range[102/100, 41/10, 2/100]];
uPts = Join[{{1, 0}}, Table[{N[a, 6], N[-Log[1 - 2 uCurve[a]], 6]}, {a, Rest[grid]}]];
lPts = Join[{{1, 0}}, Table[{N[a, 6], N[-Log[1 - 2 lCurve[a]], 6]}, {a, Rest[grid]}]];
cPts = Map[{#[[1]], -Log[1 - 2 #[[2]]]} &, vals[[All, {1, 2}]]];
cmPts = Map[{#[[1]], -Log[1 - 2 #[[2]]]} &, Select[vals, Denominator[Rationalize[#[[1]], 10^-8]] > 1 &][[All, {1, 3}]]];
intC = Map[{#[[1]], -Log[1 - 2 #[[2]]]} &, Select[vals, Denominator[Rationalize[#[[1]], 10^-8]] == 1 &][[All, {1, 2}]]];
intCm = Map[{#[[1]], -Log[1 - 2 #[[2]]]} &, Select[vals, Denominator[Rationalize[#[[1]], 10^-8]] == 1 &][[All, {1, 3}]]];

tex = "\\begin{figure}[ht]
\\centering
\\begin{tikzpicture}
\\begin{axis}[
  width=12cm, height=7.5cm,
  xlabel={slope $\\alpha$},
  ylabel={$-\\ln(1-2C) = -\\ln\\rho$},
  xmin=1, xmax=4.1,
  ymin=0, ymax=3.6,
  ytick={0,0.5,1,1.5,2,2.5,3,3.5},
  xtick={1, 1.5, 2, 2.5, 3, 3.5, 4},
  grid=major,
  grid style={gray!20},
  every axis plot/.append style={thick},
]
% upper curve U(alpha) = 1 - rho_0(alpha) = (1 - rho_0^(alpha+1))/2  (Theorem smooth upper bound)
\\addplot[smooth, red!60!black, thin] coordinates {
    " <> wrap[coord[uPts]] <> "
  };
% lower curve L(alpha) = (1 - rho_0^alpha)/2  (Corollary band)
\\addplot[smooth, green!45!black, thin] coordinates {
    " <> wrap[coord[lPts]] <> "
  };
% left limits C^-(p/q), coprime q <= 12 (open circles)
\\addplot[only marks, mark=o, mark size=1.1pt, blue!50!black, mark options={line width=0.4pt}] coordinates {
    " <> wrap[coord[cmPts]] <> "
  };
% values C(p/q), coprime q <= 12 (filled)
\\addplot[only marks, mark=*, mark size=0.9pt, blue!70!black] coordinates {
    " <> wrap[coord[cPts]] <> "
  };
% integer slopes: C(k) on U (filled red), C^-(k) on L (open green)
\\addplot[only marks, mark=*, mark size=2.4pt, red!70!black] coordinates {
    " <> coord[intC] <> "
  };
\\addplot[only marks, mark=o, mark size=2.4pt, green!45!black, mark options={line width=0.7pt}] coordinates {
    " <> coord[intCm] <> "
  };
% asymptote
\\addplot[dashed, gray, thin, domain=1:4.1] {(x+1)*0.6931};
\\node[gray, font=\\footnotesize, anchor=west] at (axis cs:4.05,3.535) {$(\\alpha+1)\\ln 2$};
\\node[red!60!black, font=\\footnotesize, anchor=south east] at (axis cs:3.6,3.1) {$(\\alpha+1)\\theta_L$};
\\node[green!45!black, font=\\footnotesize, anchor=north west] at (axis cs:2.9,1.55) {$\\alpha\\,\\theta_L$};
\\node[red!70!black, font=\\footnotesize, anchor=south west] at (axis cs:2.02,1.45) {$k\\!=\\!2$};
\\node[red!70!black, font=\\footnotesize, anchor=south west] at (axis cs:3.02,2.16) {$k\\!=\\!3$};
\\end{axis}
\\end{tikzpicture}
\\caption{The asymptotic constant at all coprime rational slopes with
$q \\le 12$: filled dots are the values $C(p/q)$, open circles the left
limits $C^-(p/q)$, so each vertical pair is one jump.
Everything lies in the band of Corollary~\\ref{cor:band} between
$L(\\alpha) = \\tfrac12(1 - \\rho_0(\\alpha)^{\\alpha})$ and
$U(\\alpha) = 1 - \\rho_0(\\alpha)$, where $\\rho_0^{\\alpha+1} = 2\\rho_0 - 1$.
Both curves are exact at the integers: the jump at $k$ runs from
$L(k) = C^-(k)$ (large open circle) to $U(k) = C(k)$ (large filled dot),
and touches neither curve elsewhere.}
\\label{fig:C-alpha}
\\end{figure}
";
Export["figures/C-alpha-band-log.tex", tex, "Text"];
Print["written figures/C-alpha-band-log.tex, ", StringLength[tex], " chars"];
Print["integer checks: ", intC, "  ", intCm];
