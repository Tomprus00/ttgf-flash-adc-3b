#!/usr/bin/env python3
"""Comparator testbench: decision per clock cycle, flip point (offset), delay, reset levels, latch q."""
import numpy as np
d=np.loadtxt('data/tb_comparator_tran.txt',skiprows=1)
t,clk,inp,inn,op,on,dip,dim,q=d.T
at=lambda x,tt: float(np.interp(tt,t,x))
def cross(x,lvl,rising,t0,t1):
    m=(t>=t0)&(t<=t1); tt=t[m]; xx=x[m]
    for k in range(1,len(tt)):
        if (xx[k-1]<lvl<=xx[k]) if rising else (xx[k-1]>lvl>=xx[k]):
            return tt[k-1]+(lvl-xx[k-1])*(tt[k]-tt[k-1])/(xx[k]-xx[k-1])
    return None
print("cycle  t_edge   inp-inn[mV]  winner  delay[ps]  q(before next edge)")
prev=None; flip=None; dl=[]
for k in range(20):
    te=k*100e-9; dv=(at(inp,te+1e-9)-at(inn,te+1e-9))*1e3
    w='outp' if at(op,te+45e-9)<1.65 else ('outn' if at(on,te+45e-9)<1.65 else 'none')
    tc=cross(clk,1.65,1,te-1e-9,te+5e-9)
    tf=cross(op if w=='outp' else on,1.65,0,te,te+45e-9) if w!='none' else None
    dly=(tf-tc)*1e12 if (tf and tc) else float('nan'); dl.append(dly)
    Q=int(at(q,te+99e-9)>1.65)
    print(f"{k:5d}  {te*1e9:5.0f} ns  {dv:+8.2f}     {w:5s}  {dly:8.0f}   {Q}")
    if prev=='outn' and w=='outp': flip=(prevdv,dv)
    prev=w; prevdv=dv
if flip: print(f"FLIP between inp-inn = {flip[0]:+.2f} mV and {flip[1]:+.2f} mV  -> offset ~ {(flip[0]+flip[1])/2:+.2f} mV (resolution of this test 2 mV/cycle)")
print(f"reset level of outp/outn at end of clk-low (t=99 ns): {at(op,99e-9):.3f} / {at(on,99e-9):.3f} V; dip/dim {at(dip,99e-9):.3f}/{at(dim,99e-9):.3f} V")
print(f"decision delay clk(50%) -> output(50%): {np.nanmin(dl):.0f} .. {np.nanmax(dl):.0f} ps (largest near inp = inn)")
