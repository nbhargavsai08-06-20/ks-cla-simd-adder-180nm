* cla4_confirm_T660_c0_tb.sp - Step 4F registered CLA, all 512 inputs, T = 660 ps (Bhargav 2025102032)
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

VA0 a0 0 PWL(0.000000n 0 1.395000n 0 1.445000n {supply} 2.055000n {supply} 2.105000n 0 5.355000n 0 5.405000n {supply} 6.015000n {supply} 6.065000n 0 9.315000n 0 9.365000n {supply} 9.975000n {supply} 10.025000n 0 10.635000n 0 10.685000n {supply} 11.295000n {supply} 11.345000n 0 11.955000n 0 12.005000n {supply} 12.615000n {supply} 12.665000n 0 13.935000n 0 13.985000n {supply} 14.595000n {supply} 14.645000n 0 15.255000n 0 15.305000n {supply} 15.915000n {supply} 15.965000n 0 18.555000n 0 18.605000n {supply} 21.855000n {supply} 21.905000n 0 22.515000n 0 22.565000n {supply} 23.175000n {supply} 23.225000n 0 23.835000n 0 23.885000n {supply} 24.495000n {supply} 24.545000n 0 25.155000n 0 25.205000n {supply} 26.475000n {supply} 26.525000n 0 28.455000n 0 28.505000n {supply} 29.115000n {supply} 29.165000n 0 29.775000n 0 29.825000n {supply} 30.435000n {supply} 30.485000n 0 31.095000n 0 31.145000n {supply} 32.415000n {supply} 32.465000n 0 33.735000n 0 33.785000n {supply} 34.395000n {supply} 34.445000n 0 35.055000n 0 35.105000n {supply} 35.715000n {supply} 35.765000n 0 36.375000n 0 36.425000n {supply} 37.695000n {supply} 37.745000n 0 38.355000n 0 38.405000n {supply} 40.335000n {supply} 40.385000n 0 40.995000n 0 41.045000n {supply} 42.315000n {supply} 42.365000n 0 42.975000n 0 43.025000n {supply} 44.955000n {supply} 45.005000n 0 46.275000n 0 46.325000n {supply} 46.935000n {supply} 46.985000n 0 47.595000n 0 47.645000n {supply} 48.255000n {supply} 48.305000n 0 51.555000n 0 51.605000n {supply} 52.875000n {supply} 52.925000n 0 53.535000n 0 53.585000n {supply} 54.855000n {supply} 54.905000n 0 56.175000n 0 56.225000n {supply} 56.835000n {supply} 56.885000n 0 58.155000n 0 58.205000n {supply} 60.135000n {supply} 60.185000n 0 61.455000n 0 61.505000n {supply} 62.115000n {supply} 62.165000n 0 63.435000n 0 63.485000n {supply} 64.095000n {supply} 64.145000n 0 64.755000n 0 64.805000n {supply} 65.415000n {supply} 65.465000n 0 66.075000n 0 66.125000n {supply} 66.735000n {supply} 66.785000n 0 67.395000n 0 67.445000n {supply} 68.055000n {supply} 68.105000n 0 68.715000n 0 68.765000n {supply} 71.355000n {supply} 71.405000n 0 72.675000n 0 72.725000n {supply} 73.335000n {supply} 73.385000n 0 74.655000n 0 74.705000n {supply} 75.975000n {supply} 76.025000n 0 76.635000n 0 76.685000n {supply} 77.295000n {supply} 77.345000n 0 78.615000n 0 78.665000n {supply} 79.275000n {supply} 79.325000n 0 79.935000n 0 79.985000n {supply} 81.915000n {supply} 81.965000n 0 82.575000n 0 82.625000n {supply} 83.895000n {supply} 83.945000n 0)
VA1 a1 0 PWL(0.000000n 0 2.055000n 0 2.105000n {supply} 2.715000n {supply} 2.765000n 0 4.035000n 0 4.085000n {supply} 4.695000n {supply} 4.745000n 0 5.355000n 0 5.405000n {supply} 6.015000n {supply} 6.065000n 0 6.675000n 0 6.725000n {supply} 11.295000n {supply} 11.345000n 0 11.955000n 0 12.005000n {supply} 13.275000n {supply} 13.325000n 0 13.935000n 0 13.985000n {supply} 14.595000n {supply} 14.645000n 0 15.255000n 0 15.305000n {supply} 16.575000n {supply} 16.625000n 0 17.235000n 0 17.285000n {supply} 17.895000n {supply} 17.945000n 0 19.215000n 0 19.265000n {supply} 19.875000n {supply} 19.925000n 0 20.535000n 0 20.585000n {supply} 21.195000n {supply} 21.245000n 0 22.515000n 0 22.565000n {supply} 23.835000n {supply} 23.885000n 0 26.475000n 0 26.525000n {supply} 27.795000n {supply} 27.845000n 0 28.455000n 0 28.505000n {supply} 30.435000n {supply} 30.485000n 0 31.095000n 0 31.145000n {supply} 31.755000n {supply} 31.805000n 0 33.075000n 0 33.125000n {supply} 33.735000n {supply} 33.785000n 0 35.715000n 0 35.765000n {supply} 36.375000n {supply} 36.425000n 0 37.035000n 0 37.085000n {supply} 39.015000n {supply} 39.065000n 0 39.675000n 0 39.725000n {supply} 40.335000n {supply} 40.385000n 0 41.655000n 0 41.705000n {supply} 42.315000n {supply} 42.365000n 0 42.975000n 0 43.025000n {supply} 43.635000n {supply} 43.685000n 0 46.275000n 0 46.325000n {supply} 46.935000n {supply} 46.985000n 0 47.595000n 0 47.645000n {supply} 48.255000n {supply} 48.305000n 0 51.555000n 0 51.605000n {supply} 52.215000n {supply} 52.265000n 0 52.875000n 0 52.925000n {supply} 53.535000n {supply} 53.585000n 0 54.195000n 0 54.245000n {supply} 55.515000n {supply} 55.565000n 0 56.175000n 0 56.225000n {supply} 56.835000n {supply} 56.885000n 0 58.815000n 0 58.865000n {supply} 59.475000n {supply} 59.525000n 0 62.115000n 0 62.165000n {supply} 62.775000n {supply} 62.825000n 0 66.735000n 0 66.785000n {supply} 68.055000n {supply} 68.105000n 0 70.035000n 0 70.085000n {supply} 73.995000n {supply} 74.045000n 0 76.635000n 0 76.685000n {supply} 77.955000n {supply} 78.005000n 0 78.615000n 0 78.665000n {supply} 79.935000n {supply} 79.985000n 0 80.595000n 0 80.645000n {supply} 81.915000n {supply} 81.965000n 0 83.895000n 0 83.945000n {supply})
VA2 a2 0 PWL(0.000000n 0 1.395000n 0 1.445000n {supply} 4.035000n {supply} 4.085000n 0 4.695000n 0 4.745000n {supply} 6.015000n {supply} 6.065000n 0 6.675000n 0 6.725000n {supply} 7.335000n {supply} 7.385000n 0 8.655000n 0 8.705000n {supply} 9.315000n {supply} 9.365000n 0 9.975000n 0 10.025000n {supply} 11.295000n {supply} 11.345000n 0 13.275000n 0 13.325000n {supply} 13.935000n {supply} 13.985000n 0 14.595000n 0 14.645000n {supply} 15.255000n {supply} 15.305000n 0 17.895000n 0 17.945000n {supply} 19.215000n {supply} 19.265000n 0 19.875000n 0 19.925000n {supply} 21.195000n {supply} 21.245000n 0 22.515000n 0 22.565000n {supply} 23.175000n {supply} 23.225000n 0 24.495000n 0 24.545000n {supply} 25.815000n {supply} 25.865000n 0 28.455000n 0 28.505000n {supply} 30.435000n {supply} 30.485000n 0 31.755000n 0 31.805000n {supply} 33.075000n {supply} 33.125000n 0 33.735000n 0 33.785000n {supply} 34.395000n {supply} 34.445000n 0 35.055000n 0 35.105000n {supply} 37.035000n {supply} 37.085000n 0 37.695000n 0 37.745000n {supply} 40.335000n {supply} 40.385000n 0 40.995000n 0 41.045000n {supply} 41.655000n {supply} 41.705000n 0 42.315000n 0 42.365000n {supply} 43.635000n {supply} 43.685000n 0 44.295000n 0 44.345000n {supply} 44.955000n {supply} 45.005000n 0 45.615000n 0 45.665000n {supply} 46.275000n {supply} 46.325000n 0 48.255000n 0 48.305000n {supply} 49.575000n {supply} 49.625000n 0 50.235000n 0 50.285000n {supply} 52.215000n {supply} 52.265000n 0 52.875000n 0 52.925000n {supply} 53.535000n {supply} 53.585000n 0 55.515000n 0 55.565000n {supply} 56.175000n {supply} 56.225000n 0 57.495000n 0 57.545000n {supply} 58.815000n {supply} 58.865000n 0 59.475000n 0 59.525000n {supply} 61.455000n {supply} 61.505000n 0 62.775000n 0 62.825000n {supply} 63.435000n {supply} 63.485000n 0 64.755000n 0 64.805000n {supply} 65.415000n {supply} 65.465000n 0 68.055000n 0 68.105000n {supply} 69.375000n {supply} 69.425000n 0 70.035000n 0 70.085000n {supply} 70.695000n {supply} 70.745000n 0 71.355000n 0 71.405000n {supply} 72.675000n {supply} 72.725000n 0 73.335000n 0 73.385000n {supply} 73.995000n {supply} 74.045000n 0 74.655000n 0 74.705000n {supply} 75.315000n {supply} 75.365000n 0 75.975000n 0 76.025000n {supply} 77.955000n {supply} 78.005000n 0 79.275000n 0 79.325000n {supply} 79.935000n {supply} 79.985000n 0 80.595000n 0 80.645000n {supply} 82.575000n {supply} 82.625000n 0)
VA3 a3 0 PWL(0.000000n {supply} 1.395000n {supply} 1.445000n 0 4.035000n 0 4.085000n {supply} 5.355000n {supply} 5.405000n 0 6.675000n 0 6.725000n {supply} 7.335000n {supply} 7.385000n 0 7.995000n 0 8.045000n {supply} 8.655000n {supply} 8.705000n 0 9.975000n 0 10.025000n {supply} 10.635000n {supply} 10.685000n 0 11.955000n 0 12.005000n {supply} 14.595000n {supply} 14.645000n 0 15.255000n 0 15.305000n {supply} 17.235000n {supply} 17.285000n 0 19.875000n 0 19.925000n {supply} 21.855000n {supply} 21.905000n 0 23.175000n 0 23.225000n {supply} 23.835000n {supply} 23.885000n 0 27.135000n 0 27.185000n {supply} 27.795000n {supply} 27.845000n 0 28.455000n 0 28.505000n {supply} 29.115000n {supply} 29.165000n 0 29.775000n 0 29.825000n {supply} 31.755000n {supply} 31.805000n 0 32.415000n 0 32.465000n {supply} 33.735000n {supply} 33.785000n 0 34.395000n 0 34.445000n {supply} 35.715000n {supply} 35.765000n 0 36.375000n 0 36.425000n {supply} 37.695000n {supply} 37.745000n 0 39.675000n 0 39.725000n {supply} 40.995000n {supply} 41.045000n 0 42.975000n 0 43.025000n {supply} 43.635000n {supply} 43.685000n 0 44.955000n 0 45.005000n {supply} 47.595000n {supply} 47.645000n 0 48.915000n 0 48.965000n {supply} 49.575000n {supply} 49.625000n 0 52.875000n 0 52.925000n {supply} 54.195000n {supply} 54.245000n 0 54.855000n 0 54.905000n {supply} 55.515000n {supply} 55.565000n 0 56.835000n 0 56.885000n {supply} 60.795000n {supply} 60.845000n 0 62.115000n 0 62.165000n {supply} 62.775000n {supply} 62.825000n 0 64.755000n 0 64.805000n {supply} 66.735000n {supply} 66.785000n 0 68.715000n 0 68.765000n {supply} 69.375000n {supply} 69.425000n 0 70.035000n 0 70.085000n {supply} 71.355000n {supply} 71.405000n 0 72.675000n 0 72.725000n {supply} 73.335000n {supply} 73.385000n 0 75.315000n 0 75.365000n {supply} 75.975000n {supply} 76.025000n 0 76.635000n 0 76.685000n {supply} 77.955000n {supply} 78.005000n 0 79.275000n 0 79.325000n {supply} 79.935000n {supply} 79.985000n 0 80.595000n 0 80.645000n {supply} 81.915000n {supply} 81.965000n 0 82.575000n 0 82.625000n {supply})
VB0 b0 0 PWL(0.000000n {supply} 1.395000n {supply} 1.445000n 0 4.035000n 0 4.085000n {supply} 4.695000n {supply} 4.745000n 0 5.355000n 0 5.405000n {supply} 11.295000n {supply} 11.345000n 0 12.615000n 0 12.665000n {supply} 15.255000n {supply} 15.305000n 0 17.235000n 0 17.285000n {supply} 18.555000n {supply} 18.605000n 0 19.215000n 0 19.265000n {supply} 19.875000n {supply} 19.925000n 0 23.175000n 0 23.225000n {supply} 25.155000n {supply} 25.205000n 0 28.455000n 0 28.505000n {supply} 29.115000n {supply} 29.165000n 0 31.755000n 0 31.805000n {supply} 32.415000n {supply} 32.465000n 0 34.395000n 0 34.445000n {supply} 35.055000n {supply} 35.105000n 0 35.715000n 0 35.765000n {supply} 36.375000n {supply} 36.425000n 0 37.035000n 0 37.085000n {supply} 37.695000n {supply} 37.745000n 0 39.015000n 0 39.065000n {supply} 40.335000n {supply} 40.385000n 0 43.635000n 0 43.685000n {supply} 46.275000n {supply} 46.325000n 0 46.935000n 0 46.985000n {supply} 47.595000n {supply} 47.645000n 0 48.915000n 0 48.965000n {supply} 50.235000n {supply} 50.285000n 0 52.215000n 0 52.265000n {supply} 55.515000n {supply} 55.565000n 0 57.495000n 0 57.545000n {supply} 58.155000n {supply} 58.205000n 0 59.475000n 0 59.525000n {supply} 60.135000n {supply} 60.185000n 0 60.795000n 0 60.845000n {supply} 62.115000n {supply} 62.165000n 0 63.435000n 0 63.485000n {supply} 64.095000n {supply} 64.145000n 0 64.755000n 0 64.805000n {supply} 66.075000n {supply} 66.125000n 0 67.395000n 0 67.445000n {supply} 68.715000n {supply} 68.765000n 0 70.035000n 0 70.085000n {supply} 70.695000n {supply} 70.745000n 0 72.675000n 0 72.725000n {supply} 74.655000n {supply} 74.705000n 0 75.315000n 0 75.365000n {supply} 76.635000n {supply} 76.685000n 0 77.295000n 0 77.345000n {supply} 77.955000n {supply} 78.005000n 0 78.615000n 0 78.665000n {supply} 79.935000n {supply} 79.985000n 0 81.915000n 0 81.965000n {supply} 83.895000n {supply} 83.945000n 0)
VB1 b1 0 PWL(0.000000n {supply} 1.395000n {supply} 1.445000n 0 4.695000n 0 4.745000n {supply} 6.015000n {supply} 6.065000n 0 7.335000n 0 7.385000n {supply} 7.995000n {supply} 8.045000n 0 9.315000n 0 9.365000n {supply} 10.635000n {supply} 10.685000n 0 11.295000n 0 11.345000n {supply} 14.595000n {supply} 14.645000n 0 15.255000n 0 15.305000n {supply} 16.575000n {supply} 16.625000n 0 19.215000n 0 19.265000n {supply} 19.875000n {supply} 19.925000n 0 20.535000n 0 20.585000n {supply} 22.515000n {supply} 22.565000n 0 23.835000n 0 23.885000n {supply} 25.155000n {supply} 25.205000n 0 25.815000n 0 25.865000n {supply} 26.475000n {supply} 26.525000n 0 27.795000n 0 27.845000n {supply} 29.115000n {supply} 29.165000n 0 30.435000n 0 30.485000n {supply} 31.095000n {supply} 31.145000n 0 32.415000n 0 32.465000n {supply} 34.395000n {supply} 34.445000n 0 35.055000n 0 35.105000n {supply} 35.715000n {supply} 35.765000n 0 36.375000n 0 36.425000n {supply} 39.015000n {supply} 39.065000n 0 39.675000n 0 39.725000n {supply} 40.335000n {supply} 40.385000n 0 40.995000n 0 41.045000n {supply} 46.275000n {supply} 46.325000n 0 46.935000n 0 46.985000n {supply} 47.595000n {supply} 47.645000n 0 48.255000n 0 48.305000n {supply} 49.575000n {supply} 49.625000n 0 50.235000n 0 50.285000n {supply} 52.215000n {supply} 52.265000n 0 52.875000n 0 52.925000n {supply} 53.535000n {supply} 53.585000n 0 55.515000n 0 55.565000n {supply} 56.175000n {supply} 56.225000n 0 57.495000n 0 57.545000n {supply} 58.155000n {supply} 58.205000n 0 58.815000n 0 58.865000n {supply} 59.475000n {supply} 59.525000n 0 61.455000n 0 61.505000n {supply} 62.775000n {supply} 62.825000n 0 66.735000n 0 66.785000n {supply} 67.395000n {supply} 67.445000n 0 70.695000n 0 70.745000n {supply} 72.015000n {supply} 72.065000n 0 73.335000n 0 73.385000n {supply} 73.995000n {supply} 74.045000n 0 74.655000n 0 74.705000n {supply} 75.975000n {supply} 76.025000n 0 77.955000n 0 78.005000n {supply} 78.615000n {supply} 78.665000n 0 79.935000n 0 79.985000n {supply} 84.555000n {supply} 84.605000n 0)
VB2 b2 0 PWL(0.000000n 0 1.395000n 0 1.445000n {supply} 2.055000n {supply} 2.105000n 0 2.715000n 0 2.765000n {supply} 4.695000n {supply} 4.745000n 0 6.015000n 0 6.065000n {supply} 7.995000n {supply} 8.045000n 0 8.655000n 0 8.705000n {supply} 9.315000n {supply} 9.365000n 0 9.975000n 0 10.025000n {supply} 10.635000n {supply} 10.685000n 0 11.295000n 0 11.345000n {supply} 13.935000n {supply} 13.985000n 0 14.595000n 0 14.645000n {supply} 15.255000n {supply} 15.305000n 0 19.215000n 0 19.265000n {supply} 19.875000n {supply} 19.925000n 0 20.535000n 0 20.585000n {supply} 21.855000n {supply} 21.905000n 0 22.515000n 0 22.565000n {supply} 23.175000n {supply} 23.225000n 0 24.495000n 0 24.545000n {supply} 25.155000n {supply} 25.205000n 0 25.815000n 0 25.865000n {supply} 27.795000n {supply} 27.845000n 0 28.455000n 0 28.505000n {supply} 31.095000n {supply} 31.145000n 0 31.755000n 0 31.805000n {supply} 32.415000n {supply} 32.465000n 0 33.075000n 0 33.125000n {supply} 33.735000n {supply} 33.785000n 0 36.375000n 0 36.425000n {supply} 37.035000n {supply} 37.085000n 0 39.015000n 0 39.065000n {supply} 39.675000n {supply} 39.725000n 0 40.995000n 0 41.045000n {supply} 42.315000n {supply} 42.365000n 0 44.955000n 0 45.005000n {supply} 45.615000n {supply} 45.665000n 0 46.275000n 0 46.325000n {supply} 46.935000n {supply} 46.985000n 0 47.595000n 0 47.645000n {supply} 48.255000n {supply} 48.305000n 0 50.895000n 0 50.945000n {supply} 51.555000n {supply} 51.605000n 0 55.515000n 0 55.565000n {supply} 56.175000n {supply} 56.225000n 0 58.815000n 0 58.865000n {supply} 60.135000n {supply} 60.185000n 0 60.795000n 0 60.845000n {supply} 62.775000n {supply} 62.825000n 0 63.435000n 0 63.485000n {supply} 65.415000n {supply} 65.465000n 0 66.735000n 0 66.785000n {supply} 68.055000n {supply} 68.105000n 0 68.715000n 0 68.765000n {supply} 70.035000n {supply} 70.085000n 0 70.695000n 0 70.745000n {supply} 72.675000n {supply} 72.725000n 0 73.335000n 0 73.385000n {supply} 73.995000n {supply} 74.045000n 0 74.655000n 0 74.705000n {supply} 75.975000n {supply} 76.025000n 0 78.615000n 0 78.665000n {supply} 79.275000n {supply} 79.325000n 0 79.935000n 0 79.985000n {supply} 80.595000n {supply} 80.645000n 0 81.255000n 0 81.305000n {supply} 81.915000n {supply} 81.965000n 0 83.235000n 0 83.285000n {supply} 83.895000n {supply} 83.945000n 0 84.555000n 0 84.605000n {supply})
VB3 b3 0 PWL(0.000000n 0 1.395000n 0 1.445000n {supply} 4.035000n {supply} 4.085000n 0 4.695000n 0 4.745000n {supply} 5.355000n {supply} 5.405000n 0 6.015000n 0 6.065000n {supply} 6.675000n {supply} 6.725000n 0 7.335000n 0 7.385000n {supply} 13.935000n {supply} 13.985000n 0 14.595000n 0 14.645000n {supply} 17.895000n {supply} 17.945000n 0 19.875000n 0 19.925000n {supply} 21.195000n {supply} 21.245000n 0 22.515000n 0 22.565000n {supply} 23.175000n {supply} 23.225000n 0 24.495000n 0 24.545000n {supply} 25.815000n {supply} 25.865000n 0 26.475000n 0 26.525000n {supply} 27.795000n {supply} 27.845000n 0 29.775000n 0 29.825000n {supply} 31.755000n {supply} 31.805000n 0 33.735000n 0 33.785000n {supply} 34.395000n {supply} 34.445000n 0 36.375000n 0 36.425000n {supply} 38.355000n {supply} 38.405000n 0 39.015000n 0 39.065000n {supply} 40.335000n {supply} 40.385000n 0 40.995000n 0 41.045000n {supply} 42.975000n {supply} 43.025000n 0 43.635000n 0 43.685000n {supply} 44.955000n {supply} 45.005000n 0 47.595000n 0 47.645000n {supply} 48.255000n {supply} 48.305000n 0 48.915000n 0 48.965000n {supply} 49.575000n {supply} 49.625000n 0 53.535000n 0 53.585000n {supply} 56.835000n {supply} 56.885000n 0 57.495000n 0 57.545000n {supply} 60.135000n {supply} 60.185000n 0 60.795000n 0 60.845000n {supply} 62.115000n {supply} 62.165000n 0 64.755000n 0 64.805000n {supply} 66.075000n {supply} 66.125000n 0 67.395000n 0 67.445000n {supply} 68.055000n {supply} 68.105000n 0 68.715000n 0 68.765000n {supply} 70.035000n {supply} 70.085000n 0 71.355000n 0 71.405000n {supply} 74.655000n {supply} 74.705000n 0 75.315000n 0 75.365000n {supply} 76.635000n {supply} 76.685000n 0 77.955000n 0 78.005000n {supply} 78.615000n {supply} 78.665000n 0 79.275000n 0 79.325000n {supply} 79.935000n {supply} 79.985000n 0 80.595000n 0 80.645000n {supply} 81.255000n {supply} 81.305000n 0 81.915000n 0 81.965000n {supply} 83.235000n {supply} 83.285000n 0)
VCIN cin 0 PWL(0.000000n {supply} 3.375000n {supply} 3.425000n 0 6.015000n 0 6.065000n {supply} 6.675000n {supply} 6.725000n 0 7.335000n 0 7.385000n {supply} 7.995000n {supply} 8.045000n 0 8.655000n 0 8.705000n {supply} 9.315000n {supply} 9.365000n 0 12.615000n 0 12.665000n {supply} 13.935000n {supply} 13.985000n 0 14.595000n 0 14.645000n {supply} 17.235000n {supply} 17.285000n 0 17.895000n 0 17.945000n {supply} 18.555000n {supply} 18.605000n 0 20.535000n 0 20.585000n {supply} 21.195000n {supply} 21.245000n 0 21.855000n 0 21.905000n {supply} 23.835000n {supply} 23.885000n 0 24.495000n 0 24.545000n {supply} 25.155000n {supply} 25.205000n 0 29.775000n 0 29.825000n {supply} 30.435000n {supply} 30.485000n 0 31.095000n 0 31.145000n {supply} 31.755000n {supply} 31.805000n 0 33.075000n 0 33.125000n {supply} 34.395000n {supply} 34.445000n 0 35.055000n 0 35.105000n {supply} 35.715000n {supply} 35.765000n 0 36.375000n 0 36.425000n {supply} 37.035000n {supply} 37.085000n 0 40.335000n 0 40.385000n {supply} 40.995000n {supply} 41.045000n 0 42.315000n 0 42.365000n {supply} 43.635000n {supply} 43.685000n 0 44.295000n 0 44.345000n {supply} 45.615000n {supply} 45.665000n 0 47.595000n 0 47.645000n {supply} 48.255000n {supply} 48.305000n 0 50.235000n 0 50.285000n {supply} 50.895000n {supply} 50.945000n 0 51.555000n 0 51.605000n {supply} 52.215000n {supply} 52.265000n 0 54.195000n 0 54.245000n {supply} 56.835000n {supply} 56.885000n 0 57.495000n 0 57.545000n {supply} 59.475000n {supply} 59.525000n 0 62.775000n 0 62.825000n {supply} 65.415000n {supply} 65.465000n 0 67.395000n 0 67.445000n {supply} 68.055000n {supply} 68.105000n 0 68.715000n 0 68.765000n {supply} 69.375000n {supply} 69.425000n 0 71.355000n 0 71.405000n {supply} 72.675000n {supply} 72.725000n 0 73.335000n 0 73.385000n {supply} 75.975000n {supply} 76.025000n 0 76.635000n 0 76.685000n {supply} 77.295000n {supply} 77.345000n 0 78.615000n 0 78.665000n {supply} 80.595000n {supply} 80.645000n 0 81.255000n 0 81.305000n {supply} 81.915000n {supply} 81.965000n 0 82.575000n 0 82.625000n {supply} 84.555000n {supply} 84.605000n 0)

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
set curplottitle="Bhargav-2025102032-Step4F-confirm_T660_c0"
* (no raw file for confirmation runs)
linearize
let nfail = 0
let nchk = 0
let nfreg = 0
let nfcore = 0
let m = mean(v(xdut.s0)[1452,1617])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=1 vec=312 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[2112,2277])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=1 vec=312 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[1452,1617])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=1 vec=312 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[2112,2277])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=1 vec=312 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[1452,1617])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=1 vec=312 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[2112,2277])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=1 vec=312 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[1452,1617])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=1 vec=312 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[2112,2277])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=1 vec=312 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[1452,1617])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=1 vec=312 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[2112,2277])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=1 vec=312 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[2112,2277])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=2 vec=453 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[2772,2937])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=2 vec=453 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[2112,2277])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=2 vec=453 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[2772,2937])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=2 vec=453 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[2112,2277])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=2 vec=453 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[2772,2937])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=2 vec=453 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[2112,2277])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=2 vec=453 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[2772,2937])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=2 vec=453 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[2112,2277])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=2 vec=453 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[2772,2937])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=2 vec=453 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[2772,2937])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=3 vec=390 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[3432,3597])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=3 vec=390 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[2772,2937])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=3 vec=390 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[3432,3597])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=3 vec=390 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[2772,2937])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=3 vec=390 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[3432,3597])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=3 vec=390 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[2772,2937])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=3 vec=390 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[3432,3597])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=3 vec=390 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[2772,2937])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=3 vec=390 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[3432,3597])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=3 vec=390 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[3432,3597])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=4 vec=452 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[4092,4257])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=4 vec=452 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[3432,3597])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=4 vec=452 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[4092,4257])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=4 vec=452 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[3432,3597])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=4 vec=452 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[4092,4257])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=4 vec=452 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[3432,3597])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=4 vec=452 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[4092,4257])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=4 vec=452 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[3432,3597])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=4 vec=452 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[4092,4257])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=4 vec=452 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[4092,4257])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=5 vec=196 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[4752,4917])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=5 vec=196 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[4092,4257])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=5 vec=196 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[4752,4917])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=5 vec=196 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[4092,4257])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=5 vec=196 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[4752,4917])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=5 vec=196 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[4092,4257])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=5 vec=196 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[4752,4917])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=5 vec=196 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[4092,4257])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=5 vec=196 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[4752,4917])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=5 vec=196 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[4752,4917])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=6 vec=90 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[5412,5577])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=6 vec=90 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[4752,4917])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=6 vec=90 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[5412,5577])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=6 vec=90 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[4752,4917])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=6 vec=90 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[5412,5577])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=6 vec=90 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[4752,4917])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=6 vec=90 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[5412,5577])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=6 vec=90 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[4752,4917])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=6 vec=90 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[5412,5577])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=6 vec=90 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[5412,5577])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=7 vec=172 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[6072,6237])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=7 vec=172 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[5412,5577])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=7 vec=172 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[6072,6237])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=7 vec=172 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[5412,5577])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=7 vec=172 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[6072,6237])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=7 vec=172 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[5412,5577])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=7 vec=172 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[6072,6237])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=7 vec=172 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[5412,5577])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=7 vec=172 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[6072,6237])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=7 vec=172 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[6072,6237])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=8 vec=55 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[6732,6897])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=8 vec=55 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[6072,6237])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=8 vec=55 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[6732,6897])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=8 vec=55 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[6072,6237])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=8 vec=55 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[6732,6897])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=8 vec=55 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[6072,6237])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=8 vec=55 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[6732,6897])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=8 vec=55 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[6072,6237])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=8 vec=55 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[6732,6897])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=8 vec=55 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[6732,6897])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=9 vec=464 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[7392,7557])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=9 vec=464 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[6732,6897])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=9 vec=464 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[7392,7557])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=9 vec=464 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[6732,6897])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=9 vec=464 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[7392,7557])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=9 vec=464 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[6732,6897])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=9 vec=464 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[7392,7557])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=9 vec=464 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[6732,6897])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=9 vec=464 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[7392,7557])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=9 vec=464 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[7392,7557])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=10 vec=94 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[8052,8217])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=10 vec=94 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[7392,7557])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=10 vec=94 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[8052,8217])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=10 vec=94 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[7392,7557])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=10 vec=94 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[8052,8217])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=10 vec=94 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[7392,7557])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=10 vec=94 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[8052,8217])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=10 vec=94 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[7392,7557])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=10 vec=94 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[8052,8217])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=10 vec=94 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[8052,8217])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=11 vec=498 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[8712,8877])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=11 vec=498 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[8052,8217])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=11 vec=498 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[8712,8877])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=11 vec=498 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[8052,8217])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=11 vec=498 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[8712,8877])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=11 vec=498 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[8052,8217])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=11 vec=498 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[8712,8877])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=11 vec=498 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[8052,8217])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=11 vec=498 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[8712,8877])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=11 vec=498 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[8712,8877])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=12 vec=154 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[9372,9537])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=12 vec=154 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[8712,8877])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=12 vec=154 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[9372,9537])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=12 vec=154 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[8712,8877])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=12 vec=154 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[9372,9537])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=12 vec=154 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[8712,8877])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=12 vec=154 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[9372,9537])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=12 vec=154 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[8712,8877])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=12 vec=154 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[9372,9537])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=12 vec=154 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[9372,9537])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=13 vec=470 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[10032,10197])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=13 vec=470 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[9372,9537])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=13 vec=470 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[10032,10197])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=13 vec=470 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[9372,9537])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=13 vec=470 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[10032,10197])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=13 vec=470 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[9372,9537])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=13 vec=470 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[10032,10197])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=13 vec=470 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[9372,9537])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=13 vec=470 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[10032,10197])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=13 vec=470 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[10032,10197])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=14 vec=179 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[10692,10857])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=14 vec=179 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[10032,10197])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=14 vec=179 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[10692,10857])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=14 vec=179 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[10032,10197])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=14 vec=179 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[10692,10857])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=14 vec=179 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[10032,10197])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=14 vec=179 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[10692,10857])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=14 vec=179 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[10032,10197])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=14 vec=179 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[10692,10857])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=14 vec=179 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[10692,10857])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=15 vec=254 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[11352,11517])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=15 vec=254 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[10692,10857])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=15 vec=254 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[11352,11517])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=15 vec=254 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[10692,10857])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=15 vec=254 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[11352,11517])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=15 vec=254 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[10692,10857])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=15 vec=254 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[11352,11517])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=15 vec=254 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[10692,10857])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=15 vec=254 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[11352,11517])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=15 vec=254 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[11352,11517])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=16 vec=151 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[12012,12177])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=16 vec=151 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[11352,11517])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=16 vec=151 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[12012,12177])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=16 vec=151 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[11352,11517])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=16 vec=151 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[12012,12177])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=16 vec=151 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[11352,11517])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=16 vec=151 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[12012,12177])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=16 vec=151 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[11352,11517])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=16 vec=151 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[12012,12177])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=16 vec=151 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[12012,12177])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=17 vec=224 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[12672,12837])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=17 vec=224 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[12012,12177])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=17 vec=224 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[12672,12837])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=17 vec=224 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[12012,12177])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=17 vec=224 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[12672,12837])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=17 vec=224 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[12012,12177])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=17 vec=224 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[12672,12837])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=17 vec=224 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[12012,12177])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=17 vec=224 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[12672,12837])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=17 vec=224 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[12672,12837])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=18 vec=235 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[13332,13497])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=18 vec=235 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[12672,12837])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=18 vec=235 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[13332,13497])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=18 vec=235 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[12672,12837])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=18 vec=235 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[13332,13497])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=18 vec=235 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[12672,12837])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=18 vec=235 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[13332,13497])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=18 vec=235 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[12672,12837])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=18 vec=235 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[13332,13497])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=18 vec=235 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[13332,13497])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=19 vec=506 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[13992,14157])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=19 vec=506 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[13332,13497])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=19 vec=506 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[13992,14157])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=19 vec=506 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[13332,13497])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=19 vec=506 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[13992,14157])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=19 vec=506 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[13332,13497])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=19 vec=506 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[13992,14157])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=19 vec=506 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[13332,13497])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=19 vec=506 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[13992,14157])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=19 vec=506 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[13992,14157])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=20 vec=508 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[14652,14817])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=20 vec=508 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[13992,14157])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=20 vec=508 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[14652,14817])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=20 vec=508 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[13992,14157])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=20 vec=508 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[14652,14817])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=20 vec=508 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[13992,14157])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=20 vec=508 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[14652,14817])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=20 vec=508 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[13992,14157])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=20 vec=508 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[14652,14817])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=20 vec=508 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[14652,14817])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=21 vec=59 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[15312,15477])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=21 vec=59 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[14652,14817])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=21 vec=59 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[15312,15477])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=21 vec=59 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[14652,14817])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=21 vec=59 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[15312,15477])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=21 vec=59 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[14652,14817])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=21 vec=59 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[15312,15477])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=21 vec=59 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[14652,14817])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=21 vec=59 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[15312,15477])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=21 vec=59 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[15312,15477])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=22 vec=468 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[15972,16137])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=22 vec=468 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[15312,15477])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=22 vec=468 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[15972,16137])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=22 vec=468 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[15312,15477])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=22 vec=468 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[15972,16137])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=22 vec=468 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[15312,15477])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=22 vec=468 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[15972,16137])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=22 vec=468 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[15312,15477])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=22 vec=468 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[15972,16137])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=22 vec=468 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[15972,16137])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=23 vec=427 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[16632,16797])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=23 vec=427 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[15972,16137])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=23 vec=427 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[16632,16797])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=23 vec=427 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[15972,16137])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=23 vec=427 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[16632,16797])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=23 vec=427 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[15972,16137])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=23 vec=427 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[16632,16797])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=23 vec=427 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[15972,16137])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=23 vec=427 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[16632,16797])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=23 vec=427 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[16632,16797])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=24 vec=426 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[17292,17457])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=24 vec=426 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[16632,16797])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=24 vec=426 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[17292,17457])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=24 vec=426 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[16632,16797])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=24 vec=426 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[17292,17457])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=24 vec=426 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[16632,16797])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=24 vec=426 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[17292,17457])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=24 vec=426 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[16632,16797])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=24 vec=426 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[17292,17457])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=24 vec=426 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[17292,17457])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=25 vec=392 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[17952,18117])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=25 vec=392 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[17292,17457])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=25 vec=392 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[17952,18117])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=25 vec=392 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[17292,17457])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=25 vec=392 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[17952,18117])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=25 vec=392 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[17292,17457])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=25 vec=392 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[17952,18117])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=25 vec=392 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[17292,17457])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=25 vec=392 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[17952,18117])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=25 vec=392 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[17952,18117])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=26 vec=146 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[18612,18777])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=26 vec=146 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[17952,18117])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=26 vec=146 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[18612,18777])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=26 vec=146 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[17952,18117])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=26 vec=146 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[18612,18777])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=26 vec=146 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[17952,18117])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=26 vec=146 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[18612,18777])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=26 vec=146 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[17952,18117])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=26 vec=146 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[18612,18777])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=26 vec=146 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[18612,18777])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=27 vec=276 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[19272,19437])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=27 vec=276 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[18612,18777])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=27 vec=276 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[19272,19437])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=27 vec=276 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[18612,18777])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=27 vec=276 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[19272,19437])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=27 vec=276 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[18612,18777])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=27 vec=276 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[19272,19437])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=27 vec=276 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[18612,18777])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=27 vec=276 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[19272,19437])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=27 vec=276 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[19272,19437])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=28 vec=5 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[19932,20097])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=28 vec=5 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[19272,19437])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=28 vec=5 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[19932,20097])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=28 vec=5 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[19272,19437])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=28 vec=5 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[19932,20097])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=28 vec=5 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[19272,19437])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=28 vec=5 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[19932,20097])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=28 vec=5 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[19272,19437])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=28 vec=5 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[19932,20097])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=28 vec=5 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[19932,20097])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=29 vec=115 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[20592,20757])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=29 vec=115 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[19932,20097])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=29 vec=115 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[20592,20757])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=29 vec=115 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[19932,20097])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=29 vec=115 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[20592,20757])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=29 vec=115 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[19932,20097])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=29 vec=115 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[20592,20757])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=29 vec=115 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[19932,20097])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=29 vec=115 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[20592,20757])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=29 vec=115 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[20592,20757])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=30 vec=141 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[21252,21417])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=30 vec=141 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[20592,20757])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=30 vec=141 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[21252,21417])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=30 vec=141 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[20592,20757])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=30 vec=141 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[21252,21417])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=30 vec=141 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[20592,20757])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=30 vec=141 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[21252,21417])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=30 vec=141 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[20592,20757])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=30 vec=141 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[21252,21417])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=30 vec=141 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[21252,21417])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=31 vec=495 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[21912,22077])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=31 vec=495 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[21252,21417])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=31 vec=495 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[21912,22077])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=31 vec=495 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[21252,21417])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=31 vec=495 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[21912,22077])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=31 vec=495 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[21252,21417])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=31 vec=495 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[21912,22077])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=31 vec=495 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[21252,21417])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=31 vec=495 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[21912,22077])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=31 vec=495 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[21912,22077])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=32 vec=105 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[22572,22737])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=32 vec=105 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[21912,22077])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=32 vec=105 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[22572,22737])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=32 vec=105 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[21912,22077])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=32 vec=105 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[22572,22737])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=32 vec=105 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[21912,22077])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=32 vec=105 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[22572,22737])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=32 vec=105 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[21912,22077])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=32 vec=105 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[22572,22737])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=32 vec=105 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[22572,22737])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=33 vec=288 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[23232,23397])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=33 vec=288 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[22572,22737])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=33 vec=288 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[23232,23397])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=33 vec=288 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[22572,22737])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=33 vec=288 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[23232,23397])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=33 vec=288 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[22572,22737])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=33 vec=288 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[23232,23397])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=33 vec=288 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[22572,22737])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=33 vec=288 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[23232,23397])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=33 vec=288 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[23232,23397])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=34 vec=455 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[23892,24057])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=34 vec=455 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[23232,23397])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=34 vec=455 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[23892,24057])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=34 vec=455 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[23232,23397])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=34 vec=455 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[23892,24057])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=34 vec=455 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[23232,23397])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=34 vec=455 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[23892,24057])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=34 vec=455 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[23232,23397])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=34 vec=455 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[23892,24057])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=34 vec=455 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[23892,24057])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=35 vec=282 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[24552,24717])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=35 vec=282 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[23892,24057])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=35 vec=282 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[24552,24717])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=35 vec=282 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[23892,24057])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=35 vec=282 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[24552,24717])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=35 vec=282 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[23892,24057])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=35 vec=282 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[24552,24717])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=35 vec=282 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[23892,24057])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=35 vec=282 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[24552,24717])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=35 vec=282 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[24552,24717])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=36 vec=49 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[25212,25377])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=36 vec=49 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[24552,24717])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=36 vec=49 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[25212,25377])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=36 vec=49 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[24552,24717])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=36 vec=49 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[25212,25377])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=36 vec=49 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[24552,24717])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=36 vec=49 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[25212,25377])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=36 vec=49 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[24552,24717])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=36 vec=49 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[25212,25377])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=36 vec=49 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[25212,25377])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=37 vec=500 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[25872,26037])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=37 vec=500 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[25212,25377])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=37 vec=500 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[25872,26037])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=37 vec=500 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[25212,25377])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=37 vec=500 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[25872,26037])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=37 vec=500 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[25212,25377])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=37 vec=500 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[25872,26037])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=37 vec=500 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[25212,25377])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=37 vec=500 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[25872,26037])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=37 vec=500 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[25872,26037])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=38 vec=133 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[26532,26697])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=38 vec=133 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[25872,26037])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=38 vec=133 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[26532,26697])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=38 vec=133 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[25872,26037])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=38 vec=133 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[26532,26697])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=38 vec=133 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[25872,26037])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=38 vec=133 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[26532,26697])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=38 vec=133 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[25872,26037])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=38 vec=133 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[26532,26697])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=38 vec=133 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[26532,26697])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=39 vec=97 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[27192,27357])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=39 vec=97 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[26532,26697])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=39 vec=97 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[27192,27357])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=39 vec=97 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[26532,26697])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=39 vec=97 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[27192,27357])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=39 vec=97 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[26532,26697])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=39 vec=97 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[27192,27357])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=39 vec=97 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[26532,26697])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=39 vec=97 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[27192,27357])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=39 vec=97 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[27192,27357])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=40 vec=194 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[27852,28017])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=40 vec=194 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[27192,27357])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=40 vec=194 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[27852,28017])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=40 vec=194 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[27192,27357])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=40 vec=194 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[27852,28017])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=40 vec=194 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[27192,27357])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=40 vec=194 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[27852,28017])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=40 vec=194 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[27192,27357])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=40 vec=194 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[27852,28017])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=40 vec=194 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[27852,28017])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=41 vec=202 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[28512,28677])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=41 vec=202 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[27852,28017])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=41 vec=202 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[28512,28677])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=41 vec=202 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[27852,28017])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=41 vec=202 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[28512,28677])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=41 vec=202 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[27852,28017])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=41 vec=202 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[28512,28677])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=41 vec=202 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[27852,28017])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=41 vec=202 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[28512,28677])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=41 vec=202 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[28512,28677])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=42 vec=32 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[29172,29337])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=42 vec=32 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[28512,28677])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=42 vec=32 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[29172,29337])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=42 vec=32 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[28512,28677])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=42 vec=32 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[29172,29337])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=42 vec=32 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[28512,28677])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=42 vec=32 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[29172,29337])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=42 vec=32 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[28512,28677])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=42 vec=32 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[29172,29337])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=42 vec=32 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[29172,29337])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=43 vec=127 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[29832,29997])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=43 vec=127 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[29172,29337])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=43 vec=127 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[29832,29997])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=43 vec=127 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[29172,29337])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=43 vec=127 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[29832,29997])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=43 vec=127 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[29172,29337])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=43 vec=127 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[29832,29997])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=43 vec=127 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[29172,29337])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=43 vec=127 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[29832,29997])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=43 vec=127 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[29832,29997])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=44 vec=70 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[30492,30657])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=44 vec=70 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[29832,29997])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=44 vec=70 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[30492,30657])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=44 vec=70 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[29832,29997])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=44 vec=70 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[30492,30657])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=44 vec=70 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[29832,29997])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=44 vec=70 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[30492,30657])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=44 vec=70 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[29832,29997])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=44 vec=70 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[30492,30657])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=44 vec=70 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[30492,30657])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=45 vec=463 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[31152,31317])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=45 vec=463 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[30492,30657])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=45 vec=463 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[31152,31317])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=45 vec=463 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[30492,30657])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=45 vec=463 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[31152,31317])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=45 vec=463 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[30492,30657])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=45 vec=463 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[31152,31317])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=45 vec=463 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[30492,30657])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=45 vec=463 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[31152,31317])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=45 vec=463 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[31152,31317])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=46 vec=232 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[31812,31977])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=46 vec=232 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[31152,31317])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=46 vec=232 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[31812,31977])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=46 vec=232 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[31152,31317])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=46 vec=232 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[31812,31977])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=46 vec=232 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[31152,31317])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=46 vec=232 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[31812,31977])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=46 vec=232 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[31152,31317])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=46 vec=232 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[31812,31977])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=46 vec=232 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[31812,31977])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=47 vec=395 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[32472,32637])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=47 vec=395 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[31812,31977])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=47 vec=395 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[32472,32637])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=47 vec=395 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[31812,31977])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=47 vec=395 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[32472,32637])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=47 vec=395 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[31812,31977])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=47 vec=395 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[32472,32637])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=47 vec=395 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[31812,31977])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=47 vec=395 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[32472,32637])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=47 vec=395 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[32472,32637])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=48 vec=85 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[33132,33297])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=48 vec=85 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[32472,32637])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=48 vec=85 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[33132,33297])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=48 vec=85 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[32472,32637])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=48 vec=85 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[33132,33297])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=48 vec=85 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[32472,32637])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=48 vec=85 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[33132,33297])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=48 vec=85 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[32472,32637])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=48 vec=85 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[33132,33297])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=48 vec=85 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[33132,33297])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=49 vec=44 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[33792,33957])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=49 vec=44 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[33132,33297])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=49 vec=44 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[33792,33957])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=49 vec=44 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[33132,33297])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=49 vec=44 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[33792,33957])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=49 vec=44 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[33132,33297])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=49 vec=44 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[33792,33957])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=49 vec=44 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[33132,33297])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=49 vec=44 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[33792,33957])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=49 vec=44 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[33792,33957])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=50 vec=362 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[34452,34617])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=50 vec=362 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[33792,33957])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=50 vec=362 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[34452,34617])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=50 vec=362 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[33792,33957])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=50 vec=362 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[34452,34617])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=50 vec=362 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[33792,33957])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=50 vec=362 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[34452,34617])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=50 vec=362 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[33792,33957])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=50 vec=362 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[34452,34617])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=50 vec=362 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[34452,34617])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=51 vec=421 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[35112,35277])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=51 vec=421 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[34452,34617])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=51 vec=421 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[35112,35277])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=51 vec=421 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[34452,34617])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=51 vec=421 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[35112,35277])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=51 vec=421 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[34452,34617])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=51 vec=421 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[35112,35277])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=51 vec=421 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[34452,34617])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=51 vec=421 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[35112,35277])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=51 vec=421 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[35112,35277])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=52 vec=24 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[35772,35937])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=52 vec=24 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[35112,35277])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=52 vec=24 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[35772,35937])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=52 vec=24 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[35112,35277])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=52 vec=24 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[35772,35937])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=52 vec=24 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[35112,35277])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=52 vec=24 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[35772,35937])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=52 vec=24 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[35112,35277])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=52 vec=24 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[35772,35937])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=52 vec=24 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[35772,35937])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=53 vec=301 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[36432,36597])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=53 vec=301 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[35772,35937])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=53 vec=301 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[36432,36597])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=53 vec=301 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[35772,35937])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=53 vec=301 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[36432,36597])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=53 vec=301 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[35772,35937])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=53 vec=301 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[36432,36597])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=53 vec=301 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[35772,35937])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=53 vec=301 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[36432,36597])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=53 vec=301 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[36432,36597])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=54 vec=22 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[37092,37257])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=54 vec=22 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[36432,36597])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=54 vec=22 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[37092,37257])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=54 vec=22 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[36432,36597])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=54 vec=22 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[37092,37257])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=54 vec=22 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[36432,36597])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=54 vec=22 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[37092,37257])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=54 vec=22 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[36432,36597])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=54 vec=22 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[37092,37257])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=54 vec=22 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[37092,37257])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=55 vec=493 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[37752,37917])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=55 vec=493 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[37092,37257])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=55 vec=493 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[37752,37917])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=55 vec=493 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[37092,37257])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=55 vec=493 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[37752,37917])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=55 vec=493 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[37092,37257])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=55 vec=493 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[37752,37917])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=55 vec=493 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[37092,37257])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=55 vec=493 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[37752,37917])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=55 vec=493 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[37752,37917])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=56 vec=187 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[38412,38577])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=56 vec=187 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[37752,37917])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=56 vec=187 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[38412,38577])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=56 vec=187 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[37752,37917])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=56 vec=187 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[38412,38577])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=56 vec=187 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[37752,37917])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=56 vec=187 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[38412,38577])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=56 vec=187 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[37752,37917])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=56 vec=187 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[38412,38577])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=56 vec=187 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[38412,38577])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=57 vec=166 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[39072,39237])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=57 vec=166 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[38412,38577])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=57 vec=166 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[39072,39237])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=57 vec=166 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[38412,38577])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=57 vec=166 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[39072,39237])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=57 vec=166 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[38412,38577])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=57 vec=166 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[39072,39237])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=57 vec=166 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[38412,38577])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=57 vec=166 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[39072,39237])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=57 vec=166 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[39072,39237])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=58 vec=39 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[39732,39897])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=58 vec=39 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[39072,39237])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=58 vec=39 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[39732,39897])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=58 vec=39 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[39072,39237])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=58 vec=39 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[39732,39897])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=58 vec=39 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[39072,39237])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=58 vec=39 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[39732,39897])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=58 vec=39 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[39072,39237])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=58 vec=39 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[39732,39897])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=58 vec=39 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[39732,39897])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=59 vec=213 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[40392,40557])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=59 vec=213 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[39732,39897])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=59 vec=213 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[40392,40557])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=59 vec=213 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[39732,39897])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=59 vec=213 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[40392,40557])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=59 vec=213 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[39732,39897])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=59 vec=213 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[40392,40557])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=59 vec=213 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[39732,39897])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=59 vec=213 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[40392,40557])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=59 vec=213 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[40392,40557])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=60 vec=191 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[41052,41217])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=60 vec=191 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[40392,40557])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=60 vec=191 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[41052,41217])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=60 vec=191 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[40392,40557])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=60 vec=191 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[41052,41217])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=60 vec=191 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[40392,40557])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=60 vec=191 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[41052,41217])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=60 vec=191 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[40392,40557])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=60 vec=191 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[41052,41217])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=60 vec=191 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[41052,41217])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=61 vec=264 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[41712,41877])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=61 vec=264 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[41052,41217])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=61 vec=264 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[41712,41877])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=61 vec=264 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[41052,41217])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=61 vec=264 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[41712,41877])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=61 vec=264 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[41052,41217])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=61 vec=264 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[41712,41877])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=61 vec=264 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[41052,41217])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=61 vec=264 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[41712,41877])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=61 vec=264 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[41712,41877])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=62 vec=229 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[42372,42537])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=62 vec=229 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[41712,41877])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=62 vec=229 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[42372,42537])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=62 vec=229 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[41712,41877])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=62 vec=229 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[42372,42537])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=62 vec=229 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[41712,41877])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=62 vec=229 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[42372,42537])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=62 vec=229 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[41712,41877])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=62 vec=229 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[42372,42537])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=62 vec=229 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[42372,42537])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=63 vec=227 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[43032,43197])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=63 vec=227 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[42372,42537])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=63 vec=227 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[43032,43197])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=63 vec=227 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[42372,42537])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=63 vec=227 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[43032,43197])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=63 vec=227 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[42372,42537])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=63 vec=227 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[43032,43197])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=63 vec=227 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[42372,42537])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=63 vec=227 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[43032,43197])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=63 vec=227 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[43032,43197])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=64 vec=420 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[43692,43857])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=64 vec=420 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[43032,43197])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=64 vec=420 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[43692,43857])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=64 vec=420 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[43032,43197])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=64 vec=420 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[43692,43857])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=64 vec=420 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[43032,43197])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=64 vec=420 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[43692,43857])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=64 vec=420 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[43032,43197])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=64 vec=420 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[43692,43857])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=64 vec=420 reg c4 expected=0 measured=$&m"
end
echo "CHKVEC k=64 vec=420 done"
let m = mean(v(xdut.s0)[43692,43857])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=65 vec=303 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[44352,44517])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=65 vec=303 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[43692,43857])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=65 vec=303 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[44352,44517])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=65 vec=303 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[43692,43857])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=65 vec=303 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[44352,44517])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=65 vec=303 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[43692,43857])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=65 vec=303 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[44352,44517])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=65 vec=303 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[43692,43857])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=65 vec=303 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[44352,44517])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=65 vec=303 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[44352,44517])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=66 vec=177 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[45012,45177])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=66 vec=177 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[44352,44517])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=66 vec=177 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[45012,45177])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=66 vec=177 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[44352,44517])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=66 vec=177 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[45012,45177])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=66 vec=177 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[44352,44517])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=66 vec=177 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[45012,45177])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=66 vec=177 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[44352,44517])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=66 vec=177 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[45012,45177])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=66 vec=177 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[45012,45177])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=67 vec=437 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[45672,45837])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=67 vec=437 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[45012,45177])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=67 vec=437 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[45672,45837])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=67 vec=437 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[45012,45177])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=67 vec=437 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[45672,45837])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=67 vec=437 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[45012,45177])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=67 vec=437 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[45672,45837])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=67 vec=437 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[45012,45177])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=67 vec=437 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[45672,45837])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=67 vec=437 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[45672,45837])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=68 vec=376 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[46332,46497])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=68 vec=376 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[45672,45837])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=68 vec=376 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[46332,46497])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=68 vec=376 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[45672,45837])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=68 vec=376 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[46332,46497])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=68 vec=376 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[45672,45837])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=68 vec=376 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[46332,46497])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=68 vec=376 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[45672,45837])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=68 vec=376 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[46332,46497])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=68 vec=376 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[46332,46497])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=69 vec=60 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[46992,47157])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=69 vec=60 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[46332,46497])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=69 vec=60 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[46992,47157])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=69 vec=60 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[46332,46497])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=69 vec=60 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[46992,47157])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=69 vec=60 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[46332,46497])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=69 vec=60 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[46992,47157])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=69 vec=60 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[46332,46497])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=69 vec=60 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[46992,47157])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=69 vec=60 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[46992,47157])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=70 vec=75 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[47652,47817])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=70 vec=75 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[46992,47157])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=70 vec=75 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[47652,47817])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=70 vec=75 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[46992,47157])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=70 vec=75 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[47652,47817])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=70 vec=75 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[46992,47157])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=70 vec=75 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[47652,47817])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=70 vec=75 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[46992,47157])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=70 vec=75 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[47652,47817])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=70 vec=75 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[47652,47817])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=71 vec=56 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[48312,48477])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=71 vec=56 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[47652,47817])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=71 vec=56 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[48312,48477])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=71 vec=56 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[47652,47817])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=71 vec=56 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[48312,48477])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=71 vec=56 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[47652,47817])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=71 vec=56 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[48312,48477])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=71 vec=56 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[47652,47817])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=71 vec=56 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[48312,48477])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=71 vec=56 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[48312,48477])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=72 vec=451 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[48972,49137])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=72 vec=451 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[48312,48477])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=72 vec=451 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[48972,49137])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=72 vec=451 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[48312,48477])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=72 vec=451 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[48972,49137])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=72 vec=451 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[48312,48477])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=72 vec=451 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[48972,49137])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=72 vec=451 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[48312,48477])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=72 vec=451 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[48972,49137])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=72 vec=451 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[48972,49137])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=73 vec=36 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[49632,49797])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=73 vec=36 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[48972,49137])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=73 vec=36 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[49632,49797])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=73 vec=36 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[48972,49137])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=73 vec=36 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[49632,49797])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=73 vec=36 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[48972,49137])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=73 vec=36 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[49632,49797])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=73 vec=36 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[48972,49137])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=73 vec=36 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[49632,49797])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=73 vec=36 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[49632,49797])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=74 vec=188 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[50292,50457])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=74 vec=188 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[49632,49797])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=74 vec=188 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[50292,50457])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=74 vec=188 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[49632,49797])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=74 vec=188 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[50292,50457])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=74 vec=188 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[49632,49797])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=74 vec=188 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[50292,50457])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=74 vec=188 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[49632,49797])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=74 vec=188 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[50292,50457])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=74 vec=188 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[50292,50457])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=75 vec=16 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[50952,51117])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=75 vec=16 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[50292,50457])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=75 vec=16 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[50952,51117])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=75 vec=16 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[50292,50457])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=75 vec=16 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[50952,51117])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=75 vec=16 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[50292,50457])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=75 vec=16 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[50952,51117])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=75 vec=16 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[50292,50457])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=75 vec=16 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[50952,51117])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=75 vec=16 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[50952,51117])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=76 vec=292 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[51612,51777])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=76 vec=292 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[50952,51117])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=76 vec=292 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[51612,51777])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=76 vec=292 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[50952,51117])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=76 vec=292 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[51612,51777])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=76 vec=292 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[50952,51117])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=76 vec=292 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[51612,51777])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=76 vec=292 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[50952,51117])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=76 vec=292 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[51612,51777])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=76 vec=292 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[51612,51777])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=77 vec=100 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[52272,52437])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=77 vec=100 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[51612,51777])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=77 vec=100 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[52272,52437])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=77 vec=100 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[51612,51777])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=77 vec=100 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[52272,52437])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=77 vec=100 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[51612,51777])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=77 vec=100 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[52272,52437])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=77 vec=100 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[51612,51777])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=77 vec=100 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[52272,52437])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=77 vec=100 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[52272,52437])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=78 vec=295 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[52932,53097])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=78 vec=295 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[52272,52437])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=78 vec=295 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[52932,53097])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=78 vec=295 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[52272,52437])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=78 vec=295 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[52932,53097])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=78 vec=295 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[52272,52437])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=78 vec=295 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[52932,53097])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=78 vec=295 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[52272,52437])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=78 vec=295 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[52932,53097])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=78 vec=295 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[52932,53097])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=79 vec=17 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[53592,53757])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=79 vec=17 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[52932,53097])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=79 vec=17 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[53592,53757])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=79 vec=17 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[52932,53097])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=79 vec=17 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[53592,53757])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=79 vec=17 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[52932,53097])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=79 vec=17 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[53592,53757])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=79 vec=17 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[52932,53097])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=79 vec=17 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[53592,53757])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=79 vec=17 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[53592,53757])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=80 vec=62 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[54252,54417])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=80 vec=62 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[53592,53757])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=80 vec=62 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[54252,54417])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=80 vec=62 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[53592,53757])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=80 vec=62 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[54252,54417])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=80 vec=62 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[53592,53757])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=80 vec=62 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[54252,54417])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=80 vec=62 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[53592,53757])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=80 vec=62 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[54252,54417])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=80 vec=62 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[54252,54417])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=81 vec=153 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[54912,55077])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=81 vec=153 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[54252,54417])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=81 vec=153 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[54912,55077])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=81 vec=153 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[54252,54417])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=81 vec=153 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[54912,55077])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=81 vec=153 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[54252,54417])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=81 vec=153 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[54912,55077])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=81 vec=153 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[54252,54417])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=81 vec=153 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[54912,55077])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=81 vec=153 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[54912,55077])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=82 vec=403 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[55572,55737])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=82 vec=403 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[54912,55077])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=82 vec=403 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[55572,55737])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=82 vec=403 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[54912,55077])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=82 vec=403 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[55572,55737])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=82 vec=403 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[54912,55077])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=82 vec=403 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[55572,55737])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=82 vec=403 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[54912,55077])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=82 vec=403 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[55572,55737])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=82 vec=403 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[55572,55737])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=83 vec=410 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[56232,56397])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=83 vec=410 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[55572,55737])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=83 vec=410 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[56232,56397])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=83 vec=410 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[55572,55737])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=83 vec=410 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[56232,56397])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=83 vec=410 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[55572,55737])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=83 vec=410 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[56232,56397])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=83 vec=410 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[55572,55737])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=83 vec=410 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[56232,56397])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=83 vec=410 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[56232,56397])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=84 vec=484 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[56892,57057])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=84 vec=484 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[56232,56397])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=84 vec=484 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[56892,57057])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=84 vec=484 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[56232,56397])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=84 vec=484 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[56892,57057])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=84 vec=484 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[56232,56397])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=84 vec=484 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[56892,57057])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=84 vec=484 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[56232,56397])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=84 vec=484 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[56892,57057])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=84 vec=484 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[56892,57057])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=85 vec=387 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[57552,57717])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=85 vec=387 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[56892,57057])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=85 vec=387 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[57552,57717])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=85 vec=387 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[56892,57057])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=85 vec=387 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[57552,57717])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=85 vec=387 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[56892,57057])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=85 vec=387 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[57552,57717])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=85 vec=387 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[56892,57057])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=85 vec=387 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[57552,57717])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=85 vec=387 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[57552,57717])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=86 vec=8 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[58212,58377])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=86 vec=8 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[57552,57717])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=86 vec=8 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[58212,58377])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=86 vec=8 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[57552,57717])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=86 vec=8 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[58212,58377])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=86 vec=8 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[57552,57717])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=86 vec=8 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[58212,58377])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=86 vec=8 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[57552,57717])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=86 vec=8 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[58212,58377])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=86 vec=8 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[58212,58377])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=87 vec=444 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[58872,59037])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=87 vec=444 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[58212,58377])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=87 vec=444 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[58872,59037])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=87 vec=444 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[58212,58377])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=87 vec=444 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[58872,59037])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=87 vec=444 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[58212,58377])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=87 vec=444 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[58872,59037])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=87 vec=444 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[58212,58377])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=87 vec=444 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[58872,59037])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=87 vec=444 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[58872,59037])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=88 vec=397 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[59532,59697])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=88 vec=397 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[58872,59037])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=88 vec=397 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[59532,59697])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=88 vec=397 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[58872,59037])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=88 vec=397 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[59532,59697])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=88 vec=397 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[58872,59037])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=88 vec=397 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[59532,59697])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=88 vec=397 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[58872,59037])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=88 vec=397 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[59532,59697])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=88 vec=397 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[59532,59697])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=89 vec=491 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[60192,60357])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=89 vec=491 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[59532,59697])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=89 vec=491 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[60192,60357])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=89 vec=491 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[59532,59697])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=89 vec=491 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[60192,60357])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=89 vec=491 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[59532,59697])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=89 vec=491 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[60192,60357])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=89 vec=491 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[59532,59697])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=89 vec=491 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[60192,60357])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=89 vec=491 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[60192,60357])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=90 vec=221 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[60852,61017])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=90 vec=221 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[60192,60357])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=90 vec=221 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[60852,61017])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=90 vec=221 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[60192,60357])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=90 vec=221 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[60852,61017])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=90 vec=221 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[60192,60357])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=90 vec=221 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[60852,61017])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=90 vec=221 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[60192,60357])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=90 vec=221 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[60852,61017])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=90 vec=221 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[60852,61017])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=91 vec=12 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[61512,61677])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=91 vec=12 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[60852,61017])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=91 vec=12 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[61512,61677])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=91 vec=12 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[60852,61017])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=91 vec=12 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[61512,61677])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=91 vec=12 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[60852,61017])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=91 vec=12 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[61512,61677])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=91 vec=12 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[60852,61017])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=91 vec=12 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[61512,61677])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=91 vec=12 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[61512,61677])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=92 vec=212 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[62172,62337])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=92 vec=212 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[61512,61677])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=92 vec=212 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[62172,62337])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=92 vec=212 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[61512,61677])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=92 vec=212 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[62172,62337])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=92 vec=212 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[61512,61677])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=92 vec=212 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[62172,62337])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=92 vec=212 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[61512,61677])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=92 vec=212 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[62172,62337])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=92 vec=212 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[62172,62337])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=93 vec=241 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[62832,62997])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=93 vec=241 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[62172,62337])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=93 vec=241 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[62832,62997])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=93 vec=241 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[62172,62337])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=93 vec=241 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[62832,62997])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=93 vec=241 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[62172,62337])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=93 vec=241 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[62832,62997])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=93 vec=241 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[62172,62337])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=93 vec=241 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[62832,62997])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=93 vec=241 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[62832,62997])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=94 vec=106 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[63492,63657])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=94 vec=106 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[62832,62997])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=94 vec=106 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[63492,63657])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=94 vec=106 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[62832,62997])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=94 vec=106 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[63492,63657])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=94 vec=106 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[62832,62997])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=94 vec=106 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[63492,63657])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=94 vec=106 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[62832,62997])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=94 vec=106 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[63492,63657])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=94 vec=106 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[63492,63657])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=95 vec=260 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[64152,64317])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=95 vec=260 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[63492,63657])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=95 vec=260 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[64152,64317])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=95 vec=260 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[63492,63657])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=95 vec=260 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[64152,64317])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=95 vec=260 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[63492,63657])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=95 vec=260 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[64152,64317])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=95 vec=260 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[63492,63657])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=95 vec=260 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[64152,64317])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=95 vec=260 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[64152,64317])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=96 vec=337 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[64812,64977])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=96 vec=337 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[64152,64317])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=96 vec=337 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[64812,64977])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=96 vec=337 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[64152,64317])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=96 vec=337 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[64812,64977])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=96 vec=337 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[64152,64317])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=96 vec=337 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[64812,64977])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=96 vec=337 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[64152,64317])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=96 vec=337 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[64812,64977])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=96 vec=337 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[64812,64977])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=97 vec=320 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[65472,65637])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=97 vec=320 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[64812,64977])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=97 vec=320 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[65472,65637])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=97 vec=320 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[64812,64977])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=97 vec=320 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[65472,65637])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=97 vec=320 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[64812,64977])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=97 vec=320 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[65472,65637])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=97 vec=320 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[64812,64977])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=97 vec=320 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[65472,65637])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=97 vec=320 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[65472,65637])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=98 vec=477 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[66132,66297])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=98 vec=477 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[65472,65637])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=98 vec=477 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[66132,66297])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=98 vec=477 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[65472,65637])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=98 vec=477 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[66132,66297])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=98 vec=477 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[65472,65637])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=98 vec=477 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[66132,66297])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=98 vec=477 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[65472,65637])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=98 vec=477 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[66132,66297])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=98 vec=477 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[66132,66297])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=99 vec=152 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[66792,66957])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=99 vec=152 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[66132,66297])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=99 vec=152 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[66792,66957])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=99 vec=152 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[66132,66297])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=99 vec=152 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[66792,66957])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=99 vec=152 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[66132,66297])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=99 vec=152 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[66792,66957])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=99 vec=152 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[66132,66297])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=99 vec=152 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[66792,66957])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=99 vec=152 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[66792,66957])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=100 vec=9 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[67452,67617])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=100 vec=9 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[66792,66957])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=100 vec=9 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[67452,67617])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=100 vec=9 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[66792,66957])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=100 vec=9 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[67452,67617])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=100 vec=9 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[66792,66957])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=100 vec=9 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[67452,67617])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=100 vec=9 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[66792,66957])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=100 vec=9 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[67452,67617])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=100 vec=9 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[67452,67617])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=101 vec=98 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[68112,68277])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=101 vec=98 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[67452,67617])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=101 vec=98 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[68112,68277])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=101 vec=98 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[67452,67617])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=101 vec=98 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[68112,68277])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=101 vec=98 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[67452,67617])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=101 vec=98 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[68112,68277])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=101 vec=98 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[67452,67617])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=101 vec=98 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[68112,68277])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=101 vec=98 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[68112,68277])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=102 vec=467 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[68772,68937])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=102 vec=467 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[68112,68277])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=102 vec=467 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[68772,68937])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=102 vec=467 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[68112,68277])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=102 vec=467 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[68772,68937])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=102 vec=467 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[68112,68277])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=102 vec=467 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[68772,68937])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=102 vec=467 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[68112,68277])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=102 vec=467 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[68772,68937])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=102 vec=467 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[68772,68937])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=103 vec=20 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[69432,69597])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=103 vec=20 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[68772,68937])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=103 vec=20 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[69432,69597])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=103 vec=20 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[68772,68937])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=103 vec=20 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[69432,69597])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=103 vec=20 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[68772,68937])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=103 vec=20 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[69432,69597])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=103 vec=20 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[68772,68937])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=103 vec=20 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[69432,69597])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=103 vec=20 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[69432,69597])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=104 vec=461 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[70092,70257])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=104 vec=461 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[69432,69597])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=104 vec=461 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[70092,70257])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=104 vec=461 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[69432,69597])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=104 vec=461 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[70092,70257])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=104 vec=461 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[69432,69597])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=104 vec=461 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[70092,70257])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=104 vec=461 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[69432,69597])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=104 vec=461 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[70092,70257])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=104 vec=461 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[70092,70257])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=105 vec=193 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[70752,70917])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=105 vec=193 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[70092,70257])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=105 vec=193 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[70752,70917])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=105 vec=193 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[70092,70257])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=105 vec=193 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[70752,70917])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=105 vec=193 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[70092,70257])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=105 vec=193 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[70752,70917])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=105 vec=193 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[70092,70257])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=105 vec=193 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[70752,70917])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=105 vec=193 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[70752,70917])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=106 vec=31 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[71412,71577])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=106 vec=31 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[70752,70917])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=106 vec=31 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[71412,71577])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=106 vec=31 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[70752,70917])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=106 vec=31 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[71412,71577])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=106 vec=31 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[70752,70917])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=106 vec=31 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[71412,71577])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=106 vec=31 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[70752,70917])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=106 vec=31 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[71412,71577])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=106 vec=31 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[71412,71577])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=107 vec=107 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[72072,72237])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=107 vec=107 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[71412,71577])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=107 vec=107 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[72072,72237])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=107 vec=107 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[71412,71577])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=107 vec=107 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[72072,72237])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=107 vec=107 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[71412,71577])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=107 vec=107 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[72072,72237])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=107 vec=107 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[71412,71577])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=107 vec=107 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[72072,72237])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=107 vec=107 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[72072,72237])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=108 vec=486 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[72732,72897])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=108 vec=486 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[72072,72237])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=108 vec=486 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[72732,72897])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=108 vec=486 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[72072,72237])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=108 vec=486 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[72732,72897])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=108 vec=486 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[72072,72237])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=108 vec=486 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[72732,72897])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=108 vec=486 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[72072,72237])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=108 vec=486 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[72732,72897])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=108 vec=486 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[72732,72897])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=109 vec=454 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[73392,73557])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=109 vec=454 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[72732,72897])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=109 vec=454 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[73392,73557])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=109 vec=454 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[72732,72897])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=109 vec=454 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[73392,73557])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=109 vec=454 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[72732,72897])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=109 vec=454 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[73392,73557])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=109 vec=454 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[72732,72897])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=109 vec=454 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[73392,73557])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=109 vec=454 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[73392,73557])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=110 vec=155 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[74052,74217])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=110 vec=155 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[73392,73557])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=110 vec=155 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[74052,74217])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=110 vec=155 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[73392,73557])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=110 vec=155 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[74052,74217])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=110 vec=155 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[73392,73557])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=110 vec=155 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[74052,74217])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=110 vec=155 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[73392,73557])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=110 vec=155 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[74052,74217])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=110 vec=155 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[74052,74217])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=111 vec=502 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[74712,74877])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=111 vec=502 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[74052,74217])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=111 vec=502 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[74712,74877])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=111 vec=502 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[74052,74217])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=111 vec=502 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[74712,74877])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=111 vec=502 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[74052,74217])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=111 vec=502 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[74712,74877])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=111 vec=502 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[74052,74217])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=111 vec=502 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[74712,74877])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=111 vec=502 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[74712,74877])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=112 vec=400 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[75372,75537])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=112 vec=400 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[74712,74877])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=112 vec=400 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[75372,75537])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=112 vec=400 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[74712,74877])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=112 vec=400 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[75372,75537])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=112 vec=400 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[74712,74877])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=112 vec=400 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[75372,75537])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=112 vec=400 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[74712,74877])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=112 vec=400 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[75372,75537])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=112 vec=400 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[75372,75537])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=113 vec=357 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[76032,76197])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=113 vec=357 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[75372,75537])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=113 vec=357 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[76032,76197])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=113 vec=357 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[75372,75537])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=113 vec=357 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[76032,76197])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=113 vec=357 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[75372,75537])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=113 vec=357 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[76032,76197])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=113 vec=357 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[75372,75537])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=113 vec=357 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[76032,76197])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=113 vec=357 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[76032,76197])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=114 vec=505 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[76692,76857])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=114 vec=505 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[76032,76197])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=114 vec=505 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[76692,76857])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=114 vec=505 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[76032,76197])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=114 vec=505 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[76692,76857])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=114 vec=505 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[76032,76197])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=114 vec=505 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[76692,76857])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=114 vec=505 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[76032,76197])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=114 vec=505 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[76692,76857])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=114 vec=505 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[76692,76857])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=115 vec=148 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[77352,77517])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=115 vec=148 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[76692,76857])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=115 vec=148 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[77352,77517])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=115 vec=148 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[76692,76857])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=115 vec=148 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[77352,77517])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=115 vec=148 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[76692,76857])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=115 vec=148 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[77352,77517])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=115 vec=148 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[76692,76857])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=115 vec=148 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[77352,77517])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=115 vec=148 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[77352,77517])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=116 vec=271 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[78012,78177])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=116 vec=271 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[77352,77517])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=116 vec=271 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[78012,78177])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=116 vec=271 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[77352,77517])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=116 vec=271 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[78012,78177])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=116 vec=271 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[77352,77517])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=116 vec=271 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[78012,78177])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=116 vec=271 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[77352,77517])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=116 vec=271 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[78012,78177])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=116 vec=271 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[78012,78177])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=117 vec=30 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[78672,78837])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=117 vec=30 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[78012,78177])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=117 vec=30 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[78672,78837])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=117 vec=30 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[78012,78177])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=117 vec=30 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[78672,78837])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=117 vec=30 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[78012,78177])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=117 vec=30 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[78672,78837])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=117 vec=30 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[78012,78177])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=117 vec=30 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[78672,78837])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=117 vec=30 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[78672,78837])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=118 vec=160 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[79332,79497])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=118 vec=160 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[78672,78837])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=118 vec=160 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[79332,79497])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=118 vec=160 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[78672,78837])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=118 vec=160 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[79332,79497])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=118 vec=160 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[78672,78837])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=118 vec=160 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[79332,79497])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=118 vec=160 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[78672,78837])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=118 vec=160 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[79332,79497])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=118 vec=160 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[79332,79497])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=119 vec=339 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[79992,80157])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=119 vec=339 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[79332,79497])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=119 vec=339 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[79992,80157])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=119 vec=339 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[79332,79497])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=119 vec=339 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[79992,80157])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=119 vec=339 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[79332,79497])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=119 vec=339 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[79992,80157])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=119 vec=339 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[79332,79497])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=119 vec=339 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[79992,80157])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=119 vec=339 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[79992,80157])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=120 vec=414 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[80652,80817])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=120 vec=414 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[79992,80157])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=120 vec=414 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[80652,80817])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=120 vec=414 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[79992,80157])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=120 vec=414 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[80652,80817])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=120 vec=414 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[79992,80157])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=120 vec=414 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[80652,80817])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=120 vec=414 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[79992,80157])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=120 vec=414 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[80652,80817])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=120 vec=414 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[80652,80817])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=121 vec=353 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[81312,81477])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=121 vec=353 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[80652,80817])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=121 vec=353 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[81312,81477])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=121 vec=353 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[80652,80817])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=121 vec=353 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[81312,81477])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=121 vec=353 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[80652,80817])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=121 vec=353 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[81312,81477])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=121 vec=353 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[80652,80817])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=121 vec=353 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[81312,81477])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=121 vec=353 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[81312,81477])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=122 vec=175 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[81972,82137])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=122 vec=175 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[81312,81477])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=122 vec=175 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[81972,82137])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=122 vec=175 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[81312,81477])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=122 vec=175 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[81972,82137])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=122 vec=175 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[81312,81477])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=122 vec=175 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[81972,82137])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=122 vec=175 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[81312,81477])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=122 vec=175 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[81972,82137])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=122 vec=175 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[81972,82137])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=123 vec=367 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[82632,82797])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=123 vec=367 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[81972,82137])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=123 vec=367 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[82632,82797])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=123 vec=367 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[81972,82137])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=123 vec=367 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[82632,82797])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=123 vec=367 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[81972,82137])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=123 vec=367 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[82632,82797])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=123 vec=367 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[81972,82137])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=123 vec=367 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[82632,82797])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=123 vec=367 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[82632,82797])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=124 vec=180 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[83292,83457])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=124 vec=180 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[82632,82797])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=124 vec=180 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[83292,83457])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=124 vec=180 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[82632,82797])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=124 vec=180 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[83292,83457])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=124 vec=180 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[82632,82797])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=124 vec=180 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[83292,83457])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=124 vec=180 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[82632,82797])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=124 vec=180 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[83292,83457])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=124 vec=180 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[83292,83457])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=125 vec=441 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[83952,84117])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=125 vec=441 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[83292,83457])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=125 vec=441 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[83952,84117])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=125 vec=441 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[83292,83457])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=125 vec=441 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[83952,84117])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=125 vec=441 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[83292,83457])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=125 vec=441 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[83952,84117])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=125 vec=441 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[83292,83457])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=125 vec=441 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[83952,84117])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=125 vec=441 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[83952,84117])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=126 vec=377 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[84612,84777])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=126 vec=377 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[83952,84117])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=126 vec=377 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[84612,84777])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=126 vec=377 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[83952,84117])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=126 vec=377 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[84612,84777])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=126 vec=377 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[83952,84117])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=126 vec=377 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[84612,84777])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=126 vec=377 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[83952,84117])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=126 vec=377 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[84612,84777])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=126 vec=377 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[84612,84777])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=127 vec=298 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[85272,85437])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=127 vec=298 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[84612,84777])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=127 vec=298 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[85272,85437])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=127 vec=298 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[84612,84777])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=127 vec=298 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[85272,85437])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=127 vec=298 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[84612,84777])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=127 vec=298 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[85272,85437])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=127 vec=298 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[84612,84777])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=127 vec=298 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[85272,85437])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=127 vec=298 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[85272,85437])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=128 vec=74 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[85932,86097])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=128 vec=74 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[85272,85437])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=128 vec=74 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[85932,86097])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=128 vec=74 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[85272,85437])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=128 vec=74 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[85932,86097])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=128 vec=74 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[85272,85437])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=128 vec=74 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[85932,86097])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=128 vec=74 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[85272,85437])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=128 vec=74 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[85932,86097])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T660_c0 k=128 vec=74 reg c4 expected=0 measured=$&m"
end
echo "CHKVEC k=128 vec=74 done"
echo "FUNC_RESULT confirm_T660_c0 checks=$&nchk failures=$&nfail registered_failures=$&nfreg core_window_failures=$&nfcore"

.endc
.end
