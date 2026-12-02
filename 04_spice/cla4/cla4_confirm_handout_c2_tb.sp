* cla4_confirm_handout_c2_tb.sp - Step 4F registered CLA, all 512 inputs, T = 558 ps (Bhargav 2025102032)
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

VA0 a0 0 PWL(0.000000n {supply} 1.749000n {supply} 1.799000n 0 3.981000n 0 4.031000n {supply} 5.097000n {supply} 5.147000n 0 5.655000n 0 5.705000n {supply} 6.213000n {supply} 6.263000n 0 7.329000n 0 7.379000n {supply} 8.445000n {supply} 8.495000n 0 9.003000n 0 9.053000n {supply} 10.677000n {supply} 10.727000n 0 11.235000n 0 11.285000n {supply} 11.793000n {supply} 11.843000n 0 13.467000n 0 13.517000n {supply} 15.141000n {supply} 15.191000n 0 15.699000n 0 15.749000n {supply} 16.815000n {supply} 16.865000n 0 17.373000n 0 17.423000n {supply} 17.931000n {supply} 17.981000n 0 18.489000n 0 18.539000n {supply} 19.605000n {supply} 19.655000n 0 20.721000n 0 20.771000n {supply} 22.395000n {supply} 22.445000n 0 22.953000n 0 23.003000n {supply} 24.069000n {supply} 24.119000n 0 24.627000n 0 24.677000n {supply} 27.417000n {supply} 27.467000n 0 28.533000n 0 28.583000n {supply} 29.091000n {supply} 29.141000n 0 29.649000n 0 29.699000n {supply} 30.207000n {supply} 30.257000n 0 30.765000n 0 30.815000n {supply} 31.323000n {supply} 31.373000n 0 32.439000n 0 32.489000n {supply} 34.113000n {supply} 34.163000n 0 35.229000n 0 35.279000n {supply} 36.345000n {supply} 36.395000n 0 36.903000n 0 36.953000n {supply} 37.461000n {supply} 37.511000n 0 38.019000n 0 38.069000n {supply} 38.577000n {supply} 38.627000n 0 39.135000n 0 39.185000n {supply} 40.251000n {supply} 40.301000n 0 40.809000n 0 40.859000n {supply} 44.715000n {supply} 44.765000n 0 45.273000n 0 45.323000n {supply} 45.831000n {supply} 45.881000n 0 46.389000n 0 46.439000n {supply} 47.505000n {supply} 47.555000n 0 48.063000n 0 48.113000n {supply} 48.621000n {supply} 48.671000n 0 49.179000n 0 49.229000n {supply} 49.737000n {supply} 49.787000n 0 53.085000n 0 53.135000n {supply} 54.201000n {supply} 54.251000n 0 54.759000n 0 54.809000n {supply} 55.317000n {supply} 55.367000n 0 55.875000n 0 55.925000n {supply} 56.433000n {supply} 56.483000n 0 58.107000n 0 58.157000n {supply} 58.665000n {supply} 58.715000n 0 59.223000n 0 59.273000n {supply} 59.781000n {supply} 59.831000n 0 60.339000n 0 60.389000n {supply} 61.455000n {supply} 61.505000n 0 63.687000n 0 63.737000n {supply} 64.803000n {supply} 64.853000n 0 65.361000n 0 65.411000n {supply} 66.477000n {supply} 66.527000n 0 67.593000n 0 67.643000n {supply} 68.151000n {supply} 68.201000n 0 69.267000n 0 69.317000n {supply} 70.941000n {supply} 70.991000n 0 71.499000n 0 71.549000n {supply})
VA1 a1 0 PWL(0.000000n {supply} 1.191000n {supply} 1.241000n 0 2.307000n 0 2.357000n {supply} 2.865000n {supply} 2.915000n 0 5.097000n 0 5.147000n {supply} 5.655000n {supply} 5.705000n 0 6.771000n 0 6.821000n {supply} 7.887000n {supply} 7.937000n 0 8.445000n 0 8.495000n {supply} 9.003000n {supply} 9.053000n 0 10.119000n 0 10.169000n {supply} 12.351000n {supply} 12.401000n 0 12.909000n 0 12.959000n {supply} 14.583000n {supply} 14.633000n 0 15.141000n 0 15.191000n {supply} 15.699000n {supply} 15.749000n 0 16.257000n 0 16.307000n {supply} 17.931000n {supply} 17.981000n 0 19.605000n 0 19.655000n {supply} 21.279000n {supply} 21.329000n 0 22.395000n 0 22.445000n {supply} 22.953000n {supply} 23.003000n 0 24.069000n 0 24.119000n {supply} 25.185000n {supply} 25.235000n 0 27.417000n 0 27.467000n {supply} 29.649000n {supply} 29.699000n 0 31.323000n 0 31.373000n {supply} 31.881000n {supply} 31.931000n 0 32.439000n 0 32.489000n {supply} 32.997000n {supply} 33.047000n 0 33.555000n 0 33.605000n {supply} 34.671000n {supply} 34.721000n 0 36.903000n 0 36.953000n {supply} 37.461000n {supply} 37.511000n 0 39.135000n 0 39.185000n {supply} 40.251000n {supply} 40.301000n 0 41.925000n 0 41.975000n {supply} 42.483000n {supply} 42.533000n 0 43.599000n 0 43.649000n {supply} 44.157000n {supply} 44.207000n 0 44.715000n 0 44.765000n {supply} 45.831000n {supply} 45.881000n 0 46.389000n 0 46.439000n {supply} 46.947000n {supply} 46.997000n 0 47.505000n 0 47.555000n {supply} 48.621000n {supply} 48.671000n 0 49.179000n 0 49.229000n {supply} 49.737000n {supply} 49.787000n 0 50.295000n 0 50.345000n {supply} 50.853000n {supply} 50.903000n 0 52.527000n 0 52.577000n {supply} 54.759000n {supply} 54.809000n 0 55.875000n 0 55.925000n {supply} 57.549000n {supply} 57.599000n 0 59.223000n 0 59.273000n {supply} 60.897000n {supply} 60.947000n 0 61.455000n 0 61.505000n {supply} 62.571000n {supply} 62.621000n 0 65.919000n 0 65.969000n {supply} 67.593000n {supply} 67.643000n 0 68.151000n 0 68.201000n {supply} 68.709000n {supply} 68.759000n 0 70.383000n 0 70.433000n {supply} 71.499000n {supply} 71.549000n 0)
VA2 a2 0 PWL(0.000000n {supply} 0.633000n {supply} 0.683000n 0 1.191000n 0 1.241000n {supply} 2.307000n {supply} 2.357000n 0 2.865000n 0 2.915000n {supply} 3.423000n {supply} 3.473000n 0 3.981000n 0 4.031000n {supply} 4.539000n {supply} 4.589000n 0 7.329000n 0 7.379000n {supply} 8.445000n {supply} 8.495000n 0 9.561000n 0 9.611000n {supply} 10.119000n {supply} 10.169000n 0 10.677000n 0 10.727000n {supply} 11.235000n {supply} 11.285000n 0 12.909000n 0 12.959000n {supply} 14.025000n {supply} 14.075000n 0 16.815000n 0 16.865000n {supply} 17.373000n {supply} 17.423000n 0 20.721000n 0 20.771000n {supply} 22.395000n {supply} 22.445000n 0 24.069000n 0 24.119000n {supply} 24.627000n {supply} 24.677000n 0 25.743000n 0 25.793000n {supply} 26.301000n {supply} 26.351000n 0 27.417000n 0 27.467000n {supply} 30.207000n {supply} 30.257000n 0 31.881000n 0 31.931000n {supply} 34.113000n {supply} 34.163000n 0 34.671000n 0 34.721000n {supply} 35.229000n {supply} 35.279000n 0 35.787000n 0 35.837000n {supply} 36.345000n {supply} 36.395000n 0 38.019000n 0 38.069000n {supply} 39.135000n {supply} 39.185000n 0 39.693000n 0 39.743000n {supply} 40.251000n {supply} 40.301000n 0 40.809000n 0 40.859000n {supply} 41.925000n {supply} 41.975000n 0 43.599000n 0 43.649000n {supply} 47.505000n {supply} 47.555000n 0 48.621000n 0 48.671000n {supply} 50.853000n {supply} 50.903000n 0 51.411000n 0 51.461000n {supply} 51.969000n {supply} 52.019000n 0 53.085000n 0 53.135000n {supply} 54.201000n {supply} 54.251000n 0 54.759000n 0 54.809000n {supply} 56.433000n {supply} 56.483000n 0 56.991000n 0 57.041000n {supply} 59.223000n {supply} 59.273000n 0 59.781000n 0 59.831000n {supply} 60.897000n {supply} 60.947000n 0 62.013000n 0 62.063000n {supply} 62.571000n {supply} 62.621000n 0 63.687000n 0 63.737000n {supply} 64.245000n {supply} 64.295000n 0 65.361000n 0 65.411000n {supply} 65.919000n {supply} 65.969000n 0 69.825000n 0 69.875000n {supply} 70.941000n {supply} 70.991000n 0)
VA3 a3 0 PWL(0.000000n 0 1.191000n 0 1.241000n {supply} 3.423000n {supply} 3.473000n 0 3.981000n 0 4.031000n {supply} 4.539000n {supply} 4.589000n 0 6.213000n 0 6.263000n {supply} 6.771000n {supply} 6.821000n 0 7.329000n 0 7.379000n {supply} 8.445000n {supply} 8.495000n 0 10.119000n 0 10.169000n {supply} 10.677000n {supply} 10.727000n 0 11.235000n 0 11.285000n {supply} 11.793000n {supply} 11.843000n 0 12.351000n 0 12.401000n {supply} 12.909000n {supply} 12.959000n 0 13.467000n 0 13.517000n {supply} 14.583000n {supply} 14.633000n 0 15.699000n 0 15.749000n {supply} 16.257000n {supply} 16.307000n 0 17.373000n 0 17.423000n {supply} 17.931000n {supply} 17.981000n 0 18.489000n 0 18.539000n {supply} 19.047000n {supply} 19.097000n 0 21.279000n 0 21.329000n {supply} 24.069000n {supply} 24.119000n 0 25.743000n 0 25.793000n {supply} 26.301000n {supply} 26.351000n 0 26.859000n 0 26.909000n {supply} 28.533000n {supply} 28.583000n 0 29.091000n 0 29.141000n {supply} 29.649000n {supply} 29.699000n 0 30.765000n 0 30.815000n {supply} 31.323000n {supply} 31.373000n 0 31.881000n 0 31.931000n {supply} 32.439000n {supply} 32.489000n 0 34.113000n 0 34.163000n {supply} 34.671000n {supply} 34.721000n 0 35.787000n 0 35.837000n {supply} 36.345000n {supply} 36.395000n 0 36.903000n 0 36.953000n {supply} 37.461000n {supply} 37.511000n 0 39.135000n 0 39.185000n {supply} 39.693000n {supply} 39.743000n 0 40.251000n 0 40.301000n {supply} 40.809000n {supply} 40.859000n 0 41.367000n 0 41.417000n {supply} 41.925000n {supply} 41.975000n 0 43.041000n 0 43.091000n {supply} 45.273000n {supply} 45.323000n 0 45.831000n 0 45.881000n {supply} 46.389000n {supply} 46.439000n 0 47.505000n 0 47.555000n {supply} 51.411000n {supply} 51.461000n 0 53.085000n 0 53.135000n {supply} 54.201000n {supply} 54.251000n 0 54.759000n 0 54.809000n {supply} 55.317000n {supply} 55.367000n 0 57.549000n 0 57.599000n {supply} 59.223000n {supply} 59.273000n 0 60.339000n 0 60.389000n {supply} 61.455000n {supply} 61.505000n 0 63.687000n 0 63.737000n {supply} 64.803000n {supply} 64.853000n 0 65.361000n 0 65.411000n {supply} 65.919000n {supply} 65.969000n 0 66.477000n 0 66.527000n {supply} 67.035000n {supply} 67.085000n 0 67.593000n 0 67.643000n {supply} 68.151000n {supply} 68.201000n 0 69.267000n 0 69.317000n {supply} 69.825000n {supply} 69.875000n 0 70.383000n 0 70.433000n {supply} 70.941000n {supply} 70.991000n 0 71.499000n 0 71.549000n {supply})
VB0 b0 0 PWL(0.000000n 0 0.633000n 0 0.683000n {supply} 1.191000n {supply} 1.241000n 0 1.749000n 0 1.799000n {supply} 5.097000n {supply} 5.147000n 0 5.655000n 0 5.705000n {supply} 7.329000n {supply} 7.379000n 0 8.445000n 0 8.495000n {supply} 9.561000n {supply} 9.611000n 0 12.351000n 0 12.401000n {supply} 14.025000n {supply} 14.075000n 0 14.583000n 0 14.633000n {supply} 16.257000n {supply} 16.307000n 0 16.815000n 0 16.865000n {supply} 19.047000n {supply} 19.097000n 0 19.605000n 0 19.655000n {supply} 20.163000n {supply} 20.213000n 0 20.721000n 0 20.771000n {supply} 21.279000n {supply} 21.329000n 0 22.395000n 0 22.445000n {supply} 22.953000n {supply} 23.003000n 0 24.627000n 0 24.677000n {supply} 27.975000n {supply} 28.025000n 0 28.533000n 0 28.583000n {supply} 29.091000n {supply} 29.141000n 0 31.323000n 0 31.373000n {supply} 31.881000n {supply} 31.931000n 0 32.439000n 0 32.489000n {supply} 35.229000n {supply} 35.279000n 0 35.787000n 0 35.837000n {supply} 37.461000n {supply} 37.511000n 0 39.135000n 0 39.185000n {supply} 39.693000n {supply} 39.743000n 0 40.251000n 0 40.301000n {supply} 41.925000n {supply} 41.975000n 0 43.041000n 0 43.091000n {supply} 45.273000n {supply} 45.323000n 0 45.831000n 0 45.881000n {supply} 46.947000n {supply} 46.997000n 0 47.505000n 0 47.555000n {supply} 49.737000n {supply} 49.787000n 0 53.085000n 0 53.135000n {supply} 53.643000n {supply} 53.693000n 0 56.433000n 0 56.483000n {supply} 58.107000n {supply} 58.157000n 0 59.223000n 0 59.273000n {supply} 59.781000n {supply} 59.831000n 0 62.013000n 0 62.063000n {supply} 62.571000n {supply} 62.621000n 0 63.129000n 0 63.179000n {supply} 64.245000n {supply} 64.295000n 0 64.803000n 0 64.853000n {supply} 65.361000n {supply} 65.411000n 0 65.919000n 0 65.969000n {supply} 67.035000n {supply} 67.085000n 0 68.151000n 0 68.201000n {supply} 70.383000n {supply} 70.433000n 0)
VB1 b1 0 PWL(0.000000n {supply} 0.633000n {supply} 0.683000n 0 1.749000n 0 1.799000n {supply} 2.307000n {supply} 2.357000n 0 2.865000n 0 2.915000n {supply} 3.981000n {supply} 4.031000n 0 4.539000n 0 4.589000n {supply} 5.097000n {supply} 5.147000n 0 6.213000n 0 6.263000n {supply} 6.771000n {supply} 6.821000n 0 7.887000n 0 7.937000n {supply} 8.445000n {supply} 8.495000n 0 9.003000n 0 9.053000n {supply} 10.119000n {supply} 10.169000n 0 11.235000n 0 11.285000n {supply} 11.793000n {supply} 11.843000n 0 12.909000n 0 12.959000n {supply} 15.141000n {supply} 15.191000n 0 16.257000n 0 16.307000n {supply} 17.373000n {supply} 17.423000n 0 17.931000n 0 17.981000n {supply} 18.489000n {supply} 18.539000n 0 19.047000n 0 19.097000n {supply} 19.605000n {supply} 19.655000n 0 20.163000n 0 20.213000n {supply} 20.721000n {supply} 20.771000n 0 21.279000n 0 21.329000n {supply} 21.837000n {supply} 21.887000n 0 22.395000n 0 22.445000n {supply} 24.627000n {supply} 24.677000n 0 26.859000n 0 26.909000n {supply} 27.417000n {supply} 27.467000n 0 30.207000n 0 30.257000n {supply} 30.765000n {supply} 30.815000n 0 32.439000n 0 32.489000n {supply} 36.903000n {supply} 36.953000n 0 38.019000n 0 38.069000n {supply} 38.577000n {supply} 38.627000n 0 40.251000n 0 40.301000n {supply} 41.925000n {supply} 41.975000n 0 44.157000n 0 44.207000n {supply} 45.273000n {supply} 45.323000n 0 46.389000n 0 46.439000n {supply} 46.947000n {supply} 46.997000n 0 48.063000n 0 48.113000n {supply} 48.621000n {supply} 48.671000n 0 50.853000n 0 50.903000n {supply} 51.411000n {supply} 51.461000n 0 51.969000n 0 52.019000n {supply} 52.527000n {supply} 52.577000n 0 53.085000n 0 53.135000n {supply} 53.643000n {supply} 53.693000n 0 54.201000n 0 54.251000n {supply} 54.759000n {supply} 54.809000n 0 55.317000n 0 55.367000n {supply} 55.875000n {supply} 55.925000n 0 56.991000n 0 57.041000n {supply} 57.549000n {supply} 57.599000n 0 59.223000n 0 59.273000n {supply} 60.339000n {supply} 60.389000n 0 63.129000n 0 63.179000n {supply} 63.687000n {supply} 63.737000n 0 64.245000n 0 64.295000n {supply} 64.803000n {supply} 64.853000n 0 65.361000n 0 65.411000n {supply} 65.919000n {supply} 65.969000n 0 66.477000n 0 66.527000n {supply} 67.593000n {supply} 67.643000n 0 68.151000n 0 68.201000n {supply} 69.267000n {supply} 69.317000n 0 69.825000n 0 69.875000n {supply})
VB2 b2 0 PWL(0.000000n 0 1.191000n 0 1.241000n {supply} 3.981000n {supply} 4.031000n 0 4.539000n 0 4.589000n {supply} 7.329000n {supply} 7.379000n 0 8.445000n 0 8.495000n {supply} 9.003000n {supply} 9.053000n 0 9.561000n 0 9.611000n {supply} 10.677000n {supply} 10.727000n 0 12.351000n 0 12.401000n {supply} 12.909000n {supply} 12.959000n 0 16.815000n 0 16.865000n {supply} 19.605000n {supply} 19.655000n 0 20.163000n 0 20.213000n {supply} 20.721000n {supply} 20.771000n 0 21.279000n 0 21.329000n {supply} 23.511000n {supply} 23.561000n 0 24.069000n 0 24.119000n {supply} 25.185000n {supply} 25.235000n 0 27.417000n 0 27.467000n {supply} 29.091000n {supply} 29.141000n 0 30.207000n 0 30.257000n {supply} 31.881000n {supply} 31.931000n 0 32.439000n 0 32.489000n {supply} 34.113000n {supply} 34.163000n 0 35.229000n 0 35.279000n {supply} 35.787000n {supply} 35.837000n 0 36.345000n 0 36.395000n {supply} 36.903000n {supply} 36.953000n 0 37.461000n 0 37.511000n {supply} 38.019000n {supply} 38.069000n 0 39.135000n 0 39.185000n {supply} 40.809000n {supply} 40.859000n 0 43.599000n 0 43.649000n {supply} 45.273000n {supply} 45.323000n 0 46.947000n 0 46.997000n {supply} 47.505000n {supply} 47.555000n 0 48.063000n 0 48.113000n {supply} 49.179000n {supply} 49.229000n 0 49.737000n 0 49.787000n {supply} 50.853000n {supply} 50.903000n 0 51.411000n 0 51.461000n {supply} 51.969000n {supply} 52.019000n 0 53.643000n 0 53.693000n {supply} 54.201000n {supply} 54.251000n 0 54.759000n 0 54.809000n {supply} 57.549000n {supply} 57.599000n 0 59.223000n 0 59.273000n {supply} 59.781000n {supply} 59.831000n 0 60.897000n 0 60.947000n {supply} 61.455000n {supply} 61.505000n 0 62.013000n 0 62.063000n {supply} 62.571000n {supply} 62.621000n 0 64.245000n 0 64.295000n {supply} 65.361000n {supply} 65.411000n 0 65.919000n 0 65.969000n {supply} 67.035000n {supply} 67.085000n 0 69.267000n 0 69.317000n {supply} 70.383000n {supply} 70.433000n 0 70.941000n 0 70.991000n {supply})
VB3 b3 0 PWL(0.000000n {supply} 0.633000n {supply} 0.683000n 0 2.865000n 0 2.915000n {supply} 4.539000n {supply} 4.589000n 0 5.655000n 0 5.705000n {supply} 7.887000n {supply} 7.937000n 0 8.445000n 0 8.495000n {supply} 9.003000n {supply} 9.053000n 0 10.119000n 0 10.169000n {supply} 10.677000n {supply} 10.727000n 0 11.235000n 0 11.285000n {supply} 11.793000n {supply} 11.843000n 0 12.351000n 0 12.401000n {supply} 12.909000n {supply} 12.959000n 0 14.583000n 0 14.633000n {supply} 15.141000n {supply} 15.191000n 0 16.257000n 0 16.307000n {supply} 16.815000n {supply} 16.865000n 0 17.931000n 0 17.981000n {supply} 21.279000n {supply} 21.329000n 0 21.837000n 0 21.887000n {supply} 22.395000n {supply} 22.445000n 0 22.953000n 0 23.003000n {supply} 23.511000n {supply} 23.561000n 0 24.069000n 0 24.119000n {supply} 24.627000n {supply} 24.677000n 0 25.743000n 0 25.793000n {supply} 26.859000n {supply} 26.909000n 0 27.417000n 0 27.467000n {supply} 28.533000n {supply} 28.583000n 0 29.649000n 0 29.699000n {supply} 30.207000n {supply} 30.257000n 0 30.765000n 0 30.815000n {supply} 31.323000n {supply} 31.373000n 0 32.997000n 0 33.047000n {supply} 33.555000n {supply} 33.605000n 0 35.229000n 0 35.279000n {supply} 36.345000n {supply} 36.395000n 0 37.461000n 0 37.511000n {supply} 38.019000n {supply} 38.069000n 0 38.577000n 0 38.627000n {supply} 39.693000n {supply} 39.743000n 0 42.483000n 0 42.533000n {supply} 43.041000n {supply} 43.091000n 0 43.599000n 0 43.649000n {supply} 46.389000n {supply} 46.439000n 0 46.947000n 0 46.997000n {supply} 47.505000n {supply} 47.555000n 0 48.063000n 0 48.113000n {supply} 48.621000n {supply} 48.671000n 0 49.737000n 0 49.787000n {supply} 50.295000n {supply} 50.345000n 0 51.969000n 0 52.019000n {supply} 52.527000n {supply} 52.577000n 0 53.643000n 0 53.693000n {supply} 54.201000n {supply} 54.251000n 0 55.875000n 0 55.925000n {supply} 56.433000n {supply} 56.483000n 0 58.665000n 0 58.715000n {supply} 59.223000n {supply} 59.273000n 0 60.339000n 0 60.389000n {supply} 60.897000n {supply} 60.947000n 0 61.455000n 0 61.505000n {supply} 62.013000n {supply} 62.063000n 0 65.361000n 0 65.411000n {supply} 67.593000n {supply} 67.643000n 0 68.151000n 0 68.201000n {supply} 68.709000n {supply} 68.759000n 0 69.825000n 0 69.875000n {supply} 70.383000n {supply} 70.433000n 0 71.499000n 0 71.549000n {supply})
VCIN cin 0 PWL(0.000000n {supply} 2.865000n {supply} 2.915000n 0 4.539000n 0 4.589000n {supply} 5.097000n {supply} 5.147000n 0 5.655000n 0 5.705000n {supply} 6.213000n {supply} 6.263000n 0 6.771000n 0 6.821000n {supply} 7.329000n {supply} 7.379000n 0 9.003000n 0 9.053000n {supply} 9.561000n {supply} 9.611000n 0 10.119000n 0 10.169000n {supply} 11.235000n {supply} 11.285000n 0 11.793000n 0 11.843000n {supply} 14.025000n {supply} 14.075000n 0 14.583000n 0 14.633000n {supply} 15.699000n {supply} 15.749000n 0 16.815000n 0 16.865000n {supply} 21.837000n {supply} 21.887000n 0 23.511000n 0 23.561000n {supply} 24.069000n {supply} 24.119000n 0 25.185000n 0 25.235000n {supply} 28.533000n {supply} 28.583000n 0 29.649000n 0 29.699000n {supply} 32.997000n {supply} 33.047000n 0 35.787000n 0 35.837000n {supply} 36.903000n {supply} 36.953000n 0 39.135000n 0 39.185000n {supply} 40.251000n {supply} 40.301000n 0 40.809000n 0 40.859000n {supply} 41.367000n {supply} 41.417000n 0 43.041000n 0 43.091000n {supply} 43.599000n {supply} 43.649000n 0 44.157000n 0 44.207000n {supply} 45.273000n {supply} 45.323000n 0 46.389000n 0 46.439000n {supply} 46.947000n {supply} 46.997000n 0 48.063000n 0 48.113000n {supply} 50.295000n {supply} 50.345000n 0 51.411000n 0 51.461000n {supply} 52.527000n {supply} 52.577000n 0 54.201000n 0 54.251000n {supply} 54.759000n {supply} 54.809000n 0 55.317000n 0 55.367000n {supply} 55.875000n {supply} 55.925000n 0 58.665000n 0 58.715000n {supply} 60.897000n {supply} 60.947000n 0 61.455000n 0 61.505000n {supply} 62.571000n {supply} 62.621000n 0 63.129000n 0 63.179000n {supply} 65.361000n {supply} 65.411000n 0 67.035000n 0 67.085000n {supply} 68.709000n {supply} 68.759000n 0 69.825000n 0 69.875000n {supply} 70.383000n {supply} 70.433000n 0 70.941000n 0 70.991000n {supply})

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
set curplottitle="Bhargav-2025102032-Step4F-confirm_handout_c2"
write cla4_confirm_handout_c2_tb.raw
linearize
let nfail = 0
let nchk = 0
let m = mean(v(xdut.s0)[335,405])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=0 vec=423 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[614,684])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=0 vec=423 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[335,405])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=0 vec=423 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[614,684])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=0 vec=423 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[335,405])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=0 vec=423 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[614,684])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=0 vec=423 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[335,405])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=0 vec=423 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[614,684])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=0 vec=423 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[335,405])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=0 vec=423 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[614,684])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=0 vec=423 reg c4 expected=1 measured=$&m"
end
echo "CHKVEC k=0 vec=423 done"
let m = mean(v(xdut.s0)[614,684])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=1 vec=275 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[893,963])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=1 vec=275 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[614,684])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=1 vec=275 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[893,963])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=1 vec=275 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[614,684])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=1 vec=275 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[893,963])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=1 vec=275 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[614,684])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=1 vec=275 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[893,963])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=1 vec=275 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[614,684])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=1 vec=275 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[893,963])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=1 vec=275 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[893,963])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=2 vec=333 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[1172,1242])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=2 vec=333 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[893,963])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=2 vec=333 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[1172,1242])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=2 vec=333 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[893,963])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=2 vec=333 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[1172,1242])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=2 vec=333 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[893,963])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=2 vec=333 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[1172,1242])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=2 vec=333 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[893,963])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=2 vec=333 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[1172,1242])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=2 vec=333 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[1172,1242])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=3 vec=380 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[1451,1521])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=3 vec=380 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[1172,1242])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=3 vec=380 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[1451,1521])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=3 vec=380 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[1172,1242])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=3 vec=380 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[1451,1521])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=3 vec=380 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[1172,1242])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=3 vec=380 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[1451,1521])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=3 vec=380 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[1172,1242])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=3 vec=380 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[1451,1521])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=3 vec=380 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[1451,1521])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=4 vec=346 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[1730,1800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=4 vec=346 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[1451,1521])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=4 vec=346 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[1730,1800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=4 vec=346 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[1451,1521])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=4 vec=346 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[1730,1800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=4 vec=346 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[1451,1521])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=4 vec=346 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[1730,1800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=4 vec=346 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[1451,1521])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=4 vec=346 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[1730,1800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=4 vec=346 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[1730,1800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=5 vec=252 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[2009,2079])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=5 vec=252 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[1730,1800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=5 vec=252 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[2009,2079])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=5 vec=252 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[1730,1800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=5 vec=252 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[2009,2079])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=5 vec=252 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[1730,1800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=5 vec=252 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[2009,2079])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=5 vec=252 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[1730,1800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=5 vec=252 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[2009,2079])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=5 vec=252 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[2009,2079])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=6 vec=240 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[2288,2358])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=6 vec=240 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[2009,2079])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=6 vec=240 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[2288,2358])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=6 vec=240 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[2009,2079])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=6 vec=240 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[2288,2358])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=6 vec=240 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[2009,2079])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=6 vec=240 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[2288,2358])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=6 vec=240 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[2009,2079])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=6 vec=240 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[2288,2358])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=6 vec=240 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[2288,2358])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=7 vec=157 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[2567,2637])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=7 vec=157 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[2288,2358])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=7 vec=157 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[2567,2637])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=7 vec=157 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[2288,2358])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=7 vec=157 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[2567,2637])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=7 vec=157 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[2288,2358])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=7 vec=157 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[2567,2637])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=7 vec=157 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[2288,2358])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=7 vec=157 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[2567,2637])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=7 vec=157 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[2567,2637])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=8 vec=369 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[2846,2916])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=8 vec=369 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[2567,2637])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=8 vec=369 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[2846,2916])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=8 vec=369 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[2567,2637])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=8 vec=369 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[2846,2916])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=8 vec=369 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[2567,2637])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=8 vec=369 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[2846,2916])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=8 vec=369 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[2567,2637])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=8 vec=369 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[2846,2916])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=8 vec=369 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[2846,2916])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=9 vec=66 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[3125,3195])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=9 vec=66 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[2846,2916])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=9 vec=66 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[3125,3195])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=9 vec=66 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[2846,2916])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=9 vec=66 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[3125,3195])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=9 vec=66 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[2846,2916])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=9 vec=66 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[3125,3195])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=9 vec=66 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[2846,2916])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=9 vec=66 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[3125,3195])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=9 vec=66 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[3125,3195])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=10 vec=465 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[3404,3474])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=10 vec=465 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[3125,3195])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=10 vec=465 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[3404,3474])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=10 vec=465 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[3125,3195])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=10 vec=465 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[3404,3474])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=10 vec=465 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[3125,3195])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=10 vec=465 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[3404,3474])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=10 vec=465 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[3125,3195])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=10 vec=465 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[3404,3474])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=10 vec=465 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[3404,3474])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=11 vec=248 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[3683,3753])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=11 vec=248 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[3404,3474])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=11 vec=248 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[3683,3753])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=11 vec=248 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[3404,3474])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=11 vec=248 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[3683,3753])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=11 vec=248 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[3404,3474])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=11 vec=248 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[3683,3753])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=11 vec=248 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[3404,3474])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=11 vec=248 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[3683,3753])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=11 vec=248 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[3683,3753])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=12 vec=466 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[3962,4032])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=12 vec=466 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[3683,3753])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=12 vec=466 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[3962,4032])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=12 vec=466 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[3683,3753])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=12 vec=466 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[3962,4032])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=12 vec=466 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[3683,3753])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=12 vec=466 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[3962,4032])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=12 vec=466 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[3683,3753])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=12 vec=466 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[3962,4032])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=12 vec=466 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[3962,4032])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=13 vec=143 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[4241,4311])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=13 vec=143 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[3962,4032])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=13 vec=143 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[4241,4311])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=13 vec=143 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[3962,4032])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=13 vec=143 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[4241,4311])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=13 vec=143 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[3962,4032])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=13 vec=143 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[4241,4311])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=13 vec=143 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[3962,4032])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=13 vec=143 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[4241,4311])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=13 vec=143 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[4241,4311])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=14 vec=45 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[4520,4590])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=14 vec=45 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[4241,4311])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=14 vec=45 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[4520,4590])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=14 vec=45 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[4241,4311])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=14 vec=45 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[4520,4590])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=14 vec=45 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[4241,4311])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=14 vec=45 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[4520,4590])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=14 vec=45 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[4241,4311])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=14 vec=45 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[4520,4590])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=14 vec=45 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[4520,4590])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=15 vec=210 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[4799,4869])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=15 vec=210 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[4520,4590])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=15 vec=210 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[4799,4869])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=15 vec=210 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[4520,4590])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=15 vec=210 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[4799,4869])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=15 vec=210 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[4520,4590])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=15 vec=210 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[4799,4869])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=15 vec=210 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[4520,4590])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=15 vec=210 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[4799,4869])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=15 vec=210 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[4799,4869])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=16 vec=305 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[5078,5148])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=16 vec=305 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[4799,4869])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=16 vec=305 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[5078,5148])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=16 vec=305 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[4799,4869])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=16 vec=305 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[5078,5148])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=16 vec=305 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[4799,4869])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=16 vec=305 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[5078,5148])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=16 vec=305 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[4799,4869])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=16 vec=305 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[5078,5148])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=16 vec=305 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[5078,5148])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=17 vec=101 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[5357,5427])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=17 vec=101 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[5078,5148])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=17 vec=101 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[5357,5427])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=17 vec=101 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[5078,5148])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=17 vec=101 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[5357,5427])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=17 vec=101 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[5078,5148])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=17 vec=101 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[5357,5427])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=17 vec=101 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[5078,5148])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=17 vec=101 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[5357,5427])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=17 vec=101 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[5357,5427])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=18 vec=459 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[5636,5706])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=18 vec=459 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[5357,5427])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=18 vec=459 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[5636,5706])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=18 vec=459 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[5357,5427])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=18 vec=459 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[5636,5706])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=18 vec=459 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[5357,5427])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=18 vec=459 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[5636,5706])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=18 vec=459 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[5357,5427])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=18 vec=459 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[5636,5706])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=18 vec=459 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[5636,5706])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=19 vec=262 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[5915,5985])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=19 vec=262 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[5636,5706])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=19 vec=262 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[5915,5985])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=19 vec=262 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[5636,5706])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=19 vec=262 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[5915,5985])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=19 vec=262 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[5636,5706])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=19 vec=262 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[5915,5985])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=19 vec=262 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[5636,5706])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=19 vec=262 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[5915,5985])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=19 vec=262 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[5915,5985])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=20 vec=171 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[6194,6264])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=20 vec=171 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[5915,5985])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=20 vec=171 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[6194,6264])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=20 vec=171 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[5915,5985])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=20 vec=171 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[6194,6264])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=20 vec=171 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[5915,5985])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=20 vec=171 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[6194,6264])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=20 vec=171 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[5915,5985])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=20 vec=171 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[6194,6264])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=20 vec=171 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[6194,6264])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=21 vec=258 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[6473,6543])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=21 vec=258 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[6194,6264])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=21 vec=258 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[6473,6543])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=21 vec=258 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[6194,6264])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=21 vec=258 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[6473,6543])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=21 vec=258 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[6194,6264])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=21 vec=258 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[6473,6543])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=21 vec=258 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[6194,6264])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=21 vec=258 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[6473,6543])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=21 vec=258 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[6473,6543])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=22 vec=472 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[6752,6822])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=22 vec=472 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[6473,6543])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=22 vec=472 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[6752,6822])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=22 vec=472 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[6473,6543])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=22 vec=472 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[6752,6822])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=22 vec=472 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[6473,6543])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=22 vec=472 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[6752,6822])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=22 vec=472 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[6473,6543])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=22 vec=472 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[6752,6822])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=22 vec=472 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[6752,6822])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=23 vec=310 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[7031,7101])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=23 vec=310 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[6752,6822])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=23 vec=310 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[7031,7101])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=23 vec=310 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[6752,6822])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=23 vec=310 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[7031,7101])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=23 vec=310 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[6752,6822])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=23 vec=310 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[7031,7101])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=23 vec=310 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[6752,6822])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=23 vec=310 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[7031,7101])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=23 vec=310 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[7031,7101])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=24 vec=319 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[7310,7380])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=24 vec=319 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[7031,7101])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=24 vec=319 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[7310,7380])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=24 vec=319 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[7031,7101])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=24 vec=319 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[7310,7380])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=24 vec=319 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[7031,7101])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=24 vec=319 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[7310,7380])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=24 vec=319 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[7031,7101])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=24 vec=319 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[7310,7380])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=24 vec=319 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[7310,7380])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=25 vec=43 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[7589,7659])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=25 vec=43 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[7310,7380])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=25 vec=43 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[7589,7659])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=25 vec=43 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[7310,7380])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=25 vec=43 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[7589,7659])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=25 vec=43 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[7310,7380])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=25 vec=43 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[7589,7659])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=25 vec=43 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[7310,7380])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=25 vec=43 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[7589,7659])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=25 vec=43 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[7589,7659])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=26 vec=433 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[7868,7938])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=26 vec=433 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[7589,7659])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=26 vec=433 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[7868,7938])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=26 vec=433 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[7589,7659])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=26 vec=433 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[7868,7938])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=26 vec=433 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[7589,7659])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=26 vec=433 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[7868,7938])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=26 vec=433 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[7589,7659])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=26 vec=433 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[7868,7938])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=26 vec=433 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[7868,7938])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=27 vec=274 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[8147,8217])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=27 vec=274 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[7868,7938])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=27 vec=274 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[8147,8217])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=27 vec=274 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[7868,7938])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=27 vec=274 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[8147,8217])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=27 vec=274 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[7868,7938])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=27 vec=274 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[8147,8217])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=27 vec=274 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[7868,7938])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=27 vec=274 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[8147,8217])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=27 vec=274 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[8147,8217])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=28 vec=25 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[8426,8496])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=28 vec=25 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[8147,8217])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=28 vec=25 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[8426,8496])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=28 vec=25 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[8147,8217])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=28 vec=25 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[8426,8496])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=28 vec=25 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[8147,8217])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=28 vec=25 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[8426,8496])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=28 vec=25 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[8147,8217])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=28 vec=25 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[8426,8496])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=28 vec=25 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[8426,8496])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=29 vec=163 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[8705,8775])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=29 vec=163 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[8426,8496])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=29 vec=163 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[8705,8775])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=29 vec=163 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[8426,8496])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=29 vec=163 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[8705,8775])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=29 vec=163 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[8426,8496])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=29 vec=163 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[8705,8775])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=29 vec=163 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[8426,8496])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=29 vec=163 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[8705,8775])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=29 vec=163 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[8705,8775])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=30 vec=374 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[8984,9054])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=30 vec=374 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[8705,8775])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=30 vec=374 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[8984,9054])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=30 vec=374 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[8705,8775])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=30 vec=374 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[8984,9054])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=30 vec=374 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[8705,8775])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=30 vec=374 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[8984,9054])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=30 vec=374 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[8705,8775])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=30 vec=374 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[8984,9054])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=30 vec=374 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[8984,9054])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=31 vec=347 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[9263,9333])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=31 vec=347 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[8984,9054])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=31 vec=347 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[9263,9333])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=31 vec=347 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[8984,9054])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=31 vec=347 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[9263,9333])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=31 vec=347 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[8984,9054])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=31 vec=347 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[9263,9333])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=31 vec=347 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[8984,9054])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=31 vec=347 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[9263,9333])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=31 vec=347 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[9263,9333])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=32 vec=496 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[9542,9612])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=32 vec=496 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[9263,9333])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=32 vec=496 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[9542,9612])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=32 vec=496 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[9263,9333])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=32 vec=496 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[9542,9612])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=32 vec=496 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[9263,9333])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=32 vec=496 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[9542,9612])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=32 vec=496 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[9263,9333])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=32 vec=496 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[9542,9612])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=32 vec=496 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[9542,9612])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=33 vec=473 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[9821,9891])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=33 vec=473 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[9542,9612])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=33 vec=473 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[9821,9891])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=33 vec=473 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[9542,9612])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=33 vec=473 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[9821,9891])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=33 vec=473 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[9542,9612])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=33 vec=473 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[9821,9891])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=33 vec=473 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[9542,9612])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=33 vec=473 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[9821,9891])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=33 vec=473 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[9821,9891])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=34 vec=481 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[10100,10170])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=34 vec=481 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[9821,9891])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=34 vec=481 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[10100,10170])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=34 vec=481 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[9821,9891])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=34 vec=481 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[10100,10170])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=34 vec=481 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[9821,9891])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=34 vec=481 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[10100,10170])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=34 vec=481 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[9821,9891])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=34 vec=481 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[10100,10170])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=34 vec=481 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[10100,10170])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=35 vec=402 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[10379,10449])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=35 vec=402 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[10100,10170])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=35 vec=402 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[10379,10449])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=35 vec=402 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[10100,10170])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=35 vec=402 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[10379,10449])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=35 vec=402 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[10100,10170])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=35 vec=402 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[10379,10449])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=35 vec=402 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[10100,10170])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=35 vec=402 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[10379,10449])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=35 vec=402 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[10379,10449])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=36 vec=482 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[10658,10728])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=36 vec=482 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[10379,10449])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=36 vec=482 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[10658,10728])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=36 vec=482 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[10379,10449])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=36 vec=482 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[10658,10728])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=36 vec=482 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[10379,10449])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=36 vec=482 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[10658,10728])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=36 vec=482 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[10379,10449])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=36 vec=482 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[10658,10728])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=36 vec=482 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[10658,10728])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=37 vec=407 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[10937,11007])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=37 vec=407 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[10658,10728])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=37 vec=407 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[10937,11007])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=37 vec=407 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[10658,10728])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=37 vec=407 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[10937,11007])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=37 vec=407 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[10658,10728])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=37 vec=407 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[10937,11007])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=37 vec=407 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[10658,10728])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=37 vec=407 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[10937,11007])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=37 vec=407 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[10937,11007])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=38 vec=365 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[11216,11286])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=38 vec=365 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[10937,11007])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=38 vec=365 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[11216,11286])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=38 vec=365 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[10937,11007])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=38 vec=365 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[11216,11286])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=38 vec=365 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[10937,11007])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=38 vec=365 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[11216,11286])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=38 vec=365 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[10937,11007])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=38 vec=365 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[11216,11286])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=38 vec=365 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[11216,11286])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=39 vec=205 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[11495,11565])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=39 vec=205 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[11216,11286])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=39 vec=205 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[11495,11565])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=39 vec=205 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[11216,11286])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=39 vec=205 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[11495,11565])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=39 vec=205 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[11216,11286])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=39 vec=205 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[11495,11565])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=39 vec=205 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[11216,11286])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=39 vec=205 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[11495,11565])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=39 vec=205 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[11495,11565])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=40 vec=122 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[11774,11844])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=40 vec=122 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[11495,11565])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=40 vec=122 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[11774,11844])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=40 vec=122 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[11495,11565])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=40 vec=122 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[11774,11844])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=40 vec=122 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[11495,11565])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=40 vec=122 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[11774,11844])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=40 vec=122 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[11495,11565])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=40 vec=122 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[11774,11844])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=40 vec=122 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[11774,11844])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=41 vec=233 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[12053,12123])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=41 vec=233 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[11774,11844])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=41 vec=233 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[12053,12123])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=41 vec=233 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[11774,11844])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=41 vec=233 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[12053,12123])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=41 vec=233 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[11774,11844])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=41 vec=233 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[12053,12123])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=41 vec=233 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[11774,11844])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=41 vec=233 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[12053,12123])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=41 vec=233 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[12053,12123])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=42 vec=297 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[12332,12402])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=42 vec=297 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[12053,12123])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=42 vec=297 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[12332,12402])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=42 vec=297 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[12053,12123])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=42 vec=297 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[12332,12402])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=42 vec=297 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[12053,12123])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=42 vec=297 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[12332,12402])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=42 vec=297 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[12053,12123])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=42 vec=297 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[12332,12402])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=42 vec=297 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[12332,12402])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=43 vec=230 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[12611,12681])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=43 vec=230 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[12332,12402])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=43 vec=230 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[12611,12681])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=43 vec=230 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[12332,12402])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=43 vec=230 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[12611,12681])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=43 vec=230 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[12332,12402])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=43 vec=230 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[12611,12681])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=43 vec=230 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[12332,12402])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=43 vec=230 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[12611,12681])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=43 vec=230 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[12611,12681])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=44 vec=83 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[12890,12960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=44 vec=83 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[12611,12681])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=44 vec=83 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[12890,12960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=44 vec=83 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[12611,12681])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=44 vec=83 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[12890,12960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=44 vec=83 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[12611,12681])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=44 vec=83 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[12890,12960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=44 vec=83 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[12611,12681])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=44 vec=83 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[12890,12960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=44 vec=83 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[12890,12960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=45 vec=273 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[13169,13239])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=45 vec=273 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[12890,12960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=45 vec=273 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[13169,13239])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=45 vec=273 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[12890,12960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=45 vec=273 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[13169,13239])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=45 vec=273 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[12890,12960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=45 vec=273 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[13169,13239])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=45 vec=273 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[12890,12960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=45 vec=273 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[13169,13239])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=45 vec=273 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[13169,13239])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=46 vec=413 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[13448,13518])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=46 vec=413 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[13169,13239])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=46 vec=413 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[13448,13518])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=46 vec=413 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[13169,13239])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=46 vec=413 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[13448,13518])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=46 vec=413 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[13169,13239])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=46 vec=413 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[13448,13518])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=46 vec=413 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[13169,13239])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=46 vec=413 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[13448,13518])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=46 vec=413 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[13448,13518])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=47 vec=401 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[13727,13797])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=47 vec=401 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[13448,13518])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=47 vec=401 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[13727,13797])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=47 vec=401 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[13448,13518])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=47 vec=401 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[13727,13797])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=47 vec=401 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[13448,13518])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=47 vec=401 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[13727,13797])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=47 vec=401 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[13448,13518])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=47 vec=401 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[13727,13797])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=47 vec=401 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[13727,13797])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=48 vec=313 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[14006,14076])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=48 vec=313 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[13727,13797])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=48 vec=313 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[14006,14076])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=48 vec=313 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[13727,13797])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=48 vec=313 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[14006,14076])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=48 vec=313 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[13727,13797])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=48 vec=313 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[14006,14076])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=48 vec=313 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[13727,13797])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=48 vec=313 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[14006,14076])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=48 vec=313 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[14006,14076])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=49 vec=478 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[14285,14355])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=49 vec=478 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[14006,14076])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=49 vec=478 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[14285,14355])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=49 vec=478 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[14006,14076])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=49 vec=478 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[14285,14355])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=49 vec=478 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[14006,14076])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=49 vec=478 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[14285,14355])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=49 vec=478 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[14006,14076])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=49 vec=478 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[14285,14355])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=49 vec=478 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[14285,14355])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=50 vec=462 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[14564,14634])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=50 vec=462 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[14285,14355])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=50 vec=462 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[14564,14634])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=50 vec=462 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[14285,14355])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=50 vec=462 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[14564,14634])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=50 vec=462 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[14285,14355])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=50 vec=462 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[14564,14634])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=50 vec=462 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[14285,14355])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=50 vec=462 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[14564,14634])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=50 vec=462 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[14564,14634])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=51 vec=87 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[14843,14913])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=51 vec=87 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[14564,14634])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=51 vec=87 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[14843,14913])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=51 vec=87 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[14564,14634])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=51 vec=87 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[14843,14913])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=51 vec=87 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[14564,14634])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=51 vec=87 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[14843,14913])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=51 vec=87 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[14564,14634])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=51 vec=87 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[14843,14913])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=51 vec=87 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[14843,14913])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=52 vec=14 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[15122,15192])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=52 vec=14 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[14843,14913])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=52 vec=14 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[15122,15192])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=52 vec=14 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[14843,14913])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=52 vec=14 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[15122,15192])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=52 vec=14 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[14843,14913])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=52 vec=14 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[15122,15192])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=52 vec=14 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[14843,14913])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=52 vec=14 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[15122,15192])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=52 vec=14 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[15122,15192])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=53 vec=389 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[15401,15471])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=53 vec=389 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[15122,15192])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=53 vec=389 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[15401,15471])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=53 vec=389 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[15122,15192])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=53 vec=389 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[15401,15471])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=53 vec=389 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[15122,15192])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=53 vec=389 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[15401,15471])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=53 vec=389 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[15122,15192])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=53 vec=389 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[15401,15471])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=53 vec=389 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[15401,15471])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=54 vec=352 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[15680,15750])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=54 vec=352 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[15401,15471])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=54 vec=352 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[15680,15750])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=54 vec=352 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[15401,15471])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=54 vec=352 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[15680,15750])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=54 vec=352 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[15401,15471])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=54 vec=352 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[15680,15750])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=54 vec=352 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[15401,15471])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=54 vec=352 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[15680,15750])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=54 vec=352 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[15680,15750])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=55 vec=457 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[15959,16029])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=55 vec=457 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[15680,15750])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=55 vec=457 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[15959,16029])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=55 vec=457 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[15680,15750])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=55 vec=457 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[15959,16029])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=55 vec=457 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[15680,15750])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=55 vec=457 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[15959,16029])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=55 vec=457 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[15680,15750])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=55 vec=457 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[15959,16029])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=55 vec=457 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[15959,16029])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=56 vec=338 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[16238,16308])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=56 vec=338 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[15959,16029])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=56 vec=338 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[16238,16308])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=56 vec=338 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[15959,16029])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=56 vec=338 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[16238,16308])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=56 vec=338 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[15959,16029])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=56 vec=338 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[16238,16308])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=56 vec=338 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[15959,16029])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=56 vec=338 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[16238,16308])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=56 vec=338 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[16238,16308])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=57 vec=268 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[16517,16587])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=57 vec=268 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[16238,16308])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=57 vec=268 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[16517,16587])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=57 vec=268 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[16238,16308])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=57 vec=268 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[16517,16587])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=57 vec=268 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[16238,16308])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=57 vec=268 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[16517,16587])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=57 vec=268 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[16238,16308])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=57 vec=268 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[16517,16587])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=57 vec=268 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[16517,16587])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=58 vec=375 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[16796,16866])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=58 vec=375 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[16517,16587])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=58 vec=375 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[16796,16866])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=58 vec=375 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[16517,16587])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=58 vec=375 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[16796,16866])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=58 vec=375 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[16517,16587])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=58 vec=375 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[16796,16866])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=58 vec=375 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[16517,16587])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=58 vec=375 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[16796,16866])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=58 vec=375 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[16796,16866])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=59 vec=245 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[17075,17145])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=59 vec=245 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[16796,16866])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=59 vec=245 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[17075,17145])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=59 vec=245 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[16796,16866])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=59 vec=245 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[17075,17145])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=59 vec=245 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[16796,16866])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=59 vec=245 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[17075,17145])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=59 vec=245 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[16796,16866])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=59 vec=245 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[17075,17145])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=59 vec=245 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[17075,17145])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=60 vec=119 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[17354,17424])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=60 vec=119 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[17075,17145])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=60 vec=119 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[17354,17424])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=60 vec=119 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[17075,17145])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=60 vec=119 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[17354,17424])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=60 vec=119 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[17075,17145])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=60 vec=119 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[17354,17424])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=60 vec=119 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[17075,17145])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=60 vec=119 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[17354,17424])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=60 vec=119 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[17354,17424])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=61 vec=58 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[17633,17703])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=61 vec=58 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[17354,17424])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=61 vec=58 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[17633,17703])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=61 vec=58 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[17354,17424])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=61 vec=58 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[17633,17703])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=61 vec=58 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[17354,17424])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=61 vec=58 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[17633,17703])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=61 vec=58 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[17354,17424])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=61 vec=58 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[17633,17703])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=61 vec=58 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[17633,17703])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=62 vec=52 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[17912,17982])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=62 vec=52 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[17633,17703])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=62 vec=52 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[17912,17982])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=62 vec=52 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[17633,17703])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=62 vec=52 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[17912,17982])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=62 vec=52 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[17633,17703])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=62 vec=52 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[17912,17982])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=62 vec=52 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[17633,17703])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=62 vec=52 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[17912,17982])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=62 vec=52 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[17912,17982])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=63 vec=225 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[18191,18261])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=63 vec=225 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[17912,17982])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=63 vec=225 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[18191,18261])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=63 vec=225 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[17912,17982])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=63 vec=225 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[18191,18261])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=63 vec=225 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[17912,17982])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=63 vec=225 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[18191,18261])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=63 vec=225 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[17912,17982])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=63 vec=225 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[18191,18261])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=63 vec=225 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[18191,18261])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=64 vec=445 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[18470,18540])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=64 vec=445 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[18191,18261])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=64 vec=445 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[18470,18540])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=64 vec=445 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[18191,18261])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=64 vec=445 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[18470,18540])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=64 vec=445 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[18191,18261])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=64 vec=445 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[18470,18540])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=64 vec=445 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[18191,18261])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=64 vec=445 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[18470,18540])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=64 vec=445 reg c4 expected=1 measured=$&m"
end
echo "CHKVEC k=64 vec=445 done"
let m = mean(v(xdut.s0)[18470,18540])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=65 vec=368 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[18749,18819])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=65 vec=368 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[18470,18540])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=65 vec=368 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[18749,18819])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=65 vec=368 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[18470,18540])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=65 vec=368 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[18749,18819])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=65 vec=368 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[18470,18540])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=65 vec=368 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[18749,18819])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=65 vec=368 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[18470,18540])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=65 vec=368 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[18749,18819])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=65 vec=368 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[18749,18819])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=66 vec=27 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[19028,19098])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=66 vec=27 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[18749,18819])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=66 vec=27 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[19028,19098])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=66 vec=27 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[18749,18819])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=66 vec=27 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[19028,19098])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=66 vec=27 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[18749,18819])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=66 vec=27 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[19028,19098])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=66 vec=27 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[18749,18819])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=66 vec=27 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[19028,19098])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=66 vec=27 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[19028,19098])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=67 vec=192 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[19307,19377])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=67 vec=192 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[19028,19098])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=67 vec=192 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[19307,19377])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=67 vec=192 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[19028,19098])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=67 vec=192 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[19307,19377])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=67 vec=192 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[19028,19098])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=67 vec=192 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[19307,19377])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=67 vec=192 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[19028,19098])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=67 vec=192 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[19307,19377])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=67 vec=192 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[19307,19377])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=68 vec=37 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[19586,19656])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=68 vec=37 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[19307,19377])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=68 vec=37 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[19586,19656])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=68 vec=37 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[19307,19377])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=68 vec=37 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[19586,19656])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=68 vec=37 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[19307,19377])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=68 vec=37 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[19586,19656])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=68 vec=37 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[19307,19377])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=68 vec=37 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[19586,19656])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=68 vec=37 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[19586,19656])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=69 vec=132 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[19865,19935])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=69 vec=132 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[19586,19656])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=69 vec=132 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[19865,19935])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=69 vec=132 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[19586,19656])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=69 vec=132 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[19865,19935])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=69 vec=132 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[19586,19656])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=69 vec=132 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[19865,19935])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=69 vec=132 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[19586,19656])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=69 vec=132 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[19865,19935])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=69 vec=132 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[19865,19935])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=70 vec=475 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[20144,20214])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=70 vec=475 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[19865,19935])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=70 vec=475 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[20144,20214])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=70 vec=475 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[19865,19935])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=70 vec=475 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[20144,20214])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=70 vec=475 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[19865,19935])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=70 vec=475 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[20144,20214])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=70 vec=475 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[19865,19935])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=70 vec=475 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[20144,20214])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=70 vec=475 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[20144,20214])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=71 vec=327 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[20423,20493])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=71 vec=327 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[20144,20214])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=71 vec=327 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[20423,20493])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=71 vec=327 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[20144,20214])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=71 vec=327 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[20423,20493])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=71 vec=327 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[20144,20214])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=71 vec=327 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[20423,20493])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=71 vec=327 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[20144,20214])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=71 vec=327 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[20423,20493])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=71 vec=327 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[20423,20493])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=72 vec=120 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[20702,20772])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=72 vec=120 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[20423,20493])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=72 vec=120 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[20702,20772])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=72 vec=120 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[20423,20493])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=72 vec=120 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[20702,20772])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=72 vec=120 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[20423,20493])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=72 vec=120 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[20702,20772])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=72 vec=120 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[20423,20493])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=72 vec=120 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[20702,20772])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=72 vec=120 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[20702,20772])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=73 vec=309 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[20981,21051])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=73 vec=309 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[20702,20772])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=73 vec=309 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[20981,21051])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=73 vec=309 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[20702,20772])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=73 vec=309 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[20981,21051])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=73 vec=309 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[20702,20772])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=73 vec=309 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[20981,21051])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=73 vec=309 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[20702,20772])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=73 vec=309 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[20981,21051])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=73 vec=309 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[20981,21051])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=74 vec=61 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[21260,21330])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=74 vec=61 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[20981,21051])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=74 vec=61 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[21260,21330])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=74 vec=61 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[20981,21051])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=74 vec=61 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[21260,21330])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=74 vec=61 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[20981,21051])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=74 vec=61 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[21260,21330])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=74 vec=61 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[20981,21051])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=74 vec=61 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[21260,21330])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=74 vec=61 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[21260,21330])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=75 vec=3 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[21539,21609])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=75 vec=3 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[21260,21330])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=75 vec=3 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[21539,21609])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=75 vec=3 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[21260,21330])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=75 vec=3 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[21539,21609])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=75 vec=3 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[21260,21330])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=75 vec=3 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[21539,21609])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=75 vec=3 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[21260,21330])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=75 vec=3 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[21539,21609])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=75 vec=3 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[21539,21609])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=76 vec=129 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[21818,21888])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=76 vec=129 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[21539,21609])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=76 vec=129 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[21818,21888])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=76 vec=129 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[21539,21609])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=76 vec=129 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[21818,21888])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=76 vec=129 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[21539,21609])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=76 vec=129 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[21818,21888])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=76 vec=129 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[21539,21609])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=76 vec=129 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[21818,21888])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=76 vec=129 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[21818,21888])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=77 vec=281 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[22097,22167])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=77 vec=281 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[21818,21888])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=77 vec=281 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[22097,22167])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=77 vec=281 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[21818,21888])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=77 vec=281 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[22097,22167])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=77 vec=281 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[21818,21888])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=77 vec=281 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[22097,22167])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=77 vec=281 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[21818,21888])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=77 vec=281 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[22097,22167])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=77 vec=281 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[22097,22167])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=78 vec=223 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[22376,22446])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=78 vec=223 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[22097,22167])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=78 vec=223 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[22376,22446])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=78 vec=223 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[22097,22167])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=78 vec=223 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[22376,22446])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=78 vec=223 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[22097,22167])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=78 vec=223 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[22376,22446])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=78 vec=223 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[22097,22167])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=78 vec=223 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[22376,22446])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=78 vec=223 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[22376,22446])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=79 vec=509 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[22655,22725])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=79 vec=509 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[22376,22446])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=79 vec=509 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[22655,22725])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=79 vec=509 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[22376,22446])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=79 vec=509 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[22655,22725])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=79 vec=509 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[22376,22446])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=79 vec=509 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[22655,22725])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=79 vec=509 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[22376,22446])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=79 vec=509 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[22655,22725])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=79 vec=509 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[22655,22725])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=80 vec=510 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[22934,23004])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=80 vec=510 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[22655,22725])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=80 vec=510 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[22934,23004])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=80 vec=510 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[22655,22725])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=80 vec=510 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[22934,23004])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=80 vec=510 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[22655,22725])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=80 vec=510 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[22934,23004])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=80 vec=510 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[22655,22725])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=80 vec=510 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[22934,23004])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=80 vec=510 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[22934,23004])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=81 vec=135 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[23213,23283])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=81 vec=135 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[22934,23004])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=81 vec=135 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[23213,23283])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=81 vec=135 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[22934,23004])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=81 vec=135 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[23213,23283])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=81 vec=135 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[22934,23004])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=81 vec=135 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[23213,23283])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=81 vec=135 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[22934,23004])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=81 vec=135 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[23213,23283])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=81 vec=135 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[23213,23283])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=82 vec=156 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[23492,23562])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=82 vec=156 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[23213,23283])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=82 vec=156 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[23492,23562])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=82 vec=156 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[23213,23283])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=82 vec=156 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[23492,23562])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=82 vec=156 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[23213,23283])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=82 vec=156 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[23492,23562])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=82 vec=156 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[23213,23283])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=82 vec=156 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[23492,23562])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=82 vec=156 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[23492,23562])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=83 vec=311 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[23771,23841])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=83 vec=311 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[23492,23562])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=83 vec=311 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[23771,23841])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=83 vec=311 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[23492,23562])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=83 vec=311 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[23771,23841])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=83 vec=311 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[23492,23562])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=83 vec=311 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[23771,23841])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=83 vec=311 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[23492,23562])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=83 vec=311 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[23771,23841])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=83 vec=311 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[23771,23841])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=84 vec=197 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[24050,24120])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=84 vec=197 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[23771,23841])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=84 vec=197 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[24050,24120])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=84 vec=197 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[23771,23841])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=84 vec=197 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[24050,24120])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=84 vec=197 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[23771,23841])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=84 vec=197 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[24050,24120])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=84 vec=197 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[23771,23841])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=84 vec=197 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[24050,24120])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=84 vec=197 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[24050,24120])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=85 vec=26 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[24329,24399])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=85 vec=26 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[24050,24120])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=85 vec=26 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[24329,24399])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=85 vec=26 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[24050,24120])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=85 vec=26 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[24329,24399])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=85 vec=26 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[24050,24120])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=85 vec=26 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[24329,24399])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=85 vec=26 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[24050,24120])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=85 vec=26 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[24329,24399])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=85 vec=26 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[24329,24399])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=86 vec=507 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[24608,24678])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=86 vec=507 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[24329,24399])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=86 vec=507 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[24608,24678])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=86 vec=507 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[24329,24399])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=86 vec=507 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[24608,24678])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=86 vec=507 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[24329,24399])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=86 vec=507 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[24608,24678])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=86 vec=507 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[24329,24399])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=86 vec=507 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[24608,24678])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=86 vec=507 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[24608,24678])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=87 vec=348 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[24887,24957])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=87 vec=348 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[24608,24678])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=87 vec=348 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[24887,24957])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=87 vec=348 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[24608,24678])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=87 vec=348 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[24887,24957])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=87 vec=348 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[24608,24678])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=87 vec=348 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[24887,24957])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=87 vec=348 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[24608,24678])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=87 vec=348 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[24887,24957])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=87 vec=348 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[24887,24957])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=88 vec=287 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[25166,25236])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=88 vec=287 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[24887,24957])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=88 vec=287 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[25166,25236])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=88 vec=287 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[24887,24957])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=88 vec=287 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[25166,25236])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=88 vec=287 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[24887,24957])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=88 vec=287 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[25166,25236])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=88 vec=287 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[24887,24957])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=88 vec=287 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[25166,25236])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=88 vec=287 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[25166,25236])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=89 vec=460 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[25445,25515])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=89 vec=460 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[25166,25236])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=89 vec=460 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[25445,25515])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=89 vec=460 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[25166,25236])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=89 vec=460 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[25445,25515])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=89 vec=460 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[25166,25236])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=89 vec=460 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[25445,25515])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=89 vec=460 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[25166,25236])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=89 vec=460 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[25445,25515])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=89 vec=460 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[25445,25515])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=90 vec=78 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[25724,25794])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=90 vec=78 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[25445,25515])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=90 vec=78 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[25724,25794])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=90 vec=78 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[25445,25515])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=90 vec=78 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[25724,25794])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=90 vec=78 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[25445,25515])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=90 vec=78 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[25724,25794])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=90 vec=78 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[25445,25515])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=90 vec=78 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[25724,25794])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=90 vec=78 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[25724,25794])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=91 vec=40 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[26003,26073])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=91 vec=40 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[25724,25794])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=91 vec=40 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[26003,26073])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=91 vec=40 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[25724,25794])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=91 vec=40 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[26003,26073])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=91 vec=40 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[25724,25794])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=91 vec=40 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[26003,26073])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=91 vec=40 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[25724,25794])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=91 vec=40 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[26003,26073])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=91 vec=40 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[26003,26073])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=92 vec=324 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[26282,26352])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=92 vec=324 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[26003,26073])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=92 vec=324 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[26282,26352])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=92 vec=324 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[26003,26073])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=92 vec=324 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[26282,26352])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=92 vec=324 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[26003,26073])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=92 vec=324 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[26282,26352])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=92 vec=324 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[26003,26073])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=92 vec=324 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[26282,26352])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=92 vec=324 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[26282,26352])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=93 vec=416 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[26561,26631])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=93 vec=416 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[26282,26352])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=93 vec=416 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[26561,26631])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=93 vec=416 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[26282,26352])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=93 vec=416 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[26561,26631])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=93 vec=416 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[26282,26352])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=93 vec=416 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[26561,26631])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=93 vec=416 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[26282,26352])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=93 vec=416 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[26561,26631])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=93 vec=416 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[26561,26631])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=94 vec=2 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[26840,26910])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=94 vec=2 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[26561,26631])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=94 vec=2 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[26840,26910])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=94 vec=2 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[26561,26631])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=94 vec=2 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[26840,26910])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=94 vec=2 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[26561,26631])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=94 vec=2 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[26840,26910])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=94 vec=2 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[26561,26631])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=94 vec=2 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[26840,26910])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=94 vec=2 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[26840,26910])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=95 vec=63 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[27119,27189])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=95 vec=63 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[26840,26910])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=95 vec=63 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[27119,27189])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=95 vec=63 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[26840,26910])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=95 vec=63 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[27119,27189])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=95 vec=63 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[26840,26910])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=95 vec=63 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[27119,27189])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=95 vec=63 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[26840,26910])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=95 vec=63 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[27119,27189])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=95 vec=63 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[27119,27189])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=96 vec=207 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[27398,27468])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=96 vec=207 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[27119,27189])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=96 vec=207 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[27398,27468])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=96 vec=207 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[27119,27189])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=96 vec=207 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[27398,27468])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=96 vec=207 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[27119,27189])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=96 vec=207 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[27398,27468])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=96 vec=207 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[27119,27189])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=96 vec=207 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[27398,27468])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=96 vec=207 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[27398,27468])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=97 vec=290 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[27677,27747])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=97 vec=290 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[27398,27468])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=97 vec=290 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[27677,27747])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=97 vec=290 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[27398,27468])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=97 vec=290 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[27677,27747])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=97 vec=290 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[27398,27468])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=97 vec=290 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[27677,27747])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=97 vec=290 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[27398,27468])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=97 vec=290 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[27677,27747])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=97 vec=290 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[27677,27747])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=98 vec=77 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[27956,28026])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=98 vec=77 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[27677,27747])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=98 vec=77 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[27956,28026])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=98 vec=77 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[27677,27747])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=98 vec=77 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[27956,28026])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=98 vec=77 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[27677,27747])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=98 vec=77 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[27956,28026])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=98 vec=77 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[27677,27747])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=98 vec=77 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[27956,28026])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=98 vec=77 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[27956,28026])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=99 vec=356 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[28235,28305])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=99 vec=356 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[27956,28026])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=99 vec=356 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[28235,28305])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=99 vec=356 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[27956,28026])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=99 vec=356 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[28235,28305])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=99 vec=356 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[27956,28026])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=99 vec=356 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[28235,28305])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=99 vec=356 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[27956,28026])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=99 vec=356 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[28235,28305])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=99 vec=356 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[28235,28305])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=100 vec=199 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[28514,28584])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=100 vec=199 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[28235,28305])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=100 vec=199 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[28514,28584])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=100 vec=199 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[28235,28305])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=100 vec=199 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[28514,28584])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=100 vec=199 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[28235,28305])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=100 vec=199 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[28514,28584])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=100 vec=199 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[28235,28305])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=100 vec=199 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[28514,28584])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=100 vec=199 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[28514,28584])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=101 vec=82 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[28793,28863])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=101 vec=82 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[28514,28584])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=101 vec=82 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[28793,28863])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=101 vec=82 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[28514,28584])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=101 vec=82 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[28793,28863])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=101 vec=82 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[28514,28584])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=101 vec=82 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[28793,28863])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=101 vec=82 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[28514,28584])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=101 vec=82 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[28793,28863])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=101 vec=82 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[28793,28863])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=102 vec=118 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[29072,29142])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=102 vec=118 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[28793,28863])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=102 vec=118 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[29072,29142])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=102 vec=118 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[28793,28863])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=102 vec=118 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[29072,29142])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=102 vec=118 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[28793,28863])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=102 vec=118 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[29072,29142])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=102 vec=118 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[28793,28863])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=102 vec=118 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[29072,29142])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=102 vec=118 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[29072,29142])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=103 vec=28 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[29351,29421])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=103 vec=28 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[29072,29142])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=103 vec=28 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[29351,29421])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=103 vec=28 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[29072,29142])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=103 vec=28 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[29351,29421])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=103 vec=28 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[29072,29142])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=103 vec=28 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[29351,29421])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=103 vec=28 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[29072,29142])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=103 vec=28 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[29351,29421])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=103 vec=28 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[29351,29421])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=104 vec=13 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[29630,29700])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=104 vec=13 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[29351,29421])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=104 vec=13 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[29630,29700])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=104 vec=13 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[29351,29421])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=104 vec=13 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[29630,29700])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=104 vec=13 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[29351,29421])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=104 vec=13 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[29630,29700])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=104 vec=13 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[29351,29421])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=104 vec=13 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[29630,29700])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=104 vec=13 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[29630,29700])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=105 vec=396 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[29909,29979])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=105 vec=396 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[29630,29700])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=105 vec=396 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[29909,29979])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=105 vec=396 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[29630,29700])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=105 vec=396 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[29909,29979])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=105 vec=396 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[29630,29700])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=105 vec=396 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[29909,29979])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=105 vec=396 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[29630,29700])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=105 vec=396 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[29909,29979])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=105 vec=396 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[29909,29979])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=106 vec=371 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[30188,30258])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=106 vec=371 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[29909,29979])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=106 vec=371 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[30188,30258])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=106 vec=371 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[29909,29979])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=106 vec=371 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[30188,30258])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=106 vec=371 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[29909,29979])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=106 vec=371 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[30188,30258])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=106 vec=371 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[29909,29979])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=106 vec=371 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[30188,30258])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=106 vec=371 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[30188,30258])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=107 vec=294 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[30467,30537])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=107 vec=294 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[30188,30258])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=107 vec=294 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[30467,30537])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=107 vec=294 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[30188,30258])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=107 vec=294 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[30467,30537])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=107 vec=294 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[30188,30258])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=107 vec=294 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[30467,30537])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=107 vec=294 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[30188,30258])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=107 vec=294 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[30467,30537])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=107 vec=294 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[30467,30537])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=108 vec=399 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[30746,30816])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=108 vec=399 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[30467,30537])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=108 vec=399 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[30746,30816])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=108 vec=399 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[30467,30537])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=108 vec=399 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[30746,30816])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=108 vec=399 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[30467,30537])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=108 vec=399 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[30746,30816])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=108 vec=399 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[30467,30537])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=108 vec=399 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[30746,30816])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=108 vec=399 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[30746,30816])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=109 vec=73 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[31025,31095])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=109 vec=73 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[30746,30816])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=109 vec=73 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[31025,31095])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=109 vec=73 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[30746,30816])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=109 vec=73 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[31025,31095])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=109 vec=73 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[30746,30816])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=109 vec=73 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[31025,31095])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=109 vec=73 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[30746,30816])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=109 vec=73 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[31025,31095])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=109 vec=73 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[31025,31095])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=110 vec=386 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[31304,31374])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=110 vec=386 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[31025,31095])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=110 vec=386 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[31304,31374])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=110 vec=386 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[31025,31095])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=110 vec=386 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[31304,31374])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=110 vec=386 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[31025,31095])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=110 vec=386 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[31304,31374])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=110 vec=386 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[31025,31095])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=110 vec=386 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[31304,31374])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=110 vec=386 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[31304,31374])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=111 vec=342 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[31583,31653])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=111 vec=342 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[31304,31374])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=111 vec=342 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[31583,31653])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=111 vec=342 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[31304,31374])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=111 vec=342 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[31583,31653])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=111 vec=342 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[31304,31374])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=111 vec=342 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[31583,31653])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=111 vec=342 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[31304,31374])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=111 vec=342 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[31583,31653])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=111 vec=342 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[31583,31653])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=112 vec=0 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[31862,31932])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=112 vec=0 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[31583,31653])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=112 vec=0 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[31862,31932])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=112 vec=0 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[31583,31653])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=112 vec=0 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[31862,31932])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=112 vec=0 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[31583,31653])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=112 vec=0 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[31862,31932])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=112 vec=0 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[31583,31653])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=112 vec=0 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[31862,31932])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=112 vec=0 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[31862,31932])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=113 vec=304 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[32141,32211])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=113 vec=304 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[31862,31932])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=113 vec=304 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[32141,32211])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=113 vec=304 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[31862,31932])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=113 vec=304 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[32141,32211])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=113 vec=304 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[31862,31932])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=113 vec=304 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[32141,32211])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=113 vec=304 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[31862,31932])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=113 vec=304 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[32141,32211])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=113 vec=304 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[32141,32211])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=114 vec=285 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[32420,32490])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=114 vec=285 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[32141,32211])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=114 vec=285 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[32420,32490])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=114 vec=285 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[32141,32211])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=114 vec=285 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[32420,32490])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=114 vec=285 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[32141,32211])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=114 vec=285 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[32420,32490])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=114 vec=285 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[32141,32211])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=114 vec=285 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[32420,32490])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=114 vec=285 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[32420,32490])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=115 vec=361 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[32699,32769])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=115 vec=361 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[32420,32490])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=115 vec=361 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[32699,32769])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=115 vec=361 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[32420,32490])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=115 vec=361 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[32699,32769])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=115 vec=361 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[32420,32490])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=115 vec=361 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[32699,32769])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=115 vec=361 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[32420,32490])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=115 vec=361 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[32699,32769])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=115 vec=361 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[32699,32769])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=116 vec=336 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[32978,33048])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=116 vec=336 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[32699,32769])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=116 vec=336 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[32978,33048])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=116 vec=336 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[32699,32769])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=116 vec=336 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[32978,33048])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=116 vec=336 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[32699,32769])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=116 vec=336 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[32978,33048])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=116 vec=336 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[32699,32769])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=116 vec=336 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[32978,33048])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=116 vec=336 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[32978,33048])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=117 vec=173 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[33257,33327])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=117 vec=173 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[32978,33048])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=117 vec=173 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[33257,33327])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=117 vec=173 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[32978,33048])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=117 vec=173 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[33257,33327])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=117 vec=173 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[32978,33048])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=117 vec=173 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[33257,33327])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=117 vec=173 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[32978,33048])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=117 vec=173 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[33257,33327])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=117 vec=173 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[33257,33327])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=118 vec=211 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[33536,33606])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=118 vec=211 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[33257,33327])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=118 vec=211 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[33536,33606])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=118 vec=211 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[33257,33327])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=118 vec=211 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[33536,33606])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=118 vec=211 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[33257,33327])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=118 vec=211 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[33536,33606])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=118 vec=211 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[33257,33327])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=118 vec=211 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[33536,33606])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=118 vec=211 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[33536,33606])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=119 vec=250 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[33815,33885])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=119 vec=250 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[33536,33606])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=119 vec=250 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[33815,33885])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=119 vec=250 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[33536,33606])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=119 vec=250 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[33815,33885])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=119 vec=250 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[33536,33606])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=119 vec=250 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[33815,33885])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=119 vec=250 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[33536,33606])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=119 vec=250 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[33815,33885])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=119 vec=250 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[33815,33885])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=120 vec=418 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[34094,34164])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=120 vec=418 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[33815,33885])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=120 vec=418 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[34094,34164])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=120 vec=418 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[33815,33885])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=120 vec=418 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[34094,34164])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=120 vec=418 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[33815,33885])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=120 vec=418 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[34094,34164])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=120 vec=418 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[33815,33885])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=120 vec=418 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[34094,34164])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=120 vec=418 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[34094,34164])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=121 vec=265 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[34373,34443])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=121 vec=265 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[34094,34164])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=121 vec=265 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[34373,34443])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=121 vec=265 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[34094,34164])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=121 vec=265 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[34373,34443])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=121 vec=265 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[34094,34164])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=121 vec=265 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[34373,34443])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=121 vec=265 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[34094,34164])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=121 vec=265 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[34373,34443])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=121 vec=265 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[34373,34443])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=122 vec=434 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[34652,34722])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=122 vec=434 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[34373,34443])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=122 vec=434 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[34652,34722])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=122 vec=434 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[34373,34443])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=122 vec=434 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[34652,34722])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=122 vec=434 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[34373,34443])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=122 vec=434 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[34652,34722])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=122 vec=434 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[34373,34443])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=122 vec=434 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[34652,34722])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=122 vec=434 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[34652,34722])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=123 vec=48 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[34931,35001])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=123 vec=48 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[34652,34722])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=123 vec=48 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[34931,35001])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=123 vec=48 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[34652,34722])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=123 vec=48 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[34931,35001])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=123 vec=48 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[34652,34722])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=123 vec=48 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[34931,35001])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=123 vec=48 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[34652,34722])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=123 vec=48 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[34931,35001])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=123 vec=48 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[34931,35001])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=124 vec=89 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[35210,35280])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=124 vec=89 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[34931,35001])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=124 vec=89 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[35210,35280])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=124 vec=89 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[34931,35001])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=124 vec=89 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[35210,35280])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=124 vec=89 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[34931,35001])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=124 vec=89 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[35210,35280])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=124 vec=89 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[34931,35001])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=124 vec=89 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[35210,35280])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=124 vec=89 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[35210,35280])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=125 vec=501 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[35489,35559])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=125 vec=501 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[35210,35280])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=125 vec=501 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[35489,35559])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=125 vec=501 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[35210,35280])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=125 vec=501 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[35489,35559])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=125 vec=501 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[35210,35280])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=125 vec=501 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[35489,35559])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=125 vec=501 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[35210,35280])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=125 vec=501 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[35489,35559])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=125 vec=501 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[35489,35559])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=126 vec=47 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[35768,35838])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=126 vec=47 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[35489,35559])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=126 vec=47 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[35768,35838])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=126 vec=47 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[35489,35559])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=126 vec=47 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[35768,35838])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=126 vec=47 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[35489,35559])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=126 vec=47 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[35768,35838])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=126 vec=47 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[35489,35559])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=126 vec=47 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[35768,35838])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=126 vec=47 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[35768,35838])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=127 vec=354 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[36047,36117])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=127 vec=354 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[35768,35838])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=127 vec=354 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[36047,36117])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=127 vec=354 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[35768,35838])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=127 vec=354 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[36047,36117])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=127 vec=354 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[35768,35838])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=127 vec=354 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[36047,36117])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=127 vec=354 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[35768,35838])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=127 vec=354 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[36047,36117])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=127 vec=354 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[36047,36117])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=128 vec=489 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[36326,36396])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=128 vec=489 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[36047,36117])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=128 vec=489 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[36326,36396])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=128 vec=489 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[36047,36117])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=128 vec=489 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[36326,36396])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=128 vec=489 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[36047,36117])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=128 vec=489 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[36326,36396])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=128 vec=489 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[36047,36117])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=128 vec=489 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[36326,36396])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c2 k=128 vec=489 reg c4 expected=1 measured=$&m"
end
echo "CHKVEC k=128 vec=489 done"
echo "FUNC_RESULT confirm_handout_c2 checks=$&nchk failures=$&nfail"

.endc
.end
