(* 02: written after run 01. D2 phase/radius decomposition and closed-form leading error (derived from the
   linearised doubling after seeing the x^5 coefficient of run 01 converge to -1/(12 sqrt2));
   F2 Euler step + cubic seed constant; E2 comparison at the true degree ceil(2^m/3); E3 levels for double precision. *)
diagSin[x_] := (Sin[x] + Cos[x])/Sqrt[2];
linearSeed = {#, 1} &; cubicSeed = {# - #^3/6, 1 - #^2/2} &;
normStep = {2 #1 #2, 1 - 2 #1^2} &; eulerStep = {2 #1 #2, #2^2 - #1^2} &;
sinCosDoubling[x_, m_, seed_: linearSeed, step_: normStep] := Module[{sc = seed[x/2^(m - 1)]}, Do[sc = step @@ sc, {m - 1}]; sc];
approx[x_, m_, seed_: linearSeed, step_: normStep] := Total[sinCosDoubling[x, m, seed, step]]/Sqrt[2];

Print["=== D2. phase and radius of (S_m, C_m), linear seed; prediction theta_m = (8/3) x^3/4^m + O(8^-m), radius defect O(8^-m) ==="];
phase[x_, m_] := Module[{sc = sinCosDoubling[N[x, 60], m]}, Mod[ArcTan[sc[[2]], sc[[1]]] - x + Pi, 2 Pi] - Pi];  (* wrap: ArcTan cuts at -pi *)
radius[x_, m_] := Module[{sc = sinCosDoubling[N[x, 60], m]}, Sqrt[sc . sc] - 1];
Do[Print["D2 x=", x, "  4^m theta_m/x^3, m=8,10,12,14: ", N[Table[4^m phase[x, m]/x^3, {m, 8, 14, 2}], 6], "   predicted 8/3=", N[8/3, 6]], {x, {1/2, 1, 2, 3, Pi}}];
Do[Print["D2 x=", x, "  radius defect ratios per level, m=8..13: ", N[Ratios[Table[radius[x, m], {m, 8, 13}]]^-1, 5], "  8^m*defect at m=13: ", N[8^13 radius[x, 13], 5]], {x, {1, 3}}];
Print["D2 series of theta_m - (8/3)x^3/4^m, m=6,7,8 (expect no x^3 term; x^5 coefficient should fall by 16 per level): ",
  Table[Normal[Series[ArcTan[sinCosDoubling[x, m][[1]]/sinCosDoubling[x, m][[2]]] - x - (8/3) x^3/4^m, {x, 0, 5}]] // Simplify, {m, 6, 8}]];
Print["D2 exact defect recursion: (2sc)^2 + (1-2s^2)^2 - 1 - 4 s^2 (s^2 + c^2 - 1) = ", Simplify[(2 s c)^2 + (1 - 2 s^2)^2 - 1 - 4 s^2 (s^2 + c^2 - 1)]];
Print["D2 defect product formula delta_m = t^2 prod_j 4 S_j^2 vs direct, x=1, m=6: ",
  Module[{t = 1/2^5, sc = {1/2^5, 1}, prod = 1}, Do[prod *= 4 sc[[1]]^2; sc = {2 sc[[1]] sc[[2]], 1 - 2 sc[[1]]^2}, {5}]; {t^2 prod - (sc . sc - 1), N[t^2 prod, 5], N[1^12/2^30, 5]}]];
Print["D2 phase after the first step: arctan(2t/(1-2t^2)) - 2t = ", Series[ArcTan[2 t/(1 - 2 t^2)] - 2 t, {t, 0, 5}] // Normal, "  -> (4/3)t^3 doubled m-2 times = (8/3)x^3/4^m"];
Print["D2 (sigma_m - sigma)/(x^3 sigma(-x) 4^(2-m)/6), m=10, x=1/2,1,2,3,pi: ",
  N[Table[(approx[N[x, 60], 10] - diagSin[N[x, 60]])/(x^3 diagSin[-x] 4^(2 - 10)/6), {x, {1/2, 1, 2, 3, Pi}}], 6]];
Print["D2 same at m=4 (submitted level), x=1/2,1,2,3: ",
  N[Table[(approx[N[x, 60], 4] - diagSin[N[x, 60]])/(x^3 diagSin[-x] 4^(2 - 4)/6), {x, {1/2, 1, 2, 3}}], 4]];
Print["D2 backward error: xt with sigma(xt) = sigma_m(x); (xt - x) 4^m/x^3 at m=10: ",
  N[Table[Module[{xt}, xt = xt /. FindRoot[diagSin[xt] == approx[N[x, 60], 10], {xt, N[x, 60]}, WorkingPrecision -> 50]; (xt - x) 4^10/x^3], {x, {1/2, 1, 2, 3}}], 6]];

Print["=== F2. Euler step + cubic seed: predicted leading error -x^4 sigma(x)/(3 8^m), i.e. x^4 coefficient -1/(3 8^m sqrt2) ==="];
Print["F2 series m=3..5: ", Table[Normal[Series[approx[x, m, cubicSeed, eulerStep] - diagSin[x], {x, 0, 4}]] // Simplify, {m, 3, 5}],
  "  predicted: ", Table[-1/(3 8^m Sqrt[2]), {m, 3, 5}]];

Print["=== E2. degrees and fair comparison ==="];
deg[m_] := Exponent[Expand[Total[sinCosDoubling[x, m]]], x];
Print["E2 deg sigma_m, m=1..8: ", Table[deg[m], {m, 1, 8}], "  ceil(2^m/3): ", Table[Ceiling[2^m/3], {m, 1, 8}]];
Print["E2 deg S_m: ", Table[Exponent[Expand[sinCosDoubling[x, m][[1]]], x], {m, 1, 8}], "  Jacobsthal (2^m-(-1)^m)/3: ", Table[(2^m - (-1)^m)/3, {m, 1, 8}]];
Print["E2 deg C_m: ", Table[Exponent[Expand[sinCosDoubling[x, m][[2]]], x], {m, 1, 8}], "  2 J_{m-1}: ", Table[2 (2^(m - 1) - (-1)^(m - 1))/3, {m, 1, 8}]];
grid[a_, n_] := Table[N[a (2 k/n - 1), 60], {k, 0, n}];
maxErr[f_, pts_] := Max[Abs[f /@ pts]];
g3 = grid[3, 3000];
cheb[d_, a_] := Module[{nodes = Table[N[a Cos[(2 k + 1) Pi/(2 (d + 1))], 80], {k, 0, d}]}, InterpolatingPolynomial[Transpose[{nodes, diagSin /@ nodes}], x]];
Print["E2 header: m, d=deg sigma_m, recurrence, Taylor_d, Chebyshev interpolant_d, Euler variant (its degree 2^(m-1)) -- max|err| on [-3,3]"];
Do[Module[{d = deg[m], tay, ch, rec, eul},
  rec = maxErr[approx[#, m] - diagSin[#] &, g3];
  eul = maxErr[approx[#, m, linearSeed, eulerStep] - diagSin[#] &, g3];
  tay = Module[{p = Normal[Series[diagSin[x], {x, 0, d}]]}, maxErr[Function[t, (p /. x -> t) - diagSin[t]], g3]];
  ch = Module[{p = cheb[d, 3]}, maxErr[Function[t, (p /. x -> t) - diagSin[t]], g3]];
  Print["E2 m=", m, " d=", d, "  rec=", N[rec, 3], "  Taylor_d=", N[tay, 3], "  Chebyshev_d=", N[ch, 3], "  Euler(deg ", 2^(m - 1), ")=", N[eul, 3]]], {m, 2, 7}];

Print["=== E3. levels needed for double precision on [-pi/4, pi/4] (law: (8/3)(pi/4)^3/4^m <= 2^-53 gives m = 27) ==="];
gq = grid[Pi/4, 400];
Print["E3 max|err| on [-pi/4,pi/4] for m=26,27,28: ", N[Table[maxErr[approx[#, m] - diagSin[#] &, gq], {m, 26, 28}], 3], "   2^-53 = ", N[2^-53, 3]];
Print["E3 cost: 2(m-1) multiplications at m=27 -> ", 2 (27 - 1), "; Taylor degree 13 in x^2 after the same reduction: 7 multiplications, error ", N[(Pi/4)^15/15!, 3]];
