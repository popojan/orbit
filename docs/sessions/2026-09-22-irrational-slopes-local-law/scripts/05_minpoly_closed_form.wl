(* 05_minpoly_closed_form.wl -- Jan's observation on the coefficients of the minimal polynomials.
   Claims to test (written before running):
   K1  integer slopes: minpoly of C(k) is m_k(x) = (-1)^(k+1) [(1-x)^(k+1) + 2x - 1]/x
       (alternating Pascal row k+1, constant term (-1)^k (k-1)); the coefficient of x^(k-2) is
       Binomial[k+1, 2], so Jan's Differences are 4, 5, ..., 16.
   K2  every slope: minpoly of C(p/q) equals (up to a power, if subset products coincide) the
       characteristic polynomial of the q-th compound (exterior power) of the companion matrix of
       Ntilde(z) = (-1)^n N(1-z), whose roots are u_i = 1 - y_i.  Tested at 3/2, 5/2, 4/3, 7/3, 5/3.
   K3  the 3/2 coefficients are the classical second-compound formulas in e_j = e_j(u):
       e1(L^2) = e2, e2(L^2) = e1 e3 - e4, e3(L^2) = e3^2 + e1^2 e4 - 2 e2 e4. *)
<< Orbit`
mp[z_] := MinimalPolynomial[BeattyBarrierConstant[z, Method -> "KernelRoots", WorkingPrecision -> Infinity], x];
Print["K1: integer slopes k = 2..16"];
k1 = Table[Expand[mp[k]] === Expand[(-1)^(k + 1) ((1 - x)^(k + 1) + 2 x - 1)/x], {k, 2, 16}];
Print["  closed form holds: ", k1];
Print["  Jan's quantity, coefficient of x^(k-2), k = 3..16: ", Table[Coefficient[mp[k], x, k - 2], {k, 3, 16}]];
Print["  its Differences: ", Differences[Table[Coefficient[mp[k], x, k - 2], {k, 3, 16}]],
  "   (= Binomial[k+1,2] differences)"];
Print[""];
kerN[p_, q_] := Cancel[(y^(p + q) - 2 y^q + 1)/(y - 1)];
ntilde[p_, q_] := Expand[(-1)^(p + q - 1) (kerN[p, q] /. y -> 1 - z)];
companion[poly_, var_] := Module[{n = Exponent[poly, var], c},
  c = CoefficientList[poly, var];   (* monic: c[[n+1]] = 1 *)
  Table[Which[i == n, -c[[j]], j == i + 1, 1, True, 0], {i, n}, {j, n}]];
Print["K2: minpoly vs characteristic polynomial of the q-th compound of the companion matrix of Ntilde"];
Do[Module[{p = Numerator[al], q = Denominator[al], nt, A, cp, m},
   nt = ntilde[p, q]; A = companion[nt, z];
   cp = Expand[CharacteristicPolynomial[Minors[A, q], x]];
   m = Expand[mp[al]];
   Print["  ", al, ": deg minpoly = ", Exponent[m, x], ", deg compound charpoly = ", Exponent[cp, x],
    ", equal: ", cp === m, If[cp =!= m, StringJoin["  (charpoly / minpoly = ", ToString[Factor[cp/m]], ")"], ""]]],
  {al, {3/2, 5/2, 4/3, 7/3, 5/3}}];
Print[""];
Print["K3: slope 3/2 -- Ntilde(z) = ", ntilde[3, 2], ";  e_j(u) = ", Reverse[Rest[Reverse[CoefficientList[ntilde[3, 2], z]]]] (-1)^Range[4]];
e = Association[Thread[Range[4] -> Reverse[Most[CoefficientList[ntilde[3, 2], z]]] (-1)^Range[4]]];
Print["  e2 = ", e[2], ",  e1 e3 - e4 = ", e[1] e[3] - e[4], ",  e3^2 + e1^2 e4 - 2 e2 e4 = ", e[3]^2 + e[1]^2 e[4] - 2 e[2] e[4],
  "   vs minpoly coefficients (x^5, x^4, x^3): ", -Coefficient[mp[3/2], x, 5], ", ", Coefficient[mp[3/2], x, 4], ", ", -Coefficient[mp[3/2], x, 3]];
Print["  N(1+x) for 3/2 = ", Expand[kerN[3, 2] /. y -> 1 + x], "   trace of C(3/2) = [x^(p-1)] N(1+x) = ", Coefficient[Expand[kerN[3, 2] /. y -> 1 + x], x, 2]];
Print[""];
Print["K4 (post-hoc, derived from K2): e_m(u) = Binomial[p+q, m] - 2 Binomial[q, p+q-m], so for fixed q and j the"];
Print["    coefficient of x^(deg-j) is a polynomial in p of degree q j once p > q j.  q = 2, j = 2: (p+2) C(p+2,3) - C(p+2,4)"];
Do[Module[{m = mp[p/2], d},
   d = Exponent[m, x];
   Print["    p = ", p, ": deg ", d, ",  coefficient of x^(deg-2) = ", Coefficient[m, x, d - 2],
    ",  formula = ", (p + 2) Binomial[p + 2, 3] - Binomial[p + 2, 4],
    ",  e_m check m=1..4: ", Table[Binomial[p + 2, mm] - 2 Binomial[2, p + 2 - mm], {mm, 1, 4}] ===
      (Reverse[Most[CoefficientList[ntilde[p, 2], z]]] (-1)^Range[p + 1])[[1 ;; 4]]]],
  {p, {5, 7, 9, 11}}];
