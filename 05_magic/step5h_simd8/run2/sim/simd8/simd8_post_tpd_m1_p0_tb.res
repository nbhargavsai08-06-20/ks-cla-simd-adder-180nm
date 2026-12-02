TRANS k=  1 H_cin_rise   launch=cin                changed=sc0,sc1,sc2,sc3,cout0c                   max=  593.17 ps
TRANS k=  2 H_cin_fall   launch=cin                changed=sc0,sc1,sc2,sc3,cout0c                   max=  576.78 ps
TRANS k=  3 b0_rise      launch=b0                 changed=sc0,sc1,sc2,sc3,cout0c                   max=  527.07 ps
TRANS k=  4 b0_fall      launch=b0                 changed=sc0,sc1,sc2,sc3,cout0c                   max=  540.25 ps
TRANS k=  5              launch=a0,b0              changed=                                         max=     nan ps
TRANS k=  6 a0_rise      launch=a0                 changed=sc0,sc1,sc2,sc3,cout0c                   max=  529.21 ps
TRANS k=  7 a0_fall      launch=a0                 changed=sc0,sc1,sc2,sc3,cout0c                   max=  530.92 ps
TRANS k=  8              launch=a0,b0              changed=                                         max=     nan ps
TRANS k=  9 b1_rise      launch=b1                 changed=sc1,sc2,sc3,cout0c                       max=  490.48 ps
TRANS k= 10 b1_fall      launch=b1                 changed=sc1,sc2,sc3,cout0c                       max=  482.16 ps
TRANS k= 11              launch=a1,b1              changed=                                         max=     nan ps
TRANS k= 12 a1_rise      launch=a1                 changed=sc1,sc2,sc3,cout0c                       max=  491.63 ps
TRANS k= 13 a1_fall      launch=a1                 changed=sc1,sc2,sc3,cout0c                       max=  472.91 ps
TRANS k= 14              launch=a1,b1              changed=                                         max=     nan ps
TRANS k= 15 b2_rise      launch=b2                 changed=sc2,sc3,cout0c                           max=  452.99 ps
TRANS k= 16 b2_fall      launch=b2                 changed=sc2,sc3,cout0c                           max=  443.91 ps
TRANS k= 17              launch=a2,b2              changed=                                         max=     nan ps
TRANS k= 18 a2_rise      launch=a2                 changed=sc2,sc3,cout0c                           max=  454.59 ps
TRANS k= 19 a2_fall      launch=a2                 changed=sc2,sc3,cout0c                           max=  435.36 ps
TRANS k= 20              launch=a2,b2              changed=                                         max=     nan ps
TRANS k= 21 b3_rise      launch=b3                 changed=sc3,cout0c                               max=  331.96 ps
TRANS k= 22 b3_fall      launch=b3                 changed=sc3,cout0c                               max=  345.36 ps
TRANS k= 23              launch=a3,b3              changed=                                         max=     nan ps
TRANS k= 24 a3_rise      launch=a3                 changed=sc3,cout0c                               max=  332.97 ps
TRANS k= 25 a3_fall      launch=a3                 changed=sc3,cout0c                               max=  339.13 ps
TRANS k= 26              launch=a3,b3              changed=                                         max=     nan ps
TRANS k= 27 b4_rise      launch=b4                 changed=sc4,sc5,sc6,sc7,coutc                    max=  527.13 ps
TRANS k= 28 b4_fall      launch=b4                 changed=sc4,sc5,sc6,sc7,coutc                    max=  540.27 ps
TRANS k= 29              launch=a4,b4              changed=                                         max=     nan ps
TRANS k= 30 a4_rise      launch=a4                 changed=sc4,sc5,sc6,sc7,coutc                    max=  529.14 ps
TRANS k= 31 a4_fall      launch=a4                 changed=sc4,sc5,sc6,sc7,coutc                    max=  530.85 ps
TRANS k= 32              launch=a4,b4              changed=                                         max=     nan ps
TRANS k= 33 b5_rise      launch=b5                 changed=sc5,sc6,sc7,coutc                        max=  490.90 ps
TOP   593.17 ps k=1 H_cin_rise out=sc3 clk->D 750.29 ps
TOP   576.78 ps k=2 H_cin_fall out=sc3 clk->D 796.88 ps
TOP   540.27 ps k=28 b4_fall out=sc7 clk->D 724.55 ps
TOP   540.25 ps k=4 b0_fall out=sc3 clk->D 724.53 ps
TOP   530.92 ps k=7 a0_fall out=sc3 clk->D 717.28 ps
TOP   530.85 ps k=31 a4_fall out=sc7 clk->D 717.22 ps
TOP   529.21 ps k=6 a0_rise out=sc3 clk->D 637.41 ps
TOP   529.14 ps k=30 a4_rise out=sc7 clk->D 637.34 ps
TOP   527.13 ps k=27 b4_rise out=sc7 clk->D 641.46 ps
TOP   527.07 ps k=3 b0_rise out=sc3 clk->D 641.35 ps
TOP   518.40 ps k=30 a4_rise out=sc6 clk->D 626.60 ps
TOP   518.40 ps k=6 a0_rise out=sc2 clk->D 626.60 ps
WORST_TPD 593.17 ps k=1 H_cin_rise out=sc3 clk->D 750.29 ps
HANDOUT H_cin_rise slowest output sc3 593.17 ps
HANDOUT H_cin_fall slowest output sc3 576.78 ps
CHECK_RESULT simd8_post_tpd_m1_p0 checks=680 failures=0
