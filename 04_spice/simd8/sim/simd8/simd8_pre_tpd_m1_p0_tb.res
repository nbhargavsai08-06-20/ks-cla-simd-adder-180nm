TRANS k=  1 H_cin_rise   launch=cin                changed=sc0,sc1,sc2,sc3,cout0c                   max=  421.41 ps
TRANS k=  2 H_cin_fall   launch=cin                changed=sc0,sc1,sc2,sc3,cout0c                   max=  412.34 ps
TRANS k=  3 b0_rise      launch=b0                 changed=sc0,sc1,sc2,sc3,cout0c                   max=  379.24 ps
TRANS k=  4 b0_fall      launch=b0                 changed=sc0,sc1,sc2,sc3,cout0c                   max=  392.46 ps
TRANS k=  5              launch=a0,b0              changed=                                         max=     nan ps
TRANS k=  6 a0_rise      launch=a0                 changed=sc0,sc1,sc2,sc3,cout0c                   max=  379.73 ps
TRANS k=  7 a0_fall      launch=a0                 changed=sc0,sc1,sc2,sc3,cout0c                   max=  384.61 ps
TRANS k=  8              launch=a0,b0              changed=                                         max=     nan ps
TRANS k=  9 b1_rise      launch=b1                 changed=sc1,sc2,sc3,cout0c                       max=  355.16 ps
TRANS k= 10 b1_fall      launch=b1                 changed=sc1,sc2,sc3,cout0c                       max=  347.65 ps
TRANS k= 11              launch=a1,b1              changed=                                         max=     nan ps
TRANS k= 12 a1_rise      launch=a1                 changed=sc1,sc2,sc3,cout0c                       max=  354.96 ps
TRANS k= 13 a1_fall      launch=a1                 changed=sc1,sc2,sc3,cout0c                       max=  340.05 ps
TRANS k= 14              launch=a1,b1              changed=                                         max=     nan ps
TRANS k= 15 b2_rise      launch=b2                 changed=sc2,sc3,cout0c                           max=  318.03 ps
TRANS k= 16 b2_fall      launch=b2                 changed=sc2,sc3,cout0c                           max=  318.12 ps
TRANS k= 17              launch=a2,b2              changed=                                         max=     nan ps
TRANS k= 18 a2_rise      launch=a2                 changed=sc2,sc3,cout0c                           max=  318.10 ps
TRANS k= 19 a2_fall      launch=a2                 changed=sc2,sc3,cout0c                           max=  311.00 ps
TRANS k= 20              launch=a2,b2              changed=                                         max=     nan ps
TRANS k= 21 b3_rise      launch=b3                 changed=sc3,cout0c                               max=  232.59 ps
TRANS k= 22 b3_fall      launch=b3                 changed=sc3,cout0c                               max=  251.19 ps
TRANS k= 23              launch=a3,b3              changed=                                         max=     nan ps
TRANS k= 24 a3_rise      launch=a3                 changed=sc3,cout0c                               max=  230.90 ps
TRANS k= 25 a3_fall      launch=a3                 changed=sc3,cout0c                               max=  244.69 ps
TRANS k= 26              launch=a3,b3              changed=                                         max=     nan ps
TRANS k= 27 b4_rise      launch=b4                 changed=sc4,sc5,sc6,sc7,coutc                    max=  379.77 ps
TRANS k= 28 b4_fall      launch=b4                 changed=sc4,sc5,sc6,sc7,coutc                    max=  392.62 ps
TRANS k= 29              launch=a4,b4              changed=                                         max=     nan ps
TRANS k= 30 a4_rise      launch=a4                 changed=sc4,sc5,sc6,sc7,coutc                    max=  379.76 ps
TRANS k= 31 a4_fall      launch=a4                 changed=sc4,sc5,sc6,sc7,coutc                    max=  384.60 ps
TRANS k= 32              launch=a4,b4              changed=                                         max=     nan ps
TRANS k= 33 b5_rise      launch=b5                 changed=sc5,sc6,sc7,coutc                        max=  355.51 ps
TOP   421.41 ps k=1 H_cin_rise out=sc3 clk->D 543.78 ps
TOP   412.34 ps k=2 H_cin_fall out=sc3 clk->D 572.06 ps
TOP   392.62 ps k=28 b4_fall out=sc7 clk->D 524.16 ps
TOP   392.46 ps k=4 b0_fall out=sc3 clk->D 524.00 ps
TOP   384.61 ps k=7 a0_fall out=sc3 clk->D 515.30 ps
TOP   384.60 ps k=31 a4_fall out=sc7 clk->D 515.31 ps
TOP   379.77 ps k=27 b4_rise out=sc7 clk->D 467.06 ps
TOP   379.76 ps k=30 a4_rise out=sc7 clk->D 457.48 ps
TOP   379.73 ps k=6 a0_rise out=sc3 clk->D 457.45 ps
TOP   379.24 ps k=3 b0_rise out=sc3 clk->D 466.46 ps
TOP   373.92 ps k=28 b4_fall out=sc6 clk->D 505.46 ps
TOP   373.80 ps k=4 b0_fall out=sc2 clk->D 505.34 ps
WORST_TPD 421.41 ps k=1 H_cin_rise out=sc3 clk->D 543.78 ps
HANDOUT H_cin_rise slowest output sc3 421.41 ps
HANDOUT H_cin_fall slowest output sc3 412.34 ps
CHECK_RESULT simd8_pre_tpd_m1_p0 checks=680 failures=0
