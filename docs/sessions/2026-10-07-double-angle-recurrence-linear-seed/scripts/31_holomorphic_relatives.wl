(* 31: holomorphic relatives of the step z -> z^2 - (|z|^2 - 1). (a) Jan's z zbar -> z(1 - z): Boettcher coordinate at infinity,
       amplitude B^(2^m), frac log2 log2 z_k -> frac log2 log2 B, oscillation exp(i alpha x) = Euler in Boettcher coordinates.
       (b) Taylor family F_n(z) = z^2 + (1 - z)^(n+1) from zbar = 1/z on the circle; conjugacy classes, limit functions. *)
fx[z_, c_ : 0] := z^2 - (z (1 - z) - 1) + c;
Print["fx(z) = ", Expand[fx[z]], ";  w = 2z: w -> ", Expand[2 fx[w/2]], ";  fixed points ", Solve[fx[z] == z, z], ", |fx'| there ", Abs[4 z - 1] /. Solve[fx[z] == z, z]];
orb = NestList[fx, 1, 12]; Print["orbit of z0 = 1: ", orb[[;; 6]]];
bB = N[(2 orb[[13]])^(1/2^12), 50]; Print["Boettcher B = lim (2 z_k)^(1/2^k) = ", N[bB, 30]];
Print["FractionalPart[Log2[Log2[z_k]]], k = 8..12: ", N[FractionalPart[Log2[Log2[N[orb[[9 ;; 13]], 200]]]], 15], "   limit FractionalPart[Log2[Log2[B]]] = ", N[FractionalPart[Log2[Log2[bB]]], 15]];
(* frequency: d/dx log z_m at x = 0 for seed 1 + i x/2^m *)
alpha[m_] := Module[{z = N[1, 200], dz = I/2^m}, Do[dz = (4 z - 1) dz; z = fx[z], {m}]; Im[dz/z]];
Print["alpha_m = Im d/dx log z_m(0), m = 3, 6, 10, 20: ", Table[N[alpha[m], 15], {m, {3, 6, 10, 20}}], "   pi/4 = ", N[Pi/4, 15]];
al = alpha[40];
zm[x_, m_] := Nest[fx, N[1 + I x/2^m, 200], m];
Print["z_m(x)/z_m(0) - exp(i alpha x) at x = 2, m = 5, 10, 15, 20 (error times 2^m): ", Table[N[Abs[zm[2, m]/zm[0, m] - Exp[I al 2]] 2^m, 5], {m, {5, 10, 15, 20}}]];
Print["with x rescaled by alpha: z_m(x/alpha)/z_m(0) - e^{ix} at x = 1, m = 20: ", N[Abs[zm[1/al, 20]/zm[0, 20] - Exp[I]], 5]];
Print["m = 3: z_3(0) = ", Nest[fx, 1, 3], ", alpha_3 = ", N[alpha[3], 6]];

fn[n_][z_] := z^2 + (1 - z)^(n + 1);
Print["z (Taylor_n of 1/z at 1) == 1 - (1 - z)^(n+1), n = 0..4: ", Table[Expand[z Normal@Series[1/z, {z, 1, n}] - (1 - (1 - z)^(n + 1))] === 0, {n, 0, 4}]];
Print["F_n(1), F_n'(1), n = 0..4: ", Table[{fn[n][1], D[fn[n][z], z] /. z -> 1}, {n, 0, 4}]];
(* affine conjugacy of quadratics to u^2 + c: for a z^2 + b z + d, c = a d + b/2 - b^2/4 *)
cq[a_, b_, d_] := a d + b/2 - b^2/4;
Print["conjugate c of u^2 + c:  F_0 = z^2 - z + 1 -> ", cq[1, -1, 1], ",  F_1 = 2z^2 - 2z + 1 -> ", cq[2, -2, 1], ",  Jan 2z^2 - z + 1 -> ", cq[2, -1, 1],
  ",  original family with z zbar -> 1, z^2 + c' -> c'"];
