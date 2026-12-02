* rca4_confirm_T710_c0_tb.sp - RCA baseline registered CLA, all 512 inputs, T = 710 ps (Bhargav 2025102032)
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

VA0 a0 0 PWL(0.000000n 0 1.495000n 0 1.545000n {supply} 2.205000n {supply} 2.255000n 0 5.755000n 0 5.805000n {supply} 6.465000n {supply} 6.515000n 0 10.015000n 0 10.065000n {supply} 10.725000n {supply} 10.775000n 0 11.435000n 0 11.485000n {supply} 12.145000n {supply} 12.195000n 0 12.855000n 0 12.905000n {supply} 13.565000n {supply} 13.615000n 0 14.985000n 0 15.035000n {supply} 15.695000n {supply} 15.745000n 0 16.405000n 0 16.455000n {supply} 17.115000n {supply} 17.165000n 0 19.955000n 0 20.005000n {supply} 23.505000n {supply} 23.555000n 0 24.215000n 0 24.265000n {supply} 24.925000n {supply} 24.975000n 0 25.635000n 0 25.685000n {supply} 26.345000n {supply} 26.395000n 0 27.055000n 0 27.105000n {supply} 28.475000n {supply} 28.525000n 0 30.605000n 0 30.655000n {supply} 31.315000n {supply} 31.365000n 0 32.025000n 0 32.075000n {supply} 32.735000n {supply} 32.785000n 0 33.445000n 0 33.495000n {supply} 34.865000n {supply} 34.915000n 0 36.285000n 0 36.335000n {supply} 36.995000n {supply} 37.045000n 0 37.705000n 0 37.755000n {supply} 38.415000n {supply} 38.465000n 0 39.125000n 0 39.175000n {supply} 40.545000n {supply} 40.595000n 0 41.255000n 0 41.305000n {supply} 43.385000n {supply} 43.435000n 0 44.095000n 0 44.145000n {supply} 45.515000n {supply} 45.565000n 0 46.225000n 0 46.275000n {supply} 48.355000n {supply} 48.405000n 0 49.775000n 0 49.825000n {supply} 50.485000n {supply} 50.535000n 0 51.195000n 0 51.245000n {supply} 51.905000n {supply} 51.955000n 0 55.455000n 0 55.505000n {supply} 56.875000n {supply} 56.925000n 0 57.585000n 0 57.635000n {supply} 59.005000n {supply} 59.055000n 0 60.425000n 0 60.475000n {supply} 61.135000n {supply} 61.185000n 0 62.555000n 0 62.605000n {supply} 64.685000n {supply} 64.735000n 0 66.105000n 0 66.155000n {supply} 66.815000n {supply} 66.865000n 0 68.235000n 0 68.285000n {supply} 68.945000n {supply} 68.995000n 0 69.655000n 0 69.705000n {supply} 70.365000n {supply} 70.415000n 0 71.075000n 0 71.125000n {supply} 71.785000n {supply} 71.835000n 0 72.495000n 0 72.545000n {supply} 73.205000n {supply} 73.255000n 0 73.915000n 0 73.965000n {supply} 76.755000n {supply} 76.805000n 0 78.175000n 0 78.225000n {supply} 78.885000n {supply} 78.935000n 0 80.305000n 0 80.355000n {supply} 81.725000n {supply} 81.775000n 0 82.435000n 0 82.485000n {supply} 83.145000n {supply} 83.195000n 0 84.565000n 0 84.615000n {supply} 85.275000n {supply} 85.325000n 0 85.985000n 0 86.035000n {supply} 88.115000n {supply} 88.165000n 0 88.825000n 0 88.875000n {supply} 90.245000n {supply} 90.295000n 0)
VA1 a1 0 PWL(0.000000n 0 2.205000n 0 2.255000n {supply} 2.915000n {supply} 2.965000n 0 4.335000n 0 4.385000n {supply} 5.045000n {supply} 5.095000n 0 5.755000n 0 5.805000n {supply} 6.465000n {supply} 6.515000n 0 7.175000n 0 7.225000n {supply} 12.145000n {supply} 12.195000n 0 12.855000n 0 12.905000n {supply} 14.275000n {supply} 14.325000n 0 14.985000n 0 15.035000n {supply} 15.695000n {supply} 15.745000n 0 16.405000n 0 16.455000n {supply} 17.825000n {supply} 17.875000n 0 18.535000n 0 18.585000n {supply} 19.245000n {supply} 19.295000n 0 20.665000n 0 20.715000n {supply} 21.375000n {supply} 21.425000n 0 22.085000n 0 22.135000n {supply} 22.795000n {supply} 22.845000n 0 24.215000n 0 24.265000n {supply} 25.635000n {supply} 25.685000n 0 28.475000n 0 28.525000n {supply} 29.895000n {supply} 29.945000n 0 30.605000n 0 30.655000n {supply} 32.735000n {supply} 32.785000n 0 33.445000n 0 33.495000n {supply} 34.155000n {supply} 34.205000n 0 35.575000n 0 35.625000n {supply} 36.285000n {supply} 36.335000n 0 38.415000n 0 38.465000n {supply} 39.125000n {supply} 39.175000n 0 39.835000n 0 39.885000n {supply} 41.965000n {supply} 42.015000n 0 42.675000n 0 42.725000n {supply} 43.385000n {supply} 43.435000n 0 44.805000n 0 44.855000n {supply} 45.515000n {supply} 45.565000n 0 46.225000n 0 46.275000n {supply} 46.935000n {supply} 46.985000n 0 49.775000n 0 49.825000n {supply} 50.485000n {supply} 50.535000n 0 51.195000n 0 51.245000n {supply} 51.905000n {supply} 51.955000n 0 55.455000n 0 55.505000n {supply} 56.165000n {supply} 56.215000n 0 56.875000n 0 56.925000n {supply} 57.585000n {supply} 57.635000n 0 58.295000n 0 58.345000n {supply} 59.715000n {supply} 59.765000n 0 60.425000n 0 60.475000n {supply} 61.135000n {supply} 61.185000n 0 63.265000n 0 63.315000n {supply} 63.975000n {supply} 64.025000n 0 66.815000n 0 66.865000n {supply} 67.525000n {supply} 67.575000n 0 71.785000n 0 71.835000n {supply} 73.205000n {supply} 73.255000n 0 75.335000n 0 75.385000n {supply} 79.595000n {supply} 79.645000n 0 82.435000n 0 82.485000n {supply} 83.855000n {supply} 83.905000n 0 84.565000n 0 84.615000n {supply} 85.985000n {supply} 86.035000n 0 86.695000n 0 86.745000n {supply} 88.115000n {supply} 88.165000n 0 90.245000n 0 90.295000n {supply})
VA2 a2 0 PWL(0.000000n 0 1.495000n 0 1.545000n {supply} 4.335000n {supply} 4.385000n 0 5.045000n 0 5.095000n {supply} 6.465000n {supply} 6.515000n 0 7.175000n 0 7.225000n {supply} 7.885000n {supply} 7.935000n 0 9.305000n 0 9.355000n {supply} 10.015000n {supply} 10.065000n 0 10.725000n 0 10.775000n {supply} 12.145000n {supply} 12.195000n 0 14.275000n 0 14.325000n {supply} 14.985000n {supply} 15.035000n 0 15.695000n 0 15.745000n {supply} 16.405000n {supply} 16.455000n 0 19.245000n 0 19.295000n {supply} 20.665000n {supply} 20.715000n 0 21.375000n 0 21.425000n {supply} 22.795000n {supply} 22.845000n 0 24.215000n 0 24.265000n {supply} 24.925000n {supply} 24.975000n 0 26.345000n 0 26.395000n {supply} 27.765000n {supply} 27.815000n 0 30.605000n 0 30.655000n {supply} 32.735000n {supply} 32.785000n 0 34.155000n 0 34.205000n {supply} 35.575000n {supply} 35.625000n 0 36.285000n 0 36.335000n {supply} 36.995000n {supply} 37.045000n 0 37.705000n 0 37.755000n {supply} 39.835000n {supply} 39.885000n 0 40.545000n 0 40.595000n {supply} 43.385000n {supply} 43.435000n 0 44.095000n 0 44.145000n {supply} 44.805000n {supply} 44.855000n 0 45.515000n 0 45.565000n {supply} 46.935000n {supply} 46.985000n 0 47.645000n 0 47.695000n {supply} 48.355000n {supply} 48.405000n 0 49.065000n 0 49.115000n {supply} 49.775000n {supply} 49.825000n 0 51.905000n 0 51.955000n {supply} 53.325000n {supply} 53.375000n 0 54.035000n 0 54.085000n {supply} 56.165000n {supply} 56.215000n 0 56.875000n 0 56.925000n {supply} 57.585000n {supply} 57.635000n 0 59.715000n 0 59.765000n {supply} 60.425000n {supply} 60.475000n 0 61.845000n 0 61.895000n {supply} 63.265000n {supply} 63.315000n 0 63.975000n 0 64.025000n {supply} 66.105000n {supply} 66.155000n 0 67.525000n 0 67.575000n {supply} 68.235000n {supply} 68.285000n 0 69.655000n 0 69.705000n {supply} 70.365000n {supply} 70.415000n 0 73.205000n 0 73.255000n {supply} 74.625000n {supply} 74.675000n 0 75.335000n 0 75.385000n {supply} 76.045000n {supply} 76.095000n 0 76.755000n 0 76.805000n {supply} 78.175000n {supply} 78.225000n 0 78.885000n 0 78.935000n {supply} 79.595000n {supply} 79.645000n 0 80.305000n 0 80.355000n {supply} 81.015000n {supply} 81.065000n 0 81.725000n 0 81.775000n {supply} 83.855000n {supply} 83.905000n 0 85.275000n 0 85.325000n {supply} 85.985000n {supply} 86.035000n 0 86.695000n 0 86.745000n {supply} 88.825000n {supply} 88.875000n 0)
VA3 a3 0 PWL(0.000000n {supply} 1.495000n {supply} 1.545000n 0 4.335000n 0 4.385000n {supply} 5.755000n {supply} 5.805000n 0 7.175000n 0 7.225000n {supply} 7.885000n {supply} 7.935000n 0 8.595000n 0 8.645000n {supply} 9.305000n {supply} 9.355000n 0 10.725000n 0 10.775000n {supply} 11.435000n {supply} 11.485000n 0 12.855000n 0 12.905000n {supply} 15.695000n {supply} 15.745000n 0 16.405000n 0 16.455000n {supply} 18.535000n {supply} 18.585000n 0 21.375000n 0 21.425000n {supply} 23.505000n {supply} 23.555000n 0 24.925000n 0 24.975000n {supply} 25.635000n {supply} 25.685000n 0 29.185000n 0 29.235000n {supply} 29.895000n {supply} 29.945000n 0 30.605000n 0 30.655000n {supply} 31.315000n {supply} 31.365000n 0 32.025000n 0 32.075000n {supply} 34.155000n {supply} 34.205000n 0 34.865000n 0 34.915000n {supply} 36.285000n {supply} 36.335000n 0 36.995000n 0 37.045000n {supply} 38.415000n {supply} 38.465000n 0 39.125000n 0 39.175000n {supply} 40.545000n {supply} 40.595000n 0 42.675000n 0 42.725000n {supply} 44.095000n {supply} 44.145000n 0 46.225000n 0 46.275000n {supply} 46.935000n {supply} 46.985000n 0 48.355000n 0 48.405000n {supply} 51.195000n {supply} 51.245000n 0 52.615000n 0 52.665000n {supply} 53.325000n {supply} 53.375000n 0 56.875000n 0 56.925000n {supply} 58.295000n {supply} 58.345000n 0 59.005000n 0 59.055000n {supply} 59.715000n {supply} 59.765000n 0 61.135000n 0 61.185000n {supply} 65.395000n {supply} 65.445000n 0 66.815000n 0 66.865000n {supply} 67.525000n {supply} 67.575000n 0 69.655000n 0 69.705000n {supply} 71.785000n {supply} 71.835000n 0 73.915000n 0 73.965000n {supply} 74.625000n {supply} 74.675000n 0 75.335000n 0 75.385000n {supply} 76.755000n {supply} 76.805000n 0 78.175000n 0 78.225000n {supply} 78.885000n {supply} 78.935000n 0 81.015000n 0 81.065000n {supply} 81.725000n {supply} 81.775000n 0 82.435000n 0 82.485000n {supply} 83.855000n {supply} 83.905000n 0 85.275000n 0 85.325000n {supply} 85.985000n {supply} 86.035000n 0 86.695000n 0 86.745000n {supply} 88.115000n {supply} 88.165000n 0 88.825000n 0 88.875000n {supply})
VB0 b0 0 PWL(0.000000n {supply} 1.495000n {supply} 1.545000n 0 4.335000n 0 4.385000n {supply} 5.045000n {supply} 5.095000n 0 5.755000n 0 5.805000n {supply} 12.145000n {supply} 12.195000n 0 13.565000n 0 13.615000n {supply} 16.405000n {supply} 16.455000n 0 18.535000n 0 18.585000n {supply} 19.955000n {supply} 20.005000n 0 20.665000n 0 20.715000n {supply} 21.375000n {supply} 21.425000n 0 24.925000n 0 24.975000n {supply} 27.055000n {supply} 27.105000n 0 30.605000n 0 30.655000n {supply} 31.315000n {supply} 31.365000n 0 34.155000n 0 34.205000n {supply} 34.865000n {supply} 34.915000n 0 36.995000n 0 37.045000n {supply} 37.705000n {supply} 37.755000n 0 38.415000n 0 38.465000n {supply} 39.125000n {supply} 39.175000n 0 39.835000n 0 39.885000n {supply} 40.545000n {supply} 40.595000n 0 41.965000n 0 42.015000n {supply} 43.385000n {supply} 43.435000n 0 46.935000n 0 46.985000n {supply} 49.775000n {supply} 49.825000n 0 50.485000n 0 50.535000n {supply} 51.195000n {supply} 51.245000n 0 52.615000n 0 52.665000n {supply} 54.035000n {supply} 54.085000n 0 56.165000n 0 56.215000n {supply} 59.715000n {supply} 59.765000n 0 61.845000n 0 61.895000n {supply} 62.555000n {supply} 62.605000n 0 63.975000n 0 64.025000n {supply} 64.685000n {supply} 64.735000n 0 65.395000n 0 65.445000n {supply} 66.815000n {supply} 66.865000n 0 68.235000n 0 68.285000n {supply} 68.945000n {supply} 68.995000n 0 69.655000n 0 69.705000n {supply} 71.075000n {supply} 71.125000n 0 72.495000n 0 72.545000n {supply} 73.915000n {supply} 73.965000n 0 75.335000n 0 75.385000n {supply} 76.045000n {supply} 76.095000n 0 78.175000n 0 78.225000n {supply} 80.305000n {supply} 80.355000n 0 81.015000n 0 81.065000n {supply} 82.435000n {supply} 82.485000n 0 83.145000n 0 83.195000n {supply} 83.855000n {supply} 83.905000n 0 84.565000n 0 84.615000n {supply} 85.985000n {supply} 86.035000n 0 88.115000n 0 88.165000n {supply} 90.245000n {supply} 90.295000n 0)
VB1 b1 0 PWL(0.000000n {supply} 1.495000n {supply} 1.545000n 0 5.045000n 0 5.095000n {supply} 6.465000n {supply} 6.515000n 0 7.885000n 0 7.935000n {supply} 8.595000n {supply} 8.645000n 0 10.015000n 0 10.065000n {supply} 11.435000n {supply} 11.485000n 0 12.145000n 0 12.195000n {supply} 15.695000n {supply} 15.745000n 0 16.405000n 0 16.455000n {supply} 17.825000n {supply} 17.875000n 0 20.665000n 0 20.715000n {supply} 21.375000n {supply} 21.425000n 0 22.085000n 0 22.135000n {supply} 24.215000n {supply} 24.265000n 0 25.635000n 0 25.685000n {supply} 27.055000n {supply} 27.105000n 0 27.765000n 0 27.815000n {supply} 28.475000n {supply} 28.525000n 0 29.895000n 0 29.945000n {supply} 31.315000n {supply} 31.365000n 0 32.735000n 0 32.785000n {supply} 33.445000n {supply} 33.495000n 0 34.865000n 0 34.915000n {supply} 36.995000n {supply} 37.045000n 0 37.705000n 0 37.755000n {supply} 38.415000n {supply} 38.465000n 0 39.125000n 0 39.175000n {supply} 41.965000n {supply} 42.015000n 0 42.675000n 0 42.725000n {supply} 43.385000n {supply} 43.435000n 0 44.095000n 0 44.145000n {supply} 49.775000n {supply} 49.825000n 0 50.485000n 0 50.535000n {supply} 51.195000n {supply} 51.245000n 0 51.905000n 0 51.955000n {supply} 53.325000n {supply} 53.375000n 0 54.035000n 0 54.085000n {supply} 56.165000n {supply} 56.215000n 0 56.875000n 0 56.925000n {supply} 57.585000n {supply} 57.635000n 0 59.715000n 0 59.765000n {supply} 60.425000n {supply} 60.475000n 0 61.845000n 0 61.895000n {supply} 62.555000n {supply} 62.605000n 0 63.265000n 0 63.315000n {supply} 63.975000n {supply} 64.025000n 0 66.105000n 0 66.155000n {supply} 67.525000n {supply} 67.575000n 0 71.785000n 0 71.835000n {supply} 72.495000n {supply} 72.545000n 0 76.045000n 0 76.095000n {supply} 77.465000n {supply} 77.515000n 0 78.885000n 0 78.935000n {supply} 79.595000n {supply} 79.645000n 0 80.305000n 0 80.355000n {supply} 81.725000n {supply} 81.775000n 0 83.855000n 0 83.905000n {supply} 84.565000n {supply} 84.615000n 0 85.985000n 0 86.035000n {supply} 90.955000n {supply} 91.005000n 0)
VB2 b2 0 PWL(0.000000n 0 1.495000n 0 1.545000n {supply} 2.205000n {supply} 2.255000n 0 2.915000n 0 2.965000n {supply} 5.045000n {supply} 5.095000n 0 6.465000n 0 6.515000n {supply} 8.595000n {supply} 8.645000n 0 9.305000n 0 9.355000n {supply} 10.015000n {supply} 10.065000n 0 10.725000n 0 10.775000n {supply} 11.435000n {supply} 11.485000n 0 12.145000n 0 12.195000n {supply} 14.985000n {supply} 15.035000n 0 15.695000n 0 15.745000n {supply} 16.405000n {supply} 16.455000n 0 20.665000n 0 20.715000n {supply} 21.375000n {supply} 21.425000n 0 22.085000n 0 22.135000n {supply} 23.505000n {supply} 23.555000n 0 24.215000n 0 24.265000n {supply} 24.925000n {supply} 24.975000n 0 26.345000n 0 26.395000n {supply} 27.055000n {supply} 27.105000n 0 27.765000n 0 27.815000n {supply} 29.895000n {supply} 29.945000n 0 30.605000n 0 30.655000n {supply} 33.445000n {supply} 33.495000n 0 34.155000n 0 34.205000n {supply} 34.865000n {supply} 34.915000n 0 35.575000n 0 35.625000n {supply} 36.285000n {supply} 36.335000n 0 39.125000n 0 39.175000n {supply} 39.835000n {supply} 39.885000n 0 41.965000n 0 42.015000n {supply} 42.675000n {supply} 42.725000n 0 44.095000n 0 44.145000n {supply} 45.515000n {supply} 45.565000n 0 48.355000n 0 48.405000n {supply} 49.065000n {supply} 49.115000n 0 49.775000n 0 49.825000n {supply} 50.485000n {supply} 50.535000n 0 51.195000n 0 51.245000n {supply} 51.905000n {supply} 51.955000n 0 54.745000n 0 54.795000n {supply} 55.455000n {supply} 55.505000n 0 59.715000n 0 59.765000n {supply} 60.425000n {supply} 60.475000n 0 63.265000n 0 63.315000n {supply} 64.685000n {supply} 64.735000n 0 65.395000n 0 65.445000n {supply} 67.525000n {supply} 67.575000n 0 68.235000n 0 68.285000n {supply} 70.365000n {supply} 70.415000n 0 71.785000n 0 71.835000n {supply} 73.205000n {supply} 73.255000n 0 73.915000n 0 73.965000n {supply} 75.335000n {supply} 75.385000n 0 76.045000n 0 76.095000n {supply} 78.175000n {supply} 78.225000n 0 78.885000n 0 78.935000n {supply} 79.595000n {supply} 79.645000n 0 80.305000n 0 80.355000n {supply} 81.725000n {supply} 81.775000n 0 84.565000n 0 84.615000n {supply} 85.275000n {supply} 85.325000n 0 85.985000n 0 86.035000n {supply} 86.695000n {supply} 86.745000n 0 87.405000n 0 87.455000n {supply} 88.115000n {supply} 88.165000n 0 89.535000n 0 89.585000n {supply} 90.245000n {supply} 90.295000n 0 90.955000n 0 91.005000n {supply})
VB3 b3 0 PWL(0.000000n 0 1.495000n 0 1.545000n {supply} 4.335000n {supply} 4.385000n 0 5.045000n 0 5.095000n {supply} 5.755000n {supply} 5.805000n 0 6.465000n 0 6.515000n {supply} 7.175000n {supply} 7.225000n 0 7.885000n 0 7.935000n {supply} 14.985000n {supply} 15.035000n 0 15.695000n 0 15.745000n {supply} 19.245000n {supply} 19.295000n 0 21.375000n 0 21.425000n {supply} 22.795000n {supply} 22.845000n 0 24.215000n 0 24.265000n {supply} 24.925000n {supply} 24.975000n 0 26.345000n 0 26.395000n {supply} 27.765000n {supply} 27.815000n 0 28.475000n 0 28.525000n {supply} 29.895000n {supply} 29.945000n 0 32.025000n 0 32.075000n {supply} 34.155000n {supply} 34.205000n 0 36.285000n 0 36.335000n {supply} 36.995000n {supply} 37.045000n 0 39.125000n 0 39.175000n {supply} 41.255000n {supply} 41.305000n 0 41.965000n 0 42.015000n {supply} 43.385000n {supply} 43.435000n 0 44.095000n 0 44.145000n {supply} 46.225000n {supply} 46.275000n 0 46.935000n 0 46.985000n {supply} 48.355000n {supply} 48.405000n 0 51.195000n 0 51.245000n {supply} 51.905000n {supply} 51.955000n 0 52.615000n 0 52.665000n {supply} 53.325000n {supply} 53.375000n 0 57.585000n 0 57.635000n {supply} 61.135000n {supply} 61.185000n 0 61.845000n 0 61.895000n {supply} 64.685000n {supply} 64.735000n 0 65.395000n 0 65.445000n {supply} 66.815000n {supply} 66.865000n 0 69.655000n 0 69.705000n {supply} 71.075000n {supply} 71.125000n 0 72.495000n 0 72.545000n {supply} 73.205000n {supply} 73.255000n 0 73.915000n 0 73.965000n {supply} 75.335000n {supply} 75.385000n 0 76.755000n 0 76.805000n {supply} 80.305000n {supply} 80.355000n 0 81.015000n 0 81.065000n {supply} 82.435000n {supply} 82.485000n 0 83.855000n 0 83.905000n {supply} 84.565000n {supply} 84.615000n 0 85.275000n 0 85.325000n {supply} 85.985000n {supply} 86.035000n 0 86.695000n 0 86.745000n {supply} 87.405000n {supply} 87.455000n 0 88.115000n 0 88.165000n {supply} 89.535000n {supply} 89.585000n 0)
VCIN cin 0 PWL(0.000000n {supply} 3.625000n {supply} 3.675000n 0 6.465000n 0 6.515000n {supply} 7.175000n {supply} 7.225000n 0 7.885000n 0 7.935000n {supply} 8.595000n {supply} 8.645000n 0 9.305000n 0 9.355000n {supply} 10.015000n {supply} 10.065000n 0 13.565000n 0 13.615000n {supply} 14.985000n {supply} 15.035000n 0 15.695000n 0 15.745000n {supply} 18.535000n {supply} 18.585000n 0 19.245000n 0 19.295000n {supply} 19.955000n {supply} 20.005000n 0 22.085000n 0 22.135000n {supply} 22.795000n {supply} 22.845000n 0 23.505000n 0 23.555000n {supply} 25.635000n {supply} 25.685000n 0 26.345000n 0 26.395000n {supply} 27.055000n {supply} 27.105000n 0 32.025000n 0 32.075000n {supply} 32.735000n {supply} 32.785000n 0 33.445000n 0 33.495000n {supply} 34.155000n {supply} 34.205000n 0 35.575000n 0 35.625000n {supply} 36.995000n {supply} 37.045000n 0 37.705000n 0 37.755000n {supply} 38.415000n {supply} 38.465000n 0 39.125000n 0 39.175000n {supply} 39.835000n {supply} 39.885000n 0 43.385000n 0 43.435000n {supply} 44.095000n {supply} 44.145000n 0 45.515000n 0 45.565000n {supply} 46.935000n {supply} 46.985000n 0 47.645000n 0 47.695000n {supply} 49.065000n {supply} 49.115000n 0 51.195000n 0 51.245000n {supply} 51.905000n {supply} 51.955000n 0 54.035000n 0 54.085000n {supply} 54.745000n {supply} 54.795000n 0 55.455000n 0 55.505000n {supply} 56.165000n {supply} 56.215000n 0 58.295000n 0 58.345000n {supply} 61.135000n {supply} 61.185000n 0 61.845000n 0 61.895000n {supply} 63.975000n {supply} 64.025000n 0 67.525000n 0 67.575000n {supply} 70.365000n {supply} 70.415000n 0 72.495000n 0 72.545000n {supply} 73.205000n {supply} 73.255000n 0 73.915000n 0 73.965000n {supply} 74.625000n {supply} 74.675000n 0 76.755000n 0 76.805000n {supply} 78.175000n {supply} 78.225000n 0 78.885000n 0 78.935000n {supply} 81.725000n {supply} 81.775000n 0 82.435000n 0 82.485000n {supply} 83.145000n {supply} 83.195000n 0 84.565000n 0 84.615000n {supply} 86.695000n {supply} 86.745000n 0 87.405000n 0 87.455000n {supply} 88.115000n {supply} 88.165000n 0 88.825000n 0 88.875000n {supply} 90.955000n {supply} 91.005000n 0)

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
set curplottitle="Bhargav-2025102032-RCAbase-confirm_T710_c0"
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
  echo "FAILCHK confirm_T710_c0 k=1 vec=312 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[2272,2450])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=1 vec=312 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[1562,1740])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=1 vec=312 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[2272,2450])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=1 vec=312 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[1562,1740])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=1 vec=312 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[2272,2450])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=1 vec=312 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[1562,1740])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=1 vec=312 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[2272,2450])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=1 vec=312 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[1562,1740])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=1 vec=312 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[2272,2450])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=1 vec=312 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[2272,2450])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=2 vec=453 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[2982,3160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=2 vec=453 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[2272,2450])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=2 vec=453 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[2982,3160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=2 vec=453 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[2272,2450])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=2 vec=453 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[2982,3160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=2 vec=453 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[2272,2450])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=2 vec=453 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[2982,3160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=2 vec=453 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[2272,2450])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=2 vec=453 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[2982,3160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=2 vec=453 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[2982,3160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=3 vec=390 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[3692,3870])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=3 vec=390 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[2982,3160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=3 vec=390 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[3692,3870])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=3 vec=390 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[2982,3160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=3 vec=390 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[3692,3870])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=3 vec=390 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[2982,3160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=3 vec=390 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[3692,3870])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=3 vec=390 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[2982,3160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=3 vec=390 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[3692,3870])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=3 vec=390 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[3692,3870])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=4 vec=452 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[4402,4580])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=4 vec=452 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[3692,3870])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=4 vec=452 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[4402,4580])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=4 vec=452 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[3692,3870])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=4 vec=452 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[4402,4580])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=4 vec=452 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[3692,3870])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=4 vec=452 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[4402,4580])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=4 vec=452 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[3692,3870])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=4 vec=452 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[4402,4580])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=4 vec=452 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[4402,4580])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=5 vec=196 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[5112,5290])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=5 vec=196 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[4402,4580])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=5 vec=196 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[5112,5290])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=5 vec=196 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[4402,4580])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=5 vec=196 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[5112,5290])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=5 vec=196 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[4402,4580])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=5 vec=196 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[5112,5290])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=5 vec=196 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[4402,4580])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=5 vec=196 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[5112,5290])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=5 vec=196 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[5112,5290])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=6 vec=90 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[5822,6000])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=6 vec=90 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[5112,5290])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=6 vec=90 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[5822,6000])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=6 vec=90 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[5112,5290])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=6 vec=90 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[5822,6000])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=6 vec=90 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[5112,5290])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=6 vec=90 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[5822,6000])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=6 vec=90 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[5112,5290])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=6 vec=90 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[5822,6000])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=6 vec=90 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[5822,6000])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=7 vec=172 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[6532,6710])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=7 vec=172 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[5822,6000])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=7 vec=172 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[6532,6710])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=7 vec=172 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[5822,6000])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=7 vec=172 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[6532,6710])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=7 vec=172 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[5822,6000])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=7 vec=172 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[6532,6710])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=7 vec=172 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[5822,6000])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=7 vec=172 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[6532,6710])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=7 vec=172 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[6532,6710])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=8 vec=55 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[7242,7420])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=8 vec=55 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[6532,6710])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=8 vec=55 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[7242,7420])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=8 vec=55 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[6532,6710])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=8 vec=55 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[7242,7420])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=8 vec=55 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[6532,6710])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=8 vec=55 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[7242,7420])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=8 vec=55 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[6532,6710])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=8 vec=55 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[7242,7420])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=8 vec=55 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[7242,7420])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=9 vec=464 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[7952,8130])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=9 vec=464 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[7242,7420])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=9 vec=464 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[7952,8130])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=9 vec=464 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[7242,7420])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=9 vec=464 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[7952,8130])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=9 vec=464 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[7242,7420])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=9 vec=464 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[7952,8130])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=9 vec=464 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[7242,7420])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=9 vec=464 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[7952,8130])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=9 vec=464 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[7952,8130])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=10 vec=94 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[8662,8840])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=10 vec=94 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[7952,8130])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=10 vec=94 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[8662,8840])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=10 vec=94 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[7952,8130])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=10 vec=94 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[8662,8840])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=10 vec=94 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[7952,8130])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=10 vec=94 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[8662,8840])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=10 vec=94 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[7952,8130])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=10 vec=94 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[8662,8840])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=10 vec=94 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[8662,8840])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=11 vec=498 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[9372,9550])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=11 vec=498 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[8662,8840])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=11 vec=498 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[9372,9550])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=11 vec=498 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[8662,8840])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=11 vec=498 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[9372,9550])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=11 vec=498 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[8662,8840])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=11 vec=498 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[9372,9550])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=11 vec=498 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[8662,8840])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=11 vec=498 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[9372,9550])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=11 vec=498 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[9372,9550])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=12 vec=154 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[10082,10260])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=12 vec=154 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[9372,9550])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=12 vec=154 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[10082,10260])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=12 vec=154 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[9372,9550])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=12 vec=154 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[10082,10260])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=12 vec=154 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[9372,9550])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=12 vec=154 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[10082,10260])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=12 vec=154 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[9372,9550])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=12 vec=154 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[10082,10260])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=12 vec=154 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[10082,10260])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=13 vec=470 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[10792,10970])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=13 vec=470 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[10082,10260])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=13 vec=470 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[10792,10970])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=13 vec=470 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[10082,10260])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=13 vec=470 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[10792,10970])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=13 vec=470 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[10082,10260])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=13 vec=470 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[10792,10970])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=13 vec=470 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[10082,10260])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=13 vec=470 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[10792,10970])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=13 vec=470 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[10792,10970])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=14 vec=179 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[11502,11680])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=14 vec=179 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[10792,10970])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=14 vec=179 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[11502,11680])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=14 vec=179 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[10792,10970])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=14 vec=179 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[11502,11680])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=14 vec=179 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[10792,10970])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=14 vec=179 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[11502,11680])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=14 vec=179 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[10792,10970])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=14 vec=179 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[11502,11680])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=14 vec=179 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[11502,11680])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=15 vec=254 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[12212,12390])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=15 vec=254 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[11502,11680])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=15 vec=254 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[12212,12390])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=15 vec=254 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[11502,11680])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=15 vec=254 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[12212,12390])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=15 vec=254 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[11502,11680])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=15 vec=254 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[12212,12390])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=15 vec=254 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[11502,11680])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=15 vec=254 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[12212,12390])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=15 vec=254 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[12212,12390])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=16 vec=151 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[12922,13100])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=16 vec=151 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[12212,12390])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=16 vec=151 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[12922,13100])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=16 vec=151 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[12212,12390])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=16 vec=151 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[12922,13100])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=16 vec=151 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[12212,12390])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=16 vec=151 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[12922,13100])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=16 vec=151 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[12212,12390])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=16 vec=151 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[12922,13100])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=16 vec=151 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[12922,13100])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=17 vec=224 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[13632,13810])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=17 vec=224 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[12922,13100])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=17 vec=224 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[13632,13810])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=17 vec=224 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[12922,13100])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=17 vec=224 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[13632,13810])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=17 vec=224 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[12922,13100])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=17 vec=224 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[13632,13810])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=17 vec=224 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[12922,13100])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=17 vec=224 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[13632,13810])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=17 vec=224 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[13632,13810])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=18 vec=235 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[14342,14520])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=18 vec=235 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[13632,13810])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=18 vec=235 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[14342,14520])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=18 vec=235 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[13632,13810])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=18 vec=235 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[14342,14520])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=18 vec=235 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[13632,13810])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=18 vec=235 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[14342,14520])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=18 vec=235 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[13632,13810])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=18 vec=235 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[14342,14520])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=18 vec=235 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[14342,14520])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=19 vec=506 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[15052,15230])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=19 vec=506 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[14342,14520])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=19 vec=506 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[15052,15230])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=19 vec=506 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[14342,14520])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=19 vec=506 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[15052,15230])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=19 vec=506 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[14342,14520])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=19 vec=506 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[15052,15230])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=19 vec=506 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[14342,14520])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=19 vec=506 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[15052,15230])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=19 vec=506 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[15052,15230])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=20 vec=508 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[15762,15940])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=20 vec=508 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[15052,15230])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=20 vec=508 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[15762,15940])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=20 vec=508 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[15052,15230])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=20 vec=508 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[15762,15940])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=20 vec=508 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[15052,15230])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=20 vec=508 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[15762,15940])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=20 vec=508 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[15052,15230])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=20 vec=508 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[15762,15940])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=20 vec=508 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[15762,15939])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=21 vec=59 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[16472,16650])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=21 vec=59 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[15762,15939])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=21 vec=59 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[16472,16650])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=21 vec=59 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[15762,15939])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=21 vec=59 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[16472,16650])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=21 vec=59 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[15762,15939])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=21 vec=59 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[16472,16650])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=21 vec=59 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[15762,15939])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=21 vec=59 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[16472,16650])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=21 vec=59 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[16472,16650])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=22 vec=468 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[17182,17360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=22 vec=468 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[16472,16650])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=22 vec=468 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[17182,17360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=22 vec=468 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[16472,16650])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=22 vec=468 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[17182,17360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=22 vec=468 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[16472,16650])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=22 vec=468 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[17182,17360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=22 vec=468 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[16472,16650])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=22 vec=468 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[17182,17360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=22 vec=468 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[17182,17360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=23 vec=427 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[17892,18070])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=23 vec=427 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[17182,17360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=23 vec=427 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[17892,18070])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=23 vec=427 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[17182,17360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=23 vec=427 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[17892,18070])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=23 vec=427 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[17182,17360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=23 vec=427 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[17892,18070])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=23 vec=427 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[17182,17360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=23 vec=427 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[17892,18070])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=23 vec=427 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[17892,18070])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=24 vec=426 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[18602,18780])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=24 vec=426 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[17892,18070])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=24 vec=426 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[18602,18780])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=24 vec=426 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[17892,18070])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=24 vec=426 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[18602,18780])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=24 vec=426 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[17892,18070])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=24 vec=426 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[18602,18780])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=24 vec=426 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[17892,18070])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=24 vec=426 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[18602,18780])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=24 vec=426 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[18602,18780])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=25 vec=392 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[19312,19490])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=25 vec=392 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[18602,18780])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=25 vec=392 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[19312,19490])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=25 vec=392 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[18602,18780])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=25 vec=392 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[19312,19490])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=25 vec=392 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[18602,18780])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=25 vec=392 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[19312,19490])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=25 vec=392 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[18602,18780])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=25 vec=392 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[19312,19490])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=25 vec=392 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[19312,19490])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=26 vec=146 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[20022,20200])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=26 vec=146 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[19312,19490])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=26 vec=146 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[20022,20200])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=26 vec=146 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[19312,19490])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=26 vec=146 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[20022,20200])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=26 vec=146 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[19312,19490])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=26 vec=146 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[20022,20200])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=26 vec=146 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[19312,19490])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=26 vec=146 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[20022,20200])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=26 vec=146 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[20022,20200])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=27 vec=276 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[20732,20910])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=27 vec=276 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[20022,20200])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=27 vec=276 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[20732,20910])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=27 vec=276 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[20022,20200])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=27 vec=276 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[20732,20910])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=27 vec=276 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[20022,20200])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=27 vec=276 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[20732,20910])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=27 vec=276 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[20022,20200])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=27 vec=276 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[20732,20910])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=27 vec=276 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[20732,20910])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=28 vec=5 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[21442,21620])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=28 vec=5 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[20732,20910])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=28 vec=5 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[21442,21620])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=28 vec=5 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[20732,20910])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=28 vec=5 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[21442,21620])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=28 vec=5 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[20732,20910])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=28 vec=5 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[21442,21620])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=28 vec=5 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[20732,20910])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=28 vec=5 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[21442,21620])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=28 vec=5 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[21442,21620])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=29 vec=115 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[22152,22330])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=29 vec=115 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[21442,21620])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=29 vec=115 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[22152,22330])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=29 vec=115 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[21442,21620])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=29 vec=115 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[22152,22330])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=29 vec=115 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[21442,21620])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=29 vec=115 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[22152,22330])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=29 vec=115 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[21442,21620])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=29 vec=115 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[22152,22330])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=29 vec=115 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[22152,22330])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=30 vec=141 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[22862,23040])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=30 vec=141 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[22152,22330])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=30 vec=141 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[22862,23040])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=30 vec=141 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[22152,22330])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=30 vec=141 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[22862,23040])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=30 vec=141 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[22152,22330])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=30 vec=141 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[22862,23040])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=30 vec=141 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[22152,22330])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=30 vec=141 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[22862,23040])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=30 vec=141 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[22862,23040])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=31 vec=495 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[23572,23750])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=31 vec=495 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[22862,23040])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=31 vec=495 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[23572,23750])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=31 vec=495 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[22862,23040])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=31 vec=495 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[23572,23750])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=31 vec=495 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[22862,23040])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=31 vec=495 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[23572,23750])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=31 vec=495 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[22862,23040])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=31 vec=495 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[23572,23750])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=31 vec=495 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[23572,23750])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=32 vec=105 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[24282,24460])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=32 vec=105 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[23572,23750])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=32 vec=105 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[24282,24460])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=32 vec=105 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[23572,23750])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=32 vec=105 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[24282,24460])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=32 vec=105 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[23572,23750])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=32 vec=105 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[24282,24460])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=32 vec=105 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[23572,23750])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=32 vec=105 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[24282,24460])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=32 vec=105 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[24282,24460])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=33 vec=288 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[24992,25170])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=33 vec=288 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[24282,24460])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=33 vec=288 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[24992,25170])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=33 vec=288 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[24282,24460])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=33 vec=288 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[24992,25170])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=33 vec=288 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[24282,24460])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=33 vec=288 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[24992,25170])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=33 vec=288 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[24282,24460])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=33 vec=288 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[24992,25170])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=33 vec=288 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[24992,25170])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=34 vec=455 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[25702,25880])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=34 vec=455 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[24992,25170])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=34 vec=455 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[25702,25880])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=34 vec=455 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[24992,25170])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=34 vec=455 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[25702,25880])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=34 vec=455 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[24992,25170])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=34 vec=455 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[25702,25880])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=34 vec=455 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[24992,25170])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=34 vec=455 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[25702,25880])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=34 vec=455 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[25702,25880])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=35 vec=282 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[26412,26590])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=35 vec=282 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[25702,25880])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=35 vec=282 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[26412,26590])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=35 vec=282 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[25702,25880])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=35 vec=282 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[26412,26590])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=35 vec=282 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[25702,25880])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=35 vec=282 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[26412,26590])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=35 vec=282 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[25702,25880])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=35 vec=282 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[26412,26590])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=35 vec=282 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[26412,26590])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=36 vec=49 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[27122,27300])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=36 vec=49 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[26412,26590])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=36 vec=49 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[27122,27300])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=36 vec=49 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[26412,26590])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=36 vec=49 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[27122,27300])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=36 vec=49 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[26412,26590])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=36 vec=49 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[27122,27300])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=36 vec=49 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[26412,26590])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=36 vec=49 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[27122,27300])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=36 vec=49 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[27122,27300])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=37 vec=500 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[27832,28010])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=37 vec=500 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[27122,27300])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=37 vec=500 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[27832,28010])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=37 vec=500 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[27122,27300])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=37 vec=500 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[27832,28010])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=37 vec=500 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[27122,27300])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=37 vec=500 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[27832,28010])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=37 vec=500 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[27122,27300])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=37 vec=500 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[27832,28010])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=37 vec=500 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[27832,28010])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=38 vec=133 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[28542,28720])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=38 vec=133 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[27832,28010])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=38 vec=133 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[28542,28720])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=38 vec=133 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[27832,28010])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=38 vec=133 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[28542,28720])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=38 vec=133 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[27832,28010])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=38 vec=133 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[28542,28720])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=38 vec=133 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[27832,28010])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=38 vec=133 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[28542,28720])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=38 vec=133 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[28542,28720])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=39 vec=97 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[29252,29430])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=39 vec=97 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[28542,28720])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=39 vec=97 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[29252,29430])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=39 vec=97 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[28542,28720])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=39 vec=97 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[29252,29430])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=39 vec=97 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[28542,28720])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=39 vec=97 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[29252,29430])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=39 vec=97 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[28542,28720])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=39 vec=97 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[29252,29430])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=39 vec=97 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[29252,29430])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=40 vec=194 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[29962,30140])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=40 vec=194 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[29252,29430])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=40 vec=194 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[29962,30140])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=40 vec=194 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[29252,29430])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=40 vec=194 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[29962,30140])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=40 vec=194 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[29252,29430])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=40 vec=194 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[29962,30140])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=40 vec=194 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[29252,29430])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=40 vec=194 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[29962,30140])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=40 vec=194 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[29962,30140])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=41 vec=202 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[30672,30850])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=41 vec=202 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[29962,30140])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=41 vec=202 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[30672,30850])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=41 vec=202 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[29962,30140])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=41 vec=202 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[30672,30850])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=41 vec=202 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[29962,30140])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=41 vec=202 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[30672,30850])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=41 vec=202 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[29962,30140])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=41 vec=202 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[30672,30850])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=41 vec=202 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[30672,30850])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=42 vec=32 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[31382,31560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=42 vec=32 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[30672,30850])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=42 vec=32 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[31382,31560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=42 vec=32 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[30672,30850])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=42 vec=32 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[31382,31560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=42 vec=32 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[30672,30850])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=42 vec=32 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[31382,31560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=42 vec=32 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[30672,30850])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=42 vec=32 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[31382,31560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=42 vec=32 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[31382,31560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=43 vec=127 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[32092,32269])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=43 vec=127 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[31382,31560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=43 vec=127 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[32092,32269])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=43 vec=127 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[31382,31560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=43 vec=127 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[32092,32269])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=43 vec=127 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[31382,31560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=43 vec=127 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[32092,32269])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=43 vec=127 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[31382,31560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=43 vec=127 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[32092,32269])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=43 vec=127 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[32092,32270])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=44 vec=70 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[32802,32980])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=44 vec=70 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[32092,32270])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=44 vec=70 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[32802,32980])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=44 vec=70 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[32092,32270])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=44 vec=70 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[32802,32980])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=44 vec=70 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[32092,32270])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=44 vec=70 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[32802,32980])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=44 vec=70 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[32092,32270])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=44 vec=70 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[32802,32980])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=44 vec=70 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[32802,32980])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=45 vec=463 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[33512,33690])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=45 vec=463 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[32802,32980])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=45 vec=463 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[33512,33690])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=45 vec=463 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[32802,32980])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=45 vec=463 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[33512,33690])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=45 vec=463 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[32802,32980])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=45 vec=463 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[33512,33690])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=45 vec=463 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[32802,32980])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=45 vec=463 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[33512,33690])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=45 vec=463 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[33512,33690])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=46 vec=232 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[34222,34400])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=46 vec=232 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[33512,33690])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=46 vec=232 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[34222,34400])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=46 vec=232 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[33512,33690])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=46 vec=232 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[34222,34400])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=46 vec=232 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[33512,33690])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=46 vec=232 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[34222,34400])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=46 vec=232 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[33512,33690])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=46 vec=232 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[34222,34400])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=46 vec=232 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[34222,34400])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=47 vec=395 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[34932,35110])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=47 vec=395 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[34222,34400])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=47 vec=395 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[34932,35110])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=47 vec=395 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[34222,34400])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=47 vec=395 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[34932,35110])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=47 vec=395 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[34222,34400])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=47 vec=395 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[34932,35110])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=47 vec=395 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[34222,34400])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=47 vec=395 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[34932,35110])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=47 vec=395 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[34932,35110])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=48 vec=85 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[35642,35820])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=48 vec=85 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[34932,35110])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=48 vec=85 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[35642,35820])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=48 vec=85 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[34932,35110])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=48 vec=85 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[35642,35820])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=48 vec=85 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[34932,35110])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=48 vec=85 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[35642,35820])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=48 vec=85 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[34932,35110])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=48 vec=85 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[35642,35820])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=48 vec=85 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[35642,35820])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=49 vec=44 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[36352,36530])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=49 vec=44 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[35642,35820])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=49 vec=44 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[36352,36530])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=49 vec=44 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[35642,35820])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=49 vec=44 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[36352,36530])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=49 vec=44 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[35642,35820])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=49 vec=44 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[36352,36530])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=49 vec=44 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[35642,35820])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=49 vec=44 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[36352,36530])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=49 vec=44 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[36352,36530])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=50 vec=362 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[37062,37240])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=50 vec=362 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[36352,36530])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=50 vec=362 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[37062,37240])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=50 vec=362 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[36352,36530])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=50 vec=362 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[37062,37240])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=50 vec=362 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[36352,36530])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=50 vec=362 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[37062,37240])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=50 vec=362 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[36352,36530])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=50 vec=362 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[37062,37240])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=50 vec=362 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[37062,37240])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=51 vec=421 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[37772,37950])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=51 vec=421 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[37062,37240])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=51 vec=421 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[37772,37950])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=51 vec=421 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[37062,37240])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=51 vec=421 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[37772,37950])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=51 vec=421 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[37062,37240])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=51 vec=421 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[37772,37950])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=51 vec=421 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[37062,37240])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=51 vec=421 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[37772,37950])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=51 vec=421 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[37772,37950])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=52 vec=24 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[38482,38660])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=52 vec=24 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[37772,37950])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=52 vec=24 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[38482,38660])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=52 vec=24 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[37772,37950])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=52 vec=24 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[38482,38660])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=52 vec=24 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[37772,37950])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=52 vec=24 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[38482,38660])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=52 vec=24 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[37772,37950])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=52 vec=24 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[38482,38660])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=52 vec=24 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[38482,38660])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=53 vec=301 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[39192,39370])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=53 vec=301 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[38482,38660])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=53 vec=301 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[39192,39370])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=53 vec=301 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[38482,38660])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=53 vec=301 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[39192,39370])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=53 vec=301 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[38482,38660])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=53 vec=301 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[39192,39370])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=53 vec=301 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[38482,38660])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=53 vec=301 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[39192,39370])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=53 vec=301 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[39192,39370])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=54 vec=22 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[39902,40080])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=54 vec=22 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[39192,39370])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=54 vec=22 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[39902,40080])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=54 vec=22 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[39192,39370])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=54 vec=22 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[39902,40080])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=54 vec=22 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[39192,39370])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=54 vec=22 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[39902,40080])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=54 vec=22 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[39192,39370])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=54 vec=22 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[39902,40080])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=54 vec=22 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[39902,40080])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=55 vec=493 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[40612,40790])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=55 vec=493 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[39902,40080])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=55 vec=493 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[40612,40790])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=55 vec=493 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[39902,40080])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=55 vec=493 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[40612,40790])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=55 vec=493 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[39902,40080])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=55 vec=493 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[40612,40790])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=55 vec=493 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[39902,40080])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=55 vec=493 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[40612,40790])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=55 vec=493 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[40612,40790])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=56 vec=187 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[41322,41500])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=56 vec=187 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[40612,40790])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=56 vec=187 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[41322,41500])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=56 vec=187 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[40612,40790])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=56 vec=187 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[41322,41500])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=56 vec=187 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[40612,40790])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=56 vec=187 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[41322,41500])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=56 vec=187 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[40612,40790])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=56 vec=187 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[41322,41500])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=56 vec=187 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[41322,41500])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=57 vec=166 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[42032,42210])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=57 vec=166 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[41322,41500])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=57 vec=166 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[42032,42210])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=57 vec=166 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[41322,41500])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=57 vec=166 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[42032,42210])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=57 vec=166 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[41322,41500])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=57 vec=166 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[42032,42210])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=57 vec=166 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[41322,41500])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=57 vec=166 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[42032,42210])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=57 vec=166 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[42032,42210])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=58 vec=39 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[42742,42920])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=58 vec=39 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[42032,42210])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=58 vec=39 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[42742,42920])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=58 vec=39 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[42032,42210])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=58 vec=39 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[42742,42920])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=58 vec=39 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[42032,42210])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=58 vec=39 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[42742,42920])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=58 vec=39 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[42032,42210])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=58 vec=39 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[42742,42920])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=58 vec=39 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[42742,42920])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=59 vec=213 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[43452,43630])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=59 vec=213 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[42742,42920])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=59 vec=213 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[43452,43630])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=59 vec=213 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[42742,42920])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=59 vec=213 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[43452,43630])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=59 vec=213 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[42742,42920])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=59 vec=213 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[43452,43630])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=59 vec=213 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[42742,42920])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=59 vec=213 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[43452,43630])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=59 vec=213 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[43452,43630])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=60 vec=191 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[44162,44340])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=60 vec=191 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[43452,43630])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=60 vec=191 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[44162,44340])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=60 vec=191 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[43452,43630])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=60 vec=191 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[44162,44340])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=60 vec=191 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[43452,43630])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=60 vec=191 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[44162,44340])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=60 vec=191 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[43452,43630])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=60 vec=191 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[44162,44340])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=60 vec=191 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[44162,44340])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=61 vec=264 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[44872,45050])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=61 vec=264 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[44162,44340])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=61 vec=264 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[44872,45050])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=61 vec=264 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[44162,44340])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=61 vec=264 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[44872,45050])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=61 vec=264 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[44162,44340])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=61 vec=264 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[44872,45050])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=61 vec=264 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[44162,44340])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=61 vec=264 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[44872,45050])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=61 vec=264 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[44872,45050])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=62 vec=229 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[45582,45760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=62 vec=229 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[44872,45050])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=62 vec=229 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[45582,45760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=62 vec=229 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[44872,45050])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=62 vec=229 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[45582,45760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=62 vec=229 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[44872,45050])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=62 vec=229 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[45582,45760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=62 vec=229 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[44872,45050])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=62 vec=229 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[45582,45760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=62 vec=229 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[45582,45760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=63 vec=227 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[46292,46470])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=63 vec=227 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[45582,45760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=63 vec=227 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[46292,46470])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=63 vec=227 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[45582,45760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=63 vec=227 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[46292,46470])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=63 vec=227 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[45582,45760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=63 vec=227 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[46292,46470])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=63 vec=227 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[45582,45760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=63 vec=227 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[46292,46470])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=63 vec=227 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[46292,46470])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=64 vec=420 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[47002,47180])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=64 vec=420 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[46292,46470])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=64 vec=420 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[47002,47180])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=64 vec=420 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[46292,46470])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=64 vec=420 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[47002,47180])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=64 vec=420 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[46292,46470])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=64 vec=420 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[47002,47180])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=64 vec=420 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[46292,46470])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=64 vec=420 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[47002,47180])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=64 vec=420 reg c4 expected=0 measured=$&m"
