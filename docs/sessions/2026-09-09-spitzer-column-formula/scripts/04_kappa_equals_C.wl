(* 04_kappa_equals_C.wl  (session 2026-09-09-spitzer-column-formula)

   From sigma = sigma^- Exp[Lambda]:   J(p/q) = (sigma - sigma^-)/2 = C^-(p/q) (Exp[Lambda] - 1),
   and Lambda = b + O(mu^(2q)) with b = (p+q-1)!/(p! q!) 2^-(p+q) the ballot term (m = 1),
   so  J(p/q) = C^-(p/q) b (1 + O(q^(3/2) mu^q)).
   The paper writes J = kappa(p/q) b (1 + eps), eps = O(q^(3/2) mu^q).  Hence
     kappa(p/q) = C^-(p/q) (1 + O(q^(3/2) mu^q)),
   and along convergents p_k/q_k -> alpha irrational (C continuous there):
     kappa(alpha) = C(alpha).

   Pre-registered prediction (written before the run):
     H9: J/b at convergents of phi tends to C(phi) = 0.268433656297... (STATUS: kappa(phi) ~ 0.267),
         and at convergents of Sqrt[2] to C(Sqrt[2]) = 0.210868174592... (STATUS: kappa(Sqrt[2]) ~ 0.211).
         Falsified if the limit is visibly different from C(alpha).
*)
wp = 40;
cdf[n_, m_] := If[m < 0, 0, BetaRegularized[1/2, n, m + 1]];
tailGT[n_, alpha_] := 1 - cdf[n, Floor[alpha n]];
tailGE[n_, alpha_] := 1 - cdf[n, Ceiling[alpha n] - 1];
sigma[alpha_, nmax_] := Exp[-Sum[N[tailGT[n, alpha], wp]/n, {n, 1, nmax}]];
sigmaMinus[alpha_, nmax_] := Exp[-Sum[N[tailGE[n, alpha], wp]/n, {n, 1, nmax}]];
ballot[p_, q_] := (p + q - 1)!/(p! q!) 2^-(p + q);

report[alpha_, convs_, nmax_] := Module[{Calpha},
  Calpha = sigma[alpha, nmax]/2;
  Print["alpha = ", alpha, "   C(alpha) = ", N[Calpha, 15]];
  Print["  p/q      J(p/q)          b(p/q)          kappa=J/b       C^-(p/q)        kappa/C(alpha)"];
  Do[
    With[{p = Numerator[r], q = Denominator[r]},
      Module[{s, sm, J, b, k},
        s = sigma[r, nmax]; sm = sigmaMinus[r, nmax];
        J = (s - sm)/2; b = ballot[p, q]; k = J/b;
        Print["  ", r, "   ", N[J, 10], "   ", N[b, 10], "   ", N[k, 10], "   ", N[sm/2, 10], "   ", N[k/Calpha, 8]]]],
    {r, convs}]];

report[GoldenRatio, {2, 3/2, 5/3, 8/5, 13/8, 21/13, 34/21, 55/34}, 1500];
report[Sqrt[2], {3/2, 7/5, 17/12, 41/29, 99/70}, 4000];