Print["check F_1 = conj of u^2 by z = (u+1)/2: ", Expand[fn[1][(u + 1)/2] - ((u^2 + 1)/2)] === 0];
Print["seed 1 + i x/2^N, N steps, x = 1, N = 20: |z_N - e^{ix}| for n = 1, 2, 3, and for z^2: ",
  N[Table[Abs[Nest[fn[n], N[1 + I/2^20, 60], 20] - Exp[I]], {n, 1, 3}], 4], "  ", N[Abs[Nest[#^2 &, N[1 + I/2^20, 60], 20] - Exp[I]], 4]];
Print["n = 0 (parabolic, multiplier 1): z_N from 1 + i/2^20 after 20 steps: ", N[Nest[fn[0], N[1 + I/2^20, 60], 20], 6]];
Print["F_1 limit function: lim F_1^N(1 + i x/2^N) = (1 + e^{2ix})/2 = e^{ix} cos x; |error vs e^{ix}| at x = 1: ", N[1 - Cos[1], 10]];
Print["limit B, frac log2 log2 B: ", N[bB, 25], ",  ", N[FractionalPart[Log2[Log2[bB]]], 15], ";  alpha = ", N[al, 30]];

(* (c) the pair step on C^2 in zeta = c + i s, eta = c - i s; complex argument; quotient = tangent doubling; the m = 3 circle |div| = 1 *)
step[{s_, c_}] := {2 s c, 1 - 2 s^2};
(* coordinates zeta = c + i s, eta = c - i s on C^2 *)
{sp, cp} = step[{s, c}];
Print["zeta' == zeta^2 - (zeta eta - 1): ", Expand[(cp + I sp) - ((c + I s)^2 - ((c + I s) (c - I s) - 1))] === 0,
  ";  eta' == eta^2 - (zeta eta - 1): ", Expand[(cp - I sp) - ((c - I s)^2 - ((c + I s) (c - I s) - 1))] === 0];
Print["on the complex conic zeta eta = 1: zeta' = zeta^2;  invariance: (zeta eta)' - 1 = ", Factor[Expand[(cp + I sp) (cp - I sp) - 1]], "  (= 4 s^2 (s^2 + c^2 - 1))"];
sc[x_, m_] := Nest[step, {x/2^(m - 1), 1}, m - 1];
Print["complex argument x = 1 + i, m = 20: {S, C} - {sin, cos} = ", N[sc[N[1 + I, 50], 20] - {Sin[1 + I], Cos[1 + I]}, 4]];


nest[{s_, c_}] := {2 s c, 1 - 2 s^2}
div[x_, m_] := Divide @@ Nest[nest, {1, 2^-m x}, m]
Print["div[x,m] + tan x at x = 0.7, m = 5, 10, 15, 20: ", Table[N[div[N[7/10, 50], m] + Tan[7/10], 5], {m, {5, 10, 15, 20}}], "  (times 4^m: ", Table[N[(div[N[7/10, 50], m] + Tan[7/10]) 4^m, 5], {m, {10, 20}}], ")"];
Print["s'/c' in terms of t = s/c on the conic: ", Simplify[(2 s c)/(1 - 2 s^2) /. s -> t c /. c -> 1/Sqrt[1 + t^2]], "  (tangent doubling 2t/(1 - t^2))"];
Print["tangent doubling from t0 = x/2^m is a Moebius conjugate of zeta^2 (Cayley zeta = (1 + i t)/(1 - i t)): ",
  Simplify[((1 + I (2 t/(1 - t^2)))/(1 - I (2 t/(1 - t^2)))) - ((1 + I t)/(1 - I t))^2] === 0];
tanD[x_, m_] := Nest[2 #/(1 - #^2) &, x/2^m, m];
Print["tangent doubling from t0 = x/2^m: tan x error at x = 0.7, m = 10, 20 (times 4^m, -> -x^3/3 (1+tan^2 x) = ", N[-(7/10)^3/3 (1 + Tan[7/10]^2), 6], "): ",
  Table[N[(tanD[N[7/10, 50], m] - Tan[7/10]) 4^m, 6], {m, {10, 20}}]];

f3 = Together[div[x, 3]];
Print["m=3: f(x) f(4/x) = ", Simplify[f3 (f3 /. x -> 4/x)], ";  |f| on |x| = 2 (min, max over 400 angles): ", MinMax[Table[Abs[f3 /. x -> 2. Exp[I phi]], {phi, 0., 2 Pi, 2 Pi/400}]]];

(* notes Section 7: h = sin + cos and the paclet circle function gamma *)
sub[x_, m_] := Subtract @@ Nest[nest, {1, 2^-m x}, m]
Print["sub[x, m] - sqrt2 Circ[-x/pi] at x = 0.7 and x = 1 + i, m = 20: ", N[{sub[N[7/10, 50], 20] - Sqrt[2] Cos[5 Pi/4 - 7/10], sub[N[1 + I, 50], 20] - Sqrt[2] Cos[5 Pi/4 - (1 + I)]}, 4]];
h[x_] := Sin[x] + Cos[x];
Print["single-function doubling for complex x: h(2x) == h(-x)(h(x) - h(-x)) + 1: ", FullSimplify[h[2 x] - (h[-x] (h[x] - h[-x]) + 1)] == 0];
