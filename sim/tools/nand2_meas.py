#!/usr/bin/env python3
"""Check the NAND2 truth table and delays from tb_nand2 wrdata output."""
import numpy as np
t,a,b,o=np.loadtxt('data/tb_nand2_tran.txt',skiprows=1,unpack=True)
at=lambda x,tt: np.interp(tt,t,x)
ok=True
for tt in (15e-9,35e-9,55e-9,75e-9,95e-9):
    A,B,O=[int(at(x,tt)>1.65) for x in (a,b,o)]
    exp=int(not(A and B)); ok&=O==exp
    print(f"t={tt*1e9:4.0f} ns  a={A} b={B}  out={O} (expected {exp}) {'OK' if O==exp else 'FAIL'}  V(out)={at(o,tt):.3f} V")
def cross(x,lvl,rising,t0):
    i=np.where(t>=t0)[0][0]
    while True:
        if (x[i-1]<lvl<=x[i]) if rising else (x[i-1]>lvl>=x[i]): return t[i-1]+(lvl-x[i-1])*(t[i]-t[i-1])/(x[i]-x[i-1])
        i+=1
# a rises at 40 n? (a slow input: high 40-80 ns); b rises at 60 n -> out falls; b falls at 80 n / a falls at 80 n -> out rises
tb=cross(b,1.65,1,59e-9); to=cross(o,1.65,0,59e-9)
print(f"tpHL (b rises with a=1 -> out falls): {1e12*(to-tb):.1f} ps")
tb2=cross(b,1.65,0,79e-9); to2=cross(o,1.65,1,79e-9)
print(f"tpLH (inputs fall -> out rises): {1e12*(to2-tb2):.1f} ps")
print('TRUTH TABLE', 'PASS' if ok else 'FAIL')
