"""Bracket the effective comparator offset from all 7 x 38 decisions: input = vin - tap at the edge."""
import numpy as np, sys
def load(f):
    h=open(f).readline().split(); d=np.loadtxt(f,skiprows=1); return {(x[2:-1] if x.startswith('v(') else x):d[:,i] for i,x in enumerate(h)}
for f in sys.argv[1:]:
    c=load(f); t=c['time']; T=100e-9
    hi_wrong=[]; lo_right=[]   # decisions 0 although vin>tap ; decisions 1 with smallest positive input
    lo=-1e9; hi=1e9
    for e in np.arange(T,t[-1]-T,T):
        for k in range(7):
            x=np.interp(e,t,c['vin'])-np.interp(e,t,c[f'x1.t{k}'])
            dbit=np.interp(e+45e-9,t,c[f'd{k}'])>1.65
            # offset Vos defined so that decision = (x > Vos)
            if dbit: hi=min(hi,x)       # decided 1 -> Vos < x
            else: lo=max(lo,x)          # decided 0 -> Vos > x
    print(f'{f:32s} offset between {lo*1e3:+6.1f} and {hi*1e3:+6.1f} mV')
