TRANS k=  1 H_cin_rise   launch=cin                changed=sc0,sc1,sc2,sc3,sc4,sc5,sc6,sc7,cout0c,coutc max=  601.52 ps
TRANS k=  2 H_cin_fall   launch=cin                changed=sc0,sc1,sc2,sc3,sc4,sc5,sc6,sc7,cout0c,coutc max=  613.77 ps
TRANS k=  3 b0_rise      launch=b0                 changed=sc0,sc1,sc2,sc3,sc4,sc5,sc6,sc7,cout0c,coutc max=  717.51 ps
TRANS k=  4 b0_fall      launch=b0                 changed=sc0,sc1,sc2,sc3,sc4,sc5,sc6,sc7,cout0c,coutc max=  725.99 ps
TRANS k=  5              launch=a0,b0              changed=                                         max=     nan ps
TRANS k=  6 a0_rise      launch=a0                 changed=sc0,sc1,sc2,sc3,sc4,sc5,sc6,sc7,cout0c,coutc max=  717.84 ps
TRANS k=  7 a0_fall      launch=a0                 changed=sc0,sc1,sc2,sc3,sc4,sc5,sc6,sc7,cout0c,coutc max=  717.81 ps
TRANS k=  8              launch=a0,b0              changed=                                         max=     nan ps
TRANS k=  9 b1_rise      launch=b1                 changed=sc1,sc2,sc3,sc4,sc5,sc6,sc7,cout0c,coutc max=  706.88 ps
TRANS k= 10 b1_fall      launch=b1                 changed=sc1,sc2,sc3,sc4,sc5,sc6,sc7,cout0c,coutc max=  702.17 ps
TRANS k= 11              launch=a1,b1              changed=                                         max=     nan ps
TRANS k= 12 a1_rise      launch=a1                 changed=sc1,sc2,sc3,sc4,sc5,sc6,sc7,cout0c,coutc max=  706.68 ps
TRANS k= 13 a1_fall      launch=a1                 changed=sc1,sc2,sc3,sc4,sc5,sc6,sc7,cout0c,coutc max=  694.71 ps
TRANS k= 14              launch=a1,b1              changed=                                         max=     nan ps
TRANS k= 15 b2_rise      launch=b2                 changed=sc2,sc3,sc4,sc5,sc6,sc7,cout0c,coutc     max=  689.01 ps
TRANS k= 16 b2_fall      launch=b2                 changed=sc2,sc3,sc4,sc5,sc6,sc7,cout0c,coutc     max=  680.25 ps
TRANS k= 17              launch=a2,b2              changed=                                         max=     nan ps
TRANS k= 18 a2_rise      launch=a2                 changed=sc2,sc3,sc4,sc5,sc6,sc7,cout0c,coutc     max=  688.60 ps
TRANS k= 19 a2_fall      launch=a2                 changed=sc2,sc3,sc4,sc5,sc6,sc7,cout0c,coutc     max=  672.45 ps
TRANS k= 20              launch=a2,b2              changed=                                         max=     nan ps
TRANS k= 21 b3_rise      launch=b3                 changed=sc3,sc4,sc5,sc6,sc7,cout0c,coutc         max=  639.52 ps
TRANS k= 22 b3_fall      launch=b3                 changed=sc3,sc4,sc5,sc6,sc7,cout0c,coutc         max=  621.59 ps
TRANS k= 23              launch=a3,b3              changed=                                         max=     nan ps
TRANS k= 24 a3_rise      launch=a3                 changed=sc3,sc4,sc5,sc6,sc7,cout0c,coutc         max=  639.11 ps
TRANS k= 25 a3_fall      launch=a3                 changed=sc3,sc4,sc5,sc6,sc7,cout0c,coutc         max=  614.06 ps
TRANS k= 26              launch=a3,b3              changed=                                         max=     nan ps
TRANS k= 27 b4_rise      launch=b4                 changed=sc4,sc5,sc6,sc7,coutc                    max=  379.79 ps
TRANS k= 28 b4_fall      launch=b4                 changed=sc4,sc5,sc6,sc7,coutc                    max=  392.50 ps
TRANS k= 29              launch=a4,b4              changed=                                         max=     nan ps
TRANS k= 30 a4_rise      launch=a4                 changed=sc4,sc5,sc6,sc7,coutc                    max=  379.75 ps
TRANS k= 31 a4_fall      launch=a4                 changed=sc4,sc5,sc6,sc7,coutc                    max=  384.61 ps
TRANS k= 32              launch=a4,b4              changed=                                         max=     nan ps
TRANS k= 33 b5_rise      launch=b5                 changed=sc5,sc6,sc7,coutc                        max=  355.47 ps
TOP   725.99 ps k=4 b0_fall out=sc6 clk->D 857.54 ps
TOP   717.84 ps k=6 a0_rise out=sc7 clk->D 795.56 ps
TOP   717.81 ps k=7 a0_fall out=sc6 clk->D 848.51 ps
TOP   717.51 ps k=3 b0_rise out=sc7 clk->D 804.73 ps
TOP   710.25 ps k=4 b0_fall out=sc7 clk->D 841.80 ps
TOP   706.88 ps k=9 b1_rise out=sc7 clk->D 794.14 ps
TOP   706.68 ps k=12 a1_rise out=sc7 clk->D 784.43 ps
TOP   702.17 ps k=10 b1_fall out=sc6 clk->D 833.72 ps
TOP   702.09 ps k=7 a0_fall out=sc7 clk->D 832.79 ps
TOP   694.71 ps k=13 a1_fall out=sc6 clk->D 825.53 ps
TOP   689.01 ps k=15 b2_rise out=sc7 clk->D 776.29 ps
TOP   688.91 ps k=6 a0_rise out=sc6 clk->D 766.63 ps
WORST_TPD 725.99 ps k=4 b0_fall out=sc6 clk->D 857.54 ps
HANDOUT H_cin_rise cin0->S7 601.52 ps (clk->D 723.90 ps)
HANDOUT H_cin_rise slowest output sc7 601.52 ps
HANDOUT H_cin_fall cin0->S7 597.96 ps (clk->D 757.68 ps)
HANDOUT H_cin_fall slowest output sc6 613.77 ps
CHECK_RESULT simd8_pre_tpd_m0_p0 checks=680 failures=0
