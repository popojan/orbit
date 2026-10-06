(* Render the dipole-nomograph analogy figure.
   Left panel : Cartesian view with dipole at (-1,0), equipotential n-circles,
                orthogonal field lines, monopole at origin, m-isolines.
   Right panel: rectified (log|z|, log n) view where m-isolines are straight rays. *)

sol[m_, n_] := {(-n + n^(2 m))/(-1 + n),
   Sqrt[((n^2 - n^(2 m)) (-1 + n^(2 m)))/(-1 + n)^2]};

nCircle[n_] := Circle[{(n - 1)/2, 0}, (n + 1)/2];

(* Conjugate field line of dipole at (-1,0): Im(1/(z+1)) = const.
   Solving gives circles centred at (-1, c), radius |c|. *)
fieldLine[c_] := Circle[{-1, c}, Abs[c]];

mValues = {1/3, 1/2, 2/3, 4/5};
nValues = {3/2, 2, 3, 5, 9};

xRange = {-2.4, 6.5};
yRange = {-4.0, 4.0};
clipped[pts_] := Select[pts,
   xRange[[1]] <= #[[1]] <= xRange[[2]] &&
   yRange[[1]] <= #[[2]] <= yRange[[2]] &];

mColor[m_] := Which[
   m == 1/3, RGBColor[0.85, 0.30, 0.30],
   m == 1/2, RGBColor[0.20, 0.55, 0.20],
   m == 2/3, RGBColor[0.45, 0.25, 0.70],
   m == 4/5, RGBColor[0.85, 0.55, 0.10],
   True, Black];

mLabel[m_] :=
  ToString[Numerator[m]] <> "/" <> ToString[Denominator[m]];

(* ---- Left panel: Cartesian ---- *)
left = Show[
  Graphics[{
    (* equipotentials of dipole at (-1, 0) *)
    Thickness[0.0035], RGBColor[0.25, 0.55, 0.85],
    nCircle /@ nValues,

    (* n labels *)
    RGBColor[0.20, 0.45, 0.75],
    Table[
      Text[Style["n=" <> ToString[nn], 11],
        {nn + 0.05, 0.22}, {-1, 0}],
      {nn, nValues}],

    (* orthogonal field lines through (-1,0), tangent to x-axis *)
    Thickness[0.0022], Dashed, RGBColor[0.85, 0.45, 0.25],
    fieldLine /@ {0.4, 0.9, 1.8, 3.5, -0.4, -0.9, -1.8, -3.5},

    (* m-isolines: upper and lower branch, coloured per m *)
    Thickness[0.0045],
    Table[
     {mColor[m],
      Line[clipped[Table[N@sol[m, n], {n, 1.0001, 30, 0.05}]]],
      Line[clipped[Table[{#[[1]], -#[[2]]} &@ N@sol[m, n],
          {n, 1.0001, 30, 0.05}]]]},
     {m, mValues}],

    (* m-labels on upper branch, spread along curve *)
    Table[
      With[{p = N@sol[m, Switch[m, 1/3, 7, 1/2, 4, 2/3, 3, 4/5, 2.2]]},
       {mColor[m],
        Text[Style["m=" <> mLabel[m], 12, Bold],
          p + {0.10, 0.35}]}],
      {m, mValues}],

    (* dipole at (-1, 0) *)
    RGBColor[0.75, 0.1, 0.1], PointSize[0.018], Point[{-1, 0}],
    Black, Arrowheads[0.03],
    Arrow[{{-1, 0}, {-0.55, 0}}],
    Text[Style["dipole at (-1,0)", 12, Italic, RGBColor[0.75, 0.1, 0.1]],
      {-1.05, -0.5}, {1, 0}],

    (* monopole at origin *)
    RGBColor[0.1, 0.45, 0.1], PointSize[0.018], Point[{0, 0}],
    Text[Style["monopole at 0", 12, Italic, RGBColor[0.1, 0.45, 0.1]],
      {0.1, -0.5}, {-1, 0}],

    (* axes *)
    GrayLevel[0.55], Thickness[0.0012],
    Line[{{xRange[[1]], 0}, {xRange[[2]], 0}}],
    Line[{{0, yRange[[1]]}, {0, yRange[[2]]}}]
   },
   PlotRange -> {xRange, yRange},
   AspectRatio -> Automatic,
   ImageSize -> 560,
   PlotLabel -> Style[
     "Cartesian view\n n-circles = dipole equipotentials   |   m-isolines bent",
     13, Black]
  ]
];

(* ---- Right panel: rectified ---- *)
xiMax = 4.2;
etaMax = 2.8;

(* For label placement: each ray xi = m * eta. Choose eta_label per m so
   labels don't collide. *)
labelEta[m_] := Switch[m,
   1/3, 2.4,
   1/2, 1.7,
   2/3, 1.25,
   4/5, 0.85];

right = Show[
  Graphics[{
    (* n-isolines: eta = log n, horizontal *)
    Thickness[0.0035], RGBColor[0.25, 0.55, 0.85],
    Table[
      Line[{{0, Log[nn]}, {xiMax + 0.6, Log[nn]}}],
     {nn, nValues}],
    Table[
      Text[Style["n=" <> ToString[nn], 10, RGBColor[0.20, 0.45, 0.75]],
        {xiMax + 0.4, Log[nn] + 0.10}, {1, 0}],
      {nn, nValues}],

    (* m-rays: xi = m * eta *)
    Thickness[0.005],
    Table[
      With[{etaEnd = Min[etaMax, xiMax/m]},
       {mColor[m], Line[{{0, 0}, {m etaEnd, etaEnd}}]}],
      {m, mValues}],

    (* m-labels along rays *)
    Table[
      With[{eta = labelEta[m]},
       {mColor[m],
        Text[Style["m=" <> mLabel[m], 12, Bold],
         {m eta + 0.15, eta + 0.05}, {-1, 0}]}],
      {m, mValues}],

    (* axes *)
    GrayLevel[0.55], Thickness[0.0012],
    Line[{{0, 0}, {xiMax + 0.6, 0}}],
    Line[{{0, 0}, {0, etaMax + 0.3}}],
    Black,
    Text[Style["xi = log |z|", 13, Black], {xiMax + 0.3, -0.18}, {1, 0}],
    Text[Style["eta = log n", 13, Black], {0.5, etaMax + 0.25}, {-1, 0}]
   },
   PlotRange -> {{-0.6, xiMax + 1.4}, {-0.5, etaMax + 0.45}},
   AspectRatio -> 0.65,
   ImageSize -> 560,
   PlotLabel -> Style[
     "Rectified view\n xi = m * eta   |   m-isolines are straight rays",
     13, Black]
  ]
];

panel = GraphicsRow[{left, right}, ImageSize -> 1200, Spacings -> 40];

outpath = FileNameJoin[{
   DirectoryName[$InputFileName, 2], "figures", "dipole-nomograph.png"}];
Print["Writing: ", outpath];
Export[outpath, panel, ImageResolution -> 150];
Print["Done."];
