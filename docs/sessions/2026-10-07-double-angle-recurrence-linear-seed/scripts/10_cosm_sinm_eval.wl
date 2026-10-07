(* 10_cosm_sinm_eval.wl — H12. Errors of the authors' cosmsinm (I-2S^2) and the 2C^2-I patch against 90-digit references;
   predicted winner from the angle products over the doublings the code actually performed. Input: directory $COSM_OUT written by 10_cosm_sinm_driver.m *)
outdir = Environment["COSM_OUT"];
idx = Import[FileNameJoin[{outdir, "index.txt"}], "Table"];
n = 8; u = 2.^-52; id = IdentityMatrix[n];
taylorSC[X_, K_] := Module[{X2 = X . X, tC, tS, C, S, idm = IdentityMatrix[Length[X]]},
  tC = idm; C = idm; tS = X; S = X;
  Do[tC = -tC . X2/((2 k - 1) (2 k)); C += tC; tS = -tS . X2/((2 k) (2 k + 1)); S += tS, {k, 1, K}]; {S, C}];
refSC[A_] := Module[{s0 = Max[0, Ceiling[Log2[Norm[A]]]], SC}, SC = taylorSC[SetPrecision[A, 90]/2^s0, 45];
  Do[SC = {2 SC[[1]] . SC[[2]], id - 2 SC[[1]] . SC[[1]]}, {s0}]; SC];
readM[name_, suf_] := N[Import[FileNameJoin[{outdir, name <> "_" <> suf <> ".txt"}], "Table"]];
relErr[M_, R_] := Norm[M - R, "Frobenius"]/Norm[R, "Frobenius"];
fmt[x_] := ToString[NumberForm[N[x], 3]];
(* predicted log-amplification of the radial channel for the worst eigencomponent; angles before doubling i: lambda 2^i / 2^s *)
gVar[lams_, s_, f_] := Max[Table[Sum[Log[Max[4 f[Re[l] 2^i/2^s]^2, 10.^-300]], {i, 0, s - 1}], {l, lams}]];
rows = {};
Do[Module[{name = r[[1]], schur = r[[2]], s = r[[3]], m = r[[4]], A, ref, Cn, Sn, Cb, Sb, eCn, eCb, eSn, eSb, lams, L, pred, meas},
  A = readM[name, "A"]; ref = refSC[A];
  Cn = readM[name, "Cn"]; Sn = readM[name, "Sn"]; Cb = readM[name, "Cb"]; Sb = readM[name, "Sb"];
  eCn = relErr[Cn, N[ref[[2]]]]/u; eCb = relErr[Cb, N[ref[[2]]]]/u; eSn = relErr[Sn, N[ref[[1]]]]/u; eSb = relErr[Sb, N[ref[[1]]]]/u;
  lams = Eigenvalues[A];
  L = If[s > 0, gVar[lams, s, Sin] - gVar[lams, s, Cos], 0.];   (* < 0: I-2S^2 predicted better; > 0: 2C^2-I predicted better *)
  pred = Which[s == 0, "-", L < 0, "norm", True, "sb"]; meas = If[eCn < eCb, "norm", "sb"];
  AppendTo[rows, {name, schur, s, m, eCn, eCb, eSn, eSb, L, pred, meas, Norm[ref[[2]], "Frobenius"]}];
  Print[name, "  schur=", schur, " s=", s, " m=", m, "  cos err/u: I-2S^2 ", fmt[eCn], "  2C^2-I ", fmt[eCb], "  (ratio ", fmt[eCb/eCn], ")   sin err/u: ", fmt[eSn], " / ", fmt[eSb],
    "   L=", fmt[L], " predicted ", pred, " measured ", meas, "  ||cos A||_F=", fmt[Norm[ref[[2]], "Frobenius"]]]], {r, idx}];
sel[pat_] := Select[rows, StringMatchQ[#[[1]], pat] &];
Print["=== summaries ==="];
Module[{pm = sel["pm_rho*"], clear},
  clear = Select[pm, #[[3]] > 0 && Abs[#[[9]]] > 1 &];
  Print["pm family (eigenvalues ±rho, no Schur): ", Length[pm], " cases, ", Length[clear], " with s>0 and |L|>1; predicted winner correct in ",
    Count[clear, _?(#[[10]] == #[[11]] &)], " of them; I-2S^2 wins in ", Count[Select[pm, #[[3]] > 0 &], _?(#[[11]] == "norm" &)], " of ", Count[pm, _?(#[[3]] > 0 &)], " cases with s>0; geometric mean of ratio err(2C^2-I)/err(I-2S^2) = ",
    fmt[Exp[Mean[Log[#[[6]]/#[[5]] & /@ Select[pm, #[[3]] > 0 &]]]]]]];
Module[{lg = sel["log_rho*"], s4},
  s4 = Select[lg, #[[3]] >= 4 &];
  Print["log family (eigenvalues rho..rho/128, no Schur): I-2S^2 wins in ", Count[s4, _?(#[[11]] == "norm" &)], " of ", Length[s4], " cases with s>=4; geometric mean ratio = ", fmt[Exp[Mean[Log[#[[6]]/#[[5]] & /@ s4]]]]]];
Module[{sp = sel["spread_rho*"]}, Print["spread family (no Schur): I-2S^2 wins in ", Count[sp, _?(#[[11]] == "norm" &)], " of ", Length[sp], "; geometric mean ratio ", fmt[Exp[Mean[Log[#[[6]]/#[[5]] & /@ sp]]]]]];
Module[{ns = Join[sel["pmschur_rho*"], sel["logschur_rho*"]]}, Print["normal matrices with Schur (diagonal recomputed): max cos err/u over both variants = ", fmt[Max[Join[#[[5]] & /@ ns, #[[6]] & /@ ns]]], " (", Length[ns], " cases)"]];
Module[{nn = Join[sel["tri_rho*"], sel["jordan_rho*"], sel["gal_*"]], nn1},
  nn1 = Select[nn, #[[3]] > 0 &];
  Print["non-normal (triangular, Jordan, gallery; default and no-Schur paths): I-2S^2 wins in ", Count[nn1, _?(#[[11]] == "norm" &)], " of ", Length[nn1], " cases with s>0; geometric mean ratio err(2C^2-I)/err(I-2S^2) = ", fmt[Exp[Mean[Log[#[[6]]/#[[5]] & /@ nn1]]]]]];
