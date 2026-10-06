<< Orbit`;
losf[u_] := 2 u^2 + 3 u + 2;
(* projective map: stereographic from T=(0,-1), then affine onto the losf parabola *)
P[{x_, y_}, lam_] := {-3/4 + lam x/(1 + y), 7/8 + 2 lam^2 (1 - y)/(1 + y)};
Print["circle -> parabola: ", Simplify[Last[P[{Cos[th], Sin[th]}, lam]] - losf[First[P[{Cos[th], Sin[th]}, lam]]]]];
(* projective? write as 3x3 matrix on homogeneous coords (x,y,1) *)
M = {{lam, 0, -3/4}, {0, 2 lam^2 - 7/8 + 0, 0}, {0, 1, 1}};
hom[{x_, y_}] := {lam x - 3/4 (1 + y), 7/8 (1 + y) + 2 lam^2 (1 - y), 1 + y};
Print["homogeneous linear in (x,y,1): ", Simplify[hom[{x, y}][[;; 2]]/hom[{x, y}][[3]] - P[{x, y}, lam]]];
(* Circ parameter: kappa[t] = point at angle theta = pi (t + 7/4) *)
Print["kappa[t] == angle pi(t+7/4): ", Simplify[N[\[Kappa][1/3]] - N[{Cos[Pi (1/3 + 7/4)], Sin[Pi (1/3 + 7/4)]}]]];
uOfT = Simplify[First[P[{Cos[Pi (t + 7/4)], Sin[Pi (t + 7/4)]}, lam]]];
Print["u(t) = ", uOfT, "   check vs -3/4 - lam Tan[Pi t/2 + 5Pi/8]: ",
  FullSimplify[uOfT - (-3/4 - lam Tan[Pi t/2 + 5 Pi/8])]];
(* general tangency point T at Circ parameter tT: phase constant *)
Pg[t_, tT_] := Module[{th = Pi (t + 7/4), thT = Pi (tT + 7/4)},
   (* stereographic from T: u = cot((th - thT)/2) up to sign/scale *) Cot[(th - thT)/2]];
Print["phase constant for T on Circ grid tT = k/4: ",
  Table[{tT, Mod[-(Pi*7/4 - Pi*(tT + 7/4))/2/Pi, 1]}, {tT, -7/4, 1/4, 1/4}] // Simplify];
Print["u=0 lands at tan = 1 when lam = 3/4: ", Solve[-3/4 - 3/4 Tan[a] == 0, a]];
