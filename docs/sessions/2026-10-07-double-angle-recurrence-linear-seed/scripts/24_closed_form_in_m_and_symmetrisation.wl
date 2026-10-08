(* 24: (1) exact exponential structure of the error coefficients in the level m (closed form in m for fixed power of x);
       (2) Jan's symmetrisation (h_m(a+x) + h_m(a-x))/2 against h_m(a+x), a = 3/4 and a = pi/4, m = 5, and cost-matched m = 9. *)
sinCosDoubling[x_, m_] := Module[{sc = {x/2^(m - 1), 1}}, Do[sc = {2 sc[[1]] sc[[2]], 1 - 2 sc[[1]]^2}, {m - 1}]; sc];
approx[x_, m_] := Total[sinCosDoubling[x, m]]/Sqrt[2];
diagSin[x_] := (Sin[x] + Cos[x])/Sqrt[2];
Print["=== (1) coefficients of sigma_m - sigma, exact, times sqrt2 ==="];
coef[k_, m_] := Coefficient[Normal[Series[approx[x, m] - diagSin[x], {x, 0, k}]], x, k] Sqrt[2];
Print["x^3: c3(m) 4^m = ", Table[Simplify[coef[3, m] 4^m], {m, 3, 8}], "  (predicted 8/3 exactly)"];
Print["x^5: c5(m) = A 4^-m + B 16^-m: solve from m=5,6 then check m=7,8,9: ",
  Module[{sol = Solve[{A/4^5 + B/16^5 == coef[5, 5], A/4^6 + B/16^6 == coef[5, 6]}, {A, B}][[1]]},
    {sol, Table[Simplify[coef[5, m] - (A/4^m + B/16^m) /. sol], {m, 7, 9}]}], "   predicted A = -4/3, B = 256/5"];
Print["x^7: c7(m) = A 4^-m + B 16^-m + C 64^-m: solve from m=5,6,7 then check m=8,9,10: ",
  Module[{sol = Solve[Table[A/4^m + B/16^m + C/64^m == coef[7, m], {m, 5, 7}], {A, B, C}][[1]]},
    {sol, N[sol, 10], Table[Simplify[coef[7, m] - (A/4^m + B/16^m + C/64^m) /. sol], {m, 8, 10}]}], "   predicted A = 1/9, B = -1312/45, C free (the x^7 coefficient of phi)"];
Print["x^9 structure (four exponentials 4,16,64,256^-m), solved from m=6..9, checked at m=10,11: ",
  Module[{sol = Solve[Table[A/4^m + B/16^m + C/64^m + E4/256^m == coef[9, m], {m, 6, 9}], {A, B, C, E4}][[1]]},
    {N[sol, 8], Table[Simplify[coef[9, m] - (A/4^m + B/16^m + C/64^m + E4/256^m) /. sol], {m, 10, 11}]}]];
Print["phase function phi(u): theta_m(x) = 2^m phi(x/2^m); coefficients of phi from the exact phase series at m=8 and m=9 (should agree): ",
  Table[Module[{sc = sinCosDoubling[x, m], th}, th = Normal[Series[ArcTan[sc[[1]]/sc[[2]]] - x, {x, 0, 9}]];
    Table[Coefficient[th, x, k] 2^(k m)/2^m, {k, 3, 9, 2}]], {m, {8, 9}}]];

Print["=== (2) symmetrisation, m = 5, interval x in [-2, 2] ==="];
h[x_, m_] := Total[sinCosDoubling[x, m]];   (* sqrt2-free form, approximates sin x + cos x *)
hex[x_] := Sin[x] + Cos[x];
grid = Table[N[2 (2 k/800 - 1), 40], {k, 0, 800}];
Do[Module[{single, avg, s9},
  single = Max[Table[Abs[h[a + x, 5] - hex[a + x]], {x, grid}]];
  avg = Max[Table[Abs[(h[a + x, 5] + h[a - x, 5])/2 - (hex[a + x] + hex[a - x])/2], {x, grid}]];
  s9 = Max[Table[Abs[h[a + x, 9] - hex[a + x]], {x, grid}]];
  Print["a = ", a, ":  sup error single h_5(a+x) = ", N[single, 3], "   average = ", N[avg, 3],
    "   (ratio ", N[single/avg, 3], ");  cost-matched single h_9 (16 multiplications, like two h_5) = ", N[s9, 3]];
  Print["      left half x<0: single ", N[Max[Table[Abs[h[a + x, 5] - hex[a + x]], {x, Select[grid, # < 0 &]}]], 3],
    " average ", N[Max[Table[Abs[(h[a + x, 5] + h[a - x, 5])/2 - (hex[a + x] + hex[a - x])/2], {x, Select[grid, # < 0 &]}]], 3],
    ";  right half x>0: single ", N[Max[Table[Abs[h[a + x, 5] - hex[a + x]], {x, Select[grid, # > 0 &]}]], 3],
    " average ", N[Max[Table[Abs[(h[a + x, 5] + h[a - x, 5])/2 - (hex[a + x] + hex[a - x])/2], {x, Select[grid, # > 0 &]}]], 3]]], {a, {3/4, Pi/4}}];
Print["predicted average error at a = pi/4: -(3 a^2 x + x^3) Sin[x] (8 Sqrt[2]/3) 4^-m; measured/predicted at x = 0.5, 1, 1.5, 2 (m=5): ",
  Table[N[((h[Pi/4 + x, 5] + h[Pi/4 - x, 5])/2 - Sqrt[2] Cos[x])/(-(3 (Pi/4)^2 x + x^3) Sin[x] (8 Sqrt[2]/3) 4^-5), 4], {x, {0.5, 1, 1.5, 2}}]];
Print["note: the average at a = pi/4 approximates sqrt2 cos x; its error near 0 is O(x^2) (even), the single's is O(x): ",
  Series[(h[Pi/4 + x, 5] + h[Pi/4 - x, 5])/2 - Sqrt[2] Cos[x], {x, 0, 2}] // Normal // N[#, 4] &, "   vs ", Series[h[Pi/4 + x, 5] - hex[Pi/4 + x], {x, 0, 1}] // Normal // N[#, 4] &];
Print["Richardson (4 h_6 - h_5)/3 at a = pi/4, sup error on [-2,2]: ",
  N[Max[Table[Abs[(4 h[Pi/4 + x, 6] - h[Pi/4 + x, 5])/3 - hex[Pi/4 + x]], {x, grid}]], 3]];
Print["a = 3/4: target h(a+x) minus exact average = sqrt2 cos(a+pi/4) Sin[x] (plotted target is hex(a+x)), coefficient = ",
  N[Sqrt[2] Cos[3/4 + Pi/4], 4], ";  sup |average_5 - hex(a+x)| = ",
  N[Max[Table[Abs[(h[3/4 + x, 5] + h[3/4 - x, 5])/2 - hex[3/4 + x]], {x, grid}]], 3],
  "  vs single sup |h_5(a+x) - hex(a+x)| = ", N[Max[Table[Abs[h[3/4 + x, 5] - hex[3/4 + x]], {x, grid}]], 3]];
