* cla4_confirm_T910_c0_tb.sp - Step 4F registered CLA, all 512 inputs, T = 910 ps (Bhargav 2025102032)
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

VCLK clk 0 PULSE(0 {supply} 4.300000e-10 5.000e-11 5.000e-11 4.050000e-10 9.100000e-10)

VA0 a0 0 PWL(0.000000n 0 1.895000n 0 1.945000n {supply} 2.805000n {supply} 2.855000n 0 7.355000n 0 7.405000n {supply} 8.265000n {supply} 8.315000n 0 12.815000n 0 12.865000n {supply} 13.725000n {supply} 13.775000n 0 14.635000n 0 14.685000n {supply} 15.545000n {supply} 15.595000n 0 16.455000n 0 16.505000n {supply} 17.365000n {supply} 17.415000n 0 19.185000n 0 19.235000n {supply} 20.095000n {supply} 20.145000n 0 21.005000n 0 21.055000n {supply} 21.915000n {supply} 21.965000n 0 25.555000n 0 25.605000n {supply} 30.105000n {supply} 30.155000n 0 31.015000n 0 31.065000n {supply} 31.925000n {supply} 31.975000n 0 32.835000n 0 32.885000n {supply} 33.745000n {supply} 33.795000n 0 34.655000n 0 34.705000n {supply} 36.475000n {supply} 36.525000n 0 39.205000n 0 39.255000n {supply} 40.115000n {supply} 40.165000n 0 41.025000n 0 41.075000n {supply} 41.935000n {supply} 41.985000n 0 42.845000n 0 42.895000n {supply} 44.665000n {supply} 44.715000n 0 46.485000n 0 46.535000n {supply} 47.395000n {supply} 47.445000n 0 48.305000n 0 48.355000n {supply} 49.215000n {supply} 49.265000n 0 50.125000n 0 50.175000n {supply} 51.945000n {supply} 51.995000n 0 52.855000n 0 52.905000n {supply} 55.585000n {supply} 55.635000n 0 56.495000n 0 56.545000n {supply} 58.315000n {supply} 58.365000n 0 59.225000n 0 59.275000n {supply} 61.955000n {supply} 62.005000n 0 63.775000n 0 63.825000n {supply} 64.685000n {supply} 64.735000n 0 65.595000n 0 65.645000n {supply} 66.505000n {supply} 66.555000n 0 71.055000n 0 71.105000n {supply} 72.875000n {supply} 72.925000n 0 73.785000n 0 73.835000n {supply} 75.605000n {supply} 75.655000n 0 77.425000n 0 77.475000n {supply} 78.335000n {supply} 78.385000n 0 80.155000n 0 80.205000n {supply} 82.885000n {supply} 82.935000n 0 84.705000n 0 84.755000n {supply} 85.615000n {supply} 85.665000n 0 87.435000n 0 87.485000n {supply} 88.345000n {supply} 88.395000n 0 89.255000n 0 89.305000n {supply} 90.165000n {supply} 90.215000n 0 91.075000n 0 91.125000n {supply} 91.985000n {supply} 92.035000n 0 92.895000n 0 92.945000n {supply} 93.805000n {supply} 93.855000n 0 94.715000n 0 94.765000n {supply} 98.355000n {supply} 98.405000n 0 100.175000n 0 100.225000n {supply} 101.085000n {supply} 101.135000n 0 102.905000n 0 102.955000n {supply} 104.725000n {supply} 104.775000n 0 105.635000n 0 105.685000n {supply} 106.545000n {supply} 106.595000n 0 108.365000n 0 108.415000n {supply} 109.275000n {supply} 109.325000n 0 110.185000n 0 110.235000n {supply} 112.915000n {supply} 112.965000n 0 113.825000n 0 113.875000n {supply} 115.645000n {supply} 115.695000n 0)
VA1 a1 0 PWL(0.000000n 0 2.805000n 0 2.855000n {supply} 3.715000n {supply} 3.765000n 0 5.535000n 0 5.585000n {supply} 6.445000n {supply} 6.495000n 0 7.355000n 0 7.405000n {supply} 8.265000n {supply} 8.315000n 0 9.175000n 0 9.225000n {supply} 15.545000n {supply} 15.595000n 0 16.455000n 0 16.505000n {supply} 18.275000n {supply} 18.325000n 0 19.185000n 0 19.235000n {supply} 20.095000n {supply} 20.145000n 0 21.005000n 0 21.055000n {supply} 22.825000n {supply} 22.875000n 0 23.735000n 0 23.785000n {supply} 24.645000n {supply} 24.695000n 0 26.465000n 0 26.515000n {supply} 27.375000n {supply} 27.425000n 0 28.285000n 0 28.335000n {supply} 29.195000n {supply} 29.245000n 0 31.015000n 0 31.065000n {supply} 32.835000n {supply} 32.885000n 0 36.475000n 0 36.525000n {supply} 38.295000n {supply} 38.345000n 0 39.205000n 0 39.255000n {supply} 41.935000n {supply} 41.985000n 0 42.845000n 0 42.895000n {supply} 43.755000n {supply} 43.805000n 0 45.575000n 0 45.625000n {supply} 46.485000n {supply} 46.535000n 0 49.215000n 0 49.265000n {supply} 50.125000n {supply} 50.175000n 0 51.035000n 0 51.085000n {supply} 53.765000n {supply} 53.815000n 0 54.675000n 0 54.725000n {supply} 55.585000n {supply} 55.635000n 0 57.405000n 0 57.455000n {supply} 58.315000n {supply} 58.365000n 0 59.225000n 0 59.275000n {supply} 60.135000n {supply} 60.185000n 0 63.775000n 0 63.825000n {supply} 64.685000n {supply} 64.735000n 0 65.595000n 0 65.645000n {supply} 66.505000n {supply} 66.555000n 0 71.055000n 0 71.105000n {supply} 71.965000n {supply} 72.015000n 0 72.875000n 0 72.925000n {supply} 73.785000n {supply} 73.835000n 0 74.695000n 0 74.745000n {supply} 76.515000n {supply} 76.565000n 0 77.425000n 0 77.475000n {supply} 78.335000n {supply} 78.385000n 0 81.065000n 0 81.115000n {supply} 81.975000n {supply} 82.025000n 0 85.615000n 0 85.665000n {supply} 86.525000n {supply} 86.575000n 0 91.985000n 0 92.035000n {supply} 93.805000n {supply} 93.855000n 0 96.535000n 0 96.585000n {supply} 101.995000n {supply} 102.045000n 0 105.635000n 0 105.685000n {supply} 107.455000n {supply} 107.505000n 0 108.365000n 0 108.415000n {supply} 110.185000n {supply} 110.235000n 0 111.095000n 0 111.145000n {supply} 112.915000n {supply} 112.965000n 0 115.645000n 0 115.695000n {supply})
VA2 a2 0 PWL(0.000000n 0 1.895000n 0 1.945000n {supply} 5.535000n {supply} 5.585000n 0 6.445000n 0 6.495000n {supply} 8.265000n {supply} 8.315000n 0 9.175000n 0 9.225000n {supply} 10.085000n {supply} 10.135000n 0 11.905000n 0 11.955000n {supply} 12.815000n {supply} 12.865000n 0 13.725000n 0 13.775000n {supply} 15.545000n {supply} 15.595000n 0 18.275000n 0 18.325000n {supply} 19.185000n {supply} 19.235000n 0 20.095000n 0 20.145000n {supply} 21.005000n {supply} 21.055000n 0 24.645000n 0 24.695000n {supply} 26.465000n {supply} 26.515000n 0 27.375000n 0 27.425000n {supply} 29.195000n {supply} 29.245000n 0 31.015000n 0 31.065000n {supply} 31.925000n {supply} 31.975000n 0 33.745000n 0 33.795000n {supply} 35.565000n {supply} 35.615000n 0 39.205000n 0 39.255000n {supply} 41.935000n {supply} 41.985000n 0 43.755000n 0 43.805000n {supply} 45.575000n {supply} 45.625000n 0 46.485000n 0 46.535000n {supply} 47.395000n {supply} 47.445000n 0 48.305000n 0 48.355000n {supply} 51.035000n {supply} 51.085000n 0 51.945000n 0 51.995000n {supply} 55.585000n {supply} 55.635000n 0 56.495000n 0 56.545000n {supply} 57.405000n {supply} 57.455000n 0 58.315000n 0 58.365000n {supply} 60.135000n {supply} 60.185000n 0 61.045000n 0 61.095000n {supply} 61.955000n {supply} 62.005000n 0 62.865000n 0 62.915000n {supply} 63.775000n {supply} 63.825000n 0 66.505000n 0 66.555000n {supply} 68.325000n {supply} 68.375000n 0 69.235000n 0 69.285000n {supply} 71.965000n {supply} 72.015000n 0 72.875000n 0 72.925000n {supply} 73.785000n {supply} 73.835000n 0 76.515000n 0 76.565000n {supply} 77.425000n {supply} 77.475000n 0 79.245000n 0 79.295000n {supply} 81.065000n {supply} 81.115000n 0 81.975000n 0 82.025000n {supply} 84.705000n {supply} 84.755000n 0 86.525000n 0 86.575000n {supply} 87.435000n {supply} 87.485000n 0 89.255000n 0 89.305000n {supply} 90.165000n {supply} 90.215000n 0 93.805000n 0 93.855000n {supply} 95.625000n {supply} 95.675000n 0 96.535000n 0 96.585000n {supply} 97.445000n {supply} 97.495000n 0 98.355000n 0 98.405000n {supply} 100.175000n {supply} 100.225000n 0 101.085000n 0 101.135000n {supply} 101.995000n {supply} 102.045000n 0 102.905000n 0 102.955000n {supply} 103.815000n {supply} 103.865000n 0 104.725000n 0 104.775000n {supply} 107.455000n {supply} 107.505000n 0 109.275000n 0 109.325000n {supply} 110.185000n {supply} 110.235000n 0 111.095000n 0 111.145000n {supply} 113.825000n {supply} 113.875000n 0)
VA3 a3 0 PWL(0.000000n {supply} 1.895000n {supply} 1.945000n 0 5.535000n 0 5.585000n {supply} 7.355000n {supply} 7.405000n 0 9.175000n 0 9.225000n {supply} 10.085000n {supply} 10.135000n 0 10.995000n 0 11.045000n {supply} 11.905000n {supply} 11.955000n 0 13.725000n 0 13.775000n {supply} 14.635000n {supply} 14.685000n 0 16.455000n 0 16.505000n {supply} 20.095000n {supply} 20.145000n 0 21.005000n 0 21.055000n {supply} 23.735000n {supply} 23.785000n 0 27.375000n 0 27.425000n {supply} 30.105000n {supply} 30.155000n 0 31.925000n 0 31.975000n {supply} 32.835000n {supply} 32.885000n 0 37.385000n 0 37.435000n {supply} 38.295000n {supply} 38.345000n 0 39.205000n 0 39.255000n {supply} 40.115000n {supply} 40.165000n 0 41.025000n 0 41.075000n {supply} 43.755000n {supply} 43.805000n 0 44.665000n 0 44.715000n {supply} 46.485000n {supply} 46.535000n 0 47.395000n 0 47.445000n {supply} 49.215000n {supply} 49.265000n 0 50.125000n 0 50.175000n {supply} 51.945000n {supply} 51.995000n 0 54.675000n 0 54.725000n {supply} 56.495000n {supply} 56.545000n 0 59.225000n 0 59.275000n {supply} 60.135000n {supply} 60.185000n 0 61.955000n 0 62.005000n {supply} 65.595000n {supply} 65.645000n 0 67.415000n 0 67.465000n {supply} 68.325000n {supply} 68.375000n 0 72.875000n 0 72.925000n {supply} 74.695000n {supply} 74.745000n 0 75.605000n 0 75.655000n {supply} 76.515000n {supply} 76.565000n 0 78.335000n 0 78.385000n {supply} 83.795000n {supply} 83.845000n 0 85.615000n 0 85.665000n {supply} 86.525000n {supply} 86.575000n 0 89.255000n 0 89.305000n {supply} 91.985000n {supply} 92.035000n 0 94.715000n 0 94.765000n {supply} 95.625000n {supply} 95.675000n 0 96.535000n 0 96.585000n {supply} 98.355000n {supply} 98.405000n 0 100.175000n 0 100.225000n {supply} 101.085000n {supply} 101.135000n 0 103.815000n 0 103.865000n {supply} 104.725000n {supply} 104.775000n 0 105.635000n 0 105.685000n {supply} 107.455000n {supply} 107.505000n 0 109.275000n 0 109.325000n {supply} 110.185000n {supply} 110.235000n 0 111.095000n 0 111.145000n {supply} 112.915000n {supply} 112.965000n 0 113.825000n 0 113.875000n {supply})
VB0 b0 0 PWL(0.000000n {supply} 1.895000n {supply} 1.945000n 0 5.535000n 0 5.585000n {supply} 6.445000n {supply} 6.495000n 0 7.355000n 0 7.405000n {supply} 15.545000n {supply} 15.595000n 0 17.365000n 0 17.415000n {supply} 21.005000n {supply} 21.055000n 0 23.735000n 0 23.785000n {supply} 25.555000n {supply} 25.605000n 0 26.465000n 0 26.515000n {supply} 27.375000n {supply} 27.425000n 0 31.925000n 0 31.975000n {supply} 34.655000n {supply} 34.705000n 0 39.205000n 0 39.255000n {supply} 40.115000n {supply} 40.165000n 0 43.755000n 0 43.805000n {supply} 44.665000n {supply} 44.715000n 0 47.395000n 0 47.445000n {supply} 48.305000n {supply} 48.355000n 0 49.215000n 0 49.265000n {supply} 50.125000n {supply} 50.175000n 0 51.035000n 0 51.085000n {supply} 51.945000n {supply} 51.995000n 0 53.765000n 0 53.815000n {supply} 55.585000n {supply} 55.635000n 0 60.135000n 0 60.185000n {supply} 63.775000n {supply} 63.825000n 0 64.685000n 0 64.735000n {supply} 65.595000n {supply} 65.645000n 0 67.415000n 0 67.465000n {supply} 69.235000n {supply} 69.285000n 0 71.965000n 0 72.015000n {supply} 76.515000n {supply} 76.565000n 0 79.245000n 0 79.295000n {supply} 80.155000n {supply} 80.205000n 0 81.975000n 0 82.025000n {supply} 82.885000n {supply} 82.935000n 0 83.795000n 0 83.845000n {supply} 85.615000n {supply} 85.665000n 0 87.435000n 0 87.485000n {supply} 88.345000n {supply} 88.395000n 0 89.255000n 0 89.305000n {supply} 91.075000n {supply} 91.125000n 0 92.895000n 0 92.945000n {supply} 94.715000n {supply} 94.765000n 0 96.535000n 0 96.585000n {supply} 97.445000n {supply} 97.495000n 0 100.175000n 0 100.225000n {supply} 102.905000n {supply} 102.955000n 0 103.815000n 0 103.865000n {supply} 105.635000n {supply} 105.685000n 0 106.545000n 0 106.595000n {supply} 107.455000n {supply} 107.505000n 0 108.365000n 0 108.415000n {supply} 110.185000n {supply} 110.235000n 0 112.915000n 0 112.965000n {supply} 115.645000n {supply} 115.695000n 0)
VB1 b1 0 PWL(0.000000n {supply} 1.895000n {supply} 1.945000n 0 6.445000n 0 6.495000n {supply} 8.265000n {supply} 8.315000n 0 10.085000n 0 10.135000n {supply} 10.995000n {supply} 11.045000n 0 12.815000n 0 12.865000n {supply} 14.635000n {supply} 14.685000n 0 15.545000n 0 15.595000n {supply} 20.095000n {supply} 20.145000n 0 21.005000n 0 21.055000n {supply} 22.825000n {supply} 22.875000n 0 26.465000n 0 26.515000n {supply} 27.375000n {supply} 27.425000n 0 28.285000n 0 28.335000n {supply} 31.015000n {supply} 31.065000n 0 32.835000n 0 32.885000n {supply} 34.655000n {supply} 34.705000n 0 35.565000n 0 35.615000n {supply} 36.475000n {supply} 36.525000n 0 38.295000n 0 38.345000n {supply} 40.115000n {supply} 40.165000n 0 41.935000n 0 41.985000n {supply} 42.845000n {supply} 42.895000n 0 44.665000n 0 44.715000n {supply} 47.395000n {supply} 47.445000n 0 48.305000n 0 48.355000n {supply} 49.215000n {supply} 49.265000n 0 50.125000n 0 50.175000n {supply} 53.765000n {supply} 53.815000n 0 54.675000n 0 54.725000n {supply} 55.585000n {supply} 55.635000n 0 56.495000n 0 56.545000n {supply} 63.775000n {supply} 63.825000n 0 64.685000n 0 64.735000n {supply} 65.595000n {supply} 65.645000n 0 66.505000n 0 66.555000n {supply} 68.325000n {supply} 68.375000n 0 69.235000n 0 69.285000n {supply} 71.965000n {supply} 72.015000n 0 72.875000n 0 72.925000n {supply} 73.785000n {supply} 73.835000n 0 76.515000n 0 76.565000n {supply} 77.425000n {supply} 77.475000n 0 79.245000n 0 79.295000n {supply} 80.155000n {supply} 80.205000n 0 81.065000n 0 81.115000n {supply} 81.975000n {supply} 82.025000n 0 84.705000n 0 84.755000n {supply} 86.525000n {supply} 86.575000n 0 91.985000n 0 92.035000n {supply} 92.895000n {supply} 92.945000n 0 97.445000n 0 97.495000n {supply} 99.265000n {supply} 99.315000n 0 101.085000n 0 101.135000n {supply} 101.995000n {supply} 102.045000n 0 102.905000n 0 102.955000n {supply} 104.725000n {supply} 104.775000n 0 107.455000n 0 107.505000n {supply} 108.365000n {supply} 108.415000n 0 110.185000n 0 110.235000n {supply} 116.555000n {supply} 116.605000n 0)
VB2 b2 0 PWL(0.000000n 0 1.895000n 0 1.945000n {supply} 2.805000n {supply} 2.855000n 0 3.715000n 0 3.765000n {supply} 6.445000n {supply} 6.495000n 0 8.265000n 0 8.315000n {supply} 10.995000n {supply} 11.045000n 0 11.905000n 0 11.955000n {supply} 12.815000n {supply} 12.865000n 0 13.725000n 0 13.775000n {supply} 14.635000n {supply} 14.685000n 0 15.545000n 0 15.595000n {supply} 19.185000n {supply} 19.235000n 0 20.095000n 0 20.145000n {supply} 21.005000n {supply} 21.055000n 0 26.465000n 0 26.515000n {supply} 27.375000n {supply} 27.425000n 0 28.285000n 0 28.335000n {supply} 30.105000n {supply} 30.155000n 0 31.015000n 0 31.065000n {supply} 31.925000n {supply} 31.975000n 0 33.745000n 0 33.795000n {supply} 34.655000n {supply} 34.705000n 0 35.565000n 0 35.615000n {supply} 38.295000n {supply} 38.345000n 0 39.205000n 0 39.255000n {supply} 42.845000n {supply} 42.895000n 0 43.755000n 0 43.805000n {supply} 44.665000n {supply} 44.715000n 0 45.575000n 0 45.625000n {supply} 46.485000n {supply} 46.535000n 0 50.125000n 0 50.175000n {supply} 51.035000n {supply} 51.085000n 0 53.765000n 0 53.815000n {supply} 54.675000n {supply} 54.725000n 0 56.495000n 0 56.545000n {supply} 58.315000n {supply} 58.365000n 0 61.955000n 0 62.005000n {supply} 62.865000n {supply} 62.915000n 0 63.775000n 0 63.825000n {supply} 64.685000n {supply} 64.735000n 0 65.595000n 0 65.645000n {supply} 66.505000n {supply} 66.555000n 0 70.145000n 0 70.195000n {supply} 71.055000n {supply} 71.105000n 0 76.515000n 0 76.565000n {supply} 77.425000n {supply} 77.475000n 0 81.065000n 0 81.115000n {supply} 82.885000n {supply} 82.935000n 0 83.795000n 0 83.845000n {supply} 86.525000n {supply} 86.575000n 0 87.435000n 0 87.485000n {supply} 90.165000n {supply} 90.215000n 0 91.985000n 0 92.035000n {supply} 93.805000n {supply} 93.855000n 0 94.715000n 0 94.765000n {supply} 96.535000n {supply} 96.585000n 0 97.445000n 0 97.495000n {supply} 100.175000n {supply} 100.225000n 0 101.085000n 0 101.135000n {supply} 101.995000n {supply} 102.045000n 0 102.905000n 0 102.955000n {supply} 104.725000n {supply} 104.775000n 0 108.365000n 0 108.415000n {supply} 109.275000n {supply} 109.325000n 0 110.185000n 0 110.235000n {supply} 111.095000n {supply} 111.145000n 0 112.005000n 0 112.055000n {supply} 112.915000n {supply} 112.965000n 0 114.735000n 0 114.785000n {supply} 115.645000n {supply} 115.695000n 0 116.555000n 0 116.605000n {supply})
VB3 b3 0 PWL(0.000000n 0 1.895000n 0 1.945000n {supply} 5.535000n {supply} 5.585000n 0 6.445000n 0 6.495000n {supply} 7.355000n {supply} 7.405000n 0 8.265000n 0 8.315000n {supply} 9.175000n {supply} 9.225000n 0 10.085000n 0 10.135000n {supply} 19.185000n {supply} 19.235000n 0 20.095000n 0 20.145000n {supply} 24.645000n {supply} 24.695000n 0 27.375000n 0 27.425000n {supply} 29.195000n {supply} 29.245000n 0 31.015000n 0 31.065000n {supply} 31.925000n {supply} 31.975000n 0 33.745000n 0 33.795000n {supply} 35.565000n {supply} 35.615000n 0 36.475000n 0 36.525000n {supply} 38.295000n {supply} 38.345000n 0 41.025000n 0 41.075000n {supply} 43.755000n {supply} 43.805000n 0 46.485000n 0 46.535000n {supply} 47.395000n {supply} 47.445000n 0 50.125000n 0 50.175000n {supply} 52.855000n {supply} 52.905000n 0 53.765000n 0 53.815000n {supply} 55.585000n {supply} 55.635000n 0 56.495000n 0 56.545000n {supply} 59.225000n {supply} 59.275000n 0 60.135000n 0 60.185000n {supply} 61.955000n {supply} 62.005000n 0 65.595000n 0 65.645000n {supply} 66.505000n {supply} 66.555000n 0 67.415000n 0 67.465000n {supply} 68.325000n {supply} 68.375000n 0 73.785000n 0 73.835000n {supply} 78.335000n {supply} 78.385000n 0 79.245000n 0 79.295000n {supply} 82.885000n {supply} 82.935000n 0 83.795000n 0 83.845000n {supply} 85.615000n {supply} 85.665000n 0 89.255000n 0 89.305000n {supply} 91.075000n {supply} 91.125000n 0 92.895000n 0 92.945000n {supply} 93.805000n {supply} 93.855000n 0 94.715000n 0 94.765000n {supply} 96.535000n {supply} 96.585000n 0 98.355000n 0 98.405000n {supply} 102.905000n {supply} 102.955000n 0 103.815000n 0 103.865000n {supply} 105.635000n {supply} 105.685000n 0 107.455000n 0 107.505000n {supply} 108.365000n {supply} 108.415000n 0 109.275000n 0 109.325000n {supply} 110.185000n {supply} 110.235000n 0 111.095000n 0 111.145000n {supply} 112.005000n {supply} 112.055000n 0 112.915000n 0 112.965000n {supply} 114.735000n {supply} 114.785000n 0)
VCIN cin 0 PWL(0.000000n {supply} 4.625000n {supply} 4.675000n 0 8.265000n 0 8.315000n {supply} 9.175000n {supply} 9.225000n 0 10.085000n 0 10.135000n {supply} 10.995000n {supply} 11.045000n 0 11.905000n 0 11.955000n {supply} 12.815000n {supply} 12.865000n 0 17.365000n 0 17.415000n {supply} 19.185000n {supply} 19.235000n 0 20.095000n 0 20.145000n {supply} 23.735000n {supply} 23.785000n 0 24.645000n 0 24.695000n {supply} 25.555000n {supply} 25.605000n 0 28.285000n 0 28.335000n {supply} 29.195000n {supply} 29.245000n 0 30.105000n 0 30.155000n {supply} 32.835000n {supply} 32.885000n 0 33.745000n 0 33.795000n {supply} 34.655000n {supply} 34.705000n 0 41.025000n 0 41.075000n {supply} 41.935000n {supply} 41.985000n 0 42.845000n 0 42.895000n {supply} 43.755000n {supply} 43.805000n 0 45.575000n 0 45.625000n {supply} 47.395000n {supply} 47.445000n 0 48.305000n 0 48.355000n {supply} 49.215000n {supply} 49.265000n 0 50.125000n 0 50.175000n {supply} 51.035000n {supply} 51.085000n 0 55.585000n 0 55.635000n {supply} 56.495000n {supply} 56.545000n 0 58.315000n 0 58.365000n {supply} 60.135000n {supply} 60.185000n 0 61.045000n 0 61.095000n {supply} 62.865000n {supply} 62.915000n 0 65.595000n 0 65.645000n {supply} 66.505000n {supply} 66.555000n 0 69.235000n 0 69.285000n {supply} 70.145000n {supply} 70.195000n 0 71.055000n 0 71.105000n {supply} 71.965000n {supply} 72.015000n 0 74.695000n 0 74.745000n {supply} 78.335000n {supply} 78.385000n 0 79.245000n 0 79.295000n {supply} 81.975000n {supply} 82.025000n 0 86.525000n 0 86.575000n {supply} 90.165000n {supply} 90.215000n 0 92.895000n 0 92.945000n {supply} 93.805000n {supply} 93.855000n 0 94.715000n 0 94.765000n {supply} 95.625000n {supply} 95.675000n 0 98.355000n 0 98.405000n {supply} 100.175000n {supply} 100.225000n 0 101.085000n 0 101.135000n {supply} 104.725000n {supply} 104.775000n 0 105.635000n 0 105.685000n {supply} 106.545000n {supply} 106.595000n 0 108.365000n 0 108.415000n {supply} 111.095000n {supply} 111.145000n 0 112.005000n 0 112.055000n {supply} 112.915000n {supply} 112.965000n 0 113.825000n 0 113.875000n {supply} 116.555000n {supply} 116.605000n 0)

