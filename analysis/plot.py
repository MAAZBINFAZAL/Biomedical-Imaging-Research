"""Regenerate the comparison figure from the report tables. Run with Python and Matplotlib."""
import csv
from pathlib import Path
import matplotlib.pyplot as plt

root = Path(__file__).resolve().parents[1]
def rows(study):
    with (root / study / 'results.csv').open(encoding='utf-8') as source:
        return list(csv.DictReader(source))

kidney = rows('kidney')
heart = rows('infarct')
fig, axes = plt.subplots(1, 2, figsize=(11, 4.4), layout='constrained')
colors = ['#22598c', '#028377', '#b35328']
for ax in axes:
    ax.spines[['right','top']].set_visible(False)
    ax.grid(alpha=.18)
    ax.set_axisbelow(True)
ax = axes[0]
for i, row in enumerate(kidney):
    x, y = float(row['mean_dice_pct']), float(row['volume_mae_ml'])
    ax.scatter(x, y, s=100, color=colors[i])
    ax.annotate(row['method'], (x,y), xytext=(8, -3), textcoords='offset points')
ax.set(xlim=(80,93), ylim=(42,76), xlabel='Mean Dice (%)', ylabel='Mean absolute volume error (mL)')
ax.set_title('Kidney CT  /  15 test cases', loc='left', weight='bold', pad=14)
ax = axes[1]
for i, row in enumerate(heart):
    x, y = float(row['manual_pct']), float(row['automated_pct'])
    ax.plot([x,y],[i,i],lw=3,color='#b5c5ce')
    for j, value in enumerate([x,y]):
        ax.scatter(value,i,s=80,color=colors[j*2],label=['Manual','Automated'][j] if i==0 else None)
ax.set_yticks(range(4),[r['slice_mg']+' mg' for r in heart])
ax.set(xlim=(0,70),ylim=(3.5,-.5),xlabel='Infarct area (% of tissue)')
ax.legend(loc='lower left',frameon=False,ncol=2,bbox_to_anchor=(0,1))
ax.set_title('TTC  /  Four slices from one heart',loc='left',weight='bold',pad=37)
fig.savefig(root / 'figures' / 'comparison.png',dpi=170)
