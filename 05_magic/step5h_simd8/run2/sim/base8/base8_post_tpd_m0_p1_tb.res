TRANS k=  1 b5_rise      launch=b5                 changed=sc5,sc6,sc7,coutc                        max=  489.41 ps
TRANS k=  2 b5_fall      launch=b5                 changed=sc5,sc6,sc7,coutc                        max=  482.16 ps
TRANS k=  3              launch=a5,b5              changed=                                         max=     nan ps
TRANS k=  4 a5_rise      launch=a5                 changed=sc5,sc6,sc7,coutc                        max=  491.66 ps
TRANS k=  5 a5_fall      launch=a5                 changed=sc5,sc6,sc7,coutc                        max=  472.90 ps
TRANS k=  6              launch=a5,b5              changed=                                         max=     nan ps
TRANS k=  7 b6_rise      launch=b6                 changed=sc6,sc7,coutc                            max=  452.77 ps
TRANS k=  8 b6_fall      launch=b6                 changed=sc6,sc7,coutc                            max=  443.90 ps
TRANS k=  9              launch=a6,b6              changed=                                         max=     nan ps
TRANS k= 10 a6_rise      launch=a6                 changed=sc6,sc7,coutc                            max=  454.59 ps
TRANS k= 11 a6_fall      launch=a6                 changed=sc6,sc7,coutc                            max=  435.35 ps
TRANS k= 12              launch=a6,b6              changed=                                         max=     nan ps
TRANS k= 13 b7_rise      launch=b7                 changed=sc7,coutc                                max=  322.15 ps
TRANS k= 14 b7_fall      launch=b7                 changed=sc7,coutc                                max=  345.34 ps
TRANS k= 15              launch=a7,b7              changed=                                         max=     nan ps
TRANS k= 16 a7_rise      launch=a7                 changed=sc7,coutc                                max=  321.33 ps
TRANS k= 17 a7_fall      launch=a7                 changed=sc7,coutc                                max=  339.11 ps
TRANS k= 18              launch=a0,a7,b0,b1,b2,b3,b7 changed=sc1,sc4,sc5,sc6,sc7,cout0c,coutc         max=  985.89 ps
TRANS k= 19 S1_fwd       launch=a0,a3,b1,b2        changed=sc0,sc2,sc3                              max=  727.64 ps  GLITCH-CROSS(50%): sc1(-0.03-1.32 V) sc4(-0.03-1.83 V) sc5(-0.03-1.82 V) sc6(-0.01-1.80 V) sc7(-0.02-1.84 V) cout0c(0.09-1.83 V) coutc(-0.01-1.83 V)
TRANS k= 20 S1_rev       launch=a0,a3,b1,b2        changed=sc0,sc2,sc3                              max=  489.88 ps
TRANS k= 21              launch=a0,a1,b1,b2,b3,cin changed=sc1,sc4,sc5,sc6,sc7,cout0c,coutc         max= 1019.60 ps  GLITCH-CROSS(50%): sc0(-0.05-1.87 V)
TRANS k= 22 S2_fwd       launch=a2,b0,b1,b2        changed=sc0,sc1,sc2,sc3,sc4,sc5,sc6,sc7,cout0c,coutc max= 1329.31 ps
TRANS k= 23 S2_rev       launch=a2,b0,b1,b2        changed=sc0,sc1,sc2,sc3,sc4,sc5,sc6,sc7,cout0c,coutc max= 1184.64 ps
TRANS k= 24              launch=a3,b3              changed=                                         max=     nan ps
TRANS k= 25 S3_fwd       launch=a0,b1,b3           changed=sc0,sc1,sc2                              max=  735.97 ps  GLITCH-CROSS(50%): sc3(0.00-1.82 V)
TRANS k= 26 S3_rev       launch=a0,b1,b3           changed=sc0,sc1,sc2                              max=  656.58 ps  GLITCH-CROSS(50%): sc3(-0.01-1.87 V)
TRANS k= 27              launch=a2,a3,b2           changed=sc3,sc4,sc5,sc6,sc7,cout0c,coutc         max= 1015.28 ps
TRANS k= 28 S4_fwd       launch=a3,b0,b1           changed=sc0,sc1,sc2                              max=  736.76 ps  GLITCH-CROSS(50%): sc3(-0.03-1.84 V) sc4(-0.03-1.76 V) sc5(-0.03-0.97 V) sc6(-0.01-1.78 V) cout0c(0.20-1.84 V) coutc(0.04-1.82 V)
TRANS k= 29 S4_rev       launch=a3,b0,b1           changed=sc0,sc1,sc2                              max=  659.32 ps  GLITCH-CROSS(50%): sc3(-0.03-1.77 V)
TRANS k= 30              launch=a0,a1,a2,b2,b3     changed=sc0,sc1,sc2                              max=  737.69 ps  GLITCH-CROSS(50%): sc3(-0.03-1.84 V) sc4(-0.03-1.66 V) sc6(-0.02-1.14 V) cout0c(0.26-1.84 V) coutc(0.46-1.83 V)
TRANS k= 31 S5_fwd       launch=a1,b0,b1           changed=sc0,sc1,sc2,sc3,sc4,sc5,sc6,sc7,cout0c,coutc max= 1271.69 ps
TRANS k= 32 S5_rev       launch=a1,b0,b1           changed=sc0,sc1,sc2,sc3,sc4,sc5,sc6,sc7,cout0c,coutc max= 1142.62 ps
TOP  1329.31 ps k=22 S2_fwd out=sc7 clk->D 1442.25 ps
TOP  1271.69 ps k=31 S5_fwd out=sc7 clk->D 1385.73 ps
TOP  1184.64 ps k=23 S2_rev out=sc7 clk->D 1293.25 ps
TOP  1142.62 ps k=32 S5_rev out=sc7 clk->D 1250.59 ps
TOP  1112.49 ps k=22 S2_fwd out=sc5 clk->D 1225.43 ps
TOP  1079.65 ps k=31 S5_fwd out=sc5 clk->D 1193.69 ps
TOP  1019.60 ps k=21  out=sc7 clk->D 1127.74 ps
TOP  1015.28 ps k=27  out=sc7 clk->D 1123.15 ps
TOP  1009.12 ps k=31 S5_fwd out=sc6 clk->D 1123.16 ps
TOP  1006.95 ps k=22 S2_fwd out=sc6 clk->D 1119.89 ps
TOP   991.06 ps k=23 S2_rev out=sc5 clk->D 1099.67 ps
TOP   985.89 ps k=18  out=sc7 clk->D 1093.67 ps
WORST_TPD 1329.31 ps k=22 S2_fwd out=sc7 clk->D 1442.25 ps
CHECK_RESULT base8_post_tpd_m0_p1 checks=660 failures=0
