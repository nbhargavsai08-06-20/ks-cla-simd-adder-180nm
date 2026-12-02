* cla4_confirm_handout_c3_tb.sp - Step 4F registered CLA, all 512 inputs, T = 558 ps (Bhargav 2025102032)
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

VA0 a0 0 PWL(0.000000n {supply} 1.191000n {supply} 1.241000n 0 1.749000n 0 1.799000n {supply} 3.423000n {supply} 3.473000n 0 5.655000n 0 5.705000n {supply} 6.771000n {supply} 6.821000n 0 7.329000n 0 7.379000n {supply} 7.887000n {supply} 7.937000n 0 9.561000n 0 9.611000n {supply} 10.677000n {supply} 10.727000n 0 11.793000n 0 11.843000n {supply} 12.909000n {supply} 12.959000n 0 15.141000n 0 15.191000n {supply} 15.699000n {supply} 15.749000n 0 16.257000n 0 16.307000n {supply} 16.815000n {supply} 16.865000n 0 17.373000n 0 17.423000n {supply} 19.047000n {supply} 19.097000n 0 20.163000n 0 20.213000n {supply} 20.721000n {supply} 20.771000n 0 21.279000n 0 21.329000n {supply} 21.837000n {supply} 21.887000n 0 24.627000n 0 24.677000n {supply} 25.185000n {supply} 25.235000n 0 25.743000n 0 25.793000n {supply} 26.301000n {supply} 26.351000n 0 28.533000n 0 28.583000n {supply} 30.207000n {supply} 30.257000n 0 30.765000n 0 30.815000n {supply} 31.881000n {supply} 31.931000n 0 33.555000n 0 33.605000n {supply} 34.671000n {supply} 34.721000n 0 35.229000n 0 35.279000n {supply} 35.787000n {supply} 35.837000n 0 36.903000n 0 36.953000n {supply} 38.019000n {supply} 38.069000n 0 40.251000n 0 40.301000n {supply} 40.809000n {supply} 40.859000n 0 41.925000n 0 41.975000n {supply} 42.483000n {supply} 42.533000n 0 43.599000n 0 43.649000n {supply} 45.273000n {supply} 45.323000n 0 46.947000n 0 46.997000n {supply} 47.505000n {supply} 47.555000n 0 48.621000n 0 48.671000n {supply} 49.179000n {supply} 49.229000n 0 50.295000n 0 50.345000n {supply} 51.969000n {supply} 52.019000n 0 52.527000n 0 52.577000n {supply} 53.643000n {supply} 53.693000n 0 54.759000n 0 54.809000n {supply} 55.875000n {supply} 55.925000n 0 57.549000n 0 57.599000n {supply} 59.223000n {supply} 59.273000n 0 59.781000n 0 59.831000n {supply} 60.339000n {supply} 60.389000n 0 62.013000n 0 62.063000n {supply} 62.571000n {supply} 62.621000n 0 63.129000n 0 63.179000n {supply} 63.687000n {supply} 63.737000n 0 68.151000n 0 68.201000n {supply} 69.267000n {supply} 69.317000n 0 69.825000n 0 69.875000n {supply} 70.941000n {supply} 70.991000n 0 71.499000n 0 71.549000n {supply})
VA1 a1 0 PWL(0.000000n 0 1.191000n 0 1.241000n {supply} 1.749000n {supply} 1.799000n 0 2.307000n 0 2.357000n {supply} 2.865000n {supply} 2.915000n 0 3.423000n 0 3.473000n {supply} 4.539000n {supply} 4.589000n 0 5.655000n 0 5.705000n {supply} 6.213000n {supply} 6.263000n 0 6.771000n 0 6.821000n {supply} 7.329000n {supply} 7.379000n 0 7.887000n 0 7.937000n {supply} 8.445000n {supply} 8.495000n 0 9.561000n 0 9.611000n {supply} 11.235000n {supply} 11.285000n 0 13.467000n 0 13.517000n {supply} 14.025000n {supply} 14.075000n 0 14.583000n 0 14.633000n {supply} 15.141000n {supply} 15.191000n 0 16.815000n 0 16.865000n {supply} 17.373000n {supply} 17.423000n 0 19.605000n 0 19.655000n {supply} 20.163000n {supply} 20.213000n 0 21.279000n 0 21.329000n {supply} 21.837000n {supply} 21.887000n 0 23.511000n 0 23.561000n {supply} 24.069000n {supply} 24.119000n 0 24.627000n 0 24.677000n {supply} 25.185000n {supply} 25.235000n 0 25.743000n 0 25.793000n {supply} 27.975000n {supply} 28.025000n 0 30.765000n 0 30.815000n {supply} 31.881000n {supply} 31.931000n 0 32.439000n 0 32.489000n {supply} 35.787000n {supply} 35.837000n 0 36.345000n 0 36.395000n {supply} 36.903000n {supply} 36.953000n 0 37.461000n 0 37.511000n {supply} 40.251000n {supply} 40.301000n 0 40.809000n 0 40.859000n {supply} 41.367000n {supply} 41.417000n 0 44.157000n 0 44.207000n {supply} 45.273000n {supply} 45.323000n 0 45.831000n 0 45.881000n {supply} 46.389000n {supply} 46.439000n 0 46.947000n 0 46.997000n {supply} 48.621000n {supply} 48.671000n 0 49.179000n 0 49.229000n {supply} 49.737000n {supply} 49.787000n 0 51.969000n 0 52.019000n {supply} 53.085000n {supply} 53.135000n 0 54.201000n 0 54.251000n {supply} 54.759000n {supply} 54.809000n 0 55.317000n 0 55.367000n {supply} 56.991000n {supply} 57.041000n 0 57.549000n 0 57.599000n {supply} 58.107000n {supply} 58.157000n 0 59.223000n 0 59.273000n {supply} 60.339000n {supply} 60.389000n 0 60.897000n 0 60.947000n {supply} 62.013000n {supply} 62.063000n 0 64.803000n 0 64.853000n {supply} 67.035000n {supply} 67.085000n 0 68.151000n 0 68.201000n {supply} 69.267000n {supply} 69.317000n 0 69.825000n 0 69.875000n {supply} 71.499000n {supply} 71.549000n 0)
VA2 a2 0 PWL(0.000000n 0 0.633000n 0 0.683000n {supply} 2.307000n {supply} 2.357000n 0 2.865000n 0 2.915000n {supply} 3.981000n {supply} 4.031000n 0 5.097000n 0 5.147000n {supply} 5.655000n {supply} 5.705000n 0 6.213000n 0 6.263000n {supply} 7.887000n {supply} 7.937000n 0 9.003000n 0 9.053000n {supply} 11.235000n {supply} 11.285000n 0 11.793000n 0 11.843000n {supply} 12.351000n {supply} 12.401000n 0 14.025000n 0 14.075000n {supply} 15.141000n {supply} 15.191000n 0 16.257000n 0 16.307000n {supply} 16.815000n {supply} 16.865000n 0 19.605000n 0 19.655000n {supply} 20.163000n {supply} 20.213000n 0 20.721000n 0 20.771000n {supply} 21.279000n {supply} 21.329000n 0 21.837000n 0 21.887000n {supply} 22.953000n {supply} 23.003000n 0 23.511000n 0 23.561000n {supply} 24.069000n {supply} 24.119000n 0 24.627000n 0 24.677000n {supply} 25.743000n {supply} 25.793000n 0 26.859000n 0 26.909000n {supply} 27.417000n {supply} 27.467000n 0 27.975000n 0 28.025000n {supply} 29.091000n {supply} 29.141000n 0 30.765000n 0 30.815000n {supply} 32.439000n {supply} 32.489000n 0 32.997000n 0 33.047000n {supply} 34.113000n {supply} 34.163000n 0 35.229000n 0 35.279000n {supply} 35.787000n {supply} 35.837000n 0 36.345000n 0 36.395000n {supply} 40.251000n {supply} 40.301000n 0 41.925000n 0 41.975000n {supply} 42.483000n {supply} 42.533000n 0 43.041000n 0 43.091000n {supply} 43.599000n {supply} 43.649000n 0 44.715000n 0 44.765000n {supply} 50.853000n {supply} 50.903000n 0 51.411000n 0 51.461000n {supply} 51.969000n {supply} 52.019000n 0 52.527000n 0 52.577000n {supply} 53.085000n {supply} 53.135000n 0 54.201000n 0 54.251000n {supply} 55.317000n {supply} 55.367000n 0 55.875000n 0 55.925000n {supply} 56.433000n {supply} 56.483000n 0 56.991000n 0 57.041000n {supply} 57.549000n {supply} 57.599000n 0 58.107000n 0 58.157000n {supply} 58.665000n {supply} 58.715000n 0 59.781000n 0 59.831000n {supply} 60.339000n {supply} 60.389000n 0 60.897000n 0 60.947000n {supply} 61.455000n {supply} 61.505000n 0 62.013000n 0 62.063000n {supply} 63.129000n {supply} 63.179000n 0 63.687000n 0 63.737000n {supply} 64.245000n {supply} 64.295000n 0 65.919000n 0 65.969000n {supply} 67.593000n {supply} 67.643000n 0 68.151000n 0 68.201000n {supply} 69.825000n {supply} 69.875000n 0 70.383000n 0 70.433000n {supply} 70.941000n {supply} 70.991000n 0 71.499000n 0 71.549000n {supply})
VA3 a3 0 PWL(0.000000n {supply} 0.633000n {supply} 0.683000n 0 2.307000n 0 2.357000n {supply} 2.865000n {supply} 2.915000n 0 3.423000n 0 3.473000n {supply} 3.981000n {supply} 4.031000n 0 4.539000n 0 4.589000n {supply} 5.097000n {supply} 5.147000n 0 6.771000n 0 6.821000n {supply} 9.003000n {supply} 9.053000n 0 11.235000n 0 11.285000n {supply} 12.909000n {supply} 12.959000n 0 14.583000n 0 14.633000n {supply} 15.141000n {supply} 15.191000n 0 15.699000n 0 15.749000n {supply} 20.163000n {supply} 20.213000n 0 21.837000n 0 21.887000n {supply} 23.511000n {supply} 23.561000n 0 25.185000n 0 25.235000n {supply} 26.301000n {supply} 26.351000n 0 27.975000n 0 28.025000n {supply} 28.533000n {supply} 28.583000n 0 29.649000n 0 29.699000n {supply} 32.439000n {supply} 32.489000n 0 33.555000n 0 33.605000n {supply} 35.787000n {supply} 35.837000n 0 36.903000n 0 36.953000n {supply} 37.461000n {supply} 37.511000n 0 38.577000n 0 38.627000n {supply} 41.367000n {supply} 41.417000n 0 43.041000n 0 43.091000n {supply} 43.599000n {supply} 43.649000n 0 45.273000n 0 45.323000n {supply} 50.295000n {supply} 50.345000n 0 50.853000n 0 50.903000n {supply} 51.411000n {supply} 51.461000n 0 51.969000n 0 52.019000n {supply} 52.527000n {supply} 52.577000n 0 54.201000n 0 54.251000n {supply} 54.759000n {supply} 54.809000n 0 56.433000n 0 56.483000n {supply} 56.991000n {supply} 57.041000n 0 58.107000n 0 58.157000n {supply} 59.223000n {supply} 59.273000n 0 59.781000n 0 59.831000n {supply} 60.897000n {supply} 60.947000n 0 64.803000n 0 64.853000n {supply} 65.361000n {supply} 65.411000n 0 66.477000n 0 66.527000n {supply} 67.035000n {supply} 67.085000n 0 67.593000n 0 67.643000n {supply} 68.151000n {supply} 68.201000n 0 69.267000n 0 69.317000n {supply} 70.941000n {supply} 70.991000n 0)
VB0 b0 0 PWL(0.000000n 0 2.307000n 0 2.357000n {supply} 2.865000n {supply} 2.915000n 0 3.981000n 0 4.031000n {supply} 6.771000n {supply} 6.821000n 0 7.329000n 0 7.379000n {supply} 7.887000n {supply} 7.937000n 0 9.003000n 0 9.053000n {supply} 10.119000n {supply} 10.169000n 0 12.909000n 0 12.959000n {supply} 13.467000n {supply} 13.517000n 0 14.025000n 0 14.075000n {supply} 14.583000n {supply} 14.633000n 0 16.257000n 0 16.307000n {supply} 19.047000n {supply} 19.097000n 0 20.721000n 0 20.771000n {supply} 21.279000n {supply} 21.329000n 0 21.837000n 0 21.887000n {supply} 22.395000n {supply} 22.445000n 0 22.953000n 0 23.003000n {supply} 23.511000n {supply} 23.561000n 0 24.069000n 0 24.119000n {supply} 27.975000n {supply} 28.025000n 0 30.765000n 0 30.815000n {supply} 32.439000n {supply} 32.489000n 0 32.997000n 0 33.047000n {supply} 33.555000n {supply} 33.605000n 0 34.113000n 0 34.163000n {supply} 34.671000n {supply} 34.721000n 0 35.229000n 0 35.279000n {supply} 35.787000n {supply} 35.837000n 0 36.903000n 0 36.953000n {supply} 37.461000n {supply} 37.511000n 0 38.019000n 0 38.069000n {supply} 39.135000n {supply} 39.185000n 0 41.367000n 0 41.417000n {supply} 42.483000n {supply} 42.533000n 0 43.041000n 0 43.091000n {supply} 44.157000n {supply} 44.207000n 0 45.273000n 0 45.323000n {supply} 46.389000n {supply} 46.439000n 0 46.947000n 0 46.997000n {supply} 47.505000n {supply} 47.555000n 0 48.063000n 0 48.113000n {supply} 50.295000n {supply} 50.345000n 0 50.853000n 0 50.903000n {supply} 52.527000n {supply} 52.577000n 0 54.759000n 0 54.809000n {supply} 58.107000n {supply} 58.157000n 0 58.665000n 0 58.715000n {supply} 60.339000n {supply} 60.389000n 0 60.897000n 0 60.947000n {supply} 61.455000n {supply} 61.505000n 0 62.013000n 0 62.063000n {supply} 62.571000n {supply} 62.621000n 0 63.129000n 0 63.179000n {supply} 63.687000n {supply} 63.737000n 0 64.803000n 0 64.853000n {supply} 68.709000n {supply} 68.759000n 0 69.825000n 0 69.875000n {supply})
VB1 b1 0 PWL(0.000000n {supply} 1.191000n {supply} 1.241000n 0 2.865000n 0 2.915000n {supply} 3.423000n {supply} 3.473000n 0 3.981000n 0 4.031000n {supply} 4.539000n {supply} 4.589000n 0 5.097000n 0 5.147000n {supply} 6.213000n {supply} 6.263000n 0 6.771000n 0 6.821000n {supply} 7.887000n {supply} 7.937000n 0 10.119000n 0 10.169000n {supply} 11.235000n {supply} 11.285000n 0 11.793000n 0 11.843000n {supply} 12.351000n {supply} 12.401000n 0 12.909000n 0 12.959000n {supply} 13.467000n {supply} 13.517000n 0 14.583000n 0 14.633000n {supply} 15.141000n {supply} 15.191000n 0 15.699000n 0 15.749000n {supply} 17.373000n {supply} 17.423000n 0 17.931000n 0 17.981000n {supply} 18.489000n {supply} 18.539000n 0 19.047000n 0 19.097000n {supply} 20.163000n {supply} 20.213000n 0 20.721000n 0 20.771000n {supply} 21.837000n {supply} 21.887000n 0 22.953000n 0 23.003000n {supply} 24.069000n {supply} 24.119000n 0 25.743000n 0 25.793000n {supply} 27.417000n {supply} 27.467000n 0 30.207000n 0 30.257000n {supply} 31.323000n {supply} 31.373000n 0 34.671000n 0 34.721000n {supply} 35.229000n {supply} 35.279000n 0 36.903000n 0 36.953000n {supply} 38.019000n {supply} 38.069000n 0 39.135000n 0 39.185000n {supply} 39.693000n {supply} 39.743000n 0 40.251000n 0 40.301000n {supply} 41.367000n {supply} 41.417000n 0 42.483000n 0 42.533000n {supply} 43.041000n {supply} 43.091000n 0 44.157000n 0 44.207000n {supply} 45.831000n {supply} 45.881000n 0 46.389000n 0 46.439000n {supply} 46.947000n {supply} 46.997000n 0 49.179000n 0 49.229000n {supply} 49.737000n {supply} 49.787000n 0 50.295000n 0 50.345000n {supply} 51.411000n {supply} 51.461000n 0 51.969000n 0 52.019000n {supply} 53.643000n {supply} 53.693000n 0 54.201000n 0 54.251000n {supply} 55.875000n {supply} 55.925000n 0 56.991000n 0 57.041000n {supply} 62.013000n {supply} 62.063000n 0 64.803000n 0 64.853000n {supply} 68.709000n {supply} 68.759000n 0 69.267000n 0 69.317000n {supply} 70.383000n {supply} 70.433000n 0 70.941000n 0 70.991000n {supply} 71.499000n {supply} 71.549000n 0)
VB2 b2 0 PWL(0.000000n {supply} 0.633000n {supply} 0.683000n 0 1.191000n 0 1.241000n {supply} 3.423000n {supply} 3.473000n 0 3.981000n 0 4.031000n {supply} 5.097000n {supply} 5.147000n 0 7.329000n 0 7.379000n {supply} 7.887000n {supply} 7.937000n 0 8.445000n 0 8.495000n {supply} 11.793000n {supply} 11.843000n 0 12.351000n 0 12.401000n {supply} 12.909000n {supply} 12.959000n 0 14.025000n 0 14.075000n {supply} 15.141000n {supply} 15.191000n 0 15.699000n 0 15.749000n {supply} 16.257000n {supply} 16.307000n 0 17.373000n 0 17.423000n {supply} 17.931000n {supply} 17.981000n 0 18.489000n 0 18.539000n {supply} 19.047000n {supply} 19.097000n 0 19.605000n 0 19.655000n {supply} 24.627000n {supply} 24.677000n 0 26.859000n 0 26.909000n {supply} 27.417000n {supply} 27.467000n 0 27.975000n 0 28.025000n {supply} 29.091000n {supply} 29.141000n 0 30.207000n 0 30.257000n {supply} 31.323000n {supply} 31.373000n 0 32.439000n 0 32.489000n {supply} 32.997000n {supply} 33.047000n 0 33.555000n 0 33.605000n {supply} 35.787000n {supply} 35.837000n 0 36.903000n 0 36.953000n {supply} 39.135000n {supply} 39.185000n 0 40.809000n 0 40.859000n {supply} 41.367000n {supply} 41.417000n 0 42.483000n 0 42.533000n {supply} 45.831000n {supply} 45.881000n 0 46.947000n 0 46.997000n {supply} 48.063000n {supply} 48.113000n 0 48.621000n 0 48.671000n {supply} 50.295000n {supply} 50.345000n 0 50.853000n 0 50.903000n {supply} 53.085000n {supply} 53.135000n 0 54.201000n 0 54.251000n {supply} 54.759000n {supply} 54.809000n 0 55.317000n 0 55.367000n {supply} 55.875000n {supply} 55.925000n 0 56.433000n 0 56.483000n {supply} 57.549000n {supply} 57.599000n 0 58.107000n 0 58.157000n {supply} 59.223000n {supply} 59.273000n 0 59.781000n 0 59.831000n {supply} 60.339000n {supply} 60.389000n 0 61.455000n 0 61.505000n {supply} 62.013000n {supply} 62.063000n 0 63.687000n 0 63.737000n {supply} 64.803000n {supply} 64.853000n 0 65.361000n 0 65.411000n {supply} 65.919000n {supply} 65.969000n 0 66.477000n 0 66.527000n {supply} 67.593000n {supply} 67.643000n 0 68.709000n 0 68.759000n {supply} 69.825000n {supply} 69.875000n 0 70.383000n 0 70.433000n {supply})
VB3 b3 0 PWL(0.000000n {supply} 1.191000n {supply} 1.241000n 0 2.307000n 0 2.357000n {supply} 6.213000n {supply} 6.263000n 0 9.561000n 0 9.611000n {supply} 10.677000n {supply} 10.727000n 0 11.235000n 0 11.285000n {supply} 12.351000n {supply} 12.401000n 0 12.909000n 0 12.959000n {supply} 14.025000n {supply} 14.075000n 0 14.583000n 0 14.633000n {supply} 16.257000n {supply} 16.307000n 0 16.815000n 0 16.865000n {supply} 17.373000n {supply} 17.423000n 0 18.489000n 0 18.539000n {supply} 19.047000n {supply} 19.097000n 0 20.163000n 0 20.213000n {supply} 20.721000n {supply} 20.771000n 0 21.837000n 0 21.887000n {supply} 22.395000n {supply} 22.445000n 0 22.953000n 0 23.003000n {supply} 23.511000n {supply} 23.561000n 0 25.185000n 0 25.235000n {supply} 25.743000n {supply} 25.793000n 0 26.859000n 0 26.909000n {supply} 27.417000n {supply} 27.467000n 0 29.649000n 0 29.699000n {supply} 30.207000n {supply} 30.257000n 0 30.765000n 0 30.815000n {supply} 31.881000n {supply} 31.931000n 0 32.997000n 0 33.047000n {supply} 33.555000n {supply} 33.605000n 0 34.671000n 0 34.721000n {supply} 35.229000n {supply} 35.279000n 0 35.787000n 0 35.837000n {supply} 36.345000n {supply} 36.395000n 0 36.903000n 0 36.953000n {supply} 37.461000n {supply} 37.511000n 0 38.577000n 0 38.627000n {supply} 42.483000n {supply} 42.533000n 0 44.157000n 0 44.207000n {supply} 45.273000n {supply} 45.323000n 0 46.947000n 0 46.997000n {supply} 47.505000n {supply} 47.555000n 0 48.063000n 0 48.113000n {supply} 48.621000n {supply} 48.671000n 0 49.737000n 0 49.787000n {supply} 50.295000n {supply} 50.345000n 0 53.643000n 0 53.693000n {supply} 54.759000n {supply} 54.809000n 0 55.317000n 0 55.367000n {supply} 55.875000n {supply} 55.925000n 0 56.433000n 0 56.483000n {supply} 57.549000n {supply} 57.599000n 0 58.107000n 0 58.157000n {supply} 59.223000n {supply} 59.273000n 0 60.339000n 0 60.389000n {supply} 60.897000n {supply} 60.947000n 0 61.455000n 0 61.505000n {supply} 62.013000n {supply} 62.063000n 0 63.129000n 0 63.179000n {supply} 63.687000n {supply} 63.737000n 0 64.245000n 0 64.295000n {supply} 64.803000n {supply} 64.853000n 0 65.919000n 0 65.969000n {supply} 66.477000n {supply} 66.527000n 0 67.593000n 0 67.643000n {supply} 68.709000n {supply} 68.759000n 0 69.825000n 0 69.875000n {supply} 70.383000n {supply} 70.433000n 0 71.499000n 0 71.549000n {supply})
VCIN cin 0 PWL(0.000000n {supply} 0.633000n {supply} 0.683000n 0 1.191000n 0 1.241000n {supply} 2.307000n {supply} 2.357000n 0 2.865000n 0 2.915000n {supply} 3.981000n {supply} 4.031000n 0 5.097000n 0 5.147000n {supply} 6.213000n {supply} 6.263000n 0 6.771000n 0 6.821000n {supply} 7.329000n {supply} 7.379000n 0 8.445000n 0 8.495000n {supply} 9.003000n {supply} 9.053000n 0 11.235000n 0 11.285000n {supply} 13.467000n {supply} 13.517000n 0 14.025000n 0 14.075000n {supply} 16.815000n {supply} 16.865000n 0 17.373000n 0 17.423000n {supply} 17.931000n {supply} 17.981000n 0 19.047000n 0 19.097000n {supply} 19.605000n {supply} 19.655000n 0 20.163000n 0 20.213000n {supply} 20.721000n {supply} 20.771000n 0 21.837000n 0 21.887000n {supply} 24.069000n {supply} 24.119000n 0 25.185000n 0 25.235000n {supply} 26.301000n {supply} 26.351000n 0 30.207000n 0 30.257000n {supply} 33.555000n {supply} 33.605000n 0 34.671000n 0 34.721000n {supply} 35.787000n {supply} 35.837000n 0 39.135000n 0 39.185000n {supply} 39.693000n {supply} 39.743000n 0 44.157000n 0 44.207000n {supply} 45.273000n {supply} 45.323000n 0 45.831000n 0 45.881000n {supply} 48.063000n {supply} 48.113000n 0 49.179000n 0 49.229000n {supply} 49.737000n {supply} 49.787000n 0 50.295000n 0 50.345000n {supply} 50.853000n {supply} 50.903000n 0 51.411000n 0 51.461000n {supply} 54.201000n {supply} 54.251000n 0 55.875000n 0 55.925000n {supply} 56.433000n {supply} 56.483000n 0 57.549000n 0 57.599000n {supply} 58.107000n {supply} 58.157000n 0 59.223000n 0 59.273000n {supply} 60.339000n {supply} 60.389000n 0 62.013000n 0 62.063000n {supply} 62.571000n {supply} 62.621000n 0 64.245000n 0 64.295000n {supply} 65.919000n {supply} 65.969000n 0 67.035000n 0 67.085000n {supply} 68.709000n {supply} 68.759000n 0 69.267000n 0 69.317000n {supply} 70.383000n {supply} 70.433000n 0 71.499000n 0 71.549000n {supply})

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
set curplottitle="Bhargav-2025102032-Step4F-confirm_handout_c3"
write cla4_confirm_handout_c3_tb.raw
linearize
let nfail = 0
let nchk = 0
let m = mean(v(xdut.s0)[335,405])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=0 vec=489 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[614,684])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=0 vec=489 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[335,405])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=0 vec=489 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[614,684])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=0 vec=489 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[335,405])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=0 vec=489 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[614,684])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=0 vec=489 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[335,405])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=0 vec=489 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[614,684])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=0 vec=489 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[335,405])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=0 vec=489 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[614,684])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=0 vec=489 reg c4 expected=1 measured=$&m"
end
echo "CHKVEC k=0 vec=489 done"
let m = mean(v(xdut.s0)[614,684])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=1 vec=165 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[893,963])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=1 vec=165 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[614,684])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=1 vec=165 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[893,963])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=1 vec=165 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[614,684])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=1 vec=165 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[893,963])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=1 vec=165 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[614,684])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=1 vec=165 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[893,963])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=1 vec=165 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[614,684])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=1 vec=165 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[893,963])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=1 vec=165 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[893,963])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=2 vec=326 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[1172,1242])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=2 vec=326 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[893,963])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=2 vec=326 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[1172,1242])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=2 vec=326 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[893,963])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=2 vec=326 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[1172,1242])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=2 vec=326 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[893,963])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=2 vec=326 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[1172,1242])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=2 vec=326 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[893,963])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=2 vec=326 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[1172,1242])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=2 vec=326 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[1172,1242])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=3 vec=325 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[1451,1521])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=3 vec=325 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[1172,1242])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=3 vec=325 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[1451,1521])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=3 vec=325 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[1172,1242])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=3 vec=325 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[1451,1521])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=3 vec=325 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[1172,1242])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=3 vec=325 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[1451,1521])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=3 vec=325 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[1172,1242])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=3 vec=325 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[1451,1521])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=3 vec=325 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[1451,1521])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=4 vec=219 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[1730,1800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=4 vec=219 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[1451,1521])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=4 vec=219 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[1730,1800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=4 vec=219 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[1451,1521])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=4 vec=219 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[1730,1800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=4 vec=219 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[1451,1521])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=4 vec=219 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[1730,1800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=4 vec=219 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[1451,1521])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=4 vec=219 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[1730,1800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=4 vec=219 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[1730,1800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=5 vec=485 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[2009,2079])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=5 vec=485 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[1730,1800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=5 vec=485 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[2009,2079])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=5 vec=485 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[1730,1800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=5 vec=485 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[2009,2079])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=5 vec=485 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[1730,1800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=5 vec=485 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[2009,2079])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=5 vec=485 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[1730,1800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=5 vec=485 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[2009,2079])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=5 vec=485 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[2009,2079])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=6 vec=398 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[2288,2358])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=6 vec=398 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[2009,2079])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=6 vec=398 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[2288,2358])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=6 vec=398 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[2009,2079])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=6 vec=398 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[2288,2358])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=6 vec=398 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[2009,2079])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=6 vec=398 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[2288,2358])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=6 vec=398 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[2009,2079])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=6 vec=398 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[2288,2358])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=6 vec=398 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[2288,2358])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=7 vec=242 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[2567,2637])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=7 vec=242 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[2288,2358])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=7 vec=242 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[2567,2637])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=7 vec=242 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[2288,2358])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=7 vec=242 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[2567,2637])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=7 vec=242 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[2288,2358])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=7 vec=242 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[2567,2637])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=7 vec=242 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[2288,2358])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=7 vec=242 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[2567,2637])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=7 vec=242 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[2567,2637])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=8 vec=216 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[2846,2916])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=8 vec=216 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[2567,2637])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=8 vec=216 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[2846,2916])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=8 vec=216 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[2567,2637])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=8 vec=216 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[2846,2916])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=8 vec=216 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[2567,2637])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=8 vec=216 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[2846,2916])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=8 vec=216 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[2567,2637])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=8 vec=216 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[2846,2916])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=8 vec=216 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[2846,2916])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=9 vec=436 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[3125,3195])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=9 vec=436 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[2846,2916])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=9 vec=436 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[3125,3195])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=9 vec=436 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[2846,2916])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=9 vec=436 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[3125,3195])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=9 vec=436 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[2846,2916])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=9 vec=436 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[3125,3195])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=9 vec=436 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[2846,2916])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=9 vec=436 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[3125,3195])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=9 vec=436 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[3125,3195])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=10 vec=435 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[3404,3474])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=10 vec=435 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[3125,3195])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=10 vec=435 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[3404,3474])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=10 vec=435 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[3125,3195])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=10 vec=435 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[3404,3474])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=10 vec=435 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[3125,3195])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=10 vec=435 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[3404,3474])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=10 vec=435 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[3125,3195])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=10 vec=435 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[3404,3474])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=10 vec=435 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[3404,3474])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=11 vec=21 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[3683,3753])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=11 vec=21 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[3404,3474])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=11 vec=21 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[3683,3753])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=11 vec=21 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[3404,3474])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=11 vec=21 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[3683,3753])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=11 vec=21 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[3404,3474])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=11 vec=21 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[3683,3753])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=11 vec=21 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[3404,3474])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=11 vec=21 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[3683,3753])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=11 vec=21 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[3683,3753])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=12 vec=302 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[3962,4032])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=12 vec=302 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[3683,3753])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=12 vec=302 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[3962,4032])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=12 vec=302 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[3683,3753])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=12 vec=302 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[3962,4032])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=12 vec=302 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[3683,3753])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=12 vec=302 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[3962,4032])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=12 vec=302 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[3683,3753])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=12 vec=302 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[3962,4032])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=12 vec=302 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[3962,4032])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=13 vec=125 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[4241,4311])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=13 vec=125 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[3962,4032])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=13 vec=125 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[4241,4311])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=13 vec=125 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[3962,4032])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=13 vec=125 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[4241,4311])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=13 vec=125 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[3962,4032])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=13 vec=125 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[4241,4311])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=13 vec=125 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[3962,4032])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=13 vec=125 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[4241,4311])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=13 vec=125 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[4241,4311])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=14 vec=10 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[4520,4590])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=14 vec=10 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[4241,4311])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=14 vec=10 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[4520,4590])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=14 vec=10 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[4241,4311])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=14 vec=10 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[4520,4590])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=14 vec=10 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[4241,4311])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=14 vec=10 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[4520,4590])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=14 vec=10 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[4241,4311])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=14 vec=10 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[4520,4590])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=14 vec=10 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[4520,4590])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=15 vec=328 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[4799,4869])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=15 vec=328 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[4520,4590])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=15 vec=328 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[4799,4869])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=15 vec=328 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[4520,4590])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=15 vec=328 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[4799,4869])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=15 vec=328 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[4520,4590])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=15 vec=328 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[4799,4869])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=15 vec=328 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[4520,4590])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=15 vec=328 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[4799,4869])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=15 vec=328 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[4799,4869])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=16 vec=84 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[5078,5148])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=16 vec=84 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[4799,4869])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=16 vec=84 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[5078,5148])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=16 vec=84 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[4799,4869])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=16 vec=84 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[5078,5148])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=16 vec=84 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[4799,4869])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=16 vec=84 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[5078,5148])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=16 vec=84 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[4799,4869])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=16 vec=84 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[5078,5148])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=16 vec=84 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[5078,5148])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=17 vec=215 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[5357,5427])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=17 vec=215 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[5078,5148])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=17 vec=215 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[5357,5427])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=17 vec=215 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[5078,5148])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=17 vec=215 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[5357,5427])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=17 vec=215 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[5078,5148])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=17 vec=215 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[5357,5427])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=17 vec=215 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[5078,5148])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=17 vec=215 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[5357,5427])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=17 vec=215 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[5357,5427])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=18 vec=231 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[5636,5706])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=18 vec=231 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[5357,5427])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=18 vec=231 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[5636,5706])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=18 vec=231 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[5357,5427])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=18 vec=231 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[5636,5706])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=18 vec=231 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[5357,5427])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=18 vec=231 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[5636,5706])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=18 vec=231 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[5357,5427])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=18 vec=231 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[5636,5706])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=18 vec=231 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[5636,5706])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=19 vec=102 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[5915,5985])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=19 vec=102 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[5636,5706])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=19 vec=102 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[5915,5985])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=19 vec=102 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[5636,5706])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=19 vec=102 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[5915,5985])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=19 vec=102 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[5636,5706])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=19 vec=102 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[5915,5985])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=19 vec=102 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[5636,5706])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=19 vec=102 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[5915,5985])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=19 vec=102 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[5915,5985])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=20 vec=456 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[6194,6264])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=20 vec=456 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[5915,5985])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=20 vec=456 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[6194,6264])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=20 vec=456 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[5915,5985])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=20 vec=456 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[6194,6264])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=20 vec=456 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[5915,5985])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=20 vec=456 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[6194,6264])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=20 vec=456 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[5915,5985])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=20 vec=456 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[6194,6264])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=20 vec=456 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[6194,6264])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=21 vec=429 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[6473,6543])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=21 vec=429 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[6194,6264])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=21 vec=429 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[6473,6543])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=21 vec=429 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[6194,6264])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=21 vec=429 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[6473,6543])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=21 vec=429 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[6194,6264])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=21 vec=429 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[6473,6543])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=21 vec=429 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[6194,6264])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=21 vec=429 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[6473,6543])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=21 vec=429 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[6473,6543])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=22 vec=329 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[6752,6822])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=22 vec=329 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[6473,6543])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=22 vec=329 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[6752,6822])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=22 vec=329 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[6473,6543])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=22 vec=329 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[6752,6822])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=22 vec=329 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[6473,6543])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=22 vec=329 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[6752,6822])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=22 vec=329 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[6473,6543])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=22 vec=329 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[6752,6822])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=22 vec=329 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[6752,6822])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=23 vec=432 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[7031,7101])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=23 vec=432 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[6752,6822])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=23 vec=432 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[7031,7101])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=23 vec=432 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[6752,6822])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=23 vec=432 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[7031,7101])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=23 vec=432 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[6752,6822])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=23 vec=432 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[7031,7101])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=23 vec=432 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[6752,6822])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=23 vec=432 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[7031,7101])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=23 vec=432 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[7031,7101])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=24 vec=130 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[7310,7380])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=24 vec=130 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[7031,7101])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=24 vec=130 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[7310,7380])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=24 vec=130 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[7031,7101])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=24 vec=130 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[7310,7380])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=24 vec=130 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[7031,7101])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=24 vec=130 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[7310,7380])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=24 vec=130 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[7031,7101])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=24 vec=130 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[7310,7380])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=24 vec=130 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[7310,7380])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=25 vec=340 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[7589,7659])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=25 vec=340 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[7310,7380])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=25 vec=340 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[7589,7659])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=25 vec=340 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[7310,7380])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=25 vec=340 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[7589,7659])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=25 vec=340 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[7310,7380])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=25 vec=340 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[7589,7659])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=25 vec=340 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[7310,7380])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=25 vec=340 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[7589,7659])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=25 vec=340 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[7589,7659])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=26 vec=494 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[7868,7938])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=26 vec=494 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[7589,7659])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=26 vec=494 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[7868,7938])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=26 vec=494 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[7589,7659])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=26 vec=494 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[7868,7938])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=26 vec=494 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[7589,7659])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=26 vec=494 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[7868,7938])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=26 vec=494 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[7589,7659])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=26 vec=494 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[7868,7938])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=26 vec=494 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[7868,7938])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=27 vec=385 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[8147,8217])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=27 vec=385 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[7868,7938])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=27 vec=385 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[8147,8217])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=27 vec=385 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[7868,7938])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=27 vec=385 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[8147,8217])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=27 vec=385 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[7868,7938])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=27 vec=385 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[8147,8217])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=27 vec=385 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[7868,7938])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=27 vec=385 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[8147,8217])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=27 vec=385 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[8147,8217])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=28 vec=488 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[8426,8496])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=28 vec=488 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[8147,8217])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=28 vec=488 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[8426,8496])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=28 vec=488 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[8147,8217])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=28 vec=488 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[8426,8496])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=28 vec=488 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[8147,8217])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=28 vec=488 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[8426,8496])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=28 vec=488 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[8147,8217])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=28 vec=488 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[8426,8496])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=28 vec=488 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[8426,8496])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=29 vec=317 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[8705,8775])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=29 vec=317 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[8426,8496])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=29 vec=317 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[8705,8775])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=29 vec=317 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[8426,8496])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=29 vec=317 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[8705,8775])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=29 vec=317 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[8426,8496])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=29 vec=317 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[8705,8775])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=29 vec=317 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[8426,8496])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=29 vec=317 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[8705,8775])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=29 vec=317 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[8705,8775])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=30 vec=186 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[8984,9054])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=30 vec=186 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[8705,8775])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=30 vec=186 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[8984,9054])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=30 vec=186 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[8705,8775])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=30 vec=186 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[8984,9054])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=30 vec=186 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[8705,8775])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=30 vec=186 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[8984,9054])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=30 vec=186 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[8705,8775])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=30 vec=186 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[8984,9054])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=30 vec=186 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[8984,9054])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=31 vec=345 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[9263,9333])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=31 vec=345 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[8984,9054])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=31 vec=345 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[9263,9333])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=31 vec=345 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[8984,9054])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=31 vec=345 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[9263,9333])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=31 vec=345 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[8984,9054])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=31 vec=345 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[9263,9333])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=31 vec=345 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[8984,9054])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=31 vec=345 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[9263,9333])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=31 vec=345 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[9263,9333])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=32 vec=57 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[9542,9612])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=32 vec=57 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[9263,9333])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=32 vec=57 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[9542,9612])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=32 vec=57 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[9263,9333])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=32 vec=57 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[9542,9612])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=32 vec=57 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[9263,9333])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=32 vec=57 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[9542,9612])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=32 vec=57 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[9263,9333])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=32 vec=57 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[9542,9612])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=32 vec=57 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[9542,9612])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=33 vec=217 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[9821,9891])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=33 vec=217 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[9542,9612])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=33 vec=217 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[9821,9891])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=33 vec=217 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[9542,9612])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=33 vec=217 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[9821,9891])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=33 vec=217 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[9542,9612])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=33 vec=217 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[9821,9891])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=33 vec=217 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[9542,9612])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=33 vec=217 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[9821,9891])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=33 vec=217 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[9821,9891])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=34 vec=296 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[10100,10170])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=34 vec=296 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[9821,9891])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=34 vec=296 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[10100,10170])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=34 vec=296 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[9821,9891])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=34 vec=296 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[10100,10170])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=34 vec=296 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[9821,9891])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=34 vec=296 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[10100,10170])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=34 vec=296 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[9821,9891])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=34 vec=296 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[10100,10170])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=34 vec=296 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[10100,10170])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=35 vec=110 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[10379,10449])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=35 vec=110 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[10100,10170])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=35 vec=110 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[10379,10449])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=35 vec=110 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[10100,10170])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=35 vec=110 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[10379,10449])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=35 vec=110 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[10100,10170])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=35 vec=110 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[10379,10449])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=35 vec=110 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[10100,10170])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=35 vec=110 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[10379,10449])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=35 vec=110 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[10379,10449])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=36 vec=449 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[10658,10728])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=36 vec=449 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[10379,10449])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=36 vec=449 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[10658,10728])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=36 vec=449 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[10379,10449])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=36 vec=449 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[10658,10728])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=36 vec=449 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[10379,10449])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=36 vec=449 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[10658,10728])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=36 vec=449 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[10379,10449])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=36 vec=449 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[10658,10728])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=36 vec=449 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[10658,10728])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=37 vec=116 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[10937,11007])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=37 vec=116 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[10658,10728])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=37 vec=116 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[10937,11007])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=37 vec=116 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[10658,10728])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=37 vec=116 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[10937,11007])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=37 vec=116 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[10658,10728])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=37 vec=116 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[10937,11007])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=37 vec=116 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[10658,10728])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=37 vec=116 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[10937,11007])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=37 vec=116 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[10937,11007])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=38 vec=99 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[11216,11286])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=38 vec=99 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[10937,11007])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=38 vec=99 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[11216,11286])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=38 vec=99 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[10937,11007])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=38 vec=99 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[11216,11286])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=38 vec=99 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[10937,11007])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=38 vec=99 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[11216,11286])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=38 vec=99 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[10937,11007])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=38 vec=99 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[11216,11286])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=38 vec=99 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[11216,11286])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=39 vec=476 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[11495,11565])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=39 vec=476 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[11216,11286])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=39 vec=476 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[11495,11565])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=39 vec=476 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[11216,11286])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=39 vec=476 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[11495,11565])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=39 vec=476 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[11216,11286])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=39 vec=476 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[11495,11565])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=39 vec=476 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[11216,11286])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=39 vec=476 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[11495,11565])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=39 vec=476 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[11495,11565])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=40 vec=332 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[11774,11844])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=40 vec=332 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[11495,11565])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=40 vec=332 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[11774,11844])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=40 vec=332 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[11495,11565])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=40 vec=332 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[11774,11844])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=40 vec=332 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[11495,11565])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=40 vec=332 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[11774,11844])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=40 vec=332 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[11495,11565])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=40 vec=332 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[11774,11844])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=40 vec=332 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[11774,11844])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=41 vec=504 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[12053,12123])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=41 vec=504 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[11774,11844])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=41 vec=504 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[12053,12123])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=41 vec=504 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[11774,11844])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=41 vec=504 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[12053,12123])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=41 vec=504 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[11774,11844])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=41 vec=504 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[12053,12123])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=41 vec=504 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[11774,11844])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=41 vec=504 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[12053,12123])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=41 vec=504 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[12053,12123])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=42 vec=358 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[12332,12402])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=42 vec=358 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[12053,12123])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=42 vec=358 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[12332,12402])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=42 vec=358 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[12053,12123])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=42 vec=358 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[12332,12402])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=42 vec=358 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[12053,12123])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=42 vec=358 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[12332,12402])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=42 vec=358 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[12053,12123])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=42 vec=358 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[12332,12402])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=42 vec=358 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[12332,12402])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=43 vec=80 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[12611,12681])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=43 vec=80 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[12332,12402])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=43 vec=80 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[12611,12681])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=43 vec=80 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[12332,12402])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=43 vec=80 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[12611,12681])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=43 vec=80 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[12332,12402])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=43 vec=80 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[12611,12681])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=43 vec=80 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[12332,12402])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=43 vec=80 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[12611,12681])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=43 vec=80 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[12611,12681])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=44 vec=23 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[12890,12960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=44 vec=23 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[12611,12681])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=44 vec=23 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[12890,12960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=44 vec=23 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[12611,12681])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=44 vec=23 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[12890,12960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=44 vec=23 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[12611,12681])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=44 vec=23 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[12890,12960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=44 vec=23 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[12611,12681])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=44 vec=23 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[12890,12960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=44 vec=23 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[12890,12960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=45 vec=412 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[13169,13239])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=45 vec=412 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[12890,12960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=45 vec=412 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[13169,13239])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=45 vec=412 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[12890,12960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=45 vec=412 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[13169,13239])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=45 vec=412 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[12890,12960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=45 vec=412 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[13169,13239])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=45 vec=412 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[12890,12960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=45 vec=412 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[13169,13239])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=45 vec=412 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[13169,13239])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=46 vec=315 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[13448,13518])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=46 vec=315 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[13169,13239])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=46 vec=315 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[13448,13518])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=46 vec=315 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[13169,13239])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=46 vec=315 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[13448,13518])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=46 vec=315 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[13169,13239])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=46 vec=315 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[13448,13518])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=46 vec=315 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[13169,13239])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=46 vec=315 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[13448,13518])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=46 vec=315 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[13448,13518])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=47 vec=50 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[13727,13797])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=47 vec=50 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[13448,13518])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=47 vec=50 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[13727,13797])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=47 vec=50 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[13448,13518])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=47 vec=50 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[13727,13797])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=47 vec=50 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[13448,13518])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=47 vec=50 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[13727,13797])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=47 vec=50 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[13448,13518])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=47 vec=50 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[13727,13797])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=47 vec=50 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[13727,13797])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=48 vec=246 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[14006,14076])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=48 vec=246 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[13727,13797])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=48 vec=246 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[14006,14076])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=48 vec=246 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[13727,13797])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=48 vec=246 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[14006,14076])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=48 vec=246 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[13727,13797])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=48 vec=246 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[14006,14076])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=48 vec=246 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[13727,13797])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=48 vec=246 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[14006,14076])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=48 vec=246 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[14006,14076])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=49 vec=18 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[14285,14355])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=49 vec=18 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[14006,14076])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=49 vec=18 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[14285,14355])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=49 vec=18 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[14006,14076])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=49 vec=18 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[14285,14355])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=49 vec=18 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[14006,14076])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=49 vec=18 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[14285,14355])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=49 vec=18 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[14006,14076])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=49 vec=18 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[14285,14355])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=49 vec=18 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[14285,14355])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=50 vec=76 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[14564,14634])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=50 vec=76 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[14285,14355])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=50 vec=76 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[14564,14634])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=50 vec=76 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[14285,14355])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=50 vec=76 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[14564,14634])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=50 vec=76 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[14285,14355])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=50 vec=76 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[14564,14634])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=50 vec=76 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[14285,14355])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=50 vec=76 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[14564,14634])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=50 vec=76 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[14564,14634])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=51 vec=69 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[14843,14913])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=51 vec=69 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[14564,14634])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=51 vec=69 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[14843,14913])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=51 vec=69 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[14564,14634])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=51 vec=69 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[14843,14913])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=51 vec=69 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[14564,14634])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=51 vec=69 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[14843,14913])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=51 vec=69 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[14564,14634])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=51 vec=69 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[14843,14913])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=51 vec=69 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[14843,14913])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=52 vec=1 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[15122,15192])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=52 vec=1 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[14843,14913])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=52 vec=1 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[15122,15192])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=52 vec=1 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[14843,14913])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=52 vec=1 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[15122,15192])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=52 vec=1 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[14843,14913])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=52 vec=1 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[15122,15192])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=52 vec=1 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[14843,14913])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=52 vec=1 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[15122,15192])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=52 vec=1 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[15122,15192])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=53 vec=137 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[15401,15471])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=53 vec=137 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[15122,15192])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=53 vec=137 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[15401,15471])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=53 vec=137 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[15122,15192])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=53 vec=137 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[15401,15471])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=53 vec=137 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[15122,15192])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=53 vec=137 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[15401,15471])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=53 vec=137 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[15122,15192])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=53 vec=137 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[15401,15471])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=53 vec=137 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[15401,15471])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=54 vec=360 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[15680,15750])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=54 vec=360 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[15401,15471])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=54 vec=360 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[15680,15750])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=54 vec=360 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[15401,15471])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=54 vec=360 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[15680,15750])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=54 vec=360 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[15401,15471])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=54 vec=360 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[15680,15750])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=54 vec=360 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[15401,15471])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=54 vec=360 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[15680,15750])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=54 vec=360 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[15680,15750])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=55 vec=511 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[15959,16029])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=55 vec=511 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[15680,15750])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=55 vec=511 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[15959,16029])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=55 vec=511 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[15680,15750])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=55 vec=511 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[15959,16029])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=55 vec=511 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[15680,15750])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=55 vec=511 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[15959,16029])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=55 vec=511 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[15680,15750])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=55 vec=511 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[15959,16029])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=55 vec=511 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[15959,16029])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=56 vec=415 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[16238,16308])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=56 vec=415 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[15959,16029])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=56 vec=415 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[16238,16308])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=56 vec=415 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[15959,16029])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=56 vec=415 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[16238,16308])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=56 vec=415 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[15959,16029])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=56 vec=415 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[16238,16308])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=56 vec=415 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[15959,16029])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=56 vec=415 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[16238,16308])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=56 vec=415 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[16238,16308])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=57 vec=284 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[16517,16587])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=57 vec=284 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[16238,16308])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=57 vec=284 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[16517,16587])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=57 vec=284 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[16238,16308])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=57 vec=284 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[16517,16587])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=57 vec=284 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[16238,16308])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=57 vec=284 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[16517,16587])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=57 vec=284 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[16238,16308])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=57 vec=284 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[16517,16587])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=57 vec=284 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[16517,16587])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=58 vec=322 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[16796,16866])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=58 vec=322 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[16517,16587])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=58 vec=322 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[16796,16866])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=58 vec=322 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[16517,16587])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=58 vec=322 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[16796,16866])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=58 vec=322 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[16517,16587])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=58 vec=322 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[16796,16866])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=58 vec=322 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[16517,16587])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=58 vec=322 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[16796,16866])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=58 vec=322 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[16796,16866])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=59 vec=406 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[17075,17145])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=59 vec=406 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[16796,16866])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=59 vec=406 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[17075,17145])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=59 vec=406 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[16796,16866])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=59 vec=406 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[17075,17145])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=59 vec=406 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[16796,16866])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=59 vec=406 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[17075,17145])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=59 vec=406 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[16796,16866])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=59 vec=406 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[17075,17145])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=59 vec=406 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[17075,17145])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=60 vec=79 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[17354,17424])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=60 vec=79 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[17075,17145])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=60 vec=79 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[17354,17424])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=60 vec=79 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[17075,17145])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=60 vec=79 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[17354,17424])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=60 vec=79 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[17075,17145])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=60 vec=79 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[17354,17424])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=60 vec=79 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[17075,17145])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=60 vec=79 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[17354,17424])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=60 vec=79 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[17354,17424])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=61 vec=91 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[17633,17703])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=61 vec=91 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[17354,17424])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=61 vec=91 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[17633,17703])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=61 vec=91 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[17354,17424])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=61 vec=91 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[17633,17703])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=61 vec=91 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[17354,17424])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=61 vec=91 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[17633,17703])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=61 vec=91 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[17354,17424])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=61 vec=91 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[17633,17703])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=61 vec=91 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[17633,17703])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=62 vec=490 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[17912,17982])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=62 vec=490 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[17633,17703])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=62 vec=490 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[17912,17982])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=62 vec=490 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[17633,17703])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=62 vec=490 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[17912,17982])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=62 vec=490 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[17633,17703])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=62 vec=490 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[17912,17982])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=62 vec=490 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[17633,17703])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=62 vec=490 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[17912,17982])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=62 vec=490 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[17912,17982])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=63 vec=351 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[18191,18261])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=63 vec=351 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[17912,17982])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=63 vec=351 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[18191,18261])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=63 vec=351 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[17912,17982])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=63 vec=351 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[18191,18261])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=63 vec=351 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[17912,17982])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=63 vec=351 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[18191,18261])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=63 vec=351 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[17912,17982])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=63 vec=351 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[18191,18261])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=63 vec=351 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[18191,18261])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=64 vec=128 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[18470,18540])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=64 vec=128 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[18191,18261])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=64 vec=128 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[18470,18540])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=64 vec=128 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[18191,18261])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=64 vec=128 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[18470,18540])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=64 vec=128 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[18191,18261])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=64 vec=128 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[18470,18540])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=64 vec=128 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[18191,18261])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=64 vec=128 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[18470,18540])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=64 vec=128 reg c4 expected=0 measured=$&m"
end
echo "CHKVEC k=64 vec=128 done"
let m = mean(v(xdut.s0)[18470,18540])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=65 vec=6 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[18749,18819])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=65 vec=6 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[18470,18540])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=65 vec=6 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[18749,18819])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=65 vec=6 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[18470,18540])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=65 vec=6 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[18749,18819])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=65 vec=6 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[18470,18540])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=65 vec=6 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[18749,18819])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=65 vec=6 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[18470,18540])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=65 vec=6 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[18749,18819])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=65 vec=6 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[18749,18819])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=66 vec=253 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[19028,19098])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=66 vec=253 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[18749,18819])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=66 vec=253 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[19028,19098])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=66 vec=253 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[18749,18819])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=66 vec=253 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[19028,19098])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=66 vec=253 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[18749,18819])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=66 vec=253 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[19028,19098])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=66 vec=253 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[18749,18819])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=66 vec=253 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[19028,19098])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=66 vec=253 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[19028,19098])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=67 vec=103 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[19307,19377])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=67 vec=103 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[19028,19098])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=67 vec=103 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[19307,19377])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=67 vec=103 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[19028,19098])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=67 vec=103 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[19307,19377])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=67 vec=103 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[19028,19098])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=67 vec=103 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[19307,19377])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=67 vec=103 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[19028,19098])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=67 vec=103 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[19307,19377])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=67 vec=103 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[19307,19377])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=68 vec=86 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[19586,19656])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=68 vec=86 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[19307,19377])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=68 vec=86 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[19586,19656])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=68 vec=86 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[19307,19377])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=68 vec=86 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[19586,19656])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=68 vec=86 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[19307,19377])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=68 vec=86 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[19586,19656])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=68 vec=86 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[19307,19377])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=68 vec=86 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[19586,19656])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=68 vec=86 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[19586,19656])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=69 vec=222 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[19865,19935])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=69 vec=222 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[19586,19656])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=69 vec=222 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[19865,19935])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=69 vec=222 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[19586,19656])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=69 vec=222 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[19865,19935])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=69 vec=222 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[19586,19656])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=69 vec=222 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[19865,19935])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=69 vec=222 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[19586,19656])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=69 vec=222 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[19865,19935])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=69 vec=222 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[19865,19935])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=70 vec=430 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[20144,20214])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=70 vec=430 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[19865,19935])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=70 vec=430 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[20144,20214])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=70 vec=430 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[19865,19935])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=70 vec=430 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[20144,20214])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=70 vec=430 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[19865,19935])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=70 vec=430 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[20144,20214])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=70 vec=430 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[19865,19935])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=70 vec=430 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[20144,20214])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=70 vec=430 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[20144,20214])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=71 vec=142 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[20423,20493])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=71 vec=142 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[20144,20214])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=71 vec=142 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[20423,20493])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=71 vec=142 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[20144,20214])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=71 vec=142 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[20423,20493])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=71 vec=142 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[20144,20214])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=71 vec=142 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[20423,20493])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=71 vec=142 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[20144,20214])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=71 vec=142 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[20423,20493])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=71 vec=142 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[20423,20493])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=72 vec=169 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[20702,20772])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=72 vec=169 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[20423,20493])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=72 vec=169 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[20702,20772])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=72 vec=169 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[20423,20493])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=72 vec=169 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[20702,20772])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=72 vec=169 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[20423,20493])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=72 vec=169 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[20702,20772])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=72 vec=169 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[20423,20493])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=72 vec=169 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[20702,20772])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=72 vec=169 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[20702,20772])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=73 vec=234 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[20981,21051])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=73 vec=234 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[20702,20772])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=73 vec=234 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[20981,21051])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=73 vec=234 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[20702,20772])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=73 vec=234 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[20981,21051])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=73 vec=234 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[20702,20772])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=73 vec=234 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[20981,21051])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=73 vec=234 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[20702,20772])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=73 vec=234 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[20981,21051])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=73 vec=234 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[20981,21051])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=74 vec=144 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[21260,21330])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=74 vec=144 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[20981,21051])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=74 vec=144 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[21260,21330])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=74 vec=144 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[20981,21051])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=74 vec=144 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[21260,21330])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=74 vec=144 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[20981,21051])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=74 vec=144 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[21260,21330])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=74 vec=144 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[20981,21051])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=74 vec=144 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[21260,21330])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=74 vec=144 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[21260,21330])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=75 vec=149 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[21539,21609])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=75 vec=149 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[21260,21330])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=75 vec=149 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[21539,21609])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=75 vec=149 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[21260,21330])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=75 vec=149 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[21539,21609])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=75 vec=149 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[21260,21330])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=75 vec=149 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[21539,21609])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=75 vec=149 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[21260,21330])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=75 vec=149 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[21539,21609])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=75 vec=149 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[21539,21609])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=76 vec=96 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[21818,21888])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=76 vec=96 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[21539,21609])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=76 vec=96 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[21818,21888])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=76 vec=96 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[21539,21609])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=76 vec=96 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[21818,21888])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=76 vec=96 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[21539,21609])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=76 vec=96 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[21818,21888])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=76 vec=96 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[21539,21609])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=76 vec=96 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[21818,21888])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=76 vec=96 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[21818,21888])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=77 vec=92 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[22097,22167])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=77 vec=92 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[21818,21888])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=77 vec=92 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[22097,22167])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=77 vec=92 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[21818,21888])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=77 vec=92 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[22097,22167])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=77 vec=92 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[21818,21888])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=77 vec=92 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[22097,22167])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=77 vec=92 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[21818,21888])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=77 vec=92 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[22097,22167])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=77 vec=92 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[22097,22167])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=78 vec=81 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[22376,22446])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=78 vec=81 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[22097,22167])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=78 vec=81 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[22376,22446])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=78 vec=81 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[22097,22167])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=78 vec=81 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[22376,22446])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=78 vec=81 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[22097,22167])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=78 vec=81 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[22376,22446])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=78 vec=81 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[22097,22167])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=78 vec=81 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[22376,22446])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=78 vec=81 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[22376,22446])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=79 vec=483 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[22655,22725])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=79 vec=483 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[22376,22446])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=79 vec=483 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[22655,22725])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=79 vec=483 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[22376,22446])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=79 vec=483 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[22655,22725])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=79 vec=483 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[22376,22446])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=79 vec=483 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[22655,22725])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=79 vec=483 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[22376,22446])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=79 vec=483 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[22655,22725])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=79 vec=483 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[22655,22725])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=80 vec=487 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[22934,23004])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=80 vec=487 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[22655,22725])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=80 vec=487 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[22934,23004])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=80 vec=487 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[22655,22725])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=80 vec=487 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[22934,23004])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=80 vec=487 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[22655,22725])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=80 vec=487 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[22934,23004])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=80 vec=487 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[22655,22725])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=80 vec=487 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[22934,23004])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=80 vec=487 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[22934,23004])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=81 vec=124 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[23213,23283])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=81 vec=124 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[22934,23004])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=81 vec=124 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[23213,23283])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=81 vec=124 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[22934,23004])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=81 vec=124 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[23213,23283])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=81 vec=124 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[22934,23004])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=81 vec=124 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[23213,23283])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=81 vec=124 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[22934,23004])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=81 vec=124 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[23213,23283])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=81 vec=124 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[23213,23283])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=82 vec=286 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[23492,23562])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=82 vec=286 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[23213,23283])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=82 vec=286 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[23492,23562])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=82 vec=286 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[23213,23283])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=82 vec=286 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[23492,23562])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=82 vec=286 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[23213,23283])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=82 vec=286 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[23492,23562])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=82 vec=286 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[23213,23283])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=82 vec=286 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[23492,23562])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=82 vec=286 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[23492,23562])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=83 vec=300 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[23771,23841])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=83 vec=300 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[23492,23562])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=83 vec=300 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[23771,23841])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=83 vec=300 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[23492,23562])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=83 vec=300 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[23771,23841])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=83 vec=300 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[23492,23562])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=83 vec=300 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[23771,23841])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=83 vec=300 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[23492,23562])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=83 vec=300 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[23771,23841])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=83 vec=300 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[23771,23841])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=84 vec=479 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[24050,24120])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=84 vec=479 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[23771,23841])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=84 vec=479 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[24050,24120])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=84 vec=479 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[23771,23841])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=84 vec=479 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[24050,24120])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=84 vec=479 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[23771,23841])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=84 vec=479 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[24050,24120])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=84 vec=479 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[23771,23841])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=84 vec=479 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[24050,24120])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=84 vec=479 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[24050,24120])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=85 vec=334 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[24329,24399])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=85 vec=334 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[24050,24120])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=85 vec=334 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[24329,24399])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=85 vec=334 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[24050,24120])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=85 vec=334 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[24329,24399])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=85 vec=334 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[24050,24120])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=85 vec=334 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[24329,24399])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=85 vec=334 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[24050,24120])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=85 vec=334 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[24329,24399])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=85 vec=334 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[24329,24399])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=86 vec=158 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[24608,24678])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=86 vec=158 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[24329,24399])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=86 vec=158 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[24608,24678])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=86 vec=158 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[24329,24399])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=86 vec=158 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[24608,24678])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=86 vec=158 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[24329,24399])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=86 vec=158 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[24608,24678])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=86 vec=158 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[24329,24399])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=86 vec=158 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[24608,24678])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=86 vec=158 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[24608,24678])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=87 vec=93 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[24887,24957])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=87 vec=93 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[24608,24678])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=87 vec=93 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[24887,24957])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=87 vec=93 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[24608,24678])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=87 vec=93 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[24887,24957])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=87 vec=93 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[24608,24678])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=87 vec=93 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[24887,24957])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=87 vec=93 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[24608,24678])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=87 vec=93 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[24887,24957])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=87 vec=93 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[24887,24957])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=88 vec=382 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[25166,25236])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=88 vec=382 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[24887,24957])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=88 vec=382 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[25166,25236])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=88 vec=382 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[24887,24957])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=88 vec=382 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[25166,25236])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=88 vec=382 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[24887,24957])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=88 vec=382 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[25166,25236])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=88 vec=382 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[24887,24957])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=88 vec=382 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[25166,25236])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=88 vec=382 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[25166,25236])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=89 vec=220 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[25445,25515])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=89 vec=220 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[25166,25236])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=89 vec=220 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[25445,25515])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=89 vec=220 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[25166,25236])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=89 vec=220 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[25445,25515])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=89 vec=220 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[25166,25236])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=89 vec=220 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[25445,25515])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=89 vec=220 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[25166,25236])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=89 vec=220 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[25445,25515])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=89 vec=220 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[25445,25515])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=90 vec=293 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[25724,25794])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=90 vec=293 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[25445,25515])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=90 vec=293 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[25724,25794])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=90 vec=293 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[25445,25515])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=90 vec=293 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[25724,25794])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=90 vec=293 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[25445,25515])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=90 vec=293 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[25724,25794])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=90 vec=293 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[25445,25515])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=90 vec=293 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[25724,25794])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=90 vec=293 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[25724,25794])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=91 vec=121 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[26003,26073])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=91 vec=121 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[25724,25794])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=91 vec=121 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[26003,26073])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=91 vec=121 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[25724,25794])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=91 vec=121 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[26003,26073])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=91 vec=121 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[25724,25794])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=91 vec=121 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[26003,26073])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=91 vec=121 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[25724,25794])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=91 vec=121 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[26003,26073])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=91 vec=121 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[26003,26073])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=92 vec=341 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[26282,26352])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=92 vec=341 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[26003,26073])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=92 vec=341 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[26282,26352])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=92 vec=341 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[26003,26073])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=92 vec=341 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[26282,26352])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=92 vec=341 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[26003,26073])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=92 vec=341 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[26282,26352])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=92 vec=341 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[26003,26073])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=92 vec=341 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[26282,26352])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=92 vec=341 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[26282,26352])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=93 vec=378 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[26561,26631])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=93 vec=378 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[26282,26352])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=93 vec=378 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[26561,26631])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=93 vec=378 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[26282,26352])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=93 vec=378 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[26561,26631])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=93 vec=378 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[26282,26352])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=93 vec=378 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[26561,26631])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=93 vec=378 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[26282,26352])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=93 vec=378 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[26561,26631])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=93 vec=378 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[26561,26631])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=94 vec=359 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[26840,26910])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=94 vec=359 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[26561,26631])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=94 vec=359 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[26840,26910])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=94 vec=359 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[26561,26631])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=94 vec=359 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[26840,26910])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=94 vec=359 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[26561,26631])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=94 vec=359 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[26840,26910])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=94 vec=359 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[26561,26631])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=94 vec=359 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[26840,26910])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=94 vec=359 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[26840,26910])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=95 vec=289 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[27119,27189])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=95 vec=289 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[26840,26910])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=95 vec=289 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[27119,27189])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=95 vec=289 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[26840,26910])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=95 vec=289 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[27119,27189])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=95 vec=289 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[26840,26910])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=95 vec=289 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[27119,27189])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=95 vec=289 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[26840,26910])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=95 vec=289 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[27119,27189])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=95 vec=289 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[27119,27189])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=96 vec=384 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[27398,27468])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=96 vec=384 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[27119,27189])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=96 vec=384 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[27398,27468])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=96 vec=384 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[27119,27189])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=96 vec=384 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[27398,27468])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=96 vec=384 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[27119,27189])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=96 vec=384 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[27398,27468])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=96 vec=384 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[27119,27189])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=96 vec=384 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[27398,27468])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=96 vec=384 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[27398,27468])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=97 vec=238 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[27677,27747])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=97 vec=238 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[27398,27468])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=97 vec=238 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[27677,27747])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=97 vec=238 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[27398,27468])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=97 vec=238 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[27677,27747])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=97 vec=238 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[27398,27468])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=97 vec=238 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[27677,27747])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=97 vec=238 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[27398,27468])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=97 vec=238 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[27677,27747])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=97 vec=238 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[27677,27747])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=98 vec=53 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[27956,28026])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=98 vec=53 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[27677,27747])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=98 vec=53 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[27956,28026])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=98 vec=53 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[27677,27747])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=98 vec=53 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[27956,28026])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=98 vec=53 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[27677,27747])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=98 vec=53 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[27956,28026])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=98 vec=53 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[27677,27747])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=98 vec=53 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[27956,28026])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=98 vec=53 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[27956,28026])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=99 vec=243 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[28235,28305])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=99 vec=243 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[27956,28026])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=99 vec=243 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[28235,28305])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=99 vec=243 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[27956,28026])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=99 vec=243 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[28235,28305])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=99 vec=243 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[27956,28026])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=99 vec=243 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[28235,28305])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=99 vec=243 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[27956,28026])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=99 vec=243 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[28235,28305])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=99 vec=243 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[28235,28305])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=100 vec=278 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[28514,28584])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=100 vec=278 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[28235,28305])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=100 vec=278 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[28514,28584])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=100 vec=278 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[28235,28305])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=100 vec=278 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[28514,28584])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=100 vec=278 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[28235,28305])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=100 vec=278 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[28514,28584])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=100 vec=278 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[28235,28305])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=100 vec=278 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[28514,28584])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=100 vec=278 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[28514,28584])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=101 vec=218 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[28793,28863])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=101 vec=218 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[28514,28584])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=101 vec=218 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[28793,28863])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=101 vec=218 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[28514,28584])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=101 vec=218 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[28793,28863])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=101 vec=218 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[28514,28584])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=101 vec=218 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[28793,28863])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=101 vec=218 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[28514,28584])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=101 vec=218 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[28793,28863])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=101 vec=218 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[28793,28863])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=102 vec=244 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[29072,29142])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=102 vec=244 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[28793,28863])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=102 vec=244 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[29072,29142])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=102 vec=244 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[28793,28863])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=102 vec=244 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[29072,29142])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=102 vec=244 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[28793,28863])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=102 vec=244 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[29072,29142])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=102 vec=244 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[28793,28863])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=102 vec=244 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[29072,29142])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=102 vec=244 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[29072,29142])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=103 vec=307 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[29351,29421])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=103 vec=307 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[29072,29142])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=103 vec=307 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[29351,29421])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=103 vec=307 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[29072,29142])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=103 vec=307 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[29351,29421])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=103 vec=307 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[29072,29142])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=103 vec=307 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[29351,29421])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=103 vec=307 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[29072,29142])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=103 vec=307 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[29351,29421])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=103 vec=307 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[29351,29421])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=104 vec=237 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[29630,29700])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=104 vec=237 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[29351,29421])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=104 vec=237 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[29630,29700])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=104 vec=237 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[29351,29421])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=104 vec=237 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[29630,29700])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=104 vec=237 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[29351,29421])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=104 vec=237 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[29630,29700])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=104 vec=237 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[29351,29421])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=104 vec=237 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[29630,29700])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=104 vec=237 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[29630,29700])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=105 vec=249 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[29909,29979])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=105 vec=249 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[29630,29700])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=105 vec=249 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[29909,29979])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=105 vec=249 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[29630,29700])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=105 vec=249 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[29909,29979])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=105 vec=249 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[29630,29700])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=105 vec=249 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[29909,29979])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=105 vec=249 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[29630,29700])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=105 vec=249 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[29909,29979])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=105 vec=249 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[29909,29979])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=106 vec=306 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[30188,30258])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=106 vec=306 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[29909,29979])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=106 vec=306 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[30188,30258])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=106 vec=306 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[29909,29979])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=106 vec=306 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[30188,30258])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=106 vec=306 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[29909,29979])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=106 vec=306 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[30188,30258])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=106 vec=306 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[29909,29979])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=106 vec=306 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[30188,30258])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=106 vec=306 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[30188,30258])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=107 vec=383 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[30467,30537])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=107 vec=383 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[30188,30258])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=107 vec=383 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[30467,30537])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=107 vec=383 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[30188,30258])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=107 vec=383 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[30467,30537])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=107 vec=383 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[30188,30258])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=107 vec=383 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[30467,30537])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=107 vec=383 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[30188,30258])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=107 vec=383 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[30467,30537])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=107 vec=383 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[30467,30537])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=108 vec=168 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[30746,30816])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=108 vec=168 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[30467,30537])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=108 vec=168 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[30746,30816])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=108 vec=168 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[30467,30537])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=108 vec=168 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[30746,30816])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=108 vec=168 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[30467,30537])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=108 vec=168 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[30746,30816])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=108 vec=168 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[30467,30537])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=108 vec=168 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[30746,30816])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=108 vec=168 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[30746,30816])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=109 vec=54 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[31025,31095])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=109 vec=54 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[30746,30816])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=109 vec=54 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[31025,31095])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=109 vec=54 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[30746,30816])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=109 vec=54 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[31025,31095])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=109 vec=54 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[30746,30816])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=109 vec=54 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[31025,31095])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=109 vec=54 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[30746,30816])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=109 vec=54 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[31025,31095])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=109 vec=54 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[31025,31095])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=110 vec=226 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[31304,31374])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=110 vec=226 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[31025,31095])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=110 vec=226 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[31304,31374])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=110 vec=226 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[31025,31095])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=110 vec=226 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[31304,31374])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=110 vec=226 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[31025,31095])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=110 vec=226 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[31304,31374])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=110 vec=226 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[31025,31095])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=110 vec=226 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[31304,31374])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=110 vec=226 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[31304,31374])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=111 vec=277 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[31583,31653])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=111 vec=277 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[31304,31374])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=111 vec=277 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[31583,31653])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=111 vec=277 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[31304,31374])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=111 vec=277 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[31583,31653])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=111 vec=277 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[31304,31374])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=111 vec=277 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[31583,31653])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=111 vec=277 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[31304,31374])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=111 vec=277 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[31583,31653])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=111 vec=277 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[31583,31653])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=112 vec=4 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[31862,31932])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=112 vec=4 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[31583,31653])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=112 vec=4 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[31862,31932])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=112 vec=4 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[31583,31653])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=112 vec=4 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[31862,31932])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=112 vec=4 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[31583,31653])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=112 vec=4 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[31862,31932])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=112 vec=4 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[31583,31653])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=112 vec=4 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[31862,31932])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=112 vec=4 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[31862,31932])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=113 vec=145 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[32141,32211])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=113 vec=145 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[31862,31932])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=113 vec=145 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[32141,32211])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=113 vec=145 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[31862,31932])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=113 vec=145 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[32141,32211])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=113 vec=145 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[31862,31932])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=113 vec=145 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[32141,32211])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=113 vec=145 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[31862,31932])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=113 vec=145 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[32141,32211])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=113 vec=145 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[32141,32211])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=114 vec=68 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[32420,32490])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=114 vec=68 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[32141,32211])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=114 vec=68 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[32420,32490])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=114 vec=68 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[32141,32211])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=114 vec=68 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[32420,32490])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=114 vec=68 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[32141,32211])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=114 vec=68 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[32420,32490])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=114 vec=68 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[32141,32211])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=114 vec=68 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[32420,32490])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=114 vec=68 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[32420,32490])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=115 vec=448 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[32699,32769])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=115 vec=448 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[32420,32490])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=115 vec=448 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[32699,32769])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=115 vec=448 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[32420,32490])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=115 vec=448 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[32699,32769])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=115 vec=448 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[32420,32490])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=115 vec=448 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[32699,32769])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=115 vec=448 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[32420,32490])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=115 vec=448 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[32699,32769])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=115 vec=448 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[32699,32769])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=116 vec=314 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[32978,33048])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=116 vec=314 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[32699,32769])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=116 vec=314 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[32978,33048])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=116 vec=314 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[32699,32769])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=116 vec=314 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[32978,33048])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=116 vec=314 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[32699,32769])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=116 vec=314 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[32978,33048])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=116 vec=314 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[32699,32769])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=116 vec=314 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[32978,33048])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=116 vec=314 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[32978,33048])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=117 vec=370 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[33257,33327])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=117 vec=370 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[32978,33048])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=117 vec=370 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[33257,33327])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=117 vec=370 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[32978,33048])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=117 vec=370 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[33257,33327])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=117 vec=370 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[32978,33048])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=117 vec=370 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[33257,33327])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=117 vec=370 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[32978,33048])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=117 vec=370 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[33257,33327])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=117 vec=370 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[33257,33327])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=118 vec=182 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[33536,33606])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=118 vec=182 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[33257,33327])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=118 vec=182 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[33536,33606])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=118 vec=182 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[33257,33327])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=118 vec=182 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[33536,33606])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=118 vec=182 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[33257,33327])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=118 vec=182 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[33536,33606])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=118 vec=182 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[33257,33327])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=118 vec=182 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[33536,33606])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=118 vec=182 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[33536,33606])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=119 vec=126 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[33815,33885])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=119 vec=126 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[33536,33606])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=119 vec=126 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[33815,33885])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=119 vec=126 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[33536,33606])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=119 vec=126 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[33815,33885])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=119 vec=126 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[33536,33606])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=119 vec=126 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[33815,33885])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=119 vec=126 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[33536,33606])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=119 vec=126 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[33815,33885])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=119 vec=126 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[33815,33885])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=120 vec=372 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[34094,34164])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=120 vec=372 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[33815,33885])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=120 vec=372 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[34094,34164])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=120 vec=372 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[33815,33885])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=120 vec=372 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[34094,34164])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=120 vec=372 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[33815,33885])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=120 vec=372 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[34094,34164])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=120 vec=372 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[33815,33885])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=120 vec=372 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[34094,34164])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=120 vec=372 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[34094,34164])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=121 vec=440 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[34373,34443])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=121 vec=440 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[34094,34164])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=121 vec=440 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[34373,34443])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=121 vec=440 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[34094,34164])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=121 vec=440 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[34373,34443])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=121 vec=440 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[34094,34164])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=121 vec=440 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[34373,34443])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=121 vec=440 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[34094,34164])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=121 vec=440 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[34373,34443])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=121 vec=440 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[34373,34443])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=122 vec=439 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[34652,34722])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=122 vec=439 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[34373,34443])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=122 vec=439 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[34652,34722])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=122 vec=439 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[34373,34443])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=122 vec=439 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[34652,34722])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=122 vec=439 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[34373,34443])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=122 vec=439 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[34652,34722])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=122 vec=439 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[34373,34443])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=122 vec=439 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[34652,34722])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=122 vec=439 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[34652,34722])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=123 vec=71 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[34931,35001])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=123 vec=71 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[34652,34722])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=123 vec=71 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[34931,35001])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=123 vec=71 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[34652,34722])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=123 vec=71 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[34931,35001])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=123 vec=71 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[34652,34722])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=123 vec=71 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[34931,35001])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=123 vec=71 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[34652,34722])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=123 vec=71 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[34931,35001])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=123 vec=71 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[34931,35001])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=124 vec=364 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[35210,35280])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=124 vec=364 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[34931,35001])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=124 vec=364 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[35210,35280])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=124 vec=364 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[34931,35001])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=124 vec=364 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[35210,35280])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=124 vec=364 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[34931,35001])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=124 vec=364 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[35210,35280])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=124 vec=364 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[34931,35001])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=124 vec=364 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[35210,35280])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=124 vec=364 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[35210,35280])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=125 vec=443 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[35489,35559])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=125 vec=443 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[35210,35280])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=125 vec=443 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[35489,35559])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=125 vec=443 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[35210,35280])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=125 vec=443 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[35489,35559])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=125 vec=443 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[35210,35280])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=125 vec=443 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[35489,35559])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=125 vec=443 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[35210,35280])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=125 vec=443 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[35489,35559])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=125 vec=443 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[35489,35559])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=126 vec=95 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[35768,35838])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=126 vec=95 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[35489,35559])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=126 vec=95 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[35768,35838])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=126 vec=95 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[35489,35559])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=126 vec=95 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[35768,35838])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=126 vec=95 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[35489,35559])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=126 vec=95 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[35768,35838])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=126 vec=95 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[35489,35559])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=126 vec=95 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[35768,35838])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=126 vec=95 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[35768,35838])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=127 vec=114 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[36047,36117])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=127 vec=114 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[35768,35838])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=127 vec=114 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[36047,36117])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=127 vec=114 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[35768,35838])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=127 vec=114 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[36047,36117])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=127 vec=114 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[35768,35838])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=127 vec=114 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[36047,36117])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=127 vec=114 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[35768,35838])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=127 vec=114 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[36047,36117])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=127 vec=114 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[36047,36117])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=128 vec=469 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[36326,36396])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=128 vec=469 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[36047,36117])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=128 vec=469 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[36326,36396])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=128 vec=469 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[36047,36117])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=128 vec=469 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[36326,36396])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=128 vec=469 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[36047,36117])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=128 vec=469 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[36326,36396])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=128 vec=469 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[36047,36117])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=128 vec=469 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[36326,36396])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK confirm_handout_c3 k=128 vec=469 reg c4 expected=1 measured=$&m"
end
echo "CHKVEC k=128 vec=469 done"
echo "FUNC_RESULT confirm_handout_c3 checks=$&nchk failures=$&nfail"

.endc
.end
