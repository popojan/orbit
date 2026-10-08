(* 29: the seed of the recurrence as a point of the plane: z0 = 1 + i x/2^N, N steps of f(z) = z^2 - (|z|^2 - 1),
       reproduces diagSinDoubling[x, N+1]; a general seed a + i b with small b carries the angle 2^N a b,
       because the first step f(a + i b) = (1 - 2 b^2) + i 2 a b keeps a only in the product a b. *)
f[z_] := z^2 - (z Conjugate[z] - 1);
diagSinDoubling[x_, 1] := (1 + x)/Sqrt[2];
diagSinDoubling[x_, k_] := Sqrt[2] (diagSinDoubling[-x/2, k - 1] (diagSinDoubling[x/2, k - 1] - diagSinDoubling[-x/2, k - 1]) + 1/2);
x0 = 7/10;
Print["(a) z0 = 1 + i x/2^N, x = 7/10: (Re+Im)/sqrt2 of z_N minus diagSinDoubling[x, N+1], and |z_N - e^{ix}| against (8/3) x^3 4^-(N+1)"];
Do[Module[{zN = Nest[f, 1 + I x0/2^n, n]}, Print["   N=", n, "  difference ", Simplify[(Re[zN] + Im[zN])/Sqrt[2] - diagSinDoubling[x0, n + 1]],
   "  |z_N - e^{ix}| = ", N[Abs[zN - Exp[I x0]], 4], "  law ", N[8/3 x0^3 4^-(n + 1), 4]]], {n, {2, 4, 6}}];
Print["(b) general seed a + i b with 2^N a b = 0.7, N = 12: arg z_N and |z_N|^2 - 1"];
Do[Module[{zN = Nest[f, N[z0, 60], 12]}, Print["   z0 = ", N[z0, 6], "  arg z_N = ", N[Arg[zN], 10], "  |z_N|^2 - 1 = ", N[Abs[zN]^2 - 1, 3]]],
  {z0, {1 + 7/10 I/2^12, 3 + 7/30 I/2^12, -1/2 - 14/10 I/2^12, 10 + 7/100 I/2^12, 1/5 + 35/10 I/2^12}}];
Print["(c) real offset: z0 = (1 + delta) + i x/2^N, N = 12: arg z_N against x (1 + delta)"];
Do[Module[{zN = Nest[f, N[1 + d + I x0/2^12, 60], 12]}, Print["   delta = ", d, "  arg z_N = ", N[Arg[zN], 10], "  x(1+delta) = ", N[x0 (1 + d), 10], "  |z_N|^2 - 1 = ", N[Abs[zN]^2 - 1, 3]]], {d, {0, 1/1000, -1/1000, 1/100, 1/10}}];
Print["(d) far from the real axis the phase does not double: z0 = 0.9 e^{0.3 i}, arg z_N - 2^N arg z0 (mod 2 pi), N = 1..6: ",
  Module[{z0 = N[9/10 Exp[3/10 I], 40], zs}, zs = NestList[f, z0, 6]; N[Table[Mod[Arg[zs[[k + 1]]] - 2^k Arg[z0], 2 Pi, -Pi], {k, 1, 6}], 3]]];
