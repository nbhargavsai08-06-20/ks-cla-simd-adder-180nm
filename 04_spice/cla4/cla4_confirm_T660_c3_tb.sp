* cla4_confirm_T660_c3_tb.sp - Step 4F registered CLA, all 512 inputs, T = 660 ps (Bhargav 2025102032)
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

VCLK clk 0 PULSE(0 {supply} 3.050000e-10 5.000e-11 5.000e-11 2.800000e-10 6.600000e-10)

VA0 a0 0 PWL(0.000000n {supply} 1.395000n {supply} 1.445000n 0 2.055000n 0 2.105000n {supply} 4.035000n {supply} 4.085000n 0 6.675000n 0 6.725000n {supply} 7.995000n {supply} 8.045000n 0 8.655000n 0 8.705000n {supply} 9.315000n {supply} 9.365000n 0 11.295000n 0 11.345000n {supply} 12.615000n {supply} 12.665000n 0 13.935000n 0 13.985000n {supply} 15.255000n {supply} 15.305000n 0 17.895000n 0 17.945000n {supply} 18.555000n {supply} 18.605000n 0 19.215000n 0 19.265000n {supply} 19.875000n {supply} 19.925000n 0 20.535000n 0 20.585000n {supply} 22.515000n {supply} 22.565000n 0 23.835000n 0 23.885000n {supply} 24.495000n {supply} 24.545000n 0 25.155000n 0 25.205000n {supply} 25.815000n {supply} 25.865000n 0 29.115000n 0 29.165000n {supply} 29.775000n {supply} 29.825000n 0 30.435000n 0 30.485000n {supply} 31.095000n {supply} 31.145000n 0 33.735000n 0 33.785000n {supply} 35.715000n {supply} 35.765000n 0 36.375000n 0 36.425000n {supply} 37.695000n {supply} 37.745000n 0 39.675000n 0 39.725000n {supply} 40.995000n {supply} 41.045000n 0 41.655000n 0 41.705000n {supply} 42.315000n {supply} 42.365000n 0 43.635000n 0 43.685000n {supply} 44.955000n {supply} 45.005000n 0 47.595000n 0 47.645000n {supply} 48.255000n {supply} 48.305000n 0 49.575000n 0 49.625000n {supply} 50.235000n {supply} 50.285000n 0 51.555000n 0 51.605000n {supply} 53.535000n {supply} 53.585000n 0 55.515000n 0 55.565000n {supply} 56.175000n {supply} 56.225000n 0 57.495000n 0 57.545000n {supply} 58.155000n {supply} 58.205000n 0 59.475000n 0 59.525000n {supply} 61.455000n {supply} 61.505000n 0 62.115000n 0 62.165000n {supply} 63.435000n {supply} 63.485000n 0 64.755000n 0 64.805000n {supply} 66.075000n {supply} 66.125000n 0 68.055000n 0 68.105000n {supply} 70.035000n {supply} 70.085000n 0 70.695000n 0 70.745000n {supply} 71.355000n {supply} 71.405000n 0 73.335000n 0 73.385000n {supply} 73.995000n {supply} 74.045000n 0 74.655000n 0 74.705000n {supply} 75.315000n {supply} 75.365000n 0 80.595000n 0 80.645000n {supply} 81.915000n {supply} 81.965000n 0 82.575000n 0 82.625000n {supply} 83.895000n {supply} 83.945000n 0 84.555000n 0 84.605000n {supply})
VA1 a1 0 PWL(0.000000n 0 1.395000n 0 1.445000n {supply} 2.055000n {supply} 2.105000n 0 2.715000n 0 2.765000n {supply} 3.375000n {supply} 3.425000n 0 4.035000n 0 4.085000n {supply} 5.355000n {supply} 5.405000n 0 6.675000n 0 6.725000n {supply} 7.335000n {supply} 7.385000n 0 7.995000n 0 8.045000n {supply} 8.655000n {supply} 8.705000n 0 9.315000n 0 9.365000n {supply} 9.975000n {supply} 10.025000n 0 11.295000n 0 11.345000n {supply} 13.275000n {supply} 13.325000n 0 15.915000n 0 15.965000n {supply} 16.575000n {supply} 16.625000n 0 17.235000n 0 17.285000n {supply} 17.895000n {supply} 17.945000n 0 19.875000n 0 19.925000n {supply} 20.535000n {supply} 20.585000n 0 23.175000n 0 23.225000n {supply} 23.835000n {supply} 23.885000n 0 25.155000n 0 25.205000n {supply} 25.815000n {supply} 25.865000n 0 27.795000n 0 27.845000n {supply} 28.455000n {supply} 28.505000n 0 29.115000n 0 29.165000n {supply} 29.775000n {supply} 29.825000n 0 30.435000n 0 30.485000n {supply} 33.075000n {supply} 33.125000n 0 36.375000n 0 36.425000n {supply} 37.695000n {supply} 37.745000n 0 38.355000n 0 38.405000n {supply} 42.315000n {supply} 42.365000n 0 42.975000n 0 43.025000n {supply} 43.635000n {supply} 43.685000n 0 44.295000n 0 44.345000n {supply} 47.595000n {supply} 47.645000n 0 48.255000n 0 48.305000n {supply} 48.915000n {supply} 48.965000n 0 52.215000n 0 52.265000n {supply} 53.535000n {supply} 53.585000n 0 54.195000n 0 54.245000n {supply} 54.855000n {supply} 54.905000n 0 55.515000n 0 55.565000n {supply} 57.495000n {supply} 57.545000n 0 58.155000n 0 58.205000n {supply} 58.815000n {supply} 58.865000n 0 61.455000n 0 61.505000n {supply} 62.775000n {supply} 62.825000n 0 64.095000n 0 64.145000n {supply} 64.755000n {supply} 64.805000n 0 65.415000n 0 65.465000n {supply} 67.395000n {supply} 67.445000n 0 68.055000n 0 68.105000n {supply} 68.715000n {supply} 68.765000n 0 70.035000n 0 70.085000n {supply} 71.355000n {supply} 71.405000n 0 72.015000n 0 72.065000n {supply} 73.335000n {supply} 73.385000n 0 76.635000n 0 76.685000n {supply} 79.275000n {supply} 79.325000n 0 80.595000n 0 80.645000n {supply} 81.915000n {supply} 81.965000n 0 82.575000n 0 82.625000n {supply} 84.555000n {supply} 84.605000n 0)
VA2 a2 0 PWL(0.000000n 0 0.735000n 0 0.785000n {supply} 2.715000n {supply} 2.765000n 0 3.375000n 0 3.425000n {supply} 4.695000n {supply} 4.745000n 0 6.015000n 0 6.065000n {supply} 6.675000n {supply} 6.725000n 0 7.335000n 0 7.385000n {supply} 9.315000n {supply} 9.365000n 0 10.635000n 0 10.685000n {supply} 13.275000n {supply} 13.325000n 0 13.935000n 0 13.985000n {supply} 14.595000n {supply} 14.645000n 0 16.575000n 0 16.625000n {supply} 17.895000n {supply} 17.945000n 0 19.215000n 0 19.265000n {supply} 19.875000n {supply} 19.925000n 0 23.175000n 0 23.225000n {supply} 23.835000n {supply} 23.885000n 0 24.495000n 0 24.545000n {supply} 25.155000n {supply} 25.205000n 0 25.815000n 0 25.865000n {supply} 27.135000n {supply} 27.185000n 0 27.795000n 0 27.845000n {supply} 28.455000n {supply} 28.505000n 0 29.115000n 0 29.165000n {supply} 30.435000n {supply} 30.485000n 0 31.755000n 0 31.805000n {supply} 32.415000n {supply} 32.465000n 0 33.075000n 0 33.125000n {supply} 34.395000n {supply} 34.445000n 0 36.375000n 0 36.425000n {supply} 38.355000n {supply} 38.405000n 0 39.015000n 0 39.065000n {supply} 40.335000n {supply} 40.385000n 0 41.655000n 0 41.705000n {supply} 42.315000n {supply} 42.365000n 0 42.975000n 0 43.025000n {supply} 47.595000n {supply} 47.645000n 0 49.575000n 0 49.625000n {supply} 50.235000n {supply} 50.285000n 0 50.895000n 0 50.945000n {supply} 51.555000n {supply} 51.605000n 0 52.875000n 0 52.925000n {supply} 60.135000n {supply} 60.185000n 0 60.795000n 0 60.845000n {supply} 61.455000n {supply} 61.505000n 0 62.115000n 0 62.165000n {supply} 62.775000n {supply} 62.825000n 0 64.095000n 0 64.145000n {supply} 65.415000n {supply} 65.465000n 0 66.075000n 0 66.125000n {supply} 66.735000n {supply} 66.785000n 0 67.395000n 0 67.445000n {supply} 68.055000n {supply} 68.105000n 0 68.715000n 0 68.765000n {supply} 69.375000n {supply} 69.425000n 0 70.695000n 0 70.745000n {supply} 71.355000n {supply} 71.405000n 0 72.015000n 0 72.065000n {supply} 72.675000n {supply} 72.725000n 0 73.335000n 0 73.385000n {supply} 74.655000n {supply} 74.705000n 0 75.315000n 0 75.365000n {supply} 75.975000n {supply} 76.025000n 0 77.955000n 0 78.005000n {supply} 79.935000n {supply} 79.985000n 0 80.595000n 0 80.645000n {supply} 82.575000n {supply} 82.625000n 0 83.235000n 0 83.285000n {supply} 83.895000n {supply} 83.945000n 0 84.555000n 0 84.605000n {supply})
VA3 a3 0 PWL(0.000000n {supply} 0.735000n {supply} 0.785000n 0 2.715000n 0 2.765000n {supply} 3.375000n {supply} 3.425000n 0 4.035000n 0 4.085000n {supply} 4.695000n {supply} 4.745000n 0 5.355000n 0 5.405000n {supply} 6.015000n {supply} 6.065000n 0 7.995000n 0 8.045000n {supply} 10.635000n {supply} 10.685000n 0 13.275000n 0 13.325000n {supply} 15.255000n {supply} 15.305000n 0 17.235000n 0 17.285000n {supply} 17.895000n {supply} 17.945000n 0 18.555000n 0 18.605000n {supply} 23.835000n {supply} 23.885000n 0 25.815000n 0 25.865000n {supply} 27.795000n {supply} 27.845000n 0 29.775000n 0 29.825000n {supply} 31.095000n {supply} 31.145000n 0 33.075000n 0 33.125000n {supply} 33.735000n {supply} 33.785000n 0 35.055000n 0 35.105000n {supply} 38.355000n {supply} 38.405000n 0 39.675000n 0 39.725000n {supply} 42.315000n {supply} 42.365000n 0 43.635000n 0 43.685000n {supply} 44.295000n {supply} 44.345000n 0 45.615000n 0 45.665000n {supply} 48.915000n {supply} 48.965000n 0 50.895000n 0 50.945000n {supply} 51.555000n {supply} 51.605000n 0 53.535000n 0 53.585000n {supply} 59.475000n {supply} 59.525000n 0 60.135000n 0 60.185000n {supply} 60.795000n {supply} 60.845000n 0 61.455000n 0 61.505000n {supply} 62.115000n {supply} 62.165000n 0 64.095000n 0 64.145000n {supply} 64.755000n {supply} 64.805000n 0 66.735000n 0 66.785000n {supply} 67.395000n {supply} 67.445000n 0 68.715000n 0 68.765000n {supply} 70.035000n {supply} 70.085000n 0 70.695000n 0 70.745000n {supply} 72.015000n {supply} 72.065000n 0 76.635000n 0 76.685000n {supply} 77.295000n {supply} 77.345000n 0 78.615000n 0 78.665000n {supply} 79.275000n {supply} 79.325000n 0 79.935000n 0 79.985000n {supply} 80.595000n {supply} 80.645000n 0 81.915000n 0 81.965000n {supply} 83.895000n {supply} 83.945000n 0)
VB0 b0 0 PWL(0.000000n 0 2.715000n 0 2.765000n {supply} 3.375000n {supply} 3.425000n 0 4.695000n 0 4.745000n {supply} 7.995000n {supply} 8.045000n 0 8.655000n 0 8.705000n {supply} 9.315000n {supply} 9.365000n 0 10.635000n 0 10.685000n {supply} 11.955000n {supply} 12.005000n 0 15.255000n 0 15.305000n {supply} 15.915000n {supply} 15.965000n 0 16.575000n 0 16.625000n {supply} 17.235000n {supply} 17.285000n 0 19.215000n 0 19.265000n {supply} 22.515000n {supply} 22.565000n 0 24.495000n 0 24.545000n {supply} 25.155000n {supply} 25.205000n 0 25.815000n 0 25.865000n {supply} 26.475000n {supply} 26.525000n 0 27.135000n 0 27.185000n {supply} 27.795000n {supply} 27.845000n 0 28.455000n 0 28.505000n {supply} 33.075000n {supply} 33.125000n 0 36.375000n 0 36.425000n {supply} 38.355000n {supply} 38.405000n 0 39.015000n 0 39.065000n {supply} 39.675000n {supply} 39.725000n 0 40.335000n 0 40.385000n {supply} 40.995000n {supply} 41.045000n 0 41.655000n 0 41.705000n {supply} 42.315000n {supply} 42.365000n 0 43.635000n 0 43.685000n {supply} 44.295000n {supply} 44.345000n 0 44.955000n 0 45.005000n {supply} 46.275000n {supply} 46.325000n 0 48.915000n 0 48.965000n {supply} 50.235000n {supply} 50.285000n 0 50.895000n 0 50.945000n {supply} 52.215000n {supply} 52.265000n 0 53.535000n 0 53.585000n {supply} 54.855000n {supply} 54.905000n 0 55.515000n 0 55.565000n {supply} 56.175000n {supply} 56.225000n 0 56.835000n 0 56.885000n {supply} 59.475000n {supply} 59.525000n 0 60.135000n 0 60.185000n {supply} 62.115000n {supply} 62.165000n 0 64.755000n 0 64.805000n {supply} 68.715000n {supply} 68.765000n 0 69.375000n 0 69.425000n {supply} 71.355000n {supply} 71.405000n 0 72.015000n 0 72.065000n {supply} 72.675000n {supply} 72.725000n 0 73.335000n 0 73.385000n {supply} 73.995000n {supply} 74.045000n 0 74.655000n 0 74.705000n {supply} 75.315000n {supply} 75.365000n 0 76.635000n 0 76.685000n {supply} 81.255000n {supply} 81.305000n 0 82.575000n 0 82.625000n {supply})
VB1 b1 0 PWL(0.000000n {supply} 1.395000n {supply} 1.445000n 0 3.375000n 0 3.425000n {supply} 4.035000n {supply} 4.085000n 0 4.695000n 0 4.745000n {supply} 5.355000n {supply} 5.405000n 0 6.015000n 0 6.065000n {supply} 7.335000n {supply} 7.385000n 0 7.995000n 0 8.045000n {supply} 9.315000n {supply} 9.365000n 0 11.955000n 0 12.005000n {supply} 13.275000n {supply} 13.325000n 0 13.935000n 0 13.985000n {supply} 14.595000n {supply} 14.645000n 0 15.255000n 0 15.305000n {supply} 15.915000n {supply} 15.965000n 0 17.235000n 0 17.285000n {supply} 17.895000n {supply} 17.945000n 0 18.555000n 0 18.605000n {supply} 20.535000n {supply} 20.585000n 0 21.195000n 0 21.245000n {supply} 21.855000n {supply} 21.905000n 0 22.515000n 0 22.565000n {supply} 23.835000n {supply} 23.885000n 0 24.495000n 0 24.545000n {supply} 25.815000n {supply} 25.865000n 0 27.135000n 0 27.185000n {supply} 28.455000n {supply} 28.505000n 0 30.435000n 0 30.485000n {supply} 32.415000n {supply} 32.465000n 0 35.715000n 0 35.765000n {supply} 37.035000n {supply} 37.085000n 0 40.995000n 0 41.045000n {supply} 41.655000n {supply} 41.705000n 0 43.635000n 0 43.685000n {supply} 44.955000n {supply} 45.005000n 0 46.275000n 0 46.325000n {supply} 46.935000n {supply} 46.985000n 0 47.595000n 0 47.645000n {supply} 48.915000n {supply} 48.965000n 0 50.235000n 0 50.285000n {supply} 50.895000n {supply} 50.945000n 0 52.215000n 0 52.265000n {supply} 54.195000n {supply} 54.245000n 0 54.855000n 0 54.905000n {supply} 55.515000n {supply} 55.565000n 0 58.155000n 0 58.205000n {supply} 58.815000n {supply} 58.865000n 0 59.475000n 0 59.525000n {supply} 60.795000n {supply} 60.845000n 0 61.455000n 0 61.505000n {supply} 63.435000n {supply} 63.485000n 0 64.095000n 0 64.145000n {supply} 66.075000n {supply} 66.125000n 0 67.395000n 0 67.445000n {supply} 73.335000n {supply} 73.385000n 0 76.635000n 0 76.685000n {supply} 81.255000n {supply} 81.305000n 0 81.915000n 0 81.965000n {supply} 83.235000n {supply} 83.285000n 0 83.895000n 0 83.945000n {supply} 84.555000n {supply} 84.605000n 0)
VB2 b2 0 PWL(0.000000n {supply} 0.735000n {supply} 0.785000n 0 1.395000n 0 1.445000n {supply} 4.035000n {supply} 4.085000n 0 4.695000n 0 4.745000n {supply} 6.015000n {supply} 6.065000n 0 8.655000n 0 8.705000n {supply} 9.315000n {supply} 9.365000n 0 9.975000n 0 10.025000n {supply} 13.935000n {supply} 13.985000n 0 14.595000n 0 14.645000n {supply} 15.255000n {supply} 15.305000n 0 16.575000n 0 16.625000n {supply} 17.895000n {supply} 17.945000n 0 18.555000n 0 18.605000n {supply} 19.215000n {supply} 19.265000n 0 20.535000n 0 20.585000n {supply} 21.195000n {supply} 21.245000n 0 21.855000n 0 21.905000n {supply} 22.515000n {supply} 22.565000n 0 23.175000n 0 23.225000n {supply} 29.115000n {supply} 29.165000n 0 31.755000n 0 31.805000n {supply} 32.415000n {supply} 32.465000n 0 33.075000n 0 33.125000n {supply} 34.395000n {supply} 34.445000n 0 35.715000n 0 35.765000n {supply} 37.035000n {supply} 37.085000n 0 38.355000n 0 38.405000n {supply} 39.015000n {supply} 39.065000n 0 39.675000n 0 39.725000n {supply} 42.315000n {supply} 42.365000n 0 43.635000n 0 43.685000n {supply} 46.275000n {supply} 46.325000n 0 48.255000n 0 48.305000n {supply} 48.915000n {supply} 48.965000n 0 50.235000n 0 50.285000n {supply} 54.195000n {supply} 54.245000n 0 55.515000n 0 55.565000n {supply} 56.835000n {supply} 56.885000n 0 57.495000n 0 57.545000n {supply} 59.475000n {supply} 59.525000n 0 60.135000n 0 60.185000n {supply} 62.775000n {supply} 62.825000n 0 64.095000n 0 64.145000n {supply} 64.755000n {supply} 64.805000n 0 65.415000n 0 65.465000n {supply} 66.075000n {supply} 66.125000n 0 66.735000n 0 66.785000n {supply} 68.055000n {supply} 68.105000n 0 68.715000n 0 68.765000n {supply} 70.035000n {supply} 70.085000n 0 70.695000n 0 70.745000n {supply} 71.355000n {supply} 71.405000n 0 72.675000n 0 72.725000n {supply} 73.335000n {supply} 73.385000n 0 75.315000n 0 75.365000n {supply} 76.635000n {supply} 76.685000n 0 77.295000n 0 77.345000n {supply} 77.955000n {supply} 78.005000n 0 78.615000n 0 78.665000n {supply} 79.935000n {supply} 79.985000n 0 81.255000n 0 81.305000n {supply} 82.575000n {supply} 82.625000n 0 83.235000n 0 83.285000n {supply})
VB3 b3 0 PWL(0.000000n {supply} 1.395000n {supply} 1.445000n 0 2.715000n 0 2.765000n {supply} 7.335000n {supply} 7.385000n 0 11.295000n 0 11.345000n {supply} 12.615000n {supply} 12.665000n 0 13.275000n 0 13.325000n {supply} 14.595000n {supply} 14.645000n 0 15.255000n 0 15.305000n {supply} 16.575000n {supply} 16.625000n 0 17.235000n 0 17.285000n {supply} 19.215000n {supply} 19.265000n 0 19.875000n 0 19.925000n {supply} 20.535000n {supply} 20.585000n 0 21.855000n 0 21.905000n {supply} 22.515000n {supply} 22.565000n 0 23.835000n 0 23.885000n {supply} 24.495000n {supply} 24.545000n 0 25.815000n 0 25.865000n {supply} 26.475000n {supply} 26.525000n 0 27.135000n 0 27.185000n {supply} 27.795000n {supply} 27.845000n 0 29.775000n 0 29.825000n {supply} 30.435000n {supply} 30.485000n 0 31.755000n 0 31.805000n {supply} 32.415000n {supply} 32.465000n 0 35.055000n 0 35.105000n {supply} 35.715000n {supply} 35.765000n 0 36.375000n 0 36.425000n {supply} 37.695000n {supply} 37.745000n 0 39.015000n 0 39.065000n {supply} 39.675000n {supply} 39.725000n 0 40.995000n 0 41.045000n {supply} 41.655000n {supply} 41.705000n 0 42.315000n 0 42.365000n {supply} 42.975000n {supply} 43.025000n 0 43.635000n 0 43.685000n {supply} 44.295000n {supply} 44.345000n 0 45.615000n 0 45.665000n {supply} 50.235000n {supply} 50.285000n 0 52.215000n 0 52.265000n {supply} 53.535000n {supply} 53.585000n 0 55.515000n 0 55.565000n {supply} 56.175000n {supply} 56.225000n 0 56.835000n 0 56.885000n {supply} 57.495000n {supply} 57.545000n 0 58.815000n 0 58.865000n {supply} 59.475000n {supply} 59.525000n 0 63.435000n 0 63.485000n {supply} 64.755000n {supply} 64.805000n 0 65.415000n 0 65.465000n {supply} 66.075000n {supply} 66.125000n 0 66.735000n 0 66.785000n {supply} 68.055000n {supply} 68.105000n 0 68.715000n 0 68.765000n {supply} 70.035000n {supply} 70.085000n 0 71.355000n 0 71.405000n {supply} 72.015000n {supply} 72.065000n 0 72.675000n 0 72.725000n {supply} 73.335000n {supply} 73.385000n 0 74.655000n 0 74.705000n {supply} 75.315000n {supply} 75.365000n 0 75.975000n 0 76.025000n {supply} 76.635000n {supply} 76.685000n 0 77.955000n 0 78.005000n {supply} 78.615000n {supply} 78.665000n 0 79.935000n 0 79.985000n {supply} 81.255000n {supply} 81.305000n 0 82.575000n 0 82.625000n {supply} 83.235000n {supply} 83.285000n 0 84.555000n 0 84.605000n {supply})
VCIN cin 0 PWL(0.000000n {supply} 0.735000n {supply} 0.785000n 0 1.395000n 0 1.445000n {supply} 2.715000n {supply} 2.765000n 0 3.375000n 0 3.425000n {supply} 4.695000n {supply} 4.745000n 0 6.015000n 0 6.065000n {supply} 7.335000n {supply} 7.385000n 0 7.995000n 0 8.045000n {supply} 8.655000n {supply} 8.705000n 0 9.975000n 0 10.025000n {supply} 10.635000n {supply} 10.685000n 0 13.275000n 0 13.325000n {supply} 15.915000n {supply} 15.965000n 0 16.575000n 0 16.625000n {supply} 19.875000n {supply} 19.925000n 0 20.535000n 0 20.585000n {supply} 21.195000n {supply} 21.245000n 0 22.515000n 0 22.565000n {supply} 23.175000n {supply} 23.225000n 0 23.835000n 0 23.885000n {supply} 24.495000n {supply} 24.545000n 0 25.815000n 0 25.865000n {supply} 28.455000n {supply} 28.505000n 0 29.775000n 0 29.825000n {supply} 31.095000n {supply} 31.145000n 0 35.715000n 0 35.765000n {supply} 39.675000n {supply} 39.725000n 0 40.995000n 0 41.045000n {supply} 42.315000n {supply} 42.365000n 0 46.275000n 0 46.325000n {supply} 46.935000n {supply} 46.985000n 0 52.215000n 0 52.265000n {supply} 53.535000n {supply} 53.585000n 0 54.195000n 0 54.245000n {supply} 56.835000n {supply} 56.885000n 0 58.155000n 0 58.205000n {supply} 58.815000n {supply} 58.865000n 0 59.475000n 0 59.525000n {supply} 60.135000n {supply} 60.185000n 0 60.795000n 0 60.845000n {supply} 64.095000n {supply} 64.145000n 0 66.075000n 0 66.125000n {supply} 66.735000n {supply} 66.785000n 0 68.055000n 0 68.105000n {supply} 68.715000n {supply} 68.765000n 0 70.035000n 0 70.085000n {supply} 71.355000n {supply} 71.405000n 0 73.335000n 0 73.385000n {supply} 73.995000n {supply} 74.045000n 0 75.975000n 0 76.025000n {supply} 77.955000n {supply} 78.005000n 0 79.275000n 0 79.325000n {supply} 81.255000n {supply} 81.305000n 0 81.915000n 0 81.965000n {supply} 83.235000n {supply} 83.285000n 0 84.555000n 0 84.605000n {supply})

