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
TRANS k= 13 b7_fall      launch=b7                 changed=sc7,coutc                                max=  345.35 ps
TRANS k= 14              launch=a7,b7              changed=                                         max=     nan ps
TRANS k= 15 a7_rise      launch=a7                 changed=sc7,coutc                                max=  321.33 ps
TRANS k= 16 a7_fall      launch=a7                 changed=sc7,coutc                                max=  339.11 ps
TRANS k= 17              launch=a0,a4,a7,b0,b1,b2,b3,b4,b5,b6 changed=sc1,sc5,cout0c,coutc                     max=  384.65 ps
TRANS k= 18 S1_fwd       launch=a0,a3,a4,a7,b1,b2,b5,b6 changed=sc0,sc2,sc3,sc4,sc6,sc7                  max=  727.69 ps  GLITCH-CROSS(50%): sc1(-0.03-1.32 V) sc5(-0.03-1.32 V) cout0c(-0.03-1.86 V) coutc(-0.03-1.87 V)
TRANS k= 19 S1_rev       launch=a0,a3,a4,a7,b1,b2,b5,b6 changed=sc0,sc2,sc3,sc4,sc6,sc7                  max=  489.88 ps
TRANS k= 20              launch=a0,a1,a4,a5,b1,b2,b3,b5,b6,b7,cin changed=sc1,sc4,sc5,cout0c,coutc                 max=  378.70 ps  GLITCH-CROSS(50%): sc0(-0.05-1.87 V)
TRANS k= 21 S2_fwd       launch=a2,a6,b0,b1,b2,b4,b5,b6 changed=sc0,sc1,sc2,sc3,sc4,cout0c               max=  738.57 ps
TRANS k= 22 S2_rev       launch=a2,a6,b0,b1,b2,b4,b5,b6 changed=sc0,sc1,sc2,sc3,sc4,cout0c               max=  739.70 ps  GLITCH-CROSS(50%): sc5(0.68-1.90 V)
TRANS k= 23              launch=a3,a7,b3,b7        changed=                                         max=     nan ps
TRANS k= 24 S3_fwd       launch=a0,a4,b1,b3,b5,b7  changed=sc0,sc1,sc2,sc4,sc7                      max=  735.97 ps  GLITCH-CROSS(50%): sc3(0.00-1.82 V)
TRANS k= 25 S3_rev       launch=a0,a4,b1,b3,b5,b7  changed=sc0,sc1,sc2,sc4,sc7                      max=  656.58 ps  GLITCH-CROSS(50%): sc3(-0.01-1.87 V) sc5(0.66-1.90 V)
TRANS k= 26              launch=a2,a3,a6,a7,b2,b6  changed=sc3,sc7,cout0c,coutc                     max=  332.78 ps
TRANS k= 27 S4_fwd       launch=a3,a7,b0,b1,b4,b5  changed=sc0,sc1,sc2,sc4,sc7,coutc                max=  736.60 ps  GLITCH-CROSS(50%): sc3(-0.03-1.84 V) cout0c(-0.04-1.87 V)
TRANS k= 28 S4_rev       launch=a3,a7,b0,b1,b4,b5  changed=sc0,sc1,sc2,sc4,sc7,coutc                max=  659.32 ps  GLITCH-CROSS(50%): sc3(-0.03-1.77 V) sc5(0.68-1.90 V)
TRANS k= 29              launch=a0,a1,a2,a4,a5,a6,b2,b3,b6,b7 changed=sc0,sc1,sc2,sc4,sc7,coutc                max=  737.57 ps  GLITCH-CROSS(50%): sc3(-0.03-1.84 V) cout0c(-0.03-1.87 V)
TRANS k= 30 S5_fwd       launch=a1,a5,b0,b1,b4,b5  changed=sc0,sc1,sc2,sc3,sc4,cout0c               max=  731.82 ps
TRANS k= 31 S5_rev       launch=a1,a5,b0,b1,b4,b5  changed=sc0,sc1,sc2,sc3,sc4,cout0c               max=  626.57 ps
TRANS k= 32              launch=a3,a7,b1,b2,b5,b6  changed=sc1,sc2,sc3,sc5,cout0c                   max=  512.99 ps
TRANS k= 33 S6_fwd       launch=a0,a2,a3,a4,a6,a7,b1,b5 changed=sc0,sc1,sc2,sc3,sc4,sc6,sc7,cout0c,coutc max=  719.28 ps  GLITCH-CROSS(50%): sc5(-0.03-1.33 V)
TRANS k= 34 S6_rev       launch=a0,a2,a3,a4,a6,a7,b1,b5 changed=sc0,sc1,sc2,sc3,sc4,sc6,sc7,cout0c,coutc max=  549.70 ps
TOP   739.70 ps k=22 S2_rev out=sc3 clk->D 848.31 ps
TOP   738.57 ps k=21 S2_fwd out=sc2 clk->D 851.51 ps
TOP   737.57 ps k=29  out=sc2 clk->D 846.16 ps
TOP   736.60 ps k=27 S4_fwd out=sc2 clk->D 849.72 ps
TOP   735.97 ps k=24 S3_fwd out=sc2 clk->D 849.09 ps
TOP   731.82 ps k=30 S5_fwd out=sc2 clk->D 845.86 ps
TOP   727.69 ps k=18 S1_fwd out=sc3 clk->D 835.88 ps
TOP   727.65 ps k=18 S1_fwd out=sc7 clk->D 835.84 ps
TOP   719.28 ps k=33 S6_fwd out=sc7 clk->D 827.46 ps
TOP   706.22 ps k=33 S6_fwd out=sc3 clk->D 814.40 ps
TOP   700.61 ps k=30 S5_fwd out=sc3 clk->D 814.65 ps
TOP   693.02 ps k=33 S6_fwd out=cout0c clk->D 801.20 ps
WORST_TPD 739.70 ps k=22 S2_rev out=sc3 clk->D 848.31 ps
CHECK_RESULT simd8_post_tpd_m1_p1 checks=700 failures=0
