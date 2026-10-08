(* 25: Jan's suggestion: h_m(x + o) as a bivariate polynomial. Exploration with pre-registered expectations (README result 21). *)
sinCosDoubling[x_, m_] := Module[{sc = {x/2^(m - 1), 1}}, Do[sc = {2 sc[[1]] sc[[2]], 1 - 2 sc[[1]]^2}, {m - 1}]; sc];
h[x_, m_] := Expand[Total[sinCosDoubling[x, m]]];
hex[x_] := Sin[x] + Cos[x];
Print["=== A. the (o, x) coefficient matrix ==="];
M4 = CoefficientList[h[x + o, 4], {o, x}];
Print["m=4, rows o^0..o^6, columns x^0..x^6:"]; Print[MatrixForm[M4]];
p4 = CoefficientList[h[x, 4], x];
Print["equals p_{i+k} Binomial[i+k, k]: ", M4 === Table[If[i + k <= 6, p4[[i + k + 1]] Binomial[i + k, k], 0], {i, 0, 6}, {k, 0, 6}], ";  symmetric: ", M4 === Transpose[M4]];
Print["exact-function limit: Series coefficients of hex(x+o): ", Table[SeriesCoefficient[hex[x + o], {x, 0, k}, {o, 0, i}], {i, 0, 4}, {k, 0, 4}] // MatrixForm, "  = eps_{i+k}/(i! k!) with eps = (1,1,-1,-1) periodic: ",
  Table[SeriesCoefficient[hex[x + o], {x, 0, k}, {o, 0, i}], {i, 0, 4}, {k, 0, 4}] === Table[{1, 1, -1, -1}[[Mod[i + k, 4] + 1]]/(i! k!), {i, 0, 4}, {k, 0, 4}]];
Print["damping along anti-diagonals, m=6: p_n / (eps_n / n!) for n = 0..9: ", N[Table[CoefficientList[h[x, 6], x][[n + 1]]/({1, 1, -1, -1}[[Mod[n, 4] + 1]]/n!), {n, 0, 9}], 6]];

Print["=== B. the maximum of h_m near pi/4 and Archimedes ==="];
om[m_] := o /. FindRoot[D[h[x, m], x] == 0 /. x -> o, {o, N[Pi/4, 60]}, WorkingPrecision -> 50, AccuracyGoal -> 40];
Do[Module[{o0 = om[m]},
  Print["m=", m, "  4 o_m - pi = ", N[4 o0 - Pi, 6], "   -(pi^3/6) 4^-m = ", N[-Pi^3/6/4^m, 6], "   ratio ", N[(4 o0 - Pi)/(-Pi^3/6/4^m), 8],
    "   Archimedes 2^m sin(pi/2^m) - pi = ", N[2^m Sin[Pi/2^m] - Pi, 6], "   (4 o_m - 2^m sin(pi/2^m)) 16^m = ", N[(4 o0 - 2^m Sin[Pi/2^m]) 16^m, 6], "  predicted -pi^5/8 = ", N[-Pi^5/8, 6]]], {m, 5, 12}];

Print["=== C. re-centring at the maximum: odd part ==="];
Do[Module[{o0 = om[m], odd},
  odd = Expand[(h[o0 + x, m] - h[o0 - x, m])/2];
  Print["m=", m, "  odd part coefficients x^1, x^3, x^5 times 4^m: ", N[{Coefficient[odd, x, 1], Coefficient[odd, x, 3], Coefficient[odd, x, 5]} 4^m, 6], "   predicted x^3 -> -2 sqrt2 pi = ", N[-2 Sqrt[2] Pi, 6], ", x^5 -> +2 sqrt2 pi/6 = ", N[2 Sqrt[2] Pi/6, 6]]], {m, 6, 11}];

Print["=== D. Gaussian-integer orbits ==="];
orb = NestList[{2 #[[1]] #[[2]], 1 - 2 #[[1]]^2} &, {1, 1}, 6];
Print["orbit of (s,c) = (1,1), i.e. z = 1 + i under z -> z^2 - (|z|^2 - 1): ", orb];
Print["h_m(2^(m-1)) = s + c: ", Total /@ orb, ";  norms |z|^2: ", Table[p . p, {p, orb}], ";  |z|^2 - 1 = (2^k prod s_j)^2: ", Table[orb[[k + 1]] . orb[[k + 1]] - 1 == (2^k Product[orb[[j + 1, 1]], {j, 0, k - 1}])^2, {k, 0, 6}]];
Print["check h_m(2^(m-1)) from the polynomial, m=1..5: ", Table[h[2^(m - 1), m], {m, 1, 5}]];

Print["=== E. leading-coefficient exponents (powers of 1/2) ==="];
J[n_] := (2^n - (-1)^n)/3;
eS = Table[-Log2[Abs[Coefficient[Expand[sinCosDoubling[x, m][[1]]], x, J[m]]]], {m, 1, 9}];
eC = Table[-Log2[Abs[Coefficient[Expand[sinCosDoubling[x, m][[2]]], x, 2 J[m - 1]]]], {m, 1, 9}];
Print["e_S = ", eS, "  e_C = ", eC];
sol = RSolve[{es[m + 1] == es[m] + ec[m] + J[m] + 2 J[m - 1] - 1, ec[m + 1] == 2 es[m] + 2 J[m] - 1, es[1] == 0, ec[1] == 0}, {es[m], ec[m]}, m];
Print["RSolve closed form: ", Simplify[sol], "   check m=1..9: ", Table[{es[m], ec[m]} /. sol[[1]], {m, 1, 9}] === Transpose[{eS, eC}]];
