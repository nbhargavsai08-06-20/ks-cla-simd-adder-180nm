TRANS k=  1 b5_rise      launch=b5                 changed=sc5,sc6,sc7,coutc                        max=  354.59 ps
TRANS k=  2 b5_fall      launch=b5                 changed=sc5,sc6,sc7,coutc                        max=  347.63 ps
TRANS k=  3              launch=a5,b5              changed=                                         max=     nan ps
TRANS k=  4 a5_rise      launch=a5                 changed=sc5,sc6,sc7,coutc                        max=  354.99 ps
TRANS k=  5 a5_fall      launch=a5                 changed=sc5,sc6,sc7,coutc                        max=  340.05 ps
TRANS k=  6              launch=a5,b5              changed=                                         max=     nan ps
TRANS k=  7 b6_rise      launch=b6                 changed=sc6,sc7,coutc                            max=  317.88 ps
TRANS k=  8 b6_fall      launch=b6                 changed=sc6,sc7,coutc                            max=  318.13 ps
TRANS k=  9              launch=a6,b6              changed=                                         max=     nan ps
TRANS k= 10 a6_rise      launch=a6                 changed=sc6,sc7,coutc                            max=  318.10 ps
TRANS k= 11 a6_fall      launch=a6                 changed=sc6,sc7,coutc                            max=  311.01 ps
TRANS k= 12              launch=a6,b6              changed=                                         max=     nan ps
TRANS k= 13 b7_rise      launch=b7                 changed=sc7,coutc                                max=  232.52 ps
TRANS k= 14 b7_fall      launch=b7                 changed=sc7,coutc                                max=  251.19 ps
TRANS k= 15              launch=a7,b7              changed=                                         max=     nan ps
TRANS k= 16 a7_rise      launch=a7                 changed=sc7,coutc                                max=  230.87 ps
TRANS k= 17 a7_fall      launch=a7                 changed=sc7,coutc                                max=  244.69 ps
TRANS k= 18              launch=a0,a7,b0,b1,b2,b3,b7 changed=sc1,sc4,sc5,sc6,sc7,cout0c,coutc         max=  716.40 ps
TRANS k= 19 S1_fwd       launch=a0,a3,b1,b2        changed=sc0,sc2,sc3                              max=  539.39 ps  GLITCH-CROSS(50%): sc1(-0.05-1.69 V) sc4(-0.05-1.86 V) sc5(-0.04-1.87 V) sc6(-0.02-1.89 V) sc7(-0.02-1.88 V) cout0c(0.07-1.85 V) coutc(-0.01-1.84 V)
TRANS k= 20 S1_rev       launch=a0,a3,b1,b2        changed=sc0,sc2,sc3                              max=  375.31 ps
TRANS k= 21              launch=a0,a1,b1,b2,b3,cin changed=sc1,sc4,sc5,sc6,sc7,cout0c,coutc         max=  727.94 ps  GLITCH-CROSS(50%): sc0(-0.06-1.89 V)
TRANS k= 22 S2_fwd       launch=a2,b0,b1,b2        changed=sc0,sc1,sc2,sc3,sc4,sc5,sc6,sc7,cout0c,coutc max=  966.47 ps
TRANS k= 23 S2_rev       launch=a2,b0,b1,b2        changed=sc0,sc1,sc2,sc3,sc4,sc5,sc6,sc7,cout0c,coutc max=  863.75 ps
TRANS k= 24              launch=a3,b3              changed=                                         max=     nan ps
TRANS k= 25 S3_fwd       launch=a0,b1,b3           changed=sc0,sc1,sc2                              max=  523.07 ps  GLITCH-CROSS(50%): sc3(-0.01-1.84 V)
TRANS k= 26 S3_rev       launch=a0,b1,b3           changed=sc0,sc1,sc2                              max=  479.90 ps  GLITCH-CROSS(50%): sc3(-0.02-1.91 V)
TRANS k= 27              launch=a2,a3,b2           changed=sc3,sc4,sc5,sc6,sc7,cout0c,coutc         max=  725.50 ps
TRANS k= 28 S4_fwd       launch=a3,b0,b1           changed=sc0,sc1,sc2                              max=  528.48 ps  GLITCH-CROSS(50%): sc3(-0.05-1.88 V) sc4(-0.04-1.84 V) sc5(-0.04-1.86 V) sc6(-0.02-1.88 V) sc7(-0.02-1.88 V) cout0c(0.15-1.86 V) coutc(-0.01-1.84 V)
TRANS k= 29 S4_rev       launch=a3,b0,b1           changed=sc0,sc1,sc2                              max=  484.21 ps  GLITCH-CROSS(50%): sc3(-0.04-1.81 V)
TRANS k= 30              launch=a0,a1,a2,b2,b3     changed=sc0,sc1,sc2                              max=  528.70 ps  GLITCH-CROSS(50%): sc3(-0.04-1.88 V) sc4(-0.04-1.80 V) sc6(-0.03-1.82 V) cout0c(0.22-1.86 V) coutc(0.06-1.85 V)
TRANS k= 31 S5_fwd       launch=a1,b0,b1           changed=sc0,sc1,sc2,sc3,sc4,sc5,sc6,sc7,cout0c,coutc max=  916.87 ps
TRANS k= 32 S5_rev       launch=a1,b0,b1           changed=sc0,sc1,sc2,sc3,sc4,sc5,sc6,sc7,cout0c,coutc max=  832.76 ps
TOP   966.47 ps k=22 S2_fwd out=sc7 clk->D 1052.90 ps
TOP   916.87 ps k=31 S5_fwd out=sc7 clk->D 1004.50 ps
TOP   863.75 ps k=23 S2_rev out=sc7 clk->D 941.36 ps
TOP   832.76 ps k=32 S5_rev out=sc7 clk->D 910.35 ps
TOP   818.99 ps k=22 S2_fwd out=sc5 clk->D 905.42 ps
TOP   781.33 ps k=31 S5_fwd out=sc5 clk->D 868.96 ps
TOP   731.19 ps k=22 S2_fwd out=sc6 clk->D 817.62 ps
TOP   730.26 ps k=23 S2_rev out=sc5 clk->D 807.87 ps
TOP   727.94 ps k=21  out=sc7 clk->D 805.57 ps
TOP   727.81 ps k=31 S5_fwd out=sc6 clk->D 815.44 ps
TOP   725.50 ps k=27  out=sc7 clk->D 803.22 ps
TOP   723.43 ps k=22 S2_fwd out=coutc clk->D 809.86 ps
WORST_TPD 966.47 ps k=22 S2_fwd out=sc7 clk->D 1052.90 ps
CHECK_RESULT base8_pre_tpd_m0_p1 checks=660 failures=0
