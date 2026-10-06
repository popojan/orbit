<< Orbit`;
input[t_] := 4/(1 + 4 t);
circ[t_] := \[Alpha]@\[Kappa]@\[Rho]@t + {-3/4, -1/8};
para[t_] := {-3/4 + t, 1/8 (7 + 16 t^2)};
line[t_] := {-3/4 + t, 7/8};
trip[t_] := {circ[t], line[t], para[t]};
Print["Jan's trip at integer t:"];
Do[Print[t, ": ", Simplify[trip[input[t]]]], {t, -2, 3}];
Print["circle angle: ", FullSimplify[circ[input[t]] - {-3/4, -1/8} - {Cos[Pi/2 + 2 Pi t], Sin[Pi/2 + 2 Pi t]}, t \[Element] Reals]];
(* H7: general vertex (h,k), curvature a, radius R *)
tripG[t_, h_, k_, a_, R_] := {{h, k - R} + R {Cos[Pi/2 + 2 Pi t], Sin[Pi/2 + 2 Pi t]}, {h + input[t], k}, {h + input[t], k + a input[t]^2}};
Print["H7 translation: ", Simplify[tripG[t, h, k, a, R] - tripG[t, 0, 0, a, R] - {{h, k}, {h, k}, {h, k}}]];
Print["H7 matches Jan at (h,k,a,R)=(-3/4,7/8,2,1): ", FullSimplify[tripG[t, -3/4, 7/8, 2, 1] - trip[input[t]], t \[Element] Reals]];
Print["H7 similarity: scale s, a->a/s, R->s R, input scaled: ",
  Simplify[(s tripG[t, 0, 0, a, R] /. input[t] -> v) - ({{0, -s R} + s R {Cos[Pi/2 + 2 Pi t], Sin[Pi/2 + 2 Pi t]}, {s v, 0}, {s v, (a/s) (s v)^2}})]];
(* H8: rational circle points at t=p/q *)
rat = Select[Union@Flatten@Table[p/q, {q, 1, 12}, {p, 0, q - 1}],
   With[{pt = {Cos[Pi/2 + 2 Pi #], Sin[Pi/2 + 2 Pi #]}}, AllTrue[RootReduce /@ pt, # \[Element] Rationals &]] &];
Print["H8 rational circle points at t in [0,1), q<=12: ", rat];
(* H9: pencil types *)
types[a_, R_] := Table[Module[{lam = Cos[th], mu = Sin[th], A, C},
     A = mu - lam a; C = mu; (* X^2 and Y^2 coefficients, no XY term *)
     {th, Which[A == 0 && C == 0, "zero", A C > 0, "ellipse", A C < 0, "hyperbola", True, "parabolic"]}],
    {th, Pi Range[0, 1199]/1200}];
compress[l_] := First /@ Split[l[[All, 2]]];
Print["H9 types along pencil (a=2,R=1): ", compress[types[2, 1]]];
Print["H9 for random a,R: ", DeleteDuplicates@Table[compress[types[RandomInteger[{1, 9}]/RandomInteger[{1, 9}], RandomInteger[{1, 9}]/RandomInteger[{1, 9}]]], {30}]];
Print["H9 line pair at mu=a lam: ", Factor[(Y - a X^2) + a (X^2 + Y^2 + 2 R Y)]];
Print["  Jan's numbers: second line y = ", 7/8 - (1 + 2*2*1)/2];
