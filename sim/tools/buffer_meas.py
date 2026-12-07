#!/usr/bin/env python3
"""Buffer restoration check: levels and 10-90 % edge times of in vs out; VTC gain of inverter (mid) vs buffer (out)."""
import numpy as np
t,i,m,o=np.loadtxt('data/tb_buffer_tran.txt',skiprows=1,unpack=True)
def edge(x,lo,hi,rising,t0):
    k=np.where(t>=t0)[0][0]; a=b=None
    l1,l2=(lo+0.1*(hi-lo),lo+0.9*(hi-lo))
    if not rising: l1,l2=l2,l1
    def cr(l,k):
        while not ((x[k-1]<l<=x[k]) if rising else (x[k-1]>l>=x[k])): k+=1
        return t[k-1]+(l-x[k-1])*(t[k]-t[k-1])/(x[k]-x[k-1]),k
    a,k=cr(l1,k); b,_=cr(l2,k); return b-a
win=(t>5e-9)&(t<9e-9); win2=(t>15e-9)&(t<19e-9)
print(f"input : high {i[win].mean():.3f} V, low {i[win2].mean():.3f} V, rise {edge(i,0.8,2.4,1,0.5e-9)*1e12:.0f} ps, fall {edge(i,0.8,2.4,0,10e-9)*1e12:.0f} ps")
print(f"output: high {o[win].mean():.3f} V, low {o[win2].mean():.4f} V, rise {edge(o,0,3.3,1,0.5e-9)*1e12:.0f} ps, fall {edge(o,0,3.3,0,10e-9)*1e12:.0f} ps")
s,vi,vm,vo=np.loadtxt('data/tb_buffer_dc.txt',skiprows=1,unpack=True)
gm=np.gradient(vm,s); go=np.gradient(vo,s)
print(f"VTC max |gain|: one inverter (mid) {abs(gm).max():.0f}, buffer (out) {abs(go).max():.0f}")
for v in (0.8,1.2,1.5,1.6,1.8,2.4):
    print(f"  VIN {v:.1f} V -> out {np.interp(v,s,vo):.3f} V")
