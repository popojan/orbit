(* c1(k) for integer slope k: G(z)=phi(z)^(k+1), phi=(z/2)(1+phi^(k+1)) *)
kap = k + 1;
w = kap (2 r - 1)/(2 r);  (* kap r^(kap-1)/2 with r^k=(2r-1)/r *)
b = r/(1 - w);
cc = (w (kap - 1) b^2/r + 2 w b)/(1 - w);
g1 = 2 w b;
g2 = 2 w (kap - 1) b^2/r + 2 w cc;
c1 = Simplify[((k - 1)^2 (g2 + g1)/kap^2 + (k - 3) g1/kap)/4];
Print["c1(k,r) = ", Factor[c1]];
Print["Enu = ", Factor[g1/kap], "  Enu2 = ", Factor[(g2+g1)/kap^2]];
Do[
  rr = r /. First[Select[NSolve[r^(kk + 1) - 2 r + 1 == 0, r, WorkingPrecision -> 40], (Im[r /. #] == 0 && 1/2 < Re[r /. #] < 1) &]];
  Print[kk, "  ", N[c1 /. {k -> kk, r -> rr}, 20]], {kk, 2, 5}];
Print[FullSimplify[c1 /. {k -> 2, r -> (Sqrt[5] - 1)/2}], "  ", N[6/(5 Sqrt[5]), 20]];
(* direct series check of E[nu;ruin], E[nu^2;ruin] for k=2 via phi series *)
ser = Module[{ph = 0}, Do[ph = Normal[Series[(z/2) (1 + ph^3), {z, 0, 400}]], {140}]; ph];
G = Normal[Series[ser^3, {z, 0, 400}]];
cl = CoefficientList[G, z];
Print[N[Sum[cl[[i + 1]] ((1) (i/3)^2 + (-1) (i/3))/4, {i, 0, 400}], 15]];
(* e3 of second exterior power, general n: test n=6 numerically *)
xs = {2, 3, 5, 7, 11, 13};
e[m_] := SymmetricPolynomial[m, xs];
pr = Times @@@ Subsets[xs, {2}];
Print[SymmetricPolynomial[3, pr] - (e[3]^2 + e[1]^2 e[4] - 2 e[2] e[4]), "  vs  ", -e[1] e[5] + e[6], "  e2: ", SymmetricPolynomial[2, pr] - (e[1] e[3] - e[4])];
