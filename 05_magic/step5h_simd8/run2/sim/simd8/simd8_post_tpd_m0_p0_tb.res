TRANS k=  1 H_cin_rise   launch=cin                changed=sc0,sc1,sc2,sc3,sc4,sc5,sc6,sc7,cout0c,coutc max=  843.98 ps
TRANS k=  2 H_cin_fall   launch=cin                changed=sc0,sc1,sc2,sc3,sc4,sc5,sc6,sc7,cout0c,coutc max=  837.88 ps
TRANS k=  3 b0_rise      launch=b0                 changed=sc0,sc1,sc2,sc3,sc4,sc5,sc6,sc7,cout0c,coutc max= 1023.44 ps
TRANS k=  4 b0_fall      launch=b0                 changed=sc0,sc1,sc2,sc3,sc4,sc5,sc6,sc7,cout0c,coutc max= 1010.91 ps
TRANS k=  5              launch=a0,b0              changed=                                         max=     nan ps
TRANS k=  6 a0_rise      launch=a0                 changed=sc0,sc1,sc2,sc3,sc4,sc5,sc6,sc7,cout0c,coutc max= 1025.62 ps
TRANS k=  7 a0_fall      launch=a0                 changed=sc0,sc1,sc2,sc3,sc4,sc5,sc6,sc7,cout0c,coutc max= 1000.86 ps
TRANS k=  8              launch=a0,b0              changed=                                         max=     nan ps
TRANS k=  9 b1_rise      launch=b1                 changed=sc1,sc2,sc3,sc4,sc5,sc6,sc7,cout0c,coutc max= 1002.14 ps
TRANS k= 10 b1_fall      launch=b1                 changed=sc1,sc2,sc3,sc4,sc5,sc6,sc7,cout0c,coutc max=  971.23 ps
TRANS k= 11              launch=a1,b1              changed=                                         max=     nan ps
TRANS k= 12 a1_rise      launch=a1                 changed=sc1,sc2,sc3,sc4,sc5,sc6,sc7,cout0c,coutc max= 1002.89 ps
TRANS k= 13 a1_fall      launch=a1                 changed=sc1,sc2,sc3,sc4,sc5,sc6,sc7,cout0c,coutc max=  961.89 ps
TRANS k= 14              launch=a1,b1              changed=                                         max=     nan ps
TRANS k= 15 b2_rise      launch=b2                 changed=sc2,sc3,sc4,sc5,sc6,sc7,cout0c,coutc     max=  984.41 ps
TRANS k= 16 b2_fall      launch=b2                 changed=sc2,sc3,sc4,sc5,sc6,sc7,cout0c,coutc     max=  941.26 ps
TRANS k= 17              launch=a2,b2              changed=                                         max=     nan ps
TRANS k= 18 a2_rise      launch=a2                 changed=sc2,sc3,sc4,sc5,sc6,sc7,cout0c,coutc     max=  984.97 ps
TRANS k= 19 a2_fall      launch=a2                 changed=sc2,sc3,sc4,sc5,sc6,sc7,cout0c,coutc     max=  931.90 ps
TRANS k= 20              launch=a2,b2              changed=                                         max=     nan ps
TRANS k= 21 b3_rise      launch=b3                 changed=sc3,sc4,sc5,sc6,sc7,cout0c,coutc         max=  913.38 ps
TRANS k= 22 b3_fall      launch=b3                 changed=sc3,sc4,sc5,sc6,sc7,cout0c,coutc         max=  864.14 ps
TRANS k= 23              launch=a3,b3              changed=                                         max=     nan ps
TRANS k= 24 a3_rise      launch=a3                 changed=sc3,sc4,sc5,sc6,sc7,cout0c,coutc         max=  914.20 ps
TRANS k= 25 a3_fall      launch=a3                 changed=sc3,sc4,sc5,sc6,sc7,cout0c,coutc         max=  855.95 ps
TRANS k= 26              launch=a3,b3              changed=                                         max=     nan ps
TRANS k= 27 b4_rise      launch=b4                 changed=sc4,sc5,sc6,sc7,coutc                    max=  527.72 ps
TRANS k= 28 b4_fall      launch=b4                 changed=sc4,sc5,sc6,sc7,coutc                    max=  540.20 ps
TRANS k= 29              launch=a4,b4              changed=                                         max=     nan ps
TRANS k= 30 a4_rise      launch=a4                 changed=sc4,sc5,sc6,sc7,coutc                    max=  529.13 ps
TRANS k= 31 a4_fall      launch=a4                 changed=sc4,sc5,sc6,sc7,coutc                    max=  530.86 ps
TRANS k= 32              launch=a4,b4              changed=                                         max=     nan ps
TRANS k= 33 b5_rise      launch=b5                 changed=sc5,sc6,sc7,coutc                        max=  490.90 ps
TOP  1025.62 ps k=6 a0_rise out=sc7 clk->D 1133.82 ps
TOP  1023.44 ps k=3 b0_rise out=sc7 clk->D 1137.72 ps
TOP  1010.91 ps k=4 b0_fall out=sc6 clk->D 1195.19 ps
TOP  1008.43 ps k=4 b0_fall out=sc7 clk->D 1192.71 ps
TOP  1002.89 ps k=12 a1_rise out=sc7 clk->D 1110.96 ps
TOP  1002.14 ps k=9 b1_rise out=sc7 clk->D 1116.21 ps
TOP  1000.86 ps k=7 a0_fall out=sc6 clk->D 1187.22 ps
TOP   998.38 ps k=7 a0_fall out=sc7 clk->D 1184.74 ps
TOP   984.97 ps k=18 a2_rise out=sc7 clk->D 1093.67 ps
TOP   984.41 ps k=15 b2_rise out=sc7 clk->D 1098.74 ps
TOP   971.23 ps k=10 b1_fall out=sc6 clk->D 1155.27 ps
TOP   968.70 ps k=10 b1_fall out=sc7 clk->D 1152.74 ps
WORST_TPD 1025.62 ps k=6 a0_rise out=sc7 clk->D 1133.82 ps
HANDOUT H_cin_rise cin0->S7 843.98 ps (clk->D 1001.09 ps)
HANDOUT H_cin_rise slowest output sc7 843.98 ps
HANDOUT H_cin_fall cin0->S7 835.51 ps (clk->D 1055.61 ps)
HANDOUT H_cin_fall slowest output sc6 837.88 ps
CHECK_RESULT simd8_post_tpd_m0_p0 checks=680 failures=0
