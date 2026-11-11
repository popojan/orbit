# T_min for {2^a-1, 2^b-1} with consecutive Fibonacci exponents: does T_min grow without bound?
src = open("01_coset_criterion.py").read().split('Tm = lambda')[0]
exec(src)
f = [1, 2]
while f[-1] < 1000: f.append(f[-1] + f[-2])
for a, b in zip(f[2:], f[3:]):
    L, w = tmin_coset(2**a - 1, 2**b - 1)
    print(f"  (a,b)=({a},{b})  len(a/b)={cf_tail_len(a,b)}  min tail={L}  T_min={(L+1)//2}")
