* cla4_confirm_handout_c1_tb.sp - Step 4F registered CLA, all 512 inputs, T = 558 ps (Bhargav 2025102032)
* Vector k (vectors_512.json, seed 2025102032) is applied at k*T + 100 ps, captured at (k+0.5)T,
* and its result is captured by the output register at (k+1.5)T.
* Checks: core output (output-register D) over [(k+1.2)T,(k+1.45)T] and registered Q over
* [(k+2.2)T,(k+2.45)T]; valid levels > 1.62 V or < 0.18 V of the expected value (A+B+Cin).
.include ../../given_by_prof/TSMC_180nm.txt
.include lib/cells_4f.sp
.include lib/cla4_core.sp
.include lib/cla4_reg.sp
.param lambda=0.09u
.param lch={2*lambda}
.param ldiff=0
.param supply=1.8
.temp 27

VDDI vddi 0 {supply}
VDDC vddc 0 {supply}
VDDO vddo 0 {supply}
VDDL vddl 0 {supply}

VCLK clk 0 PULSE(0 {supply} 2.540000e-10 5.000e-11 5.000e-11 2.290000e-10 5.580000e-10)

VA0 a0 0 PWL(0.000000n 0 0.633000n 0 0.683000n {supply} 1.191000n {supply} 1.241000n 0 2.307000n 0 2.357000n {supply} 3.423000n {supply} 3.473000n 0 3.981000n 0 4.031000n {supply} 4.539000n {supply} 4.589000n 0 5.097000n 0 5.147000n {supply} 5.655000n {supply} 5.705000n 0 6.213000n 0 6.263000n {supply} 6.771000n {supply} 6.821000n 0 8.445000n 0 8.495000n {supply} 9.561000n {supply} 9.611000n 0 10.119000n 0 10.169000n {supply} 11.235000n {supply} 11.285000n 0 12.351000n 0 12.401000n {supply} 13.467000n {supply} 13.517000n 0 14.025000n 0 14.075000n {supply} 15.699000n {supply} 15.749000n 0 16.257000n 0 16.307000n {supply} 16.815000n {supply} 16.865000n 0 18.489000n 0 18.539000n {supply} 21.279000n {supply} 21.329000n 0 21.837000n 0 21.887000n {supply} 22.395000n {supply} 22.445000n 0 22.953000n 0 23.003000n {supply} 23.511000n {supply} 23.561000n 0 24.069000n 0 24.119000n {supply} 25.743000n {supply} 25.793000n 0 26.301000n 0 26.351000n {supply} 26.859000n {supply} 26.909000n 0 27.975000n 0 28.025000n {supply} 29.091000n {supply} 29.141000n 0 29.649000n 0 29.699000n {supply} 30.765000n {supply} 30.815000n 0 31.881000n 0 31.931000n {supply} 32.439000n {supply} 32.489000n 0 35.229000n 0 35.279000n {supply} 39.693000n {supply} 39.743000n 0 40.251000n 0 40.301000n {supply} 40.809000n {supply} 40.859000n 0 41.367000n 0 41.417000n {supply} 42.483000n {supply} 42.533000n 0 43.041000n 0 43.091000n {supply} 44.157000n {supply} 44.207000n 0 45.273000n 0 45.323000n {supply} 45.831000n {supply} 45.881000n 0 46.389000n 0 46.439000n {supply} 46.947000n {supply} 46.997000n 0 48.063000n 0 48.113000n {supply} 48.621000n {supply} 48.671000n 0 49.179000n 0 49.229000n {supply} 49.737000n {supply} 49.787000n 0 51.411000n 0 51.461000n {supply} 52.527000n {supply} 52.577000n 0 53.085000n 0 53.135000n {supply} 56.433000n {supply} 56.483000n 0 56.991000n 0 57.041000n {supply} 58.665000n {supply} 58.715000n 0 59.223000n 0 59.273000n {supply} 59.781000n {supply} 59.831000n 0 60.897000n 0 60.947000n {supply} 61.455000n {supply} 61.505000n 0 62.013000n 0 62.063000n {supply} 62.571000n {supply} 62.621000n 0 63.687000n 0 63.737000n {supply} 64.245000n {supply} 64.295000n 0 64.803000n 0 64.853000n {supply} 67.035000n {supply} 67.085000n 0 69.825000n 0 69.875000n {supply} 70.383000n {supply} 70.433000n 0 71.499000n 0 71.549000n {supply})
VA1 a1 0 PWL(0.000000n {supply} 1.749000n {supply} 1.799000n 0 2.865000n 0 2.915000n {supply} 3.423000n {supply} 3.473000n 0 3.981000n 0 4.031000n {supply} 4.539000n {supply} 4.589000n 0 6.213000n 0 6.263000n {supply} 6.771000n {supply} 6.821000n 0 7.329000n 0 7.379000n {supply} 7.887000n {supply} 7.937000n 0 9.003000n 0 9.053000n {supply} 9.561000n {supply} 9.611000n 0 10.119000n 0 10.169000n {supply} 12.351000n {supply} 12.401000n 0 14.025000n 0 14.075000n {supply} 15.141000n {supply} 15.191000n 0 15.699000n 0 15.749000n {supply} 16.257000n {supply} 16.307000n 0 17.373000n 0 17.423000n {supply} 20.163000n {supply} 20.213000n 0 21.279000n 0 21.329000n {supply} 25.743000n {supply} 25.793000n 0 26.301000n 0 26.351000n {supply} 26.859000n {supply} 26.909000n 0 27.417000n 0 27.467000n {supply} 28.533000n {supply} 28.583000n 0 29.649000n 0 29.699000n {supply} 30.207000n {supply} 30.257000n 0 30.765000n 0 30.815000n {supply} 31.881000n {supply} 31.931000n 0 32.439000n 0 32.489000n {supply} 32.997000n {supply} 33.047000n 0 35.229000n 0 35.279000n {supply} 39.135000n {supply} 39.185000n 0 40.809000n 0 40.859000n {supply} 44.157000n {supply} 44.207000n 0 44.715000n 0 44.765000n {supply} 45.831000n {supply} 45.881000n 0 46.947000n 0 46.997000n {supply} 48.621000n {supply} 48.671000n 0 49.179000n 0 49.229000n {supply} 49.737000n {supply} 49.787000n 0 50.853000n 0 50.903000n {supply} 51.969000n {supply} 52.019000n 0 52.527000n 0 52.577000n {supply} 53.643000n {supply} 53.693000n 0 54.201000n 0 54.251000n {supply} 55.317000n {supply} 55.367000n 0 56.433000n 0 56.483000n {supply} 58.107000n {supply} 58.157000n 0 58.665000n 0 58.715000n {supply} 59.781000n {supply} 59.831000n 0 60.339000n 0 60.389000n {supply} 60.897000n {supply} 60.947000n 0 62.013000n 0 62.063000n {supply} 63.129000n {supply} 63.179000n 0 64.245000n 0 64.295000n {supply} 64.803000n {supply} 64.853000n 0 65.919000n 0 65.969000n {supply} 66.477000n {supply} 66.527000n 0 67.035000n 0 67.085000n {supply} 68.151000n {supply} 68.201000n 0 70.941000n 0 70.991000n {supply})
VA2 a2 0 PWL(0.000000n 0 1.191000n 0 1.241000n {supply} 2.307000n {supply} 2.357000n 0 3.981000n 0 4.031000n {supply} 5.097000n {supply} 5.147000n 0 7.329000n 0 7.379000n {supply} 7.887000n {supply} 7.937000n 0 8.445000n 0 8.495000n {supply} 9.003000n {supply} 9.053000n 0 10.119000n 0 10.169000n {supply} 10.677000n {supply} 10.727000n 0 11.235000n 0 11.285000n {supply} 12.351000n {supply} 12.401000n 0 14.583000n 0 14.633000n {supply} 16.257000n {supply} 16.307000n 0 17.931000n 0 17.981000n {supply} 18.489000n {supply} 18.539000n 0 19.047000n 0 19.097000n {supply} 19.605000n {supply} 19.655000n 0 20.163000n 0 20.213000n {supply} 20.721000n {supply} 20.771000n 0 24.627000n 0 24.677000n {supply} 25.185000n {supply} 25.235000n 0 26.301000n 0 26.351000n {supply} 27.417000n {supply} 27.467000n 0 28.533000n 0 28.583000n {supply} 29.091000n {supply} 29.141000n 0 29.649000n 0 29.699000n {supply} 30.207000n {supply} 30.257000n 0 30.765000n 0 30.815000n {supply} 32.997000n {supply} 33.047000n 0 33.555000n 0 33.605000n {supply} 34.113000n {supply} 34.163000n 0 35.229000n 0 35.279000n {supply} 35.787000n {supply} 35.837000n 0 37.461000n 0 37.511000n {supply} 38.019000n {supply} 38.069000n 0 38.577000n 0 38.627000n {supply} 41.925000n {supply} 41.975000n 0 42.483000n 0 42.533000n {supply} 43.041000n {supply} 43.091000n 0 46.947000n 0 46.997000n {supply} 47.505000n {supply} 47.555000n 0 48.063000n 0 48.113000n {supply} 49.179000n {supply} 49.229000n 0 49.737000n 0 49.787000n {supply} 50.295000n {supply} 50.345000n 0 50.853000n 0 50.903000n {supply} 52.527000n {supply} 52.577000n 0 54.759000n 0 54.809000n {supply} 55.317000n {supply} 55.367000n 0 56.991000n 0 57.041000n {supply} 58.107000n {supply} 58.157000n 0 59.223000n 0 59.273000n {supply} 60.339000n {supply} 60.389000n 0 60.897000n 0 60.947000n {supply} 62.013000n {supply} 62.063000n 0 62.571000n 0 62.621000n {supply} 63.129000n {supply} 63.179000n 0 64.245000n 0 64.295000n {supply} 64.803000n {supply} 64.853000n 0 65.361000n 0 65.411000n {supply} 67.035000n {supply} 67.085000n 0 68.151000n 0 68.201000n {supply} 69.267000n {supply} 69.317000n 0 70.383000n 0 70.433000n {supply})
VA3 a3 0 PWL(0.000000n {supply} 1.749000n {supply} 1.799000n 0 2.307000n 0 2.357000n {supply} 3.423000n {supply} 3.473000n 0 3.981000n 0 4.031000n {supply} 5.097000n {supply} 5.147000n 0 6.213000n 0 6.263000n {supply} 7.887000n {supply} 7.937000n 0 8.445000n 0 8.495000n {supply} 9.003000n {supply} 9.053000n 0 10.677000n 0 10.727000n {supply} 11.235000n {supply} 11.285000n 0 11.793000n 0 11.843000n {supply} 12.351000n {supply} 12.401000n 0 14.025000n 0 14.075000n {supply} 14.583000n {supply} 14.633000n 0 15.699000n 0 15.749000n {supply} 17.373000n {supply} 17.423000n 0 17.931000n 0 17.981000n {supply} 18.489000n {supply} 18.539000n 0 19.047000n 0 19.097000n {supply} 20.721000n {supply} 20.771000n 0 21.279000n 0 21.329000n {supply} 21.837000n {supply} 21.887000n 0 22.395000n 0 22.445000n {supply} 22.953000n {supply} 23.003000n 0 23.511000n 0 23.561000n {supply} 24.627000n {supply} 24.677000n 0 25.743000n 0 25.793000n {supply} 27.417000n {supply} 27.467000n 0 27.975000n 0 28.025000n {supply} 28.533000n {supply} 28.583000n 0 29.091000n 0 29.141000n {supply} 29.649000n {supply} 29.699000n 0 31.881000n 0 31.931000n {supply} 33.555000n {supply} 33.605000n 0 34.113000n 0 34.163000n {supply} 35.787000n {supply} 35.837000n 0 37.461000n 0 37.511000n {supply} 38.019000n {supply} 38.069000n 0 40.251000n 0 40.301000n {supply} 41.925000n {supply} 41.975000n 0 44.715000n 0 44.765000n {supply} 46.389000n {supply} 46.439000n 0 47.505000n 0 47.555000n {supply} 48.063000n {supply} 48.113000n 0 48.621000n 0 48.671000n {supply} 49.737000n {supply} 49.787000n 0 50.295000n 0 50.345000n {supply} 52.527000n {supply} 52.577000n 0 53.085000n 0 53.135000n {supply} 54.201000n {supply} 54.251000n 0 55.317000n 0 55.367000n {supply} 55.875000n {supply} 55.925000n 0 56.433000n 0 56.483000n {supply} 56.991000n {supply} 57.041000n 0 58.665000n 0 58.715000n {supply} 59.223000n {supply} 59.273000n 0 59.781000n 0 59.831000n {supply} 60.897000n {supply} 60.947000n 0 61.455000n 0 61.505000n {supply} 62.571000n {supply} 62.621000n 0 63.129000n 0 63.179000n {supply} 64.803000n {supply} 64.853000n 0 65.361000n 0 65.411000n {supply} 66.477000n {supply} 66.527000n 0 67.035000n 0 67.085000n {supply} 67.593000n {supply} 67.643000n 0 68.151000n 0 68.201000n {supply} 68.709000n {supply} 68.759000n 0 69.825000n 0 69.875000n {supply} 70.941000n {supply} 70.991000n 0)
VB0 b0 0 PWL(0.000000n 0 2.865000n 0 2.915000n {supply} 3.981000n {supply} 4.031000n 0 6.771000n 0 6.821000n {supply} 7.329000n {supply} 7.379000n 0 7.887000n 0 7.937000n {supply} 11.235000n {supply} 11.285000n 0 12.351000n 0 12.401000n {supply} 12.909000n {supply} 12.959000n 0 15.141000n 0 15.191000n {supply} 19.047000n {supply} 19.097000n 0 19.605000n 0 19.655000n {supply} 20.163000n {supply} 20.213000n 0 21.837000n 0 21.887000n {supply} 22.395000n {supply} 22.445000n 0 23.511000n 0 23.561000n {supply} 24.069000n {supply} 24.119000n 0 25.743000n 0 25.793000n {supply} 26.301000n {supply} 26.351000n 0 27.975000n 0 28.025000n {supply} 28.533000n {supply} 28.583000n 0 31.881000n 0 31.931000n {supply} 32.997000n {supply} 33.047000n 0 35.229000n 0 35.279000n {supply} 35.787000n {supply} 35.837000n 0 37.461000n 0 37.511000n {supply} 38.019000n {supply} 38.069000n 0 38.577000n 0 38.627000n {supply} 40.809000n {supply} 40.859000n 0 41.367000n 0 41.417000n {supply} 41.925000n {supply} 41.975000n 0 43.599000n 0 43.649000n {supply} 44.157000n {supply} 44.207000n 0 46.947000n 0 46.997000n {supply} 47.505000n {supply} 47.555000n 0 48.621000n 0 48.671000n {supply} 49.179000n {supply} 49.229000n 0 50.295000n 0 50.345000n {supply} 50.853000n {supply} 50.903000n 0 51.969000n 0 52.019000n {supply} 52.527000n {supply} 52.577000n 0 53.085000n 0 53.135000n {supply} 53.643000n {supply} 53.693000n 0 54.759000n 0 54.809000n {supply} 55.317000n {supply} 55.367000n 0 55.875000n 0 55.925000n {supply} 56.433000n {supply} 56.483000n 0 56.991000n 0 57.041000n {supply} 59.781000n {supply} 59.831000n 0 60.897000n 0 60.947000n {supply} 61.455000n {supply} 61.505000n 0 62.571000n 0 62.621000n {supply} 63.687000n {supply} 63.737000n 0 64.245000n 0 64.295000n {supply} 64.803000n {supply} 64.853000n 0 66.477000n 0 66.527000n {supply} 67.035000n {supply} 67.085000n 0 68.709000n 0 68.759000n {supply} 70.383000n {supply} 70.433000n 0 70.941000n 0 70.991000n {supply} 71.499000n {supply} 71.549000n 0)
VB1 b1 0 PWL(0.000000n 0 0.633000n 0 0.683000n {supply} 1.749000n {supply} 1.799000n 0 2.307000n 0 2.357000n {supply} 3.981000n {supply} 4.031000n 0 8.445000n 0 8.495000n {supply} 9.003000n {supply} 9.053000n 0 9.561000n 0 9.611000n {supply} 10.119000n {supply} 10.169000n 0 11.793000n 0 11.843000n {supply} 12.909000n {supply} 12.959000n 0 13.467000n 0 13.517000n {supply} 14.025000n {supply} 14.075000n 0 14.583000n 0 14.633000n {supply} 16.257000n {supply} 16.307000n 0 17.373000n 0 17.423000n {supply} 18.489000n {supply} 18.539000n 0 19.047000n 0 19.097000n {supply} 19.605000n {supply} 19.655000n 0 20.163000n 0 20.213000n {supply} 22.395000n {supply} 22.445000n 0 23.511000n 0 23.561000n {supply} 24.069000n {supply} 24.119000n 0 25.185000n 0 25.235000n {supply} 28.533000n {supply} 28.583000n 0 31.323000n 0 31.373000n {supply} 32.997000n {supply} 33.047000n 0 33.555000n 0 33.605000n {supply} 34.113000n {supply} 34.163000n 0 34.671000n 0 34.721000n {supply} 35.787000n {supply} 35.837000n 0 36.345000n 0 36.395000n {supply} 36.903000n {supply} 36.953000n 0 39.693000n 0 39.743000n {supply} 40.251000n {supply} 40.301000n 0 41.367000n 0 41.417000n {supply} 44.157000n {supply} 44.207000n 0 45.831000n 0 45.881000n {supply} 46.947000n {supply} 46.997000n 0 47.505000n 0 47.555000n {supply} 48.063000n {supply} 48.113000n 0 48.621000n 0 48.671000n {supply} 50.295000n {supply} 50.345000n 0 50.853000n 0 50.903000n {supply} 51.411000n {supply} 51.461000n 0 52.527000n 0 52.577000n {supply} 54.201000n {supply} 54.251000n 0 54.759000n 0 54.809000n {supply} 55.317000n {supply} 55.367000n 0 56.991000n 0 57.041000n {supply} 58.665000n {supply} 58.715000n 0 60.897000n 0 60.947000n {supply} 62.013000n {supply} 62.063000n 0 64.803000n 0 64.853000n {supply} 65.361000n {supply} 65.411000n 0 65.919000n 0 65.969000n {supply} 67.035000n {supply} 67.085000n 0 68.151000n 0 68.201000n {supply} 68.709000n {supply} 68.759000n 0 69.825000n 0 69.875000n {supply})
VB2 b2 0 PWL(0.000000n {supply} 0.633000n {supply} 0.683000n 0 2.865000n 0 2.915000n {supply} 5.097000n {supply} 5.147000n 0 11.793000n 0 11.843000n {supply} 14.025000n {supply} 14.075000n 0 15.141000n 0 15.191000n {supply} 15.699000n {supply} 15.749000n 0 16.815000n 0 16.865000n {supply} 17.373000n {supply} 17.423000n 0 20.163000n 0 20.213000n {supply} 20.721000n {supply} 20.771000n 0 22.953000n 0 23.003000n {supply} 23.511000n {supply} 23.561000n 0 26.301000n 0 26.351000n {supply} 27.417000n {supply} 27.467000n 0 27.975000n 0 28.025000n {supply} 28.533000n {supply} 28.583000n 0 30.207000n 0 30.257000n {supply} 31.323000n {supply} 31.373000n 0 31.881000n 0 31.931000n {supply} 32.439000n {supply} 32.489000n 0 32.997000n 0 33.047000n {supply} 34.671000n {supply} 34.721000n 0 36.903000n 0 36.953000n {supply} 37.461000n {supply} 37.511000n 0 38.019000n 0 38.069000n {supply} 39.135000n {supply} 39.185000n 0 40.809000n 0 40.859000n {supply} 42.483000n {supply} 42.533000n 0 43.599000n 0 43.649000n {supply} 44.715000n {supply} 44.765000n 0 45.273000n 0 45.323000n {supply} 46.389000n {supply} 46.439000n 0 46.947000n 0 46.997000n {supply} 47.505000n {supply} 47.555000n 0 49.179000n 0 49.229000n {supply} 49.737000n {supply} 49.787000n 0 50.295000n 0 50.345000n {supply} 50.853000n {supply} 50.903000n 0 51.969000n 0 52.019000n {supply} 52.527000n {supply} 52.577000n 0 53.085000n 0 53.135000n {supply} 53.643000n {supply} 53.693000n 0 54.759000n 0 54.809000n {supply} 55.317000n {supply} 55.367000n 0 55.875000n 0 55.925000n {supply} 57.549000n {supply} 57.599000n 0 58.107000n 0 58.157000n {supply} 59.781000n {supply} 59.831000n 0 61.455000n 0 61.505000n {supply} 62.571000n {supply} 62.621000n 0 63.687000n 0 63.737000n {supply} 64.803000n {supply} 64.853000n 0 65.919000n 0 65.969000n {supply} 68.709000n {supply} 68.759000n 0 69.267000n 0 69.317000n {supply} 69.825000n {supply} 69.875000n 0)
VB3 b3 0 PWL(0.000000n 0 1.191000n 0 1.241000n {supply} 2.307000n {supply} 2.357000n 0 4.539000n 0 4.589000n {supply} 5.097000n {supply} 5.147000n 0 6.771000n 0 6.821000n {supply} 7.329000n {supply} 7.379000n 0 8.445000n 0 8.495000n {supply} 10.119000n {supply} 10.169000n 0 11.235000n 0 11.285000n {supply} 11.793000n {supply} 11.843000n 0 13.467000n 0 13.517000n {supply} 15.141000n {supply} 15.191000n 0 16.257000n 0 16.307000n {supply} 16.815000n {supply} 16.865000n 0 17.373000n 0 17.423000n {supply} 18.489000n {supply} 18.539000n 0 19.047000n 0 19.097000n {supply} 20.163000n {supply} 20.213000n 0 20.721000n 0 20.771000n {supply} 21.279000n {supply} 21.329000n 0 22.395000n 0 22.445000n {supply} 22.953000n {supply} 23.003000n 0 23.511000n 0 23.561000n {supply} 24.069000n {supply} 24.119000n 0 25.185000n 0 25.235000n {supply} 27.417000n {supply} 27.467000n 0 29.091000n 0 29.141000n {supply} 29.649000n {supply} 29.699000n 0 30.765000n 0 30.815000n {supply} 31.881000n {supply} 31.931000n 0 32.439000n 0 32.489000n {supply} 32.997000n {supply} 33.047000n 0 33.555000n 0 33.605000n {supply} 35.787000n {supply} 35.837000n 0 36.903000n 0 36.953000n {supply} 38.019000n {supply} 38.069000n 0 38.577000n 0 38.627000n {supply} 39.693000n {supply} 39.743000n 0 40.809000n 0 40.859000n {supply} 41.925000n {supply} 41.975000n 0 43.599000n 0 43.649000n {supply} 44.157000n {supply} 44.207000n 0 44.715000n 0 44.765000n {supply} 45.273000n {supply} 45.323000n 0 46.389000n 0 46.439000n {supply} 48.621000n {supply} 48.671000n 0 49.737000n 0 49.787000n {supply} 50.295000n {supply} 50.345000n 0 52.527000n 0 52.577000n {supply} 59.223000n {supply} 59.273000n 0 59.781000n 0 59.831000n {supply} 60.339000n {supply} 60.389000n 0 60.897000n 0 60.947000n {supply} 63.129000n {supply} 63.179000n 0 63.687000n 0 63.737000n {supply} 64.245000n {supply} 64.295000n 0 67.593000n 0 67.643000n {supply} 68.151000n {supply} 68.201000n 0 68.709000n 0 68.759000n {supply})
VCIN cin 0 PWL(0.000000n 0 0.633000n 0 0.683000n {supply} 1.191000n {supply} 1.241000n 0 1.749000n 0 1.799000n {supply} 2.307000n {supply} 2.357000n 0 2.865000n 0 2.915000n {supply} 3.423000n {supply} 3.473000n 0 3.981000n 0 4.031000n {supply} 4.539000n {supply} 4.589000n 0 5.097000n 0 5.147000n {supply} 6.213000n {supply} 6.263000n 0 6.771000n 0 6.821000n {supply} 8.445000n {supply} 8.495000n 0 10.119000n 0 10.169000n {supply} 11.235000n {supply} 11.285000n 0 11.793000n 0 11.843000n {supply} 12.351000n {supply} 12.401000n 0 13.467000n 0 13.517000n {supply} 14.025000n {supply} 14.075000n 0 15.699000n 0 15.749000n {supply} 16.815000n {supply} 16.865000n 0 19.047000n 0 19.097000n {supply} 20.163000n {supply} 20.213000n 0 20.721000n 0 20.771000n {supply} 21.279000n {supply} 21.329000n 0 22.395000n 0 22.445000n {supply} 22.953000n {supply} 23.003000n 0 23.511000n 0 23.561000n {supply} 25.743000n {supply} 25.793000n 0 28.533000n 0 28.583000n {supply} 29.091000n {supply} 29.141000n 0 30.207000n 0 30.257000n {supply} 30.765000n {supply} 30.815000n 0 31.323000n 0 31.373000n {supply} 32.997000n {supply} 33.047000n 0 34.671000n 0 34.721000n {supply} 36.903000n {supply} 36.953000n 0 38.019000n 0 38.069000n {supply} 40.251000n {supply} 40.301000n 0 41.925000n 0 41.975000n {supply} 42.483000n {supply} 42.533000n 0 43.599000n 0 43.649000n {supply} 44.157000n {supply} 44.207000n 0 45.273000n 0 45.323000n {supply} 45.831000n {supply} 45.881000n 0 48.063000n 0 48.113000n {supply} 49.737000n {supply} 49.787000n 0 50.295000n 0 50.345000n {supply} 50.853000n {supply} 50.903000n 0 51.969000n 0 52.019000n {supply} 52.527000n {supply} 52.577000n 0 53.643000n 0 53.693000n {supply} 54.201000n {supply} 54.251000n 0 54.759000n 0 54.809000n {supply} 55.875000n {supply} 55.925000n 0 56.433000n 0 56.483000n {supply} 56.991000n {supply} 57.041000n 0 58.107000n 0 58.157000n {supply} 59.781000n {supply} 59.831000n 0 60.339000n 0 60.389000n {supply} 60.897000n {supply} 60.947000n 0 61.455000n 0 61.505000n {supply} 62.013000n {supply} 62.063000n 0 63.129000n 0 63.179000n {supply} 63.687000n {supply} 63.737000n 0 64.245000n 0 64.295000n {supply} 64.803000n {supply} 64.853000n 0 65.361000n 0 65.411000n {supply} 65.919000n {supply} 65.969000n 0 66.477000n 0 66.527000n {supply} 68.151000n {supply} 68.201000n 0 68.709000n 0 68.759000n {supply} 69.267000n {supply} 69.317000n 0 70.383000n 0 70.433000n {supply})

