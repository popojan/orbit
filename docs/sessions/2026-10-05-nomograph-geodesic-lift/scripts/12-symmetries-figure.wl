(* Figure for symmetries.tex: r^2 = 7, sol[1/2, 7] (real point) vs sol[-1/2, 1/7] (limit points);
   left: Cartesian picture, right: log chart (xi, eta) = (log|z|, log n) *)
r2=7; L1=-8-Sqrt[57]; L2=-8+Sqrt[57];
circ[n_]:=Circle[{(n-1)/2,0},(n+1)/2];
lab[t_,p_,o_:{0,0}]:=Text[Style[t,12,FontFamily->"Times"],p,o];
left=Graphics[{
   {GrayLevel[0.6],Dashed,Circle[{0,0},1]},
   {Black,AbsoluteThickness[1.4],circ[7]},
   {Black,AbsoluteThickness[1.4],circ[1/7]},
   {Black,AbsoluteThickness[1],Dashing[{0.012,0.006}],Circle[{0,0},Sqrt[r2]]},
   {GrayLevel[0.35],AbsoluteThickness[0.8],Line[{{0,-5},{0,5}}],Line[{{-8,-5},{-8,5}}]},
   {GrayLevel[0.35],AbsoluteThickness[0.8],Dotted,Line[{{-4,-5},{-4,5}}]},
   {GrayLevel[0.8],Line[{{-17,0},{8.5,0}}]},
   {Black,PointSize[0.014],Point[{{0,Sqrt[7]},{0,-Sqrt[7]}}]},
   {White,EdgeForm[Black],Disk[#,0.22]&/@{{N@L1,0},{N@L2,0}}},
   {Black,PointSize[0.012],Point[{{-1,0},{7,0},{1/7,0}}]},
   lab["(0, \[PlusMinus]\[Sqrt]7)",{0.35,Sqrt[7]+0.35},{-1,0}],
   lab["\!\(\*SubscriptBox[\(L\), \(1\)]\) = \[Minus]8\[Minus]\[Sqrt]57",{N@L1,-0.7}],
   {GrayLevel[0.3],Line[{{N@L2,-0.25},{-1.6,-1.6}}]},lab["\!\(\*SubscriptBox[\(L\), \(2\)]\) (zoom)",{-1.7,-1.75},{1,0}],
   lab["\!\(\*SubscriptBox[\(C\), \(7\)]\)",{6.2,3.3}],
   {GrayLevel[0.3],Line[{{0.,0.45},{1.2,1.5}}]},lab["\!\(\*SubscriptBox[\(C\), \(1/7\)]\)",{1.3,1.6},{-1,0}],
   lab["|z| = \[Sqrt]7",{-1.9,-2.9}],
   lab["x = 0",{0.2,-4.6},{-1,0}],lab["x = \[Minus]8",{-7.8,-4.6},{-1,0}],
   lab["x = \[Minus]4",{-3.8,4.6},{-1,0}],
   lab["7",{7.3,-0.4}]},
  PlotRange->{{-17,8.5},{-5,5}},AspectRatio->Automatic,ImageSize->700,Background->White];
zoom=Graphics[{
   {GrayLevel[0.6],Dashed,Circle[{0,0},1]},
   {Black,AbsoluteThickness[1.4],circ[1/7],circ[7]},
   {GrayLevel[0.8],Line[{{-1.4,0},{0.6,0}}]},
   {White,EdgeForm[Black],Disk[{N@L2,0},0.025]},
   {Black,PointSize[0.02],Point[{{-1,0},{1/7,0}}]},
   lab["\[Minus]1",{-1.04,-0.07},{1,0}],lab["1/7",{0.16,-0.07},{-1,0}],
   lab["\!\(\*SubscriptBox[\(L\), \(2\)]\) = \[Minus]8+\[Sqrt]57 \[TildeTilde] \[Minus]0.450",{N@L2,0.09}],
   lab["\!\(\*SubscriptBox[\(C\), \(1/7\)]\)",{-0.43,0.64}],lab["\!\(\*SubscriptBox[\(C\), \(7\)]\)",{-0.82,0.75},{1,0}],
   lab["unit circle",{0.42,0.62},{-1,0}]},
  PlotRange->{{-1.4,0.9},{-0.8,0.8}},AspectRatio->Automatic,ImageSize->380,Background->White];
l7=Log[7.];
right=Graphics[{
   {GrayLevel[0.88],Polygon[{{0,0},{2.6,2.6},{0,2.6}}]},
   {GrayLevel[0.88],Polygon[{{0,0},{-2.6,-2.6},{0,-2.6}}]},
   {GrayLevel[0.5],Line[{{-2.6,0},{2.6,0}}],Line[{{0,-2.6},{0,2.6}}]},
   {Black,AbsoluteThickness[0.8],Dashed,Line[{{-2.6,-2.6},{2.6,2.6}}]},
   {Black,AbsoluteThickness[1],Line[{{l7/2,-2.6},{l7/2,2.6}}]},
   {Black,PointSize[0.025],Point[{l7/2,l7}]},
   {White,EdgeForm[Black],Disk[{l7/2,-l7},0.07]},
   {GrayLevel[0.4],EdgeForm[GrayLevel[0.4]],Disk[{-l7/2,-l7},0.06]},
   lab["sol[1/2, 1/7]",{-l7/2-0.12,-l7-0.2},{1,0}],
   {Black,Arrowheads[0.03],Arrow[{{l7/2+0.12,l7-0.15},{l7/2+0.12,-l7+0.15}}]},
   {GrayLevel[0.4],Arrowheads[0.03],Arrow[{{l7/2-0.1,l7},{-l7/2+0.12,-l7+0.1}}]},
   lab["\[Xi] = log|z|",{2.5,-0.2},{1,0}],lab["\[Eta] = log n",{0.08,2.5},{-1,0}],
   lab["m = 1",{2.05,2.35},{1,0}],lab["sol[1/2, 7]",{l7/2+0.15,l7+0.2},{-1,0}],
   lab["sol[\[Minus]1/2, 1/7]",{l7/2+0.15,-l7-0.2},{-1,0}],
   lab["\[Eta] \[RightArrow] \[Minus]\[Eta]",{l7/2+0.2,0.25},{-1,0}],
   lab["inversion",{-0.75,-1.45},{0,0}],
   lab["real points",{0.75,2.3}]},
  PlotRange->{{-2.6,2.6},{-2.6,2.6}},AspectRatio->1,ImageSize->420,Background->White];
dir=DirectoryName[$InputFileName]<>"../figures/";
Export[dir<>"symmetries-cartesian.png",left,ImageResolution->300];
Export[dir<>"symmetries-zoom.png",zoom,ImageResolution->300];
Export[dir<>"symmetries-logchart.png",right,ImageResolution->300];
