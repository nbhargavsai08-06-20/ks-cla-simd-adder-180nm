* rca4_confirm_T710_c1_tb.sp - RCA baseline registered CLA, all 512 inputs, T = 710 ps (Bhargav 2025102032)
* Vector k (vectors_512.json, seed 2025102032) is applied at k*T + 100 ps, captured at (k+0.5)T,
* and its result is captured by the output register at (k+1.5)T.
* Checks: core output (output-register D) over [(k+1.2)T,(k+1.45)T] and registered Q over
* [(k+2.2)T,(k+2.45)T]; valid levels > 1.62 V or < 0.18 V of the expected value (A+B+Cin).
.include ../given_by_prof/TSMC_180nm.txt
.include ../04_spice/cla4/lib/cells_4f.sp
.include lib/rca4_core.sp
.include lib/rca4_reg.sp
.param lambda=0.09u
.param lch={2*lambda}
.param ldiff=0
.param supply=1.8
.temp 27

VDDI vddi 0 {supply}
VDDC vddc 0 {supply}
VDDO vddo 0 {supply}
VDDL vddl 0 {supply}

VCLK clk 0 PULSE(0 {supply} 3.300000e-10 5.000e-11 5.000e-11 3.050000e-10 7.100000e-10)

VA0 a0 0 PWL(0.000000n 0 0.785000n 0 0.835000n {supply} 1.495000n {supply} 1.545000n 0 2.915000n 0 2.965000n {supply} 4.335000n {supply} 4.385000n 0 5.045000n 0 5.095000n {supply} 5.755000n {supply} 5.805000n 0 6.465000n 0 6.515000n {supply} 7.175000n {supply} 7.225000n 0 7.885000n 0 7.935000n {supply} 8.595000n {supply} 8.645000n 0 10.725000n 0 10.775000n {supply} 12.145000n {supply} 12.195000n 0 12.855000n 0 12.905000n {supply} 14.275000n {supply} 14.325000n 0 15.695000n 0 15.745000n {supply} 17.115000n {supply} 17.165000n 0 17.825000n 0 17.875000n {supply} 19.955000n {supply} 20.005000n 0 20.665000n 0 20.715000n {supply} 21.375000n {supply} 21.425000n 0 23.505000n 0 23.555000n {supply} 27.055000n {supply} 27.105000n 0 27.765000n 0 27.815000n {supply} 28.475000n {supply} 28.525000n 0 29.185000n 0 29.235000n {supply} 29.895000n {supply} 29.945000n 0 30.605000n 0 30.655000n {supply} 32.735000n {supply} 32.785000n 0 33.445000n 0 33.495000n {supply} 34.155000n {supply} 34.205000n 0 35.575000n 0 35.625000n {supply} 36.995000n {supply} 37.045000n 0 37.705000n 0 37.755000n {supply} 39.125000n {supply} 39.175000n 0 40.545000n 0 40.595000n {supply} 41.255000n {supply} 41.305000n 0 44.805000n 0 44.855000n {supply} 50.485000n {supply} 50.535000n 0 51.195000n 0 51.245000n {supply} 51.905000n {supply} 51.955000n 0 52.615000n 0 52.665000n {supply} 54.035000n {supply} 54.085000n 0 54.745000n 0 54.795000n {supply} 56.165000n {supply} 56.215000n 0 57.585000n 0 57.635000n {supply} 58.295000n {supply} 58.345000n 0 59.005000n 0 59.055000n {supply} 59.715000n {supply} 59.765000n 0 61.135000n 0 61.185000n {supply} 61.845000n {supply} 61.895000n 0 62.555000n 0 62.605000n {supply} 63.265000n {supply} 63.315000n 0 65.395000n 0 65.445000n {supply} 66.815000n {supply} 66.865000n 0 67.525000n 0 67.575000n {supply} 71.785000n {supply} 71.835000n 0 72.495000n 0 72.545000n {supply} 74.625000n {supply} 74.675000n 0 75.335000n 0 75.385000n {supply} 76.045000n {supply} 76.095000n 0 77.465000n 0 77.515000n {supply} 78.175000n {supply} 78.225000n 0 78.885000n 0 78.935000n {supply} 79.595000n {supply} 79.645000n 0 81.015000n 0 81.065000n {supply} 81.725000n {supply} 81.775000n 0 82.435000n 0 82.485000n {supply} 85.275000n {supply} 85.325000n 0 88.825000n 0 88.875000n {supply} 89.535000n {supply} 89.585000n 0 90.955000n 0 91.005000n {supply})
VA1 a1 0 PWL(0.000000n {supply} 2.205000n {supply} 2.255000n 0 3.625000n 0 3.675000n {supply} 4.335000n {supply} 4.385000n 0 5.045000n 0 5.095000n {supply} 5.755000n {supply} 5.805000n 0 7.885000n 0 7.935000n {supply} 8.595000n {supply} 8.645000n 0 9.305000n 0 9.355000n {supply} 10.015000n {supply} 10.065000n 0 11.435000n 0 11.485000n {supply} 12.145000n {supply} 12.195000n 0 12.855000n 0 12.905000n {supply} 15.695000n {supply} 15.745000n 0 17.825000n 0 17.875000n {supply} 19.245000n {supply} 19.295000n 0 19.955000n 0 20.005000n {supply} 20.665000n {supply} 20.715000n 0 22.085000n 0 22.135000n {supply} 25.635000n {supply} 25.685000n 0 27.055000n 0 27.105000n {supply} 32.735000n {supply} 32.785000n 0 33.445000n 0 33.495000n {supply} 34.155000n {supply} 34.205000n 0 34.865000n 0 34.915000n {supply} 36.285000n {supply} 36.335000n 0 37.705000n 0 37.755000n {supply} 38.415000n {supply} 38.465000n 0 39.125000n 0 39.175000n {supply} 40.545000n {supply} 40.595000n 0 41.255000n 0 41.305000n {supply} 41.965000n {supply} 42.015000n 0 44.805000n 0 44.855000n {supply} 49.775000n {supply} 49.825000n 0 51.905000n 0 51.955000n {supply} 56.165000n {supply} 56.215000n 0 56.875000n 0 56.925000n {supply} 58.295000n {supply} 58.345000n 0 59.715000n 0 59.765000n {supply} 61.845000n {supply} 61.895000n 0 62.555000n 0 62.605000n {supply} 63.265000n {supply} 63.315000n 0 64.685000n 0 64.735000n {supply} 66.105000n {supply} 66.155000n 0 66.815000n 0 66.865000n {supply} 68.235000n {supply} 68.285000n 0 68.945000n 0 68.995000n {supply} 70.365000n {supply} 70.415000n 0 71.785000n 0 71.835000n {supply} 73.915000n {supply} 73.965000n 0 74.625000n 0 74.675000n {supply} 76.045000n {supply} 76.095000n 0 76.755000n 0 76.805000n {supply} 77.465000n {supply} 77.515000n 0 78.885000n 0 78.935000n {supply} 80.305000n {supply} 80.355000n 0 81.725000n 0 81.775000n {supply} 82.435000n {supply} 82.485000n 0 83.855000n 0 83.905000n {supply} 84.565000n {supply} 84.615000n 0 85.275000n 0 85.325000n {supply} 86.695000n {supply} 86.745000n 0 90.245000n 0 90.295000n {supply})
VA2 a2 0 PWL(0.000000n 0 1.495000n 0 1.545000n {supply} 2.915000n {supply} 2.965000n 0 5.045000n 0 5.095000n {supply} 6.465000n {supply} 6.515000n 0 9.305000n 0 9.355000n {supply} 10.015000n {supply} 10.065000n 0 10.725000n 0 10.775000n {supply} 11.435000n {supply} 11.485000n 0 12.855000n 0 12.905000n {supply} 13.565000n {supply} 13.615000n 0 14.275000n 0 14.325000n {supply} 15.695000n {supply} 15.745000n 0 18.535000n 0 18.585000n {supply} 20.665000n {supply} 20.715000n 0 22.795000n 0 22.845000n {supply} 23.505000n {supply} 23.555000n 0 24.215000n 0 24.265000n {supply} 24.925000n {supply} 24.975000n 0 25.635000n 0 25.685000n {supply} 26.345000n {supply} 26.395000n 0 31.315000n 0 31.365000n {supply} 32.025000n {supply} 32.075000n 0 33.445000n 0 33.495000n {supply} 34.865000n {supply} 34.915000n 0 36.285000n 0 36.335000n {supply} 36.995000n {supply} 37.045000n 0 37.705000n 0 37.755000n {supply} 38.415000n {supply} 38.465000n 0 39.125000n 0 39.175000n {supply} 41.965000n {supply} 42.015000n 0 42.675000n 0 42.725000n {supply} 43.385000n {supply} 43.435000n 0 44.805000n 0 44.855000n {supply} 45.515000n {supply} 45.565000n 0 47.645000n 0 47.695000n {supply} 48.355000n {supply} 48.405000n 0 49.065000n 0 49.115000n {supply} 53.325000n {supply} 53.375000n 0 54.035000n 0 54.085000n {supply} 54.745000n {supply} 54.795000n 0 59.715000n 0 59.765000n {supply} 60.425000n {supply} 60.475000n 0 61.135000n 0 61.185000n {supply} 62.555000n {supply} 62.605000n 0 63.265000n 0 63.315000n {supply} 63.975000n {supply} 64.025000n 0 64.685000n 0 64.735000n {supply} 66.815000n {supply} 66.865000n 0 69.655000n 0 69.705000n {supply} 70.365000n {supply} 70.415000n 0 72.495000n 0 72.545000n {supply} 73.915000n {supply} 73.965000n 0 75.335000n 0 75.385000n {supply} 76.755000n {supply} 76.805000n 0 77.465000n 0 77.515000n {supply} 78.885000n {supply} 78.935000n 0 79.595000n 0 79.645000n {supply} 80.305000n {supply} 80.355000n 0 81.725000n 0 81.775000n {supply} 82.435000n {supply} 82.485000n 0 83.145000n 0 83.195000n {supply} 85.275000n {supply} 85.325000n 0 86.695000n 0 86.745000n {supply} 88.115000n {supply} 88.165000n 0 89.535000n 0 89.585000n {supply})
VA3 a3 0 PWL(0.000000n {supply} 2.205000n {supply} 2.255000n 0 2.915000n 0 2.965000n {supply} 4.335000n {supply} 4.385000n 0 5.045000n 0 5.095000n {supply} 6.465000n {supply} 6.515000n 0 7.885000n 0 7.935000n {supply} 10.015000n {supply} 10.065000n 0 10.725000n 0 10.775000n {supply} 11.435000n {supply} 11.485000n 0 13.565000n 0 13.615000n {supply} 14.275000n {supply} 14.325000n 0 14.985000n 0 15.035000n {supply} 15.695000n {supply} 15.745000n 0 17.825000n 0 17.875000n {supply} 18.535000n {supply} 18.585000n 0 19.955000n 0 20.005000n {supply} 22.085000n {supply} 22.135000n 0 22.795000n 0 22.845000n {supply} 23.505000n {supply} 23.555000n 0 24.215000n 0 24.265000n {supply} 26.345000n {supply} 26.395000n 0 27.055000n 0 27.105000n {supply} 27.765000n {supply} 27.815000n 0 28.475000n 0 28.525000n {supply} 29.185000n {supply} 29.235000n 0 29.895000n 0 29.945000n {supply} 31.315000n {supply} 31.365000n 0 32.735000n 0 32.785000n {supply} 34.865000n {supply} 34.915000n 0 35.575000n 0 35.625000n {supply} 36.285000n {supply} 36.335000n 0 36.995000n 0 37.045000n {supply} 37.705000n {supply} 37.755000n 0 40.545000n 0 40.595000n {supply} 42.675000n {supply} 42.725000n 0 43.385000n 0 43.435000n {supply} 45.515000n {supply} 45.565000n 0 47.645000n 0 47.695000n {supply} 48.355000n {supply} 48.405000n 0 51.195000n 0 51.245000n {supply} 53.325000n {supply} 53.375000n 0 56.875000n 0 56.925000n {supply} 59.005000n {supply} 59.055000n 0 60.425000n 0 60.475000n {supply} 61.135000n {supply} 61.185000n 0 61.845000n 0 61.895000n {supply} 63.265000n {supply} 63.315000n 0 63.975000n 0 64.025000n {supply} 66.815000n {supply} 66.865000n 0 67.525000n 0 67.575000n {supply} 68.945000n {supply} 68.995000n 0 70.365000n 0 70.415000n {supply} 71.075000n {supply} 71.125000n 0 71.785000n 0 71.835000n {supply} 72.495000n {supply} 72.545000n 0 74.625000n 0 74.675000n {supply} 75.335000n {supply} 75.385000n 0 76.045000n 0 76.095000n {supply} 77.465000n {supply} 77.515000n 0 78.175000n 0 78.225000n {supply} 79.595000n {supply} 79.645000n 0 80.305000n 0 80.355000n {supply} 82.435000n {supply} 82.485000n 0 83.145000n 0 83.195000n {supply} 84.565000n {supply} 84.615000n 0 85.275000n 0 85.325000n {supply} 85.985000n {supply} 86.035000n 0 86.695000n 0 86.745000n {supply} 87.405000n {supply} 87.455000n 0 88.825000n 0 88.875000n {supply} 90.245000n {supply} 90.295000n 0)
VB0 b0 0 PWL(0.000000n 0 3.625000n 0 3.675000n {supply} 5.045000n {supply} 5.095000n 0 8.595000n 0 8.645000n {supply} 9.305000n {supply} 9.355000n 0 10.015000n 0 10.065000n {supply} 14.275000n {supply} 14.325000n 0 15.695000n 0 15.745000n {supply} 16.405000n {supply} 16.455000n 0 19.245000n 0 19.295000n {supply} 24.215000n {supply} 24.265000n 0 24.925000n 0 24.975000n {supply} 25.635000n {supply} 25.685000n 0 27.765000n 0 27.815000n {supply} 28.475000n {supply} 28.525000n 0 29.895000n 0 29.945000n {supply} 30.605000n {supply} 30.655000n 0 32.735000n 0 32.785000n {supply} 33.445000n {supply} 33.495000n 0 35.575000n 0 35.625000n {supply} 36.285000n {supply} 36.335000n 0 40.545000n 0 40.595000n {supply} 41.965000n {supply} 42.015000n 0 44.805000n 0 44.855000n {supply} 45.515000n {supply} 45.565000n 0 47.645000n 0 47.695000n {supply} 48.355000n {supply} 48.405000n 0 49.065000n 0 49.115000n {supply} 51.905000n {supply} 51.955000n 0 52.615000n 0 52.665000n {supply} 53.325000n {supply} 53.375000n 0 55.455000n 0 55.505000n {supply} 56.165000n {supply} 56.215000n 0 59.715000n 0 59.765000n {supply} 60.425000n {supply} 60.475000n 0 61.845000n 0 61.895000n {supply} 62.555000n {supply} 62.605000n 0 63.975000n 0 64.025000n {supply} 64.685000n {supply} 64.735000n 0 66.105000n 0 66.155000n {supply} 66.815000n {supply} 66.865000n 0 67.525000n 0 67.575000n {supply} 68.235000n {supply} 68.285000n 0 69.655000n 0 69.705000n {supply} 70.365000n {supply} 70.415000n 0 71.075000n 0 71.125000n {supply} 71.785000n {supply} 71.835000n 0 72.495000n 0 72.545000n {supply} 76.045000n {supply} 76.095000n 0 77.465000n 0 77.515000n {supply} 78.175000n {supply} 78.225000n 0 79.595000n 0 79.645000n {supply} 81.015000n {supply} 81.065000n 0 81.725000n 0 81.775000n {supply} 82.435000n {supply} 82.485000n 0 84.565000n 0 84.615000n {supply} 85.275000n {supply} 85.325000n 0 87.405000n 0 87.455000n {supply} 89.535000n {supply} 89.585000n 0 90.245000n 0 90.295000n {supply} 90.955000n {supply} 91.005000n 0)
VB1 b1 0 PWL(0.000000n 0 0.785000n 0 0.835000n {supply} 2.205000n {supply} 2.255000n 0 2.915000n 0 2.965000n {supply} 5.045000n {supply} 5.095000n 0 10.725000n 0 10.775000n {supply} 11.435000n {supply} 11.485000n 0 12.145000n 0 12.195000n {supply} 12.855000n {supply} 12.905000n 0 14.985000n 0 15.035000n {supply} 16.405000n {supply} 16.455000n 0 17.115000n 0 17.165000n {supply} 17.825000n {supply} 17.875000n 0 18.535000n 0 18.585000n {supply} 20.665000n {supply} 20.715000n 0 22.085000n 0 22.135000n {supply} 23.505000n {supply} 23.555000n 0 24.215000n 0 24.265000n {supply} 24.925000n {supply} 24.975000n 0 25.635000n 0 25.685000n {supply} 28.475000n {supply} 28.525000n 0 29.895000n 0 29.945000n {supply} 30.605000n {supply} 30.655000n 0 32.025000n 0 32.075000n {supply} 36.285000n {supply} 36.335000n 0 39.835000n 0 39.885000n {supply} 41.965000n {supply} 42.015000n 0 42.675000n 0 42.725000n {supply} 43.385000n {supply} 43.435000n 0 44.095000n 0 44.145000n {supply} 45.515000n {supply} 45.565000n 0 46.225000n 0 46.275000n {supply} 46.935000n {supply} 46.985000n 0 50.485000n 0 50.535000n {supply} 51.195000n {supply} 51.245000n 0 52.615000n 0 52.665000n {supply} 56.165000n {supply} 56.215000n 0 58.295000n 0 58.345000n {supply} 59.715000n {supply} 59.765000n 0 60.425000n 0 60.475000n {supply} 61.135000n {supply} 61.185000n 0 61.845000n 0 61.895000n {supply} 63.975000n {supply} 64.025000n 0 64.685000n 0 64.735000n {supply} 65.395000n {supply} 65.445000n 0 66.815000n 0 66.865000n {supply} 68.945000n {supply} 68.995000n 0 69.655000n 0 69.705000n {supply} 70.365000n {supply} 70.415000n 0 72.495000n 0 72.545000n {supply} 74.625000n {supply} 74.675000n 0 77.465000n 0 77.515000n {supply} 78.885000n {supply} 78.935000n 0 82.435000n 0 82.485000n {supply} 83.145000n {supply} 83.195000n 0 83.855000n 0 83.905000n {supply} 85.275000n {supply} 85.325000n 0 86.695000n 0 86.745000n {supply} 87.405000n {supply} 87.455000n 0 88.825000n 0 88.875000n {supply})
VB2 b2 0 PWL(0.000000n {supply} 0.785000n {supply} 0.835000n 0 3.625000n 0 3.675000n {supply} 6.465000n {supply} 6.515000n 0 14.985000n 0 15.035000n {supply} 17.825000n {supply} 17.875000n 0 19.245000n 0 19.295000n {supply} 19.955000n {supply} 20.005000n 0 21.375000n 0 21.425000n {supply} 22.085000n {supply} 22.135000n 0 25.635000n 0 25.685000n {supply} 26.345000n {supply} 26.395000n 0 29.185000n 0 29.235000n {supply} 29.895000n {supply} 29.945000n 0 33.445000n 0 33.495000n {supply} 34.865000n {supply} 34.915000n 0 35.575000n 0 35.625000n {supply} 36.285000n {supply} 36.335000n 0 38.415000n 0 38.465000n {supply} 39.835000n {supply} 39.885000n 0 40.545000n 0 40.595000n {supply} 41.255000n {supply} 41.305000n 0 41.965000n 0 42.015000n {supply} 44.095000n {supply} 44.145000n 0 46.935000n 0 46.985000n {supply} 47.645000n {supply} 47.695000n 0 48.355000n 0 48.405000n {supply} 49.775000n {supply} 49.825000n 0 51.905000n 0 51.955000n {supply} 54.035000n {supply} 54.085000n 0 55.455000n 0 55.505000n {supply} 56.875000n {supply} 56.925000n 0 57.585000n 0 57.635000n {supply} 59.005000n {supply} 59.055000n 0 59.715000n 0 59.765000n {supply} 60.425000n {supply} 60.475000n 0 62.555000n 0 62.605000n {supply} 63.265000n {supply} 63.315000n 0 63.975000n 0 64.025000n {supply} 64.685000n {supply} 64.735000n 0 66.105000n 0 66.155000n {supply} 66.815000n {supply} 66.865000n 0 67.525000n 0 67.575000n {supply} 68.235000n {supply} 68.285000n 0 69.655000n 0 69.705000n {supply} 70.365000n {supply} 70.415000n 0 71.075000n 0 71.125000n {supply} 73.205000n {supply} 73.255000n 0 73.915000n 0 73.965000n {supply} 76.045000n {supply} 76.095000n 0 78.175000n 0 78.225000n {supply} 79.595000n {supply} 79.645000n 0 81.015000n 0 81.065000n {supply} 82.435000n {supply} 82.485000n 0 83.855000n 0 83.905000n {supply} 87.405000n {supply} 87.455000n 0 88.115000n 0 88.165000n {supply} 88.825000n {supply} 88.875000n 0)
VB3 b3 0 PWL(0.000000n 0 1.495000n 0 1.545000n {supply} 2.915000n {supply} 2.965000n 0 5.755000n 0 5.805000n {supply} 6.465000n {supply} 6.515000n 0 8.595000n 0 8.645000n {supply} 9.305000n {supply} 9.355000n 0 10.725000n 0 10.775000n {supply} 12.855000n {supply} 12.905000n 0 14.275000n 0 14.325000n {supply} 14.985000n {supply} 15.035000n 0 17.115000n 0 17.165000n {supply} 19.245000n {supply} 19.295000n 0 20.665000n 0 20.715000n {supply} 21.375000n {supply} 21.425000n 0 22.085000n 0 22.135000n {supply} 23.505000n {supply} 23.555000n 0 24.215000n 0 24.265000n {supply} 25.635000n {supply} 25.685000n 0 26.345000n 0 26.395000n {supply} 27.055000n {supply} 27.105000n 0 28.475000n 0 28.525000n {supply} 29.185000n {supply} 29.235000n 0 29.895000n 0 29.945000n {supply} 30.605000n {supply} 30.655000n 0 32.025000n 0 32.075000n {supply} 34.865000n {supply} 34.915000n 0 36.995000n 0 37.045000n {supply} 37.705000n {supply} 37.755000n 0 39.125000n 0 39.175000n {supply} 40.545000n {supply} 40.595000n 0 41.255000n 0 41.305000n {supply} 41.965000n {supply} 42.015000n 0 42.675000n 0 42.725000n {supply} 45.515000n {supply} 45.565000n 0 46.935000n 0 46.985000n {supply} 48.355000n {supply} 48.405000n 0 49.065000n 0 49.115000n {supply} 50.485000n {supply} 50.535000n 0 51.905000n 0 51.955000n {supply} 53.325000n {supply} 53.375000n 0 55.455000n 0 55.505000n {supply} 56.165000n {supply} 56.215000n 0 56.875000n 0 56.925000n {supply} 57.585000n {supply} 57.635000n 0 59.005000n 0 59.055000n {supply} 61.845000n {supply} 61.895000n 0 63.265000n 0 63.315000n {supply} 63.975000n {supply} 64.025000n 0 66.815000n 0 66.865000n {supply} 75.335000n {supply} 75.385000n 0 76.045000n 0 76.095000n {supply} 76.755000n {supply} 76.805000n 0 77.465000n 0 77.515000n {supply} 80.305000n {supply} 80.355000n 0 81.015000n 0 81.065000n {supply} 81.725000n {supply} 81.775000n 0 85.985000n 0 86.035000n {supply} 86.695000n {supply} 86.745000n 0 87.405000n 0 87.455000n {supply})
VCIN cin 0 PWL(0.000000n 0 0.785000n 0 0.835000n {supply} 1.495000n {supply} 1.545000n 0 2.205000n 0 2.255000n {supply} 2.915000n {supply} 2.965000n 0 3.625000n 0 3.675000n {supply} 4.335000n {supply} 4.385000n 0 5.045000n 0 5.095000n {supply} 5.755000n {supply} 5.805000n 0 6.465000n 0 6.515000n {supply} 7.885000n {supply} 7.935000n 0 8.595000n 0 8.645000n {supply} 10.725000n {supply} 10.775000n 0 12.855000n 0 12.905000n {supply} 14.275000n {supply} 14.325000n 0 14.985000n 0 15.035000n {supply} 15.695000n {supply} 15.745000n 0 17.115000n 0 17.165000n {supply} 17.825000n {supply} 17.875000n 0 19.955000n 0 20.005000n {supply} 21.375000n {supply} 21.425000n 0 24.215000n 0 24.265000n {supply} 25.635000n {supply} 25.685000n 0 26.345000n 0 26.395000n {supply} 27.055000n {supply} 27.105000n 0 28.475000n 0 28.525000n {supply} 29.185000n {supply} 29.235000n 0 29.895000n 0 29.945000n {supply} 32.735000n {supply} 32.785000n 0 36.285000n 0 36.335000n {supply} 36.995000n {supply} 37.045000n 0 38.415000n 0 38.465000n {supply} 39.125000n {supply} 39.175000n 0 39.835000n 0 39.885000n {supply} 41.965000n {supply} 42.015000n 0 44.095000n 0 44.145000n {supply} 46.935000n {supply} 46.985000n 0 48.355000n 0 48.405000n {supply} 51.195000n {supply} 51.245000n 0 53.325000n 0 53.375000n {supply} 54.035000n {supply} 54.085000n 0 55.455000n 0 55.505000n {supply} 56.165000n {supply} 56.215000n 0 57.585000n 0 57.635000n {supply} 58.295000n {supply} 58.345000n 0 61.135000n 0 61.185000n {supply} 63.265000n {supply} 63.315000n 0 63.975000n 0 64.025000n {supply} 64.685000n {supply} 64.735000n 0 66.105000n 0 66.155000n {supply} 66.815000n {supply} 66.865000n 0 68.235000n 0 68.285000n {supply} 68.945000n {supply} 68.995000n 0 69.655000n 0 69.705000n {supply} 71.075000n {supply} 71.125000n 0 71.785000n 0 71.835000n {supply} 72.495000n {supply} 72.545000n 0 73.915000n 0 73.965000n {supply} 76.045000n {supply} 76.095000n 0 76.755000n 0 76.805000n {supply} 77.465000n {supply} 77.515000n 0 78.175000n 0 78.225000n {supply} 78.885000n {supply} 78.935000n 0 80.305000n 0 80.355000n {supply} 81.015000n {supply} 81.065000n 0 81.725000n 0 81.775000n {supply} 82.435000n {supply} 82.485000n 0 83.145000n 0 83.195000n {supply} 83.855000n {supply} 83.905000n 0 84.565000n 0 84.615000n {supply} 86.695000n {supply} 86.745000n 0 87.405000n 0 87.455000n {supply} 88.115000n {supply} 88.165000n 0 89.535000n 0 89.585000n {supply})

