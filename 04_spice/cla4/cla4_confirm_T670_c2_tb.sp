* cla4_confirm_T670_c2_tb.sp - Step 4F registered CLA, all 512 inputs, T = 670 ps (Bhargav 2025102032)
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

VCLK clk 0 PULSE(0 {supply} 3.100000e-10 5.000e-11 5.000e-11 2.850000e-10 6.700000e-10)

VA0 a0 0 PWL(0.000000n {supply} 2.085000n {supply} 2.135000n 0 4.765000n 0 4.815000n {supply} 6.105000n {supply} 6.155000n 0 6.775000n 0 6.825000n {supply} 7.445000n {supply} 7.495000n 0 8.785000n 0 8.835000n {supply} 10.125000n {supply} 10.175000n 0 10.795000n 0 10.845000n {supply} 12.805000n {supply} 12.855000n 0 13.475000n 0 13.525000n {supply} 14.145000n {supply} 14.195000n 0 16.155000n 0 16.205000n {supply} 18.165000n {supply} 18.215000n 0 18.835000n 0 18.885000n {supply} 20.175000n {supply} 20.225000n 0 20.845000n 0 20.895000n {supply} 21.515000n {supply} 21.565000n 0 22.185000n 0 22.235000n {supply} 23.525000n {supply} 23.575000n 0 24.865000n 0 24.915000n {supply} 26.875000n {supply} 26.925000n 0 27.545000n 0 27.595000n {supply} 28.885000n {supply} 28.935000n 0 29.555000n 0 29.605000n {supply} 32.905000n {supply} 32.955000n 0 34.245000n 0 34.295000n {supply} 34.915000n {supply} 34.965000n 0 35.585000n 0 35.635000n {supply} 36.255000n {supply} 36.305000n 0 36.925000n 0 36.975000n {supply} 37.595000n {supply} 37.645000n 0 38.935000n 0 38.985000n {supply} 40.945000n {supply} 40.995000n 0 42.285000n 0 42.335000n {supply} 43.625000n {supply} 43.675000n 0 44.295000n 0 44.345000n {supply} 44.965000n {supply} 45.015000n 0 45.635000n 0 45.685000n {supply} 46.305000n {supply} 46.355000n 0 46.975000n 0 47.025000n {supply} 48.315000n {supply} 48.365000n 0 48.985000n 0 49.035000n {supply} 53.675000n {supply} 53.725000n 0 54.345000n 0 54.395000n {supply} 55.015000n {supply} 55.065000n 0 55.685000n 0 55.735000n {supply} 57.025000n {supply} 57.075000n 0 57.695000n 0 57.745000n {supply} 58.365000n {supply} 58.415000n 0 59.035000n 0 59.085000n {supply} 59.705000n {supply} 59.755000n 0 63.725000n 0 63.775000n {supply} 65.065000n {supply} 65.115000n 0 65.735000n 0 65.785000n {supply} 66.405000n {supply} 66.455000n 0 67.075000n 0 67.125000n {supply} 67.745000n {supply} 67.795000n 0 69.755000n 0 69.805000n {supply} 70.425000n {supply} 70.475000n 0 71.095000n 0 71.145000n {supply} 71.765000n {supply} 71.815000n 0 72.435000n 0 72.485000n {supply} 73.775000n {supply} 73.825000n 0 76.455000n 0 76.505000n {supply} 77.795000n {supply} 77.845000n 0 78.465000n 0 78.515000n {supply} 79.805000n {supply} 79.855000n 0 81.145000n 0 81.195000n {supply} 81.815000n {supply} 81.865000n 0 83.155000n 0 83.205000n {supply} 85.165000n {supply} 85.215000n 0 85.835000n 0 85.885000n {supply})
VA1 a1 0 PWL(0.000000n {supply} 1.415000n {supply} 1.465000n 0 2.755000n 0 2.805000n {supply} 3.425000n {supply} 3.475000n 0 6.105000n 0 6.155000n {supply} 6.775000n {supply} 6.825000n 0 8.115000n 0 8.165000n {supply} 9.455000n {supply} 9.505000n 0 10.125000n 0 10.175000n {supply} 10.795000n {supply} 10.845000n 0 12.135000n 0 12.185000n {supply} 14.815000n {supply} 14.865000n 0 15.485000n 0 15.535000n {supply} 17.495000n {supply} 17.545000n 0 18.165000n 0 18.215000n {supply} 18.835000n {supply} 18.885000n 0 19.505000n 0 19.555000n {supply} 21.515000n {supply} 21.565000n 0 23.525000n 0 23.575000n {supply} 25.535000n {supply} 25.585000n 0 26.875000n 0 26.925000n {supply} 27.545000n {supply} 27.595000n 0 28.885000n 0 28.935000n {supply} 30.225000n {supply} 30.275000n 0 32.905000n 0 32.955000n {supply} 35.585000n {supply} 35.635000n 0 37.595000n 0 37.645000n {supply} 38.265000n {supply} 38.315000n 0 38.935000n 0 38.985000n {supply} 39.605000n {supply} 39.655000n 0 40.275000n 0 40.325000n {supply} 41.615000n {supply} 41.665000n 0 44.295000n 0 44.345000n {supply} 44.965000n {supply} 45.015000n 0 46.975000n 0 47.025000n {supply} 48.315000n {supply} 48.365000n 0 50.325000n 0 50.375000n {supply} 50.995000n {supply} 51.045000n 0 52.335000n 0 52.385000n {supply} 53.005000n {supply} 53.055000n 0 53.675000n 0 53.725000n {supply} 55.015000n {supply} 55.065000n 0 55.685000n 0 55.735000n {supply} 56.355000n {supply} 56.405000n 0 57.025000n 0 57.075000n {supply} 58.365000n {supply} 58.415000n 0 59.035000n 0 59.085000n {supply} 59.705000n {supply} 59.755000n 0 60.375000n 0 60.425000n {supply} 61.045000n {supply} 61.095000n 0 63.055000n 0 63.105000n {supply} 65.735000n {supply} 65.785000n 0 67.075000n 0 67.125000n {supply} 69.085000n {supply} 69.135000n 0 71.095000n 0 71.145000n {supply} 73.105000n {supply} 73.155000n 0 73.775000n 0 73.825000n {supply} 75.115000n {supply} 75.165000n 0 79.135000n 0 79.185000n {supply} 81.145000n {supply} 81.195000n 0 81.815000n 0 81.865000n {supply} 82.485000n {supply} 82.535000n 0 84.495000n 0 84.545000n {supply} 85.835000n {supply} 85.885000n 0)
VA2 a2 0 PWL(0.000000n {supply} 0.745000n {supply} 0.795000n 0 1.415000n 0 1.465000n {supply} 2.755000n {supply} 2.805000n 0 3.425000n 0 3.475000n {supply} 4.095000n {supply} 4.145000n 0 4.765000n 0 4.815000n {supply} 5.435000n {supply} 5.485000n 0 8.785000n 0 8.835000n {supply} 10.125000n {supply} 10.175000n 0 11.465000n 0 11.515000n {supply} 12.135000n {supply} 12.185000n 0 12.805000n 0 12.855000n {supply} 13.475000n {supply} 13.525000n 0 15.485000n 0 15.535000n {supply} 16.825000n {supply} 16.875000n 0 20.175000n 0 20.225000n {supply} 20.845000n {supply} 20.895000n 0 24.865000n 0 24.915000n {supply} 26.875000n {supply} 26.925000n 0 28.885000n 0 28.935000n {supply} 29.555000n {supply} 29.605000n 0 30.895000n 0 30.945000n {supply} 31.565000n {supply} 31.615000n 0 32.905000n 0 32.955000n {supply} 36.255000n {supply} 36.305000n 0 38.265000n 0 38.315000n {supply} 40.945000n {supply} 40.995000n 0 41.615000n 0 41.665000n {supply} 42.285000n {supply} 42.335000n 0 42.955000n 0 43.005000n {supply} 43.625000n {supply} 43.675000n 0 45.635000n 0 45.685000n {supply} 46.975000n {supply} 47.025000n 0 47.645000n 0 47.695000n {supply} 48.315000n {supply} 48.365000n 0 48.985000n 0 49.035000n {supply} 50.325000n {supply} 50.375000n 0 52.335000n 0 52.385000n {supply} 57.025000n {supply} 57.075000n 0 58.365000n 0 58.415000n {supply} 61.045000n {supply} 61.095000n 0 61.715000n 0 61.765000n {supply} 62.385000n {supply} 62.435000n 0 63.725000n 0 63.775000n {supply} 65.065000n {supply} 65.115000n 0 65.735000n 0 65.785000n {supply} 67.745000n {supply} 67.795000n 0 68.415000n 0 68.465000n {supply} 71.095000n {supply} 71.145000n 0 71.765000n 0 71.815000n {supply} 73.105000n {supply} 73.155000n 0 74.445000n 0 74.495000n {supply} 75.115000n {supply} 75.165000n 0 76.455000n 0 76.505000n {supply} 77.125000n {supply} 77.175000n 0 78.465000n 0 78.515000n {supply} 79.135000n {supply} 79.185000n 0 83.825000n 0 83.875000n {supply} 85.165000n {supply} 85.215000n 0)
VA3 a3 0 PWL(0.000000n 0 1.415000n 0 1.465000n {supply} 4.095000n {supply} 4.145000n 0 4.765000n 0 4.815000n {supply} 5.435000n {supply} 5.485000n 0 7.445000n 0 7.495000n {supply} 8.115000n {supply} 8.165000n 0 8.785000n 0 8.835000n {supply} 10.125000n {supply} 10.175000n 0 12.135000n 0 12.185000n {supply} 12.805000n {supply} 12.855000n 0 13.475000n 0 13.525000n {supply} 14.145000n {supply} 14.195000n 0 14.815000n 0 14.865000n {supply} 15.485000n {supply} 15.535000n 0 16.155000n 0 16.205000n {supply} 17.495000n {supply} 17.545000n 0 18.835000n 0 18.885000n {supply} 19.505000n {supply} 19.555000n 0 20.845000n 0 20.895000n {supply} 21.515000n {supply} 21.565000n 0 22.185000n 0 22.235000n {supply} 22.855000n {supply} 22.905000n 0 25.535000n 0 25.585000n {supply} 28.885000n {supply} 28.935000n 0 30.895000n 0 30.945000n {supply} 31.565000n {supply} 31.615000n 0 32.235000n 0 32.285000n {supply} 34.245000n {supply} 34.295000n 0 34.915000n 0 34.965000n {supply} 35.585000n {supply} 35.635000n 0 36.925000n 0 36.975000n {supply} 37.595000n {supply} 37.645000n 0 38.265000n 0 38.315000n {supply} 38.935000n {supply} 38.985000n 0 40.945000n 0 40.995000n {supply} 41.615000n {supply} 41.665000n 0 42.955000n 0 43.005000n {supply} 43.625000n {supply} 43.675000n 0 44.295000n 0 44.345000n {supply} 44.965000n {supply} 45.015000n 0 46.975000n 0 47.025000n {supply} 47.645000n {supply} 47.695000n 0 48.315000n 0 48.365000n {supply} 48.985000n {supply} 49.035000n 0 49.655000n 0 49.705000n {supply} 50.325000n {supply} 50.375000n 0 51.665000n 0 51.715000n {supply} 54.345000n {supply} 54.395000n 0 55.015000n 0 55.065000n {supply} 55.685000n {supply} 55.735000n 0 57.025000n 0 57.075000n {supply} 61.715000n {supply} 61.765000n 0 63.725000n 0 63.775000n {supply} 65.065000n {supply} 65.115000n 0 65.735000n 0 65.785000n {supply} 66.405000n {supply} 66.455000n 0 69.085000n 0 69.135000n {supply} 71.095000n {supply} 71.145000n 0 72.435000n 0 72.485000n {supply} 73.775000n {supply} 73.825000n 0 76.455000n 0 76.505000n {supply} 77.795000n {supply} 77.845000n 0 78.465000n 0 78.515000n {supply} 79.135000n {supply} 79.185000n 0 79.805000n 0 79.855000n {supply} 80.475000n {supply} 80.525000n 0 81.145000n 0 81.195000n {supply} 81.815000n {supply} 81.865000n 0 83.155000n 0 83.205000n {supply} 83.825000n {supply} 83.875000n 0 84.495000n 0 84.545000n {supply} 85.165000n {supply} 85.215000n 0 85.835000n 0 85.885000n {supply})
VB0 b0 0 PWL(0.000000n 0 0.745000n 0 0.795000n {supply} 1.415000n {supply} 1.465000n 0 2.085000n 0 2.135000n {supply} 6.105000n {supply} 6.155000n 0 6.775000n 0 6.825000n {supply} 8.785000n {supply} 8.835000n 0 10.125000n 0 10.175000n {supply} 11.465000n {supply} 11.515000n 0 14.815000n 0 14.865000n {supply} 16.825000n {supply} 16.875000n 0 17.495000n 0 17.545000n {supply} 19.505000n {supply} 19.555000n 0 20.175000n 0 20.225000n {supply} 22.855000n {supply} 22.905000n 0 23.525000n 0 23.575000n {supply} 24.195000n {supply} 24.245000n 0 24.865000n 0 24.915000n {supply} 25.535000n {supply} 25.585000n 0 26.875000n 0 26.925000n {supply} 27.545000n {supply} 27.595000n 0 29.555000n 0 29.605000n {supply} 33.575000n {supply} 33.625000n 0 34.245000n 0 34.295000n {supply} 34.915000n {supply} 34.965000n 0 37.595000n 0 37.645000n {supply} 38.265000n {supply} 38.315000n 0 38.935000n 0 38.985000n {supply} 42.285000n {supply} 42.335000n 0 42.955000n 0 43.005000n {supply} 44.965000n {supply} 45.015000n 0 46.975000n 0 47.025000n {supply} 47.645000n {supply} 47.695000n 0 48.315000n 0 48.365000n {supply} 50.325000n {supply} 50.375000n 0 51.665000n 0 51.715000n {supply} 54.345000n {supply} 54.395000n 0 55.015000n 0 55.065000n {supply} 56.355000n {supply} 56.405000n 0 57.025000n 0 57.075000n {supply} 59.705000n {supply} 59.755000n 0 63.725000n 0 63.775000n {supply} 64.395000n {supply} 64.445000n 0 67.745000n 0 67.795000n {supply} 69.755000n {supply} 69.805000n 0 71.095000n 0 71.145000n {supply} 71.765000n {supply} 71.815000n 0 74.445000n 0 74.495000n {supply} 75.115000n {supply} 75.165000n 0 75.785000n 0 75.835000n {supply} 77.125000n {supply} 77.175000n 0 77.795000n 0 77.845000n {supply} 78.465000n {supply} 78.515000n 0 79.135000n 0 79.185000n {supply} 80.475000n {supply} 80.525000n 0 81.815000n 0 81.865000n {supply} 84.495000n {supply} 84.545000n 0)
VB1 b1 0 PWL(0.000000n {supply} 0.745000n {supply} 0.795000n 0 2.085000n 0 2.135000n {supply} 2.755000n {supply} 2.805000n 0 3.425000n 0 3.475000n {supply} 4.765000n {supply} 4.815000n 0 5.435000n 0 5.485000n {supply} 6.105000n {supply} 6.155000n 0 7.445000n 0 7.495000n {supply} 8.115000n {supply} 8.165000n 0 9.455000n 0 9.505000n {supply} 10.125000n {supply} 10.175000n 0 10.795000n 0 10.845000n {supply} 12.135000n {supply} 12.185000n 0 13.475000n 0 13.525000n {supply} 14.145000n {supply} 14.195000n 0 15.485000n 0 15.535000n {supply} 18.165000n {supply} 18.215000n 0 19.505000n 0 19.555000n {supply} 20.845000n {supply} 20.895000n 0 21.515000n 0 21.565000n {supply} 22.185000n {supply} 22.235000n 0 22.855000n 0 22.905000n {supply} 23.525000n {supply} 23.575000n 0 24.195000n 0 24.245000n {supply} 24.865000n {supply} 24.915000n 0 25.535000n 0 25.585000n {supply} 26.205000n {supply} 26.255000n 0 26.875000n 0 26.925000n {supply} 29.555000n {supply} 29.605000n 0 32.235000n 0 32.285000n {supply} 32.905000n {supply} 32.955000n 0 36.255000n 0 36.305000n {supply} 36.925000n {supply} 36.975000n 0 38.935000n 0 38.985000n {supply} 44.295000n {supply} 44.345000n 0 45.635000n 0 45.685000n {supply} 46.305000n {supply} 46.355000n 0 48.315000n 0 48.365000n {supply} 50.325000n {supply} 50.375000n 0 53.005000n 0 53.055000n {supply} 54.345000n {supply} 54.395000n 0 55.685000n 0 55.735000n {supply} 56.355000n {supply} 56.405000n 0 57.695000n 0 57.745000n {supply} 58.365000n {supply} 58.415000n 0 61.045000n 0 61.095000n {supply} 61.715000n {supply} 61.765000n 0 62.385000n 0 62.435000n {supply} 63.055000n {supply} 63.105000n 0 63.725000n 0 63.775000n {supply} 64.395000n {supply} 64.445000n 0 65.065000n 0 65.115000n {supply} 65.735000n {supply} 65.785000n 0 66.405000n 0 66.455000n {supply} 67.075000n {supply} 67.125000n 0 68.415000n 0 68.465000n {supply} 69.085000n {supply} 69.135000n 0 71.095000n 0 71.145000n {supply} 72.435000n {supply} 72.485000n 0 75.785000n 0 75.835000n {supply} 76.455000n {supply} 76.505000n 0 77.125000n 0 77.175000n {supply} 77.795000n {supply} 77.845000n 0 78.465000n 0 78.515000n {supply} 79.135000n {supply} 79.185000n 0 79.805000n 0 79.855000n {supply} 81.145000n {supply} 81.195000n 0 81.815000n 0 81.865000n {supply} 83.155000n {supply} 83.205000n 0 83.825000n 0 83.875000n {supply})
VB2 b2 0 PWL(0.000000n 0 1.415000n 0 1.465000n {supply} 4.765000n {supply} 4.815000n 0 5.435000n 0 5.485000n {supply} 8.785000n {supply} 8.835000n 0 10.125000n 0 10.175000n {supply} 10.795000n {supply} 10.845000n 0 11.465000n 0 11.515000n {supply} 12.805000n {supply} 12.855000n 0 14.815000n 0 14.865000n {supply} 15.485000n {supply} 15.535000n 0 20.175000n 0 20.225000n {supply} 23.525000n {supply} 23.575000n 0 24.195000n 0 24.245000n {supply} 24.865000n {supply} 24.915000n 0 25.535000n 0 25.585000n {supply} 28.215000n {supply} 28.265000n 0 28.885000n 0 28.935000n {supply} 30.225000n {supply} 30.275000n 0 32.905000n 0 32.955000n {supply} 34.915000n {supply} 34.965000n 0 36.255000n 0 36.305000n {supply} 38.265000n {supply} 38.315000n 0 38.935000n 0 38.985000n {supply} 40.945000n {supply} 40.995000n 0 42.285000n 0 42.335000n {supply} 42.955000n {supply} 43.005000n 0 43.625000n 0 43.675000n {supply} 44.295000n {supply} 44.345000n 0 44.965000n 0 45.015000n {supply} 45.635000n {supply} 45.685000n 0 46.975000n 0 47.025000n {supply} 48.985000n {supply} 49.035000n 0 52.335000n 0 52.385000n {supply} 54.345000n {supply} 54.395000n 0 56.355000n 0 56.405000n {supply} 57.025000n {supply} 57.075000n 0 57.695000n 0 57.745000n {supply} 59.035000n {supply} 59.085000n 0 59.705000n 0 59.755000n {supply} 61.045000n {supply} 61.095000n 0 61.715000n 0 61.765000n {supply} 62.385000n {supply} 62.435000n 0 64.395000n 0 64.445000n {supply} 65.065000n {supply} 65.115000n 0 65.735000n 0 65.785000n {supply} 69.085000n {supply} 69.135000n 0 71.095000n 0 71.145000n {supply} 71.765000n {supply} 71.815000n 0 73.105000n 0 73.155000n {supply} 73.775000n {supply} 73.825000n 0 74.445000n 0 74.495000n {supply} 75.115000n {supply} 75.165000n 0 77.125000n 0 77.175000n {supply} 78.465000n {supply} 78.515000n 0 79.135000n 0 79.185000n {supply} 80.475000n {supply} 80.525000n 0 83.155000n 0 83.205000n {supply} 84.495000n {supply} 84.545000n 0 85.165000n 0 85.215000n {supply})
VB3 b3 0 PWL(0.000000n {supply} 0.745000n {supply} 0.795000n 0 3.425000n 0 3.475000n {supply} 5.435000n {supply} 5.485000n 0 6.775000n 0 6.825000n {supply} 9.455000n {supply} 9.505000n 0 10.125000n 0 10.175000n {supply} 10.795000n {supply} 10.845000n 0 12.135000n 0 12.185000n {supply} 12.805000n {supply} 12.855000n 0 13.475000n 0 13.525000n {supply} 14.145000n {supply} 14.195000n 0 14.815000n 0 14.865000n {supply} 15.485000n {supply} 15.535000n 0 17.495000n 0 17.545000n {supply} 18.165000n {supply} 18.215000n 0 19.505000n 0 19.555000n {supply} 20.175000n {supply} 20.225000n 0 21.515000n 0 21.565000n {supply} 25.535000n {supply} 25.585000n 0 26.205000n 0 26.255000n {supply} 26.875000n {supply} 26.925000n 0 27.545000n 0 27.595000n {supply} 28.215000n {supply} 28.265000n 0 28.885000n 0 28.935000n {supply} 29.555000n {supply} 29.605000n 0 30.895000n 0 30.945000n {supply} 32.235000n {supply} 32.285000n 0 32.905000n 0 32.955000n {supply} 34.245000n {supply} 34.295000n 0 35.585000n 0 35.635000n {supply} 36.255000n {supply} 36.305000n 0 36.925000n 0 36.975000n {supply} 37.595000n {supply} 37.645000n 0 39.605000n 0 39.655000n {supply} 40.275000n {supply} 40.325000n 0 42.285000n 0 42.335000n {supply} 43.625000n {supply} 43.675000n 0 44.965000n 0 45.015000n {supply} 45.635000n {supply} 45.685000n 0 46.305000n 0 46.355000n {supply} 47.645000n {supply} 47.695000n 0 50.995000n 0 51.045000n {supply} 51.665000n {supply} 51.715000n 0 52.335000n 0 52.385000n {supply} 55.685000n {supply} 55.735000n 0 56.355000n 0 56.405000n {supply} 57.025000n {supply} 57.075000n 0 57.695000n 0 57.745000n {supply} 58.365000n {supply} 58.415000n 0 59.705000n 0 59.755000n {supply} 60.375000n {supply} 60.425000n 0 62.385000n 0 62.435000n {supply} 63.055000n {supply} 63.105000n 0 64.395000n 0 64.445000n {supply} 65.065000n {supply} 65.115000n 0 67.075000n 0 67.125000n {supply} 67.745000n {supply} 67.795000n 0 70.425000n 0 70.475000n {supply} 71.095000n {supply} 71.145000n 0 72.435000n 0 72.485000n {supply} 73.105000n {supply} 73.155000n 0 73.775000n 0 73.825000n {supply} 74.445000n {supply} 74.495000n 0 78.465000n 0 78.515000n {supply} 81.145000n {supply} 81.195000n 0 81.815000n 0 81.865000n {supply} 82.485000n {supply} 82.535000n 0 83.825000n 0 83.875000n {supply} 84.495000n {supply} 84.545000n 0 85.835000n 0 85.885000n {supply})
VCIN cin 0 PWL(0.000000n {supply} 3.425000n {supply} 3.475000n 0 5.435000n 0 5.485000n {supply} 6.105000n {supply} 6.155000n 0 6.775000n 0 6.825000n {supply} 7.445000n {supply} 7.495000n 0 8.115000n 0 8.165000n {supply} 8.785000n {supply} 8.835000n 0 10.795000n 0 10.845000n {supply} 11.465000n {supply} 11.515000n 0 12.135000n 0 12.185000n {supply} 13.475000n {supply} 13.525000n 0 14.145000n 0 14.195000n {supply} 16.825000n {supply} 16.875000n 0 17.495000n 0 17.545000n {supply} 18.835000n {supply} 18.885000n 0 20.175000n 0 20.225000n {supply} 26.205000n {supply} 26.255000n 0 28.215000n 0 28.265000n {supply} 28.885000n {supply} 28.935000n 0 30.225000n 0 30.275000n {supply} 34.245000n {supply} 34.295000n 0 35.585000n 0 35.635000n {supply} 39.605000n {supply} 39.655000n 0 42.955000n 0 43.005000n {supply} 44.295000n {supply} 44.345000n 0 46.975000n 0 47.025000n {supply} 48.315000n {supply} 48.365000n 0 48.985000n 0 49.035000n {supply} 49.655000n {supply} 49.705000n 0 51.665000n 0 51.715000n {supply} 52.335000n {supply} 52.385000n 0 53.005000n 0 53.055000n {supply} 54.345000n {supply} 54.395000n 0 55.685000n 0 55.735000n {supply} 56.355000n {supply} 56.405000n 0 57.695000n 0 57.745000n {supply} 60.375000n {supply} 60.425000n 0 61.715000n 0 61.765000n {supply} 63.055000n {supply} 63.105000n 0 65.065000n 0 65.115000n {supply} 65.735000n {supply} 65.785000n 0 66.405000n 0 66.455000n {supply} 67.075000n {supply} 67.125000n 0 70.425000n 0 70.475000n {supply} 73.105000n {supply} 73.155000n 0 73.775000n 0 73.825000n {supply} 75.115000n {supply} 75.165000n 0 75.785000n 0 75.835000n {supply} 78.465000n {supply} 78.515000n 0 80.475000n 0 80.525000n {supply} 82.485000n {supply} 82.535000n 0 83.825000n 0 83.875000n {supply} 84.495000n {supply} 84.545000n 0 85.165000n 0 85.215000n {supply})

