(* monopole at z0, dipole at -1 along +x (n-circles fixed). m=1/2 locus = {z on C_n : |z-z0|^2 = -pow(z0,C_n)} *)
pt[n_,z0_]:=Module[{x,y},{x,y}/.Last@NSolve[{(x-(n-1)/2)^2+y^2==((n+1)/2)^2,(x-z0[[1]])^2+(y-z0[[2]])^2==-(Total[(z0-{(n-1)/2,0})^2]-((n+1)/2)^2)},{x,y},Reals]];
Do[ps=pt[#,z0]&/@{2,10,100}; Print["z0=",z0,"  m=1/2 points: ",ps,"  collinearity det: ",Det[Append[#,1]&/@ps]],{z0,{{0,0},{0.4,0},{0,0.3},{0.2,0.5}}}];
