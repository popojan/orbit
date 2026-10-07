% 10_cosm_sinm_driver.m — H12. Run the authors' cosmsinm (Algorithm 6.2, cosine step C = I - 2S^2) and a copy patched
% only in that line (C = 2C^2 - I) on test matrices; write A and both results with 17 significant digits for the
% Mathematica evaluation (10_cosm_sinm_eval.wl). Patched copies live in papers/cosm_sinm_patched (gitignored).
1;
addpath('/home/jan/github/orbit/papers/cosm_sinm');          % normAm.m
addpath('/home/jan/github/orbit/papers/cosm_sinm_patched');  % cosmsinm_norm.m, cosmsinm_sb.m
outdir = getenv('COSM_OUT'); if isempty(outdir), error('set COSM_OUT'); end
global COSMSINM_INFO;
rand('seed', 11); randn('seed', 11);
n = 8;
[Q1, ~] = qr(randn(n)); [Q2, ~] = qr(randn(n)); [Q3, ~] = qr(randn(n));
P = Q2 * diag([ones(1,n/2), zeros(1,n/2)]) * Q2';
Mpm = 2*P - eye(n);                                   % eigenvalues ±1
Mlog = Q3 * diag(2.^-(0:n-1)) * Q3';                  % eigenvalues 1 .. 2^-7
Mspread = Q1 * diag(linspace(-1,1,n)) * Q1';          % eigenvalues spread in [-1,1]
T3 = triu(0.3*randn(n), 1) + diag(rand(1,n) - 0.5); T3 = T3/norm(T3);   % non-normal triangular
J = zeros(n); for i = 1:4, J(2*i-1:2*i, 2*i-1:2*i) = [0.1*i, 1; 0, 0.1*i]; end; J = J/norm(J);  % Jordan blocks
cases = {};
rhos = [2.^(0:14), 1.5*2.^(0:14)];
for r = rhos
  cases{end+1} = struct('name', sprintf('pm_rho%.6g', r), 'A', r*Mpm, 'schur', 0);
  cases{end+1} = struct('name', sprintf('log_rho%.6g', r), 'A', r*Mlog, 'schur', 0);
end
for r = 2.^(0:2:14)
  cases{end+1} = struct('name', sprintf('spread_rho%.6g', r), 'A', r*Mspread, 'schur', 0);
  cases{end+1} = struct('name', sprintf('tri_rho%.6g', r), 'A', r*T3, 'schur', 1);
  cases{end+1} = struct('name', sprintf('jordan_rho%.6g', r), 'A', r*J, 'schur', 1);
  cases{end+1} = struct('name', sprintf('pmschur_rho%.6g', r), 'A', r*Mpm, 'schur', 1);
  cases{end+1} = struct('name', sprintf('logschur_rho%.6g', r), 'A', r*Mlog, 'schur', 1);
end
for nm = {'frank','kahan','triw','grcar','lesp','chebspec'}
  G = gallery(nm{1}, n);
  cases{end+1} = struct('name', ['gal_' nm{1}], 'A', G, 'schur', 1);
  cases{end+1} = struct('name', ['gal_' nm{1} '_x16'], 'A', 16*G, 'schur', 1);
  cases{end+1} = struct('name', ['gal_' nm{1} '_noschur'], 'A', G, 'schur', 0);
end
fid = fopen(fullfile(outdir, 'index.txt'), 'w');
for c = 1:numel(cases)
  cs = cases{c};
  [Cn, Sn] = cosmsinm_norm(cs.A, cs.schur); info_n = COSMSINM_INFO;
  [Cb, Sb] = cosmsinm_sb(cs.A, cs.schur);   info_b = COSMSINM_INFO;
  if ~isreal(Cn) || ~isreal(Cb), warning('complex output in %s', cs.name); Cn = real(Cn); Sn = real(Sn); Cb = real(Cb); Sb = real(Sb); end
  base = fullfile(outdir, cs.name);
  dlmwrite([base '_A.txt'],  cs.A, 'precision', '%.17g', 'delimiter', ' ');
  dlmwrite([base '_Cn.txt'], Cn,   'precision', '%.17g', 'delimiter', ' ');
  dlmwrite([base '_Sn.txt'], Sn,   'precision', '%.17g', 'delimiter', ' ');
  dlmwrite([base '_Cb.txt'], Cb,   'precision', '%.17g', 'delimiter', ' ');
  dlmwrite([base '_Sb.txt'], Sb,   'precision', '%.17g', 'delimiter', ' ');
  fprintf(fid, '%s %d %d %d %d %d\n', cs.name, cs.schur, info_n(1), info_n(2), info_b(1), info_b(2));
end
fclose(fid);
printf('%d cases written to %s\n', numel(cases), outdir);
