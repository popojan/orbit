(* Successor on the pencil C_s: Y - a X^2 + s (X^2 + Y^2 + 2 R Y) = 0, all members through P=(0,0), tangent Y=0 *)
pt[m_, s_, a_, R_] := With[{X = -m (1 + 2 R s)/(s (1 + m^2) - a)}, {X, m X}];
onC = Simplify[With[{p = pt[m, s, a, R]}, p[[2]] - a p[[1]]^2 + s (p[[1]]^2 + p[[2]]^2 + 2 R p[[2]])]];
Print["parametrisation on member: ", onC];
(* S1: parallel-chord law, identity P *)
chordSlope = Together[(pt[m1, s, a, R][[2]] - pt[m2, s, a, R][[2]])/(pt[m1, s, a, R][[1]] - pt[m2, s, a, R][[1]])];
eps = s/(s - a);
Print["S1 chord slope - (m1+m2)/(1-eps m1 m2): ", Simplify[chordSlope - (m1 + m2)/(1 - eps m1 m2)]];
Print["S1 eps at s=0, s->Infinity, s=a: ", {eps /. s -> 0, Limit[eps, s -> Infinity], "s=a: pole"}];
Print["S1 associativity: ", Simplify[With[{op = (#1 + #2)/(1 - e #1 #2) &}, op[op[x, y], z] - op[x, op[y, z]]]]];
(* S2: parabola member counting *)
op0[x_, y_] := (x + y)/(1 - 0 x y);
Print["S2 parabola orbit m_k: ", NestList[op0[#, g] &, 0, 5], "  X_k: ", (pt[#, 0, a, R][[1]] & /@ NestList[op0[#, g] &, 0, 5])];
(* S3: Lucas recurrence *)
orbit[e_, g_, n_] := NestList[Together[(# + g)/(1 - e # g)] &, 0, n];
lucasU[P_, Q_, n_] := LinearRecurrence[{P, -Q}, {0, 1}, n + 1];
pq[e_, g_, n_] := Table[With[{z = Expand[(1 + g ii)^k] /. ii^j_ :> (-e)^Floor[j/2] ii^Mod[j, 2]}, {Coefficient[z, ii, 0], Coefficient[z, ii, 1]}], {k, 0, n}];
Print["S3 m_k == q_k/p_k (symbolic e,g, k<=6): ", Simplify[orbit[e, g, 6] - (#[[2]]/#[[1]] & /@ pq[e, g, 6])]];
Print["S3 q_k == g U_k(2, 1+e g^2): ", Simplify[(pq[e, g, 7][[All, 2]]) - g lucasU[2, 1 + e g^2, 7]]];
Print["S3 Cassini q_k^2 - q_{k-1}q_{k+1} / (g^2 N^(k-1)): ", Simplify[Table[With[{q = pq[e, g, 8][[All, 2]]}, (q[[k + 1]]^2 - q[[k]] q[[k + 2]])/(g^2 (1 + e g^2)^(k - 1))], {k, 1, 6}]]];
Print["S3 parabola e=0, g=1: q_k = ", pq[0, 1, 8][[All, 2]]];
(* S4: circle, g = tan(pi/n) gives period n *)
(* projective iteration via q_k = Im (1 + g i)^k avoids m = Infinity at the antipode *)
qs[e_, g_, n_] := g lucasU[2, 1 + e g^2, n];
Print["S4 g = tan(pi/n): first k>0 with q_k = 0, n=3..12: ", Table[{n, First@Select[Range[1, 3 n], RootReduce[qs[1, Tan[Pi/n], 3 n][[# + 1]]] == 0 &, 1]}, {n, 3, 12}]];
Print["S4 rational g=1/2 on circle, 12 steps (all rational, none back to 0): ", orbit[1, 1/2, 12]];
Print["S4 rational g with q_k = 0 for some k<=40, numerators/denominators <= 6: ",
  Select[DeleteDuplicates@Flatten@Table[p/q, {p, 1, 6}, {q, 1, 6}], AnyTrue[Rest@qs[1, #, 40], # == 0 &] &]];
(* inscribed-angle relation: circle member point at central angle th from P *)
Print["S4 slope from P to circle point at central angle th: ", FullSimplify[With[{Pc = {Sin[th], Cos[th] - 1}}, Pc[[2]]/Pc[[1]]]], "  (= -tan(th/2))"];
(* S5: similarity *)
Print["S5 eps under scaling: ", Simplify[(s/l)/((s/l) - (a/l)) - eps]];
Print["S5 member scaled: ", Simplify[((Y - a X^2 + s (X^2 + Y^2 + 2 R Y)) /. {X -> X/l, Y -> Y/l}) l - (Y - (a/l) X^2 + (s/l) (X^2 + Y^2 + 2 (l R) Y))]];
(* S6: involutions with ideal centres; translation = sigma_g o sigma_0 *)
sigma[d_][m_] := Together[(d - m)/(1 + e d m)];  (* A' with chord AA' parallel to slope d: m (+) m' = d *)
Print["S6 sigma_d is an involution: ", Simplify[sigma[d][sigma[d][m]] - m], "   m (+) sigma_d(m) == d: ", Simplify[(m + sigma[d][m])/(1 - e m sigma[d][m]) - d]];
Print["S6 sigma_g o sigma_0 == step g: ", Simplify[sigma[g][sigma[0][m]] - (m + g)/(1 - e m g)]];
(* losf parabola: a=2, vertex P, X = u + 3/4, m = 2X *)
Print["S6 losf flip u->-u in m: ", Simplify[2 (-(m/2 - 3/4) + 3/4)], " vs sigma_3 at e=0: ", sigma[3][m] /. e -> 0];
Print["S6 losf(-x) = losf(x-3/2) as sigma_0 o sigma_3 (step -3): ", Simplify[(sigma[0][sigma[3][m]] /. e -> 0) - (m - 3)]];
