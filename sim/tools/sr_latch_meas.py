#!/usr/bin/env python3
"""SR latch check: q after each pulse and while holding; delay s/r falling -> q edge."""
import numpy as np
t,s,r,q,qb,qi=np.loadtxt('data/tb_sr_latch_tran.txt',skiprows=1,unpack=True)
at=lambda x,tt: float(np.interp(tt,t,x))
exp=[(50e-9,1,'after s pulse, holding'),(100e-9,0,'after r pulse, holding'),(150e-9,1,'after s pulse, holding'),(195e-9,0,'after r pulse, holding')]
ok=True
print(f"t=10 ns (before any pulse): q={at(q,10e-9):.2f} V qb={at(qb,10e-9):.2f} V  (start-up state, undefined by design)")
for tt,e,txt in exp:
    Q=int(at(q,tt)>1.65); QB=int(at(qb,tt)>1.65); ok&=(Q==e and QB==1-e)
    print(f"t={tt*1e9:3.0f} ns {txt:24s}: q={Q} qb={QB} (expected q={e})  {'OK' if Q==e and QB==1-e else 'FAIL'}")
def cross(x,rising,t0,l=1.65):
    k=np.where(t>=t0)[0][0]
    while not ((x[k-1]<l<=x[k]) if rising else (x[k-1]>l>=x[k])): k+=1
    return t[k-1]+(l-x[k-1])*(t[k]-t[k-1])/(x[k]-x[k-1])
ts=cross(s,0,119e-9); print(f"set  : s falls -> qint rises {1e12*(cross(qi,1,119e-9)-ts):.0f} ps, -> q rises {1e12*(cross(q,1,119e-9)-ts):.0f} ps, -> qb falls {1e12*(cross(qb,0,119e-9)-ts):.0f} ps")
tr=cross(r,0,169e-9); print(f"reset: r falls -> qb rises {1e12*(cross(qb,1,169e-9)-tr):.0f} ps, -> qint falls {1e12*(cross(qi,0,169e-9)-tr):.0f} ps, -> q falls {1e12*(cross(q,0,169e-9)-tr):.0f} ps")
print('SR LATCH', 'PASS' if ok else 'FAIL')