XDUT a0 a1 a2 a3 b0 b1 b2 b3 cin clk q0 q1 q2 q3 qc vddi vddc vddo 0 cla4_reg
* revised F3: handout 20λ/10λ inverter on each registered Sum Q; FO1 measurement load on Cout Q
XLS0 q0 l0 vddl 0 inv
XLS1 q1 l1 vddl 0 inv
XLS2 q2 l2 vddl 0 inv
XLS3 q3 l3 vddl 0 inv
XLCO qc lc vddl 0 inv

.save v(clk) v(xdut.qa0) v(xdut.qa1) v(xdut.qa2) v(xdut.qa3) v(xdut.qb0) v(xdut.qb1) v(xdut.qb2) v(xdut.qb3) v(xdut.qcin) v(xdut.s0) v(xdut.s1) v(xdut.s2) v(xdut.s3) v(xdut.c4) v(q0) v(q1) v(q2) v(q3) v(qc) i(vddi) i(vddc) i(vddo) i(vddl)
.tran 1e-12 87.4350n
.control
run
set curplottitle="Bhargav-2025102032-Step4F-confirm_T670_c2"
* (no raw file for confirmation runs)
linearize
let nfail = 0
let nchk = 0
let nfreg = 0
let nfcore = 0
let m = mean(v(xdut.s0)[1474,1642])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=1 vec=275 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[2144,2311])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=1 vec=275 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[1474,1642])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=1 vec=275 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[2144,2311])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=1 vec=275 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[1474,1642])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=1 vec=275 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[2144,2311])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=1 vec=275 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[1474,1642])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=1 vec=275 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[2144,2311])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=1 vec=275 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[1474,1642])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=1 vec=275 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[2144,2311])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=1 vec=275 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[2144,2311])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=2 vec=333 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[2814,2981])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=2 vec=333 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[2144,2311])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=2 vec=333 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[2814,2981])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=2 vec=333 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[2144,2311])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=2 vec=333 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[2814,2981])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=2 vec=333 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[2144,2311])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=2 vec=333 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[2814,2981])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=2 vec=333 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[2144,2311])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=2 vec=333 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[2814,2981])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=2 vec=333 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[2814,2982])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=3 vec=380 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[3484,3652])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=3 vec=380 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[2814,2982])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=3 vec=380 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[3484,3652])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=3 vec=380 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[2814,2982])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=3 vec=380 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[3484,3652])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=3 vec=380 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[2814,2982])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=3 vec=380 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[3484,3652])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=3 vec=380 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[2814,2982])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=3 vec=380 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[3484,3652])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=3 vec=380 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[3484,3651])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=4 vec=346 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[4154,4321])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=4 vec=346 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[3484,3651])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=4 vec=346 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[4154,4321])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=4 vec=346 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[3484,3651])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=4 vec=346 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[4154,4321])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=4 vec=346 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[3484,3651])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=4 vec=346 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[4154,4321])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=4 vec=346 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[3484,3651])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=4 vec=346 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[4154,4321])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=4 vec=346 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[4154,4322])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=5 vec=252 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[4824,4992])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=5 vec=252 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[4154,4322])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=5 vec=252 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[4824,4992])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=5 vec=252 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[4154,4322])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=5 vec=252 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[4824,4992])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=5 vec=252 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[4154,4322])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=5 vec=252 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[4824,4992])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=5 vec=252 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[4154,4322])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=5 vec=252 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[4824,4992])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=5 vec=252 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[4824,4992])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=6 vec=240 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[5494,5661])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=6 vec=240 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[4824,4992])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=6 vec=240 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[5494,5661])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=6 vec=240 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[4824,4992])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=6 vec=240 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[5494,5661])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=6 vec=240 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[4824,4992])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=6 vec=240 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[5494,5661])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=6 vec=240 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[4824,4992])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=6 vec=240 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[5494,5661])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=6 vec=240 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[5494,5662])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=7 vec=157 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[6164,6332])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=7 vec=157 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[5494,5662])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=7 vec=157 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[6164,6332])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=7 vec=157 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[5494,5662])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=7 vec=157 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[6164,6332])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=7 vec=157 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[5494,5662])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=7 vec=157 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[6164,6332])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=7 vec=157 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[5494,5662])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=7 vec=157 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[6164,6332])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=7 vec=157 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[6164,6332])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=8 vec=369 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[6834,7001])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=8 vec=369 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[6164,6332])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=8 vec=369 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[6834,7001])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=8 vec=369 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[6164,6332])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=8 vec=369 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[6834,7001])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=8 vec=369 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[6164,6332])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=8 vec=369 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[6834,7001])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=8 vec=369 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[6164,6332])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=8 vec=369 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[6834,7001])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=8 vec=369 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[6834,7002])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=9 vec=66 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[7504,7672])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=9 vec=66 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[6834,7002])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=9 vec=66 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[7504,7672])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=9 vec=66 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[6834,7002])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=9 vec=66 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[7504,7672])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=9 vec=66 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[6834,7002])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=9 vec=66 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[7504,7672])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=9 vec=66 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[6834,7002])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=9 vec=66 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[7504,7672])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=9 vec=66 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[7504,7672])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=10 vec=465 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[8174,8342])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=10 vec=465 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[7504,7672])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=10 vec=465 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[8174,8342])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=10 vec=465 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[7504,7672])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=10 vec=465 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[8174,8342])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=10 vec=465 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[7504,7672])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=10 vec=465 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[8174,8342])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=10 vec=465 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[7504,7672])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=10 vec=465 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[8174,8342])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=10 vec=465 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[8174,8342])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=11 vec=248 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[8844,9012])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=11 vec=248 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[8174,8342])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=11 vec=248 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[8844,9012])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=11 vec=248 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[8174,8342])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=11 vec=248 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[8844,9012])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=11 vec=248 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[8174,8342])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=11 vec=248 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[8844,9012])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=11 vec=248 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[8174,8342])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=11 vec=248 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[8844,9012])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=11 vec=248 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[8844,9012])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=12 vec=466 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[9514,9682])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=12 vec=466 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[8844,9012])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=12 vec=466 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[9514,9682])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=12 vec=466 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[8844,9012])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=12 vec=466 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[9514,9682])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=12 vec=466 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[8844,9012])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=12 vec=466 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[9514,9682])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=12 vec=466 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[8844,9012])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=12 vec=466 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[9514,9682])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=12 vec=466 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[9514,9682])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=13 vec=143 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[10184,10352])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=13 vec=143 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[9514,9682])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=13 vec=143 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[10184,10352])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=13 vec=143 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[9514,9682])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=13 vec=143 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[10184,10352])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=13 vec=143 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[9514,9682])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=13 vec=143 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[10184,10352])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=13 vec=143 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[9514,9682])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=13 vec=143 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[10184,10352])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=13 vec=143 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[10184,10352])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=14 vec=45 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[10854,11022])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=14 vec=45 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[10184,10352])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=14 vec=45 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[10854,11022])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=14 vec=45 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[10184,10352])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=14 vec=45 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[10854,11022])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=14 vec=45 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[10184,10352])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=14 vec=45 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[10854,11022])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=14 vec=45 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[10184,10352])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=14 vec=45 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[10854,11022])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=14 vec=45 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[10854,11021])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=15 vec=210 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[11524,11692])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=15 vec=210 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[10854,11021])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=15 vec=210 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[11524,11692])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=15 vec=210 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[10854,11021])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=15 vec=210 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[11524,11692])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=15 vec=210 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[10854,11021])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=15 vec=210 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[11524,11692])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=15 vec=210 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[10854,11021])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=15 vec=210 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[11524,11692])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=15 vec=210 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[11524,11692])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=16 vec=305 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[12194,12362])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=16 vec=305 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[11524,11692])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=16 vec=305 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[12194,12362])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=16 vec=305 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[11524,11692])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=16 vec=305 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[12194,12362])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=16 vec=305 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[11524,11692])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=16 vec=305 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[12194,12362])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=16 vec=305 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[11524,11692])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=16 vec=305 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[12194,12362])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=16 vec=305 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[12194,12362])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=17 vec=101 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[12864,13032])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=17 vec=101 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[12194,12362])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=17 vec=101 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[12864,13032])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=17 vec=101 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[12194,12362])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=17 vec=101 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[12864,13032])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=17 vec=101 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[12194,12362])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=17 vec=101 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[12864,13032])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=17 vec=101 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[12194,12362])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=17 vec=101 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[12864,13032])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=17 vec=101 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[12864,13032])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=18 vec=459 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[13534,13702])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=18 vec=459 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[12864,13032])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=18 vec=459 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[13534,13702])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=18 vec=459 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[12864,13032])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=18 vec=459 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[13534,13702])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=18 vec=459 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[12864,13032])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=18 vec=459 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[13534,13702])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=18 vec=459 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[12864,13032])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=18 vec=459 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[13534,13702])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=18 vec=459 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[13534,13701])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=19 vec=262 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[14204,14372])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=19 vec=262 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[13534,13701])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=19 vec=262 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[14204,14372])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=19 vec=262 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[13534,13701])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=19 vec=262 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[14204,14372])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=19 vec=262 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[13534,13701])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=19 vec=262 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[14204,14372])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=19 vec=262 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[13534,13701])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=19 vec=262 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[14204,14372])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=19 vec=262 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[14204,14372])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=20 vec=171 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[14874,15042])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=20 vec=171 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[14204,14372])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=20 vec=171 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[14874,15042])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=20 vec=171 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[14204,14372])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=20 vec=171 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[14874,15042])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=20 vec=171 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[14204,14372])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=20 vec=171 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[14874,15042])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=20 vec=171 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[14204,14372])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=20 vec=171 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[14874,15042])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=20 vec=171 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[14874,15041])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=21 vec=258 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[15544,15711])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=21 vec=258 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[14874,15041])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=21 vec=258 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[15544,15711])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=21 vec=258 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[14874,15041])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=21 vec=258 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[15544,15711])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=21 vec=258 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[14874,15041])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=21 vec=258 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[15544,15711])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=21 vec=258 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[14874,15041])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=21 vec=258 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[15544,15711])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=21 vec=258 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[15544,15711])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=22 vec=472 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[16214,16382])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=22 vec=472 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[15544,15711])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=22 vec=472 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[16214,16382])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=22 vec=472 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[15544,15711])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=22 vec=472 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[16214,16382])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=22 vec=472 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[15544,15711])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=22 vec=472 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[16214,16382])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=22 vec=472 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[15544,15711])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=22 vec=472 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[16214,16382])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=22 vec=472 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[16214,16381])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=23 vec=310 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[16884,17052])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=23 vec=310 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[16214,16381])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=23 vec=310 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[16884,17052])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=23 vec=310 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[16214,16381])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=23 vec=310 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[16884,17052])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=23 vec=310 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[16214,16381])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=23 vec=310 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[16884,17052])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=23 vec=310 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[16214,16381])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=23 vec=310 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[16884,17052])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=23 vec=310 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[16884,17052])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=24 vec=319 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[17554,17722])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=24 vec=319 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[16884,17052])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=24 vec=319 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[17554,17722])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=24 vec=319 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[16884,17052])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=24 vec=319 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[17554,17722])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=24 vec=319 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[16884,17052])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=24 vec=319 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[17554,17722])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=24 vec=319 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[16884,17052])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=24 vec=319 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[17554,17722])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=24 vec=319 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[17554,17721])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=25 vec=43 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[18224,18392])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=25 vec=43 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[17554,17721])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=25 vec=43 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[18224,18392])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=25 vec=43 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[17554,17721])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=25 vec=43 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[18224,18392])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=25 vec=43 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[17554,17721])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=25 vec=43 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[18224,18392])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=25 vec=43 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[17554,17721])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=25 vec=43 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[18224,18392])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=25 vec=43 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[18224,18391])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=26 vec=433 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[18894,19062])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=26 vec=433 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[18224,18391])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=26 vec=433 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[18894,19062])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=26 vec=433 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[18224,18391])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=26 vec=433 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[18894,19062])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=26 vec=433 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[18224,18391])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=26 vec=433 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[18894,19062])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=26 vec=433 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[18224,18391])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=26 vec=433 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[18894,19062])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=26 vec=433 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[18894,19062])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=27 vec=274 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[19564,19732])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=27 vec=274 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[18894,19062])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=27 vec=274 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[19564,19732])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=27 vec=274 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[18894,19062])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=27 vec=274 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[19564,19732])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=27 vec=274 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[18894,19062])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=27 vec=274 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[19564,19732])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=27 vec=274 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[18894,19062])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=27 vec=274 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[19564,19732])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=27 vec=274 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[19564,19731])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=28 vec=25 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[20234,20402])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=28 vec=25 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[19564,19731])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=28 vec=25 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[20234,20402])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=28 vec=25 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[19564,19731])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=28 vec=25 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[20234,20402])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=28 vec=25 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[19564,19731])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=28 vec=25 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[20234,20402])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=28 vec=25 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[19564,19731])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=28 vec=25 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[20234,20402])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=28 vec=25 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[20234,20401])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=29 vec=163 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[20904,21072])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=29 vec=163 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[20234,20401])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=29 vec=163 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[20904,21072])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=29 vec=163 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[20234,20401])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=29 vec=163 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[20904,21072])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=29 vec=163 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[20234,20401])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=29 vec=163 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[20904,21072])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=29 vec=163 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[20234,20401])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=29 vec=163 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[20904,21072])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=29 vec=163 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[20904,21072])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=30 vec=374 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[21574,21742])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=30 vec=374 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[20904,21072])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=30 vec=374 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[21574,21742])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=30 vec=374 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[20904,21072])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=30 vec=374 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[21574,21742])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=30 vec=374 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[20904,21072])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=30 vec=374 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[21574,21742])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=30 vec=374 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[20904,21072])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=30 vec=374 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[21574,21742])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=30 vec=374 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[21574,21741])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=31 vec=347 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[22244,22412])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=31 vec=347 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[21574,21741])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=31 vec=347 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[22244,22412])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=31 vec=347 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[21574,21741])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=31 vec=347 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[22244,22412])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=31 vec=347 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[21574,21741])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=31 vec=347 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[22244,22412])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=31 vec=347 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[21574,21741])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=31 vec=347 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[22244,22412])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=31 vec=347 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[22244,22412])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=32 vec=496 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[22914,23082])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=32 vec=496 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[22244,22412])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=32 vec=496 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[22914,23082])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=32 vec=496 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[22244,22412])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=32 vec=496 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[22914,23082])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=32 vec=496 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[22244,22412])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=32 vec=496 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[22914,23082])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=32 vec=496 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[22244,22412])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=32 vec=496 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[22914,23082])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=32 vec=496 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[22914,23081])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=33 vec=473 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[23584,23752])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=33 vec=473 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[22914,23081])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=33 vec=473 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[23584,23752])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=33 vec=473 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[22914,23081])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=33 vec=473 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[23584,23752])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=33 vec=473 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[22914,23081])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=33 vec=473 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[23584,23752])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=33 vec=473 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[22914,23081])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=33 vec=473 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[23584,23752])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=33 vec=473 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[23584,23751])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=34 vec=481 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[24254,24422])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=34 vec=481 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[23584,23751])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=34 vec=481 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[24254,24422])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=34 vec=481 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[23584,23751])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=34 vec=481 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[24254,24422])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=34 vec=481 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[23584,23751])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=34 vec=481 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[24254,24422])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=34 vec=481 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[23584,23751])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=34 vec=481 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[24254,24422])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=34 vec=481 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[24254,24422])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=35 vec=402 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[24924,25092])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=35 vec=402 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[24254,24422])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=35 vec=402 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[24924,25092])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=35 vec=402 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[24254,24422])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=35 vec=402 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[24924,25092])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=35 vec=402 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[24254,24422])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=35 vec=402 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[24924,25092])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=35 vec=402 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[24254,24422])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=35 vec=402 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[24924,25092])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=35 vec=402 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[24924,25091])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=36 vec=482 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[25594,25762])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=36 vec=482 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[24924,25091])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=36 vec=482 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[25594,25762])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=36 vec=482 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[24924,25091])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=36 vec=482 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[25594,25762])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=36 vec=482 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[24924,25091])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=36 vec=482 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[25594,25762])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=36 vec=482 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[24924,25091])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=36 vec=482 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[25594,25762])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=36 vec=482 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[25594,25761])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=37 vec=407 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[26264,26431])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=37 vec=407 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[25594,25761])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=37 vec=407 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[26264,26431])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=37 vec=407 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[25594,25761])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=37 vec=407 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[26264,26431])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=37 vec=407 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[25594,25761])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=37 vec=407 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[26264,26431])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=37 vec=407 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[25594,25761])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=37 vec=407 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[26264,26431])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=37 vec=407 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[26264,26431])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=38 vec=365 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[26934,27102])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=38 vec=365 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[26264,26431])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=38 vec=365 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[26934,27102])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=38 vec=365 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[26264,26431])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=38 vec=365 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[26934,27102])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=38 vec=365 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[26264,26431])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=38 vec=365 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[26934,27102])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=38 vec=365 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[26264,26431])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=38 vec=365 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[26934,27102])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=38 vec=365 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[26934,27101])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=39 vec=205 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[27604,27772])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=39 vec=205 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[26934,27101])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=39 vec=205 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[27604,27772])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=39 vec=205 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[26934,27101])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=39 vec=205 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[27604,27772])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=39 vec=205 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[26934,27101])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=39 vec=205 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[27604,27772])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=39 vec=205 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[26934,27101])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=39 vec=205 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[27604,27772])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=39 vec=205 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[27604,27772])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=40 vec=122 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[28274,28442])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=40 vec=122 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[27604,27772])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=40 vec=122 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[28274,28442])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=40 vec=122 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[27604,27772])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=40 vec=122 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[28274,28442])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=40 vec=122 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[27604,27772])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=40 vec=122 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[28274,28442])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=40 vec=122 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[27604,27772])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=40 vec=122 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[28274,28442])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=40 vec=122 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[28274,28441])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=41 vec=233 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[28944,29112])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=41 vec=233 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[28274,28441])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=41 vec=233 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[28944,29112])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=41 vec=233 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[28274,28441])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=41 vec=233 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[28944,29112])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=41 vec=233 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[28274,28441])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=41 vec=233 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[28944,29112])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=41 vec=233 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[28274,28441])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=41 vec=233 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[28944,29112])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=41 vec=233 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[28944,29111])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=42 vec=297 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[29614,29782])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=42 vec=297 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[28944,29111])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=42 vec=297 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[29614,29782])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=42 vec=297 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[28944,29111])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=42 vec=297 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[29614,29782])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=42 vec=297 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[28944,29111])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=42 vec=297 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[29614,29782])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=42 vec=297 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[28944,29111])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=42 vec=297 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[29614,29782])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=42 vec=297 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[29614,29782])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=43 vec=230 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[30284,30452])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=43 vec=230 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[29614,29782])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=43 vec=230 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[30284,30452])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=43 vec=230 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[29614,29782])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=43 vec=230 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[30284,30452])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=43 vec=230 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[29614,29782])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=43 vec=230 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[30284,30452])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=43 vec=230 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[29614,29782])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=43 vec=230 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[30284,30452])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=43 vec=230 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[30284,30452])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=44 vec=83 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[30954,31122])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=44 vec=83 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[30284,30452])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=44 vec=83 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[30954,31122])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=44 vec=83 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[30284,30452])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=44 vec=83 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[30954,31122])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=44 vec=83 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[30284,30452])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=44 vec=83 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[30954,31122])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=44 vec=83 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[30284,30452])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=44 vec=83 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[30954,31122])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=44 vec=83 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[30954,31122])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=45 vec=273 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[31624,31791])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=45 vec=273 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[30954,31122])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=45 vec=273 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[31624,31791])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=45 vec=273 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[30954,31122])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=45 vec=273 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[31624,31791])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=45 vec=273 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[30954,31122])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=45 vec=273 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[31624,31791])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=45 vec=273 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[30954,31122])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=45 vec=273 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[31624,31791])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=45 vec=273 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[31624,31791])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=46 vec=413 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[32294,32461])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=46 vec=413 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[31624,31791])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=46 vec=413 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[32294,32461])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=46 vec=413 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[31624,31791])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=46 vec=413 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[32294,32461])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=46 vec=413 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[31624,31791])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=46 vec=413 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[32294,32461])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=46 vec=413 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[31624,31791])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=46 vec=413 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[32294,32461])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=46 vec=413 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[32294,32462])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=47 vec=401 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[32964,33132])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=47 vec=401 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[32294,32462])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=47 vec=401 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[32964,33132])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=47 vec=401 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[32294,32462])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=47 vec=401 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[32964,33132])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=47 vec=401 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[32294,32462])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=47 vec=401 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[32964,33132])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=47 vec=401 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[32294,32462])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=47 vec=401 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[32964,33132])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=47 vec=401 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[32964,33132])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=48 vec=313 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[33634,33802])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=48 vec=313 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[32964,33132])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=48 vec=313 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[33634,33802])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=48 vec=313 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[32964,33132])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=48 vec=313 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[33634,33802])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=48 vec=313 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[32964,33132])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=48 vec=313 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[33634,33802])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=48 vec=313 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[32964,33132])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=48 vec=313 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[33634,33802])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=48 vec=313 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[33634,33802])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=49 vec=478 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[34304,34472])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=49 vec=478 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[33634,33802])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=49 vec=478 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[34304,34472])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=49 vec=478 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[33634,33802])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=49 vec=478 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[34304,34472])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=49 vec=478 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[33634,33802])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=49 vec=478 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[34304,34472])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=49 vec=478 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[33634,33802])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=49 vec=478 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[34304,34472])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=49 vec=478 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[34304,34472])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=50 vec=462 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[34974,35142])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=50 vec=462 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[34304,34472])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=50 vec=462 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[34974,35142])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=50 vec=462 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[34304,34472])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=50 vec=462 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[34974,35142])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=50 vec=462 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[34304,34472])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=50 vec=462 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[34974,35142])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=50 vec=462 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[34304,34472])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=50 vec=462 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[34974,35142])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=50 vec=462 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[34974,35142])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=51 vec=87 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[35644,35812])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=51 vec=87 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[34974,35142])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=51 vec=87 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[35644,35812])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=51 vec=87 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[34974,35142])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=51 vec=87 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[35644,35812])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=51 vec=87 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[34974,35142])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=51 vec=87 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[35644,35812])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=51 vec=87 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[34974,35142])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=51 vec=87 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[35644,35812])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=51 vec=87 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[35644,35812])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=52 vec=14 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[36314,36482])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=52 vec=14 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[35644,35812])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=52 vec=14 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[36314,36482])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=52 vec=14 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[35644,35812])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=52 vec=14 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[36314,36482])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=52 vec=14 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[35644,35812])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=52 vec=14 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[36314,36482])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=52 vec=14 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[35644,35812])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=52 vec=14 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[36314,36482])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=52 vec=14 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[36314,36482])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=53 vec=389 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[36984,37152])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=53 vec=389 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[36314,36482])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=53 vec=389 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[36984,37152])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=53 vec=389 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[36314,36482])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=53 vec=389 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[36984,37152])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=53 vec=389 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[36314,36482])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=53 vec=389 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[36984,37152])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=53 vec=389 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[36314,36482])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=53 vec=389 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[36984,37152])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=53 vec=389 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[36984,37152])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=54 vec=352 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[37654,37822])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=54 vec=352 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[36984,37152])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=54 vec=352 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[37654,37822])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=54 vec=352 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[36984,37152])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=54 vec=352 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[37654,37822])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=54 vec=352 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[36984,37152])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=54 vec=352 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[37654,37822])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=54 vec=352 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[36984,37152])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=54 vec=352 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[37654,37822])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=54 vec=352 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[37654,37822])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=55 vec=457 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[38324,38492])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=55 vec=457 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[37654,37822])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=55 vec=457 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[38324,38492])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=55 vec=457 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[37654,37822])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=55 vec=457 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[38324,38492])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=55 vec=457 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[37654,37822])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=55 vec=457 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[38324,38492])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=55 vec=457 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[37654,37822])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=55 vec=457 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[38324,38492])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=55 vec=457 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[38324,38492])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=56 vec=338 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[38994,39162])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=56 vec=338 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[38324,38492])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=56 vec=338 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[38994,39162])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=56 vec=338 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[38324,38492])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=56 vec=338 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[38994,39162])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=56 vec=338 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[38324,38492])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=56 vec=338 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[38994,39162])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=56 vec=338 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[38324,38492])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=56 vec=338 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[38994,39162])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=56 vec=338 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[38994,39162])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=57 vec=268 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[39664,39831])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=57 vec=268 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[38994,39162])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=57 vec=268 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[39664,39831])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=57 vec=268 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[38994,39162])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=57 vec=268 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[39664,39831])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=57 vec=268 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[38994,39162])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=57 vec=268 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[39664,39831])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=57 vec=268 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[38994,39162])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=57 vec=268 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[39664,39831])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=57 vec=268 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[39664,39832])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=58 vec=375 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[40334,40502])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=58 vec=375 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[39664,39832])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=58 vec=375 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[40334,40502])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=58 vec=375 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[39664,39832])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=58 vec=375 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[40334,40502])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=58 vec=375 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[39664,39832])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=58 vec=375 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[40334,40502])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=58 vec=375 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[39664,39832])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=58 vec=375 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[40334,40502])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=58 vec=375 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[40334,40502])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=59 vec=245 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[41004,41172])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=59 vec=245 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[40334,40502])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=59 vec=245 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[41004,41172])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=59 vec=245 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[40334,40502])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=59 vec=245 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[41004,41172])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=59 vec=245 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[40334,40502])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=59 vec=245 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[41004,41172])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=59 vec=245 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[40334,40502])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=59 vec=245 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[41004,41172])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=59 vec=245 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[41004,41172])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=60 vec=119 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[41674,41842])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=60 vec=119 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[41004,41172])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=60 vec=119 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[41674,41842])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=60 vec=119 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[41004,41172])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=60 vec=119 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[41674,41842])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=60 vec=119 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[41004,41172])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=60 vec=119 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[41674,41842])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=60 vec=119 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[41004,41172])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=60 vec=119 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[41674,41842])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=60 vec=119 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[41674,41842])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=61 vec=58 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[42344,42512])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=61 vec=58 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[41674,41842])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=61 vec=58 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[42344,42512])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=61 vec=58 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[41674,41842])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=61 vec=58 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[42344,42512])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=61 vec=58 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[41674,41842])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=61 vec=58 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[42344,42512])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=61 vec=58 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[41674,41842])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=61 vec=58 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[42344,42512])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=61 vec=58 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[42344,42512])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=62 vec=52 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[43014,43181])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=62 vec=52 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[42344,42512])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=62 vec=52 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[43014,43181])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=62 vec=52 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[42344,42512])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=62 vec=52 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[43014,43181])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=62 vec=52 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[42344,42512])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=62 vec=52 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[43014,43181])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=62 vec=52 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[42344,42512])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=62 vec=52 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[43014,43181])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=62 vec=52 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[43014,43182])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=63 vec=225 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[43684,43852])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=63 vec=225 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[43014,43182])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=63 vec=225 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[43684,43852])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=63 vec=225 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[43014,43182])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=63 vec=225 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[43684,43852])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=63 vec=225 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[43014,43182])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=63 vec=225 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[43684,43852])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=63 vec=225 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[43014,43182])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=63 vec=225 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[43684,43852])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=63 vec=225 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[43684,43852])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=64 vec=445 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[44354,44522])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=64 vec=445 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[43684,43852])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=64 vec=445 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[44354,44522])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=64 vec=445 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[43684,43852])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=64 vec=445 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[44354,44522])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=64 vec=445 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[43684,43852])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=64 vec=445 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[44354,44522])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=64 vec=445 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[43684,43852])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=64 vec=445 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[44354,44522])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=64 vec=445 reg c4 expected=1 measured=$&m"
end
echo "CHKVEC k=64 vec=445 done"
let m = mean(v(xdut.s0)[44354,44522])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=65 vec=368 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[45024,45192])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=65 vec=368 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[44354,44522])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=65 vec=368 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[45024,45192])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=65 vec=368 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[44354,44522])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=65 vec=368 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[45024,45192])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=65 vec=368 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[44354,44522])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=65 vec=368 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[45024,45192])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=65 vec=368 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[44354,44522])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=65 vec=368 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[45024,45192])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=65 vec=368 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[45024,45192])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=66 vec=27 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[45694,45862])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=66 vec=27 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[45024,45192])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=66 vec=27 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[45694,45862])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=66 vec=27 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[45024,45192])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=66 vec=27 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[45694,45862])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=66 vec=27 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[45024,45192])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=66 vec=27 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[45694,45862])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=66 vec=27 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[45024,45192])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=66 vec=27 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[45694,45862])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=66 vec=27 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[45694,45862])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=67 vec=192 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[46364,46532])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=67 vec=192 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[45694,45862])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=67 vec=192 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[46364,46532])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=67 vec=192 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[45694,45862])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=67 vec=192 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[46364,46532])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=67 vec=192 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[45694,45862])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=67 vec=192 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[46364,46532])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=67 vec=192 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[45694,45862])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=67 vec=192 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[46364,46532])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=67 vec=192 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[46364,46532])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=68 vec=37 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[47034,47202])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=68 vec=37 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[46364,46532])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=68 vec=37 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[47034,47202])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=68 vec=37 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[46364,46532])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=68 vec=37 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[47034,47202])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=68 vec=37 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[46364,46532])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=68 vec=37 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[47034,47202])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=68 vec=37 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[46364,46532])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=68 vec=37 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[47034,47202])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=68 vec=37 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[47034,47202])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=69 vec=132 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[47704,47872])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=69 vec=132 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[47034,47202])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=69 vec=132 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[47704,47872])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=69 vec=132 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[47034,47202])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=69 vec=132 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[47704,47872])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=69 vec=132 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[47034,47202])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=69 vec=132 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[47704,47872])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=69 vec=132 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[47034,47202])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=69 vec=132 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[47704,47872])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=69 vec=132 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[47704,47872])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=70 vec=475 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[48374,48542])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=70 vec=475 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[47704,47872])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=70 vec=475 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[48374,48542])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=70 vec=475 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[47704,47872])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=70 vec=475 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[48374,48542])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=70 vec=475 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[47704,47872])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=70 vec=475 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[48374,48542])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=70 vec=475 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[47704,47872])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=70 vec=475 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[48374,48542])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=70 vec=475 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[48374,48542])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=71 vec=327 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[49044,49212])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=71 vec=327 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[48374,48542])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=71 vec=327 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[49044,49212])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=71 vec=327 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[48374,48542])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=71 vec=327 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[49044,49212])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=71 vec=327 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[48374,48542])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=71 vec=327 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[49044,49212])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=71 vec=327 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[48374,48542])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=71 vec=327 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[49044,49212])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=71 vec=327 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[49044,49212])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=72 vec=120 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[49714,49882])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=72 vec=120 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[49044,49212])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=72 vec=120 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[49714,49882])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=72 vec=120 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[49044,49212])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=72 vec=120 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[49714,49882])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=72 vec=120 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[49044,49212])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=72 vec=120 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[49714,49882])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=72 vec=120 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[49044,49212])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=72 vec=120 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[49714,49882])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=72 vec=120 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[49714,49882])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=73 vec=309 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[50384,50551])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=73 vec=309 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[49714,49882])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=73 vec=309 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[50384,50551])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=73 vec=309 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[49714,49882])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=73 vec=309 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[50384,50551])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=73 vec=309 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[49714,49882])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=73 vec=309 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[50384,50551])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=73 vec=309 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[49714,49882])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=73 vec=309 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[50384,50551])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=73 vec=309 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[50384,50552])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=74 vec=61 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[51054,51222])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=74 vec=61 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[50384,50552])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=74 vec=61 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[51054,51222])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=74 vec=61 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[50384,50552])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=74 vec=61 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[51054,51222])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=74 vec=61 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[50384,50552])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=74 vec=61 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[51054,51222])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=74 vec=61 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[50384,50552])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=74 vec=61 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[51054,51222])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=74 vec=61 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[51054,51222])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=75 vec=3 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[51724,51892])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=75 vec=3 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[51054,51222])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=75 vec=3 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[51724,51892])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=75 vec=3 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[51054,51222])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=75 vec=3 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[51724,51892])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=75 vec=3 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[51054,51222])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=75 vec=3 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[51724,51892])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=75 vec=3 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[51054,51222])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=75 vec=3 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[51724,51892])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=75 vec=3 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[51724,51892])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=76 vec=129 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[52394,52562])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=76 vec=129 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[51724,51892])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=76 vec=129 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[52394,52562])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=76 vec=129 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[51724,51892])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=76 vec=129 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[52394,52562])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=76 vec=129 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[51724,51892])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=76 vec=129 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[52394,52562])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=76 vec=129 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[51724,51892])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=76 vec=129 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[52394,52562])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=76 vec=129 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[52394,52562])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=77 vec=281 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[53064,53232])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=77 vec=281 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[52394,52562])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=77 vec=281 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[53064,53232])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=77 vec=281 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[52394,52562])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=77 vec=281 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[53064,53232])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=77 vec=281 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[52394,52562])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=77 vec=281 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[53064,53232])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=77 vec=281 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[52394,52562])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=77 vec=281 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[53064,53232])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=77 vec=281 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[53064,53232])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=78 vec=223 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[53734,53901])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=78 vec=223 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[53064,53232])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=78 vec=223 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[53734,53901])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=78 vec=223 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[53064,53232])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=78 vec=223 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[53734,53901])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=78 vec=223 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[53064,53232])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=78 vec=223 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[53734,53901])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=78 vec=223 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[53064,53232])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=78 vec=223 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[53734,53901])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=78 vec=223 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[53734,53902])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=79 vec=509 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[54404,54572])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=79 vec=509 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[53734,53902])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=79 vec=509 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[54404,54572])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=79 vec=509 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[53734,53902])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=79 vec=509 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[54404,54572])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=79 vec=509 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[53734,53902])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=79 vec=509 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[54404,54572])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=79 vec=509 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[53734,53902])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=79 vec=509 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[54404,54572])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=79 vec=509 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[54404,54572])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=80 vec=510 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[55074,55242])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=80 vec=510 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[54404,54572])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=80 vec=510 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[55074,55242])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=80 vec=510 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[54404,54572])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=80 vec=510 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[55074,55242])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=80 vec=510 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[54404,54572])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=80 vec=510 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[55074,55242])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=80 vec=510 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[54404,54572])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=80 vec=510 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[55074,55242])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=80 vec=510 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[55074,55242])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=81 vec=135 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[55744,55912])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=81 vec=135 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[55074,55242])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=81 vec=135 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[55744,55912])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=81 vec=135 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[55074,55242])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=81 vec=135 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[55744,55912])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=81 vec=135 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[55074,55242])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=81 vec=135 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[55744,55912])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=81 vec=135 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[55074,55242])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=81 vec=135 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[55744,55912])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=81 vec=135 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[55744,55912])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=82 vec=156 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[56414,56582])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=82 vec=156 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[55744,55912])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=82 vec=156 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[56414,56582])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=82 vec=156 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[55744,55912])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=82 vec=156 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[56414,56582])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=82 vec=156 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[55744,55912])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=82 vec=156 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[56414,56582])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=82 vec=156 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[55744,55912])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=82 vec=156 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[56414,56582])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=82 vec=156 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[56414,56582])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=83 vec=311 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[57084,57251])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=83 vec=311 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[56414,56582])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=83 vec=311 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[57084,57251])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=83 vec=311 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[56414,56582])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=83 vec=311 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[57084,57251])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=83 vec=311 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[56414,56582])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=83 vec=311 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[57084,57251])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=83 vec=311 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[56414,56582])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=83 vec=311 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[57084,57251])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=83 vec=311 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[57084,57252])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=84 vec=197 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[57754,57922])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=84 vec=197 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[57084,57252])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=84 vec=197 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[57754,57922])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=84 vec=197 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[57084,57252])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=84 vec=197 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[57754,57922])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=84 vec=197 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[57084,57252])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=84 vec=197 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[57754,57922])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=84 vec=197 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[57084,57252])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=84 vec=197 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[57754,57922])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=84 vec=197 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[57754,57922])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=85 vec=26 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[58424,58592])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=85 vec=26 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[57754,57922])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=85 vec=26 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[58424,58592])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=85 vec=26 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[57754,57922])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=85 vec=26 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[58424,58592])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=85 vec=26 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[57754,57922])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=85 vec=26 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[58424,58592])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=85 vec=26 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[57754,57922])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=85 vec=26 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[58424,58592])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=85 vec=26 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[58424,58592])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=86 vec=507 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[59094,59262])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=86 vec=507 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[58424,58592])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=86 vec=507 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[59094,59262])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=86 vec=507 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[58424,58592])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=86 vec=507 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[59094,59262])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=86 vec=507 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[58424,58592])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=86 vec=507 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[59094,59262])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=86 vec=507 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[58424,58592])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=86 vec=507 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[59094,59262])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=86 vec=507 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[59094,59262])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=87 vec=348 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[59764,59932])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=87 vec=348 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[59094,59262])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=87 vec=348 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[59764,59932])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=87 vec=348 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[59094,59262])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=87 vec=348 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[59764,59932])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=87 vec=348 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[59094,59262])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=87 vec=348 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[59764,59932])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=87 vec=348 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[59094,59262])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=87 vec=348 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[59764,59932])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=87 vec=348 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[59764,59932])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=88 vec=287 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[60434,60601])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=88 vec=287 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[59764,59932])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=88 vec=287 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[60434,60601])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=88 vec=287 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[59764,59932])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=88 vec=287 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[60434,60601])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=88 vec=287 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[59764,59932])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=88 vec=287 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[60434,60601])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=88 vec=287 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[59764,59932])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=88 vec=287 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[60434,60601])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=88 vec=287 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[60434,60602])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=89 vec=460 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[61104,61271])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=89 vec=460 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[60434,60602])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=89 vec=460 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[61104,61271])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=89 vec=460 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[60434,60602])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=89 vec=460 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[61104,61271])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=89 vec=460 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[60434,60602])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=89 vec=460 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[61104,61271])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=89 vec=460 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[60434,60602])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=89 vec=460 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[61104,61271])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=89 vec=460 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[61104,61271])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=90 vec=78 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[61774,61941])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=90 vec=78 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[61104,61271])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=90 vec=78 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[61774,61941])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=90 vec=78 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[61104,61271])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=90 vec=78 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[61774,61941])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=90 vec=78 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[61104,61271])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=90 vec=78 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[61774,61941])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=90 vec=78 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[61104,61271])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=90 vec=78 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[61774,61941])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=90 vec=78 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[61774,61942])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=91 vec=40 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[62444,62611])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=91 vec=40 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[61774,61942])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=91 vec=40 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[62444,62611])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=91 vec=40 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[61774,61942])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=91 vec=40 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[62444,62611])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=91 vec=40 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[61774,61942])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=91 vec=40 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[62444,62611])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=91 vec=40 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[61774,61942])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=91 vec=40 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[62444,62611])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=91 vec=40 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[62444,62612])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=92 vec=324 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[63114,63282])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=92 vec=324 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[62444,62612])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=92 vec=324 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[63114,63282])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=92 vec=324 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[62444,62612])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=92 vec=324 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[63114,63282])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=92 vec=324 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[62444,62612])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=92 vec=324 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[63114,63282])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=92 vec=324 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[62444,62612])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=92 vec=324 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[63114,63282])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=92 vec=324 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[63114,63282])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=93 vec=416 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[63784,63951])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=93 vec=416 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[63114,63282])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=93 vec=416 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[63784,63951])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=93 vec=416 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[63114,63282])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=93 vec=416 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[63784,63951])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=93 vec=416 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[63114,63282])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=93 vec=416 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[63784,63951])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=93 vec=416 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[63114,63282])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=93 vec=416 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[63784,63951])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=93 vec=416 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[63784,63952])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=94 vec=2 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[64454,64621])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=94 vec=2 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[63784,63952])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=94 vec=2 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[64454,64621])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=94 vec=2 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[63784,63952])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=94 vec=2 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[64454,64621])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=94 vec=2 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[63784,63952])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=94 vec=2 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[64454,64621])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=94 vec=2 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[63784,63952])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=94 vec=2 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[64454,64621])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=94 vec=2 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[64454,64621])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=95 vec=63 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[65124,65291])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=95 vec=63 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[64454,64621])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=95 vec=63 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[65124,65291])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=95 vec=63 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[64454,64621])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=95 vec=63 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[65124,65291])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=95 vec=63 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[64454,64621])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=95 vec=63 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[65124,65291])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=95 vec=63 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[64454,64621])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=95 vec=63 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[65124,65291])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=95 vec=63 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[65124,65292])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=96 vec=207 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[65794,65962])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=96 vec=207 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[65124,65292])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=96 vec=207 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[65794,65962])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=96 vec=207 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[65124,65292])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=96 vec=207 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[65794,65962])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=96 vec=207 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[65124,65292])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=96 vec=207 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[65794,65962])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=96 vec=207 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[65124,65292])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=96 vec=207 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[65794,65962])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=96 vec=207 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[65794,65962])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=97 vec=290 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[66464,66631])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=97 vec=290 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[65794,65962])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=97 vec=290 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[66464,66631])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=97 vec=290 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[65794,65962])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=97 vec=290 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[66464,66631])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=97 vec=290 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[65794,65962])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=97 vec=290 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[66464,66631])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=97 vec=290 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[65794,65962])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=97 vec=290 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[66464,66631])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=97 vec=290 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[66464,66632])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=98 vec=77 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[67134,67301])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=98 vec=77 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[66464,66632])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=98 vec=77 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[67134,67301])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=98 vec=77 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[66464,66632])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=98 vec=77 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[67134,67301])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=98 vec=77 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[66464,66632])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=98 vec=77 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[67134,67301])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=98 vec=77 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[66464,66632])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=98 vec=77 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[67134,67301])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=98 vec=77 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[67134,67302])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=99 vec=356 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[67804,67972])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=99 vec=356 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[67134,67302])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=99 vec=356 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[67804,67972])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=99 vec=356 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[67134,67302])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=99 vec=356 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[67804,67972])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=99 vec=356 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[67134,67302])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=99 vec=356 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[67804,67972])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=99 vec=356 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[67134,67302])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=99 vec=356 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[67804,67972])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=99 vec=356 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[67804,67972])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=100 vec=199 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[68474,68641])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=100 vec=199 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[67804,67972])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=100 vec=199 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[68474,68641])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=100 vec=199 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[67804,67972])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=100 vec=199 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[68474,68641])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=100 vec=199 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[67804,67972])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=100 vec=199 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[68474,68641])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=100 vec=199 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[67804,67972])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=100 vec=199 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[68474,68641])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=100 vec=199 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[68474,68642])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=101 vec=82 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[69144,69312])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=101 vec=82 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[68474,68642])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=101 vec=82 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[69144,69312])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=101 vec=82 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[68474,68642])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=101 vec=82 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[69144,69312])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=101 vec=82 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[68474,68642])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=101 vec=82 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[69144,69312])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=101 vec=82 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[68474,68642])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=101 vec=82 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[69144,69312])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=101 vec=82 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[69144,69312])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=102 vec=118 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[69814,69981])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=102 vec=118 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[69144,69312])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=102 vec=118 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[69814,69981])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=102 vec=118 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[69144,69312])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=102 vec=118 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[69814,69981])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=102 vec=118 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[69144,69312])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=102 vec=118 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[69814,69981])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=102 vec=118 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[69144,69312])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=102 vec=118 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[69814,69981])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=102 vec=118 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[69814,69982])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=103 vec=28 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[70484,70651])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=103 vec=28 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[69814,69982])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=103 vec=28 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[70484,70651])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=103 vec=28 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[69814,69982])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=103 vec=28 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[70484,70651])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=103 vec=28 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[69814,69982])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=103 vec=28 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[70484,70651])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=103 vec=28 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[69814,69982])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=103 vec=28 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[70484,70651])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=103 vec=28 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[70484,70652])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=104 vec=13 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[71154,71322])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=104 vec=13 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[70484,70652])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=104 vec=13 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[71154,71322])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=104 vec=13 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[70484,70652])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=104 vec=13 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[71154,71322])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=104 vec=13 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[70484,70652])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=104 vec=13 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[71154,71322])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=104 vec=13 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[70484,70652])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=104 vec=13 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[71154,71322])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=104 vec=13 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[71154,71322])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=105 vec=396 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[71824,71991])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=105 vec=396 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[71154,71322])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=105 vec=396 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[71824,71991])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=105 vec=396 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[71154,71322])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=105 vec=396 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[71824,71991])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=105 vec=396 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[71154,71322])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=105 vec=396 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[71824,71991])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=105 vec=396 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[71154,71322])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=105 vec=396 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[71824,71991])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=105 vec=396 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[71824,71992])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=106 vec=371 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[72494,72662])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=106 vec=371 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[71824,71992])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=106 vec=371 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[72494,72662])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=106 vec=371 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[71824,71992])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=106 vec=371 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[72494,72662])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=106 vec=371 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[71824,71992])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=106 vec=371 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[72494,72662])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=106 vec=371 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[71824,71992])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=106 vec=371 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[72494,72662])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=106 vec=371 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[72494,72662])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=107 vec=294 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[73164,73331])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=107 vec=294 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[72494,72662])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=107 vec=294 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[73164,73331])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=107 vec=294 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[72494,72662])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=107 vec=294 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[73164,73331])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=107 vec=294 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[72494,72662])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=107 vec=294 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[73164,73331])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=107 vec=294 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[72494,72662])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=107 vec=294 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[73164,73331])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=107 vec=294 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[73164,73332])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=108 vec=399 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[73834,74001])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=108 vec=399 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[73164,73332])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=108 vec=399 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[73834,74001])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=108 vec=399 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[73164,73332])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=108 vec=399 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[73834,74001])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=108 vec=399 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[73164,73332])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=108 vec=399 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[73834,74001])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=108 vec=399 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[73164,73332])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=108 vec=399 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[73834,74001])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=108 vec=399 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[73834,74002])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=109 vec=73 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[74504,74672])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=109 vec=73 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[73834,74002])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=109 vec=73 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[74504,74672])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=109 vec=73 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[73834,74002])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=109 vec=73 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[74504,74672])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=109 vec=73 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[73834,74002])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=109 vec=73 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[74504,74672])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=109 vec=73 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[73834,74002])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=109 vec=73 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[74504,74672])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=109 vec=73 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[74504,74672])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=110 vec=386 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[75174,75341])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=110 vec=386 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[74504,74672])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=110 vec=386 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[75174,75341])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=110 vec=386 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[74504,74672])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=110 vec=386 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[75174,75341])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=110 vec=386 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[74504,74672])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=110 vec=386 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[75174,75341])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=110 vec=386 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[74504,74672])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=110 vec=386 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[75174,75341])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=110 vec=386 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[75174,75342])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=111 vec=342 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[75844,76012])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=111 vec=342 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[75174,75342])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=111 vec=342 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[75844,76012])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=111 vec=342 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[75174,75342])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=111 vec=342 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[75844,76012])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=111 vec=342 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[75174,75342])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=111 vec=342 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[75844,76012])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=111 vec=342 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[75174,75342])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=111 vec=342 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[75844,76012])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=111 vec=342 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[75844,76012])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=112 vec=0 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[76514,76681])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=112 vec=0 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[75844,76012])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=112 vec=0 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[76514,76681])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=112 vec=0 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[75844,76012])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=112 vec=0 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[76514,76681])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=112 vec=0 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[75844,76012])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=112 vec=0 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[76514,76681])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=112 vec=0 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[75844,76012])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=112 vec=0 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[76514,76681])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=112 vec=0 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[76514,76682])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=113 vec=304 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[77184,77351])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=113 vec=304 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[76514,76682])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=113 vec=304 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[77184,77351])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=113 vec=304 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[76514,76682])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=113 vec=304 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[77184,77351])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=113 vec=304 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[76514,76682])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=113 vec=304 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[77184,77351])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=113 vec=304 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[76514,76682])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=113 vec=304 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[77184,77351])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=113 vec=304 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[77184,77352])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=114 vec=285 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[77854,78022])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=114 vec=285 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[77184,77352])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=114 vec=285 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[77854,78022])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=114 vec=285 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[77184,77352])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=114 vec=285 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[77854,78022])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=114 vec=285 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[77184,77352])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=114 vec=285 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[77854,78022])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=114 vec=285 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[77184,77352])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=114 vec=285 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[77854,78022])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=114 vec=285 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[77854,78022])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=115 vec=361 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[78524,78691])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=115 vec=361 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[77854,78022])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=115 vec=361 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[78524,78691])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=115 vec=361 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[77854,78022])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=115 vec=361 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[78524,78691])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=115 vec=361 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[77854,78022])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=115 vec=361 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[78524,78691])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=115 vec=361 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[77854,78022])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=115 vec=361 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[78524,78691])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=115 vec=361 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[78524,78692])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=116 vec=336 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[79194,79362])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=116 vec=336 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[78524,78692])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=116 vec=336 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[79194,79362])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=116 vec=336 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[78524,78692])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=116 vec=336 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[79194,79362])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=116 vec=336 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[78524,78692])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=116 vec=336 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[79194,79362])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=116 vec=336 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[78524,78692])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=116 vec=336 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[79194,79362])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=116 vec=336 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[79194,79362])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=117 vec=173 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[79864,80031])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=117 vec=173 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[79194,79362])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=117 vec=173 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[79864,80031])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=117 vec=173 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[79194,79362])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=117 vec=173 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[79864,80031])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=117 vec=173 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[79194,79362])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=117 vec=173 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[79864,80031])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=117 vec=173 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[79194,79362])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=117 vec=173 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[79864,80031])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=117 vec=173 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[79864,80032])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=118 vec=211 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[80534,80701])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=118 vec=211 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[79864,80032])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=118 vec=211 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[80534,80701])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=118 vec=211 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[79864,80032])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=118 vec=211 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[80534,80701])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=118 vec=211 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[79864,80032])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=118 vec=211 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[80534,80701])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=118 vec=211 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[79864,80032])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=118 vec=211 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[80534,80701])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=118 vec=211 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[80534,80702])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=119 vec=250 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[81204,81372])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=119 vec=250 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[80534,80702])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=119 vec=250 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[81204,81372])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=119 vec=250 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[80534,80702])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=119 vec=250 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[81204,81372])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=119 vec=250 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[80534,80702])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=119 vec=250 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[81204,81372])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=119 vec=250 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[80534,80702])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=119 vec=250 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[81204,81372])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=119 vec=250 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[81204,81372])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=120 vec=418 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[81874,82041])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=120 vec=418 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[81204,81372])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=120 vec=418 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[81874,82041])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=120 vec=418 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[81204,81372])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=120 vec=418 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[81874,82041])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=120 vec=418 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[81204,81372])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=120 vec=418 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[81874,82041])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=120 vec=418 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[81204,81372])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=120 vec=418 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[81874,82041])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=120 vec=418 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[81874,82042])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=121 vec=265 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[82544,82712])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=121 vec=265 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[81874,82042])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=121 vec=265 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[82544,82712])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=121 vec=265 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[81874,82042])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=121 vec=265 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[82544,82712])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=121 vec=265 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[81874,82042])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=121 vec=265 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[82544,82712])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=121 vec=265 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[81874,82042])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=121 vec=265 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[82544,82712])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=121 vec=265 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[82544,82712])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=122 vec=434 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[83214,83381])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=122 vec=434 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[82544,82712])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=122 vec=434 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[83214,83381])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=122 vec=434 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[82544,82712])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=122 vec=434 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[83214,83381])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=122 vec=434 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[82544,82712])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=122 vec=434 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[83214,83381])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=122 vec=434 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[82544,82712])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=122 vec=434 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[83214,83381])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=122 vec=434 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[83214,83382])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=123 vec=48 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[83884,84051])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=123 vec=48 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[83214,83382])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=123 vec=48 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[83884,84051])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=123 vec=48 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[83214,83382])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=123 vec=48 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[83884,84051])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=123 vec=48 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[83214,83382])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=123 vec=48 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[83884,84051])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=123 vec=48 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[83214,83382])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=123 vec=48 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[83884,84051])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=123 vec=48 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[83884,84052])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=124 vec=89 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[84554,84722])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=124 vec=89 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[83884,84052])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=124 vec=89 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[84554,84722])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=124 vec=89 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[83884,84052])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=124 vec=89 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[84554,84722])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=124 vec=89 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[83884,84052])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=124 vec=89 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[84554,84722])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=124 vec=89 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[83884,84052])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=124 vec=89 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[84554,84722])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=124 vec=89 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[84554,84722])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=125 vec=501 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[85224,85391])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=125 vec=501 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[84554,84722])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=125 vec=501 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[85224,85391])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=125 vec=501 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[84554,84722])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=125 vec=501 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[85224,85391])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=125 vec=501 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[84554,84722])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=125 vec=501 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[85224,85391])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=125 vec=501 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[84554,84722])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=125 vec=501 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[85224,85391])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=125 vec=501 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[85224,85392])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=126 vec=47 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[85894,86062])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=126 vec=47 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[85224,85392])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=126 vec=47 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[85894,86062])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=126 vec=47 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[85224,85392])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=126 vec=47 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[85894,86062])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=126 vec=47 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[85224,85392])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=126 vec=47 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[85894,86062])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=126 vec=47 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[85224,85392])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=126 vec=47 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[85894,86062])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=126 vec=47 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[85894,86062])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=127 vec=354 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[86564,86731])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=127 vec=354 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[85894,86062])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=127 vec=354 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[86564,86731])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=127 vec=354 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[85894,86062])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=127 vec=354 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[86564,86731])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=127 vec=354 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[85894,86062])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=127 vec=354 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[86564,86731])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=127 vec=354 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[85894,86062])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=127 vec=354 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[86564,86731])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=127 vec=354 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[86564,86732])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=128 vec=489 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[87234,87401])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=128 vec=489 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[86564,86732])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=128 vec=489 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[87234,87401])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=128 vec=489 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[86564,86732])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=128 vec=489 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[87234,87401])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=128 vec=489 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[86564,86732])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=128 vec=489 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[87234,87401])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=128 vec=489 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[86564,86732])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=128 vec=489 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[87234,87401])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T670_c2 k=128 vec=489 reg c4 expected=1 measured=$&m"
end
echo "CHKVEC k=128 vec=489 done"
echo "FUNC_RESULT confirm_T670_c2 checks=$&nchk failures=$&nfail registered_failures=$&nfreg core_window_failures=$&nfcore"

.endc
.end
