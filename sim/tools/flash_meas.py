"""Flash ADC check: code vs VIN each cycle + kickback on the ladder taps.
usage: python3 tools/flash_meas.py data/tb_flash_tran.txt [vrefl vrefh]"""
import sys, numpy as np
f=sys.argv[1]; vl=float(sys.argv[2]) if len(sys.argv)>2 else 1.1; vh=float(sys.argv[3]) if len(sys.argv)>3 else 2.0
hdr=open(f).readline().split(); d=np.loadtxt(f,skiprows=1); c={(h[2:-1] if h.startswith("v(") else h):d[:,i] for i,h in enumerate(hdr)}
t=c['time']; T=100e-9; step=(vh-vl)/8
def at(name,tt): return np.interp(tt,t,c[name])
edges=np.arange(T,t[-1]-T,T)   # rising edges at 0,100n,... skip first
bad=0; rows=[]
for e in edges:
    vin=at('vin',e)
    code=sum((at(f'y{b}',e+45e-9)>1.65)<<b for b in range(3))
    therm=sum((at(f'd{k}',e+45e-9)>1.65) for k in range(7))
    ideal=int(np.clip(np.floor((vin-vl)/step),0,7))
    margin=min(abs(vin-(vl+step*(k+1))) for k in range(7))
    ok=(code==ideal==therm)
    if not ok: bad+=1; rows.append((e*1e9,vin,ideal,therm,code,margin*1e3))
real=sum(1 for r in rows if r[5]>10 or r[3]!=r[4])
print(f'{len(edges)} conversions, {bad} wrong')
print(f'real errors (VIN > 10 mV from a threshold, or code != thermometer): {real}')
for r in rows: print('  t=%.0fns vin=%.4f ideal=%d therm=%d code=%d  (%.1f mV from nearest threshold)'%r)
print('\nkickback per tap (ideal = VREFL + k*step):')
print(' tap  ideal[V]  max dev in 0-3ns after edge [mV]  dev just before next edge [mV]')
for k in range(7):
    ideal=vl+step*(k+1); v=c[f'x1.t{k}']; pk=0; res=0
    for e in edges:
        m=(t>=e)&(t<=e+3e-9); pk=max(pk,np.max(np.abs(v[m]-ideal)))
        res=max(res,abs(at(f'x1.t{k}',e+T-0.2e-9)-ideal))
    print(f'  t{k}  {ideal:.4f}   {pk*1e3:8.1f}                          {res*1e3:6.2f}')
