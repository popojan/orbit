(* Verify sol == pow, identities, and asymptotic limits *)

sol[m_, n_] := {(-n + n^(2 m))/(-1 + n),
   Sqrt[((n^2 - n^(2 m)) (-1 + n^(2 m)))/(-1 + n)^2]};

pow[n_, m_] := {x, y} /.
   Solve[{n^(2 m) == x^2 + y^2,
     ((n + 1)/2)^2 == (x - (n - 1)/2)^2 + y^2}, {x, y}];

Print["=== 1. pow[n,m] vs sol[m,n] (upper branch) ==="];
ps = pow[n, m];
Print["pow solutions: ", ps];
diff = FullSimplify[ps[[2]] - sol[m, n], Assumptions -> {n > 1, 0 < m < 1}];
Print["pow[[2]] - sol = ", diff];

{xn, yn} = sol[m, n];

Print["\n=== 2. Algebraic identities ==="];
Print["Y^2 - (X+1)(n-X) = ",
  FullSimplify[yn^2 - (xn + 1) (n - xn), Assumptions -> {n > 1, 0 < m < 1}]];
Print["X^2 + Y^2 - n^(2m) = ",
  FullSimplify[xn^2 + yn^2 - n^(2 m), Assumptions -> {n > 1, 0 < m < 1}]];
cos2 = (xn + 1)^2/((xn + 1)^2 + yn^2);
Print["cos^2(theta) - (n^(2m)-1)/(n^2-1) = ",
  FullSimplify[cos2 - (n^(2 m) - 1)/(n^2 - 1),
   Assumptions -> {n > 1, 0 < m < 1}]];

Print["\n=== 3. Position at n=1 (unit circle start) ==="];
x1 = Limit[xn, n -> 1, Assumptions -> {0 < m < 1}];
y1 = Limit[yn, n -> 1, Assumptions -> {0 < m < 1}];
Print["X(1) = ", x1, "  (expected 2m-1: ", FullSimplify[x1 - (2 m - 1)], ")"];
Print["Y(1) = ", y1,
  "  (expected 2 sqrt(m(1-m)): ",
  FullSimplify[y1 - 2 Sqrt[m (1 - m)]], ")"];
Print["X(1)^2 + Y(1)^2 = ", FullSimplify[x1^2 + y1^2]];

Print["\n=== 4. Asymptotics for 1/2 < m < 1 ==="];
Print["lim X = ",
  Limit[xn, n -> Infinity, Assumptions -> {1/2 < m < 1}]];
Print["lim X / n^(2m-1) = ",
  Limit[xn/n^(2 m - 1), n -> Infinity, Assumptions -> {1/2 < m < 1}]];
Print["lim Y / n^m       = ",
  Limit[yn/n^m, n -> Infinity, Assumptions -> {1/2 < m < 1}]];
Print["lim Y / X         = ",
  Limit[yn/xn, n -> Infinity, Assumptions -> {1/2 < m < 1}]];
Print["lim (Y/X)/n^(1-m) = ",
  Limit[yn/(xn n^(1 - m)), n -> Infinity, Assumptions -> {1/2 < m < 1}]];

Print["\n=== 5. Asymptotics for 0 < m < 1/2 ==="];
Print["lim X = ",
  Limit[xn, n -> Infinity, Assumptions -> {0 < m < 1/2}]];
Print["lim Y = ",
  Limit[yn, n -> Infinity, Assumptions -> {0 < m < 1/2}]];
Print["lim Y / n^m       = ",
  Limit[yn/n^m, n -> Infinity, Assumptions -> {0 < m < 1/2}]];

Print["\n=== 6. Direct slope limits at specific m ==="];
Do[
  s = Limit[yn/xn /. m -> mm, n -> Infinity];
  Print["m = ", mm, ":  lim Y/X = ", s],
  {mm, {1/4, 1/3, 1/2, 2/3, 3/4, 4/5, 15/16}}];

Print["\n=== 7. Asymptotic algebraic curve Y^2 ~ X^(2m/(2m-1)) for m>1/2 ==="];
Print["lim Y^2 / X^(2m/(2m-1)) = ",
  Limit[yn^2/xn^(2 m/(2 m - 1)), n -> Infinity,
   Assumptions -> {1/2 < m < 1}]];

Print["\n=== 8. Specific algebraic asymptotes ==="];
Do[
  ex = 2 mm/(2 mm - 1);
  c = Limit[yn^2/xn^ex /. m -> mm, n -> Infinity];
  Print["m = ", mm, ":  Y^2 / X^", ex, " -> ", c],
  {mm, {2/3, 3/4, 4/5, 15/16}}];
