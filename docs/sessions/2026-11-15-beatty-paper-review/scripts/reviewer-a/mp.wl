cOf[p_, q_] := Module[{ys, ins},
  ys = y /. Solve[y^(p + q) - 2 y^q + 1 == 0, y];
  ins = Select[ys, Abs[N[#, 30]] < 1 - 10^-10 &];
  {Length[ins], RootReduce[Times @@ (1 - ins)]}];
Do[
  Module[{r = cOf[pq[[1]], pq[[2]]]},
   Print[pq, " nInside=", r[[1]], " C=", N[r[[2]], 15], " minpoly=", MinimalPolynomial[r[[2]], x]]],
  {pq, {{3, 2}, {2, 1}, {3, 1}, {5, 3}, {4, 3}, {5, 2}, {7, 4}}}];
c32 = cOf[3, 2][[2]];
Print["roots of sextic: ", N[x /. Solve[x^6 - 10 x^5 + 39 x^4 - 69 x^3 + 39 x^2 - 10 x + 1 == 0, x], 8]];
Print["1/C(3/2)=", N[1/c32, 10]];
Print["quartic t roots: ", N[t /. Solve[t^4 + t^3 + t^2 - 3 t + 1 == 0, t], 10], " abs ", Abs[N[t /. Solve[t^4 + t^3 + t^2 - 3 t + 1 == 0, t], 10]]];
Print["Factor master 3/2: ", Factor[(2 t - 1)^2 - t^5]];
(* boundary system, slope 3/2, exact *)
bnd[p_, q_] := Module[{ts, sub, r, amp, mat, cs, s0, j0, rho},
  ts = t /. Solve[(2 t - 1)^q == t^(p + q), t];
  sub = Select[ts, Abs[N[#, 30]] < 1 - 10^-10 &];
  r = Table[Floor[p (j + 1)/q] - Floor[p j/q], {j, 0, q - 1}];
  amp[tt_, j_] := Product[(2 tt - 1)/tt^(r[[m + 1]] + 1), {m, 0, j - 1}];
  mat = Table[amp[sub[[i]], j]/sub[[i]], {j, 0, q - 1}, {i, 1, q}];
  cs = LinearSolve[N[mat, 40], ConstantArray[1, q]];
  s0 = Floor[p/q]; j0 = Mod[1, q];
  rho = Sum[cs[[i]] amp[N[sub[[i]], 40], j0] N[sub[[i]], 40]^s0, {i, 1, q}];
  (1 - rho)/2];
Do[Print[pq, " boundary C=", N[bnd[pq[[1]], pq[[2]]], 15]], {pq, {{3, 2}, {2, 1}, {5, 3}, {4, 3}, {5, 2}, {7, 4}}}];
