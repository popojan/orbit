(* Check: 1/(n+1) = Re(1/(z+1)), and verify it is harmonic (dipole potential) *)

n[x_, y_] := (x^2 + x + y^2)/(x + 1);

(* 1. n+1 vs Re[1/(z+1)] *)
expr1 = 1/(n[x, y] + 1);
expr2 = (x + 1)/((x + 1)^2 + y^2);  (* = Re[1/(z+1)] with z = x + I y *)
Print["1/(n+1) - Re[1/(z+1)] = ",
  FullSimplify[expr1 - expr2]];

(* 2. Harmonicity *)
phi = (x + 1)/((x + 1)^2 + y^2);
lap = D[phi, x, x] + D[phi, y, y];
Print["Laplacian of Re[1/(z+1)] = ", FullSimplify[lap]];

(* 3. Verify n-isoline equation matches dipole equipotential *)
(* Set Re[1/(z+1)] = 1/(N+1) and check it's the n-circle (x+1)(N-x)=y^2 *)
diff = FullSimplify[
   (x + 1)/((x + 1)^2 + y^2) - 1/(nn + 1) /.
    y^2 -> (x + 1) (nn - x)];
Print["Dipole equipotential matches n-circle: ", diff];

(* 4. Conformal rectification: m-lines in (log|z|, log n) coordinates *)
(* sol gives |z|^2 = n^(2m), so log|z| = m log n *)
sol[m_, nn_] := {(-nn + nn^(2 m))/(-1 + nn),
   Sqrt[((nn^2 - nn^(2 m)) (-1 + nn^(2 m)))/(-1 + nn)^2]};

Do[
  {xx, yy} = sol[mm, nn];
  xi = (1/2) Log[xx^2 + yy^2];
  eta = Log[nn];
  ratio = FullSimplify[xi - mm eta,
    Assumptions -> {nn > 1, 0 < mm < 1}];
  Print["m = ", mm, ":  log|z| - m log n = ", ratio],
  {mm, {1/3, 1/2, 2/3, 4/5, 15/16}}];
