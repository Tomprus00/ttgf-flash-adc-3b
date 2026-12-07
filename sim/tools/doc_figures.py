"""Figures for flash_adc/docs/FLASH_ADC_JOURNAL.md (run from flash_adc/sim).
fig_tap_kickback.png  - tap t1 vs VIN at a clock edge, without / with the 1 pF tap cap (1 kOhm ladder)
fig_ladder.png        - 1 kOhm vs 10 kOhm ladder, ideal refs vs 500 ohm pad paths
fig_vin_kickback.png  - VIN vs tap t3 at a clock edge, without / with the 7 pF VIN cap
"""
import re, shutil, subprocess, os
import numpy as np
import matplotlib; matplotlib.use('Agg'); import matplotlib.pyplot as plt

OUT = '../docs/figures'; os.makedirs(OUT, exist_ok=True)
def load(f):
    hdr = open(f).readline().split(); d = np.loadtxt(f, skiprows=1)
    return {(h[2:-1] if h.startswith('v(') else h): d[:, i] for i, h in enumerate(hdr)}
def meas(f):
    o = subprocess.run(['python3', 'tools/flash_meas.py', f], capture_output=True, text=True).stdout
    wrong = int(re.search(r'(\d+) wrong', o).group(1))
    res = max(float(l.split()[-1]) for l in o.splitlines() if re.match(r'\s+t[0-6]\s', l))
    return wrong, res
plt.rcParams.update({'font.size': 10})

# 1. tap kickback, 1 kOhm ladder, edge at 900 ns
fig, axs = plt.subplots(1, 2, figsize=(12, 4.6), dpi=110, sharey=True)
for ax, (f, title) in zip(axs, [('data/kick_nocap.txt', 'no tap capacitor'), ('data/kick_cap.txt', '1 pF on every tap')]):
    c = load(f); t = c['time'] * 1e9; m = (t > 898) & (t < 906)
    ax.plot(t[m], c['vin'][m], color='#b58900', lw=2, label='inp = VIN')
    ax.plot(t[m], c['x1.t1'][m], color='#cb4b16', lw=2, label='inn = tap t1 (should sit at 1.325 V)')
    ax2 = ax.twinx(); ax2.plot(t[m], c['clk'][m], color='#268bd2', lw=1, alpha=0.6); ax2.set_ylim(-0.3, 12); ax2.set_yticks([])
    ax.axhline(1.325, color='#93a1a1', ls=':', lw=1)
    ax.set_title(title); ax.set_xlabel('time [ns]  (blue = clk rising at 900 ns)'); ax.grid(alpha=0.3)
w0, _ = meas('data/kick_nocap.txt'); w1, _ = meas('data/kick_cap.txt')
axs[0].set_ylabel('voltage [V]'); axs[0].legend(fontsize=8.5, loc='lower right')
axs[0].text(0.02, 0.04, f'{w0}/38 conversions wrong', transform=axs[0].transAxes, color='#dc322f')
axs[1].text(0.02, 0.04, f'{w1}/38 conversions wrong', transform=axs[1].transAxes, color='#859900')
fig.suptitle('Kickback on the ladder tap: the clk edge yanks the tap down right when the comparator decides', fontsize=11)
fig.tight_layout(); fig.savefig(f'{OUT}/fig_tap_kickback.png'); plt.close(fig)

# 2. ladder comparison
cases = [('st_a_1k_0', '1 kΩ units\nideal refs'), ('st_b_1k_500', '1 kΩ units\n+ 500 Ω pads'),
         ('st_d_10k_0', '10 kΩ units\nideal refs'), ('st_c_10k_500', '10 kΩ units\n+ 500 Ω pads')]
vals = [meas(f'data/{n}.txt') for n, _ in cases]
fig, (a1, a2) = plt.subplots(1, 2, figsize=(12, 4.4), dpi=110)
x = np.arange(4); col = ['#93a1a1', '#dc322f', '#93a1a1', '#859900']
a1.bar(x, [v[0] for v in vals], color=col); a1.set_title('wrong conversions (of 38)')
a2.bar(x, [v[1] for v in vals], color=col); a2.set_title('worst tap error just before the next edge [mV]')
a2.axhline(112.5 * 0.25, color='#268bd2', lw=1.2, ls='--'); a2.text(3.45, 112.5 * 0.25 + 0.8, '0.25 LSB', color='#268bd2', ha='right', fontsize=8)
for a, k in ((a1, 0), (a2, 1)):
    for i, v in enumerate(vals): a.text(i, v[k] + 0.3, f'{v[k]:.1f}' if k else f'{v[k]}', ha='center')
    a.set_xticks(x); a.set_xticklabels([c[1] for c in cases]); a.grid(alpha=0.3, axis='y')
fig.suptitle('Why 10 kΩ units: the 500 Ω TT pad path squeezes a 1 kΩ ladder (113 µA) but barely touches a 10 kΩ one (11 µA)', fontsize=11)
fig.tight_layout(); fig.savefig(f'{OUT}/fig_ladder.png'); plt.close(fig)

# 3. VIN kickback
fig, axs = plt.subplots(1, 2, figsize=(12, 4.6), dpi=110, sharey=True)
for ax, (f, title) in zip(axs, [('data/step2_nocap.txt', 'VIN through 500 Ω, no VIN capacitor'), ('data/cvin_7p.txt', '7 pF MOS cap on VIN (on chip)')]):
    c = load(f); t = c['time'] * 1e9; m = (t > 2098) & (t < 2110)
    ax.plot(t[m], c['vin'][m], color='#b58900', lw=2, label='inp = VIN on the chip')
    ax.plot(t[m], c['x1.t3'][m], color='#cb4b16', lw=2, label='inn = tap t3 (1.55 V)')
    ax.set_title(title); ax.set_xlabel('time [ns]  (clk rises at 2100 ns)'); ax.grid(alpha=0.3)
w0, _ = meas('data/step2_nocap.txt'); w1, _ = meas('data/cvin_7p.txt')
axs[0].set_ylabel('voltage [V]'); axs[0].legend(fontsize=8.5, loc='lower right')
axs[0].text(0.02, 0.04, f'{w0}/38 wrong (VIN dives below the tap)', transform=axs[0].transAxes, color='#dc322f')
axs[1].text(0.02, 0.04, f'{w1}/38 "wrong", all < 4 mV from a threshold', transform=axs[1].transAxes, color='#859900')
fig.suptitle('Kickback on VIN: all 7 comparators kick it at once, and behind 500 Ω nothing holds it', fontsize=11)
fig.tight_layout(); fig.savefig(f'{OUT}/fig_vin_kickback.png'); plt.close(fig)

for src, dst in [('data/mc/mc_offset.png', 'fig_mc_offset.png'), ('data/mc/corner_seed105.png', 'fig_mc_corners.png'),
                 ('data/corners/corners.png', 'fig_adc_corners.png')]:
    if os.path.exists(src): shutil.copy(src, f'{OUT}/{dst}')
print('figures in', OUT, sorted(os.listdir(OUT)))