XDUT a0 a1 a2 a3 b0 b1 b2 b3 cin clk q0 q1 q2 q3 qc vddi vddc vddo 0 cla4_reg
* revised F3: handout 20λ/10λ inverter on each registered Sum Q; FO1 measurement load on Cout Q
XLS0 q0 l0 vddl 0 inv
XLS1 q1 l1 vddl 0 inv
XLS2 q2 l2 vddl 0 inv
XLS3 q3 l3 vddl 0 inv
XLCO qc lc vddl 0 inv

.save v(clk) v(xdut.qa0) v(xdut.qa1) v(xdut.qa2) v(xdut.qa3) v(xdut.qb0) v(xdut.qb1) v(xdut.qb2) v(xdut.qb3) v(xdut.qcin) v(xdut.s0) v(xdut.s1) v(xdut.s2) v(xdut.s3) v(xdut.c4) v(q0) v(q1) v(q2) v(q3) v(qc) i(vddi) i(vddc) i(vddo) i(vddl)
.tran 1e-12 86.1300n
.control
run
set curplottitle="Bhargav-2025102032-Step4F-confirm_T660_c3"
* (no raw file for confirmation runs)
linearize
let nfail = 0
let nchk = 0
let nfreg = 0
let nfcore = 0
let m = mean(v(xdut.s0)[1452,1617])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=1 vec=165 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[2112,2277])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=1 vec=165 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[1452,1617])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=1 vec=165 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[2112,2277])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=1 vec=165 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[1452,1617])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=1 vec=165 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[2112,2277])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=1 vec=165 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[1452,1617])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=1 vec=165 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[2112,2277])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=1 vec=165 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[1452,1617])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=1 vec=165 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[2112,2277])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=1 vec=165 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[2112,2277])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=2 vec=326 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[2772,2937])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=2 vec=326 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[2112,2277])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=2 vec=326 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[2772,2937])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=2 vec=326 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[2112,2277])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=2 vec=326 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[2772,2937])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=2 vec=326 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[2112,2277])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=2 vec=326 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[2772,2937])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=2 vec=326 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[2112,2277])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=2 vec=326 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[2772,2937])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=2 vec=326 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[2772,2937])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=3 vec=325 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[3432,3597])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=3 vec=325 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[2772,2937])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=3 vec=325 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[3432,3597])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=3 vec=325 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[2772,2937])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=3 vec=325 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[3432,3597])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=3 vec=325 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[2772,2937])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=3 vec=325 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[3432,3597])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=3 vec=325 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[2772,2937])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=3 vec=325 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[3432,3597])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=3 vec=325 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[3432,3597])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=4 vec=219 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[4092,4257])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=4 vec=219 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[3432,3597])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=4 vec=219 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[4092,4257])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=4 vec=219 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[3432,3597])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=4 vec=219 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[4092,4257])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=4 vec=219 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[3432,3597])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=4 vec=219 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[4092,4257])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=4 vec=219 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[3432,3597])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=4 vec=219 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[4092,4257])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=4 vec=219 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[4092,4257])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=5 vec=485 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[4752,4917])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=5 vec=485 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[4092,4257])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=5 vec=485 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[4752,4917])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=5 vec=485 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[4092,4257])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=5 vec=485 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[4752,4917])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=5 vec=485 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[4092,4257])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=5 vec=485 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[4752,4917])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=5 vec=485 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[4092,4257])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=5 vec=485 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[4752,4917])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=5 vec=485 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[4752,4917])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=6 vec=398 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[5412,5577])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=6 vec=398 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[4752,4917])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=6 vec=398 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[5412,5577])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=6 vec=398 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[4752,4917])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=6 vec=398 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[5412,5577])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=6 vec=398 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[4752,4917])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=6 vec=398 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[5412,5577])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=6 vec=398 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[4752,4917])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=6 vec=398 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[5412,5577])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=6 vec=398 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[5412,5577])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=7 vec=242 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[6072,6237])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=7 vec=242 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[5412,5577])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=7 vec=242 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[6072,6237])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=7 vec=242 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[5412,5577])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=7 vec=242 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[6072,6237])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=7 vec=242 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[5412,5577])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=7 vec=242 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[6072,6237])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=7 vec=242 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[5412,5577])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=7 vec=242 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[6072,6237])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=7 vec=242 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[6072,6237])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=8 vec=216 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[6732,6897])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=8 vec=216 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[6072,6237])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=8 vec=216 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[6732,6897])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=8 vec=216 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[6072,6237])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=8 vec=216 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[6732,6897])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=8 vec=216 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[6072,6237])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=8 vec=216 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[6732,6897])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=8 vec=216 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[6072,6237])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=8 vec=216 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[6732,6897])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=8 vec=216 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[6732,6897])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=9 vec=436 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[7392,7557])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=9 vec=436 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[6732,6897])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=9 vec=436 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[7392,7557])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=9 vec=436 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[6732,6897])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=9 vec=436 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[7392,7557])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=9 vec=436 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[6732,6897])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=9 vec=436 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[7392,7557])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=9 vec=436 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[6732,6897])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=9 vec=436 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[7392,7557])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=9 vec=436 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[7392,7557])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=10 vec=435 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[8052,8217])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=10 vec=435 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[7392,7557])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=10 vec=435 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[8052,8217])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=10 vec=435 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[7392,7557])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=10 vec=435 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[8052,8217])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=10 vec=435 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[7392,7557])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=10 vec=435 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[8052,8217])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=10 vec=435 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[7392,7557])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=10 vec=435 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[8052,8217])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=10 vec=435 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[8052,8217])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=11 vec=21 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[8712,8877])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=11 vec=21 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[8052,8217])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=11 vec=21 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[8712,8877])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=11 vec=21 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[8052,8217])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=11 vec=21 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[8712,8877])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=11 vec=21 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[8052,8217])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=11 vec=21 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[8712,8877])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=11 vec=21 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[8052,8217])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=11 vec=21 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[8712,8877])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=11 vec=21 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[8712,8877])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=12 vec=302 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[9372,9537])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=12 vec=302 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[8712,8877])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=12 vec=302 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[9372,9537])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=12 vec=302 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[8712,8877])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=12 vec=302 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[9372,9537])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=12 vec=302 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[8712,8877])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=12 vec=302 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[9372,9537])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=12 vec=302 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[8712,8877])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=12 vec=302 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[9372,9537])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=12 vec=302 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[9372,9537])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=13 vec=125 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[10032,10197])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=13 vec=125 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[9372,9537])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=13 vec=125 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[10032,10197])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=13 vec=125 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[9372,9537])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=13 vec=125 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[10032,10197])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=13 vec=125 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[9372,9537])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=13 vec=125 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[10032,10197])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=13 vec=125 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[9372,9537])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=13 vec=125 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[10032,10197])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=13 vec=125 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[10032,10197])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=14 vec=10 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[10692,10857])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=14 vec=10 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[10032,10197])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=14 vec=10 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[10692,10857])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=14 vec=10 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[10032,10197])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=14 vec=10 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[10692,10857])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=14 vec=10 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[10032,10197])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=14 vec=10 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[10692,10857])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=14 vec=10 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[10032,10197])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=14 vec=10 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[10692,10857])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=14 vec=10 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[10692,10857])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=15 vec=328 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[11352,11517])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=15 vec=328 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[10692,10857])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=15 vec=328 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[11352,11517])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=15 vec=328 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[10692,10857])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=15 vec=328 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[11352,11517])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=15 vec=328 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[10692,10857])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=15 vec=328 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[11352,11517])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=15 vec=328 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[10692,10857])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=15 vec=328 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[11352,11517])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=15 vec=328 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[11352,11517])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=16 vec=84 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[12012,12177])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=16 vec=84 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[11352,11517])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=16 vec=84 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[12012,12177])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=16 vec=84 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[11352,11517])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=16 vec=84 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[12012,12177])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=16 vec=84 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[11352,11517])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=16 vec=84 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[12012,12177])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=16 vec=84 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[11352,11517])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=16 vec=84 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[12012,12177])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=16 vec=84 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[12012,12177])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=17 vec=215 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[12672,12837])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=17 vec=215 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[12012,12177])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=17 vec=215 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[12672,12837])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=17 vec=215 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[12012,12177])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=17 vec=215 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[12672,12837])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=17 vec=215 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[12012,12177])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=17 vec=215 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[12672,12837])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=17 vec=215 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[12012,12177])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=17 vec=215 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[12672,12837])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=17 vec=215 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[12672,12837])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=18 vec=231 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[13332,13497])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=18 vec=231 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[12672,12837])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=18 vec=231 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[13332,13497])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=18 vec=231 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[12672,12837])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=18 vec=231 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[13332,13497])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=18 vec=231 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[12672,12837])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=18 vec=231 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[13332,13497])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=18 vec=231 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[12672,12837])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=18 vec=231 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[13332,13497])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=18 vec=231 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[13332,13497])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=19 vec=102 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[13992,14157])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=19 vec=102 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[13332,13497])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=19 vec=102 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[13992,14157])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=19 vec=102 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[13332,13497])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=19 vec=102 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[13992,14157])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=19 vec=102 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[13332,13497])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=19 vec=102 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[13992,14157])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=19 vec=102 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[13332,13497])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=19 vec=102 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[13992,14157])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=19 vec=102 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[13992,14157])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=20 vec=456 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[14652,14817])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=20 vec=456 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[13992,14157])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=20 vec=456 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[14652,14817])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=20 vec=456 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[13992,14157])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=20 vec=456 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[14652,14817])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=20 vec=456 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[13992,14157])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=20 vec=456 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[14652,14817])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=20 vec=456 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[13992,14157])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=20 vec=456 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[14652,14817])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=20 vec=456 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[14652,14817])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=21 vec=429 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[15312,15477])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=21 vec=429 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[14652,14817])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=21 vec=429 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[15312,15477])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=21 vec=429 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[14652,14817])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=21 vec=429 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[15312,15477])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=21 vec=429 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[14652,14817])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=21 vec=429 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[15312,15477])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=21 vec=429 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[14652,14817])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=21 vec=429 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[15312,15477])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=21 vec=429 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[15312,15477])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=22 vec=329 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[15972,16137])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=22 vec=329 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[15312,15477])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=22 vec=329 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[15972,16137])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=22 vec=329 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[15312,15477])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=22 vec=329 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[15972,16137])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=22 vec=329 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[15312,15477])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=22 vec=329 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[15972,16137])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=22 vec=329 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[15312,15477])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=22 vec=329 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[15972,16137])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=22 vec=329 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[15972,16137])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=23 vec=432 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[16632,16797])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=23 vec=432 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[15972,16137])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=23 vec=432 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[16632,16797])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=23 vec=432 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[15972,16137])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=23 vec=432 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[16632,16797])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=23 vec=432 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[15972,16137])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=23 vec=432 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[16632,16797])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=23 vec=432 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[15972,16137])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=23 vec=432 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[16632,16797])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=23 vec=432 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[16632,16797])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=24 vec=130 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[17292,17457])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=24 vec=130 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[16632,16797])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=24 vec=130 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[17292,17457])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=24 vec=130 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[16632,16797])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=24 vec=130 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[17292,17457])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=24 vec=130 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[16632,16797])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=24 vec=130 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[17292,17457])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=24 vec=130 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[16632,16797])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=24 vec=130 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[17292,17457])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=24 vec=130 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[17292,17457])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=25 vec=340 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[17952,18117])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=25 vec=340 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[17292,17457])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=25 vec=340 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[17952,18117])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=25 vec=340 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[17292,17457])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=25 vec=340 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[17952,18117])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=25 vec=340 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[17292,17457])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=25 vec=340 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[17952,18117])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=25 vec=340 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[17292,17457])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=25 vec=340 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[17952,18117])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=25 vec=340 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[17952,18117])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=26 vec=494 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[18612,18777])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=26 vec=494 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[17952,18117])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=26 vec=494 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[18612,18777])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=26 vec=494 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[17952,18117])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=26 vec=494 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[18612,18777])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=26 vec=494 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[17952,18117])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=26 vec=494 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[18612,18777])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=26 vec=494 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[17952,18117])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=26 vec=494 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[18612,18777])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=26 vec=494 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[18612,18777])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=27 vec=385 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[19272,19437])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=27 vec=385 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[18612,18777])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=27 vec=385 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[19272,19437])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=27 vec=385 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[18612,18777])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=27 vec=385 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[19272,19437])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=27 vec=385 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[18612,18777])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=27 vec=385 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[19272,19437])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=27 vec=385 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[18612,18777])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=27 vec=385 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[19272,19437])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=27 vec=385 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[19272,19437])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=28 vec=488 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[19932,20097])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=28 vec=488 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[19272,19437])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=28 vec=488 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[19932,20097])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=28 vec=488 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[19272,19437])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=28 vec=488 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[19932,20097])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=28 vec=488 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[19272,19437])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=28 vec=488 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[19932,20097])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=28 vec=488 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[19272,19437])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=28 vec=488 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[19932,20097])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=28 vec=488 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[19932,20097])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=29 vec=317 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[20592,20757])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=29 vec=317 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[19932,20097])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=29 vec=317 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[20592,20757])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=29 vec=317 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[19932,20097])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=29 vec=317 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[20592,20757])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=29 vec=317 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[19932,20097])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=29 vec=317 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[20592,20757])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=29 vec=317 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[19932,20097])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=29 vec=317 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[20592,20757])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=29 vec=317 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[20592,20757])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=30 vec=186 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[21252,21417])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=30 vec=186 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[20592,20757])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=30 vec=186 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[21252,21417])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=30 vec=186 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[20592,20757])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=30 vec=186 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[21252,21417])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=30 vec=186 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[20592,20757])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=30 vec=186 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[21252,21417])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=30 vec=186 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[20592,20757])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=30 vec=186 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[21252,21417])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=30 vec=186 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[21252,21417])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=31 vec=345 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[21912,22077])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=31 vec=345 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[21252,21417])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=31 vec=345 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[21912,22077])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=31 vec=345 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[21252,21417])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=31 vec=345 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[21912,22077])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=31 vec=345 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[21252,21417])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=31 vec=345 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[21912,22077])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=31 vec=345 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[21252,21417])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=31 vec=345 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[21912,22077])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=31 vec=345 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[21912,22077])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=32 vec=57 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[22572,22737])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=32 vec=57 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[21912,22077])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=32 vec=57 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[22572,22737])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=32 vec=57 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[21912,22077])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=32 vec=57 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[22572,22737])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=32 vec=57 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[21912,22077])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=32 vec=57 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[22572,22737])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=32 vec=57 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[21912,22077])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=32 vec=57 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[22572,22737])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=32 vec=57 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[22572,22737])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=33 vec=217 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[23232,23397])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=33 vec=217 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[22572,22737])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=33 vec=217 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[23232,23397])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=33 vec=217 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[22572,22737])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=33 vec=217 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[23232,23397])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=33 vec=217 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[22572,22737])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=33 vec=217 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[23232,23397])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=33 vec=217 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[22572,22737])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=33 vec=217 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[23232,23397])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=33 vec=217 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[23232,23397])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=34 vec=296 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[23892,24057])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=34 vec=296 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[23232,23397])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=34 vec=296 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[23892,24057])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=34 vec=296 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[23232,23397])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=34 vec=296 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[23892,24057])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=34 vec=296 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[23232,23397])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=34 vec=296 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[23892,24057])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=34 vec=296 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[23232,23397])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=34 vec=296 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[23892,24057])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=34 vec=296 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[23892,24057])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=35 vec=110 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[24552,24717])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=35 vec=110 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[23892,24057])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=35 vec=110 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[24552,24717])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=35 vec=110 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[23892,24057])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=35 vec=110 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[24552,24717])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=35 vec=110 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[23892,24057])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=35 vec=110 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[24552,24717])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=35 vec=110 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[23892,24057])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=35 vec=110 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[24552,24717])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=35 vec=110 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[24552,24717])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=36 vec=449 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[25212,25377])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=36 vec=449 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[24552,24717])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=36 vec=449 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[25212,25377])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=36 vec=449 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[24552,24717])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=36 vec=449 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[25212,25377])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=36 vec=449 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[24552,24717])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=36 vec=449 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[25212,25377])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=36 vec=449 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[24552,24717])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=36 vec=449 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[25212,25377])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=36 vec=449 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[25212,25377])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=37 vec=116 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[25872,26037])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=37 vec=116 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[25212,25377])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=37 vec=116 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[25872,26037])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=37 vec=116 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[25212,25377])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=37 vec=116 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[25872,26037])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=37 vec=116 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[25212,25377])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=37 vec=116 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[25872,26037])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=37 vec=116 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[25212,25377])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=37 vec=116 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[25872,26037])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=37 vec=116 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[25872,26037])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=38 vec=99 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[26532,26697])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=38 vec=99 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[25872,26037])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=38 vec=99 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[26532,26697])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=38 vec=99 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[25872,26037])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=38 vec=99 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[26532,26697])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=38 vec=99 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[25872,26037])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=38 vec=99 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[26532,26697])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=38 vec=99 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[25872,26037])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=38 vec=99 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[26532,26697])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=38 vec=99 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[26532,26697])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=39 vec=476 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[27192,27357])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=39 vec=476 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[26532,26697])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=39 vec=476 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[27192,27357])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=39 vec=476 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[26532,26697])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=39 vec=476 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[27192,27357])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=39 vec=476 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[26532,26697])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=39 vec=476 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[27192,27357])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=39 vec=476 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[26532,26697])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=39 vec=476 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[27192,27357])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=39 vec=476 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[27192,27357])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=40 vec=332 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[27852,28017])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=40 vec=332 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[27192,27357])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=40 vec=332 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[27852,28017])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=40 vec=332 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[27192,27357])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=40 vec=332 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[27852,28017])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=40 vec=332 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[27192,27357])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=40 vec=332 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[27852,28017])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=40 vec=332 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[27192,27357])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=40 vec=332 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[27852,28017])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=40 vec=332 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[27852,28017])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=41 vec=504 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[28512,28677])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=41 vec=504 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[27852,28017])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=41 vec=504 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[28512,28677])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=41 vec=504 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[27852,28017])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=41 vec=504 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[28512,28677])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=41 vec=504 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[27852,28017])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=41 vec=504 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[28512,28677])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=41 vec=504 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[27852,28017])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=41 vec=504 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[28512,28677])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=41 vec=504 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[28512,28677])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=42 vec=358 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[29172,29337])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=42 vec=358 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[28512,28677])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=42 vec=358 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[29172,29337])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=42 vec=358 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[28512,28677])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=42 vec=358 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[29172,29337])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=42 vec=358 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[28512,28677])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=42 vec=358 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[29172,29337])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=42 vec=358 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[28512,28677])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=42 vec=358 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[29172,29337])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=42 vec=358 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[29172,29337])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=43 vec=80 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[29832,29997])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=43 vec=80 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[29172,29337])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=43 vec=80 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[29832,29997])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=43 vec=80 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[29172,29337])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=43 vec=80 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[29832,29997])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=43 vec=80 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[29172,29337])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=43 vec=80 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[29832,29997])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=43 vec=80 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[29172,29337])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=43 vec=80 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[29832,29997])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=43 vec=80 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[29832,29997])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=44 vec=23 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[30492,30657])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=44 vec=23 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[29832,29997])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=44 vec=23 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[30492,30657])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=44 vec=23 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[29832,29997])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=44 vec=23 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[30492,30657])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=44 vec=23 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[29832,29997])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=44 vec=23 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[30492,30657])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=44 vec=23 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[29832,29997])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=44 vec=23 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[30492,30657])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=44 vec=23 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[30492,30657])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=45 vec=412 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[31152,31317])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=45 vec=412 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[30492,30657])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=45 vec=412 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[31152,31317])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=45 vec=412 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[30492,30657])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=45 vec=412 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[31152,31317])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=45 vec=412 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[30492,30657])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=45 vec=412 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[31152,31317])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=45 vec=412 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[30492,30657])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=45 vec=412 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[31152,31317])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=45 vec=412 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[31152,31317])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=46 vec=315 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[31812,31977])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=46 vec=315 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[31152,31317])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=46 vec=315 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[31812,31977])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=46 vec=315 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[31152,31317])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=46 vec=315 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[31812,31977])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=46 vec=315 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[31152,31317])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=46 vec=315 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[31812,31977])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=46 vec=315 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[31152,31317])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=46 vec=315 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[31812,31977])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=46 vec=315 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[31812,31977])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=47 vec=50 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[32472,32637])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=47 vec=50 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[31812,31977])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=47 vec=50 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[32472,32637])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=47 vec=50 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[31812,31977])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=47 vec=50 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[32472,32637])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=47 vec=50 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[31812,31977])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=47 vec=50 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[32472,32637])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=47 vec=50 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[31812,31977])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=47 vec=50 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[32472,32637])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=47 vec=50 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[32472,32637])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=48 vec=246 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[33132,33297])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=48 vec=246 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[32472,32637])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=48 vec=246 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[33132,33297])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=48 vec=246 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[32472,32637])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=48 vec=246 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[33132,33297])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=48 vec=246 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[32472,32637])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=48 vec=246 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[33132,33297])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=48 vec=246 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[32472,32637])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=48 vec=246 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[33132,33297])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=48 vec=246 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[33132,33297])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=49 vec=18 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[33792,33957])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=49 vec=18 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[33132,33297])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=49 vec=18 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[33792,33957])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=49 vec=18 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[33132,33297])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=49 vec=18 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[33792,33957])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=49 vec=18 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[33132,33297])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=49 vec=18 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[33792,33957])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=49 vec=18 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[33132,33297])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=49 vec=18 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[33792,33957])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=49 vec=18 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[33792,33957])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=50 vec=76 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[34452,34617])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=50 vec=76 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[33792,33957])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=50 vec=76 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[34452,34617])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=50 vec=76 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[33792,33957])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=50 vec=76 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[34452,34617])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=50 vec=76 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[33792,33957])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=50 vec=76 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[34452,34617])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=50 vec=76 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[33792,33957])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=50 vec=76 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[34452,34617])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=50 vec=76 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[34452,34617])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=51 vec=69 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[35112,35277])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=51 vec=69 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[34452,34617])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=51 vec=69 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[35112,35277])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=51 vec=69 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[34452,34617])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=51 vec=69 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[35112,35277])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=51 vec=69 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[34452,34617])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=51 vec=69 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[35112,35277])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=51 vec=69 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[34452,34617])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=51 vec=69 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[35112,35277])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=51 vec=69 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[35112,35277])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=52 vec=1 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[35772,35937])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=52 vec=1 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[35112,35277])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=52 vec=1 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[35772,35937])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=52 vec=1 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[35112,35277])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=52 vec=1 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[35772,35937])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=52 vec=1 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[35112,35277])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=52 vec=1 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[35772,35937])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=52 vec=1 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[35112,35277])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=52 vec=1 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[35772,35937])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=52 vec=1 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[35772,35937])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=53 vec=137 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[36432,36597])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=53 vec=137 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[35772,35937])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=53 vec=137 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[36432,36597])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=53 vec=137 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[35772,35937])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=53 vec=137 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[36432,36597])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=53 vec=137 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[35772,35937])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=53 vec=137 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[36432,36597])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=53 vec=137 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[35772,35937])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=53 vec=137 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[36432,36597])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=53 vec=137 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[36432,36597])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=54 vec=360 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[37092,37257])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=54 vec=360 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[36432,36597])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=54 vec=360 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[37092,37257])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=54 vec=360 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[36432,36597])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=54 vec=360 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[37092,37257])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=54 vec=360 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[36432,36597])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=54 vec=360 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[37092,37257])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=54 vec=360 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[36432,36597])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=54 vec=360 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[37092,37257])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=54 vec=360 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[37092,37257])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=55 vec=511 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[37752,37917])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=55 vec=511 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[37092,37257])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=55 vec=511 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[37752,37917])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=55 vec=511 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[37092,37257])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=55 vec=511 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[37752,37917])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=55 vec=511 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[37092,37257])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=55 vec=511 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[37752,37917])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=55 vec=511 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[37092,37257])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=55 vec=511 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[37752,37917])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=55 vec=511 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[37752,37917])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=56 vec=415 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[38412,38577])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=56 vec=415 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[37752,37917])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=56 vec=415 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[38412,38577])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=56 vec=415 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[37752,37917])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=56 vec=415 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[38412,38577])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=56 vec=415 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[37752,37917])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=56 vec=415 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[38412,38577])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=56 vec=415 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[37752,37917])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=56 vec=415 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[38412,38577])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=56 vec=415 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[38412,38577])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=57 vec=284 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[39072,39237])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=57 vec=284 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[38412,38577])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=57 vec=284 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[39072,39237])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=57 vec=284 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[38412,38577])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=57 vec=284 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[39072,39237])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=57 vec=284 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[38412,38577])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=57 vec=284 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[39072,39237])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=57 vec=284 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[38412,38577])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=57 vec=284 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[39072,39237])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=57 vec=284 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[39072,39237])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=58 vec=322 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[39732,39897])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=58 vec=322 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[39072,39237])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=58 vec=322 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[39732,39897])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=58 vec=322 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[39072,39237])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=58 vec=322 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[39732,39897])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=58 vec=322 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[39072,39237])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=58 vec=322 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[39732,39897])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=58 vec=322 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[39072,39237])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=58 vec=322 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[39732,39897])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=58 vec=322 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[39732,39897])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=59 vec=406 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[40392,40557])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=59 vec=406 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[39732,39897])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=59 vec=406 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[40392,40557])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=59 vec=406 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[39732,39897])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=59 vec=406 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[40392,40557])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=59 vec=406 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[39732,39897])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=59 vec=406 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[40392,40557])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=59 vec=406 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[39732,39897])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=59 vec=406 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[40392,40557])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=59 vec=406 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[40392,40557])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=60 vec=79 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[41052,41217])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=60 vec=79 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[40392,40557])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=60 vec=79 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[41052,41217])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=60 vec=79 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[40392,40557])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=60 vec=79 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[41052,41217])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=60 vec=79 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[40392,40557])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=60 vec=79 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[41052,41217])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=60 vec=79 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[40392,40557])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=60 vec=79 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[41052,41217])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=60 vec=79 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[41052,41217])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=61 vec=91 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[41712,41877])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=61 vec=91 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[41052,41217])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=61 vec=91 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[41712,41877])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=61 vec=91 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[41052,41217])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=61 vec=91 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[41712,41877])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=61 vec=91 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[41052,41217])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=61 vec=91 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[41712,41877])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=61 vec=91 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[41052,41217])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=61 vec=91 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[41712,41877])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=61 vec=91 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[41712,41877])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=62 vec=490 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[42372,42537])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=62 vec=490 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[41712,41877])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=62 vec=490 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[42372,42537])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=62 vec=490 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[41712,41877])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=62 vec=490 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[42372,42537])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=62 vec=490 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[41712,41877])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=62 vec=490 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[42372,42537])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=62 vec=490 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[41712,41877])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=62 vec=490 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[42372,42537])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=62 vec=490 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[42372,42537])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=63 vec=351 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[43032,43197])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=63 vec=351 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[42372,42537])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=63 vec=351 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[43032,43197])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=63 vec=351 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[42372,42537])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=63 vec=351 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[43032,43197])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=63 vec=351 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[42372,42537])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=63 vec=351 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[43032,43197])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=63 vec=351 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[42372,42537])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=63 vec=351 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[43032,43197])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=63 vec=351 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[43032,43197])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=64 vec=128 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[43692,43857])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=64 vec=128 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[43032,43197])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=64 vec=128 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[43692,43857])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=64 vec=128 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[43032,43197])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=64 vec=128 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[43692,43857])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=64 vec=128 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[43032,43197])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=64 vec=128 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[43692,43857])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=64 vec=128 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[43032,43197])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=64 vec=128 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[43692,43857])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=64 vec=128 reg c4 expected=0 measured=$&m"
end
echo "CHKVEC k=64 vec=128 done"
let m = mean(v(xdut.s0)[43692,43857])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=65 vec=6 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[44352,44517])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=65 vec=6 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[43692,43857])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=65 vec=6 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[44352,44517])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=65 vec=6 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[43692,43857])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=65 vec=6 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[44352,44517])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=65 vec=6 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[43692,43857])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=65 vec=6 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[44352,44517])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=65 vec=6 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[43692,43857])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=65 vec=6 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[44352,44517])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=65 vec=6 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[44352,44517])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=66 vec=253 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[45012,45177])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=66 vec=253 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[44352,44517])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=66 vec=253 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[45012,45177])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=66 vec=253 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[44352,44517])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=66 vec=253 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[45012,45177])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=66 vec=253 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[44352,44517])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=66 vec=253 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[45012,45177])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=66 vec=253 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[44352,44517])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=66 vec=253 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[45012,45177])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=66 vec=253 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[45012,45177])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=67 vec=103 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[45672,45837])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=67 vec=103 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[45012,45177])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=67 vec=103 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[45672,45837])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=67 vec=103 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[45012,45177])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=67 vec=103 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[45672,45837])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=67 vec=103 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[45012,45177])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=67 vec=103 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[45672,45837])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=67 vec=103 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[45012,45177])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=67 vec=103 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[45672,45837])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=67 vec=103 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[45672,45837])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=68 vec=86 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[46332,46497])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=68 vec=86 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[45672,45837])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=68 vec=86 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[46332,46497])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=68 vec=86 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[45672,45837])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=68 vec=86 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[46332,46497])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=68 vec=86 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[45672,45837])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=68 vec=86 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[46332,46497])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=68 vec=86 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[45672,45837])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=68 vec=86 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[46332,46497])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=68 vec=86 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[46332,46497])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=69 vec=222 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[46992,47157])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=69 vec=222 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[46332,46497])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=69 vec=222 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[46992,47157])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=69 vec=222 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[46332,46497])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=69 vec=222 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[46992,47157])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=69 vec=222 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[46332,46497])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=69 vec=222 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[46992,47157])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=69 vec=222 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[46332,46497])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=69 vec=222 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[46992,47157])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=69 vec=222 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[46992,47157])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=70 vec=430 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[47652,47817])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=70 vec=430 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[46992,47157])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=70 vec=430 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[47652,47817])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=70 vec=430 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[46992,47157])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=70 vec=430 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[47652,47817])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=70 vec=430 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[46992,47157])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=70 vec=430 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[47652,47817])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=70 vec=430 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[46992,47157])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=70 vec=430 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[47652,47817])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=70 vec=430 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[47652,47817])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=71 vec=142 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[48312,48477])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=71 vec=142 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[47652,47817])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=71 vec=142 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[48312,48477])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=71 vec=142 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[47652,47817])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=71 vec=142 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[48312,48477])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=71 vec=142 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[47652,47817])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=71 vec=142 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[48312,48477])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=71 vec=142 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[47652,47817])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=71 vec=142 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[48312,48477])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=71 vec=142 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[48312,48477])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=72 vec=169 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[48972,49137])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=72 vec=169 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[48312,48477])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=72 vec=169 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[48972,49137])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=72 vec=169 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[48312,48477])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=72 vec=169 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[48972,49137])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=72 vec=169 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[48312,48477])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=72 vec=169 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[48972,49137])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=72 vec=169 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[48312,48477])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=72 vec=169 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[48972,49137])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=72 vec=169 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[48972,49137])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=73 vec=234 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[49632,49797])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=73 vec=234 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[48972,49137])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=73 vec=234 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[49632,49797])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=73 vec=234 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[48972,49137])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=73 vec=234 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[49632,49797])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=73 vec=234 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[48972,49137])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=73 vec=234 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[49632,49797])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=73 vec=234 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[48972,49137])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=73 vec=234 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[49632,49797])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=73 vec=234 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[49632,49797])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=74 vec=144 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[50292,50457])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=74 vec=144 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[49632,49797])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=74 vec=144 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[50292,50457])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=74 vec=144 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[49632,49797])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=74 vec=144 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[50292,50457])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=74 vec=144 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[49632,49797])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=74 vec=144 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[50292,50457])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=74 vec=144 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[49632,49797])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=74 vec=144 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[50292,50457])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=74 vec=144 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[50292,50457])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=75 vec=149 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[50952,51117])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=75 vec=149 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[50292,50457])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=75 vec=149 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[50952,51117])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=75 vec=149 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[50292,50457])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=75 vec=149 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[50952,51117])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=75 vec=149 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[50292,50457])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=75 vec=149 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[50952,51117])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=75 vec=149 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[50292,50457])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=75 vec=149 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[50952,51117])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=75 vec=149 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[50952,51117])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=76 vec=96 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[51612,51777])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=76 vec=96 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[50952,51117])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=76 vec=96 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[51612,51777])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=76 vec=96 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[50952,51117])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=76 vec=96 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[51612,51777])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=76 vec=96 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[50952,51117])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=76 vec=96 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[51612,51777])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=76 vec=96 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[50952,51117])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=76 vec=96 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[51612,51777])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=76 vec=96 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[51612,51777])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=77 vec=92 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[52272,52437])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=77 vec=92 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[51612,51777])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=77 vec=92 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[52272,52437])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=77 vec=92 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[51612,51777])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=77 vec=92 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[52272,52437])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=77 vec=92 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[51612,51777])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=77 vec=92 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[52272,52437])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=77 vec=92 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[51612,51777])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=77 vec=92 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[52272,52437])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=77 vec=92 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[52272,52437])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=78 vec=81 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[52932,53097])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=78 vec=81 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[52272,52437])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=78 vec=81 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[52932,53097])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=78 vec=81 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[52272,52437])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=78 vec=81 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[52932,53097])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=78 vec=81 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[52272,52437])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=78 vec=81 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[52932,53097])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=78 vec=81 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[52272,52437])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=78 vec=81 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[52932,53097])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=78 vec=81 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[52932,53097])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=79 vec=483 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[53592,53757])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=79 vec=483 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[52932,53097])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=79 vec=483 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[53592,53757])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=79 vec=483 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[52932,53097])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=79 vec=483 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[53592,53757])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=79 vec=483 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[52932,53097])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=79 vec=483 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[53592,53757])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=79 vec=483 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[52932,53097])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=79 vec=483 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[53592,53757])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=79 vec=483 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[53592,53757])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=80 vec=487 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[54252,54417])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=80 vec=487 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[53592,53757])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=80 vec=487 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[54252,54417])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=80 vec=487 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[53592,53757])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=80 vec=487 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[54252,54417])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=80 vec=487 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[53592,53757])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=80 vec=487 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[54252,54417])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=80 vec=487 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[53592,53757])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=80 vec=487 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[54252,54417])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=80 vec=487 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[54252,54417])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=81 vec=124 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[54912,55077])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=81 vec=124 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[54252,54417])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=81 vec=124 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[54912,55077])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=81 vec=124 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[54252,54417])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=81 vec=124 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[54912,55077])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=81 vec=124 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[54252,54417])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=81 vec=124 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[54912,55077])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=81 vec=124 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[54252,54417])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=81 vec=124 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[54912,55077])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=81 vec=124 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[54912,55077])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=82 vec=286 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[55572,55737])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=82 vec=286 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[54912,55077])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=82 vec=286 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[55572,55737])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=82 vec=286 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[54912,55077])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=82 vec=286 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[55572,55737])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=82 vec=286 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[54912,55077])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=82 vec=286 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[55572,55737])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=82 vec=286 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[54912,55077])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=82 vec=286 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[55572,55737])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=82 vec=286 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[55572,55737])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=83 vec=300 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[56232,56397])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=83 vec=300 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[55572,55737])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=83 vec=300 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[56232,56397])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=83 vec=300 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[55572,55737])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=83 vec=300 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[56232,56397])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=83 vec=300 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[55572,55737])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=83 vec=300 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[56232,56397])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=83 vec=300 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[55572,55737])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=83 vec=300 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[56232,56397])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=83 vec=300 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[56232,56397])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=84 vec=479 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[56892,57057])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=84 vec=479 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[56232,56397])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=84 vec=479 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[56892,57057])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=84 vec=479 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[56232,56397])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=84 vec=479 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[56892,57057])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=84 vec=479 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[56232,56397])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=84 vec=479 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[56892,57057])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=84 vec=479 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[56232,56397])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=84 vec=479 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[56892,57057])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=84 vec=479 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[56892,57057])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=85 vec=334 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[57552,57717])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=85 vec=334 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[56892,57057])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=85 vec=334 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[57552,57717])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=85 vec=334 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[56892,57057])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=85 vec=334 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[57552,57717])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=85 vec=334 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[56892,57057])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=85 vec=334 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[57552,57717])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=85 vec=334 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[56892,57057])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=85 vec=334 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[57552,57717])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=85 vec=334 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[57552,57717])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=86 vec=158 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[58212,58377])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=86 vec=158 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[57552,57717])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=86 vec=158 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[58212,58377])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=86 vec=158 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[57552,57717])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=86 vec=158 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[58212,58377])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=86 vec=158 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[57552,57717])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=86 vec=158 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[58212,58377])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=86 vec=158 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[57552,57717])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=86 vec=158 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[58212,58377])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=86 vec=158 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[58212,58377])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=87 vec=93 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[58872,59037])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=87 vec=93 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[58212,58377])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=87 vec=93 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[58872,59037])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=87 vec=93 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[58212,58377])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=87 vec=93 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[58872,59037])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=87 vec=93 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[58212,58377])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=87 vec=93 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[58872,59037])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=87 vec=93 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[58212,58377])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=87 vec=93 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[58872,59037])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=87 vec=93 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[58872,59037])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=88 vec=382 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[59532,59697])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=88 vec=382 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[58872,59037])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=88 vec=382 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[59532,59697])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=88 vec=382 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[58872,59037])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=88 vec=382 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[59532,59697])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=88 vec=382 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[58872,59037])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=88 vec=382 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[59532,59697])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=88 vec=382 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[58872,59037])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=88 vec=382 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[59532,59697])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=88 vec=382 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[59532,59697])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=89 vec=220 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[60192,60357])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=89 vec=220 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[59532,59697])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=89 vec=220 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[60192,60357])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=89 vec=220 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[59532,59697])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=89 vec=220 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[60192,60357])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=89 vec=220 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[59532,59697])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=89 vec=220 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[60192,60357])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=89 vec=220 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[59532,59697])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=89 vec=220 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[60192,60357])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=89 vec=220 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[60192,60357])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=90 vec=293 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[60852,61017])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=90 vec=293 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[60192,60357])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=90 vec=293 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[60852,61017])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=90 vec=293 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[60192,60357])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=90 vec=293 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[60852,61017])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=90 vec=293 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[60192,60357])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=90 vec=293 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[60852,61017])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=90 vec=293 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[60192,60357])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=90 vec=293 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[60852,61017])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=90 vec=293 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[60852,61017])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=91 vec=121 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[61512,61677])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=91 vec=121 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[60852,61017])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=91 vec=121 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[61512,61677])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=91 vec=121 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[60852,61017])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=91 vec=121 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[61512,61677])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=91 vec=121 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[60852,61017])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=91 vec=121 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[61512,61677])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=91 vec=121 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[60852,61017])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=91 vec=121 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[61512,61677])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=91 vec=121 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[61512,61677])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=92 vec=341 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[62172,62337])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=92 vec=341 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[61512,61677])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=92 vec=341 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[62172,62337])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=92 vec=341 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[61512,61677])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=92 vec=341 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[62172,62337])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=92 vec=341 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[61512,61677])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=92 vec=341 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[62172,62337])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=92 vec=341 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[61512,61677])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=92 vec=341 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[62172,62337])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=92 vec=341 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[62172,62337])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=93 vec=378 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[62832,62997])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=93 vec=378 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[62172,62337])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=93 vec=378 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[62832,62997])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=93 vec=378 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[62172,62337])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=93 vec=378 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[62832,62997])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=93 vec=378 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[62172,62337])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=93 vec=378 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[62832,62997])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=93 vec=378 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[62172,62337])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=93 vec=378 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[62832,62997])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=93 vec=378 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[62832,62997])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=94 vec=359 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[63492,63657])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=94 vec=359 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[62832,62997])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=94 vec=359 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[63492,63657])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=94 vec=359 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[62832,62997])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=94 vec=359 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[63492,63657])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=94 vec=359 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[62832,62997])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=94 vec=359 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[63492,63657])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=94 vec=359 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[62832,62997])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=94 vec=359 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[63492,63657])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=94 vec=359 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[63492,63657])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=95 vec=289 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[64152,64317])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=95 vec=289 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[63492,63657])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=95 vec=289 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[64152,64317])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=95 vec=289 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[63492,63657])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=95 vec=289 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[64152,64317])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=95 vec=289 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[63492,63657])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=95 vec=289 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[64152,64317])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=95 vec=289 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[63492,63657])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=95 vec=289 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[64152,64317])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=95 vec=289 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[64152,64317])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=96 vec=384 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[64812,64977])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=96 vec=384 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[64152,64317])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=96 vec=384 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[64812,64977])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=96 vec=384 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[64152,64317])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=96 vec=384 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[64812,64977])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=96 vec=384 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[64152,64317])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=96 vec=384 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[64812,64977])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=96 vec=384 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[64152,64317])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=96 vec=384 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[64812,64977])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=96 vec=384 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[64812,64977])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=97 vec=238 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[65472,65637])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=97 vec=238 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[64812,64977])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=97 vec=238 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[65472,65637])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=97 vec=238 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[64812,64977])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=97 vec=238 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[65472,65637])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=97 vec=238 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[64812,64977])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=97 vec=238 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[65472,65637])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=97 vec=238 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[64812,64977])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=97 vec=238 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[65472,65637])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=97 vec=238 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[65472,65637])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=98 vec=53 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[66132,66297])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=98 vec=53 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[65472,65637])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=98 vec=53 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[66132,66297])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=98 vec=53 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[65472,65637])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=98 vec=53 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[66132,66297])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=98 vec=53 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[65472,65637])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=98 vec=53 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[66132,66297])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=98 vec=53 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[65472,65637])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=98 vec=53 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[66132,66297])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=98 vec=53 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[66132,66297])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=99 vec=243 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[66792,66957])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=99 vec=243 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[66132,66297])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=99 vec=243 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[66792,66957])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=99 vec=243 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[66132,66297])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=99 vec=243 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[66792,66957])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=99 vec=243 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[66132,66297])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=99 vec=243 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[66792,66957])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=99 vec=243 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[66132,66297])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=99 vec=243 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[66792,66957])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=99 vec=243 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[66792,66957])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=100 vec=278 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[67452,67617])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=100 vec=278 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[66792,66957])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=100 vec=278 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[67452,67617])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=100 vec=278 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[66792,66957])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=100 vec=278 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[67452,67617])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=100 vec=278 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[66792,66957])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=100 vec=278 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[67452,67617])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=100 vec=278 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[66792,66957])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=100 vec=278 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[67452,67617])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=100 vec=278 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[67452,67617])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=101 vec=218 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[68112,68277])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=101 vec=218 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[67452,67617])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=101 vec=218 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[68112,68277])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=101 vec=218 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[67452,67617])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=101 vec=218 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[68112,68277])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=101 vec=218 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[67452,67617])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=101 vec=218 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[68112,68277])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=101 vec=218 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[67452,67617])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=101 vec=218 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[68112,68277])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=101 vec=218 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[68112,68277])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=102 vec=244 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[68772,68937])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=102 vec=244 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[68112,68277])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=102 vec=244 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[68772,68937])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=102 vec=244 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[68112,68277])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=102 vec=244 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[68772,68937])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=102 vec=244 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[68112,68277])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=102 vec=244 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[68772,68937])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=102 vec=244 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[68112,68277])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=102 vec=244 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[68772,68937])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=102 vec=244 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[68772,68937])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=103 vec=307 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[69432,69597])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=103 vec=307 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[68772,68937])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=103 vec=307 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[69432,69597])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=103 vec=307 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[68772,68937])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=103 vec=307 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[69432,69597])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=103 vec=307 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[68772,68937])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=103 vec=307 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[69432,69597])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=103 vec=307 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[68772,68937])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=103 vec=307 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[69432,69597])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=103 vec=307 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[69432,69597])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=104 vec=237 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[70092,70257])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=104 vec=237 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[69432,69597])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=104 vec=237 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[70092,70257])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=104 vec=237 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[69432,69597])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=104 vec=237 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[70092,70257])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=104 vec=237 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[69432,69597])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=104 vec=237 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[70092,70257])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=104 vec=237 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[69432,69597])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=104 vec=237 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[70092,70257])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=104 vec=237 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[70092,70257])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=105 vec=249 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[70752,70917])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=105 vec=249 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[70092,70257])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=105 vec=249 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[70752,70917])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=105 vec=249 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[70092,70257])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=105 vec=249 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[70752,70917])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=105 vec=249 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[70092,70257])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=105 vec=249 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[70752,70917])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=105 vec=249 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[70092,70257])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=105 vec=249 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[70752,70917])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=105 vec=249 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[70752,70917])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=106 vec=306 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[71412,71577])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=106 vec=306 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[70752,70917])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=106 vec=306 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[71412,71577])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=106 vec=306 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[70752,70917])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=106 vec=306 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[71412,71577])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=106 vec=306 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[70752,70917])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=106 vec=306 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[71412,71577])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=106 vec=306 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[70752,70917])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=106 vec=306 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[71412,71577])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=106 vec=306 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[71412,71577])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=107 vec=383 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[72072,72237])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=107 vec=383 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[71412,71577])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=107 vec=383 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[72072,72237])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=107 vec=383 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[71412,71577])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=107 vec=383 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[72072,72237])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=107 vec=383 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[71412,71577])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=107 vec=383 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[72072,72237])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=107 vec=383 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[71412,71577])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=107 vec=383 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[72072,72237])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=107 vec=383 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[72072,72237])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=108 vec=168 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[72732,72897])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=108 vec=168 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[72072,72237])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=108 vec=168 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[72732,72897])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=108 vec=168 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[72072,72237])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=108 vec=168 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[72732,72897])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=108 vec=168 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[72072,72237])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=108 vec=168 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[72732,72897])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=108 vec=168 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[72072,72237])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=108 vec=168 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[72732,72897])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=108 vec=168 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[72732,72897])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=109 vec=54 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[73392,73557])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=109 vec=54 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[72732,72897])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=109 vec=54 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[73392,73557])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=109 vec=54 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[72732,72897])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=109 vec=54 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[73392,73557])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=109 vec=54 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[72732,72897])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=109 vec=54 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[73392,73557])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=109 vec=54 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[72732,72897])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=109 vec=54 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[73392,73557])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=109 vec=54 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[73392,73557])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=110 vec=226 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[74052,74217])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=110 vec=226 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[73392,73557])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=110 vec=226 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[74052,74217])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=110 vec=226 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[73392,73557])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=110 vec=226 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[74052,74217])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=110 vec=226 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[73392,73557])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=110 vec=226 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[74052,74217])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=110 vec=226 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[73392,73557])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=110 vec=226 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[74052,74217])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=110 vec=226 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[74052,74217])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=111 vec=277 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[74712,74877])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=111 vec=277 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[74052,74217])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=111 vec=277 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[74712,74877])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=111 vec=277 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[74052,74217])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=111 vec=277 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[74712,74877])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=111 vec=277 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[74052,74217])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=111 vec=277 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[74712,74877])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=111 vec=277 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[74052,74217])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=111 vec=277 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[74712,74877])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=111 vec=277 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[74712,74877])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=112 vec=4 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[75372,75537])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=112 vec=4 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[74712,74877])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=112 vec=4 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[75372,75537])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=112 vec=4 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[74712,74877])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=112 vec=4 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[75372,75537])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=112 vec=4 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[74712,74877])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=112 vec=4 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[75372,75537])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=112 vec=4 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[74712,74877])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=112 vec=4 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[75372,75537])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=112 vec=4 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[75372,75537])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=113 vec=145 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[76032,76197])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=113 vec=145 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[75372,75537])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=113 vec=145 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[76032,76197])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=113 vec=145 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[75372,75537])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=113 vec=145 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[76032,76197])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=113 vec=145 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[75372,75537])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=113 vec=145 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[76032,76197])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=113 vec=145 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[75372,75537])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=113 vec=145 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[76032,76197])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=113 vec=145 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[76032,76197])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=114 vec=68 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[76692,76857])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=114 vec=68 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[76032,76197])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=114 vec=68 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[76692,76857])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=114 vec=68 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[76032,76197])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=114 vec=68 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[76692,76857])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=114 vec=68 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[76032,76197])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=114 vec=68 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[76692,76857])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=114 vec=68 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[76032,76197])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=114 vec=68 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[76692,76857])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=114 vec=68 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[76692,76857])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=115 vec=448 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[77352,77517])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=115 vec=448 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[76692,76857])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=115 vec=448 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[77352,77517])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=115 vec=448 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[76692,76857])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=115 vec=448 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[77352,77517])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=115 vec=448 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[76692,76857])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=115 vec=448 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[77352,77517])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=115 vec=448 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[76692,76857])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=115 vec=448 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[77352,77517])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=115 vec=448 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[77352,77517])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=116 vec=314 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[78012,78177])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=116 vec=314 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[77352,77517])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=116 vec=314 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[78012,78177])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=116 vec=314 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[77352,77517])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=116 vec=314 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[78012,78177])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=116 vec=314 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[77352,77517])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=116 vec=314 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[78012,78177])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=116 vec=314 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[77352,77517])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=116 vec=314 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[78012,78177])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=116 vec=314 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[78012,78177])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=117 vec=370 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[78672,78837])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=117 vec=370 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[78012,78177])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=117 vec=370 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[78672,78837])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=117 vec=370 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[78012,78177])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=117 vec=370 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[78672,78837])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=117 vec=370 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[78012,78177])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=117 vec=370 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[78672,78837])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=117 vec=370 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[78012,78177])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=117 vec=370 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[78672,78837])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=117 vec=370 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[78672,78837])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=118 vec=182 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[79332,79497])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=118 vec=182 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[78672,78837])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=118 vec=182 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[79332,79497])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=118 vec=182 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[78672,78837])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=118 vec=182 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[79332,79497])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=118 vec=182 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[78672,78837])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=118 vec=182 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[79332,79497])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=118 vec=182 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[78672,78837])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=118 vec=182 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[79332,79497])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=118 vec=182 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[79332,79497])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=119 vec=126 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[79992,80157])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=119 vec=126 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[79332,79497])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=119 vec=126 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[79992,80157])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=119 vec=126 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[79332,79497])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=119 vec=126 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[79992,80157])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=119 vec=126 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[79332,79497])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=119 vec=126 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[79992,80157])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=119 vec=126 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[79332,79497])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=119 vec=126 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[79992,80157])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=119 vec=126 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[79992,80157])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=120 vec=372 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[80652,80817])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=120 vec=372 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[79992,80157])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=120 vec=372 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[80652,80817])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=120 vec=372 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[79992,80157])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=120 vec=372 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[80652,80817])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=120 vec=372 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[79992,80157])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=120 vec=372 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[80652,80817])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=120 vec=372 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[79992,80157])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=120 vec=372 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[80652,80817])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=120 vec=372 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[80652,80817])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=121 vec=440 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[81312,81477])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=121 vec=440 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[80652,80817])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=121 vec=440 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[81312,81477])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=121 vec=440 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[80652,80817])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=121 vec=440 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[81312,81477])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=121 vec=440 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[80652,80817])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=121 vec=440 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[81312,81477])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=121 vec=440 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[80652,80817])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=121 vec=440 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[81312,81477])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=121 vec=440 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[81312,81477])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=122 vec=439 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[81972,82137])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=122 vec=439 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[81312,81477])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=122 vec=439 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[81972,82137])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=122 vec=439 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[81312,81477])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=122 vec=439 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[81972,82137])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=122 vec=439 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[81312,81477])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=122 vec=439 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[81972,82137])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=122 vec=439 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[81312,81477])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=122 vec=439 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[81972,82137])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=122 vec=439 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[81972,82137])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=123 vec=71 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[82632,82797])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=123 vec=71 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[81972,82137])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=123 vec=71 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[82632,82797])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=123 vec=71 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[81972,82137])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=123 vec=71 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[82632,82797])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=123 vec=71 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[81972,82137])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=123 vec=71 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[82632,82797])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=123 vec=71 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[81972,82137])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=123 vec=71 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[82632,82797])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=123 vec=71 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[82632,82797])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=124 vec=364 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[83292,83457])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=124 vec=364 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[82632,82797])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=124 vec=364 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[83292,83457])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=124 vec=364 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[82632,82797])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=124 vec=364 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[83292,83457])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=124 vec=364 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[82632,82797])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=124 vec=364 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[83292,83457])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=124 vec=364 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[82632,82797])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=124 vec=364 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[83292,83457])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=124 vec=364 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[83292,83457])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=125 vec=443 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[83952,84117])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=125 vec=443 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[83292,83457])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=125 vec=443 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[83952,84117])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=125 vec=443 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[83292,83457])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=125 vec=443 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[83952,84117])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=125 vec=443 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[83292,83457])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=125 vec=443 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[83952,84117])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=125 vec=443 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[83292,83457])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=125 vec=443 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[83952,84117])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=125 vec=443 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[83952,84117])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=126 vec=95 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[84612,84777])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=126 vec=95 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[83952,84117])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=126 vec=95 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[84612,84777])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=126 vec=95 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[83952,84117])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=126 vec=95 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[84612,84777])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=126 vec=95 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[83952,84117])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=126 vec=95 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[84612,84777])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=126 vec=95 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[83952,84117])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=126 vec=95 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[84612,84777])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=126 vec=95 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[84612,84777])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=127 vec=114 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[85272,85437])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=127 vec=114 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[84612,84777])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=127 vec=114 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[85272,85437])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=127 vec=114 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[84612,84777])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=127 vec=114 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[85272,85437])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=127 vec=114 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[84612,84777])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=127 vec=114 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[85272,85437])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=127 vec=114 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[84612,84777])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=127 vec=114 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[85272,85437])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=127 vec=114 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[85272,85437])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=128 vec=469 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[85932,86097])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=128 vec=469 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[85272,85437])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=128 vec=469 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[85932,86097])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=128 vec=469 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[85272,85437])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=128 vec=469 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[85932,86097])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=128 vec=469 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[85272,85437])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=128 vec=469 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[85932,86097])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=128 vec=469 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[85272,85437])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=128 vec=469 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[85932,86097])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c3 k=128 vec=469 reg c4 expected=1 measured=$&m"
end
echo "CHKVEC k=128 vec=469 done"
echo "FUNC_RESULT confirm_T660_c3 checks=$&nchk failures=$&nfail registered_failures=$&nfreg core_window_failures=$&nfcore"

.endc
.end
