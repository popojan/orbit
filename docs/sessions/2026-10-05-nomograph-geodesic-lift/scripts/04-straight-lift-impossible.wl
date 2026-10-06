(* A 3D straight line projects orthogonally to a straight line; C_m is straight only for m = 1/2, 1 *)
sol[m_,n_]:={(-n+n^(2m))/(-1+n),Sqrt[((n^2-n^(2m))(-1+n^(2m)))/(-1+n)^2]};
Do[c=sol[m,#]&/@{2,10,1000};
  Print["m=",m,"  collinearity det of points n=2,10,1000: ",N[Det[Append[#,1]&/@c],20]],{m,{1/7,1/3,1/2,2/3,4/5}}];
