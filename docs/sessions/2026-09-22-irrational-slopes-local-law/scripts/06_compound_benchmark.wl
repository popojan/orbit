(* 06_compound_benchmark.wl -- is the compound / power-sum route to the exact C(p/q) really faster
   than RootReduce of the product of (1 - y_i)?  Measured before touching the paclet.
   Route: e_m(u) = Binomial[p+q, m] - 2 Binomial[q, p+q-m] (u_i = 1 - y_i); power sums of u by
   Newton up to q D; E_m = e_q(u^m) by Newton on p_{km}; P(x) = Sum (-1)^j c_j x^(D-j) with c_j by
   Newton on E_1..E_D.  P = Prod_S (x - Pi_S(1)), all exact integers. *)
<< Orbit`
compoundPoly[p_, q_, x_] := Module[{n = p + q - 1, dd = Binomial[p + q - 1, q], e, ps, EE, c},
  e = Table[Binomial[p + q, m] - 2 Binomial[q, p + q - m], {m, 0, n}];
  ps = ConstantArray[0, q dd];
  Do[ps[[j]] = Sum[(-1)^(m - 1) e[[m + 1]] ps[[j - m]], {m, 1, Min[j - 1, n]}] +
     If[j <= n, (-1)^(j - 1) j e[[j + 1]], 0], {j, 1, q dd}];
  EE = Table[Module[{ee = ConstantArray[0, q + 1]}, ee[[1]] = 1;
     Do[ee[[k + 1]] = Sum[(-1)^(i - 1) ee[[k - i + 1]] ps[[i m]], {i, 1, k}]/k, {k, 1, q}];
     ee[[q + 1]]], {m, 1, dd}];
  c = ConstantArray[0, dd + 1]; c[[1]] = 1;
  Do[c[[j + 1]] = Sum[(-1)^(i - 1) c[[j - i + 1]] EE[[i]], {i, 1, j}]/j, {j, 1, dd}];
  Sum[(-1)^j c[[j + 1]] x^(dd - j), {j, 0, dd}]];

kp[alpha_] := With[{p = Numerator[alpha], q = Denominator[alpha]}, Cancel[(y^(p + q) - 2 y^q + 1)/(y - 1)]];
rootIndex[m_, x0_, delta_] := Module[{below, near},
  below = CountRoots[m, {x, -Infinity, x0 - delta}]; near = CountRoots[m, {x, x0 - delta, x0 + delta}];
  If[near == 1, below + 1, $Failed]];

Print["slope  deg   t_compound   t_sqfree   t_factor(<=400s)   t_irredQ   t_countroots  t_rootreduce(<=400s)  minpoly agrees"];
Do[Module[{p = Numerator[al], q = Denominator[al], dd, tc, P, ts, sq, tf, fac, ti, irr, x0, tr, idx, trr, rr, agree},
   dd = Binomial[p + q - 1, q];
   {tc, P} = AbsoluteTiming[compoundPoly[p, q, x]];
   {ts, sq} = AbsoluteTiming[Exponent[PolynomialGCD[P, D[P, x]], x] == 0];
   {tf, fac} = AbsoluteTiming[TimeConstrained[FactorList[P], 400, $Aborted]];
   {ti, irr} = AbsoluteTiming[TimeConstrained[IrreduciblePolynomialQ[P], 400, $Aborted]];
   x0 = Rationalize[BeattyBarrierConstant[al, Method -> "KernelRoots", WorkingPrecision -> 60], 10^-55];
   {tr, idx} = AbsoluteTiming[TimeConstrained[rootIndex[P, x0, 10^-40], 400, $Aborted]];
   {trr, rr} = AbsoluteTiming[If[dd <= 260,
       TimeConstrained[BeattyBarrierConstant[al, Method -> "KernelRoots", WorkingPrecision -> Infinity, "Reduce" -> True], 400, $Aborted],
       "skipped"]];
   agree = If[rr === $Aborted || rr === "skipped", "-", Expand[MinimalPolynomial[rr, x]] === Expand[P]];
   Print[al, "  ", dd, "   ", Round[tc, 0.01], "   ", Round[ts, 0.01], "   ",
    If[fac === $Aborted, ">400", Round[tf, 0.01]], "(", If[fac === $Aborted, "?", Length[fac] - 1], " factors)   ",
    If[irr === $Aborted, ">400", Round[ti, 0.01]], "(", irr, ")   ", If[idx === $Aborted, ">400", Round[tr, 0.01]], "(idx ", idx, ")   ",
    If[rr === $Aborted, ">400", If[rr === "skipped", "skipped", Round[trr, 0.01]]], "   ", agree]],
  {al, {11/2, 13/2, 8/3, 17/2, 7/4, 6/5, 11/3, 7/5, 9/4, 8/5, 7/6}}];
