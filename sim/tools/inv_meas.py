#!/usr/bin/env python3
"""Measure inverter delay/edges (tran) and VTC figures (dc) from tb_inv wrdata files."""
import numpy as np
def cross(x,y,lvl,rising,after=0):
    for i in range(1,len(x)):
        if x[i]<after: continue
        if (y[i-1]<lvl<=y[i]) if rising else (y[i-1]>lvl>=y[i]):
            return x[i-1]+(lvl-y[i-1])*(x[i]-x[i-1])/(y[i]-y[i-1])
t,vi,vo=np.loadtxt('data/tb_inv_tran.txt',skiprows=1,unpack=True)
h=1.65
tin_r=cross(t,vi,h,1); tout_f=cross(t,vo,h,0)
tin_f=cross(t,vi,h,0); tout_r=cross(t,vo,h,1,tin_f)
tf=cross(t,vo,0.33,0)-cross(t,vo,2.97,0); tr=cross(t,vo,2.97,1,tin_f)-cross(t,vo,0.33,1,tin_f)
print(f"tpHL {1e12*(tout_f-tin_r):.1f} ps  tpLH {1e12*(tout_r-tin_f):.1f} ps  fall(90-10%) {tf*1e12:.1f} ps  rise(10-90%) {tr*1e12:.1f} ps")
s,vi,vo=np.loadtxt('data/tb_inv_dc.txt',skiprows=1,unpack=True)
vm=cross(s,vo-s,0,0); g=np.gradient(vo,s)
idx=np.where(g<-1)[0]; vil,vih=s[idx[0]],s[idx[-1]]
print(f"VM {vm:.3f} V  VIL {vil:.2f} V  VIH {vih:.2f} V  max |gain| {-g.min():.1f}  NML {vil:.2f} V  NMH {3.3-vih:.2f} V")