end
echo "CHKVEC k=64 vec=420 done"
let m = mean(v(xdut.s0)[47002,47180])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=65 vec=303 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[47712,47890])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=65 vec=303 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[47002,47180])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=65 vec=303 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[47712,47890])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=65 vec=303 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[47002,47180])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=65 vec=303 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[47712,47890])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=65 vec=303 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[47002,47180])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=65 vec=303 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[47712,47890])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=65 vec=303 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[47002,47180])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=65 vec=303 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[47712,47890])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=65 vec=303 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[47712,47890])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=66 vec=177 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[48422,48600])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=66 vec=177 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[47712,47890])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=66 vec=177 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[48422,48600])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=66 vec=177 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[47712,47890])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=66 vec=177 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[48422,48600])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=66 vec=177 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[47712,47890])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=66 vec=177 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[48422,48600])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=66 vec=177 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[47712,47890])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=66 vec=177 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[48422,48600])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=66 vec=177 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[48422,48600])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=67 vec=437 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[49132,49310])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=67 vec=437 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[48422,48600])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=67 vec=437 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[49132,49310])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=67 vec=437 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[48422,48600])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=67 vec=437 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[49132,49310])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=67 vec=437 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[48422,48600])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=67 vec=437 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[49132,49310])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=67 vec=437 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[48422,48600])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=67 vec=437 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[49132,49310])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=67 vec=437 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[49132,49310])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=68 vec=376 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[49842,50020])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=68 vec=376 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[49132,49310])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=68 vec=376 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[49842,50020])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=68 vec=376 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[49132,49310])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=68 vec=376 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[49842,50020])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=68 vec=376 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[49132,49310])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=68 vec=376 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[49842,50020])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=68 vec=376 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[49132,49310])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=68 vec=376 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[49842,50020])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=68 vec=376 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[49842,50020])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=69 vec=60 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[50552,50730])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=69 vec=60 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[49842,50020])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=69 vec=60 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[50552,50730])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=69 vec=60 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[49842,50020])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=69 vec=60 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[50552,50730])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=69 vec=60 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[49842,50020])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=69 vec=60 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[50552,50730])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=69 vec=60 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[49842,50020])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=69 vec=60 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[50552,50730])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=69 vec=60 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[50552,50730])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=70 vec=75 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[51262,51440])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=70 vec=75 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[50552,50730])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=70 vec=75 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[51262,51440])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=70 vec=75 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[50552,50730])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=70 vec=75 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[51262,51440])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=70 vec=75 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[50552,50730])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=70 vec=75 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[51262,51440])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=70 vec=75 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[50552,50730])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=70 vec=75 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[51262,51440])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=70 vec=75 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[51262,51440])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=71 vec=56 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[51972,52150])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=71 vec=56 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[51262,51440])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=71 vec=56 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[51972,52150])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=71 vec=56 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[51262,51440])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=71 vec=56 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[51972,52150])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=71 vec=56 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[51262,51440])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=71 vec=56 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[51972,52150])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=71 vec=56 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[51262,51440])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=71 vec=56 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[51972,52150])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=71 vec=56 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[51972,52150])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=72 vec=451 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[52682,52860])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=72 vec=451 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[51972,52150])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=72 vec=451 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[52682,52860])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=72 vec=451 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[51972,52150])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=72 vec=451 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[52682,52860])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=72 vec=451 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[51972,52150])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=72 vec=451 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[52682,52860])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=72 vec=451 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[51972,52150])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=72 vec=451 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[52682,52860])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=72 vec=451 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[52682,52860])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=73 vec=36 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[53392,53570])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=73 vec=36 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[52682,52860])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=73 vec=36 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[53392,53570])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=73 vec=36 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[52682,52860])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=73 vec=36 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[53392,53570])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=73 vec=36 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[52682,52860])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=73 vec=36 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[53392,53570])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=73 vec=36 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[52682,52860])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=73 vec=36 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[53392,53570])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=73 vec=36 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[53392,53570])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=74 vec=188 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[54102,54280])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=74 vec=188 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[53392,53570])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=74 vec=188 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[54102,54280])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=74 vec=188 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[53392,53570])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=74 vec=188 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[54102,54280])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=74 vec=188 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[53392,53570])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=74 vec=188 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[54102,54280])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=74 vec=188 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[53392,53570])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=74 vec=188 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[54102,54280])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=74 vec=188 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[54102,54280])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=75 vec=16 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[54812,54990])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=75 vec=16 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[54102,54280])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=75 vec=16 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[54812,54990])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=75 vec=16 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[54102,54280])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=75 vec=16 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[54812,54990])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=75 vec=16 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[54102,54280])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=75 vec=16 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[54812,54990])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=75 vec=16 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[54102,54280])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=75 vec=16 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[54812,54990])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=75 vec=16 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[54812,54990])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=76 vec=292 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[55522,55700])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=76 vec=292 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[54812,54990])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=76 vec=292 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[55522,55700])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=76 vec=292 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[54812,54990])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=76 vec=292 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[55522,55700])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=76 vec=292 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[54812,54990])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=76 vec=292 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[55522,55700])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=76 vec=292 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[54812,54990])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=76 vec=292 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[55522,55700])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=76 vec=292 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[55522,55700])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=77 vec=100 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[56232,56410])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=77 vec=100 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[55522,55700])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=77 vec=100 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[56232,56410])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=77 vec=100 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[55522,55700])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=77 vec=100 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[56232,56410])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=77 vec=100 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[55522,55700])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=77 vec=100 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[56232,56410])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=77 vec=100 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[55522,55700])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=77 vec=100 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[56232,56410])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=77 vec=100 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[56232,56410])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=78 vec=295 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[56942,57120])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=78 vec=295 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[56232,56410])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=78 vec=295 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[56942,57120])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=78 vec=295 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[56232,56410])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=78 vec=295 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[56942,57120])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=78 vec=295 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[56232,56410])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=78 vec=295 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[56942,57120])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=78 vec=295 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[56232,56410])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=78 vec=295 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[56942,57120])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=78 vec=295 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[56942,57120])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=79 vec=17 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[57652,57830])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=79 vec=17 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[56942,57120])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=79 vec=17 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[57652,57830])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=79 vec=17 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[56942,57120])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=79 vec=17 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[57652,57830])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=79 vec=17 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[56942,57120])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=79 vec=17 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[57652,57830])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=79 vec=17 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[56942,57120])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=79 vec=17 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[57652,57830])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=79 vec=17 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[57652,57830])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=80 vec=62 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[58362,58540])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=80 vec=62 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[57652,57830])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=80 vec=62 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[58362,58540])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=80 vec=62 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[57652,57830])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=80 vec=62 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[58362,58540])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=80 vec=62 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[57652,57830])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=80 vec=62 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[58362,58540])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=80 vec=62 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[57652,57830])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=80 vec=62 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[58362,58540])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=80 vec=62 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[58362,58540])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=81 vec=153 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[59072,59250])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=81 vec=153 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[58362,58540])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=81 vec=153 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[59072,59250])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=81 vec=153 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[58362,58540])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=81 vec=153 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[59072,59250])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=81 vec=153 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[58362,58540])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=81 vec=153 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[59072,59250])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=81 vec=153 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[58362,58540])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=81 vec=153 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[59072,59250])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=81 vec=153 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[59072,59250])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=82 vec=403 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[59782,59960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=82 vec=403 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[59072,59250])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=82 vec=403 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[59782,59960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=82 vec=403 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[59072,59250])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=82 vec=403 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[59782,59960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=82 vec=403 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[59072,59250])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=82 vec=403 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[59782,59960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=82 vec=403 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[59072,59250])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=82 vec=403 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[59782,59960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=82 vec=403 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[59782,59960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=83 vec=410 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[60492,60670])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=83 vec=410 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[59782,59960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=83 vec=410 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[60492,60670])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=83 vec=410 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[59782,59960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=83 vec=410 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[60492,60670])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=83 vec=410 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[59782,59960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=83 vec=410 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[60492,60670])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=83 vec=410 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[59782,59960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=83 vec=410 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[60492,60670])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=83 vec=410 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[60492,60670])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=84 vec=484 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[61202,61380])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=84 vec=484 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[60492,60670])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=84 vec=484 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[61202,61380])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=84 vec=484 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[60492,60670])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=84 vec=484 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[61202,61380])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=84 vec=484 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[60492,60670])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=84 vec=484 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[61202,61380])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=84 vec=484 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[60492,60670])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=84 vec=484 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[61202,61380])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=84 vec=484 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[61202,61380])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=85 vec=387 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[61912,62089])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=85 vec=387 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[61202,61380])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=85 vec=387 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[61912,62089])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=85 vec=387 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[61202,61380])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=85 vec=387 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[61912,62089])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=85 vec=387 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[61202,61380])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=85 vec=387 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[61912,62089])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=85 vec=387 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[61202,61380])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=85 vec=387 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[61912,62089])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=85 vec=387 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[61912,62090])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=86 vec=8 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[62622,62800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=86 vec=8 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[61912,62090])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=86 vec=8 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[62622,62800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=86 vec=8 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[61912,62090])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=86 vec=8 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[62622,62800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=86 vec=8 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[61912,62090])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=86 vec=8 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[62622,62800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=86 vec=8 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[61912,62090])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=86 vec=8 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[62622,62800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=86 vec=8 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[62622,62800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=87 vec=444 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[63332,63510])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=87 vec=444 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[62622,62800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=87 vec=444 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[63332,63510])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=87 vec=444 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[62622,62800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=87 vec=444 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[63332,63510])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=87 vec=444 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[62622,62800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=87 vec=444 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[63332,63510])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=87 vec=444 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[62622,62800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=87 vec=444 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[63332,63510])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=87 vec=444 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[63332,63510])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=88 vec=397 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[64042,64220])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=88 vec=397 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[63332,63510])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=88 vec=397 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[64042,64220])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=88 vec=397 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[63332,63510])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=88 vec=397 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[64042,64220])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=88 vec=397 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[63332,63510])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=88 vec=397 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[64042,64220])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=88 vec=397 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[63332,63510])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=88 vec=397 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[64042,64220])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=88 vec=397 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[64042,64220])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=89 vec=491 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[64752,64930])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=89 vec=491 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[64042,64220])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=89 vec=491 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[64752,64930])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=89 vec=491 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[64042,64220])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=89 vec=491 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[64752,64930])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=89 vec=491 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[64042,64220])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=89 vec=491 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[64752,64930])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=89 vec=491 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[64042,64220])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=89 vec=491 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[64752,64930])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=89 vec=491 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[64752,64930])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=90 vec=221 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[65462,65640])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=90 vec=221 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[64752,64930])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=90 vec=221 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[65462,65640])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=90 vec=221 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[64752,64930])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=90 vec=221 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[65462,65640])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=90 vec=221 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[64752,64930])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=90 vec=221 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[65462,65640])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=90 vec=221 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[64752,64930])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=90 vec=221 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[65462,65640])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=90 vec=221 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[65462,65640])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=91 vec=12 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[66172,66350])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=91 vec=12 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[65462,65640])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=91 vec=12 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[66172,66350])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=91 vec=12 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[65462,65640])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=91 vec=12 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[66172,66350])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=91 vec=12 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[65462,65640])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=91 vec=12 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[66172,66350])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=91 vec=12 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[65462,65640])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=91 vec=12 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[66172,66350])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=91 vec=12 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[66172,66350])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=92 vec=212 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[66882,67060])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=92 vec=212 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[66172,66350])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=92 vec=212 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[66882,67060])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=92 vec=212 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[66172,66350])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=92 vec=212 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[66882,67060])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=92 vec=212 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[66172,66350])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=92 vec=212 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[66882,67060])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=92 vec=212 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[66172,66350])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=92 vec=212 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[66882,67060])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=92 vec=212 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[66882,67060])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=93 vec=241 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[67592,67770])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=93 vec=241 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[66882,67060])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=93 vec=241 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[67592,67770])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=93 vec=241 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[66882,67060])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=93 vec=241 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[67592,67770])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=93 vec=241 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[66882,67060])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=93 vec=241 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[67592,67770])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=93 vec=241 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[66882,67060])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=93 vec=241 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[67592,67770])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=93 vec=241 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[67592,67770])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=94 vec=106 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[68302,68480])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=94 vec=106 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[67592,67770])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=94 vec=106 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[68302,68480])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=94 vec=106 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[67592,67770])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=94 vec=106 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[68302,68480])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=94 vec=106 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[67592,67770])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=94 vec=106 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[68302,68480])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=94 vec=106 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[67592,67770])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=94 vec=106 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[68302,68480])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=94 vec=106 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[68302,68480])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=95 vec=260 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[69012,69190])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=95 vec=260 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[68302,68480])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=95 vec=260 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[69012,69190])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=95 vec=260 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[68302,68480])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=95 vec=260 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[69012,69190])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=95 vec=260 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[68302,68480])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=95 vec=260 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[69012,69190])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=95 vec=260 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[68302,68480])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=95 vec=260 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[69012,69190])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=95 vec=260 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[69012,69190])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=96 vec=337 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[69722,69900])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=96 vec=337 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[69012,69190])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=96 vec=337 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[69722,69900])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=96 vec=337 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[69012,69190])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=96 vec=337 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[69722,69900])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=96 vec=337 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[69012,69190])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=96 vec=337 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[69722,69900])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=96 vec=337 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[69012,69190])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=96 vec=337 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[69722,69900])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=96 vec=337 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[69722,69900])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=97 vec=320 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[70432,70610])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=97 vec=320 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[69722,69900])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=97 vec=320 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[70432,70610])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=97 vec=320 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[69722,69900])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=97 vec=320 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[70432,70610])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=97 vec=320 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[69722,69900])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=97 vec=320 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[70432,70610])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=97 vec=320 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[69722,69900])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=97 vec=320 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[70432,70610])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=97 vec=320 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[70432,70610])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=98 vec=477 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[71142,71320])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=98 vec=477 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[70432,70610])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=98 vec=477 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[71142,71320])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=98 vec=477 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[70432,70610])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=98 vec=477 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[71142,71320])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=98 vec=477 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[70432,70610])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=98 vec=477 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[71142,71320])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=98 vec=477 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[70432,70610])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=98 vec=477 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[71142,71320])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=98 vec=477 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[71142,71320])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=99 vec=152 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[71852,72030])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=99 vec=152 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[71142,71320])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=99 vec=152 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[71852,72030])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=99 vec=152 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[71142,71320])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=99 vec=152 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[71852,72030])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=99 vec=152 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[71142,71320])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=99 vec=152 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[71852,72030])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=99 vec=152 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[71142,71320])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=99 vec=152 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[71852,72030])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=99 vec=152 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[71852,72030])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=100 vec=9 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[72562,72740])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=100 vec=9 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[71852,72030])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=100 vec=9 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[72562,72740])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=100 vec=9 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[71852,72030])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=100 vec=9 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[72562,72740])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=100 vec=9 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[71852,72030])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=100 vec=9 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[72562,72740])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=100 vec=9 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[71852,72030])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=100 vec=9 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[72562,72740])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=100 vec=9 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[72562,72740])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=101 vec=98 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[73272,73450])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=101 vec=98 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[72562,72740])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=101 vec=98 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[73272,73450])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=101 vec=98 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[72562,72740])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=101 vec=98 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[73272,73450])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=101 vec=98 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[72562,72740])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=101 vec=98 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[73272,73450])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=101 vec=98 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[72562,72740])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=101 vec=98 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[73272,73450])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=101 vec=98 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[73272,73450])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=102 vec=467 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[73982,74160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=102 vec=467 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[73272,73450])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=102 vec=467 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[73982,74160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=102 vec=467 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[73272,73450])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=102 vec=467 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[73982,74160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=102 vec=467 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[73272,73450])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=102 vec=467 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[73982,74160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=102 vec=467 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[73272,73450])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=102 vec=467 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[73982,74160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=102 vec=467 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[73982,74160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=103 vec=20 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[74692,74870])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=103 vec=20 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[73982,74160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=103 vec=20 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[74692,74870])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=103 vec=20 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[73982,74160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=103 vec=20 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[74692,74870])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=103 vec=20 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[73982,74160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=103 vec=20 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[74692,74870])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=103 vec=20 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[73982,74160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=103 vec=20 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[74692,74870])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=103 vec=20 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[74692,74870])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=104 vec=461 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[75402,75580])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=104 vec=461 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[74692,74870])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=104 vec=461 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[75402,75580])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=104 vec=461 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[74692,74870])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=104 vec=461 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[75402,75580])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=104 vec=461 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[74692,74870])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=104 vec=461 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[75402,75580])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=104 vec=461 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[74692,74870])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=104 vec=461 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[75402,75580])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=104 vec=461 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[75402,75580])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=105 vec=193 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[76112,76290])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=105 vec=193 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[75402,75580])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=105 vec=193 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[76112,76290])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=105 vec=193 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[75402,75580])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=105 vec=193 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[76112,76290])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=105 vec=193 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[75402,75580])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=105 vec=193 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[76112,76290])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=105 vec=193 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[75402,75580])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=105 vec=193 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[76112,76290])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=105 vec=193 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[76112,76290])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=106 vec=31 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[76822,77000])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=106 vec=31 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[76112,76290])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=106 vec=31 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[76822,77000])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=106 vec=31 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[76112,76290])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=106 vec=31 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[76822,77000])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=106 vec=31 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[76112,76290])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=106 vec=31 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[76822,77000])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=106 vec=31 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[76112,76290])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=106 vec=31 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[76822,77000])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=106 vec=31 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[76822,77000])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=107 vec=107 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[77532,77710])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=107 vec=107 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[76822,77000])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=107 vec=107 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[77532,77710])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=107 vec=107 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[76822,77000])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=107 vec=107 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[77532,77710])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=107 vec=107 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[76822,77000])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=107 vec=107 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[77532,77710])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=107 vec=107 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[76822,77000])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=107 vec=107 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[77532,77710])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=107 vec=107 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[77532,77710])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=108 vec=486 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[78242,78420])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=108 vec=486 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[77532,77710])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=108 vec=486 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[78242,78420])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=108 vec=486 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[77532,77710])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=108 vec=486 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[78242,78420])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=108 vec=486 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[77532,77710])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=108 vec=486 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[78242,78420])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=108 vec=486 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[77532,77710])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=108 vec=486 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[78242,78420])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=108 vec=486 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[78242,78420])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=109 vec=454 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[78952,79130])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=109 vec=454 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[78242,78420])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=109 vec=454 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[78952,79130])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=109 vec=454 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[78242,78420])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=109 vec=454 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[78952,79130])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=109 vec=454 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[78242,78420])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=109 vec=454 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[78952,79130])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=109 vec=454 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[78242,78420])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=109 vec=454 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[78952,79130])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=109 vec=454 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[78952,79130])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=110 vec=155 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[79662,79840])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=110 vec=155 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[78952,79130])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=110 vec=155 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[79662,79840])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=110 vec=155 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[78952,79130])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=110 vec=155 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[79662,79840])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=110 vec=155 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[78952,79130])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=110 vec=155 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[79662,79840])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=110 vec=155 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[78952,79130])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=110 vec=155 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[79662,79840])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=110 vec=155 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[79662,79840])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=111 vec=502 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[80372,80550])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=111 vec=502 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[79662,79840])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=111 vec=502 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[80372,80550])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=111 vec=502 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[79662,79840])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=111 vec=502 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[80372,80550])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=111 vec=502 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[79662,79840])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=111 vec=502 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[80372,80550])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=111 vec=502 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[79662,79840])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=111 vec=502 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[80372,80550])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=111 vec=502 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[80372,80550])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=112 vec=400 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[81082,81260])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=112 vec=400 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[80372,80550])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=112 vec=400 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[81082,81260])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=112 vec=400 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[80372,80550])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=112 vec=400 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[81082,81260])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=112 vec=400 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[80372,80550])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=112 vec=400 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[81082,81260])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=112 vec=400 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[80372,80550])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=112 vec=400 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[81082,81260])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=112 vec=400 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[81082,81260])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=113 vec=357 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[81792,81970])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=113 vec=357 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[81082,81260])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=113 vec=357 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[81792,81970])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=113 vec=357 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[81082,81260])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=113 vec=357 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[81792,81970])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=113 vec=357 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[81082,81260])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=113 vec=357 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[81792,81970])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=113 vec=357 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[81082,81260])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=113 vec=357 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[81792,81970])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=113 vec=357 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[81792,81970])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=114 vec=505 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[82502,82680])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=114 vec=505 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[81792,81970])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=114 vec=505 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[82502,82680])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=114 vec=505 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[81792,81970])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=114 vec=505 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[82502,82680])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=114 vec=505 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[81792,81970])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=114 vec=505 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[82502,82680])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=114 vec=505 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[81792,81970])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=114 vec=505 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[82502,82680])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=114 vec=505 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[82502,82680])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=115 vec=148 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[83212,83390])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=115 vec=148 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[82502,82680])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=115 vec=148 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[83212,83390])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=115 vec=148 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[82502,82680])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=115 vec=148 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[83212,83390])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=115 vec=148 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[82502,82680])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=115 vec=148 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[83212,83390])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=115 vec=148 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[82502,82680])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=115 vec=148 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[83212,83390])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=115 vec=148 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[83212,83390])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=116 vec=271 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[83922,84100])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=116 vec=271 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[83212,83390])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=116 vec=271 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[83922,84100])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=116 vec=271 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[83212,83390])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=116 vec=271 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[83922,84100])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=116 vec=271 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[83212,83390])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=116 vec=271 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[83922,84100])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=116 vec=271 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[83212,83390])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=116 vec=271 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[83922,84100])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=116 vec=271 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[83922,84100])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=117 vec=30 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[84632,84810])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=117 vec=30 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[83922,84100])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=117 vec=30 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[84632,84810])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=117 vec=30 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[83922,84100])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=117 vec=30 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[84632,84810])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=117 vec=30 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[83922,84100])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=117 vec=30 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[84632,84810])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=117 vec=30 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[83922,84100])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=117 vec=30 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[84632,84810])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=117 vec=30 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[84632,84810])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=118 vec=160 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[85342,85520])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=118 vec=160 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[84632,84810])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=118 vec=160 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[85342,85520])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=118 vec=160 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[84632,84810])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=118 vec=160 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[85342,85520])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=118 vec=160 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[84632,84810])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=118 vec=160 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[85342,85520])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=118 vec=160 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[84632,84810])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=118 vec=160 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[85342,85520])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=118 vec=160 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[85342,85520])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=119 vec=339 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[86052,86230])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=119 vec=339 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[85342,85520])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=119 vec=339 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[86052,86230])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=119 vec=339 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[85342,85520])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=119 vec=339 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[86052,86230])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=119 vec=339 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[85342,85520])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=119 vec=339 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[86052,86230])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=119 vec=339 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[85342,85520])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=119 vec=339 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[86052,86230])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=119 vec=339 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[86052,86230])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=120 vec=414 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[86762,86940])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=120 vec=414 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[86052,86230])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=120 vec=414 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[86762,86940])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=120 vec=414 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[86052,86230])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=120 vec=414 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[86762,86940])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=120 vec=414 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[86052,86230])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=120 vec=414 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[86762,86940])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=120 vec=414 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[86052,86230])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=120 vec=414 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[86762,86940])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=120 vec=414 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[86762,86940])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=121 vec=353 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[87472,87650])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=121 vec=353 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[86762,86940])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=121 vec=353 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[87472,87650])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=121 vec=353 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[86762,86940])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=121 vec=353 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[87472,87650])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=121 vec=353 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[86762,86940])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=121 vec=353 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[87472,87650])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=121 vec=353 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[86762,86940])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=121 vec=353 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[87472,87650])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=121 vec=353 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[87472,87650])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=122 vec=175 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[88182,88360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=122 vec=175 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[87472,87650])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=122 vec=175 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[88182,88360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=122 vec=175 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[87472,87650])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=122 vec=175 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[88182,88360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=122 vec=175 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[87472,87650])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=122 vec=175 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[88182,88360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=122 vec=175 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[87472,87650])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=122 vec=175 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[88182,88360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=122 vec=175 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[88182,88360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=123 vec=367 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[88892,89070])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=123 vec=367 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[88182,88360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=123 vec=367 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[88892,89070])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=123 vec=367 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[88182,88360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=123 vec=367 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[88892,89070])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=123 vec=367 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[88182,88360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=123 vec=367 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[88892,89070])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=123 vec=367 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[88182,88360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=123 vec=367 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[88892,89070])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=123 vec=367 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[88892,89070])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=124 vec=180 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[89602,89780])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=124 vec=180 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[88892,89070])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=124 vec=180 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[89602,89780])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=124 vec=180 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[88892,89070])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=124 vec=180 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[89602,89780])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=124 vec=180 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[88892,89070])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=124 vec=180 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[89602,89780])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=124 vec=180 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[88892,89070])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=124 vec=180 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[89602,89780])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=124 vec=180 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[89602,89780])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=125 vec=441 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[90312,90490])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=125 vec=441 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[89602,89780])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=125 vec=441 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[90312,90490])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=125 vec=441 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[89602,89780])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=125 vec=441 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[90312,90490])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=125 vec=441 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[89602,89780])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=125 vec=441 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[90312,90490])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=125 vec=441 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[89602,89780])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=125 vec=441 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[90312,90490])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=125 vec=441 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[90312,90490])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=126 vec=377 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[91022,91200])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=126 vec=377 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[90312,90490])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=126 vec=377 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[91022,91200])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=126 vec=377 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[90312,90490])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=126 vec=377 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[91022,91200])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=126 vec=377 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[90312,90490])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=126 vec=377 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[91022,91200])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=126 vec=377 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[90312,90490])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=126 vec=377 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[91022,91200])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=126 vec=377 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[91022,91200])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=127 vec=298 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[91732,91910])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=127 vec=298 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[91022,91200])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=127 vec=298 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[91732,91910])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=127 vec=298 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[91022,91200])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=127 vec=298 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[91732,91910])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=127 vec=298 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[91022,91200])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=127 vec=298 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[91732,91910])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=127 vec=298 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[91022,91200])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=127 vec=298 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[91732,91910])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=127 vec=298 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[91732,91910])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=128 vec=74 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[92442,92620])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=128 vec=74 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[91732,91910])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=128 vec=74 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[92442,92620])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=128 vec=74 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[91732,91910])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=128 vec=74 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[92442,92620])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=128 vec=74 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[91732,91910])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=128 vec=74 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[92442,92620])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=128 vec=74 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[91732,91910])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=128 vec=74 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[92442,92620])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T710_c0 k=128 vec=74 reg c4 expected=0 measured=$&m"
end
echo "CHKVEC k=128 vec=74 done"
echo "FUNC_RESULT confirm_T710_c0 checks=$&nchk failures=$&nfail registered_failures=$&nfreg core_window_failures=$&nfcore"

.endc
.end