XDUT a0 a1 a2 a3 b0 b1 b2 b3 cin clk q0 q1 q2 q3 qc vddi vddc vddo 0 cla4_reg
* revised F3: handout 20λ/10λ inverter on each registered Sum Q; FO1 measurement load on Cout Q
XLS0 q0 l0 vddl 0 inv
XLS1 q1 l1 vddl 0 inv
XLS2 q2 l2 vddl 0 inv
XLS3 q3 l3 vddl 0 inv
XLCO qc lc vddl 0 inv

.save v(clk) v(xdut.qa0) v(xdut.qa1) v(xdut.qa2) v(xdut.qa3) v(xdut.qb0) v(xdut.qb1) v(xdut.qb2) v(xdut.qb3) v(xdut.qcin) v(xdut.s0) v(xdut.s1) v(xdut.s2) v(xdut.s3) v(xdut.c4) v(q0) v(q1) v(q2) v(q3) v(qc) i(vddi) i(vddc) i(vddo) i(vddl)
.tran 2e-12 72.8190n
.control
run
set curplottitle="Bhargav-2025102032-Step4F-confirm_handout_c1"
write cla4_confirm_handout_c1_tb.raw
linearize
let nfail = 0
let nchk = 0
let m = mean(v(xdut.s0)[335,405])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=0 vec=74 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[614,684])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=0 vec=74 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[335,405])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=0 vec=74 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[614,684])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=0 vec=74 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[335,405])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=0 vec=74 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[614,684])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=0 vec=74 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[335,405])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=0 vec=74 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[614,684])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=0 vec=74 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[335,405])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=0 vec=74 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[614,684])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=0 vec=74 reg c4 expected=0 measured=$&m"
end
echo "CHKVEC k=0 vec=74 done"
let m = mean(v(xdut.s0)[614,684])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=1 vec=299 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[893,963])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=1 vec=299 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[614,684])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=1 vec=299 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[893,963])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=1 vec=299 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[614,684])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=1 vec=299 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[893,963])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=1 vec=299 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[614,684])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=1 vec=299 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[893,963])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=1 vec=299 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[614,684])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=1 vec=299 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[893,963])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=1 vec=299 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[893,963])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=2 vec=174 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[1172,1242])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=2 vec=174 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[893,963])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=2 vec=174 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[1172,1242])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=2 vec=174 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[893,963])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=2 vec=174 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[1172,1242])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=2 vec=174 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[893,963])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=2 vec=174 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[1172,1242])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=2 vec=174 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[893,963])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=2 vec=174 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[1172,1242])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=2 vec=174 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[1172,1242])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=3 vec=388 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[1451,1521])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=3 vec=388 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[1172,1242])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=3 vec=388 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[1451,1521])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=3 vec=388 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[1172,1242])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=3 vec=388 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[1451,1521])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=3 vec=388 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[1172,1242])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=3 vec=388 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[1451,1521])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=3 vec=388 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[1172,1242])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=3 vec=388 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[1451,1521])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=3 vec=388 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[1451,1521])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=4 vec=41 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[1730,1800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=4 vec=41 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[1451,1521])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=4 vec=41 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[1730,1800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=4 vec=41 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[1451,1521])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=4 vec=41 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[1730,1800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=4 vec=41 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[1451,1521])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=4 vec=41 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[1730,1800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=4 vec=41 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[1451,1521])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=4 vec=41 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[1730,1800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=4 vec=41 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[1730,1800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=5 vec=379 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[2009,2079])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=5 vec=379 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[1730,1800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=5 vec=379 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[2009,2079])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=5 vec=379 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[1730,1800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=5 vec=379 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[2009,2079])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=5 vec=379 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[1730,1800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=5 vec=379 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[2009,2079])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=5 vec=379 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[1730,1800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=5 vec=379 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[2009,2079])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=5 vec=379 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[2009,2079])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=6 vec=112 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[2288,2358])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=6 vec=112 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[2009,2079])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=6 vec=112 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[2288,2358])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=6 vec=112 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[2009,2079])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=6 vec=112 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[2288,2358])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=6 vec=112 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[2009,2079])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=6 vec=112 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[2288,2358])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=6 vec=112 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[2009,2079])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=6 vec=112 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[2288,2358])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=6 vec=112 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[2288,2358])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=7 vec=335 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[2567,2637])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=7 vec=335 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[2288,2358])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=7 vec=335 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[2567,2637])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=7 vec=335 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[2288,2358])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=7 vec=335 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[2567,2637])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=7 vec=335 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[2288,2358])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=7 vec=335 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[2567,2637])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=7 vec=335 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[2288,2358])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=7 vec=335 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[2567,2637])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=7 vec=335 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[2567,2637])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=8 vec=204 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[2846,2916])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=8 vec=204 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[2567,2637])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=8 vec=204 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[2846,2916])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=8 vec=204 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[2567,2637])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=8 vec=204 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[2846,2916])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=8 vec=204 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[2567,2637])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=8 vec=204 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[2846,2916])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=8 vec=204 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[2567,2637])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=8 vec=204 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[2846,2916])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=8 vec=204 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[2846,2916])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=9 vec=257 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[3125,3195])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=9 vec=257 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[2846,2916])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=9 vec=257 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[3125,3195])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=9 vec=257 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[2846,2916])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=9 vec=257 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[3125,3195])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=9 vec=257 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[2846,2916])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=9 vec=257 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[3125,3195])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=9 vec=257 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[2846,2916])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=9 vec=257 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[3125,3195])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=9 vec=257 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[3125,3195])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=10 vec=256 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[3404,3474])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=10 vec=256 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[3125,3195])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=10 vec=256 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[3404,3474])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=10 vec=256 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[3125,3195])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=10 vec=256 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[3404,3474])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=10 vec=256 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[3125,3195])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=10 vec=256 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[3404,3474])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=10 vec=256 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[3125,3195])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=10 vec=256 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[3404,3474])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=10 vec=256 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[3404,3474])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=11 vec=11 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[3683,3753])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=11 vec=11 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[3404,3474])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=11 vec=11 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[3683,3753])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=11 vec=11 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[3404,3474])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=11 vec=11 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[3683,3753])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=11 vec=11 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[3404,3474])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=11 vec=11 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[3683,3753])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=11 vec=11 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[3404,3474])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=11 vec=11 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[3683,3753])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=11 vec=11 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[3683,3753])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=12 vec=408 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[3962,4032])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=12 vec=408 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[3683,3753])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=12 vec=408 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[3962,4032])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=12 vec=408 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[3683,3753])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=12 vec=408 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[3962,4032])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=12 vec=408 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[3683,3753])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=12 vec=408 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[3962,4032])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=12 vec=408 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[3683,3753])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=12 vec=408 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[3962,4032])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=12 vec=408 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[3962,4032])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=13 vec=270 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[4241,4311])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=13 vec=270 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[3962,4032])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=13 vec=270 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[4241,4311])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=13 vec=270 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[3962,4032])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=13 vec=270 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[4241,4311])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=13 vec=270 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[3962,4032])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=13 vec=270 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[4241,4311])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=13 vec=270 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[3962,4032])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=13 vec=270 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[4241,4311])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=13 vec=270 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[4241,4311])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=14 vec=272 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[4520,4590])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=14 vec=272 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[4241,4311])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=14 vec=272 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[4520,4590])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=14 vec=272 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[4241,4311])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=14 vec=272 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[4520,4590])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=14 vec=272 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[4241,4311])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=14 vec=272 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[4520,4590])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=14 vec=272 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[4241,4311])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=14 vec=272 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[4520,4590])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=14 vec=272 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[4520,4590])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=15 vec=189 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[4799,4869])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=15 vec=189 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[4520,4590])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=15 vec=189 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[4799,4869])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=15 vec=189 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[4520,4590])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=15 vec=189 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[4799,4869])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=15 vec=189 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[4520,4590])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=15 vec=189 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[4799,4869])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=15 vec=189 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[4520,4590])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=15 vec=189 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[4799,4869])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=15 vec=189 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[4799,4869])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=16 vec=147 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[5078,5148])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=16 vec=147 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[4799,4869])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=16 vec=147 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[5078,5148])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=16 vec=147 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[4799,4869])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=16 vec=147 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[5078,5148])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=16 vec=147 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[4799,4869])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=16 vec=147 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[5078,5148])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=16 vec=147 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[4799,4869])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=16 vec=147 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[5078,5148])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=16 vec=147 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[5078,5148])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=17 vec=176 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[5357,5427])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=17 vec=176 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[5078,5148])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=17 vec=176 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[5357,5427])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=17 vec=176 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[5078,5148])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=17 vec=176 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[5357,5427])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=17 vec=176 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[5078,5148])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=17 vec=176 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[5357,5427])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=17 vec=176 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[5078,5148])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=17 vec=176 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[5357,5427])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=17 vec=176 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[5357,5427])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=18 vec=279 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[5636,5706])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=18 vec=279 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[5357,5427])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=18 vec=279 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[5636,5706])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=18 vec=279 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[5357,5427])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=18 vec=279 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[5636,5706])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=18 vec=279 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[5357,5427])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=18 vec=279 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[5636,5706])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=18 vec=279 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[5357,5427])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=18 vec=279 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[5636,5706])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=18 vec=279 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[5636,5706])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=19 vec=283 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[5915,5985])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=19 vec=283 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[5636,5706])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=19 vec=283 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[5915,5985])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=19 vec=283 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[5636,5706])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=19 vec=283 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[5915,5985])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=19 vec=283 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[5636,5706])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=19 vec=283 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[5915,5985])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=19 vec=283 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[5636,5706])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=19 vec=283 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[5915,5985])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=19 vec=283 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[5915,5985])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=20 vec=134 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[6194,6264])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=20 vec=134 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[5915,5985])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=20 vec=134 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[6194,6264])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=20 vec=134 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[5915,5985])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=20 vec=134 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[6194,6264])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=20 vec=134 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[5915,5985])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=20 vec=134 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[6194,6264])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=20 vec=134 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[5915,5985])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=20 vec=134 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[6194,6264])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=20 vec=134 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[6194,6264])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=21 vec=366 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[6473,6543])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=21 vec=366 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[6194,6264])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=21 vec=366 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[6473,6543])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=21 vec=366 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[6194,6264])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=21 vec=366 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[6473,6543])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=21 vec=366 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[6194,6264])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=21 vec=366 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[6473,6543])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=21 vec=366 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[6194,6264])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=21 vec=366 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[6473,6543])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=21 vec=366 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[6473,6543])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=22 vec=113 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[6752,6822])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=22 vec=113 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[6473,6543])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=22 vec=113 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[6752,6822])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=22 vec=113 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[6473,6543])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=22 vec=113 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[6752,6822])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=22 vec=113 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[6473,6543])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=22 vec=113 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[6752,6822])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=22 vec=113 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[6473,6543])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=22 vec=113 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[6752,6822])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=22 vec=113 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[6752,6822])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=23 vec=65 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[7031,7101])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=23 vec=65 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[6752,6822])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=23 vec=65 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[7031,7101])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=23 vec=65 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[6752,6822])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=23 vec=65 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[7031,7101])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=23 vec=65 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[6752,6822])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=23 vec=65 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[7031,7101])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=23 vec=65 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[6752,6822])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=23 vec=65 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[7031,7101])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=23 vec=65 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[7031,7101])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=24 vec=480 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[7310,7380])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=24 vec=480 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[7031,7101])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=24 vec=480 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[7310,7380])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=24 vec=480 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[7031,7101])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=24 vec=480 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[7310,7380])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=24 vec=480 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[7031,7101])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=24 vec=480 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[7310,7380])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=24 vec=480 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[7031,7101])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=24 vec=480 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[7310,7380])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=24 vec=480 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[7310,7380])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=25 vec=139 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[7589,7659])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=25 vec=139 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[7310,7380])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=25 vec=139 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[7589,7659])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=25 vec=139 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[7310,7380])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=25 vec=139 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[7589,7659])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=25 vec=139 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[7310,7380])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=25 vec=139 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[7589,7659])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=25 vec=139 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[7310,7380])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=25 vec=139 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[7589,7659])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=25 vec=139 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[7589,7659])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=26 vec=167 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[7868,7938])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=26 vec=167 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[7589,7659])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=26 vec=167 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[7868,7938])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=26 vec=167 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[7589,7659])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=26 vec=167 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[7868,7938])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=26 vec=167 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[7589,7659])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=26 vec=167 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[7868,7938])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=26 vec=167 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[7589,7659])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=26 vec=167 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[7868,7938])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=26 vec=167 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[7868,7938])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=27 vec=117 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[8147,8217])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=27 vec=117 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[7868,7938])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=27 vec=117 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[8147,8217])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=27 vec=117 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[7868,7938])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=27 vec=117 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[8147,8217])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=27 vec=117 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[7868,7938])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=27 vec=117 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[8147,8217])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=27 vec=117 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[7868,7938])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=27 vec=117 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[8147,8217])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=27 vec=117 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[8147,8217])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=28 vec=318 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[8426,8496])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=28 vec=318 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[8147,8217])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=28 vec=318 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[8426,8496])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=28 vec=318 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[8147,8217])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=28 vec=318 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[8426,8496])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=28 vec=318 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[8147,8217])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=28 vec=318 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[8426,8496])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=28 vec=318 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[8147,8217])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=28 vec=318 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[8426,8496])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=28 vec=318 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[8426,8496])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=29 vec=409 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[8705,8775])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=29 vec=409 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[8426,8496])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=29 vec=409 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[8705,8775])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=29 vec=409 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[8426,8496])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=29 vec=409 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[8705,8775])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=29 vec=409 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[8426,8496])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=29 vec=409 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[8705,8775])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=29 vec=409 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[8426,8496])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=29 vec=409 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[8705,8775])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=29 vec=409 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[8705,8775])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=30 vec=88 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[8984,9054])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=30 vec=88 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[8705,8775])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=30 vec=88 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[8984,9054])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=30 vec=88 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[8705,8775])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=30 vec=88 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[8984,9054])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=30 vec=88 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[8705,8775])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=30 vec=88 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[8984,9054])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=30 vec=88 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[8705,8775])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=30 vec=88 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[8984,9054])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=30 vec=88 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[8984,9054])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=31 vec=178 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[9263,9333])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=31 vec=178 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[8984,9054])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=31 vec=178 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[9263,9333])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=31 vec=178 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[8984,9054])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=31 vec=178 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[9263,9333])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=31 vec=178 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[8984,9054])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=31 vec=178 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[9263,9333])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=31 vec=178 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[8984,9054])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=31 vec=178 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[9263,9333])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=31 vec=178 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[9263,9333])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=32 vec=190 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[9542,9612])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=32 vec=190 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[9263,9333])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=32 vec=190 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[9542,9612])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=32 vec=190 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[9263,9333])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=32 vec=190 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[9542,9612])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=32 vec=190 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[9263,9333])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=32 vec=190 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[9542,9612])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=32 vec=190 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[9263,9333])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=32 vec=190 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[9542,9612])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=32 vec=190 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[9542,9612])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=33 vec=19 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[9821,9891])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=33 vec=19 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[9542,9612])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=33 vec=19 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[9821,9891])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=33 vec=19 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[9542,9612])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=33 vec=19 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[9821,9891])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=33 vec=19 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[9542,9612])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=33 vec=19 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[9821,9891])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=33 vec=19 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[9542,9612])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=33 vec=19 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[9821,9891])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=33 vec=19 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[9821,9891])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=34 vec=431 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[10100,10170])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=34 vec=431 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[9821,9891])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=34 vec=431 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[10100,10170])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=34 vec=431 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[9821,9891])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=34 vec=431 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[10100,10170])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=34 vec=431 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[9821,9891])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=34 vec=431 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[10100,10170])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=34 vec=431 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[9821,9891])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=34 vec=431 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[10100,10170])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=34 vec=431 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[10100,10170])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=35 vec=411 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[10379,10449])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=35 vec=411 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[10100,10170])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=35 vec=411 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[10379,10449])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=35 vec=411 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[10100,10170])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=35 vec=411 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[10379,10449])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=35 vec=411 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[10100,10170])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=35 vec=411 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[10379,10449])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=35 vec=411 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[10100,10170])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=35 vec=411 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[10379,10449])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=35 vec=411 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[10379,10449])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=36 vec=109 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[10658,10728])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=36 vec=109 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[10379,10449])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=36 vec=109 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[10658,10728])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=36 vec=109 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[10379,10449])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=36 vec=109 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[10658,10728])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=36 vec=109 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[10379,10449])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=36 vec=109 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[10658,10728])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=36 vec=109 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[10379,10449])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=36 vec=109 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[10658,10728])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=36 vec=109 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[10658,10728])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=37 vec=417 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[10937,11007])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=37 vec=417 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[10658,10728])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=37 vec=417 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[10937,11007])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=37 vec=417 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[10658,10728])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=37 vec=417 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[10937,11007])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=37 vec=417 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[10658,10728])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=37 vec=417 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[10937,11007])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=37 vec=417 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[10658,10728])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=37 vec=417 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[10937,11007])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=37 vec=417 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[10937,11007])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=38 vec=42 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[11216,11286])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=38 vec=42 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[10937,11007])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=38 vec=42 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[11216,11286])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=38 vec=42 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[10937,11007])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=38 vec=42 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[11216,11286])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=38 vec=42 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[10937,11007])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=38 vec=42 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[11216,11286])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=38 vec=42 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[10937,11007])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=38 vec=42 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[11216,11286])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=38 vec=42 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[11216,11286])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=39 vec=51 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[11495,11565])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=39 vec=51 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[11216,11286])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=39 vec=51 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[11495,11565])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=39 vec=51 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[11216,11286])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=39 vec=51 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[11495,11565])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=39 vec=51 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[11216,11286])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=39 vec=51 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[11495,11565])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=39 vec=51 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[11216,11286])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=39 vec=51 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[11495,11565])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=39 vec=51 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[11495,11565])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=40 vec=394 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[11774,11844])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=40 vec=394 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[11495,11565])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=40 vec=394 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[11774,11844])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=40 vec=394 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[11495,11565])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=40 vec=394 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[11774,11844])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=40 vec=394 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[11495,11565])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=40 vec=394 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[11774,11844])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=40 vec=394 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[11495,11565])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=40 vec=394 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[11774,11844])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=40 vec=394 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[11774,11844])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=41 vec=67 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[12053,12123])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=41 vec=67 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[11774,11844])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=41 vec=67 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[12053,12123])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=41 vec=67 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[11774,11844])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=41 vec=67 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[12053,12123])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=41 vec=67 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[11774,11844])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=41 vec=67 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[12053,12123])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=41 vec=67 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[11774,11844])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=41 vec=67 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[12053,12123])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=41 vec=67 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[12053,12123])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=42 vec=442 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[12332,12402])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=42 vec=442 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[12053,12123])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=42 vec=442 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[12332,12402])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=42 vec=442 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[12053,12123])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=42 vec=442 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[12332,12402])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=42 vec=442 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[12053,12123])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=42 vec=442 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[12332,12402])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=42 vec=442 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[12053,12123])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=42 vec=442 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[12332,12402])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=42 vec=442 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[12332,12402])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=43 vec=267 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[12611,12681])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=43 vec=267 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[12332,12402])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=43 vec=267 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[12611,12681])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=43 vec=267 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[12332,12402])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=43 vec=267 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[12611,12681])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=43 vec=267 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[12332,12402])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=43 vec=267 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[12611,12681])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=43 vec=267 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[12332,12402])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=43 vec=267 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[12611,12681])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=43 vec=267 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[12611,12681])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=44 vec=263 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[12890,12960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=44 vec=263 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[12611,12681])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=44 vec=263 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[12890,12960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=44 vec=263 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[12611,12681])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=44 vec=263 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[12890,12960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=44 vec=263 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[12611,12681])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=44 vec=263 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[12890,12960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=44 vec=263 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[12611,12681])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=44 vec=263 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[12890,12960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=44 vec=263 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[12890,12960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=45 vec=419 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[13169,13239])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=45 vec=419 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[12890,12960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=45 vec=419 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[13169,13239])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=45 vec=419 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[12890,12960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=45 vec=419 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[13169,13239])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=45 vec=419 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[12890,12960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=45 vec=419 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[13169,13239])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=45 vec=419 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[12890,12960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=45 vec=419 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[13169,13239])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=45 vec=419 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[13169,13239])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=46 vec=184 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[13448,13518])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=46 vec=184 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[13169,13239])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=46 vec=184 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[13448,13518])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=46 vec=184 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[13169,13239])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=46 vec=184 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[13448,13518])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=46 vec=184 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[13169,13239])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=46 vec=184 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[13448,13518])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=46 vec=184 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[13169,13239])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=46 vec=184 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[13448,13518])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=46 vec=184 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[13448,13518])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=47 vec=239 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[13727,13797])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=47 vec=239 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[13448,13518])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=47 vec=239 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[13727,13797])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=47 vec=239 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[13448,13518])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=47 vec=239 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[13727,13797])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=47 vec=239 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[13448,13518])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=47 vec=239 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[13727,13797])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=47 vec=239 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[13448,13518])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=47 vec=239 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[13727,13797])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=47 vec=239 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[13727,13797])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=48 vec=236 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[14006,14076])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=48 vec=236 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[13727,13797])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=48 vec=236 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[14006,14076])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=48 vec=236 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[13727,13797])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=48 vec=236 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[14006,14076])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=48 vec=236 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[13727,13797])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=48 vec=236 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[14006,14076])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=48 vec=236 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[13727,13797])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=48 vec=236 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[14006,14076])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=48 vec=236 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[14006,14076])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=49 vec=34 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[14285,14355])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=49 vec=34 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[14006,14076])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=49 vec=34 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[14285,14355])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=49 vec=34 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[14006,14076])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=49 vec=34 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[14285,14355])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=49 vec=34 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[14006,14076])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=49 vec=34 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[14285,14355])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=49 vec=34 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[14006,14076])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=49 vec=34 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[14285,14355])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=49 vec=34 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[14285,14355])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=50 vec=123 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[14564,14634])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=50 vec=123 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[14285,14355])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=50 vec=123 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[14564,14634])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=50 vec=123 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[14285,14355])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=50 vec=123 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[14564,14634])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=50 vec=123 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[14285,14355])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=50 vec=123 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[14564,14634])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=50 vec=123 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[14285,14355])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=50 vec=123 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[14564,14634])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=50 vec=123 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[14564,14634])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=51 vec=261 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[14843,14913])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=51 vec=261 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[14564,14634])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=51 vec=261 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[14843,14913])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=51 vec=261 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[14564,14634])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=51 vec=261 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[14843,14913])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=51 vec=261 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[14564,14634])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=51 vec=261 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[14843,14913])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=51 vec=261 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[14564,14634])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=51 vec=261 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[14843,14913])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=51 vec=261 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[14843,14913])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=52 vec=136 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[15122,15192])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=52 vec=136 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[14843,14913])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=52 vec=136 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[15122,15192])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=52 vec=136 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[14843,14913])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=52 vec=136 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[15122,15192])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=52 vec=136 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[14843,14913])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=52 vec=136 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[15122,15192])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=52 vec=136 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[14843,14913])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=52 vec=136 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[15122,15192])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=52 vec=136 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[15122,15192])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=53 vec=7 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[15401,15471])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=53 vec=7 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[15122,15192])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=53 vec=7 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[15401,15471])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=53 vec=7 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[15122,15192])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=53 vec=7 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[15401,15471])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=53 vec=7 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[15122,15192])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=53 vec=7 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[15401,15471])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=53 vec=7 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[15122,15192])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=53 vec=7 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[15401,15471])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=53 vec=7 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[15401,15471])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=54 vec=321 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[15680,15750])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=54 vec=321 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[15401,15471])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=54 vec=321 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[15680,15750])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=54 vec=321 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[15401,15471])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=54 vec=321 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[15680,15750])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=54 vec=321 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[15401,15471])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=54 vec=321 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[15680,15750])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=54 vec=321 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[15401,15471])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=54 vec=321 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[15680,15750])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=54 vec=321 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[15680,15750])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=55 vec=198 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[15959,16029])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=55 vec=198 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[15680,15750])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=55 vec=198 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[15959,16029])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=55 vec=198 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[15680,15750])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=55 vec=198 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[15959,16029])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=55 vec=198 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[15680,15750])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=55 vec=198 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[15959,16029])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=55 vec=198 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[15680,15750])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=55 vec=198 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[15959,16029])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=55 vec=198 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[15959,16029])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=56 vec=422 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[16238,16308])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=56 vec=422 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[15959,16029])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=56 vec=422 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[16238,16308])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=56 vec=422 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[15959,16029])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=56 vec=422 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[16238,16308])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=56 vec=422 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[15959,16029])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=56 vec=422 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[16238,16308])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=56 vec=422 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[15959,16029])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=56 vec=422 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[16238,16308])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=56 vec=422 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[16238,16308])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=57 vec=381 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[16517,16587])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=57 vec=381 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[16238,16308])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=57 vec=381 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[16517,16587])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=57 vec=381 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[16238,16308])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=57 vec=381 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[16517,16587])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=57 vec=381 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[16238,16308])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=57 vec=381 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[16517,16587])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=57 vec=381 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[16238,16308])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=57 vec=381 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[16517,16587])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=57 vec=381 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[16517,16587])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=58 vec=446 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[16796,16866])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=58 vec=446 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[16517,16587])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=58 vec=446 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[16796,16866])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=58 vec=446 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[16517,16587])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=58 vec=446 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[16796,16866])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=58 vec=446 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[16517,16587])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=58 vec=446 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[16796,16866])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=58 vec=446 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[16517,16587])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=58 vec=446 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[16796,16866])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=58 vec=446 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[16796,16866])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=59 vec=72 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[17075,17145])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=59 vec=72 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[16796,16866])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=59 vec=72 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[17075,17145])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=59 vec=72 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[16796,16866])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=59 vec=72 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[17075,17145])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=59 vec=72 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[16796,16866])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=59 vec=72 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[17075,17145])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=59 vec=72 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[16796,16866])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=59 vec=72 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[17075,17145])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=59 vec=72 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[17075,17145])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=60 vec=228 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[17354,17424])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=60 vec=228 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[17075,17145])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=60 vec=228 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[17354,17424])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=60 vec=228 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[17075,17145])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=60 vec=228 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[17354,17424])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=60 vec=228 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[17075,17145])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=60 vec=228 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[17354,17424])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=60 vec=228 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[17075,17145])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=60 vec=228 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[17354,17424])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=60 vec=228 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[17354,17424])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=61 vec=200 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[17633,17703])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=61 vec=200 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[17354,17424])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=61 vec=200 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[17633,17703])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=61 vec=200 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[17354,17424])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=61 vec=200 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[17633,17703])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=61 vec=200 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[17354,17424])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=61 vec=200 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[17633,17703])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=61 vec=200 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[17354,17424])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=61 vec=200 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[17633,17703])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=61 vec=200 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[17633,17703])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=62 vec=424 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[17912,17982])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=62 vec=424 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[17633,17703])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=62 vec=424 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[17912,17982])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=62 vec=424 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[17633,17703])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=62 vec=424 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[17912,17982])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=62 vec=424 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[17633,17703])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=62 vec=424 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[17912,17982])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=62 vec=424 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[17633,17703])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=62 vec=424 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[17912,17982])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=62 vec=424 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[17912,17982])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=63 vec=447 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[18191,18261])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=63 vec=447 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[17912,17982])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=63 vec=447 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[18191,18261])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=63 vec=447 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[17912,17982])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=63 vec=447 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[18191,18261])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=63 vec=447 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[17912,17982])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=63 vec=447 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[18191,18261])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=63 vec=447 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[17912,17982])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=63 vec=447 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[18191,18261])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=63 vec=447 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[18191,18261])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=64 vec=259 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[18470,18540])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=64 vec=259 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[18191,18261])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=64 vec=259 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[18470,18540])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=64 vec=259 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[18191,18261])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=64 vec=259 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[18470,18540])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=64 vec=259 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[18191,18261])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=64 vec=259 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[18470,18540])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=64 vec=259 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[18191,18261])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=64 vec=259 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[18470,18540])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=64 vec=259 reg c4 expected=0 measured=$&m"
end
echo "CHKVEC k=64 vec=259 done"
let m = mean(v(xdut.s0)[18470,18540])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=65 vec=291 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[18749,18819])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=65 vec=291 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[18470,18540])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=65 vec=291 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[18749,18819])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=65 vec=291 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[18470,18540])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=65 vec=291 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[18749,18819])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=65 vec=291 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[18470,18540])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=65 vec=291 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[18749,18819])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=65 vec=291 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[18470,18540])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=65 vec=291 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[18749,18819])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=65 vec=291 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[18749,18819])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=66 vec=195 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[19028,19098])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=66 vec=195 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[18749,18819])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=66 vec=195 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[19028,19098])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=66 vec=195 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[18749,18819])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=66 vec=195 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[19028,19098])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=66 vec=195 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[18749,18819])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=66 vec=195 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[19028,19098])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=66 vec=195 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[18749,18819])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=66 vec=195 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[19028,19098])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=66 vec=195 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[19028,19098])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=67 vec=159 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[19307,19377])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=67 vec=159 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[19028,19098])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=67 vec=159 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[19307,19377])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=67 vec=159 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[19028,19098])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=67 vec=159 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[19307,19377])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=67 vec=159 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[19028,19098])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=67 vec=159 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[19307,19377])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=67 vec=159 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[19028,19098])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=67 vec=159 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[19307,19377])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=67 vec=159 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[19307,19377])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=68 vec=323 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[19586,19656])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=68 vec=323 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[19307,19377])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=68 vec=323 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[19586,19656])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=68 vec=323 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[19307,19377])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=68 vec=323 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[19586,19656])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=68 vec=323 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[19307,19377])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=68 vec=323 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[19586,19656])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=68 vec=323 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[19307,19377])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=68 vec=323 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[19586,19656])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=68 vec=323 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[19586,19656])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=69 vec=471 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[19865,19935])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=69 vec=471 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[19586,19656])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=69 vec=471 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[19865,19935])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=69 vec=471 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[19586,19656])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=69 vec=471 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[19865,19935])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=69 vec=471 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[19586,19656])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=69 vec=471 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[19865,19935])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=69 vec=471 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[19586,19656])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=69 vec=471 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[19865,19935])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=69 vec=471 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[19865,19935])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=70 vec=405 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[20144,20214])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=70 vec=405 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[19865,19935])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=70 vec=405 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[20144,20214])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=70 vec=405 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[19865,19935])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=70 vec=405 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[20144,20214])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=70 vec=405 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[19865,19935])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=70 vec=405 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[20144,20214])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=70 vec=405 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[19865,19935])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=70 vec=405 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[20144,20214])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=70 vec=405 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[20144,20214])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=71 vec=308 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[20423,20493])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=71 vec=308 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[20144,20214])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=71 vec=308 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[20423,20493])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=71 vec=308 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[20144,20214])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=71 vec=308 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[20423,20493])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=71 vec=308 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[20144,20214])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=71 vec=308 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[20423,20493])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=71 vec=308 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[20144,20214])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=71 vec=308 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[20423,20493])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=71 vec=308 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[20423,20493])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=72 vec=29 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[20702,20772])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=72 vec=29 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[20423,20493])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=72 vec=29 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[20702,20772])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=72 vec=29 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[20423,20493])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=72 vec=29 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[20702,20772])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=72 vec=29 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[20423,20493])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=72 vec=29 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[20702,20772])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=72 vec=29 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[20423,20493])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=72 vec=29 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[20702,20772])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=72 vec=29 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[20702,20772])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=73 vec=206 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[20981,21051])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=73 vec=206 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[20702,20772])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=73 vec=206 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[20981,21051])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=73 vec=206 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[20702,20772])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=73 vec=206 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[20981,21051])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=73 vec=206 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[20702,20772])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=73 vec=206 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[20981,21051])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=73 vec=206 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[20702,20772])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=73 vec=206 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[20981,21051])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=73 vec=206 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[20981,21051])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=74 vec=255 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[21260,21330])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=74 vec=255 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[20981,21051])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=74 vec=255 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[21260,21330])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=74 vec=255 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[20981,21051])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=74 vec=255 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[21260,21330])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=74 vec=255 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[20981,21051])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=74 vec=255 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[21260,21330])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=74 vec=255 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[20981,21051])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=74 vec=255 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[21260,21330])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=74 vec=255 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[21260,21330])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=75 vec=355 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[21539,21609])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=75 vec=355 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[21260,21330])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=75 vec=355 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[21539,21609])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=75 vec=355 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[21260,21330])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=75 vec=355 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[21539,21609])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=75 vec=355 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[21260,21330])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=75 vec=355 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[21539,21609])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=75 vec=355 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[21260,21330])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=75 vec=355 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[21539,21609])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=75 vec=355 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[21539,21609])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=76 vec=38 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[21818,21888])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=76 vec=38 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[21539,21609])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=76 vec=38 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[21818,21888])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=76 vec=38 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[21539,21609])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=76 vec=38 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[21818,21888])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=76 vec=38 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[21539,21609])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=76 vec=38 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[21818,21888])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=76 vec=38 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[21539,21609])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=76 vec=38 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[21818,21888])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=76 vec=38 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[21818,21888])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=77 vec=35 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[22097,22167])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=77 vec=35 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[21818,21888])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=77 vec=35 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[22097,22167])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=77 vec=35 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[21818,21888])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=77 vec=35 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[22097,22167])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=77 vec=35 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[21818,21888])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=77 vec=35 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[22097,22167])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=77 vec=35 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[21818,21888])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=77 vec=35 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[22097,22167])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=77 vec=35 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[22097,22167])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=78 vec=499 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[22376,22446])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=78 vec=499 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[22097,22167])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=78 vec=499 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[22376,22446])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=78 vec=499 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[22097,22167])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=78 vec=499 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[22376,22446])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=78 vec=499 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[22097,22167])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=78 vec=499 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[22376,22446])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=78 vec=499 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[22097,22167])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=78 vec=499 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[22376,22446])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=78 vec=499 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[22376,22446])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=79 vec=64 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[22655,22725])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=79 vec=64 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[22376,22446])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=79 vec=64 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[22655,22725])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=79 vec=64 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[22376,22446])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=79 vec=64 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[22655,22725])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=79 vec=64 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[22376,22446])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=79 vec=64 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[22655,22725])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=79 vec=64 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[22376,22446])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=79 vec=64 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[22655,22725])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=79 vec=64 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[22655,22725])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=80 vec=138 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[22934,23004])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=80 vec=138 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[22655,22725])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=80 vec=138 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[22934,23004])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=80 vec=138 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[22655,22725])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=80 vec=138 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[22934,23004])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=80 vec=138 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[22655,22725])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=80 vec=138 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[22934,23004])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=80 vec=138 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[22655,22725])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=80 vec=138 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[22934,23004])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=80 vec=138 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[22934,23004])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=81 vec=331 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[23213,23283])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=81 vec=331 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[22934,23004])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=81 vec=331 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[23213,23283])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=81 vec=331 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[22934,23004])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=81 vec=331 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[23213,23283])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=81 vec=331 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[22934,23004])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=81 vec=331 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[23213,23283])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=81 vec=331 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[22934,23004])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=81 vec=331 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[23213,23283])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=81 vec=331 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[23213,23283])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=82 vec=104 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[23492,23562])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=82 vec=104 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[23213,23283])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=82 vec=104 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[23492,23562])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=82 vec=104 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[23213,23283])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=82 vec=104 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[23492,23562])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=82 vec=104 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[23213,23283])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=82 vec=104 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[23492,23562])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=82 vec=104 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[23213,23283])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=82 vec=104 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[23492,23562])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=82 vec=104 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[23492,23562])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=83 vec=161 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[23771,23841])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=83 vec=161 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[23492,23562])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=83 vec=161 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[23771,23841])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=83 vec=161 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[23492,23562])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=83 vec=161 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[23771,23841])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=83 vec=161 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[23492,23562])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=83 vec=161 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[23771,23841])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=83 vec=161 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[23492,23562])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=83 vec=161 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[23771,23841])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=83 vec=161 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[23771,23841])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=84 vec=214 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[24050,24120])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=84 vec=214 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[23771,23841])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=84 vec=214 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[24050,24120])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=84 vec=214 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[23771,23841])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=84 vec=214 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[24050,24120])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=84 vec=214 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[23771,23841])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=84 vec=214 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[24050,24120])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=84 vec=214 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[23771,23841])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=84 vec=214 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[24050,24120])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=84 vec=214 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[24050,24120])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=85 vec=170 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[24329,24399])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=85 vec=170 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[24050,24120])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=85 vec=170 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[24329,24399])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=85 vec=170 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[24050,24120])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=85 vec=170 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[24329,24399])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=85 vec=170 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[24050,24120])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=85 vec=170 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[24329,24399])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=85 vec=170 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[24050,24120])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=85 vec=170 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[24329,24399])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=85 vec=170 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[24329,24399])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=86 vec=391 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[24608,24678])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=86 vec=391 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[24329,24399])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=86 vec=391 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[24608,24678])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=86 vec=391 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[24329,24399])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=86 vec=391 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[24608,24678])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=86 vec=391 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[24329,24399])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=86 vec=391 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[24608,24678])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=86 vec=391 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[24329,24399])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=86 vec=391 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[24608,24678])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=86 vec=391 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[24608,24678])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=87 vec=316 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[24887,24957])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=87 vec=316 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[24608,24678])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=87 vec=316 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[24887,24957])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=87 vec=316 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[24608,24678])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=87 vec=316 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[24887,24957])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=87 vec=316 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[24608,24678])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=87 vec=316 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[24887,24957])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=87 vec=316 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[24608,24678])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=87 vec=316 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[24887,24957])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=87 vec=316 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[24887,24957])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=88 vec=363 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[25166,25236])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=88 vec=363 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[24887,24957])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=88 vec=363 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[25166,25236])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=88 vec=363 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[24887,24957])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=88 vec=363 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[25166,25236])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=88 vec=363 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[24887,24957])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=88 vec=363 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[25166,25236])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=88 vec=363 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[24887,24957])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=88 vec=363 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[25166,25236])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=88 vec=363 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[25166,25236])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=89 vec=164 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[25445,25515])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=89 vec=164 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[25166,25236])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=89 vec=164 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[25445,25515])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=89 vec=164 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[25166,25236])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=89 vec=164 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[25445,25515])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=89 vec=164 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[25166,25236])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=89 vec=164 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[25445,25515])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=89 vec=164 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[25166,25236])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=89 vec=164 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[25445,25515])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=89 vec=164 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[25445,25515])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=90 vec=344 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[25724,25794])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=90 vec=344 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[25445,25515])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=90 vec=344 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[25724,25794])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=90 vec=344 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[25445,25515])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=90 vec=344 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[25724,25794])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=90 vec=344 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[25445,25515])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=90 vec=344 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[25724,25794])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=90 vec=344 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[25445,25515])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=90 vec=344 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[25724,25794])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=90 vec=344 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[25724,25794])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=91 vec=46 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[26003,26073])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=91 vec=46 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[25724,25794])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=91 vec=46 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[26003,26073])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=91 vec=46 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[25724,25794])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=91 vec=46 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[26003,26073])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=91 vec=46 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[25724,25794])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=91 vec=46 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[26003,26073])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=91 vec=46 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[25724,25794])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=91 vec=46 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[26003,26073])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=91 vec=46 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[26003,26073])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=92 vec=15 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[26282,26352])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=92 vec=15 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[26003,26073])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=92 vec=15 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[26282,26352])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=92 vec=15 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[26003,26073])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=92 vec=15 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[26282,26352])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=92 vec=15 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[26003,26073])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=92 vec=15 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[26282,26352])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=92 vec=15 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[26003,26073])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=92 vec=15 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[26282,26352])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=92 vec=15 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[26282,26352])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=93 vec=349 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[26561,26631])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=93 vec=349 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[26282,26352])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=93 vec=349 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[26561,26631])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=93 vec=349 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[26282,26352])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=93 vec=349 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[26561,26631])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=93 vec=349 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[26282,26352])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=93 vec=349 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[26561,26631])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=93 vec=349 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[26282,26352])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=93 vec=349 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[26561,26631])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=93 vec=349 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[26561,26631])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=94 vec=162 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[26840,26910])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=94 vec=162 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[26561,26631])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=94 vec=162 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[26840,26910])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=94 vec=162 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[26561,26631])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=94 vec=162 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[26840,26910])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=94 vec=162 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[26561,26631])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=94 vec=162 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[26840,26910])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=94 vec=162 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[26561,26631])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=94 vec=162 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[26840,26910])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=94 vec=162 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[26840,26910])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=95 vec=251 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[27119,27189])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=95 vec=251 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[26840,26910])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=95 vec=251 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[27119,27189])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=95 vec=251 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[26840,26910])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=95 vec=251 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[27119,27189])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=95 vec=251 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[26840,26910])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=95 vec=251 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[27119,27189])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=95 vec=251 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[26840,26910])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=95 vec=251 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[27119,27189])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=95 vec=251 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[27119,27189])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=96 vec=425 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[27398,27468])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=96 vec=425 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[27119,27189])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=96 vec=425 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[27398,27468])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=96 vec=425 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[27119,27189])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=96 vec=425 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[27398,27468])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=96 vec=425 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[27119,27189])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=96 vec=425 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[27398,27468])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=96 vec=425 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[27119,27189])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=96 vec=425 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[27398,27468])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=96 vec=425 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[27398,27468])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=97 vec=131 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[27677,27747])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=97 vec=131 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[27398,27468])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=97 vec=131 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[27677,27747])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=97 vec=131 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[27398,27468])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=97 vec=131 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[27677,27747])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=97 vec=131 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[27398,27468])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=97 vec=131 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[27677,27747])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=97 vec=131 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[27398,27468])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=97 vec=131 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[27677,27747])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=97 vec=131 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[27677,27747])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=98 vec=503 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[27956,28026])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=98 vec=503 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[27677,27747])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=98 vec=503 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[27956,28026])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=98 vec=503 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[27677,27747])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=98 vec=503 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[27956,28026])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=98 vec=503 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[27677,27747])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=98 vec=503 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[27956,28026])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=98 vec=503 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[27677,27747])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=98 vec=503 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[27956,28026])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=98 vec=503 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[27956,28026])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=99 vec=393 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[28235,28305])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=99 vec=393 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[27956,28026])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=99 vec=393 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[28235,28305])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=99 vec=393 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[27956,28026])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=99 vec=393 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[28235,28305])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=99 vec=393 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[27956,28026])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=99 vec=393 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[28235,28305])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=99 vec=393 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[27956,28026])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=99 vec=393 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[28235,28305])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=99 vec=393 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[28235,28305])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=100 vec=209 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[28514,28584])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=100 vec=209 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[28235,28305])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=100 vec=209 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[28514,28584])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=100 vec=209 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[28235,28305])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=100 vec=209 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[28514,28584])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=100 vec=209 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[28235,28305])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=100 vec=209 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[28514,28584])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=100 vec=209 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[28235,28305])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=100 vec=209 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[28514,28584])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=100 vec=209 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[28514,28584])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=101 vec=458 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[28793,28863])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=101 vec=458 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[28514,28584])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=101 vec=458 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[28793,28863])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=101 vec=458 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[28514,28584])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=101 vec=458 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[28793,28863])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=101 vec=458 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[28514,28584])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=101 vec=458 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[28793,28863])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=101 vec=458 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[28514,28584])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=101 vec=458 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[28793,28863])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=101 vec=458 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[28793,28863])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=102 vec=247 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[29072,29142])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=102 vec=247 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[28793,28863])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=102 vec=247 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[29072,29142])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=102 vec=247 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[28793,28863])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=102 vec=247 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[29072,29142])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=102 vec=247 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[28793,28863])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=102 vec=247 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[29072,29142])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=102 vec=247 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[28793,28863])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=102 vec=247 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[29072,29142])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=102 vec=247 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[29072,29142])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=103 vec=183 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[29351,29421])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=103 vec=183 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[29072,29142])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=103 vec=183 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[29351,29421])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=103 vec=183 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[29072,29142])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=103 vec=183 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[29351,29421])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=103 vec=183 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[29072,29142])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=103 vec=183 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[29351,29421])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=103 vec=183 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[29072,29142])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=103 vec=183 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[29351,29421])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=103 vec=183 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[29351,29421])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=104 vec=497 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[29630,29700])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=104 vec=497 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[29351,29421])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=104 vec=497 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[29630,29700])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=104 vec=497 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[29351,29421])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=104 vec=497 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[29630,29700])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=104 vec=497 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[29351,29421])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=104 vec=497 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[29630,29700])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=104 vec=497 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[29351,29421])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=104 vec=497 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[29630,29700])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=104 vec=497 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[29630,29700])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=105 vec=474 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[29909,29979])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=105 vec=474 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[29630,29700])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=105 vec=474 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[29909,29979])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=105 vec=474 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[29630,29700])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=105 vec=474 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[29909,29979])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=105 vec=474 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[29630,29700])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=105 vec=474 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[29909,29979])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=105 vec=474 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[29630,29700])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=105 vec=474 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[29909,29979])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=105 vec=474 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[29909,29979])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=106 vec=343 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[30188,30258])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=106 vec=343 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[29909,29979])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=106 vec=343 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[30188,30258])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=106 vec=343 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[29909,29979])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=106 vec=343 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[30188,30258])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=106 vec=343 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[29909,29979])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=106 vec=343 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[30188,30258])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=106 vec=343 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[29909,29979])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=106 vec=343 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[30188,30258])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=106 vec=343 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[30188,30258])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=107 vec=140 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[30467,30537])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=107 vec=140 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[30188,30258])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=107 vec=140 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[30467,30537])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=107 vec=140 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[30188,30258])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=107 vec=140 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[30467,30537])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=107 vec=140 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[30188,30258])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=107 vec=140 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[30467,30537])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=107 vec=140 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[30188,30258])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=107 vec=140 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[30467,30537])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=107 vec=140 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[30467,30537])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=108 vec=266 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[30746,30816])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=108 vec=266 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[30467,30537])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=108 vec=266 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[30746,30816])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=108 vec=266 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[30467,30537])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=108 vec=266 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[30746,30816])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=108 vec=266 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[30467,30537])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=108 vec=266 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[30746,30816])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=108 vec=266 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[30467,30537])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=108 vec=266 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[30746,30816])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=108 vec=266 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[30746,30816])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=109 vec=181 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[31025,31095])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=109 vec=181 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[30746,30816])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=109 vec=181 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[31025,31095])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=109 vec=181 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[30746,30816])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=109 vec=181 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[31025,31095])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=109 vec=181 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[30746,30816])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=109 vec=181 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[31025,31095])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=109 vec=181 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[30746,30816])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=109 vec=181 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[31025,31095])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=109 vec=181 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[31025,31095])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=110 vec=492 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[31304,31374])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=110 vec=492 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[31025,31095])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=110 vec=492 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[31304,31374])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=110 vec=492 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[31025,31095])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=110 vec=492 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[31304,31374])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=110 vec=492 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[31025,31095])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=110 vec=492 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[31304,31374])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=110 vec=492 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[31025,31095])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=110 vec=492 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[31304,31374])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=110 vec=492 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[31304,31374])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=111 vec=203 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[31583,31653])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=111 vec=203 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[31304,31374])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=111 vec=203 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[31583,31653])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=111 vec=203 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[31304,31374])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=111 vec=203 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[31583,31653])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=111 vec=203 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[31304,31374])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=111 vec=203 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[31583,31653])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=111 vec=203 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[31304,31374])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=111 vec=203 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[31583,31653])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=111 vec=203 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[31583,31653])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=112 vec=150 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[31862,31932])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=112 vec=150 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[31583,31653])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=112 vec=150 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[31862,31932])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=112 vec=150 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[31583,31653])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=112 vec=150 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[31862,31932])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=112 vec=150 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[31583,31653])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=112 vec=150 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[31862,31932])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=112 vec=150 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[31583,31653])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=112 vec=150 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[31862,31932])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=112 vec=150 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[31862,31932])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=113 vec=280 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[32141,32211])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=113 vec=280 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[31862,31932])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=113 vec=280 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[32141,32211])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=113 vec=280 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[31862,31932])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=113 vec=280 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[32141,32211])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=113 vec=280 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[31862,31932])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=113 vec=280 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[32141,32211])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=113 vec=280 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[31862,31932])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=113 vec=280 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[32141,32211])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=113 vec=280 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[32141,32211])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=114 vec=201 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[32420,32490])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=114 vec=201 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[32141,32211])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=114 vec=201 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[32420,32490])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=114 vec=201 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[32141,32211])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=114 vec=201 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[32420,32490])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=114 vec=201 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[32141,32211])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=114 vec=201 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[32420,32490])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=114 vec=201 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[32141,32211])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=114 vec=201 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[32420,32490])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=114 vec=201 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[32420,32490])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=115 vec=350 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[32699,32769])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=115 vec=350 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[32420,32490])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=115 vec=350 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[32699,32769])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=115 vec=350 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[32420,32490])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=115 vec=350 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[32699,32769])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=115 vec=350 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[32420,32490])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=115 vec=350 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[32699,32769])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=115 vec=350 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[32420,32490])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=115 vec=350 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[32699,32769])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=115 vec=350 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[32699,32769])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=116 vec=33 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[32978,33048])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=116 vec=33 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[32699,32769])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=116 vec=33 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[32978,33048])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=116 vec=33 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[32699,32769])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=116 vec=33 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[32978,33048])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=116 vec=33 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[32699,32769])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=116 vec=33 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[32978,33048])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=116 vec=33 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[32699,32769])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=116 vec=33 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[32978,33048])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=116 vec=33 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[32978,33048])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=117 vec=269 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[33257,33327])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=117 vec=269 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[32978,33048])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=117 vec=269 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[33257,33327])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=117 vec=269 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[32978,33048])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=117 vec=269 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[33257,33327])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=117 vec=269 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[32978,33048])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=117 vec=269 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[33257,33327])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=117 vec=269 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[32978,33048])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=117 vec=269 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[33257,33327])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=117 vec=269 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[33257,33327])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=118 vec=111 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[33536,33606])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=118 vec=111 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[33257,33327])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=118 vec=111 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[33536,33606])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=118 vec=111 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[33257,33327])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=118 vec=111 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[33536,33606])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=118 vec=111 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[33257,33327])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=118 vec=111 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[33536,33606])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=118 vec=111 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[33257,33327])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=118 vec=111 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[33536,33606])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=118 vec=111 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[33536,33606])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=119 vec=373 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[33815,33885])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=119 vec=373 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[33536,33606])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=119 vec=373 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[33815,33885])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=119 vec=373 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[33536,33606])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=119 vec=373 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[33815,33885])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=119 vec=373 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[33536,33606])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=119 vec=373 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[33815,33885])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=119 vec=373 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[33536,33606])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=119 vec=373 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[33815,33885])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=119 vec=373 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[33815,33885])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=120 vec=330 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[34094,34164])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=120 vec=330 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[33815,33885])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=120 vec=330 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[34094,34164])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=120 vec=330 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[33815,33885])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=120 vec=330 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[34094,34164])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=120 vec=330 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[33815,33885])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=120 vec=330 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[34094,34164])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=120 vec=330 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[33815,33885])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=120 vec=330 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[34094,34164])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=120 vec=330 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[34094,34164])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=121 vec=450 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[34373,34443])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=121 vec=450 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[34094,34164])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=121 vec=450 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[34373,34443])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=121 vec=450 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[34094,34164])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=121 vec=450 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[34373,34443])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=121 vec=450 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[34094,34164])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=121 vec=450 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[34373,34443])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=121 vec=450 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[34094,34164])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=121 vec=450 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[34373,34443])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=121 vec=450 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[34373,34443])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=122 vec=108 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[34652,34722])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=122 vec=108 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[34373,34443])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=122 vec=108 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[34652,34722])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=122 vec=108 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[34373,34443])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=122 vec=108 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[34652,34722])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=122 vec=108 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[34373,34443])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=122 vec=108 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[34652,34722])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=122 vec=108 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[34373,34443])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=122 vec=108 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[34652,34722])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=122 vec=108 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[34652,34722])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=123 vec=404 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[34931,35001])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=123 vec=404 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[34652,34722])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=123 vec=404 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[34931,35001])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=123 vec=404 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[34652,34722])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=123 vec=404 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[34931,35001])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=123 vec=404 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[34652,34722])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=123 vec=404 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[34931,35001])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=123 vec=404 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[34652,34722])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=123 vec=404 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[34931,35001])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=123 vec=404 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[34931,35001])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=124 vec=208 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[35210,35280])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=124 vec=208 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[34931,35001])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=124 vec=208 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[35210,35280])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=124 vec=208 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[34931,35001])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=124 vec=208 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[35210,35280])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=124 vec=208 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[34931,35001])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=124 vec=208 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[35210,35280])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=124 vec=208 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[34931,35001])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=124 vec=208 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[35210,35280])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=124 vec=208 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[35210,35280])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=125 vec=185 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[35489,35559])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=125 vec=185 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[35210,35280])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=125 vec=185 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[35489,35559])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=125 vec=185 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[35210,35280])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=125 vec=185 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[35489,35559])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=125 vec=185 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[35210,35280])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=125 vec=185 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[35489,35559])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=125 vec=185 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[35210,35280])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=125 vec=185 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[35489,35559])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=125 vec=185 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[35489,35559])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=126 vec=428 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[35768,35838])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=126 vec=428 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[35489,35559])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=126 vec=428 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[35768,35838])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=126 vec=428 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[35489,35559])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=126 vec=428 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[35768,35838])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=126 vec=428 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[35489,35559])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=126 vec=428 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[35768,35838])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=126 vec=428 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[35489,35559])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=126 vec=428 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[35768,35838])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=126 vec=428 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[35768,35838])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=127 vec=438 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[36047,36117])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=127 vec=438 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[35768,35838])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=127 vec=438 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[36047,36117])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=127 vec=438 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[35768,35838])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=127 vec=438 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[36047,36117])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=127 vec=438 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[35768,35838])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=127 vec=438 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[36047,36117])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=127 vec=438 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[35768,35838])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=127 vec=438 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[36047,36117])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=127 vec=438 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[36047,36117])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=128 vec=423 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[36326,36396])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=128 vec=423 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[36047,36117])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=128 vec=423 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[36326,36396])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=128 vec=423 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[36047,36117])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=128 vec=423 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[36326,36396])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=128 vec=423 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[36047,36117])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=128 vec=423 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[36326,36396])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=128 vec=423 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[36047,36117])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=128 vec=423 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[36326,36396])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c1 k=128 vec=423 reg c4 expected=1 measured=$&m"
end
echo "CHKVEC k=128 vec=423 done"
echo "FUNC_RESULT confirm_handout_c1 checks=$&nchk failures=$&nfail"

.endc
.end