XDUT a0 a1 a2 a3 b0 b1 b2 b3 cin clk q0 q1 q2 q3 qc vddi vddc vddo 0 cla4_reg
* revised F3: handout 20λ/10λ inverter on each registered Sum Q; FO1 measurement load on Cout Q
XLS0 q0 l0 vddl 0 inv
XLS1 q1 l1 vddl 0 inv
XLS2 q2 l2 vddl 0 inv
XLS3 q3 l3 vddl 0 inv
XLCO qc lc vddl 0 inv

.save v(clk) v(xdut.qa0) v(xdut.qa1) v(xdut.qa2) v(xdut.qa3) v(xdut.qb0) v(xdut.qb1) v(xdut.qb2) v(xdut.qb3) v(xdut.qcin) v(xdut.s0) v(xdut.s1) v(xdut.s2) v(xdut.s3) v(xdut.c4) v(q0) v(q1) v(q2) v(q3) v(qc) i(vddi) i(vddc) i(vddo) i(vddl)
.tran 1e-12 118.7550n
.control
run
set curplottitle="Bhargav-2025102032-Step4F-confirm_T910_c0"
* (no raw file for confirmation runs)
linearize
let nfail = 0
let nchk = 0
let nfreg = 0
let nfcore = 0
let m = mean(v(xdut.s0)[2002,2230])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=1 vec=312 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[2912,3140])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=1 vec=312 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[2002,2230])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=1 vec=312 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[2912,3140])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=1 vec=312 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[2002,2230])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=1 vec=312 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[2912,3140])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=1 vec=312 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[2002,2230])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=1 vec=312 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[2912,3140])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=1 vec=312 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[2002,2230])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=1 vec=312 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[2912,3140])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=1 vec=312 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[2912,3140])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=2 vec=453 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[3822,4050])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=2 vec=453 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[2912,3140])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=2 vec=453 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[3822,4050])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=2 vec=453 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[2912,3140])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=2 vec=453 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[3822,4050])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=2 vec=453 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[2912,3140])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=2 vec=453 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[3822,4050])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=2 vec=453 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[2912,3140])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=2 vec=453 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[3822,4050])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=2 vec=453 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[3822,4049])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=3 vec=390 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[4732,4960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=3 vec=390 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[3822,4049])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=3 vec=390 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[4732,4960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=3 vec=390 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[3822,4049])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=3 vec=390 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[4732,4960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=3 vec=390 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[3822,4049])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=3 vec=390 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[4732,4960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=3 vec=390 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[3822,4049])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=3 vec=390 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[4732,4960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=3 vec=390 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[4732,4960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=4 vec=452 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[5642,5870])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=4 vec=452 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[4732,4960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=4 vec=452 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[5642,5870])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=4 vec=452 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[4732,4960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=4 vec=452 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[5642,5870])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=4 vec=452 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[4732,4960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=4 vec=452 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[5642,5870])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=4 vec=452 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[4732,4960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=4 vec=452 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[5642,5870])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=4 vec=452 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[5642,5869])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=5 vec=196 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[6552,6780])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=5 vec=196 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[5642,5869])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=5 vec=196 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[6552,6780])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=5 vec=196 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[5642,5869])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=5 vec=196 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[6552,6780])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=5 vec=196 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[5642,5869])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=5 vec=196 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[6552,6780])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=5 vec=196 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[5642,5869])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=5 vec=196 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[6552,6780])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=5 vec=196 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[6552,6780])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=6 vec=90 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[7462,7689])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=6 vec=90 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[6552,6780])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=6 vec=90 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[7462,7689])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=6 vec=90 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[6552,6780])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=6 vec=90 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[7462,7689])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=6 vec=90 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[6552,6780])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=6 vec=90 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[7462,7689])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=6 vec=90 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[6552,6780])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=6 vec=90 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[7462,7689])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=6 vec=90 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[7462,7689])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=7 vec=172 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[8372,8599])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=7 vec=172 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[7462,7689])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=7 vec=172 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[8372,8599])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=7 vec=172 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[7462,7689])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=7 vec=172 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[8372,8599])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=7 vec=172 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[7462,7689])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=7 vec=172 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[8372,8599])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=7 vec=172 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[7462,7689])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=7 vec=172 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[8372,8599])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=7 vec=172 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[8372,8599])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=8 vec=55 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[9282,9509])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=8 vec=55 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[8372,8599])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=8 vec=55 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[9282,9509])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=8 vec=55 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[8372,8599])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=8 vec=55 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[9282,9509])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=8 vec=55 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[8372,8599])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=8 vec=55 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[9282,9509])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=8 vec=55 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[8372,8599])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=8 vec=55 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[9282,9509])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=8 vec=55 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[9282,9510])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=9 vec=464 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[10192,10420])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=9 vec=464 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[9282,9510])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=9 vec=464 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[10192,10420])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=9 vec=464 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[9282,9510])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=9 vec=464 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[10192,10420])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=9 vec=464 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[9282,9510])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=9 vec=464 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[10192,10420])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=9 vec=464 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[9282,9510])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=9 vec=464 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[10192,10420])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=9 vec=464 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[10192,10420])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=10 vec=94 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[11102,11330])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=10 vec=94 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[10192,10420])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=10 vec=94 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[11102,11330])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=10 vec=94 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[10192,10420])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=10 vec=94 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[11102,11330])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=10 vec=94 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[10192,10420])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=10 vec=94 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[11102,11330])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=10 vec=94 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[10192,10420])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=10 vec=94 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[11102,11330])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=10 vec=94 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[11102,11330])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=11 vec=498 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[12012,12239])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=11 vec=498 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[11102,11330])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=11 vec=498 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[12012,12239])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=11 vec=498 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[11102,11330])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=11 vec=498 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[12012,12239])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=11 vec=498 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[11102,11330])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=11 vec=498 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[12012,12239])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=11 vec=498 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[11102,11330])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=11 vec=498 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[12012,12239])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=11 vec=498 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[12012,12239])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=12 vec=154 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[12922,13149])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=12 vec=154 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[12012,12239])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=12 vec=154 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[12922,13149])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=12 vec=154 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[12012,12239])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=12 vec=154 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[12922,13149])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=12 vec=154 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[12012,12239])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=12 vec=154 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[12922,13149])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=12 vec=154 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[12012,12239])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=12 vec=154 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[12922,13149])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=12 vec=154 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[12922,13150])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=13 vec=470 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[13832,14060])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=13 vec=470 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[12922,13150])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=13 vec=470 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[13832,14060])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=13 vec=470 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[12922,13150])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=13 vec=470 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[13832,14060])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=13 vec=470 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[12922,13150])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=13 vec=470 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[13832,14060])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=13 vec=470 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[12922,13150])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=13 vec=470 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[13832,14060])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=13 vec=470 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[13832,14060])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=14 vec=179 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[14742,14970])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=14 vec=179 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[13832,14060])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=14 vec=179 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[14742,14970])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=14 vec=179 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[13832,14060])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=14 vec=179 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[14742,14970])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=14 vec=179 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[13832,14060])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=14 vec=179 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[14742,14970])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=14 vec=179 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[13832,14060])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=14 vec=179 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[14742,14970])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=14 vec=179 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[14742,14970])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=15 vec=254 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[15652,15880])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=15 vec=254 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[14742,14970])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=15 vec=254 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[15652,15880])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=15 vec=254 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[14742,14970])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=15 vec=254 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[15652,15880])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=15 vec=254 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[14742,14970])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=15 vec=254 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[15652,15880])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=15 vec=254 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[14742,14970])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=15 vec=254 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[15652,15880])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=15 vec=254 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[15652,15880])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=16 vec=151 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[16562,16790])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=16 vec=151 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[15652,15880])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=16 vec=151 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[16562,16790])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=16 vec=151 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[15652,15880])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=16 vec=151 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[16562,16790])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=16 vec=151 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[15652,15880])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=16 vec=151 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[16562,16790])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=16 vec=151 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[15652,15880])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=16 vec=151 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[16562,16790])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=16 vec=151 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[16562,16790])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=17 vec=224 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[17472,17700])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=17 vec=224 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[16562,16790])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=17 vec=224 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[17472,17700])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=17 vec=224 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[16562,16790])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=17 vec=224 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[17472,17700])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=17 vec=224 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[16562,16790])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=17 vec=224 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[17472,17700])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=17 vec=224 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[16562,16790])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=17 vec=224 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[17472,17700])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=17 vec=224 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[17472,17700])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=18 vec=235 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[18382,18610])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=18 vec=235 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[17472,17700])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=18 vec=235 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[18382,18610])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=18 vec=235 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[17472,17700])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=18 vec=235 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[18382,18610])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=18 vec=235 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[17472,17700])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=18 vec=235 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[18382,18610])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=18 vec=235 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[17472,17700])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=18 vec=235 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[18382,18610])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=18 vec=235 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[18382,18610])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=19 vec=506 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[19292,19520])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=19 vec=506 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[18382,18610])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=19 vec=506 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[19292,19520])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=19 vec=506 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[18382,18610])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=19 vec=506 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[19292,19520])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=19 vec=506 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[18382,18610])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=19 vec=506 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[19292,19520])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=19 vec=506 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[18382,18610])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=19 vec=506 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[19292,19520])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=19 vec=506 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[19292,19520])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=20 vec=508 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[20202,20430])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=20 vec=508 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[19292,19520])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=20 vec=508 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[20202,20430])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=20 vec=508 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[19292,19520])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=20 vec=508 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[20202,20430])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=20 vec=508 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[19292,19520])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=20 vec=508 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[20202,20430])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=20 vec=508 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[19292,19520])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=20 vec=508 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[20202,20430])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=20 vec=508 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[20202,20430])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=21 vec=59 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[21112,21340])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=21 vec=59 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[20202,20430])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=21 vec=59 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[21112,21340])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=21 vec=59 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[20202,20430])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=21 vec=59 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[21112,21340])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=21 vec=59 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[20202,20430])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=21 vec=59 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[21112,21340])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=21 vec=59 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[20202,20430])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=21 vec=59 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[21112,21340])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=21 vec=59 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[21112,21340])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=22 vec=468 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[22022,22250])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=22 vec=468 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[21112,21340])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=22 vec=468 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[22022,22250])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=22 vec=468 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[21112,21340])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=22 vec=468 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[22022,22250])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=22 vec=468 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[21112,21340])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=22 vec=468 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[22022,22250])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=22 vec=468 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[21112,21340])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=22 vec=468 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[22022,22250])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=22 vec=468 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[22022,22250])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=23 vec=427 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[22932,23160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=23 vec=427 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[22022,22250])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=23 vec=427 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[22932,23160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=23 vec=427 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[22022,22250])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=23 vec=427 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[22932,23160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=23 vec=427 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[22022,22250])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=23 vec=427 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[22932,23160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=23 vec=427 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[22022,22250])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=23 vec=427 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[22932,23160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=23 vec=427 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[22932,23160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=24 vec=426 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[23842,24070])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=24 vec=426 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[22932,23160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=24 vec=426 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[23842,24070])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=24 vec=426 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[22932,23160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=24 vec=426 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[23842,24070])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=24 vec=426 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[22932,23160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=24 vec=426 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[23842,24070])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=24 vec=426 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[22932,23160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=24 vec=426 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[23842,24070])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=24 vec=426 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[23842,24070])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=25 vec=392 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[24752,24980])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=25 vec=392 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[23842,24070])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=25 vec=392 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[24752,24980])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=25 vec=392 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[23842,24070])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=25 vec=392 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[24752,24980])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=25 vec=392 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[23842,24070])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=25 vec=392 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[24752,24980])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=25 vec=392 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[23842,24070])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=25 vec=392 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[24752,24980])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=25 vec=392 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[24752,24980])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=26 vec=146 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[25662,25890])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=26 vec=146 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[24752,24980])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=26 vec=146 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[25662,25890])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=26 vec=146 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[24752,24980])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=26 vec=146 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[25662,25890])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=26 vec=146 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[24752,24980])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=26 vec=146 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[25662,25890])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=26 vec=146 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[24752,24980])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=26 vec=146 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[25662,25890])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=26 vec=146 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[25662,25890])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=27 vec=276 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[26572,26800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=27 vec=276 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[25662,25890])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=27 vec=276 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[26572,26800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=27 vec=276 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[25662,25890])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=27 vec=276 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[26572,26800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=27 vec=276 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[25662,25890])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=27 vec=276 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[26572,26800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=27 vec=276 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[25662,25890])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=27 vec=276 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[26572,26800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=27 vec=276 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[26572,26800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=28 vec=5 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[27482,27710])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=28 vec=5 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[26572,26800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=28 vec=5 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[27482,27710])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=28 vec=5 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[26572,26800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=28 vec=5 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[27482,27710])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=28 vec=5 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[26572,26800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=28 vec=5 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[27482,27710])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=28 vec=5 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[26572,26800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=28 vec=5 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[27482,27710])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=28 vec=5 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[27482,27710])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=29 vec=115 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[28392,28620])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=29 vec=115 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[27482,27710])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=29 vec=115 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[28392,28620])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=29 vec=115 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[27482,27710])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=29 vec=115 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[28392,28620])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=29 vec=115 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[27482,27710])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=29 vec=115 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[28392,28620])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=29 vec=115 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[27482,27710])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=29 vec=115 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[28392,28620])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=29 vec=115 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[28392,28620])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=30 vec=141 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[29302,29530])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=30 vec=141 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[28392,28620])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=30 vec=141 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[29302,29530])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=30 vec=141 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[28392,28620])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=30 vec=141 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[29302,29530])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=30 vec=141 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[28392,28620])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=30 vec=141 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[29302,29530])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=30 vec=141 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[28392,28620])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=30 vec=141 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[29302,29530])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=30 vec=141 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[29302,29530])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=31 vec=495 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[30212,30440])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=31 vec=495 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[29302,29530])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=31 vec=495 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[30212,30440])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=31 vec=495 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[29302,29530])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=31 vec=495 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[30212,30440])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=31 vec=495 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[29302,29530])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=31 vec=495 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[30212,30440])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=31 vec=495 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[29302,29530])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=31 vec=495 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[30212,30440])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=31 vec=495 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[30212,30440])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=32 vec=105 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[31122,31350])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=32 vec=105 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[30212,30440])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=32 vec=105 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[31122,31350])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=32 vec=105 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[30212,30440])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=32 vec=105 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[31122,31350])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=32 vec=105 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[30212,30440])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=32 vec=105 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[31122,31350])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=32 vec=105 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[30212,30440])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=32 vec=105 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[31122,31350])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=32 vec=105 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[31122,31350])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=33 vec=288 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[32032,32260])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=33 vec=288 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[31122,31350])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=33 vec=288 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[32032,32260])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=33 vec=288 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[31122,31350])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=33 vec=288 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[32032,32260])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=33 vec=288 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[31122,31350])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=33 vec=288 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[32032,32260])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=33 vec=288 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[31122,31350])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=33 vec=288 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[32032,32260])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=33 vec=288 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[32032,32260])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=34 vec=455 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[32942,33170])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=34 vec=455 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[32032,32260])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=34 vec=455 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[32942,33170])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=34 vec=455 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[32032,32260])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=34 vec=455 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[32942,33170])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=34 vec=455 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[32032,32260])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=34 vec=455 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[32942,33170])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=34 vec=455 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[32032,32260])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=34 vec=455 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[32942,33170])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=34 vec=455 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[32942,33170])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=35 vec=282 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[33852,34080])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=35 vec=282 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[32942,33170])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=35 vec=282 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[33852,34080])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=35 vec=282 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[32942,33170])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=35 vec=282 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[33852,34080])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=35 vec=282 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[32942,33170])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=35 vec=282 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[33852,34080])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=35 vec=282 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[32942,33170])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=35 vec=282 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[33852,34080])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=35 vec=282 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[33852,34080])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=36 vec=49 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[34762,34990])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=36 vec=49 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[33852,34080])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=36 vec=49 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[34762,34990])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=36 vec=49 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[33852,34080])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=36 vec=49 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[34762,34990])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=36 vec=49 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[33852,34080])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=36 vec=49 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[34762,34990])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=36 vec=49 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[33852,34080])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=36 vec=49 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[34762,34990])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=36 vec=49 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[34762,34990])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=37 vec=500 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[35672,35900])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=37 vec=500 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[34762,34990])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=37 vec=500 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[35672,35900])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=37 vec=500 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[34762,34990])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=37 vec=500 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[35672,35900])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=37 vec=500 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[34762,34990])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=37 vec=500 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[35672,35900])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=37 vec=500 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[34762,34990])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=37 vec=500 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[35672,35900])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=37 vec=500 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[35672,35900])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=38 vec=133 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[36582,36810])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=38 vec=133 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[35672,35900])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=38 vec=133 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[36582,36810])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=38 vec=133 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[35672,35900])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=38 vec=133 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[36582,36810])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=38 vec=133 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[35672,35900])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=38 vec=133 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[36582,36810])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=38 vec=133 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[35672,35900])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=38 vec=133 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[36582,36810])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=38 vec=133 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[36582,36810])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=39 vec=97 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[37492,37720])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=39 vec=97 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[36582,36810])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=39 vec=97 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[37492,37720])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=39 vec=97 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[36582,36810])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=39 vec=97 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[37492,37720])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=39 vec=97 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[36582,36810])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=39 vec=97 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[37492,37720])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=39 vec=97 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[36582,36810])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=39 vec=97 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[37492,37720])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=39 vec=97 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[37492,37720])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=40 vec=194 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[38402,38630])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=40 vec=194 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[37492,37720])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=40 vec=194 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[38402,38630])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=40 vec=194 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[37492,37720])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=40 vec=194 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[38402,38630])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=40 vec=194 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[37492,37720])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=40 vec=194 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[38402,38630])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=40 vec=194 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[37492,37720])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=40 vec=194 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[38402,38630])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=40 vec=194 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[38402,38630])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=41 vec=202 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[39312,39540])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=41 vec=202 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[38402,38630])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=41 vec=202 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[39312,39540])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=41 vec=202 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[38402,38630])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=41 vec=202 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[39312,39540])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=41 vec=202 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[38402,38630])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=41 vec=202 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[39312,39540])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=41 vec=202 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[38402,38630])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=41 vec=202 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[39312,39540])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=41 vec=202 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[39312,39540])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=42 vec=32 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[40222,40450])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=42 vec=32 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[39312,39540])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=42 vec=32 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[40222,40450])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=42 vec=32 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[39312,39540])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=42 vec=32 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[40222,40450])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=42 vec=32 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[39312,39540])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=42 vec=32 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[40222,40450])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=42 vec=32 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[39312,39540])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=42 vec=32 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[40222,40450])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=42 vec=32 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[40222,40450])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=43 vec=127 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[41132,41360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=43 vec=127 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[40222,40450])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=43 vec=127 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[41132,41360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=43 vec=127 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[40222,40450])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=43 vec=127 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[41132,41360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=43 vec=127 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[40222,40450])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=43 vec=127 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[41132,41360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=43 vec=127 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[40222,40450])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=43 vec=127 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[41132,41360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=43 vec=127 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[41132,41360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=44 vec=70 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[42042,42270])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=44 vec=70 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[41132,41360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=44 vec=70 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[42042,42270])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=44 vec=70 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[41132,41360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=44 vec=70 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[42042,42270])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=44 vec=70 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[41132,41360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=44 vec=70 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[42042,42270])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=44 vec=70 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[41132,41360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=44 vec=70 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[42042,42270])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=44 vec=70 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[42042,42270])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=45 vec=463 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[42952,43180])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=45 vec=463 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[42042,42270])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=45 vec=463 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[42952,43180])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=45 vec=463 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[42042,42270])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=45 vec=463 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[42952,43180])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=45 vec=463 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[42042,42270])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=45 vec=463 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[42952,43180])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=45 vec=463 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[42042,42270])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=45 vec=463 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[42952,43180])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=45 vec=463 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[42952,43180])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=46 vec=232 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[43862,44090])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=46 vec=232 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[42952,43180])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=46 vec=232 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[43862,44090])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=46 vec=232 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[42952,43180])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=46 vec=232 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[43862,44090])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=46 vec=232 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[42952,43180])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=46 vec=232 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[43862,44090])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=46 vec=232 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[42952,43180])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=46 vec=232 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[43862,44090])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=46 vec=232 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[43862,44090])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=47 vec=395 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[44772,45000])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=47 vec=395 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[43862,44090])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=47 vec=395 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[44772,45000])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=47 vec=395 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[43862,44090])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=47 vec=395 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[44772,45000])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=47 vec=395 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[43862,44090])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=47 vec=395 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[44772,45000])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=47 vec=395 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[43862,44090])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=47 vec=395 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[44772,45000])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=47 vec=395 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[44772,45000])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=48 vec=85 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[45682,45910])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=48 vec=85 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[44772,45000])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=48 vec=85 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[45682,45910])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=48 vec=85 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[44772,45000])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=48 vec=85 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[45682,45910])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=48 vec=85 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[44772,45000])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=48 vec=85 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[45682,45910])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=48 vec=85 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[44772,45000])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=48 vec=85 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[45682,45910])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=48 vec=85 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[45682,45910])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=49 vec=44 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[46592,46820])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=49 vec=44 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[45682,45910])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=49 vec=44 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[46592,46820])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=49 vec=44 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[45682,45910])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=49 vec=44 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[46592,46820])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=49 vec=44 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[45682,45910])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=49 vec=44 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[46592,46820])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=49 vec=44 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[45682,45910])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=49 vec=44 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[46592,46820])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=49 vec=44 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[46592,46820])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=50 vec=362 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[47502,47730])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=50 vec=362 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[46592,46820])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=50 vec=362 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[47502,47730])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=50 vec=362 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[46592,46820])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=50 vec=362 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[47502,47730])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=50 vec=362 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[46592,46820])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=50 vec=362 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[47502,47730])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=50 vec=362 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[46592,46820])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=50 vec=362 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[47502,47730])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=50 vec=362 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[47502,47730])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=51 vec=421 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[48412,48640])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=51 vec=421 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[47502,47730])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=51 vec=421 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[48412,48640])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=51 vec=421 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[47502,47730])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=51 vec=421 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[48412,48640])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=51 vec=421 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[47502,47730])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=51 vec=421 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[48412,48640])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=51 vec=421 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[47502,47730])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=51 vec=421 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[48412,48640])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=51 vec=421 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[48412,48640])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=52 vec=24 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[49322,49550])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=52 vec=24 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[48412,48640])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=52 vec=24 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[49322,49550])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=52 vec=24 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[48412,48640])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=52 vec=24 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[49322,49550])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=52 vec=24 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[48412,48640])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=52 vec=24 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[49322,49550])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=52 vec=24 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[48412,48640])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=52 vec=24 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[49322,49550])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=52 vec=24 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[49322,49550])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=53 vec=301 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[50232,50460])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=53 vec=301 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[49322,49550])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=53 vec=301 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[50232,50460])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=53 vec=301 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[49322,49550])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=53 vec=301 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[50232,50460])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=53 vec=301 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[49322,49550])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=53 vec=301 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[50232,50460])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=53 vec=301 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[49322,49550])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=53 vec=301 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[50232,50460])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=53 vec=301 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[50232,50460])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=54 vec=22 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[51142,51370])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=54 vec=22 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[50232,50460])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=54 vec=22 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[51142,51370])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=54 vec=22 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[50232,50460])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=54 vec=22 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[51142,51370])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=54 vec=22 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[50232,50460])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=54 vec=22 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[51142,51370])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=54 vec=22 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[50232,50460])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=54 vec=22 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[51142,51370])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=54 vec=22 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[51142,51370])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=55 vec=493 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[52052,52280])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=55 vec=493 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[51142,51370])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=55 vec=493 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[52052,52280])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=55 vec=493 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[51142,51370])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=55 vec=493 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[52052,52280])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=55 vec=493 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[51142,51370])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=55 vec=493 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[52052,52280])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=55 vec=493 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[51142,51370])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=55 vec=493 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[52052,52280])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=55 vec=493 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[52052,52280])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=56 vec=187 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[52962,53190])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=56 vec=187 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[52052,52280])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=56 vec=187 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[52962,53190])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=56 vec=187 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[52052,52280])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=56 vec=187 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[52962,53190])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=56 vec=187 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[52052,52280])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=56 vec=187 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[52962,53190])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=56 vec=187 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[52052,52280])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=56 vec=187 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[52962,53190])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=56 vec=187 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[52962,53190])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=57 vec=166 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[53872,54100])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=57 vec=166 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[52962,53190])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=57 vec=166 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[53872,54100])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=57 vec=166 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[52962,53190])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=57 vec=166 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[53872,54100])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=57 vec=166 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[52962,53190])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=57 vec=166 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[53872,54100])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=57 vec=166 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[52962,53190])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=57 vec=166 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[53872,54100])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=57 vec=166 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[53872,54100])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=58 vec=39 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[54782,55010])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=58 vec=39 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[53872,54100])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=58 vec=39 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[54782,55010])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=58 vec=39 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[53872,54100])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=58 vec=39 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[54782,55010])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=58 vec=39 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[53872,54100])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=58 vec=39 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[54782,55010])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=58 vec=39 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[53872,54100])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=58 vec=39 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[54782,55010])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=58 vec=39 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[54782,55010])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=59 vec=213 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[55692,55920])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=59 vec=213 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[54782,55010])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=59 vec=213 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[55692,55920])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=59 vec=213 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[54782,55010])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=59 vec=213 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[55692,55920])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=59 vec=213 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[54782,55010])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=59 vec=213 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[55692,55920])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=59 vec=213 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[54782,55010])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=59 vec=213 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[55692,55920])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=59 vec=213 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[55692,55920])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=60 vec=191 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[56602,56830])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=60 vec=191 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[55692,55920])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=60 vec=191 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[56602,56830])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=60 vec=191 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[55692,55920])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=60 vec=191 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[56602,56830])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=60 vec=191 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[55692,55920])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=60 vec=191 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[56602,56830])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=60 vec=191 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[55692,55920])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=60 vec=191 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[56602,56830])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=60 vec=191 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[56602,56830])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=61 vec=264 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[57512,57740])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=61 vec=264 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[56602,56830])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=61 vec=264 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[57512,57740])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=61 vec=264 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[56602,56830])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=61 vec=264 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[57512,57740])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=61 vec=264 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[56602,56830])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=61 vec=264 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[57512,57740])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=61 vec=264 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[56602,56830])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=61 vec=264 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[57512,57740])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=61 vec=264 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[57512,57740])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=62 vec=229 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[58422,58650])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=62 vec=229 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[57512,57740])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=62 vec=229 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[58422,58650])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=62 vec=229 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[57512,57740])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=62 vec=229 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[58422,58650])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=62 vec=229 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[57512,57740])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=62 vec=229 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[58422,58650])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=62 vec=229 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[57512,57740])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=62 vec=229 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[58422,58650])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=62 vec=229 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[58422,58650])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=63 vec=227 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[59332,59560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=63 vec=227 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[58422,58650])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=63 vec=227 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[59332,59560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=63 vec=227 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[58422,58650])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=63 vec=227 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[59332,59560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=63 vec=227 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[58422,58650])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=63 vec=227 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[59332,59560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=63 vec=227 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[58422,58650])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=63 vec=227 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[59332,59560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=63 vec=227 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[59332,59560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=64 vec=420 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[60242,60470])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=64 vec=420 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[59332,59560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=64 vec=420 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[60242,60470])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=64 vec=420 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[59332,59560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=64 vec=420 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[60242,60470])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=64 vec=420 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[59332,59560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=64 vec=420 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[60242,60470])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=64 vec=420 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[59332,59560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=64 vec=420 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[60242,60470])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=64 vec=420 reg c4 expected=0 measured=$&m"
end
echo "CHKVEC k=64 vec=420 done"
let m = mean(v(xdut.s0)[60242,60470])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=65 vec=303 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[61152,61380])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=65 vec=303 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[60242,60470])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=65 vec=303 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[61152,61380])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=65 vec=303 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[60242,60470])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=65 vec=303 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[61152,61380])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=65 vec=303 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[60242,60470])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=65 vec=303 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[61152,61380])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=65 vec=303 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[60242,60470])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=65 vec=303 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[61152,61380])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=65 vec=303 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[61152,61380])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=66 vec=177 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[62062,62290])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=66 vec=177 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[61152,61380])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=66 vec=177 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[62062,62290])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=66 vec=177 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[61152,61380])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=66 vec=177 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[62062,62290])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=66 vec=177 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[61152,61380])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=66 vec=177 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[62062,62290])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=66 vec=177 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[61152,61380])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=66 vec=177 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[62062,62290])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=66 vec=177 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[62062,62290])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=67 vec=437 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[62972,63200])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=67 vec=437 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[62062,62290])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=67 vec=437 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[62972,63200])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=67 vec=437 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[62062,62290])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=67 vec=437 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[62972,63200])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=67 vec=437 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[62062,62290])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=67 vec=437 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[62972,63200])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=67 vec=437 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[62062,62290])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=67 vec=437 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[62972,63200])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=67 vec=437 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[62972,63200])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=68 vec=376 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[63882,64110])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=68 vec=376 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[62972,63200])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=68 vec=376 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[63882,64110])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=68 vec=376 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[62972,63200])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=68 vec=376 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[63882,64110])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=68 vec=376 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[62972,63200])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=68 vec=376 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[63882,64110])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=68 vec=376 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[62972,63200])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=68 vec=376 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[63882,64110])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=68 vec=376 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[63882,64110])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=69 vec=60 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[64792,65020])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=69 vec=60 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[63882,64110])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=69 vec=60 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[64792,65020])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=69 vec=60 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[63882,64110])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=69 vec=60 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[64792,65020])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=69 vec=60 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[63882,64110])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=69 vec=60 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[64792,65020])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=69 vec=60 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[63882,64110])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=69 vec=60 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[64792,65020])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=69 vec=60 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[64792,65020])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=70 vec=75 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[65702,65930])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=70 vec=75 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[64792,65020])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=70 vec=75 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[65702,65930])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=70 vec=75 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[64792,65020])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=70 vec=75 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[65702,65930])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=70 vec=75 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[64792,65020])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=70 vec=75 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[65702,65930])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=70 vec=75 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[64792,65020])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=70 vec=75 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[65702,65930])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=70 vec=75 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[65702,65930])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=71 vec=56 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[66612,66840])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=71 vec=56 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[65702,65930])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=71 vec=56 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[66612,66840])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=71 vec=56 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[65702,65930])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=71 vec=56 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[66612,66840])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=71 vec=56 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[65702,65930])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=71 vec=56 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[66612,66840])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=71 vec=56 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[65702,65930])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=71 vec=56 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[66612,66840])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=71 vec=56 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[66612,66840])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=72 vec=451 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[67522,67750])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=72 vec=451 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[66612,66840])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=72 vec=451 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[67522,67750])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=72 vec=451 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[66612,66840])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=72 vec=451 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[67522,67750])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=72 vec=451 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[66612,66840])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=72 vec=451 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[67522,67750])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=72 vec=451 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[66612,66840])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=72 vec=451 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[67522,67750])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=72 vec=451 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[67522,67750])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=73 vec=36 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[68432,68660])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=73 vec=36 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[67522,67750])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=73 vec=36 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[68432,68660])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=73 vec=36 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[67522,67750])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=73 vec=36 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[68432,68660])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=73 vec=36 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[67522,67750])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=73 vec=36 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[68432,68660])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=73 vec=36 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[67522,67750])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=73 vec=36 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[68432,68660])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=73 vec=36 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[68432,68660])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=74 vec=188 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[69342,69570])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=74 vec=188 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[68432,68660])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=74 vec=188 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[69342,69570])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=74 vec=188 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[68432,68660])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=74 vec=188 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[69342,69570])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=74 vec=188 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[68432,68660])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=74 vec=188 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[69342,69570])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=74 vec=188 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[68432,68660])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=74 vec=188 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[69342,69570])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=74 vec=188 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[69342,69570])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=75 vec=16 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[70252,70480])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=75 vec=16 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[69342,69570])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=75 vec=16 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[70252,70480])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=75 vec=16 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[69342,69570])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=75 vec=16 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[70252,70480])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=75 vec=16 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[69342,69570])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=75 vec=16 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[70252,70480])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=75 vec=16 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[69342,69570])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=75 vec=16 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[70252,70480])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=75 vec=16 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[70252,70480])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=76 vec=292 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[71162,71390])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=76 vec=292 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[70252,70480])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=76 vec=292 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[71162,71390])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=76 vec=292 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[70252,70480])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=76 vec=292 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[71162,71390])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=76 vec=292 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[70252,70480])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=76 vec=292 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[71162,71390])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=76 vec=292 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[70252,70480])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=76 vec=292 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[71162,71390])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=76 vec=292 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[71162,71390])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=77 vec=100 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[72072,72300])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=77 vec=100 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[71162,71390])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=77 vec=100 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[72072,72300])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=77 vec=100 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[71162,71390])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=77 vec=100 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[72072,72300])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=77 vec=100 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[71162,71390])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=77 vec=100 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[72072,72300])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=77 vec=100 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[71162,71390])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=77 vec=100 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[72072,72300])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=77 vec=100 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[72072,72300])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=78 vec=295 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[72982,73210])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=78 vec=295 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[72072,72300])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=78 vec=295 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[72982,73210])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=78 vec=295 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[72072,72300])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=78 vec=295 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[72982,73210])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=78 vec=295 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[72072,72300])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=78 vec=295 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[72982,73210])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=78 vec=295 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[72072,72300])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=78 vec=295 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[72982,73210])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=78 vec=295 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[72982,73210])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=79 vec=17 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[73892,74120])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=79 vec=17 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[72982,73210])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=79 vec=17 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[73892,74120])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=79 vec=17 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[72982,73210])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=79 vec=17 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[73892,74120])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=79 vec=17 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[72982,73210])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=79 vec=17 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[73892,74120])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=79 vec=17 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[72982,73210])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=79 vec=17 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[73892,74120])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=79 vec=17 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[73892,74120])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=80 vec=62 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[74802,75030])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=80 vec=62 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[73892,74120])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=80 vec=62 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[74802,75030])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=80 vec=62 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[73892,74120])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=80 vec=62 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[74802,75030])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=80 vec=62 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[73892,74120])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=80 vec=62 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[74802,75030])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=80 vec=62 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[73892,74120])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=80 vec=62 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[74802,75030])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=80 vec=62 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[74802,75030])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=81 vec=153 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[75712,75940])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=81 vec=153 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[74802,75030])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=81 vec=153 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[75712,75940])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=81 vec=153 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[74802,75030])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=81 vec=153 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[75712,75940])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=81 vec=153 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[74802,75030])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=81 vec=153 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[75712,75940])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=81 vec=153 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[74802,75030])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=81 vec=153 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[75712,75940])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=81 vec=153 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[75712,75940])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=82 vec=403 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[76622,76850])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=82 vec=403 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[75712,75940])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=82 vec=403 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[76622,76850])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=82 vec=403 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[75712,75940])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=82 vec=403 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[76622,76850])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=82 vec=403 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[75712,75940])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=82 vec=403 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[76622,76850])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=82 vec=403 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[75712,75940])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=82 vec=403 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[76622,76850])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=82 vec=403 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[76622,76850])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=83 vec=410 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[77532,77760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=83 vec=410 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[76622,76850])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=83 vec=410 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[77532,77760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=83 vec=410 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[76622,76850])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=83 vec=410 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[77532,77760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=83 vec=410 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[76622,76850])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=83 vec=410 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[77532,77760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=83 vec=410 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[76622,76850])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=83 vec=410 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[77532,77760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=83 vec=410 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[77532,77760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=84 vec=484 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[78442,78670])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=84 vec=484 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[77532,77760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=84 vec=484 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[78442,78670])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=84 vec=484 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[77532,77760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=84 vec=484 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[78442,78670])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=84 vec=484 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[77532,77760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=84 vec=484 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[78442,78670])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=84 vec=484 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[77532,77760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=84 vec=484 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[78442,78670])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=84 vec=484 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[78442,78670])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=85 vec=387 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[79352,79580])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=85 vec=387 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[78442,78670])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=85 vec=387 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[79352,79580])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=85 vec=387 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[78442,78670])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=85 vec=387 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[79352,79580])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=85 vec=387 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[78442,78670])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=85 vec=387 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[79352,79580])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=85 vec=387 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[78442,78670])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=85 vec=387 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[79352,79580])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=85 vec=387 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[79352,79580])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=86 vec=8 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[80262,80490])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=86 vec=8 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[79352,79580])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=86 vec=8 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[80262,80490])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=86 vec=8 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[79352,79580])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=86 vec=8 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[80262,80490])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=86 vec=8 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[79352,79580])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=86 vec=8 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[80262,80490])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=86 vec=8 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[79352,79580])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=86 vec=8 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[80262,80490])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=86 vec=8 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[80262,80490])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=87 vec=444 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[81172,81400])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=87 vec=444 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[80262,80490])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=87 vec=444 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[81172,81400])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=87 vec=444 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[80262,80490])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=87 vec=444 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[81172,81400])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=87 vec=444 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[80262,80490])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=87 vec=444 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[81172,81400])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=87 vec=444 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[80262,80490])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=87 vec=444 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[81172,81400])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=87 vec=444 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[81172,81400])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=88 vec=397 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[82082,82310])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=88 vec=397 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[81172,81400])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=88 vec=397 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[82082,82310])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=88 vec=397 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[81172,81400])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=88 vec=397 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[82082,82310])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=88 vec=397 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[81172,81400])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=88 vec=397 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[82082,82310])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=88 vec=397 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[81172,81400])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=88 vec=397 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[82082,82310])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=88 vec=397 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[82082,82310])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=89 vec=491 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[82992,83220])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=89 vec=491 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[82082,82310])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=89 vec=491 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[82992,83220])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=89 vec=491 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[82082,82310])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=89 vec=491 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[82992,83220])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=89 vec=491 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[82082,82310])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=89 vec=491 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[82992,83220])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=89 vec=491 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[82082,82310])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=89 vec=491 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[82992,83220])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=89 vec=491 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[82992,83220])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=90 vec=221 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[83902,84130])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=90 vec=221 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[82992,83220])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=90 vec=221 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[83902,84130])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=90 vec=221 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[82992,83220])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=90 vec=221 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[83902,84130])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=90 vec=221 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[82992,83220])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=90 vec=221 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[83902,84130])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=90 vec=221 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[82992,83220])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=90 vec=221 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[83902,84130])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=90 vec=221 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[83902,84130])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=91 vec=12 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[84812,85040])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=91 vec=12 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[83902,84130])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=91 vec=12 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[84812,85040])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=91 vec=12 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[83902,84130])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=91 vec=12 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[84812,85040])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=91 vec=12 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[83902,84130])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=91 vec=12 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[84812,85040])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=91 vec=12 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[83902,84130])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=91 vec=12 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[84812,85040])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=91 vec=12 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[84812,85040])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=92 vec=212 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[85722,85950])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=92 vec=212 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[84812,85040])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=92 vec=212 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[85722,85950])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=92 vec=212 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[84812,85040])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=92 vec=212 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[85722,85950])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=92 vec=212 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[84812,85040])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=92 vec=212 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[85722,85950])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=92 vec=212 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[84812,85040])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=92 vec=212 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[85722,85950])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=92 vec=212 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[85722,85950])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=93 vec=241 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[86632,86860])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=93 vec=241 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[85722,85950])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=93 vec=241 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[86632,86860])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=93 vec=241 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[85722,85950])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=93 vec=241 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[86632,86860])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=93 vec=241 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[85722,85950])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=93 vec=241 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[86632,86860])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=93 vec=241 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[85722,85950])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=93 vec=241 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[86632,86860])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=93 vec=241 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[86632,86860])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=94 vec=106 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[87542,87770])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=94 vec=106 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[86632,86860])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=94 vec=106 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[87542,87770])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=94 vec=106 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[86632,86860])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=94 vec=106 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[87542,87770])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=94 vec=106 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[86632,86860])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=94 vec=106 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[87542,87770])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=94 vec=106 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[86632,86860])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=94 vec=106 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[87542,87770])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=94 vec=106 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[87542,87770])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=95 vec=260 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[88452,88680])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=95 vec=260 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[87542,87770])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=95 vec=260 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[88452,88680])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=95 vec=260 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[87542,87770])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=95 vec=260 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[88452,88680])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=95 vec=260 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[87542,87770])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=95 vec=260 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[88452,88680])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=95 vec=260 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[87542,87770])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=95 vec=260 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[88452,88680])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=95 vec=260 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[88452,88680])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=96 vec=337 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[89362,89590])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=96 vec=337 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[88452,88680])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=96 vec=337 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[89362,89590])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=96 vec=337 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[88452,88680])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=96 vec=337 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[89362,89590])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=96 vec=337 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[88452,88680])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=96 vec=337 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[89362,89590])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=96 vec=337 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[88452,88680])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=96 vec=337 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[89362,89590])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=96 vec=337 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[89362,89590])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=97 vec=320 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[90272,90500])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=97 vec=320 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[89362,89590])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=97 vec=320 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[90272,90500])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=97 vec=320 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[89362,89590])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=97 vec=320 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[90272,90500])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=97 vec=320 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[89362,89590])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=97 vec=320 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[90272,90500])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=97 vec=320 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[89362,89590])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=97 vec=320 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[90272,90500])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=97 vec=320 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[90272,90500])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=98 vec=477 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[91182,91410])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=98 vec=477 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[90272,90500])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=98 vec=477 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[91182,91410])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=98 vec=477 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[90272,90500])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=98 vec=477 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[91182,91410])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=98 vec=477 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[90272,90500])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=98 vec=477 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[91182,91410])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=98 vec=477 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[90272,90500])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=98 vec=477 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[91182,91410])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=98 vec=477 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[91182,91410])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=99 vec=152 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[92092,92320])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=99 vec=152 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[91182,91410])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=99 vec=152 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[92092,92320])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=99 vec=152 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[91182,91410])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=99 vec=152 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[92092,92320])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=99 vec=152 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[91182,91410])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=99 vec=152 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[92092,92320])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=99 vec=152 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[91182,91410])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=99 vec=152 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[92092,92320])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=99 vec=152 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[92092,92320])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=100 vec=9 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[93002,93230])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=100 vec=9 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[92092,92320])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=100 vec=9 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[93002,93230])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=100 vec=9 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[92092,92320])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=100 vec=9 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[93002,93230])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=100 vec=9 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[92092,92320])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=100 vec=9 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[93002,93230])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=100 vec=9 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[92092,92320])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=100 vec=9 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[93002,93230])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=100 vec=9 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[93002,93230])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=101 vec=98 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[93912,94140])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=101 vec=98 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[93002,93230])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=101 vec=98 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[93912,94140])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=101 vec=98 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[93002,93230])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=101 vec=98 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[93912,94140])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=101 vec=98 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[93002,93230])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=101 vec=98 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[93912,94140])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=101 vec=98 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[93002,93230])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=101 vec=98 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[93912,94140])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=101 vec=98 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[93912,94140])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=102 vec=467 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[94822,95050])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=102 vec=467 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[93912,94140])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=102 vec=467 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[94822,95050])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=102 vec=467 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[93912,94140])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=102 vec=467 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[94822,95050])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=102 vec=467 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[93912,94140])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=102 vec=467 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[94822,95050])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=102 vec=467 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[93912,94140])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=102 vec=467 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[94822,95050])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=102 vec=467 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[94822,95050])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=103 vec=20 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[95732,95960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=103 vec=20 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[94822,95050])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=103 vec=20 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[95732,95960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=103 vec=20 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[94822,95050])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=103 vec=20 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[95732,95960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=103 vec=20 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[94822,95050])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=103 vec=20 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[95732,95960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=103 vec=20 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[94822,95050])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=103 vec=20 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[95732,95960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=103 vec=20 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[95732,95960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=104 vec=461 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[96642,96870])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=104 vec=461 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[95732,95960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=104 vec=461 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[96642,96870])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=104 vec=461 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[95732,95960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=104 vec=461 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[96642,96870])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=104 vec=461 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[95732,95960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=104 vec=461 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[96642,96870])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=104 vec=461 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[95732,95960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=104 vec=461 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[96642,96870])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=104 vec=461 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[96642,96870])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=105 vec=193 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[97552,97780])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=105 vec=193 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[96642,96870])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=105 vec=193 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[97552,97780])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=105 vec=193 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[96642,96870])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=105 vec=193 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[97552,97780])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=105 vec=193 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[96642,96870])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=105 vec=193 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[97552,97780])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=105 vec=193 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[96642,96870])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=105 vec=193 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[97552,97780])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=105 vec=193 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[97552,97780])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=106 vec=31 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[98462,98690])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=106 vec=31 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[97552,97780])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=106 vec=31 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[98462,98690])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=106 vec=31 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[97552,97780])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=106 vec=31 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[98462,98690])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=106 vec=31 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[97552,97780])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=106 vec=31 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[98462,98690])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=106 vec=31 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[97552,97780])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=106 vec=31 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[98462,98690])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=106 vec=31 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[98462,98690])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=107 vec=107 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[99372,99600])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=107 vec=107 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[98462,98690])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=107 vec=107 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[99372,99600])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=107 vec=107 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[98462,98690])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=107 vec=107 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[99372,99600])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=107 vec=107 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[98462,98690])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=107 vec=107 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[99372,99600])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=107 vec=107 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[98462,98690])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=107 vec=107 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[99372,99600])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=107 vec=107 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[99372,99600])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=108 vec=486 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[100282,100510])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=108 vec=486 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[99372,99600])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=108 vec=486 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[100282,100510])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=108 vec=486 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[99372,99600])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=108 vec=486 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[100282,100510])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=108 vec=486 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[99372,99600])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=108 vec=486 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[100282,100510])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=108 vec=486 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[99372,99600])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=108 vec=486 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[100282,100510])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=108 vec=486 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[100282,100510])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=109 vec=454 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[101192,101419])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=109 vec=454 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[100282,100510])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=109 vec=454 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[101192,101419])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=109 vec=454 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[100282,100510])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=109 vec=454 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[101192,101419])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=109 vec=454 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[100282,100510])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=109 vec=454 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[101192,101419])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=109 vec=454 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[100282,100510])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=109 vec=454 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[101192,101419])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=109 vec=454 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[101192,101419])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=110 vec=155 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[102102,102329])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=110 vec=155 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[101192,101419])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=110 vec=155 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[102102,102329])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=110 vec=155 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[101192,101419])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=110 vec=155 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[102102,102329])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=110 vec=155 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[101192,101419])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=110 vec=155 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[102102,102329])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=110 vec=155 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[101192,101419])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=110 vec=155 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[102102,102329])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=110 vec=155 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[102102,102330])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=111 vec=502 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[103012,103240])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=111 vec=502 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[102102,102330])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=111 vec=502 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[103012,103240])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=111 vec=502 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[102102,102330])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=111 vec=502 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[103012,103240])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=111 vec=502 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[102102,102330])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=111 vec=502 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[103012,103240])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=111 vec=502 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[102102,102330])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=111 vec=502 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[103012,103240])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=111 vec=502 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[103012,103240])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=112 vec=400 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[103922,104150])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=112 vec=400 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[103012,103240])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=112 vec=400 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[103922,104150])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=112 vec=400 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[103012,103240])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=112 vec=400 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[103922,104150])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=112 vec=400 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[103012,103240])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=112 vec=400 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[103922,104150])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=112 vec=400 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[103012,103240])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=112 vec=400 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[103922,104150])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=112 vec=400 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[103922,104150])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=113 vec=357 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[104832,105060])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=113 vec=357 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[103922,104150])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=113 vec=357 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[104832,105060])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=113 vec=357 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[103922,104150])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=113 vec=357 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[104832,105060])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=113 vec=357 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[103922,104150])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=113 vec=357 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[104832,105060])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=113 vec=357 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[103922,104150])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=113 vec=357 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[104832,105060])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=113 vec=357 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[104832,105060])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=114 vec=505 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[105742,105970])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=114 vec=505 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[104832,105060])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=114 vec=505 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[105742,105970])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=114 vec=505 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[104832,105060])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=114 vec=505 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[105742,105970])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=114 vec=505 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[104832,105060])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=114 vec=505 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[105742,105970])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=114 vec=505 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[104832,105060])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=114 vec=505 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[105742,105970])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=114 vec=505 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[105742,105970])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=115 vec=148 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[106652,106880])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=115 vec=148 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[105742,105970])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=115 vec=148 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[106652,106880])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=115 vec=148 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[105742,105970])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=115 vec=148 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[106652,106880])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=115 vec=148 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[105742,105970])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=115 vec=148 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[106652,106880])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=115 vec=148 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[105742,105970])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=115 vec=148 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[106652,106880])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=115 vec=148 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[106652,106880])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=116 vec=271 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[107562,107790])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=116 vec=271 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[106652,106880])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=116 vec=271 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[107562,107790])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=116 vec=271 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[106652,106880])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=116 vec=271 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[107562,107790])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=116 vec=271 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[106652,106880])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=116 vec=271 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[107562,107790])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=116 vec=271 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[106652,106880])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=116 vec=271 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[107562,107790])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=116 vec=271 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[107562,107790])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=117 vec=30 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[108472,108700])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=117 vec=30 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[107562,107790])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=117 vec=30 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[108472,108700])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=117 vec=30 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[107562,107790])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=117 vec=30 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[108472,108700])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=117 vec=30 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[107562,107790])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=117 vec=30 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[108472,108700])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=117 vec=30 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[107562,107790])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=117 vec=30 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[108472,108700])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=117 vec=30 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[108472,108700])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=118 vec=160 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[109382,109610])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=118 vec=160 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[108472,108700])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=118 vec=160 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[109382,109610])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=118 vec=160 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[108472,108700])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=118 vec=160 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[109382,109610])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=118 vec=160 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[108472,108700])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=118 vec=160 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[109382,109610])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=118 vec=160 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[108472,108700])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=118 vec=160 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[109382,109610])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=118 vec=160 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[109382,109610])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=119 vec=339 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[110292,110520])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=119 vec=339 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[109382,109610])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=119 vec=339 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[110292,110520])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=119 vec=339 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[109382,109610])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=119 vec=339 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[110292,110520])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=119 vec=339 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[109382,109610])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=119 vec=339 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[110292,110520])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=119 vec=339 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[109382,109610])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=119 vec=339 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[110292,110520])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=119 vec=339 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[110292,110520])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=120 vec=414 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[111202,111430])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=120 vec=414 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[110292,110520])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=120 vec=414 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[111202,111430])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=120 vec=414 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[110292,110520])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=120 vec=414 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[111202,111430])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=120 vec=414 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[110292,110520])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=120 vec=414 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[111202,111430])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=120 vec=414 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[110292,110520])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=120 vec=414 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[111202,111430])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=120 vec=414 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[111202,111430])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=121 vec=353 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[112112,112340])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=121 vec=353 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[111202,111430])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=121 vec=353 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[112112,112340])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=121 vec=353 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[111202,111430])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=121 vec=353 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[112112,112340])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=121 vec=353 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[111202,111430])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=121 vec=353 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[112112,112340])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=121 vec=353 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[111202,111430])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=121 vec=353 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[112112,112340])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=121 vec=353 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[112112,112340])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=122 vec=175 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[113022,113250])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=122 vec=175 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[112112,112340])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=122 vec=175 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[113022,113250])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=122 vec=175 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[112112,112340])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=122 vec=175 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[113022,113250])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=122 vec=175 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[112112,112340])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=122 vec=175 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[113022,113250])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=122 vec=175 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[112112,112340])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=122 vec=175 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[113022,113250])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=122 vec=175 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[113022,113250])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=123 vec=367 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[113932,114160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=123 vec=367 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[113022,113250])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=123 vec=367 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[113932,114160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=123 vec=367 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[113022,113250])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=123 vec=367 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[113932,114160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=123 vec=367 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[113022,113250])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=123 vec=367 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[113932,114160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=123 vec=367 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[113022,113250])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=123 vec=367 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[113932,114160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=123 vec=367 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[113932,114160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=124 vec=180 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[114842,115070])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=124 vec=180 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[113932,114160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=124 vec=180 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[114842,115070])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=124 vec=180 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[113932,114160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=124 vec=180 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[114842,115070])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=124 vec=180 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[113932,114160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=124 vec=180 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[114842,115070])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=124 vec=180 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[113932,114160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=124 vec=180 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[114842,115070])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=124 vec=180 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[114842,115070])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=125 vec=441 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[115752,115980])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=125 vec=441 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[114842,115070])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=125 vec=441 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[115752,115980])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=125 vec=441 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[114842,115070])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=125 vec=441 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[115752,115980])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=125 vec=441 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[114842,115070])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=125 vec=441 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[115752,115980])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=125 vec=441 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[114842,115070])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=125 vec=441 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[115752,115980])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=125 vec=441 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[115752,115980])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=126 vec=377 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[116662,116890])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=126 vec=377 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[115752,115980])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=126 vec=377 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[116662,116890])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=126 vec=377 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[115752,115980])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=126 vec=377 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[116662,116890])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=126 vec=377 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[115752,115980])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=126 vec=377 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[116662,116890])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=126 vec=377 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[115752,115980])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=126 vec=377 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[116662,116890])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=126 vec=377 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[116662,116890])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=127 vec=298 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[117572,117800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=127 vec=298 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[116662,116890])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=127 vec=298 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[117572,117800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=127 vec=298 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[116662,116890])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=127 vec=298 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[117572,117800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=127 vec=298 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[116662,116890])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=127 vec=298 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[117572,117800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=127 vec=298 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[116662,116890])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=127 vec=298 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[117572,117800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=127 vec=298 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[117572,117800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=128 vec=74 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[118482,118710])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=128 vec=74 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[117572,117800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=128 vec=74 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[118482,118710])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=128 vec=74 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[117572,117800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=128 vec=74 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[118482,118710])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=128 vec=74 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[117572,117800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=128 vec=74 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[118482,118710])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=128 vec=74 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[117572,117800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=128 vec=74 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[118482,118710])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T910_c0 k=128 vec=74 reg c4 expected=0 measured=$&m"
end
echo "CHKVEC k=128 vec=74 done"
echo "FUNC_RESULT confirm_T910_c0 checks=$&nchk failures=$&nfail registered_failures=$&nfreg core_window_failures=$&nfcore"

.endc
.end
