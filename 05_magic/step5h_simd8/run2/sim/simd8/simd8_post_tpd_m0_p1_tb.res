TRANS k=  1 b5_fall      launch=b5                 changed=sc5,sc6,sc7,coutc                        max=  482.58 ps
TRANS k=  2              launch=a5,b5              changed=                                         max=     nan ps
TRANS k=  3 a5_rise      launch=a5                 changed=sc5,sc6,sc7,coutc                        max=  491.65 ps
TRANS k=  4 a5_fall      launch=a5                 changed=sc5,sc6,sc7,coutc                        max=  472.89 ps
TRANS k=  5              launch=a5,b5              changed=                                         max=     nan ps
TRANS k=  6 b6_rise      launch=b6                 changed=sc6,sc7,coutc                            max=  452.72 ps
TRANS k=  7 b6_fall      launch=b6                 changed=sc6,sc7,coutc                            max=  443.90 ps
TRANS k=  8              launch=a6,b6              changed=                                         max=     nan ps
TRANS k=  9 a6_rise      launch=a6                 changed=sc6,sc7,coutc                            max=  454.59 ps
TRANS k= 10 a6_fall      launch=a6                 changed=sc6,sc7,coutc                            max=  435.35 ps
TRANS k= 11              launch=a6,b6              changed=                                         max=     nan ps
TRANS k= 12 b7_rise      launch=b7                 changed=sc7,coutc                                max=  322.13 ps
TRANS k= 13 b7_fall      launch=b7                 changed=sc7,coutc                                max=  345.34 ps
TRANS k= 14              launch=a7,b7              changed=                                         max=     nan ps
TRANS k= 15 a7_rise      launch=a7                 changed=sc7,coutc                                max=  321.33 ps
TRANS k= 16 a7_fall      launch=a7                 changed=sc7,coutc                                max=  339.11 ps
TRANS k= 17              launch=a0,a7,b0,b1,b2,b3,b7 changed=sc1,sc4,sc5,sc6,sc7,cout0c,coutc         max=  894.58 ps
TRANS k= 18 S1_fwd       launch=a0,a3,b1,b2        changed=sc0,sc2,sc3                              max=  727.69 ps  GLITCH-CROSS(50%): sc1(-0.03-1.32 V) sc4(-0.03-1.72 V) sc5(-0.03-1.73 V) sc6(-0.02-0.91 V) sc7(-0.01-1.75 V) cout0c(-0.02-1.85 V) coutc(-0.01-1.83 V)
TRANS k= 19 S1_rev       launch=a0,a3,b1,b2        changed=sc0,sc2,sc3                              max=  489.88 ps
TRANS k= 20              launch=a0,a1,b1,b2,b3,cin changed=sc1,sc4,sc5,sc6,sc7,cout0c,coutc         max=  973.44 ps  GLITCH-CROSS(50%): sc0(-0.05-1.87 V)
TRANS k= 21 S2_fwd       launch=a2,b0,b1,b2        changed=sc0,sc1,sc2,sc3,sc4,sc5,sc6,sc7,cout0c,coutc max= 1227.14 ps
TRANS k= 22 S2_rev       launch=a2,b0,b1,b2        changed=sc0,sc1,sc2,sc3,sc4,sc5,sc6,sc7,cout0c,coutc max= 1137.45 ps
TRANS k= 23              launch=a3,b3              changed=                                         max=     nan ps
TRANS k= 24 S3_fwd       launch=a0,b1,b3           changed=sc0,sc1,sc2                              max=  735.97 ps  GLITCH-CROSS(50%): sc3(0.00-1.82 V)
TRANS k= 25 S3_rev       launch=a0,b1,b3           changed=sc0,sc1,sc2                              max=  656.58 ps  GLITCH-CROSS(50%): sc3(-0.01-1.87 V)
TRANS k= 26              launch=a2,a3,b2           changed=sc3,sc4,sc5,sc6,sc7,cout0c,coutc         max=  909.32 ps
TRANS k= 27 S4_fwd       launch=a3,b0,b1           changed=sc0,sc1,sc2                              max=  736.61 ps  GLITCH-CROSS(50%): sc3(-0.03-1.84 V) sc4(-0.03-1.42 V) sc5(-0.03-1.63 V) sc7(-0.02-1.25 V) cout0c(-0.02-1.86 V) coutc(-0.00-1.82 V)
TRANS k= 28 S4_rev       launch=a3,b0,b1           changed=sc0,sc1,sc2                              max=  659.32 ps  GLITCH-CROSS(50%): sc3(-0.03-1.77 V)
TRANS k= 29              launch=a0,a1,a2,b2,b3     changed=sc0,sc1,sc2                              max=  737.58 ps  GLITCH-CROSS(50%): sc3(-0.03-1.84 V) sc5(-0.03-1.08 V) cout0c(-0.01-1.86 V) coutc(0.02-1.83 V)
TRANS k= 30 S5_fwd       launch=a1,b0,b1           changed=sc0,sc1,sc2,sc3,sc4,sc5,sc6,sc7,cout0c,coutc max= 1224.32 ps
TRANS k= 31 S5_rev       launch=a1,b0,b1           changed=sc0,sc1,sc2,sc3,sc4,sc5,sc6,sc7,cout0c,coutc max= 1040.34 ps
TRANS k= 32              launch=a3,b1,b2           changed=sc1,sc2,sc3,sc4,sc5,sc6,sc7,cout0c,coutc max= 1109.93 ps
TRANS k= 33 S6_fwd       launch=a0,a2,a3,b1        changed=sc0,sc1,sc2,sc3,sc4,sc5,sc6,sc7,cout0c,coutc max= 1272.17 ps
TRANS k= 34 S6_rev       launch=a0,a2,a3,b1        changed=sc0,sc1,sc2,sc3,sc4,sc5,sc6,sc7,cout0c,coutc max= 1117.75 ps
TOP  1272.17 ps k=33 S6_fwd out=sc7 clk->D 1380.35 ps
TOP  1227.14 ps k=21 S2_fwd out=sc7 clk->D 1340.08 ps
TOP  1224.32 ps k=30 S5_fwd out=sc6 clk->D 1338.36 ps
TOP  1221.94 ps k=30 S5_fwd out=sc7 clk->D 1335.98 ps
TOP  1213.55 ps k=33 S6_fwd out=sc6 clk->D 1321.73 ps
TOP  1168.85 ps k=21 S2_fwd out=sc6 clk->D 1281.79 ps
TOP  1137.45 ps k=22 S2_rev out=sc6 clk->D 1246.06 ps
TOP  1134.92 ps k=22 S2_rev out=sc7 clk->D 1243.53 ps
TOP  1117.75 ps k=34 S6_rev out=sc6 clk->D 1226.45 ps
TOP  1115.21 ps k=34 S6_rev out=sc7 clk->D 1223.91 ps
TOP  1109.93 ps k=32  out=sc6 clk->D 1223.93 ps
TOP  1107.44 ps k=32  out=sc7 clk->D 1221.44 ps
WORST_TPD 1272.17 ps k=33 S6_fwd out=sc7 clk->D 1380.35 ps
CHECK_RESULT simd8_post_tpd_m0_p1 checks=700 failures=0
