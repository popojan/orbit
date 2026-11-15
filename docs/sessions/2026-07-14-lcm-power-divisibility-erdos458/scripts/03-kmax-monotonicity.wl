(* 03-kmax-monotonicity.wl
   Follow-up: can the primorial condition break AFTER the initial segment?
   Late failures for some fixed k exist iff k_max(p) = Floor[theta(p)/ln p] ever dips
   at consecutive primes. Note Floor[Log[p, p#+1]] = Floor[theta(p)/ln p] exactly:
   p# is never a power of p (p^2 does not divide p#) and p#+1 is never a power of p
   (p does not divide p#+1), so the floor is insensitive to the +1.
   Run: wolframscript -file 03-kmax-monotonicity.wl   (~1 min) *)

(* k=2 witnesses for the only two failures *)
Print["p=2: (3-1)^2=4 | lcm(1..3)=", LCM @@ Range@3, " ? ", Divisible[LCM @@ Range@3, 4]];
Print["p=3: (7-1)^2=36 | lcm(1..7)=", LCM @@ Range@7, " ? ", Divisible[LCM @@ Range@7, 36]];

(* monotonicity of k_max over all p <= 10^6, 80-digit accumulated theta;
   dip criterion: k_max ratio drops iff theta(p) ln(p'/p) > ln p ln p'  (~ gap > ln^2 p) *)
theta = N[0, 80]; prevk = 0; dips = 0;
minfrac = 1; minAt = 0; maxratio = 0; ratioAt = 0;
p = 2; prevp = 0;
While[p <= 10^6,
  If[prevp > 0,
    r = theta*Log[p/prevp]/(Log[prevp]*Log[p]);
    If[r > maxratio, maxratio = r; ratioAt = prevp]];
  theta = theta + Log[N[p, 80]];
  k = Floor[theta/Log[p]];
  If[p > 2,   (* p=2 has theta/ln p = 1 exactly, trivial integer hit *)
    frac = Min[FractionalPart[theta/Log[p]], 1 - FractionalPart[theta/Log[p]]];
    If[frac < minfrac, minfrac = frac; minAt = p]];
  If[k < prevk, dips++; Print["DIP at p=", p, ": k_max drops ", prevk, " -> ", k]];
  prevk = k; prevp = p; p = NextPrime[p]];
Print["primes checked up to 10^6;  dips found: ", dips];
Print["max dip-criterion ratio = ", N[maxratio, 4], " at p=", ratioAt, "  (dip needs > 1)"];
Print["min integer-distance of theta/ln p (p>2): ", N[minfrac, 6], " at p=", minAt,
  "  (floor computation certified)"];

(* first breaking k per primorial = k_max(p)+1 *)
Print["first breaking k per primorial: ",
  Table[{p, Floor@Log[p, Times @@ Prime@Range@PrimePi@p + 1] + 1}, {p, Prime@Range@12}]];
