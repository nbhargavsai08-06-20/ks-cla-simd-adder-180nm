# Q7 floor plan figure drawn from the Step 5G placement data (Bhargav Sai N, 2025102032). Rail names checked against cla4_top_flat.mag labels.
import json
import matplotlib; matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.patches import Rectangle
d=json.load(open('step5g_cla4/data_rev1/place_5f_g18.json')); p=d['place']
col={'tspc11':'#9ecae1','inv':'#fdd0a2','nand2':'#c7e9c0','nor2':'#a1d99b','aoi21':'#fcbba1','oai21':'#fc9272'}
fig,ax=plt.subplots(figsize=(15,9.5))
for r,(y,lab) in {'R1':(376,'R1: A registers (TSPC11)'),'R2':(282,'R2: B + Cin registers'),'R3':(188,'R3: level 0 PG + level 1 prefix'),'R4':(94,'R4: levels 2-3 prefix + sum XOR/XNOR'),'R5':(0,'R5: Sum/Cout registers + 20/10 load INVs')}.items():
    ax.add_patch(Rectangle((0,y),788,94,fill=False,lw=0.8,ls='--',ec='gray')); ax.text(-8,y+47,lab,ha='right',va='center',fontsize=9)
for n,v in p.items():
    ax.add_patch(Rectangle((v['x'],v['y']),v['w'],94,fc=col[v['type']],ec='k',lw=0.6))
    ax.text(v['x']+v['w']/2,v['y']+47,n[1:]+'\n'+v['type'].upper(),ha='center',va='center',fontsize=6.3,rotation=90 if v['w']<50 else 0)
for y,lab in [(0,'VDDO / VDDL'),(94,'GND (R4/R5)'),(188,'VDDC (R3/R4)'),(282,'GND (R2/R3)'),(376,'VDDI (R1/R2)'),(470,'GND')]:
    ax.add_patch(Rectangle((0,y-4),788,8,color='#444',alpha=0.35,lw=0)); ax.text(792,y,lab,fontsize=7.5,va='center')
for x in [45,195,345]: ax.annotate('',xy=(x+150,486),xytext=(x,486),arrowprops=dict(arrowstyle='<->',lw=1.2))
ax.text(270,494,'horizontal bit-slice pitch = 150 λ (13.5 µm): bit 3 | bit 2 | bit 1 | bit 0 (right)',fontsize=10,ha='center')
ax.annotate('',xy=(-230,94),xytext=(-230,188),arrowprops=dict(arrowstyle='<->',lw=1.2)); ax.text(-226,141,'row pitch 94 λ\n(8.46 µm)',fontsize=9,va='center')
ax.text(394,-26,'width 788 λ (70.92 µm) × height 5 × 94 = 470 λ (42.30 µm) = 2999.9 µm²   ·   rows R1, R3, R5 mirrored so neighbours share a rail',ha='center',fontsize=9.5)
ax.set_xlim(-250,900); ax.set_ylim(-40,505); ax.set_aspect('equal'); ax.axis('off')
ax.set_title('Bhargav 2025102032 - Part I Q7: floor plan of the registered CLA4 (from the Step 5G placement data, λ = 0.09 µm)',fontsize=11)
plt.savefig('docs/q7_floorplan/cla4_floorplan_q7.png',dpi=160,bbox_inches='tight'); print('ok')
