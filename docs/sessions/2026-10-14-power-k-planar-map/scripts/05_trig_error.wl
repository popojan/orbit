(* 05: H6, H7 -- seed 1 + i x/k^m, m steps of z^k + h (|z|^2 - 1); h = -1 (Jan's family) and h = -k/2 (corrected). *)
run[k_, h_, x_, m_] := Module[{z = N[1 + I x/k^m, 120]},
  Do[z = z^k + h (Abs[z]^2 - 1), {m}]; {Arg[z] - x, Log[Abs[z]]}];
predPhase[k_, m_, x_, h_] := If[h == -1, x^3 k^(-2 m) (-1/3 + Sum[(k - 2)^j, {j, 0, m - 1}]), x^3 k^(-2 m) (k/2 - 1/3)];
predRad[k_, m_, x_] := x^2/2 (k - 2)^m k^(-2 m);
x0 = 1/2;
Do[Print["k=", k, ", h=", h];
  Do[Module[{e = N[run[k, h, x0, m], 30]},
    Print["   m=", m, ": phase err ", ScientificForm[e[[1]], 4], "  ratio ", NumberForm[e[[1]]/predPhase[k, m, x0, h], 6],
      ";  ln|z| ", ScientificForm[e[[2]], 4], If[h == -1 && k >= 3, Row[{"  ratio ", NumberForm[e[[2]]/predRad[k, m, x0], 6]}], ""]]],
   {m, 2, 14, 3}], {k, 2, 5}, {h, If[# == 2, {-1}, {-1, -#/2}] &[k]}];
(* per bit of angle resolution: error after reaching x from seed angle t = x/k^m, against log2(x/t) *)
Print["per-bit comparison at x = 1/2: total error |z_m - e^(ix)| vs b = log2(k^m)"];
Do[Do[Module[{z = N[1 + I x0/k^m, 120]}, Do[z = z^k + h (Abs[z]^2 - 1), {m}];
    Print["   k=", k, " h=", h, " m=", m, " b=", N[m Log2[k], 4], " err=", ScientificForm[N[Abs[z - Exp[I x0]], 20], 4],
      "  err*4^b/x^3=", N[Abs[z - Exp[I x0]] 4^(m Log2[k])/x0^3, 5]]], {m, Ceiling[12/Log2[k]], Ceiling[12/Log2[k]]}],
  {k, 2, 5}, {h, Union[{-1, -k/2}]}];
