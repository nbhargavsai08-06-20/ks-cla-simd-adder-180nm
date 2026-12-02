TRANS k=  1 b5_fall      launch=b5                 changed=sc5,sc6,sc7,coutc                        max=  347.99 ps
TRANS k=  2              launch=a5,b5              changed=                                         max=     nan ps
TRANS k=  3 a5_rise      launch=a5                 changed=sc5,sc6,sc7,coutc                        max=  354.99 ps
TRANS k=  4 a5_fall      launch=a5                 changed=sc5,sc6,sc7,coutc                        max=  340.05 ps
TRANS k=  5              launch=a5,b5              changed=                                         max=     nan ps
TRANS k=  6 b6_rise      launch=b6                 changed=sc6,sc7,coutc                            max=  317.85 ps
TRANS k=  7 b6_fall      launch=b6                 changed=sc6,sc7,coutc                            max=  318.13 ps
TRANS k=  8              launch=a6,b6              changed=                                         max=     nan ps
TRANS k=  9 a6_rise      launch=a6                 changed=sc6,sc7,coutc                            max=  318.10 ps
TRANS k= 10 a6_fall      launch=a6                 changed=sc6,sc7,coutc                            max=  311.01 ps
TRANS k= 11              launch=a6,b6              changed=                                         max=     nan ps
TRANS k= 12 b7_rise      launch=b7                 changed=sc7,coutc                                max=  232.50 ps
TRANS k= 13 b7_fall      launch=b7                 changed=sc7,coutc                                max=  251.19 ps
TRANS k= 14              launch=a7,b7              changed=                                         max=     nan ps
TRANS k= 15 a7_rise      launch=a7                 changed=sc7,coutc                                max=  230.87 ps
TRANS k= 16 a7_fall      launch=a7                 changed=sc7,coutc                                max=  244.69 ps
TRANS k= 17              launch=a0,a7,b0,b1,b2,b3,b7 changed=sc1,sc4,sc5,sc6,sc7,cout0c,coutc         max=  637.31 ps
TRANS k= 18 S1_fwd       launch=a0,a3,b1,b2        changed=sc0,sc2,sc3                              max=  539.40 ps  GLITCH-CROSS(50%): sc1(-0.05-1.69 V) sc4(-0.03-1.83 V) sc5(-0.04-1.86 V) sc6(-0.02-1.77 V) sc7(-0.02-1.88 V) cout0c(-0.03-1.88 V) coutc(-0.02-1.84 V)
TRANS k= 19 S1_rev       launch=a0,a3,b1,b2        changed=sc0,sc2,sc3                              max=  375.32 ps
TRANS k= 20              launch=a0,a1,b1,b2,b3,cin changed=sc1,sc4,sc5,sc6,sc7,cout0c,coutc         max=  703.48 ps  GLITCH-CROSS(50%): sc0(-0.06-1.89 V)
TRANS k= 21 S2_fwd       launch=a2,b0,b1,b2        changed=sc0,sc1,sc2,sc3,sc4,sc5,sc6,sc7,cout0c,coutc max=  877.83 ps
TRANS k= 22 S2_rev       launch=a2,b0,b1,b2        changed=sc0,sc1,sc2,sc3,sc4,sc5,sc6,sc7,cout0c,coutc max=  837.74 ps
TRANS k= 23              launch=a3,b3              changed=                                         max=     nan ps
TRANS k= 24 S3_fwd       launch=a0,b1,b3           changed=sc0,sc1,sc2                              max=  523.07 ps  GLITCH-CROSS(50%): sc3(-0.01-1.84 V)
TRANS k= 25 S3_rev       launch=a0,b1,b3           changed=sc0,sc1,sc2                              max=  479.90 ps  GLITCH-CROSS(50%): sc3(-0.02-1.91 V)
TRANS k= 26              launch=a2,a3,b2           changed=sc3,sc4,sc5,sc6,sc7,cout0c,coutc         max=  634.13 ps
TRANS k= 27 S4_fwd       launch=a3,b0,b1           changed=sc0,sc1,sc2                              max=  528.27 ps  GLITCH-CROSS(50%): sc3(-0.05-1.88 V) sc4(-0.03-1.79 V) sc5(-0.04-1.85 V) sc6(-0.03-1.38 V) sc7(-0.02-1.87 V) cout0c(-0.05-1.90 V) coutc(-0.02-1.84 V)
TRANS k= 28 S4_rev       launch=a3,b0,b1           changed=sc0,sc1,sc2                              max=  484.21 ps  GLITCH-CROSS(50%): sc3(-0.04-1.81 V)
TRANS k= 29              launch=a0,a1,a2,b2,b3     changed=sc0,sc1,sc2                              max=  528.52 ps  GLITCH-CROSS(50%): sc3(-0.04-1.88 V) sc4(-0.03-1.11 V) sc5(-0.04-1.71 V) sc7(-0.04-1.47 V) cout0c(-0.04-1.90 V) coutc(-0.01-1.85 V)
TRANS k= 30 S5_fwd       launch=a1,b0,b1           changed=sc0,sc1,sc2,sc3,sc4,sc5,sc6,sc7,cout0c,coutc max=  888.04 ps
TRANS k= 31 S5_rev       launch=a1,b0,b1           changed=sc0,sc1,sc2,sc3,sc4,sc5,sc6,sc7,cout0c,coutc max=  742.48 ps
TRANS k= 32              launch=a3,b1,b2           changed=sc1,sc2,sc3,sc4,sc5,sc6,sc7,cout0c,coutc max=  811.28 ps
TRANS k= 33 S6_fwd       launch=a0,a2,a3,b1        changed=sc0,sc1,sc2,sc3,sc4,sc5,sc6,sc7,cout0c,coutc max=  907.43 ps
TRANS k= 34 S6_rev       launch=a0,a2,a3,b1        changed=sc0,sc1,sc2,sc3,sc4,sc5,sc6,sc7,cout0c,coutc max=  807.80 ps
TOP   907.43 ps k=33 S6_fwd out=sc7 clk->D 985.13 ps
TOP   888.04 ps k=30 S5_fwd out=sc6 clk->D 975.67 ps
TOP   880.33 ps k=33 S6_fwd out=sc6 clk->D 958.03 ps
TOP   877.83 ps k=21 S2_fwd out=sc7 clk->D 964.26 ps
TOP   872.33 ps k=30 S5_fwd out=sc7 clk->D 959.96 ps
TOP   849.46 ps k=21 S2_fwd out=sc6 clk->D 935.89 ps
TOP   837.74 ps k=22 S2_rev out=sc6 clk->D 915.35 ps
TOP   821.97 ps k=22 S2_rev out=sc7 clk->D 899.58 ps
TOP   811.28 ps k=32  out=sc6 clk->D 898.45 ps
TOP   807.80 ps k=34 S6_rev out=sc6 clk->D 885.57 ps
TOP   795.53 ps k=32  out=sc7 clk->D 882.70 ps
TOP   792.03 ps k=34 S6_rev out=sc7 clk->D 869.80 ps
WORST_TPD 907.43 ps k=33 S6_fwd out=sc7 clk->D 985.13 ps
CHECK_RESULT simd8_pre_tpd_m0_p1 checks=700 failures=0
