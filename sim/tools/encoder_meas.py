#!/usr/bin/env python3
"""Encoder check: at the middle of each 50 ns slot, y2y1y0 must equal the thermometer count."""
import numpy as np
d=np.loadtxt('data/tb_encoder_tran.txt',skiprows=1); t=d[:,0]
D=d[:,1:8]; Y=d[:,8:11]
ok=True; worst=0
for m in range(15):
    tt=m*50e-9+25e-9
    th=[int(np.interp(tt,t,D[:,k])>1.65) for k in range(7)]
    y=[int(np.interp(tt,t,Y[:,i])>1.65) for i in range(3)]
    code=sum(th); val=y[0]+2*y[1]+4*y[2]; ok&=code==val
    print(f"t={tt*1e9:5.0f} ns  d6..d0={''.join(map(str,th[::-1]))}  count={code}  y2y1y0={y[2]}{y[1]}{y[0]}={val}  {'OK' if code==val else 'FAIL'}")
# settling: latest time any y crosses 1.65 V after a d edge
for m in range(1,15):
    t0=m*50e-9
    w=(t>t0)&(t<t0+20e-9)
    for i in range(3):
        y=Y[w,i]; tw=t[w]; c=np.where(np.diff(np.sign(y-1.65))!=0)[0]
        if len(c): worst=max(worst,tw[c[-1]]-t0)
print(f"slowest output settles {worst*1e12:.0f} ps after an input edge")
print('ENCODER', 'PASS' if ok else 'FAIL')