XDUT a0 a1 a2 a3 b0 b1 b2 b3 cin clk q0 q1 q2 q3 qc vddi vddc vddo 0 rca4_reg
* revised F3: handout 20λ/10λ inverter on each registered Sum Q; FO1 measurement load on Cout Q
XLS0 q0 l0 vddl 0 inv
XLS1 q1 l1 vddl 0 inv
XLS2 q2 l2 vddl 0 inv
XLS3 q3 l3 vddl 0 inv
XLCO qc lc vddl 0 inv

.save v(clk) v(xdut.qa0) v(xdut.qa1) v(xdut.qa2) v(xdut.qa3) v(xdut.qb0) v(xdut.qb1) v(xdut.qb2) v(xdut.qb3) v(xdut.qcin) v(xdut.s0) v(xdut.s1) v(xdut.s2) v(xdut.s3) v(xdut.c4) v(q0) v(q1) v(q2) v(q3) v(qc) i(vddi) i(vddc) i(vddo) i(vddl)
.tran 1e-12 92.6550n
.control
run
set curplottitle="Bhargav-2025102032-RCAbase-confirm_T710_c1"
* (no raw file for confirmation runs)
linearize
let nfail = 0
let nchk = 0
let nfreg = 0
let nfcore = 0
let m = mean(v(xdut.s0)[1562,1740])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=1 vec=299 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[2272,2450])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=1 vec=299 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[1562,1740])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=1 vec=299 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[2272,2450])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=1 vec=299 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[1562,1740])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=1 vec=299 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[2272,2450])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=1 vec=299 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[1562,1740])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=1 vec=299 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[2272,2450])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=1 vec=299 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[1562,1740])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=1 vec=299 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[2272,2450])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=1 vec=299 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[2272,2450])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=2 vec=174 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[2982,3160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=2 vec=174 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[2272,2450])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=2 vec=174 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[2982,3160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=2 vec=174 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[2272,2450])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=2 vec=174 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[2982,3160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=2 vec=174 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[2272,2450])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=2 vec=174 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[2982,3160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=2 vec=174 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[2272,2450])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=2 vec=174 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[2982,3160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=2 vec=174 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[2982,3160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=3 vec=388 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[3692,3870])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=3 vec=388 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[2982,3160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=3 vec=388 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[3692,3870])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=3 vec=388 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[2982,3160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=3 vec=388 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[3692,3870])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=3 vec=388 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[2982,3160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=3 vec=388 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[3692,3870])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=3 vec=388 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[2982,3160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=3 vec=388 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[3692,3870])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=3 vec=388 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[3692,3870])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=4 vec=41 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[4402,4580])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=4 vec=41 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[3692,3870])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=4 vec=41 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[4402,4580])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=4 vec=41 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[3692,3870])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=4 vec=41 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[4402,4580])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=4 vec=41 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[3692,3870])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=4 vec=41 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[4402,4580])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=4 vec=41 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[3692,3870])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=4 vec=41 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[4402,4580])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=4 vec=41 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[4402,4580])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=5 vec=379 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[5112,5290])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=5 vec=379 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[4402,4580])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=5 vec=379 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[5112,5290])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=5 vec=379 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[4402,4580])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=5 vec=379 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[5112,5290])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=5 vec=379 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[4402,4580])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=5 vec=379 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[5112,5290])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=5 vec=379 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[4402,4580])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=5 vec=379 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[5112,5290])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=5 vec=379 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[5112,5290])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=6 vec=112 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[5822,6000])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=6 vec=112 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[5112,5290])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=6 vec=112 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[5822,6000])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=6 vec=112 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[5112,5290])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=6 vec=112 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[5822,6000])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=6 vec=112 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[5112,5290])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=6 vec=112 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[5822,6000])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=6 vec=112 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[5112,5290])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=6 vec=112 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[5822,6000])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=6 vec=112 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[5822,6000])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=7 vec=335 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[6532,6710])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=7 vec=335 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[5822,6000])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=7 vec=335 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[6532,6710])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=7 vec=335 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[5822,6000])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=7 vec=335 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[6532,6710])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=7 vec=335 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[5822,6000])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=7 vec=335 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[6532,6710])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=7 vec=335 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[5822,6000])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=7 vec=335 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[6532,6710])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=7 vec=335 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[6532,6710])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=8 vec=204 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[7242,7420])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=8 vec=204 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[6532,6710])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=8 vec=204 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[7242,7420])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=8 vec=204 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[6532,6710])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=8 vec=204 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[7242,7420])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=8 vec=204 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[6532,6710])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=8 vec=204 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[7242,7420])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=8 vec=204 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[6532,6710])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=8 vec=204 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[7242,7420])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=8 vec=204 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[7242,7420])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=9 vec=257 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[7952,8130])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=9 vec=257 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[7242,7420])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=9 vec=257 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[7952,8130])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=9 vec=257 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[7242,7420])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=9 vec=257 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[7952,8130])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=9 vec=257 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[7242,7420])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=9 vec=257 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[7952,8130])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=9 vec=257 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[7242,7420])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=9 vec=257 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[7952,8130])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=9 vec=257 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[7952,8130])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=10 vec=256 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[8662,8840])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=10 vec=256 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[7952,8130])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=10 vec=256 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[8662,8840])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=10 vec=256 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[7952,8130])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=10 vec=256 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[8662,8840])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=10 vec=256 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[7952,8130])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=10 vec=256 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[8662,8840])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=10 vec=256 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[7952,8130])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=10 vec=256 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[8662,8840])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=10 vec=256 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[8662,8840])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=11 vec=11 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[9372,9550])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=11 vec=11 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[8662,8840])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=11 vec=11 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[9372,9550])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=11 vec=11 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[8662,8840])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=11 vec=11 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[9372,9550])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=11 vec=11 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[8662,8840])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=11 vec=11 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[9372,9550])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=11 vec=11 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[8662,8840])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=11 vec=11 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[9372,9550])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=11 vec=11 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[9372,9550])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=12 vec=408 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[10082,10260])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=12 vec=408 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[9372,9550])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=12 vec=408 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[10082,10260])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=12 vec=408 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[9372,9550])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=12 vec=408 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[10082,10260])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=12 vec=408 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[9372,9550])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=12 vec=408 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[10082,10260])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=12 vec=408 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[9372,9550])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=12 vec=408 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[10082,10260])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=12 vec=408 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[10082,10260])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=13 vec=270 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[10792,10970])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=13 vec=270 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[10082,10260])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=13 vec=270 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[10792,10970])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=13 vec=270 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[10082,10260])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=13 vec=270 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[10792,10970])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=13 vec=270 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[10082,10260])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=13 vec=270 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[10792,10970])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=13 vec=270 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[10082,10260])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=13 vec=270 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[10792,10970])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=13 vec=270 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[10792,10970])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=14 vec=272 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[11502,11680])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=14 vec=272 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[10792,10970])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=14 vec=272 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[11502,11680])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=14 vec=272 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[10792,10970])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=14 vec=272 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[11502,11680])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=14 vec=272 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[10792,10970])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=14 vec=272 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[11502,11680])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=14 vec=272 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[10792,10970])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=14 vec=272 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[11502,11680])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=14 vec=272 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[11502,11680])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=15 vec=189 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[12212,12390])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=15 vec=189 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[11502,11680])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=15 vec=189 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[12212,12390])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=15 vec=189 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[11502,11680])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=15 vec=189 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[12212,12390])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=15 vec=189 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[11502,11680])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=15 vec=189 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[12212,12390])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=15 vec=189 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[11502,11680])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=15 vec=189 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[12212,12390])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=15 vec=189 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[12212,12390])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=16 vec=147 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[12922,13100])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=16 vec=147 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[12212,12390])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=16 vec=147 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[12922,13100])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=16 vec=147 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[12212,12390])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=16 vec=147 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[12922,13100])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=16 vec=147 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[12212,12390])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=16 vec=147 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[12922,13100])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=16 vec=147 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[12212,12390])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=16 vec=147 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[12922,13100])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=16 vec=147 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[12922,13100])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=17 vec=176 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[13632,13810])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=17 vec=176 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[12922,13100])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=17 vec=176 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[13632,13810])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=17 vec=176 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[12922,13100])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=17 vec=176 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[13632,13810])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=17 vec=176 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[12922,13100])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=17 vec=176 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[13632,13810])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=17 vec=176 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[12922,13100])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=17 vec=176 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[13632,13810])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=17 vec=176 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[13632,13810])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=18 vec=279 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[14342,14520])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=18 vec=279 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[13632,13810])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=18 vec=279 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[14342,14520])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=18 vec=279 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[13632,13810])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=18 vec=279 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[14342,14520])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=18 vec=279 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[13632,13810])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=18 vec=279 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[14342,14520])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=18 vec=279 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[13632,13810])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=18 vec=279 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[14342,14520])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=18 vec=279 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[14342,14520])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=19 vec=283 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[15052,15230])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=19 vec=283 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[14342,14520])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=19 vec=283 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[15052,15230])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=19 vec=283 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[14342,14520])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=19 vec=283 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[15052,15230])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=19 vec=283 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[14342,14520])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=19 vec=283 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[15052,15230])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=19 vec=283 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[14342,14520])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=19 vec=283 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[15052,15230])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=19 vec=283 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[15052,15230])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=20 vec=134 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[15762,15940])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=20 vec=134 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[15052,15230])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=20 vec=134 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[15762,15940])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=20 vec=134 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[15052,15230])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=20 vec=134 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[15762,15940])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=20 vec=134 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[15052,15230])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=20 vec=134 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[15762,15940])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=20 vec=134 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[15052,15230])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=20 vec=134 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[15762,15940])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=20 vec=134 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[15762,15939])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=21 vec=366 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[16472,16650])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=21 vec=366 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[15762,15939])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=21 vec=366 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[16472,16650])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=21 vec=366 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[15762,15939])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=21 vec=366 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[16472,16650])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=21 vec=366 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[15762,15939])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=21 vec=366 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[16472,16650])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=21 vec=366 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[15762,15939])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=21 vec=366 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[16472,16650])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=21 vec=366 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[16472,16650])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=22 vec=113 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[17182,17360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=22 vec=113 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[16472,16650])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=22 vec=113 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[17182,17360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=22 vec=113 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[16472,16650])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=22 vec=113 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[17182,17360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=22 vec=113 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[16472,16650])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=22 vec=113 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[17182,17360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=22 vec=113 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[16472,16650])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=22 vec=113 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[17182,17360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=22 vec=113 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[17182,17360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=23 vec=65 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[17892,18070])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=23 vec=65 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[17182,17360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=23 vec=65 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[17892,18070])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=23 vec=65 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[17182,17360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=23 vec=65 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[17892,18070])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=23 vec=65 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[17182,17360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=23 vec=65 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[17892,18070])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=23 vec=65 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[17182,17360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=23 vec=65 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[17892,18070])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=23 vec=65 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[17892,18070])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=24 vec=480 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[18602,18780])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=24 vec=480 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[17892,18070])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=24 vec=480 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[18602,18780])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=24 vec=480 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[17892,18070])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=24 vec=480 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[18602,18780])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=24 vec=480 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[17892,18070])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=24 vec=480 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[18602,18780])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=24 vec=480 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[17892,18070])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=24 vec=480 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[18602,18780])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=24 vec=480 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[18602,18780])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=25 vec=139 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[19312,19490])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=25 vec=139 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[18602,18780])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=25 vec=139 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[19312,19490])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=25 vec=139 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[18602,18780])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=25 vec=139 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[19312,19490])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=25 vec=139 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[18602,18780])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=25 vec=139 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[19312,19490])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=25 vec=139 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[18602,18780])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=25 vec=139 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[19312,19490])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=25 vec=139 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[19312,19490])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=26 vec=167 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[20022,20200])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=26 vec=167 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[19312,19490])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=26 vec=167 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[20022,20200])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=26 vec=167 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[19312,19490])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=26 vec=167 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[20022,20200])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=26 vec=167 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[19312,19490])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=26 vec=167 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[20022,20200])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=26 vec=167 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[19312,19490])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=26 vec=167 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[20022,20200])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=26 vec=167 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[20022,20200])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=27 vec=117 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[20732,20910])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=27 vec=117 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[20022,20200])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=27 vec=117 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[20732,20910])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=27 vec=117 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[20022,20200])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=27 vec=117 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[20732,20910])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=27 vec=117 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[20022,20200])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=27 vec=117 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[20732,20910])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=27 vec=117 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[20022,20200])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=27 vec=117 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[20732,20910])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=27 vec=117 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[20732,20910])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=28 vec=318 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[21442,21620])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=28 vec=318 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[20732,20910])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=28 vec=318 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[21442,21620])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=28 vec=318 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[20732,20910])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=28 vec=318 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[21442,21620])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=28 vec=318 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[20732,20910])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=28 vec=318 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[21442,21620])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=28 vec=318 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[20732,20910])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=28 vec=318 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[21442,21620])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=28 vec=318 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[21442,21620])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=29 vec=409 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[22152,22330])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=29 vec=409 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[21442,21620])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=29 vec=409 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[22152,22330])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=29 vec=409 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[21442,21620])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=29 vec=409 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[22152,22330])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=29 vec=409 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[21442,21620])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=29 vec=409 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[22152,22330])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=29 vec=409 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[21442,21620])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=29 vec=409 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[22152,22330])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=29 vec=409 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[22152,22330])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=30 vec=88 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[22862,23040])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=30 vec=88 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[22152,22330])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=30 vec=88 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[22862,23040])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=30 vec=88 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[22152,22330])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=30 vec=88 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[22862,23040])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=30 vec=88 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[22152,22330])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=30 vec=88 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[22862,23040])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=30 vec=88 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[22152,22330])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=30 vec=88 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[22862,23040])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=30 vec=88 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[22862,23040])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=31 vec=178 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[23572,23750])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=31 vec=178 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[22862,23040])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=31 vec=178 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[23572,23750])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=31 vec=178 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[22862,23040])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=31 vec=178 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[23572,23750])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=31 vec=178 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[22862,23040])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=31 vec=178 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[23572,23750])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=31 vec=178 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[22862,23040])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=31 vec=178 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[23572,23750])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=31 vec=178 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[23572,23750])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=32 vec=190 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[24282,24460])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=32 vec=190 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[23572,23750])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=32 vec=190 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[24282,24460])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=32 vec=190 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[23572,23750])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=32 vec=190 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[24282,24460])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=32 vec=190 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[23572,23750])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=32 vec=190 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[24282,24460])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=32 vec=190 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[23572,23750])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=32 vec=190 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[24282,24460])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=32 vec=190 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[24282,24460])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=33 vec=19 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[24992,25170])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=33 vec=19 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[24282,24460])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=33 vec=19 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[24992,25170])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=33 vec=19 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[24282,24460])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=33 vec=19 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[24992,25170])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=33 vec=19 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[24282,24460])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=33 vec=19 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[24992,25170])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=33 vec=19 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[24282,24460])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=33 vec=19 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[24992,25170])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=33 vec=19 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[24992,25170])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=34 vec=431 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[25702,25880])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=34 vec=431 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[24992,25170])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=34 vec=431 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[25702,25880])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=34 vec=431 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[24992,25170])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=34 vec=431 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[25702,25880])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=34 vec=431 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[24992,25170])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=34 vec=431 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[25702,25880])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=34 vec=431 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[24992,25170])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=34 vec=431 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[25702,25880])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=34 vec=431 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[25702,25880])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=35 vec=411 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[26412,26590])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=35 vec=411 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[25702,25880])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=35 vec=411 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[26412,26590])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=35 vec=411 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[25702,25880])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=35 vec=411 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[26412,26590])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=35 vec=411 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[25702,25880])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=35 vec=411 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[26412,26590])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=35 vec=411 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[25702,25880])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=35 vec=411 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[26412,26590])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=35 vec=411 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[26412,26590])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=36 vec=109 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[27122,27300])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=36 vec=109 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[26412,26590])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=36 vec=109 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[27122,27300])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=36 vec=109 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[26412,26590])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=36 vec=109 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[27122,27300])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=36 vec=109 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[26412,26590])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=36 vec=109 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[27122,27300])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=36 vec=109 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[26412,26590])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=36 vec=109 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[27122,27300])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=36 vec=109 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[27122,27300])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=37 vec=417 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[27832,28010])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=37 vec=417 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[27122,27300])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=37 vec=417 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[27832,28010])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=37 vec=417 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[27122,27300])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=37 vec=417 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[27832,28010])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=37 vec=417 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[27122,27300])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=37 vec=417 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[27832,28010])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=37 vec=417 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[27122,27300])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=37 vec=417 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[27832,28010])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=37 vec=417 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[27832,28010])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=38 vec=42 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[28542,28720])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=38 vec=42 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[27832,28010])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=38 vec=42 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[28542,28720])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=38 vec=42 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[27832,28010])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=38 vec=42 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[28542,28720])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=38 vec=42 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[27832,28010])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=38 vec=42 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[28542,28720])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=38 vec=42 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[27832,28010])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=38 vec=42 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[28542,28720])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=38 vec=42 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[28542,28720])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=39 vec=51 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[29252,29430])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=39 vec=51 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[28542,28720])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=39 vec=51 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[29252,29430])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=39 vec=51 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[28542,28720])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=39 vec=51 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[29252,29430])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=39 vec=51 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[28542,28720])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=39 vec=51 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[29252,29430])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=39 vec=51 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[28542,28720])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=39 vec=51 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[29252,29430])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=39 vec=51 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[29252,29430])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=40 vec=394 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[29962,30140])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=40 vec=394 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[29252,29430])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=40 vec=394 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[29962,30140])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=40 vec=394 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[29252,29430])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=40 vec=394 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[29962,30140])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=40 vec=394 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[29252,29430])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=40 vec=394 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[29962,30140])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=40 vec=394 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[29252,29430])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=40 vec=394 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[29962,30140])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=40 vec=394 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[29962,30140])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=41 vec=67 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[30672,30850])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=41 vec=67 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[29962,30140])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=41 vec=67 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[30672,30850])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=41 vec=67 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[29962,30140])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=41 vec=67 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[30672,30850])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=41 vec=67 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[29962,30140])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=41 vec=67 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[30672,30850])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=41 vec=67 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[29962,30140])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=41 vec=67 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[30672,30850])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=41 vec=67 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[30672,30850])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=42 vec=442 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[31382,31560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=42 vec=442 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[30672,30850])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=42 vec=442 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[31382,31560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=42 vec=442 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[30672,30850])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=42 vec=442 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[31382,31560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=42 vec=442 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[30672,30850])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=42 vec=442 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[31382,31560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=42 vec=442 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[30672,30850])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=42 vec=442 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[31382,31560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=42 vec=442 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[31382,31560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=43 vec=267 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[32092,32269])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=43 vec=267 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[31382,31560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=43 vec=267 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[32092,32269])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=43 vec=267 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[31382,31560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=43 vec=267 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[32092,32269])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=43 vec=267 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[31382,31560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=43 vec=267 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[32092,32269])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=43 vec=267 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[31382,31560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=43 vec=267 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[32092,32269])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=43 vec=267 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[32092,32270])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=44 vec=263 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[32802,32980])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=44 vec=263 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[32092,32270])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=44 vec=263 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[32802,32980])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=44 vec=263 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[32092,32270])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=44 vec=263 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[32802,32980])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=44 vec=263 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[32092,32270])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=44 vec=263 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[32802,32980])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=44 vec=263 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[32092,32270])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=44 vec=263 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[32802,32980])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=44 vec=263 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[32802,32980])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=45 vec=419 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[33512,33690])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=45 vec=419 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[32802,32980])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=45 vec=419 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[33512,33690])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=45 vec=419 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[32802,32980])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=45 vec=419 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[33512,33690])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=45 vec=419 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[32802,32980])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=45 vec=419 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[33512,33690])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=45 vec=419 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[32802,32980])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=45 vec=419 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[33512,33690])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=45 vec=419 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[33512,33690])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=46 vec=184 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[34222,34400])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=46 vec=184 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[33512,33690])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=46 vec=184 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[34222,34400])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=46 vec=184 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[33512,33690])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=46 vec=184 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[34222,34400])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=46 vec=184 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[33512,33690])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=46 vec=184 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[34222,34400])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=46 vec=184 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[33512,33690])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=46 vec=184 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[34222,34400])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=46 vec=184 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[34222,34400])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=47 vec=239 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[34932,35110])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=47 vec=239 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[34222,34400])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=47 vec=239 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[34932,35110])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=47 vec=239 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[34222,34400])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=47 vec=239 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[34932,35110])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=47 vec=239 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[34222,34400])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=47 vec=239 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[34932,35110])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=47 vec=239 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[34222,34400])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=47 vec=239 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[34932,35110])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=47 vec=239 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[34932,35110])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=48 vec=236 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[35642,35820])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=48 vec=236 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[34932,35110])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=48 vec=236 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[35642,35820])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=48 vec=236 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[34932,35110])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=48 vec=236 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[35642,35820])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=48 vec=236 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[34932,35110])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=48 vec=236 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[35642,35820])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=48 vec=236 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[34932,35110])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=48 vec=236 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[35642,35820])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=48 vec=236 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[35642,35820])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=49 vec=34 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[36352,36530])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=49 vec=34 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[35642,35820])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=49 vec=34 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[36352,36530])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=49 vec=34 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[35642,35820])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=49 vec=34 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[36352,36530])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=49 vec=34 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[35642,35820])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=49 vec=34 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[36352,36530])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=49 vec=34 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[35642,35820])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=49 vec=34 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[36352,36530])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=49 vec=34 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[36352,36530])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=50 vec=123 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[37062,37240])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=50 vec=123 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[36352,36530])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=50 vec=123 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[37062,37240])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=50 vec=123 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[36352,36530])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=50 vec=123 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[37062,37240])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=50 vec=123 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[36352,36530])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=50 vec=123 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[37062,37240])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=50 vec=123 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[36352,36530])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=50 vec=123 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[37062,37240])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=50 vec=123 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[37062,37240])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=51 vec=261 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[37772,37950])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=51 vec=261 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[37062,37240])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=51 vec=261 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[37772,37950])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=51 vec=261 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[37062,37240])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=51 vec=261 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[37772,37950])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=51 vec=261 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[37062,37240])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=51 vec=261 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[37772,37950])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=51 vec=261 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[37062,37240])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=51 vec=261 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[37772,37950])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=51 vec=261 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[37772,37950])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=52 vec=136 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[38482,38660])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=52 vec=136 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[37772,37950])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=52 vec=136 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[38482,38660])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=52 vec=136 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[37772,37950])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=52 vec=136 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[38482,38660])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=52 vec=136 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[37772,37950])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=52 vec=136 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[38482,38660])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=52 vec=136 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[37772,37950])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=52 vec=136 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[38482,38660])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=52 vec=136 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[38482,38660])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=53 vec=7 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[39192,39370])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=53 vec=7 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[38482,38660])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=53 vec=7 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[39192,39370])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=53 vec=7 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[38482,38660])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=53 vec=7 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[39192,39370])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=53 vec=7 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[38482,38660])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=53 vec=7 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[39192,39370])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=53 vec=7 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[38482,38660])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=53 vec=7 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[39192,39370])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=53 vec=7 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[39192,39370])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=54 vec=321 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[39902,40080])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=54 vec=321 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[39192,39370])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=54 vec=321 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[39902,40080])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=54 vec=321 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[39192,39370])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=54 vec=321 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[39902,40080])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=54 vec=321 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[39192,39370])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=54 vec=321 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[39902,40080])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=54 vec=321 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[39192,39370])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=54 vec=321 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[39902,40080])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=54 vec=321 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[39902,40080])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=55 vec=198 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[40612,40790])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=55 vec=198 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[39902,40080])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=55 vec=198 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[40612,40790])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=55 vec=198 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[39902,40080])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=55 vec=198 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[40612,40790])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=55 vec=198 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[39902,40080])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=55 vec=198 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[40612,40790])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=55 vec=198 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[39902,40080])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=55 vec=198 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[40612,40790])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=55 vec=198 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[40612,40790])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=56 vec=422 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[41322,41500])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=56 vec=422 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[40612,40790])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=56 vec=422 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[41322,41500])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=56 vec=422 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[40612,40790])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=56 vec=422 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[41322,41500])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=56 vec=422 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[40612,40790])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=56 vec=422 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[41322,41500])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=56 vec=422 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[40612,40790])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=56 vec=422 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[41322,41500])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=56 vec=422 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[41322,41500])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=57 vec=381 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[42032,42210])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=57 vec=381 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[41322,41500])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=57 vec=381 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[42032,42210])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=57 vec=381 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[41322,41500])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=57 vec=381 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[42032,42210])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=57 vec=381 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[41322,41500])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=57 vec=381 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[42032,42210])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=57 vec=381 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[41322,41500])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=57 vec=381 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[42032,42210])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=57 vec=381 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[42032,42210])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=58 vec=446 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[42742,42920])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=58 vec=446 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[42032,42210])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=58 vec=446 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[42742,42920])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=58 vec=446 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[42032,42210])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=58 vec=446 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[42742,42920])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=58 vec=446 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[42032,42210])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=58 vec=446 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[42742,42920])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=58 vec=446 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[42032,42210])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=58 vec=446 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[42742,42920])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=58 vec=446 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[42742,42920])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=59 vec=72 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[43452,43630])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=59 vec=72 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[42742,42920])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=59 vec=72 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[43452,43630])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=59 vec=72 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[42742,42920])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=59 vec=72 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[43452,43630])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=59 vec=72 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[42742,42920])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=59 vec=72 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[43452,43630])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=59 vec=72 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[42742,42920])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=59 vec=72 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[43452,43630])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=59 vec=72 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[43452,43630])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=60 vec=228 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[44162,44340])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=60 vec=228 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[43452,43630])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=60 vec=228 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[44162,44340])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=60 vec=228 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[43452,43630])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=60 vec=228 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[44162,44340])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=60 vec=228 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[43452,43630])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=60 vec=228 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[44162,44340])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=60 vec=228 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[43452,43630])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=60 vec=228 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[44162,44340])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=60 vec=228 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[44162,44340])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=61 vec=200 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[44872,45050])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=61 vec=200 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[44162,44340])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=61 vec=200 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[44872,45050])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=61 vec=200 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[44162,44340])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=61 vec=200 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[44872,45050])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=61 vec=200 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[44162,44340])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=61 vec=200 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[44872,45050])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=61 vec=200 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[44162,44340])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=61 vec=200 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[44872,45050])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=61 vec=200 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[44872,45050])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=62 vec=424 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[45582,45760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=62 vec=424 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[44872,45050])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=62 vec=424 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[45582,45760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=62 vec=424 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[44872,45050])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=62 vec=424 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[45582,45760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=62 vec=424 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[44872,45050])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=62 vec=424 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[45582,45760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=62 vec=424 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[44872,45050])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=62 vec=424 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[45582,45760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=62 vec=424 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[45582,45760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=63 vec=447 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[46292,46470])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=63 vec=447 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[45582,45760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=63 vec=447 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[46292,46470])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=63 vec=447 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[45582,45760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=63 vec=447 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[46292,46470])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=63 vec=447 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[45582,45760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=63 vec=447 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[46292,46470])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=63 vec=447 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[45582,45760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=63 vec=447 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[46292,46470])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=63 vec=447 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[46292,46470])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=64 vec=259 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[47002,47180])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=64 vec=259 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[46292,46470])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=64 vec=259 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[47002,47180])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=64 vec=259 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[46292,46470])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=64 vec=259 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[47002,47180])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=64 vec=259 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[46292,46470])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=64 vec=259 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[47002,47180])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=64 vec=259 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[46292,46470])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=64 vec=259 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[47002,47180])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=64 vec=259 reg c4 expected=0 measured=$&m"
end
echo "CHKVEC k=64 vec=259 done"
let m = mean(v(xdut.s0)[47002,47180])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=65 vec=291 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[47712,47890])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=65 vec=291 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[47002,47180])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=65 vec=291 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[47712,47890])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=65 vec=291 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[47002,47180])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=65 vec=291 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[47712,47890])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=65 vec=291 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[47002,47180])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=65 vec=291 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[47712,47890])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=65 vec=291 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[47002,47180])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=65 vec=291 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[47712,47890])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=65 vec=291 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[47712,47890])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=66 vec=195 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[48422,48600])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=66 vec=195 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[47712,47890])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=66 vec=195 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[48422,48600])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=66 vec=195 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[47712,47890])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=66 vec=195 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[48422,48600])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=66 vec=195 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[47712,47890])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=66 vec=195 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[48422,48600])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=66 vec=195 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[47712,47890])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=66 vec=195 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[48422,48600])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=66 vec=195 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[48422,48600])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=67 vec=159 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[49132,49310])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=67 vec=159 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[48422,48600])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=67 vec=159 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[49132,49310])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=67 vec=159 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[48422,48600])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=67 vec=159 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[49132,49310])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=67 vec=159 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[48422,48600])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=67 vec=159 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[49132,49310])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=67 vec=159 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[48422,48600])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=67 vec=159 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[49132,49310])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=67 vec=159 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[49132,49310])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=68 vec=323 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[49842,50020])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=68 vec=323 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[49132,49310])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=68 vec=323 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[49842,50020])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=68 vec=323 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[49132,49310])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=68 vec=323 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[49842,50020])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=68 vec=323 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[49132,49310])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=68 vec=323 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[49842,50020])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=68 vec=323 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[49132,49310])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=68 vec=323 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[49842,50020])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=68 vec=323 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[49842,50020])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=69 vec=471 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[50552,50730])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=69 vec=471 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[49842,50020])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=69 vec=471 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[50552,50730])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=69 vec=471 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[49842,50020])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=69 vec=471 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[50552,50730])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=69 vec=471 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[49842,50020])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=69 vec=471 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[50552,50730])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=69 vec=471 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[49842,50020])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=69 vec=471 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[50552,50730])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=69 vec=471 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[50552,50730])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=70 vec=405 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[51262,51440])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=70 vec=405 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[50552,50730])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=70 vec=405 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[51262,51440])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=70 vec=405 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[50552,50730])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=70 vec=405 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[51262,51440])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=70 vec=405 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[50552,50730])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=70 vec=405 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[51262,51440])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=70 vec=405 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[50552,50730])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=70 vec=405 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[51262,51440])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=70 vec=405 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[51262,51440])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=71 vec=308 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[51972,52150])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=71 vec=308 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[51262,51440])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=71 vec=308 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[51972,52150])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=71 vec=308 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[51262,51440])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=71 vec=308 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[51972,52150])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=71 vec=308 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[51262,51440])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=71 vec=308 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[51972,52150])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=71 vec=308 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[51262,51440])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=71 vec=308 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[51972,52150])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=71 vec=308 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[51972,52150])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=72 vec=29 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[52682,52860])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=72 vec=29 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[51972,52150])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=72 vec=29 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[52682,52860])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=72 vec=29 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[51972,52150])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=72 vec=29 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[52682,52860])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=72 vec=29 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[51972,52150])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=72 vec=29 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[52682,52860])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=72 vec=29 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[51972,52150])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=72 vec=29 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[52682,52860])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=72 vec=29 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[52682,52860])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=73 vec=206 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[53392,53570])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=73 vec=206 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[52682,52860])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=73 vec=206 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[53392,53570])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=73 vec=206 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[52682,52860])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=73 vec=206 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[53392,53570])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=73 vec=206 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[52682,52860])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=73 vec=206 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[53392,53570])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=73 vec=206 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[52682,52860])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=73 vec=206 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[53392,53570])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=73 vec=206 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[53392,53570])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=74 vec=255 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[54102,54280])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=74 vec=255 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[53392,53570])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=74 vec=255 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[54102,54280])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=74 vec=255 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[53392,53570])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=74 vec=255 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[54102,54280])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=74 vec=255 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[53392,53570])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=74 vec=255 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[54102,54280])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=74 vec=255 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[53392,53570])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=74 vec=255 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[54102,54280])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=74 vec=255 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[54102,54280])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=75 vec=355 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[54812,54990])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=75 vec=355 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[54102,54280])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=75 vec=355 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[54812,54990])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=75 vec=355 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[54102,54280])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=75 vec=355 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[54812,54990])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=75 vec=355 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[54102,54280])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=75 vec=355 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[54812,54990])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=75 vec=355 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[54102,54280])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=75 vec=355 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[54812,54990])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=75 vec=355 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[54812,54990])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=76 vec=38 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[55522,55700])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=76 vec=38 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[54812,54990])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=76 vec=38 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[55522,55700])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=76 vec=38 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[54812,54990])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=76 vec=38 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[55522,55700])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=76 vec=38 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[54812,54990])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=76 vec=38 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[55522,55700])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=76 vec=38 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[54812,54990])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=76 vec=38 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[55522,55700])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=76 vec=38 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[55522,55700])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=77 vec=35 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[56232,56410])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=77 vec=35 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[55522,55700])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=77 vec=35 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[56232,56410])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=77 vec=35 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[55522,55700])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=77 vec=35 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[56232,56410])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=77 vec=35 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[55522,55700])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=77 vec=35 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[56232,56410])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=77 vec=35 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[55522,55700])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=77 vec=35 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[56232,56410])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=77 vec=35 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[56232,56410])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=78 vec=499 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[56942,57120])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=78 vec=499 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[56232,56410])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=78 vec=499 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[56942,57120])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=78 vec=499 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[56232,56410])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=78 vec=499 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[56942,57120])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=78 vec=499 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[56232,56410])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=78 vec=499 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[56942,57120])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=78 vec=499 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[56232,56410])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=78 vec=499 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[56942,57120])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=78 vec=499 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[56942,57120])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=79 vec=64 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[57652,57830])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=79 vec=64 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[56942,57120])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=79 vec=64 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[57652,57830])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=79 vec=64 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[56942,57120])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=79 vec=64 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[57652,57830])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=79 vec=64 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[56942,57120])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=79 vec=64 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[57652,57830])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=79 vec=64 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[56942,57120])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=79 vec=64 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[57652,57830])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=79 vec=64 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[57652,57830])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=80 vec=138 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[58362,58540])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=80 vec=138 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[57652,57830])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=80 vec=138 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[58362,58540])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=80 vec=138 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[57652,57830])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=80 vec=138 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[58362,58540])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=80 vec=138 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[57652,57830])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=80 vec=138 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[58362,58540])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=80 vec=138 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[57652,57830])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=80 vec=138 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[58362,58540])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=80 vec=138 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[58362,58540])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=81 vec=331 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[59072,59250])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=81 vec=331 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[58362,58540])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=81 vec=331 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[59072,59250])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=81 vec=331 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[58362,58540])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=81 vec=331 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[59072,59250])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=81 vec=331 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[58362,58540])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=81 vec=331 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[59072,59250])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=81 vec=331 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[58362,58540])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=81 vec=331 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[59072,59250])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=81 vec=331 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[59072,59250])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=82 vec=104 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[59782,59960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=82 vec=104 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[59072,59250])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=82 vec=104 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[59782,59960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=82 vec=104 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[59072,59250])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=82 vec=104 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[59782,59960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=82 vec=104 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[59072,59250])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=82 vec=104 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[59782,59960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=82 vec=104 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[59072,59250])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=82 vec=104 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[59782,59960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=82 vec=104 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[59782,59960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=83 vec=161 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[60492,60670])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=83 vec=161 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[59782,59960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=83 vec=161 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[60492,60670])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=83 vec=161 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[59782,59960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=83 vec=161 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[60492,60670])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=83 vec=161 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[59782,59960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=83 vec=161 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[60492,60670])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=83 vec=161 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[59782,59960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=83 vec=161 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[60492,60670])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=83 vec=161 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[60492,60670])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=84 vec=214 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[61202,61380])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=84 vec=214 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[60492,60670])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=84 vec=214 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[61202,61380])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=84 vec=214 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[60492,60670])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=84 vec=214 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[61202,61380])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=84 vec=214 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[60492,60670])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=84 vec=214 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[61202,61380])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=84 vec=214 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[60492,60670])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=84 vec=214 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[61202,61380])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=84 vec=214 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[61202,61380])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=85 vec=170 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[61912,62089])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=85 vec=170 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[61202,61380])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=85 vec=170 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[61912,62089])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=85 vec=170 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[61202,61380])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=85 vec=170 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[61912,62089])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=85 vec=170 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[61202,61380])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=85 vec=170 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[61912,62089])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=85 vec=170 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[61202,61380])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=85 vec=170 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[61912,62089])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=85 vec=170 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[61912,62090])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=86 vec=391 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[62622,62800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=86 vec=391 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[61912,62090])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=86 vec=391 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[62622,62800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=86 vec=391 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[61912,62090])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=86 vec=391 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[62622,62800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=86 vec=391 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[61912,62090])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=86 vec=391 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[62622,62800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=86 vec=391 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[61912,62090])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=86 vec=391 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[62622,62800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=86 vec=391 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[62622,62800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=87 vec=316 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[63332,63510])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=87 vec=316 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[62622,62800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=87 vec=316 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[63332,63510])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=87 vec=316 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[62622,62800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=87 vec=316 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[63332,63510])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=87 vec=316 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[62622,62800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=87 vec=316 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[63332,63510])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=87 vec=316 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[62622,62800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=87 vec=316 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[63332,63510])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=87 vec=316 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[63332,63510])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=88 vec=363 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[64042,64220])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=88 vec=363 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[63332,63510])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=88 vec=363 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[64042,64220])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=88 vec=363 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[63332,63510])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=88 vec=363 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[64042,64220])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=88 vec=363 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[63332,63510])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=88 vec=363 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[64042,64220])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=88 vec=363 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[63332,63510])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=88 vec=363 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[64042,64220])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=88 vec=363 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[64042,64220])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=89 vec=164 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[64752,64930])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=89 vec=164 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[64042,64220])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=89 vec=164 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[64752,64930])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=89 vec=164 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[64042,64220])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=89 vec=164 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[64752,64930])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=89 vec=164 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[64042,64220])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=89 vec=164 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[64752,64930])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=89 vec=164 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[64042,64220])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=89 vec=164 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[64752,64930])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=89 vec=164 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[64752,64930])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=90 vec=344 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[65462,65640])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=90 vec=344 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[64752,64930])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=90 vec=344 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[65462,65640])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=90 vec=344 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[64752,64930])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=90 vec=344 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[65462,65640])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=90 vec=344 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[64752,64930])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=90 vec=344 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[65462,65640])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=90 vec=344 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[64752,64930])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=90 vec=344 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[65462,65640])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=90 vec=344 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[65462,65640])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=91 vec=46 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[66172,66350])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=91 vec=46 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[65462,65640])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=91 vec=46 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[66172,66350])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=91 vec=46 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[65462,65640])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=91 vec=46 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[66172,66350])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=91 vec=46 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[65462,65640])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=91 vec=46 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[66172,66350])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=91 vec=46 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[65462,65640])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=91 vec=46 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[66172,66350])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=91 vec=46 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[66172,66350])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=92 vec=15 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[66882,67060])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=92 vec=15 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[66172,66350])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=92 vec=15 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[66882,67060])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=92 vec=15 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[66172,66350])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=92 vec=15 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[66882,67060])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=92 vec=15 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[66172,66350])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=92 vec=15 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[66882,67060])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=92 vec=15 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[66172,66350])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=92 vec=15 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[66882,67060])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=92 vec=15 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[66882,67060])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=93 vec=349 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[67592,67770])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=93 vec=349 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[66882,67060])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=93 vec=349 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[67592,67770])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=93 vec=349 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[66882,67060])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=93 vec=349 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[67592,67770])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=93 vec=349 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[66882,67060])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=93 vec=349 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[67592,67770])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=93 vec=349 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[66882,67060])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=93 vec=349 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[67592,67770])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=93 vec=349 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[67592,67770])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=94 vec=162 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[68302,68480])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=94 vec=162 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[67592,67770])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=94 vec=162 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[68302,68480])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=94 vec=162 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[67592,67770])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=94 vec=162 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[68302,68480])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=94 vec=162 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[67592,67770])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=94 vec=162 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[68302,68480])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=94 vec=162 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[67592,67770])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=94 vec=162 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[68302,68480])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=94 vec=162 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[68302,68480])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=95 vec=251 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[69012,69190])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=95 vec=251 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[68302,68480])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=95 vec=251 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[69012,69190])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=95 vec=251 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[68302,68480])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=95 vec=251 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[69012,69190])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=95 vec=251 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[68302,68480])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=95 vec=251 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[69012,69190])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=95 vec=251 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[68302,68480])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=95 vec=251 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[69012,69190])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=95 vec=251 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[69012,69190])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=96 vec=425 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[69722,69900])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=96 vec=425 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[69012,69190])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=96 vec=425 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[69722,69900])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=96 vec=425 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[69012,69190])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=96 vec=425 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[69722,69900])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=96 vec=425 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[69012,69190])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=96 vec=425 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[69722,69900])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=96 vec=425 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[69012,69190])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=96 vec=425 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[69722,69900])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=96 vec=425 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[69722,69900])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=97 vec=131 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[70432,70610])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=97 vec=131 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[69722,69900])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=97 vec=131 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[70432,70610])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=97 vec=131 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[69722,69900])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=97 vec=131 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[70432,70610])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=97 vec=131 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[69722,69900])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=97 vec=131 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[70432,70610])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=97 vec=131 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[69722,69900])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=97 vec=131 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[70432,70610])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=97 vec=131 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[70432,70610])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=98 vec=503 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[71142,71320])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=98 vec=503 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[70432,70610])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=98 vec=503 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[71142,71320])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=98 vec=503 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[70432,70610])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=98 vec=503 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[71142,71320])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=98 vec=503 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[70432,70610])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=98 vec=503 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[71142,71320])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=98 vec=503 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[70432,70610])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=98 vec=503 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[71142,71320])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=98 vec=503 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[71142,71320])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=99 vec=393 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[71852,72030])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=99 vec=393 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[71142,71320])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=99 vec=393 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[71852,72030])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=99 vec=393 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[71142,71320])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=99 vec=393 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[71852,72030])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=99 vec=393 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[71142,71320])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=99 vec=393 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[71852,72030])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=99 vec=393 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[71142,71320])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=99 vec=393 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[71852,72030])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=99 vec=393 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[71852,72030])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=100 vec=209 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[72562,72740])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=100 vec=209 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[71852,72030])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=100 vec=209 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[72562,72740])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=100 vec=209 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[71852,72030])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=100 vec=209 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[72562,72740])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=100 vec=209 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[71852,72030])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=100 vec=209 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[72562,72740])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=100 vec=209 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[71852,72030])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=100 vec=209 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[72562,72740])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=100 vec=209 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[72562,72740])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=101 vec=458 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[73272,73450])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=101 vec=458 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[72562,72740])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=101 vec=458 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[73272,73450])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=101 vec=458 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[72562,72740])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=101 vec=458 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[73272,73450])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=101 vec=458 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[72562,72740])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=101 vec=458 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[73272,73450])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=101 vec=458 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[72562,72740])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=101 vec=458 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[73272,73450])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=101 vec=458 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[73272,73450])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=102 vec=247 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[73982,74160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=102 vec=247 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[73272,73450])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=102 vec=247 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[73982,74160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=102 vec=247 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[73272,73450])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=102 vec=247 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[73982,74160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=102 vec=247 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[73272,73450])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=102 vec=247 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[73982,74160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=102 vec=247 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[73272,73450])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=102 vec=247 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[73982,74160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=102 vec=247 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[73982,74160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=103 vec=183 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[74692,74870])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=103 vec=183 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[73982,74160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=103 vec=183 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[74692,74870])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=103 vec=183 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[73982,74160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=103 vec=183 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[74692,74870])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=103 vec=183 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[73982,74160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=103 vec=183 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[74692,74870])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=103 vec=183 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[73982,74160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=103 vec=183 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[74692,74870])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=103 vec=183 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[74692,74870])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=104 vec=497 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[75402,75580])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=104 vec=497 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[74692,74870])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=104 vec=497 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[75402,75580])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=104 vec=497 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[74692,74870])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=104 vec=497 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[75402,75580])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=104 vec=497 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[74692,74870])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=104 vec=497 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[75402,75580])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=104 vec=497 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[74692,74870])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=104 vec=497 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[75402,75580])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=104 vec=497 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[75402,75580])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=105 vec=474 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[76112,76290])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=105 vec=474 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[75402,75580])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=105 vec=474 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[76112,76290])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=105 vec=474 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[75402,75580])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=105 vec=474 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[76112,76290])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=105 vec=474 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[75402,75580])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=105 vec=474 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[76112,76290])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=105 vec=474 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[75402,75580])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=105 vec=474 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[76112,76290])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=105 vec=474 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[76112,76290])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=106 vec=343 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[76822,77000])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=106 vec=343 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[76112,76290])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=106 vec=343 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[76822,77000])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=106 vec=343 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[76112,76290])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=106 vec=343 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[76822,77000])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=106 vec=343 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[76112,76290])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=106 vec=343 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[76822,77000])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=106 vec=343 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[76112,76290])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=106 vec=343 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[76822,77000])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=106 vec=343 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[76822,77000])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=107 vec=140 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[77532,77710])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=107 vec=140 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[76822,77000])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=107 vec=140 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[77532,77710])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=107 vec=140 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[76822,77000])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=107 vec=140 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[77532,77710])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=107 vec=140 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[76822,77000])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=107 vec=140 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[77532,77710])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=107 vec=140 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[76822,77000])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=107 vec=140 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[77532,77710])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=107 vec=140 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[77532,77710])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=108 vec=266 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[78242,78420])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=108 vec=266 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[77532,77710])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=108 vec=266 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[78242,78420])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=108 vec=266 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[77532,77710])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=108 vec=266 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[78242,78420])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=108 vec=266 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[77532,77710])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=108 vec=266 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[78242,78420])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=108 vec=266 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[77532,77710])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=108 vec=266 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[78242,78420])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=108 vec=266 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[78242,78420])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=109 vec=181 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[78952,79130])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=109 vec=181 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[78242,78420])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=109 vec=181 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[78952,79130])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=109 vec=181 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[78242,78420])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=109 vec=181 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[78952,79130])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=109 vec=181 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[78242,78420])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=109 vec=181 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[78952,79130])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=109 vec=181 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[78242,78420])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=109 vec=181 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[78952,79130])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=109 vec=181 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[78952,79130])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=110 vec=492 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[79662,79840])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=110 vec=492 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[78952,79130])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=110 vec=492 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[79662,79840])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=110 vec=492 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[78952,79130])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=110 vec=492 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[79662,79840])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=110 vec=492 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[78952,79130])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=110 vec=492 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[79662,79840])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=110 vec=492 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[78952,79130])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=110 vec=492 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[79662,79840])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=110 vec=492 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[79662,79840])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=111 vec=203 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[80372,80550])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=111 vec=203 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[79662,79840])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=111 vec=203 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[80372,80550])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=111 vec=203 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[79662,79840])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=111 vec=203 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[80372,80550])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=111 vec=203 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[79662,79840])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=111 vec=203 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[80372,80550])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=111 vec=203 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[79662,79840])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=111 vec=203 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[80372,80550])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=111 vec=203 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[80372,80550])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=112 vec=150 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[81082,81260])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=112 vec=150 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[80372,80550])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=112 vec=150 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[81082,81260])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=112 vec=150 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[80372,80550])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=112 vec=150 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[81082,81260])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=112 vec=150 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[80372,80550])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=112 vec=150 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[81082,81260])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=112 vec=150 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[80372,80550])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=112 vec=150 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[81082,81260])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=112 vec=150 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[81082,81260])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=113 vec=280 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[81792,81970])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=113 vec=280 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[81082,81260])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=113 vec=280 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[81792,81970])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=113 vec=280 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[81082,81260])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=113 vec=280 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[81792,81970])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=113 vec=280 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[81082,81260])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=113 vec=280 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[81792,81970])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=113 vec=280 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[81082,81260])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=113 vec=280 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[81792,81970])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=113 vec=280 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[81792,81970])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=114 vec=201 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[82502,82680])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=114 vec=201 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[81792,81970])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=114 vec=201 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[82502,82680])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=114 vec=201 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[81792,81970])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=114 vec=201 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[82502,82680])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=114 vec=201 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[81792,81970])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=114 vec=201 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[82502,82680])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=114 vec=201 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[81792,81970])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=114 vec=201 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[82502,82680])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=114 vec=201 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[82502,82680])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=115 vec=350 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[83212,83390])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=115 vec=350 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[82502,82680])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=115 vec=350 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[83212,83390])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=115 vec=350 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[82502,82680])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=115 vec=350 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[83212,83390])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=115 vec=350 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[82502,82680])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=115 vec=350 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[83212,83390])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=115 vec=350 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[82502,82680])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=115 vec=350 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[83212,83390])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=115 vec=350 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[83212,83390])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=116 vec=33 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[83922,84100])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=116 vec=33 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[83212,83390])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=116 vec=33 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[83922,84100])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=116 vec=33 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[83212,83390])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=116 vec=33 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[83922,84100])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=116 vec=33 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[83212,83390])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=116 vec=33 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[83922,84100])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=116 vec=33 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[83212,83390])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=116 vec=33 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[83922,84100])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=116 vec=33 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[83922,84100])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=117 vec=269 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[84632,84810])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=117 vec=269 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[83922,84100])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=117 vec=269 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[84632,84810])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=117 vec=269 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[83922,84100])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=117 vec=269 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[84632,84810])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=117 vec=269 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[83922,84100])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=117 vec=269 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[84632,84810])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=117 vec=269 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[83922,84100])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=117 vec=269 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[84632,84810])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=117 vec=269 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[84632,84810])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=118 vec=111 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[85342,85520])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=118 vec=111 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[84632,84810])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=118 vec=111 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[85342,85520])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=118 vec=111 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[84632,84810])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=118 vec=111 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[85342,85520])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=118 vec=111 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[84632,84810])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=118 vec=111 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[85342,85520])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=118 vec=111 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[84632,84810])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=118 vec=111 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[85342,85520])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=118 vec=111 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[85342,85520])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=119 vec=373 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[86052,86230])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=119 vec=373 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[85342,85520])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=119 vec=373 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[86052,86230])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=119 vec=373 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[85342,85520])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=119 vec=373 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[86052,86230])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=119 vec=373 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[85342,85520])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=119 vec=373 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[86052,86230])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=119 vec=373 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[85342,85520])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=119 vec=373 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[86052,86230])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=119 vec=373 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[86052,86230])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=120 vec=330 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[86762,86940])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=120 vec=330 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[86052,86230])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=120 vec=330 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[86762,86940])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=120 vec=330 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[86052,86230])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=120 vec=330 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[86762,86940])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=120 vec=330 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[86052,86230])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=120 vec=330 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[86762,86940])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=120 vec=330 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[86052,86230])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=120 vec=330 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[86762,86940])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=120 vec=330 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[86762,86940])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=121 vec=450 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[87472,87650])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=121 vec=450 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[86762,86940])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=121 vec=450 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[87472,87650])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=121 vec=450 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[86762,86940])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=121 vec=450 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[87472,87650])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=121 vec=450 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[86762,86940])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=121 vec=450 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[87472,87650])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=121 vec=450 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[86762,86940])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=121 vec=450 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[87472,87650])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=121 vec=450 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[87472,87650])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=122 vec=108 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[88182,88360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=122 vec=108 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[87472,87650])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=122 vec=108 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[88182,88360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=122 vec=108 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[87472,87650])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=122 vec=108 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[88182,88360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=122 vec=108 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[87472,87650])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=122 vec=108 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[88182,88360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=122 vec=108 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[87472,87650])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=122 vec=108 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[88182,88360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=122 vec=108 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[88182,88360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=123 vec=404 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[88892,89070])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=123 vec=404 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[88182,88360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=123 vec=404 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[88892,89070])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=123 vec=404 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[88182,88360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=123 vec=404 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[88892,89070])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=123 vec=404 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[88182,88360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=123 vec=404 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[88892,89070])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=123 vec=404 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[88182,88360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=123 vec=404 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[88892,89070])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=123 vec=404 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[88892,89070])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=124 vec=208 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[89602,89780])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=124 vec=208 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[88892,89070])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=124 vec=208 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[89602,89780])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=124 vec=208 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[88892,89070])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=124 vec=208 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[89602,89780])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=124 vec=208 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[88892,89070])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=124 vec=208 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[89602,89780])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=124 vec=208 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[88892,89070])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=124 vec=208 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[89602,89780])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=124 vec=208 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[89602,89780])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=125 vec=185 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[90312,90490])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=125 vec=185 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[89602,89780])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=125 vec=185 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[90312,90490])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=125 vec=185 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[89602,89780])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=125 vec=185 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[90312,90490])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=125 vec=185 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[89602,89780])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=125 vec=185 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[90312,90490])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=125 vec=185 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[89602,89780])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=125 vec=185 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[90312,90490])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=125 vec=185 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[90312,90490])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=126 vec=428 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[91022,91200])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=126 vec=428 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[90312,90490])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=126 vec=428 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[91022,91200])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=126 vec=428 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[90312,90490])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=126 vec=428 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[91022,91200])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=126 vec=428 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[90312,90490])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=126 vec=428 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[91022,91200])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=126 vec=428 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[90312,90490])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=126 vec=428 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[91022,91200])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=126 vec=428 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[91022,91200])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=127 vec=438 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[91732,91910])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=127 vec=438 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[91022,91200])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=127 vec=438 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[91732,91910])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=127 vec=438 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[91022,91200])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=127 vec=438 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[91732,91910])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=127 vec=438 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[91022,91200])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=127 vec=438 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[91732,91910])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=127 vec=438 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[91022,91200])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=127 vec=438 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[91732,91910])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=127 vec=438 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[91732,91910])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=128 vec=423 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[92442,92620])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=128 vec=423 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[91732,91910])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=128 vec=423 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[92442,92620])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=128 vec=423 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[91732,91910])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=128 vec=423 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[92442,92620])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=128 vec=423 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[91732,91910])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=128 vec=423 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[92442,92620])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=128 vec=423 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[91732,91910])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=128 vec=423 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[92442,92620])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c1 k=128 vec=423 reg c4 expected=1 measured=$&m"
end
echo "CHKVEC k=128 vec=423 done"
echo "FUNC_RESULT confirm_T710_c1 checks=$&nchk failures=$&nfail registered_failures=$&nfreg core_window_failures=$&nfcore"

.endc
.end
