* rca4_confirm_T705_c3_tb.sp - RCA baseline registered CLA, all 512 inputs, T = 705 ps (Bhargav 2025102032)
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

VCLK clk 0 PULSE(0 {supply} 3.275000e-10 5.000e-11 5.000e-11 3.025000e-10 7.050000e-10)

VA0 a0 0 PWL(0.000000n {supply} 1.485000n {supply} 1.535000n 0 2.190000n 0 2.240000n {supply} 4.305000n {supply} 4.355000n 0 7.125000n 0 7.175000n {supply} 8.535000n {supply} 8.585000n 0 9.240000n 0 9.290000n {supply} 9.945000n {supply} 9.995000n 0 12.060000n 0 12.110000n {supply} 13.470000n {supply} 13.520000n 0 14.880000n 0 14.930000n {supply} 16.290000n {supply} 16.340000n 0 19.110000n 0 19.160000n {supply} 19.815000n {supply} 19.865000n 0 20.520000n 0 20.570000n {supply} 21.225000n {supply} 21.275000n 0 21.930000n 0 21.980000n {supply} 24.045000n {supply} 24.095000n 0 25.455000n 0 25.505000n {supply} 26.160000n {supply} 26.210000n 0 26.865000n 0 26.915000n {supply} 27.570000n {supply} 27.620000n 0 31.095000n 0 31.145000n {supply} 31.800000n {supply} 31.850000n 0 32.505000n 0 32.555000n {supply} 33.210000n {supply} 33.260000n 0 36.030000n 0 36.080000n {supply} 38.145000n {supply} 38.195000n 0 38.850000n 0 38.900000n {supply} 40.260000n {supply} 40.310000n 0 42.375000n 0 42.425000n {supply} 43.785000n {supply} 43.835000n 0 44.490000n 0 44.540000n {supply} 45.195000n {supply} 45.245000n 0 46.605000n 0 46.655000n {supply} 48.015000n {supply} 48.065000n 0 50.835000n 0 50.885000n {supply} 51.540000n {supply} 51.590000n 0 52.950000n 0 53.000000n {supply} 53.655000n {supply} 53.705000n 0 55.065000n 0 55.115000n {supply} 57.180000n {supply} 57.230000n 0 59.295000n 0 59.345000n {supply} 60.000000n {supply} 60.050000n 0 61.410000n 0 61.460000n {supply} 62.115000n {supply} 62.165000n 0 63.525000n 0 63.575000n {supply} 65.640000n {supply} 65.690000n 0 66.345000n 0 66.395000n {supply} 67.755000n {supply} 67.805000n 0 69.165000n 0 69.215000n {supply} 70.575000n {supply} 70.625000n 0 72.690000n 0 72.740000n {supply} 74.805000n {supply} 74.855000n 0 75.510000n 0 75.560000n {supply} 76.215000n {supply} 76.265000n 0 78.330000n 0 78.380000n {supply} 79.035000n {supply} 79.085000n 0 79.740000n 0 79.790000n {supply} 80.445000n {supply} 80.495000n 0 86.085000n 0 86.135000n {supply} 87.495000n {supply} 87.545000n 0 88.200000n 0 88.250000n {supply} 89.610000n {supply} 89.660000n 0 90.315000n 0 90.365000n {supply})
VA1 a1 0 PWL(0.000000n 0 1.485000n 0 1.535000n {supply} 2.190000n {supply} 2.240000n 0 2.895000n 0 2.945000n {supply} 3.600000n {supply} 3.650000n 0 4.305000n 0 4.355000n {supply} 5.715000n {supply} 5.765000n 0 7.125000n 0 7.175000n {supply} 7.830000n {supply} 7.880000n 0 8.535000n 0 8.585000n {supply} 9.240000n {supply} 9.290000n 0 9.945000n 0 9.995000n {supply} 10.650000n {supply} 10.700000n 0 12.060000n 0 12.110000n {supply} 14.175000n {supply} 14.225000n 0 16.995000n 0 17.045000n {supply} 17.700000n {supply} 17.750000n 0 18.405000n 0 18.455000n {supply} 19.110000n {supply} 19.160000n 0 21.225000n 0 21.275000n {supply} 21.930000n {supply} 21.980000n 0 24.750000n 0 24.800000n {supply} 25.455000n {supply} 25.505000n 0 26.865000n 0 26.915000n {supply} 27.570000n {supply} 27.620000n 0 29.685000n 0 29.735000n {supply} 30.390000n {supply} 30.440000n 0 31.095000n 0 31.145000n {supply} 31.800000n {supply} 31.850000n 0 32.505000n 0 32.555000n {supply} 35.325000n {supply} 35.375000n 0 38.850000n 0 38.900000n {supply} 40.260000n {supply} 40.310000n 0 40.965000n 0 41.015000n {supply} 45.195000n {supply} 45.245000n 0 45.900000n 0 45.950000n {supply} 46.605000n {supply} 46.655000n 0 47.310000n 0 47.360000n {supply} 50.835000n {supply} 50.885000n 0 51.540000n 0 51.590000n {supply} 52.245000n {supply} 52.295000n 0 55.770000n 0 55.820000n {supply} 57.180000n {supply} 57.230000n 0 57.885000n 0 57.935000n {supply} 58.590000n {supply} 58.640000n 0 59.295000n 0 59.345000n {supply} 61.410000n {supply} 61.460000n 0 62.115000n 0 62.165000n {supply} 62.820000n {supply} 62.870000n 0 65.640000n 0 65.690000n {supply} 67.050000n {supply} 67.100000n 0 68.460000n 0 68.510000n {supply} 69.165000n {supply} 69.215000n 0 69.870000n 0 69.920000n {supply} 71.985000n {supply} 72.035000n 0 72.690000n 0 72.740000n {supply} 73.395000n {supply} 73.445000n 0 74.805000n 0 74.855000n {supply} 76.215000n {supply} 76.265000n 0 76.920000n 0 76.970000n {supply} 78.330000n {supply} 78.380000n 0 81.855000n 0 81.905000n {supply} 84.675000n {supply} 84.725000n 0 86.085000n 0 86.135000n {supply} 87.495000n {supply} 87.545000n 0 88.200000n 0 88.250000n {supply} 90.315000n {supply} 90.365000n 0)
VA2 a2 0 PWL(0.000000n 0 0.780000n 0 0.830000n {supply} 2.895000n {supply} 2.945000n 0 3.600000n 0 3.650000n {supply} 5.010000n {supply} 5.060000n 0 6.420000n 0 6.470000n {supply} 7.125000n {supply} 7.175000n 0 7.830000n 0 7.880000n {supply} 9.945000n {supply} 9.995000n 0 11.355000n 0 11.405000n {supply} 14.175000n {supply} 14.225000n 0 14.880000n 0 14.930000n {supply} 15.585000n {supply} 15.635000n 0 17.700000n 0 17.750000n {supply} 19.110000n {supply} 19.160000n 0 20.520000n 0 20.570000n {supply} 21.225000n {supply} 21.275000n 0 24.750000n 0 24.800000n {supply} 25.455000n {supply} 25.505000n 0 26.160000n 0 26.210000n {supply} 26.865000n {supply} 26.915000n 0 27.570000n 0 27.620000n {supply} 28.980000n {supply} 29.030000n 0 29.685000n 0 29.735000n {supply} 30.390000n {supply} 30.440000n 0 31.095000n 0 31.145000n {supply} 32.505000n {supply} 32.555000n 0 33.915000n 0 33.965000n {supply} 34.620000n {supply} 34.670000n 0 35.325000n 0 35.375000n {supply} 36.735000n {supply} 36.785000n 0 38.850000n 0 38.900000n {supply} 40.965000n {supply} 41.015000n 0 41.670000n 0 41.720000n {supply} 43.080000n {supply} 43.130000n 0 44.490000n 0 44.540000n {supply} 45.195000n {supply} 45.245000n 0 45.900000n 0 45.950000n {supply} 50.835000n {supply} 50.885000n 0 52.950000n 0 53.000000n {supply} 53.655000n {supply} 53.705000n 0 54.360000n 0 54.410000n {supply} 55.065000n {supply} 55.115000n 0 56.475000n 0 56.525000n {supply} 64.230000n {supply} 64.280000n 0 64.935000n 0 64.985000n {supply} 65.640000n {supply} 65.690000n 0 66.345000n 0 66.395000n {supply} 67.050000n {supply} 67.100000n 0 68.460000n 0 68.510000n {supply} 69.870000n {supply} 69.920000n 0 70.575000n 0 70.625000n {supply} 71.280000n {supply} 71.330000n 0 71.985000n 0 72.035000n {supply} 72.690000n {supply} 72.740000n 0 73.395000n 0 73.445000n {supply} 74.100000n {supply} 74.150000n 0 75.510000n 0 75.560000n {supply} 76.215000n {supply} 76.265000n 0 76.920000n 0 76.970000n {supply} 77.625000n {supply} 77.675000n 0 78.330000n 0 78.380000n {supply} 79.740000n {supply} 79.790000n 0 80.445000n 0 80.495000n {supply} 81.150000n {supply} 81.200000n 0 83.265000n 0 83.315000n {supply} 85.380000n {supply} 85.430000n 0 86.085000n 0 86.135000n {supply} 88.200000n {supply} 88.250000n 0 88.905000n 0 88.955000n {supply} 89.610000n {supply} 89.660000n 0 90.315000n 0 90.365000n {supply})
VA3 a3 0 PWL(0.000000n {supply} 0.780000n {supply} 0.830000n 0 2.895000n 0 2.945000n {supply} 3.600000n {supply} 3.650000n 0 4.305000n 0 4.355000n {supply} 5.010000n {supply} 5.060000n 0 5.715000n 0 5.765000n {supply} 6.420000n {supply} 6.470000n 0 8.535000n 0 8.585000n {supply} 11.355000n {supply} 11.405000n 0 14.175000n 0 14.225000n {supply} 16.290000n {supply} 16.340000n 0 18.405000n 0 18.455000n {supply} 19.110000n {supply} 19.160000n 0 19.815000n 0 19.865000n {supply} 25.455000n {supply} 25.505000n 0 27.570000n 0 27.620000n {supply} 29.685000n {supply} 29.735000n 0 31.800000n 0 31.850000n {supply} 33.210000n {supply} 33.260000n 0 35.325000n 0 35.375000n {supply} 36.030000n {supply} 36.080000n 0 37.440000n 0 37.490000n {supply} 40.965000n {supply} 41.015000n 0 42.375000n 0 42.425000n {supply} 45.195000n {supply} 45.245000n 0 46.605000n 0 46.655000n {supply} 47.310000n {supply} 47.360000n 0 48.720000n 0 48.770000n {supply} 52.245000n {supply} 52.295000n 0 54.360000n 0 54.410000n {supply} 55.065000n {supply} 55.115000n 0 57.180000n 0 57.230000n {supply} 63.525000n {supply} 63.575000n 0 64.230000n 0 64.280000n {supply} 64.935000n {supply} 64.985000n 0 65.640000n 0 65.690000n {supply} 66.345000n {supply} 66.395000n 0 68.460000n 0 68.510000n {supply} 69.165000n {supply} 69.215000n 0 71.280000n 0 71.330000n {supply} 71.985000n {supply} 72.035000n 0 73.395000n 0 73.445000n {supply} 74.805000n {supply} 74.855000n 0 75.510000n 0 75.560000n {supply} 76.920000n {supply} 76.970000n 0 81.855000n 0 81.905000n {supply} 82.560000n {supply} 82.610000n 0 83.970000n 0 84.020000n {supply} 84.675000n {supply} 84.725000n 0 85.380000n 0 85.430000n {supply} 86.085000n {supply} 86.135000n 0 87.495000n 0 87.545000n {supply} 89.610000n {supply} 89.660000n 0)
VB0 b0 0 PWL(0.000000n 0 2.895000n 0 2.945000n {supply} 3.600000n {supply} 3.650000n 0 5.010000n 0 5.060000n {supply} 8.535000n {supply} 8.585000n 0 9.240000n 0 9.290000n {supply} 9.945000n {supply} 9.995000n 0 11.355000n 0 11.405000n {supply} 12.765000n {supply} 12.815000n 0 16.290000n 0 16.340000n {supply} 16.995000n {supply} 17.045000n 0 17.700000n 0 17.750000n {supply} 18.405000n {supply} 18.455000n 0 20.520000n 0 20.570000n {supply} 24.045000n {supply} 24.095000n 0 26.160000n 0 26.210000n {supply} 26.865000n {supply} 26.915000n 0 27.570000n 0 27.620000n {supply} 28.275000n {supply} 28.325000n 0 28.980000n 0 29.030000n {supply} 29.685000n {supply} 29.735000n 0 30.390000n 0 30.440000n {supply} 35.325000n {supply} 35.375000n 0 38.850000n 0 38.900000n {supply} 40.965000n {supply} 41.015000n 0 41.670000n 0 41.720000n {supply} 42.375000n {supply} 42.425000n 0 43.080000n 0 43.130000n {supply} 43.785000n {supply} 43.835000n 0 44.490000n 0 44.540000n {supply} 45.195000n {supply} 45.245000n 0 46.605000n 0 46.655000n {supply} 47.310000n {supply} 47.360000n 0 48.015000n 0 48.065000n {supply} 49.425000n {supply} 49.475000n 0 52.245000n 0 52.295000n {supply} 53.655000n {supply} 53.705000n 0 54.360000n 0 54.410000n {supply} 55.770000n {supply} 55.820000n 0 57.180000n 0 57.230000n {supply} 58.590000n {supply} 58.640000n 0 59.295000n 0 59.345000n {supply} 60.000000n {supply} 60.050000n 0 60.705000n 0 60.755000n {supply} 63.525000n {supply} 63.575000n 0 64.230000n 0 64.280000n {supply} 66.345000n {supply} 66.395000n 0 69.165000n 0 69.215000n {supply} 73.395000n {supply} 73.445000n 0 74.100000n 0 74.150000n {supply} 76.215000n {supply} 76.265000n 0 76.920000n 0 76.970000n {supply} 77.625000n {supply} 77.675000n 0 78.330000n 0 78.380000n {supply} 79.035000n {supply} 79.085000n 0 79.740000n 0 79.790000n {supply} 80.445000n {supply} 80.495000n 0 81.855000n 0 81.905000n {supply} 86.790000n {supply} 86.840000n 0 88.200000n 0 88.250000n {supply})
VB1 b1 0 PWL(0.000000n {supply} 1.485000n {supply} 1.535000n 0 3.600000n 0 3.650000n {supply} 4.305000n {supply} 4.355000n 0 5.010000n 0 5.060000n {supply} 5.715000n {supply} 5.765000n 0 6.420000n 0 6.470000n {supply} 7.830000n {supply} 7.880000n 0 8.535000n 0 8.585000n {supply} 9.945000n {supply} 9.995000n 0 12.765000n 0 12.815000n {supply} 14.175000n {supply} 14.225000n 0 14.880000n 0 14.930000n {supply} 15.585000n {supply} 15.635000n 0 16.290000n 0 16.340000n {supply} 16.995000n {supply} 17.045000n 0 18.405000n 0 18.455000n {supply} 19.110000n {supply} 19.160000n 0 19.815000n 0 19.865000n {supply} 21.930000n {supply} 21.980000n 0 22.635000n 0 22.685000n {supply} 23.340000n {supply} 23.390000n 0 24.045000n 0 24.095000n {supply} 25.455000n {supply} 25.505000n 0 26.160000n 0 26.210000n {supply} 27.570000n {supply} 27.620000n 0 28.980000n 0 29.030000n {supply} 30.390000n {supply} 30.440000n 0 32.505000n 0 32.555000n {supply} 34.620000n {supply} 34.670000n 0 38.145000n 0 38.195000n {supply} 39.555000n {supply} 39.605000n 0 43.785000n 0 43.835000n {supply} 44.490000n {supply} 44.540000n 0 46.605000n 0 46.655000n {supply} 48.015000n {supply} 48.065000n 0 49.425000n 0 49.475000n {supply} 50.130000n {supply} 50.180000n 0 50.835000n 0 50.885000n {supply} 52.245000n {supply} 52.295000n 0 53.655000n 0 53.705000n {supply} 54.360000n {supply} 54.410000n 0 55.770000n 0 55.820000n {supply} 57.885000n {supply} 57.935000n 0 58.590000n 0 58.640000n {supply} 59.295000n {supply} 59.345000n 0 62.115000n 0 62.165000n {supply} 62.820000n {supply} 62.870000n 0 63.525000n 0 63.575000n {supply} 64.935000n {supply} 64.985000n 0 65.640000n 0 65.690000n {supply} 67.755000n {supply} 67.805000n 0 68.460000n 0 68.510000n {supply} 70.575000n {supply} 70.625000n 0 71.985000n 0 72.035000n {supply} 78.330000n {supply} 78.380000n 0 81.855000n 0 81.905000n {supply} 86.790000n {supply} 86.840000n 0 87.495000n 0 87.545000n {supply} 88.905000n {supply} 88.955000n 0 89.610000n 0 89.660000n {supply} 90.315000n {supply} 90.365000n 0)
VB2 b2 0 PWL(0.000000n {supply} 0.780000n {supply} 0.830000n 0 1.485000n 0 1.535000n {supply} 4.305000n {supply} 4.355000n 0 5.010000n 0 5.060000n {supply} 6.420000n {supply} 6.470000n 0 9.240000n 0 9.290000n {supply} 9.945000n {supply} 9.995000n 0 10.650000n 0 10.700000n {supply} 14.880000n {supply} 14.930000n 0 15.585000n 0 15.635000n {supply} 16.290000n {supply} 16.340000n 0 17.700000n 0 17.750000n {supply} 19.110000n {supply} 19.160000n 0 19.815000n 0 19.865000n {supply} 20.520000n {supply} 20.570000n 0 21.930000n 0 21.980000n {supply} 22.635000n {supply} 22.685000n 0 23.340000n 0 23.390000n {supply} 24.045000n {supply} 24.095000n 0 24.750000n 0 24.800000n {supply} 31.095000n {supply} 31.145000n 0 33.915000n 0 33.965000n {supply} 34.620000n {supply} 34.670000n 0 35.325000n 0 35.375000n {supply} 36.735000n {supply} 36.785000n 0 38.145000n 0 38.195000n {supply} 39.555000n {supply} 39.605000n 0 40.965000n 0 41.015000n {supply} 41.670000n {supply} 41.720000n 0 42.375000n 0 42.425000n {supply} 45.195000n {supply} 45.245000n 0 46.605000n 0 46.655000n {supply} 49.425000n {supply} 49.475000n 0 51.540000n 0 51.590000n {supply} 52.245000n {supply} 52.295000n 0 53.655000n 0 53.705000n {supply} 57.885000n {supply} 57.935000n 0 59.295000n 0 59.345000n {supply} 60.705000n {supply} 60.755000n 0 61.410000n 0 61.460000n {supply} 63.525000n {supply} 63.575000n 0 64.230000n 0 64.280000n {supply} 67.050000n {supply} 67.100000n 0 68.460000n 0 68.510000n {supply} 69.165000n {supply} 69.215000n 0 69.870000n 0 69.920000n {supply} 70.575000n {supply} 70.625000n 0 71.280000n 0 71.330000n {supply} 72.690000n {supply} 72.740000n 0 73.395000n 0 73.445000n {supply} 74.805000n {supply} 74.855000n 0 75.510000n 0 75.560000n {supply} 76.215000n {supply} 76.265000n 0 77.625000n 0 77.675000n {supply} 78.330000n {supply} 78.380000n 0 80.445000n 0 80.495000n {supply} 81.855000n {supply} 81.905000n 0 82.560000n 0 82.610000n {supply} 83.265000n {supply} 83.315000n 0 83.970000n 0 84.020000n {supply} 85.380000n {supply} 85.430000n 0 86.790000n 0 86.840000n {supply} 88.200000n {supply} 88.250000n 0 88.905000n 0 88.955000n {supply})
VB3 b3 0 PWL(0.000000n {supply} 1.485000n {supply} 1.535000n 0 2.895000n 0 2.945000n {supply} 7.830000n {supply} 7.880000n 0 12.060000n 0 12.110000n {supply} 13.470000n {supply} 13.520000n 0 14.175000n 0 14.225000n {supply} 15.585000n {supply} 15.635000n 0 16.290000n 0 16.340000n {supply} 17.700000n {supply} 17.750000n 0 18.405000n 0 18.455000n {supply} 20.520000n {supply} 20.570000n 0 21.225000n 0 21.275000n {supply} 21.930000n {supply} 21.980000n 0 23.340000n 0 23.390000n {supply} 24.045000n {supply} 24.095000n 0 25.455000n 0 25.505000n {supply} 26.160000n {supply} 26.210000n 0 27.570000n 0 27.620000n {supply} 28.275000n {supply} 28.325000n 0 28.980000n 0 29.030000n {supply} 29.685000n {supply} 29.735000n 0 31.800000n 0 31.850000n {supply} 32.505000n {supply} 32.555000n 0 33.915000n 0 33.965000n {supply} 34.620000n {supply} 34.670000n 0 37.440000n 0 37.490000n {supply} 38.145000n {supply} 38.195000n 0 38.850000n 0 38.900000n {supply} 40.260000n {supply} 40.310000n 0 41.670000n 0 41.720000n {supply} 42.375000n {supply} 42.425000n 0 43.785000n 0 43.835000n {supply} 44.490000n {supply} 44.540000n 0 45.195000n 0 45.245000n {supply} 45.900000n {supply} 45.950000n 0 46.605000n 0 46.655000n {supply} 47.310000n {supply} 47.360000n 0 48.720000n 0 48.770000n {supply} 53.655000n {supply} 53.705000n 0 55.770000n 0 55.820000n {supply} 57.180000n {supply} 57.230000n 0 59.295000n 0 59.345000n {supply} 60.000000n {supply} 60.050000n 0 60.705000n 0 60.755000n {supply} 61.410000n {supply} 61.460000n 0 62.820000n 0 62.870000n {supply} 63.525000n {supply} 63.575000n 0 67.755000n 0 67.805000n {supply} 69.165000n {supply} 69.215000n 0 69.870000n 0 69.920000n {supply} 70.575000n {supply} 70.625000n 0 71.280000n 0 71.330000n {supply} 72.690000n {supply} 72.740000n 0 73.395000n 0 73.445000n {supply} 74.805000n {supply} 74.855000n 0 76.215000n 0 76.265000n {supply} 76.920000n {supply} 76.970000n 0 77.625000n 0 77.675000n {supply} 78.330000n {supply} 78.380000n 0 79.740000n 0 79.790000n {supply} 80.445000n {supply} 80.495000n 0 81.150000n 0 81.200000n {supply} 81.855000n {supply} 81.905000n 0 83.265000n 0 83.315000n {supply} 83.970000n {supply} 84.020000n 0 85.380000n 0 85.430000n {supply} 86.790000n {supply} 86.840000n 0 88.200000n 0 88.250000n {supply} 88.905000n {supply} 88.955000n 0 90.315000n 0 90.365000n {supply})
VCIN cin 0 PWL(0.000000n {supply} 0.780000n {supply} 0.830000n 0 1.485000n 0 1.535000n {supply} 2.895000n {supply} 2.945000n 0 3.600000n 0 3.650000n {supply} 5.010000n {supply} 5.060000n 0 6.420000n 0 6.470000n {supply} 7.830000n {supply} 7.880000n 0 8.535000n 0 8.585000n {supply} 9.240000n {supply} 9.290000n 0 10.650000n 0 10.700000n {supply} 11.355000n {supply} 11.405000n 0 14.175000n 0 14.225000n {supply} 16.995000n {supply} 17.045000n 0 17.700000n 0 17.750000n {supply} 21.225000n {supply} 21.275000n 0 21.930000n 0 21.980000n {supply} 22.635000n {supply} 22.685000n 0 24.045000n 0 24.095000n {supply} 24.750000n {supply} 24.800000n 0 25.455000n 0 25.505000n {supply} 26.160000n {supply} 26.210000n 0 27.570000n 0 27.620000n {supply} 30.390000n {supply} 30.440000n 0 31.800000n 0 31.850000n {supply} 33.210000n {supply} 33.260000n 0 38.145000n 0 38.195000n {supply} 42.375000n {supply} 42.425000n 0 43.785000n 0 43.835000n {supply} 45.195000n {supply} 45.245000n 0 49.425000n 0 49.475000n {supply} 50.130000n {supply} 50.180000n 0 55.770000n 0 55.820000n {supply} 57.180000n {supply} 57.230000n 0 57.885000n 0 57.935000n {supply} 60.705000n {supply} 60.755000n 0 62.115000n 0 62.165000n {supply} 62.820000n {supply} 62.870000n 0 63.525000n 0 63.575000n {supply} 64.230000n {supply} 64.280000n 0 64.935000n 0 64.985000n {supply} 68.460000n {supply} 68.510000n 0 70.575000n 0 70.625000n {supply} 71.280000n {supply} 71.330000n 0 72.690000n 0 72.740000n {supply} 73.395000n {supply} 73.445000n 0 74.805000n 0 74.855000n {supply} 76.215000n {supply} 76.265000n 0 78.330000n 0 78.380000n {supply} 79.035000n {supply} 79.085000n 0 81.150000n 0 81.200000n {supply} 83.265000n {supply} 83.315000n 0 84.675000n 0 84.725000n {supply} 86.790000n {supply} 86.840000n 0 87.495000n 0 87.545000n {supply} 88.905000n {supply} 88.955000n 0 90.315000n 0 90.365000n {supply})

XDUT a0 a1 a2 a3 b0 b1 b2 b3 cin clk q0 q1 q2 q3 qc vddi vddc vddo 0 rca4_reg
* revised F3: handout 20λ/10λ inverter on each registered Sum Q; FO1 measurement load on Cout Q
XLS0 q0 l0 vddl 0 inv
XLS1 q1 l1 vddl 0 inv
XLS2 q2 l2 vddl 0 inv
XLS3 q3 l3 vddl 0 inv
XLCO qc lc vddl 0 inv

.save v(clk) v(xdut.qa0) v(xdut.qa1) v(xdut.qa2) v(xdut.qa3) v(xdut.qb0) v(xdut.qb1) v(xdut.qb2) v(xdut.qb3) v(xdut.qcin) v(xdut.s0) v(xdut.s1) v(xdut.s2) v(xdut.s3) v(xdut.c4) v(q0) v(q1) v(q2) v(q3) v(qc) i(vddi) i(vddc) i(vddo) i(vddl)
.tran 1e-12 92.0025n
.control
run
set curplottitle="Bhargav-2025102032-RCAbase-confirm_T705_c3"
* (no raw file for confirmation runs)
linearize
let nfail = 0
let nchk = 0
let nfreg = 0
let nfcore = 0
let m = mean(v(xdut.s0)[1551,1727])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=1 vec=165 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[2256,2432])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=1 vec=165 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[1551,1727])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=1 vec=165 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[2256,2432])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=1 vec=165 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[1551,1727])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=1 vec=165 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[2256,2432])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=1 vec=165 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[1551,1727])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=1 vec=165 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[2256,2432])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=1 vec=165 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[1551,1727])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=1 vec=165 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[2256,2432])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=1 vec=165 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[2256,2432])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=2 vec=326 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[2961,3137])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=2 vec=326 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[2256,2432])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=2 vec=326 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[2961,3137])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=2 vec=326 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[2256,2432])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=2 vec=326 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[2961,3137])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=2 vec=326 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[2256,2432])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=2 vec=326 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[2961,3137])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=2 vec=326 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[2256,2432])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=2 vec=326 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[2961,3137])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=2 vec=326 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[2961,3137])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=3 vec=325 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[3666,3842])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=3 vec=325 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[2961,3137])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=3 vec=325 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[3666,3842])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=3 vec=325 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[2961,3137])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=3 vec=325 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[3666,3842])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=3 vec=325 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[2961,3137])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=3 vec=325 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[3666,3842])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=3 vec=325 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[2961,3137])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=3 vec=325 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[3666,3842])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=3 vec=325 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[3666,3842])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=4 vec=219 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[4371,4547])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=4 vec=219 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[3666,3842])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=4 vec=219 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[4371,4547])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=4 vec=219 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[3666,3842])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=4 vec=219 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[4371,4547])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=4 vec=219 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[3666,3842])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=4 vec=219 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[4371,4547])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=4 vec=219 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[3666,3842])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=4 vec=219 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[4371,4547])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=4 vec=219 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[4371,4547])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=5 vec=485 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[5076,5252])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=5 vec=485 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[4371,4547])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=5 vec=485 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[5076,5252])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=5 vec=485 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[4371,4547])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=5 vec=485 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[5076,5252])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=5 vec=485 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[4371,4547])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=5 vec=485 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[5076,5252])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=5 vec=485 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[4371,4547])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=5 vec=485 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[5076,5252])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=5 vec=485 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[5076,5252])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=6 vec=398 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[5781,5957])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=6 vec=398 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[5076,5252])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=6 vec=398 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[5781,5957])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=6 vec=398 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[5076,5252])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=6 vec=398 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[5781,5957])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=6 vec=398 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[5076,5252])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=6 vec=398 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[5781,5957])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=6 vec=398 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[5076,5252])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=6 vec=398 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[5781,5957])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=6 vec=398 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[5781,5957])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=7 vec=242 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[6486,6662])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=7 vec=242 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[5781,5957])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=7 vec=242 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[6486,6662])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=7 vec=242 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[5781,5957])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=7 vec=242 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[6486,6662])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=7 vec=242 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[5781,5957])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=7 vec=242 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[6486,6662])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=7 vec=242 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[5781,5957])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=7 vec=242 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[6486,6662])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=7 vec=242 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[6486,6662])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=8 vec=216 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[7191,7367])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=8 vec=216 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[6486,6662])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=8 vec=216 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[7191,7367])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=8 vec=216 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[6486,6662])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=8 vec=216 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[7191,7367])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=8 vec=216 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[6486,6662])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=8 vec=216 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[7191,7367])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=8 vec=216 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[6486,6662])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=8 vec=216 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[7191,7367])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=8 vec=216 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[7191,7367])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=9 vec=436 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[7896,8072])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=9 vec=436 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[7191,7367])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=9 vec=436 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[7896,8072])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=9 vec=436 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[7191,7367])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=9 vec=436 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[7896,8072])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=9 vec=436 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[7191,7367])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=9 vec=436 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[7896,8072])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=9 vec=436 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[7191,7367])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=9 vec=436 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[7896,8072])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=9 vec=436 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[7896,8072])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=10 vec=435 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[8601,8777])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=10 vec=435 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[7896,8072])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=10 vec=435 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[8601,8777])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=10 vec=435 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[7896,8072])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=10 vec=435 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[8601,8777])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=10 vec=435 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[7896,8072])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=10 vec=435 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[8601,8777])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=10 vec=435 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[7896,8072])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=10 vec=435 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[8601,8777])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=10 vec=435 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[8601,8777])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=11 vec=21 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[9306,9482])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=11 vec=21 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[8601,8777])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=11 vec=21 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[9306,9482])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=11 vec=21 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[8601,8777])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=11 vec=21 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[9306,9482])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=11 vec=21 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[8601,8777])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=11 vec=21 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[9306,9482])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=11 vec=21 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[8601,8777])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=11 vec=21 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[9306,9482])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=11 vec=21 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[9306,9482])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=12 vec=302 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[10011,10187])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=12 vec=302 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[9306,9482])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=12 vec=302 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[10011,10187])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=12 vec=302 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[9306,9482])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=12 vec=302 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[10011,10187])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=12 vec=302 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[9306,9482])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=12 vec=302 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[10011,10187])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=12 vec=302 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[9306,9482])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=12 vec=302 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[10011,10187])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=12 vec=302 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[10011,10187])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=13 vec=125 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[10716,10892])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=13 vec=125 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[10011,10187])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=13 vec=125 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[10716,10892])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=13 vec=125 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[10011,10187])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=13 vec=125 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[10716,10892])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=13 vec=125 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[10011,10187])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=13 vec=125 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[10716,10892])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=13 vec=125 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[10011,10187])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=13 vec=125 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[10716,10892])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=13 vec=125 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[10716,10892])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=14 vec=10 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[11421,11597])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=14 vec=10 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[10716,10892])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=14 vec=10 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[11421,11597])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=14 vec=10 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[10716,10892])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=14 vec=10 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[11421,11597])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=14 vec=10 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[10716,10892])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=14 vec=10 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[11421,11597])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=14 vec=10 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[10716,10892])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=14 vec=10 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[11421,11597])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=14 vec=10 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[11421,11597])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=15 vec=328 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[12126,12302])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=15 vec=328 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[11421,11597])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=15 vec=328 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[12126,12302])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=15 vec=328 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[11421,11597])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=15 vec=328 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[12126,12302])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=15 vec=328 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[11421,11597])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=15 vec=328 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[12126,12302])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=15 vec=328 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[11421,11597])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=15 vec=328 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[12126,12302])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=15 vec=328 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[12126,12302])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=16 vec=84 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[12831,13007])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=16 vec=84 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[12126,12302])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=16 vec=84 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[12831,13007])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=16 vec=84 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[12126,12302])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=16 vec=84 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[12831,13007])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=16 vec=84 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[12126,12302])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=16 vec=84 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[12831,13007])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=16 vec=84 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[12126,12302])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=16 vec=84 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[12831,13007])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=16 vec=84 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[12831,13007])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=17 vec=215 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[13536,13712])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=17 vec=215 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[12831,13007])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=17 vec=215 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[13536,13712])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=17 vec=215 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[12831,13007])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=17 vec=215 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[13536,13712])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=17 vec=215 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[12831,13007])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=17 vec=215 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[13536,13712])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=17 vec=215 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[12831,13007])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=17 vec=215 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[13536,13712])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=17 vec=215 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[13536,13712])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=18 vec=231 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[14241,14417])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=18 vec=231 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[13536,13712])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=18 vec=231 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[14241,14417])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=18 vec=231 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[13536,13712])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=18 vec=231 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[14241,14417])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=18 vec=231 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[13536,13712])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=18 vec=231 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[14241,14417])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=18 vec=231 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[13536,13712])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=18 vec=231 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[14241,14417])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=18 vec=231 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[14241,14417])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=19 vec=102 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[14946,15122])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=19 vec=102 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[14241,14417])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=19 vec=102 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[14946,15122])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=19 vec=102 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[14241,14417])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=19 vec=102 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[14946,15122])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=19 vec=102 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[14241,14417])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=19 vec=102 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[14946,15122])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=19 vec=102 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[14241,14417])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=19 vec=102 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[14946,15122])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=19 vec=102 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[14946,15122])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=20 vec=456 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[15651,15827])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=20 vec=456 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[14946,15122])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=20 vec=456 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[15651,15827])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=20 vec=456 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[14946,15122])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=20 vec=456 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[15651,15827])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=20 vec=456 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[14946,15122])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=20 vec=456 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[15651,15827])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=20 vec=456 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[14946,15122])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=20 vec=456 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[15651,15827])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=20 vec=456 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[15651,15827])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=21 vec=429 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[16356,16532])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=21 vec=429 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[15651,15827])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=21 vec=429 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[16356,16532])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=21 vec=429 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[15651,15827])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=21 vec=429 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[16356,16532])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=21 vec=429 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[15651,15827])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=21 vec=429 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[16356,16532])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=21 vec=429 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[15651,15827])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=21 vec=429 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[16356,16532])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=21 vec=429 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[16356,16532])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=22 vec=329 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[17061,17237])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=22 vec=329 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[16356,16532])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=22 vec=329 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[17061,17237])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=22 vec=329 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[16356,16532])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=22 vec=329 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[17061,17237])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=22 vec=329 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[16356,16532])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=22 vec=329 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[17061,17237])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=22 vec=329 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[16356,16532])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=22 vec=329 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[17061,17237])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=22 vec=329 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[17061,17237])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=23 vec=432 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[17766,17942])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=23 vec=432 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[17061,17237])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=23 vec=432 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[17766,17942])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=23 vec=432 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[17061,17237])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=23 vec=432 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[17766,17942])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=23 vec=432 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[17061,17237])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=23 vec=432 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[17766,17942])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=23 vec=432 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[17061,17237])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=23 vec=432 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[17766,17942])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=23 vec=432 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[17766,17942])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=24 vec=130 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[18471,18647])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=24 vec=130 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[17766,17942])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=24 vec=130 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[18471,18647])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=24 vec=130 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[17766,17942])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=24 vec=130 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[18471,18647])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=24 vec=130 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[17766,17942])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=24 vec=130 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[18471,18647])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=24 vec=130 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[17766,17942])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=24 vec=130 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[18471,18647])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=24 vec=130 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[18471,18647])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=25 vec=340 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[19176,19352])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=25 vec=340 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[18471,18647])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=25 vec=340 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[19176,19352])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=25 vec=340 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[18471,18647])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=25 vec=340 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[19176,19352])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=25 vec=340 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[18471,18647])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=25 vec=340 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[19176,19352])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=25 vec=340 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[18471,18647])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=25 vec=340 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[19176,19352])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=25 vec=340 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[19176,19352])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=26 vec=494 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[19881,20057])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=26 vec=494 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[19176,19352])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=26 vec=494 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[19881,20057])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=26 vec=494 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[19176,19352])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=26 vec=494 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[19881,20057])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=26 vec=494 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[19176,19352])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=26 vec=494 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[19881,20057])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=26 vec=494 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[19176,19352])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=26 vec=494 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[19881,20057])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=26 vec=494 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[19881,20057])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=27 vec=385 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[20586,20762])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=27 vec=385 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[19881,20057])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=27 vec=385 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[20586,20762])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=27 vec=385 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[19881,20057])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=27 vec=385 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[20586,20762])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=27 vec=385 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[19881,20057])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=27 vec=385 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[20586,20762])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=27 vec=385 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[19881,20057])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=27 vec=385 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[20586,20762])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=27 vec=385 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[20586,20762])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=28 vec=488 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[21291,21467])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=28 vec=488 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[20586,20762])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=28 vec=488 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[21291,21467])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=28 vec=488 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[20586,20762])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=28 vec=488 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[21291,21467])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=28 vec=488 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[20586,20762])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=28 vec=488 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[21291,21467])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=28 vec=488 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[20586,20762])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=28 vec=488 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[21291,21467])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=28 vec=488 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[21291,21467])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=29 vec=317 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[21996,22172])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=29 vec=317 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[21291,21467])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=29 vec=317 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[21996,22172])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=29 vec=317 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[21291,21467])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=29 vec=317 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[21996,22172])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=29 vec=317 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[21291,21467])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=29 vec=317 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[21996,22172])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=29 vec=317 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[21291,21467])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=29 vec=317 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[21996,22172])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=29 vec=317 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[21996,22172])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=30 vec=186 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[22701,22877])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=30 vec=186 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[21996,22172])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=30 vec=186 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[22701,22877])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=30 vec=186 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[21996,22172])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=30 vec=186 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[22701,22877])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=30 vec=186 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[21996,22172])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=30 vec=186 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[22701,22877])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=30 vec=186 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[21996,22172])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=30 vec=186 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[22701,22877])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=30 vec=186 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[22701,22877])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=31 vec=345 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[23406,23582])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=31 vec=345 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[22701,22877])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=31 vec=345 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[23406,23582])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=31 vec=345 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[22701,22877])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=31 vec=345 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[23406,23582])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=31 vec=345 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[22701,22877])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=31 vec=345 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[23406,23582])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=31 vec=345 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[22701,22877])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=31 vec=345 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[23406,23582])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=31 vec=345 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[23406,23582])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=32 vec=57 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[24111,24287])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=32 vec=57 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[23406,23582])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=32 vec=57 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[24111,24287])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=32 vec=57 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[23406,23582])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=32 vec=57 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[24111,24287])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=32 vec=57 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[23406,23582])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=32 vec=57 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[24111,24287])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=32 vec=57 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[23406,23582])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=32 vec=57 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[24111,24287])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=32 vec=57 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[24111,24287])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=33 vec=217 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[24816,24992])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=33 vec=217 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[24111,24287])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=33 vec=217 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[24816,24992])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=33 vec=217 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[24111,24287])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=33 vec=217 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[24816,24992])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=33 vec=217 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[24111,24287])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=33 vec=217 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[24816,24992])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=33 vec=217 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[24111,24287])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=33 vec=217 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[24816,24992])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=33 vec=217 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[24816,24992])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=34 vec=296 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[25521,25697])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=34 vec=296 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[24816,24992])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=34 vec=296 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[25521,25697])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=34 vec=296 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[24816,24992])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=34 vec=296 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[25521,25697])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=34 vec=296 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[24816,24992])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=34 vec=296 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[25521,25697])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=34 vec=296 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[24816,24992])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=34 vec=296 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[25521,25697])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=34 vec=296 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[25521,25697])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=35 vec=110 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[26226,26402])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=35 vec=110 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[25521,25697])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=35 vec=110 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[26226,26402])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=35 vec=110 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[25521,25697])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=35 vec=110 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[26226,26402])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=35 vec=110 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[25521,25697])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=35 vec=110 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[26226,26402])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=35 vec=110 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[25521,25697])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=35 vec=110 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[26226,26402])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=35 vec=110 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[26226,26402])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=36 vec=449 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[26931,27107])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=36 vec=449 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[26226,26402])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=36 vec=449 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[26931,27107])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=36 vec=449 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[26226,26402])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=36 vec=449 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[26931,27107])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=36 vec=449 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[26226,26402])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=36 vec=449 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[26931,27107])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=36 vec=449 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[26226,26402])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=36 vec=449 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[26931,27107])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=36 vec=449 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[26931,27107])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=37 vec=116 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[27636,27812])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=37 vec=116 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[26931,27107])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=37 vec=116 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[27636,27812])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=37 vec=116 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[26931,27107])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=37 vec=116 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[27636,27812])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=37 vec=116 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[26931,27107])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=37 vec=116 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[27636,27812])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=37 vec=116 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[26931,27107])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=37 vec=116 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[27636,27812])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=37 vec=116 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[27636,27812])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=38 vec=99 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[28341,28517])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=38 vec=99 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[27636,27812])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=38 vec=99 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[28341,28517])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=38 vec=99 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[27636,27812])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=38 vec=99 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[28341,28517])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=38 vec=99 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[27636,27812])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=38 vec=99 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[28341,28517])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=38 vec=99 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[27636,27812])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=38 vec=99 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[28341,28517])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=38 vec=99 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[28341,28517])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=39 vec=476 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[29046,29222])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=39 vec=476 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[28341,28517])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=39 vec=476 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[29046,29222])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=39 vec=476 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[28341,28517])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=39 vec=476 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[29046,29222])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=39 vec=476 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[28341,28517])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=39 vec=476 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[29046,29222])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=39 vec=476 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[28341,28517])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=39 vec=476 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[29046,29222])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=39 vec=476 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[29046,29222])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=40 vec=332 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[29751,29927])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=40 vec=332 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[29046,29222])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=40 vec=332 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[29751,29927])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=40 vec=332 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[29046,29222])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=40 vec=332 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[29751,29927])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=40 vec=332 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[29046,29222])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=40 vec=332 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[29751,29927])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=40 vec=332 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[29046,29222])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=40 vec=332 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[29751,29927])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=40 vec=332 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[29751,29927])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=41 vec=504 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[30456,30632])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=41 vec=504 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[29751,29927])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=41 vec=504 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[30456,30632])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=41 vec=504 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[29751,29927])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=41 vec=504 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[30456,30632])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=41 vec=504 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[29751,29927])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=41 vec=504 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[30456,30632])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=41 vec=504 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[29751,29927])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=41 vec=504 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[30456,30632])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=41 vec=504 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[30456,30632])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=42 vec=358 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[31161,31337])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=42 vec=358 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[30456,30632])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=42 vec=358 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[31161,31337])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=42 vec=358 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[30456,30632])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=42 vec=358 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[31161,31337])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=42 vec=358 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[30456,30632])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=42 vec=358 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[31161,31337])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=42 vec=358 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[30456,30632])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=42 vec=358 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[31161,31337])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=42 vec=358 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[31161,31337])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=43 vec=80 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[31866,32042])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=43 vec=80 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[31161,31337])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=43 vec=80 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[31866,32042])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=43 vec=80 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[31161,31337])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=43 vec=80 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[31866,32042])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=43 vec=80 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[31161,31337])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=43 vec=80 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[31866,32042])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=43 vec=80 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[31161,31337])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=43 vec=80 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[31866,32042])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=43 vec=80 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[31866,32042])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=44 vec=23 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[32571,32747])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=44 vec=23 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[31866,32042])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=44 vec=23 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[32571,32747])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=44 vec=23 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[31866,32042])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=44 vec=23 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[32571,32747])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=44 vec=23 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[31866,32042])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=44 vec=23 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[32571,32747])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=44 vec=23 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[31866,32042])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=44 vec=23 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[32571,32747])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=44 vec=23 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[32571,32747])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=45 vec=412 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[33276,33452])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=45 vec=412 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[32571,32747])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=45 vec=412 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[33276,33452])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=45 vec=412 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[32571,32747])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=45 vec=412 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[33276,33452])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=45 vec=412 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[32571,32747])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=45 vec=412 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[33276,33452])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=45 vec=412 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[32571,32747])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=45 vec=412 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[33276,33452])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=45 vec=412 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[33276,33452])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=46 vec=315 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[33981,34157])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=46 vec=315 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[33276,33452])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=46 vec=315 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[33981,34157])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=46 vec=315 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[33276,33452])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=46 vec=315 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[33981,34157])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=46 vec=315 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[33276,33452])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=46 vec=315 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[33981,34157])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=46 vec=315 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[33276,33452])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=46 vec=315 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[33981,34157])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=46 vec=315 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[33981,34157])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=47 vec=50 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[34686,34862])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=47 vec=50 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[33981,34157])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=47 vec=50 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[34686,34862])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=47 vec=50 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[33981,34157])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=47 vec=50 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[34686,34862])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=47 vec=50 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[33981,34157])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=47 vec=50 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[34686,34862])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=47 vec=50 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[33981,34157])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=47 vec=50 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[34686,34862])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=47 vec=50 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[34686,34862])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=48 vec=246 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[35391,35567])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=48 vec=246 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[34686,34862])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=48 vec=246 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[35391,35567])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=48 vec=246 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[34686,34862])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=48 vec=246 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[35391,35567])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=48 vec=246 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[34686,34862])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=48 vec=246 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[35391,35567])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=48 vec=246 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[34686,34862])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=48 vec=246 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[35391,35567])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=48 vec=246 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[35391,35567])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=49 vec=18 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[36096,36272])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=49 vec=18 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[35391,35567])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=49 vec=18 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[36096,36272])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=49 vec=18 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[35391,35567])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=49 vec=18 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[36096,36272])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=49 vec=18 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[35391,35567])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=49 vec=18 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[36096,36272])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=49 vec=18 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[35391,35567])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=49 vec=18 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[36096,36272])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=49 vec=18 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[36096,36272])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=50 vec=76 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[36801,36977])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=50 vec=76 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[36096,36272])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=50 vec=76 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[36801,36977])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=50 vec=76 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[36096,36272])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=50 vec=76 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[36801,36977])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=50 vec=76 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[36096,36272])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=50 vec=76 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[36801,36977])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=50 vec=76 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[36096,36272])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=50 vec=76 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[36801,36977])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=50 vec=76 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[36801,36977])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=51 vec=69 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[37506,37682])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=51 vec=69 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[36801,36977])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=51 vec=69 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[37506,37682])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=51 vec=69 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[36801,36977])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=51 vec=69 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[37506,37682])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=51 vec=69 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[36801,36977])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=51 vec=69 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[37506,37682])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=51 vec=69 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[36801,36977])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=51 vec=69 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[37506,37682])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=51 vec=69 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[37506,37682])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=52 vec=1 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[38211,38387])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=52 vec=1 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[37506,37682])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=52 vec=1 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[38211,38387])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=52 vec=1 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[37506,37682])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=52 vec=1 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[38211,38387])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=52 vec=1 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[37506,37682])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=52 vec=1 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[38211,38387])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=52 vec=1 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[37506,37682])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=52 vec=1 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[38211,38387])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=52 vec=1 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[38211,38387])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=53 vec=137 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[38916,39092])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=53 vec=137 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[38211,38387])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=53 vec=137 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[38916,39092])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=53 vec=137 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[38211,38387])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=53 vec=137 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[38916,39092])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=53 vec=137 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[38211,38387])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=53 vec=137 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[38916,39092])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=53 vec=137 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[38211,38387])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=53 vec=137 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[38916,39092])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=53 vec=137 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[38916,39092])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=54 vec=360 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[39621,39797])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=54 vec=360 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[38916,39092])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=54 vec=360 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[39621,39797])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=54 vec=360 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[38916,39092])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=54 vec=360 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[39621,39797])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=54 vec=360 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[38916,39092])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=54 vec=360 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[39621,39797])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=54 vec=360 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[38916,39092])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=54 vec=360 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[39621,39797])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=54 vec=360 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[39621,39797])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=55 vec=511 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[40326,40502])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=55 vec=511 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[39621,39797])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=55 vec=511 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[40326,40502])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=55 vec=511 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[39621,39797])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=55 vec=511 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[40326,40502])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=55 vec=511 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[39621,39797])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=55 vec=511 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[40326,40502])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=55 vec=511 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[39621,39797])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=55 vec=511 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[40326,40502])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=55 vec=511 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[40326,40502])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=56 vec=415 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[41031,41207])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=56 vec=415 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[40326,40502])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=56 vec=415 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[41031,41207])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=56 vec=415 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[40326,40502])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=56 vec=415 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[41031,41207])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=56 vec=415 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[40326,40502])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=56 vec=415 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[41031,41207])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=56 vec=415 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[40326,40502])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=56 vec=415 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[41031,41207])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=56 vec=415 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[41031,41207])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=57 vec=284 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[41736,41912])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=57 vec=284 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[41031,41207])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=57 vec=284 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[41736,41912])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=57 vec=284 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[41031,41207])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=57 vec=284 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[41736,41912])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=57 vec=284 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[41031,41207])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=57 vec=284 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[41736,41912])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=57 vec=284 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[41031,41207])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=57 vec=284 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[41736,41912])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=57 vec=284 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[41736,41912])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=58 vec=322 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[42441,42617])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=58 vec=322 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[41736,41912])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=58 vec=322 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[42441,42617])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=58 vec=322 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[41736,41912])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=58 vec=322 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[42441,42617])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=58 vec=322 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[41736,41912])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=58 vec=322 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[42441,42617])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=58 vec=322 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[41736,41912])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=58 vec=322 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[42441,42617])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=58 vec=322 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[42441,42617])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=59 vec=406 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[43146,43322])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=59 vec=406 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[42441,42617])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=59 vec=406 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[43146,43322])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=59 vec=406 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[42441,42617])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=59 vec=406 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[43146,43322])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=59 vec=406 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[42441,42617])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=59 vec=406 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[43146,43322])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=59 vec=406 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[42441,42617])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=59 vec=406 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[43146,43322])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=59 vec=406 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[43146,43322])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=60 vec=79 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[43851,44027])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=60 vec=79 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[43146,43322])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=60 vec=79 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[43851,44027])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=60 vec=79 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[43146,43322])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=60 vec=79 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[43851,44027])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=60 vec=79 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[43146,43322])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=60 vec=79 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[43851,44027])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=60 vec=79 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[43146,43322])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=60 vec=79 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[43851,44027])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=60 vec=79 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[43851,44027])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=61 vec=91 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[44556,44732])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=61 vec=91 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[43851,44027])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=61 vec=91 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[44556,44732])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=61 vec=91 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[43851,44027])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=61 vec=91 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[44556,44732])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=61 vec=91 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[43851,44027])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=61 vec=91 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[44556,44732])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=61 vec=91 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[43851,44027])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=61 vec=91 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[44556,44732])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=61 vec=91 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[44556,44732])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=62 vec=490 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[45261,45437])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=62 vec=490 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[44556,44732])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=62 vec=490 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[45261,45437])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=62 vec=490 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[44556,44732])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=62 vec=490 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[45261,45437])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=62 vec=490 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[44556,44732])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=62 vec=490 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[45261,45437])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=62 vec=490 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[44556,44732])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=62 vec=490 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[45261,45437])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=62 vec=490 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[45261,45437])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=63 vec=351 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[45966,46142])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=63 vec=351 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[45261,45437])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=63 vec=351 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[45966,46142])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=63 vec=351 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[45261,45437])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=63 vec=351 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[45966,46142])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=63 vec=351 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[45261,45437])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=63 vec=351 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[45966,46142])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=63 vec=351 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[45261,45437])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=63 vec=351 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[45966,46142])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=63 vec=351 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[45966,46142])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=64 vec=128 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[46671,46847])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=64 vec=128 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[45966,46142])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=64 vec=128 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[46671,46847])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=64 vec=128 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[45966,46142])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=64 vec=128 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[46671,46847])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=64 vec=128 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[45966,46142])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=64 vec=128 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[46671,46847])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=64 vec=128 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[45966,46142])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=64 vec=128 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[46671,46847])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=64 vec=128 reg c4 expected=0 measured=$&m"
end
echo "CHKVEC k=64 vec=128 done"
let m = mean(v(xdut.s0)[46671,46847])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=65 vec=6 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[47376,47552])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=65 vec=6 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[46671,46847])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=65 vec=6 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[47376,47552])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=65 vec=6 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[46671,46847])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=65 vec=6 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[47376,47552])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=65 vec=6 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[46671,46847])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=65 vec=6 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[47376,47552])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=65 vec=6 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[46671,46847])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=65 vec=6 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[47376,47552])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=65 vec=6 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[47376,47552])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=66 vec=253 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[48081,48257])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=66 vec=253 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[47376,47552])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=66 vec=253 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[48081,48257])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=66 vec=253 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[47376,47552])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=66 vec=253 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[48081,48257])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=66 vec=253 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[47376,47552])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=66 vec=253 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[48081,48257])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=66 vec=253 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[47376,47552])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=66 vec=253 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[48081,48257])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=66 vec=253 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[48081,48257])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=67 vec=103 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[48786,48962])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=67 vec=103 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[48081,48257])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=67 vec=103 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[48786,48962])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=67 vec=103 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[48081,48257])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=67 vec=103 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[48786,48962])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=67 vec=103 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[48081,48257])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=67 vec=103 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[48786,48962])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=67 vec=103 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[48081,48257])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=67 vec=103 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[48786,48962])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=67 vec=103 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[48786,48962])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=68 vec=86 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[49491,49667])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=68 vec=86 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[48786,48962])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=68 vec=86 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[49491,49667])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=68 vec=86 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[48786,48962])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=68 vec=86 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[49491,49667])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=68 vec=86 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[48786,48962])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=68 vec=86 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[49491,49667])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=68 vec=86 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[48786,48962])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=68 vec=86 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[49491,49667])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=68 vec=86 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[49491,49667])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=69 vec=222 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[50196,50372])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=69 vec=222 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[49491,49667])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=69 vec=222 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[50196,50372])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=69 vec=222 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[49491,49667])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=69 vec=222 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[50196,50372])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=69 vec=222 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[49491,49667])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=69 vec=222 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[50196,50372])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=69 vec=222 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[49491,49667])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=69 vec=222 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[50196,50372])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=69 vec=222 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[50196,50372])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=70 vec=430 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[50901,51077])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=70 vec=430 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[50196,50372])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=70 vec=430 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[50901,51077])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=70 vec=430 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[50196,50372])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=70 vec=430 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[50901,51077])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=70 vec=430 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[50196,50372])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=70 vec=430 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[50901,51077])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=70 vec=430 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[50196,50372])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=70 vec=430 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[50901,51077])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=70 vec=430 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[50901,51077])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=71 vec=142 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[51606,51782])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=71 vec=142 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[50901,51077])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=71 vec=142 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[51606,51782])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=71 vec=142 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[50901,51077])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=71 vec=142 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[51606,51782])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=71 vec=142 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[50901,51077])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=71 vec=142 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[51606,51782])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=71 vec=142 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[50901,51077])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=71 vec=142 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[51606,51782])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=71 vec=142 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[51606,51782])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=72 vec=169 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[52311,52487])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=72 vec=169 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[51606,51782])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=72 vec=169 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[52311,52487])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=72 vec=169 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[51606,51782])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=72 vec=169 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[52311,52487])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=72 vec=169 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[51606,51782])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=72 vec=169 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[52311,52487])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=72 vec=169 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[51606,51782])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=72 vec=169 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[52311,52487])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=72 vec=169 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[52311,52487])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=73 vec=234 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[53016,53192])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=73 vec=234 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[52311,52487])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=73 vec=234 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[53016,53192])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=73 vec=234 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[52311,52487])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=73 vec=234 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[53016,53192])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=73 vec=234 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[52311,52487])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=73 vec=234 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[53016,53192])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=73 vec=234 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[52311,52487])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=73 vec=234 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[53016,53192])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=73 vec=234 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[53016,53192])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=74 vec=144 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[53721,53897])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=74 vec=144 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[53016,53192])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=74 vec=144 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[53721,53897])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=74 vec=144 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[53016,53192])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=74 vec=144 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[53721,53897])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=74 vec=144 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[53016,53192])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=74 vec=144 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[53721,53897])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=74 vec=144 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[53016,53192])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=74 vec=144 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[53721,53897])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=74 vec=144 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[53721,53897])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=75 vec=149 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[54426,54602])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=75 vec=149 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[53721,53897])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=75 vec=149 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[54426,54602])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=75 vec=149 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[53721,53897])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=75 vec=149 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[54426,54602])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=75 vec=149 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[53721,53897])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=75 vec=149 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[54426,54602])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=75 vec=149 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[53721,53897])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=75 vec=149 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[54426,54602])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=75 vec=149 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[54426,54602])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=76 vec=96 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[55131,55307])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=76 vec=96 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[54426,54602])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=76 vec=96 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[55131,55307])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=76 vec=96 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[54426,54602])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=76 vec=96 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[55131,55307])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=76 vec=96 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[54426,54602])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=76 vec=96 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[55131,55307])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=76 vec=96 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[54426,54602])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=76 vec=96 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[55131,55307])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=76 vec=96 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[55131,55307])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=77 vec=92 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[55836,56012])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=77 vec=92 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[55131,55307])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=77 vec=92 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[55836,56012])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=77 vec=92 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[55131,55307])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=77 vec=92 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[55836,56012])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=77 vec=92 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[55131,55307])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=77 vec=92 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[55836,56012])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=77 vec=92 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[55131,55307])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=77 vec=92 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[55836,56012])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=77 vec=92 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[55836,56012])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=78 vec=81 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[56541,56717])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=78 vec=81 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[55836,56012])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=78 vec=81 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[56541,56717])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=78 vec=81 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[55836,56012])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=78 vec=81 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[56541,56717])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=78 vec=81 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[55836,56012])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=78 vec=81 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[56541,56717])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=78 vec=81 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[55836,56012])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=78 vec=81 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[56541,56717])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=78 vec=81 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[56541,56717])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=79 vec=483 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[57246,57422])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=79 vec=483 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[56541,56717])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=79 vec=483 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[57246,57422])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=79 vec=483 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[56541,56717])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=79 vec=483 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[57246,57422])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=79 vec=483 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[56541,56717])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=79 vec=483 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[57246,57422])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=79 vec=483 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[56541,56717])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=79 vec=483 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[57246,57422])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=79 vec=483 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[57246,57422])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=80 vec=487 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[57951,58127])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=80 vec=487 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[57246,57422])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=80 vec=487 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[57951,58127])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=80 vec=487 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[57246,57422])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=80 vec=487 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[57951,58127])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=80 vec=487 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[57246,57422])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=80 vec=487 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[57951,58127])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=80 vec=487 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[57246,57422])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=80 vec=487 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[57951,58127])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=80 vec=487 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[57951,58127])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=81 vec=124 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[58656,58832])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=81 vec=124 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[57951,58127])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=81 vec=124 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[58656,58832])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=81 vec=124 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[57951,58127])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=81 vec=124 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[58656,58832])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=81 vec=124 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[57951,58127])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=81 vec=124 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[58656,58832])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=81 vec=124 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[57951,58127])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=81 vec=124 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[58656,58832])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=81 vec=124 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[58656,58832])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=82 vec=286 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[59361,59537])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=82 vec=286 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[58656,58832])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=82 vec=286 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[59361,59537])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=82 vec=286 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[58656,58832])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=82 vec=286 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[59361,59537])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=82 vec=286 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[58656,58832])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=82 vec=286 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[59361,59537])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=82 vec=286 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[58656,58832])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=82 vec=286 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[59361,59537])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=82 vec=286 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[59361,59537])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=83 vec=300 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[60066,60242])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=83 vec=300 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[59361,59537])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=83 vec=300 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[60066,60242])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=83 vec=300 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[59361,59537])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=83 vec=300 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[60066,60242])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=83 vec=300 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[59361,59537])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=83 vec=300 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[60066,60242])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=83 vec=300 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[59361,59537])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=83 vec=300 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[60066,60242])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=83 vec=300 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[60066,60242])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=84 vec=479 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[60771,60947])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=84 vec=479 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[60066,60242])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=84 vec=479 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[60771,60947])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=84 vec=479 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[60066,60242])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=84 vec=479 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[60771,60947])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=84 vec=479 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[60066,60242])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=84 vec=479 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[60771,60947])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=84 vec=479 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[60066,60242])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=84 vec=479 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[60771,60947])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=84 vec=479 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[60771,60947])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=85 vec=334 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[61476,61652])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=85 vec=334 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[60771,60947])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=85 vec=334 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[61476,61652])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=85 vec=334 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[60771,60947])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=85 vec=334 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[61476,61652])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=85 vec=334 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[60771,60947])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=85 vec=334 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[61476,61652])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=85 vec=334 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[60771,60947])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=85 vec=334 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[61476,61652])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=85 vec=334 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[61476,61652])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=86 vec=158 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[62181,62357])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=86 vec=158 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[61476,61652])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=86 vec=158 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[62181,62357])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=86 vec=158 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[61476,61652])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=86 vec=158 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[62181,62357])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=86 vec=158 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[61476,61652])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=86 vec=158 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[62181,62357])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=86 vec=158 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[61476,61652])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=86 vec=158 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[62181,62357])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=86 vec=158 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[62181,62357])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=87 vec=93 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[62886,63062])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=87 vec=93 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[62181,62357])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=87 vec=93 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[62886,63062])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=87 vec=93 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[62181,62357])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=87 vec=93 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[62886,63062])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=87 vec=93 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[62181,62357])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=87 vec=93 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[62886,63062])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=87 vec=93 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[62181,62357])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=87 vec=93 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[62886,63062])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=87 vec=93 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[62886,63062])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=88 vec=382 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[63591,63767])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=88 vec=382 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[62886,63062])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=88 vec=382 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[63591,63767])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=88 vec=382 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[62886,63062])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=88 vec=382 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[63591,63767])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=88 vec=382 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[62886,63062])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=88 vec=382 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[63591,63767])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=88 vec=382 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[62886,63062])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=88 vec=382 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[63591,63767])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=88 vec=382 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[63591,63767])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=89 vec=220 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[64296,64472])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=89 vec=220 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[63591,63767])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=89 vec=220 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[64296,64472])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=89 vec=220 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[63591,63767])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=89 vec=220 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[64296,64472])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=89 vec=220 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[63591,63767])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=89 vec=220 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[64296,64472])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=89 vec=220 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[63591,63767])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=89 vec=220 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[64296,64472])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=89 vec=220 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[64296,64472])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=90 vec=293 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[65001,65177])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=90 vec=293 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[64296,64472])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=90 vec=293 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[65001,65177])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=90 vec=293 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[64296,64472])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=90 vec=293 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[65001,65177])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=90 vec=293 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[64296,64472])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=90 vec=293 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[65001,65177])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=90 vec=293 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[64296,64472])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=90 vec=293 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[65001,65177])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=90 vec=293 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[65001,65177])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=91 vec=121 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[65706,65882])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=91 vec=121 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[65001,65177])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=91 vec=121 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[65706,65882])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=91 vec=121 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[65001,65177])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=91 vec=121 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[65706,65882])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=91 vec=121 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[65001,65177])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=91 vec=121 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[65706,65882])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=91 vec=121 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[65001,65177])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=91 vec=121 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[65706,65882])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=91 vec=121 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[65706,65882])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=92 vec=341 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[66411,66587])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=92 vec=341 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[65706,65882])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=92 vec=341 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[66411,66587])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=92 vec=341 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[65706,65882])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=92 vec=341 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[66411,66587])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=92 vec=341 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[65706,65882])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=92 vec=341 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[66411,66587])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=92 vec=341 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[65706,65882])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=92 vec=341 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[66411,66587])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=92 vec=341 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[66411,66587])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=93 vec=378 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[67116,67292])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=93 vec=378 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[66411,66587])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=93 vec=378 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[67116,67292])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=93 vec=378 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[66411,66587])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=93 vec=378 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[67116,67292])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=93 vec=378 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[66411,66587])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=93 vec=378 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[67116,67292])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=93 vec=378 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[66411,66587])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=93 vec=378 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[67116,67292])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=93 vec=378 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[67116,67292])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=94 vec=359 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[67821,67997])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=94 vec=359 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[67116,67292])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=94 vec=359 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[67821,67997])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=94 vec=359 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[67116,67292])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=94 vec=359 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[67821,67997])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=94 vec=359 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[67116,67292])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=94 vec=359 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[67821,67997])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=94 vec=359 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[67116,67292])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=94 vec=359 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[67821,67997])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=94 vec=359 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[67821,67997])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=95 vec=289 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[68526,68702])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=95 vec=289 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[67821,67997])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=95 vec=289 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[68526,68702])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=95 vec=289 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[67821,67997])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=95 vec=289 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[68526,68702])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=95 vec=289 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[67821,67997])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=95 vec=289 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[68526,68702])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=95 vec=289 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[67821,67997])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=95 vec=289 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[68526,68702])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=95 vec=289 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[68526,68702])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=96 vec=384 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[69231,69407])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=96 vec=384 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[68526,68702])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=96 vec=384 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[69231,69407])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=96 vec=384 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[68526,68702])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=96 vec=384 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[69231,69407])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=96 vec=384 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[68526,68702])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=96 vec=384 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[69231,69407])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=96 vec=384 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[68526,68702])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=96 vec=384 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[69231,69407])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=96 vec=384 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[69231,69407])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=97 vec=238 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[69936,70112])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=97 vec=238 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[69231,69407])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=97 vec=238 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[69936,70112])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=97 vec=238 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[69231,69407])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=97 vec=238 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[69936,70112])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=97 vec=238 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[69231,69407])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=97 vec=238 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[69936,70112])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=97 vec=238 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[69231,69407])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=97 vec=238 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[69936,70112])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=97 vec=238 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[69936,70112])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=98 vec=53 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[70641,70817])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=98 vec=53 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[69936,70112])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=98 vec=53 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[70641,70817])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=98 vec=53 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[69936,70112])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=98 vec=53 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[70641,70817])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=98 vec=53 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[69936,70112])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=98 vec=53 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[70641,70817])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=98 vec=53 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[69936,70112])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=98 vec=53 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[70641,70817])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=98 vec=53 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[70641,70817])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=99 vec=243 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[71346,71522])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=99 vec=243 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[70641,70817])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=99 vec=243 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[71346,71522])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=99 vec=243 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[70641,70817])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=99 vec=243 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[71346,71522])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=99 vec=243 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[70641,70817])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=99 vec=243 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[71346,71522])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=99 vec=243 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[70641,70817])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=99 vec=243 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[71346,71522])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=99 vec=243 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[71346,71522])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=100 vec=278 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[72051,72227])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=100 vec=278 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[71346,71522])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=100 vec=278 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[72051,72227])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=100 vec=278 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[71346,71522])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=100 vec=278 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[72051,72227])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=100 vec=278 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[71346,71522])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=100 vec=278 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[72051,72227])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=100 vec=278 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[71346,71522])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=100 vec=278 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[72051,72227])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=100 vec=278 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[72051,72227])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=101 vec=218 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[72756,72932])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=101 vec=218 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[72051,72227])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=101 vec=218 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[72756,72932])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=101 vec=218 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[72051,72227])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=101 vec=218 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[72756,72932])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=101 vec=218 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[72051,72227])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=101 vec=218 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[72756,72932])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=101 vec=218 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[72051,72227])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=101 vec=218 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[72756,72932])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=101 vec=218 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[72756,72932])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=102 vec=244 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[73461,73637])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=102 vec=244 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[72756,72932])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=102 vec=244 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[73461,73637])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=102 vec=244 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[72756,72932])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=102 vec=244 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[73461,73637])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=102 vec=244 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[72756,72932])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=102 vec=244 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[73461,73637])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=102 vec=244 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[72756,72932])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=102 vec=244 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[73461,73637])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=102 vec=244 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[73461,73637])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=103 vec=307 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[74166,74342])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=103 vec=307 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[73461,73637])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=103 vec=307 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[74166,74342])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=103 vec=307 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[73461,73637])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=103 vec=307 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[74166,74342])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=103 vec=307 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[73461,73637])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=103 vec=307 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[74166,74342])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=103 vec=307 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[73461,73637])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=103 vec=307 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[74166,74342])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=103 vec=307 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[74166,74342])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=104 vec=237 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[74871,75047])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=104 vec=237 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[74166,74342])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=104 vec=237 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[74871,75047])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=104 vec=237 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[74166,74342])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=104 vec=237 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[74871,75047])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=104 vec=237 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[74166,74342])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=104 vec=237 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[74871,75047])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=104 vec=237 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[74166,74342])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=104 vec=237 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[74871,75047])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=104 vec=237 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[74871,75047])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=105 vec=249 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[75576,75752])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=105 vec=249 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[74871,75047])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=105 vec=249 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[75576,75752])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=105 vec=249 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[74871,75047])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=105 vec=249 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[75576,75752])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=105 vec=249 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[74871,75047])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=105 vec=249 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[75576,75752])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=105 vec=249 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[74871,75047])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=105 vec=249 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[75576,75752])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=105 vec=249 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[75576,75752])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=106 vec=306 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[76281,76457])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=106 vec=306 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[75576,75752])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=106 vec=306 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[76281,76457])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=106 vec=306 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[75576,75752])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=106 vec=306 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[76281,76457])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=106 vec=306 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[75576,75752])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=106 vec=306 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[76281,76457])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=106 vec=306 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[75576,75752])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=106 vec=306 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[76281,76457])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=106 vec=306 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[76281,76457])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=107 vec=383 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[76986,77162])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=107 vec=383 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[76281,76457])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=107 vec=383 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[76986,77162])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=107 vec=383 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[76281,76457])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=107 vec=383 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[76986,77162])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=107 vec=383 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[76281,76457])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=107 vec=383 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[76986,77162])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=107 vec=383 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[76281,76457])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=107 vec=383 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[76986,77162])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=107 vec=383 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[76986,77162])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=108 vec=168 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[77691,77867])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=108 vec=168 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[76986,77162])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=108 vec=168 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[77691,77867])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=108 vec=168 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[76986,77162])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=108 vec=168 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[77691,77867])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=108 vec=168 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[76986,77162])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=108 vec=168 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[77691,77867])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=108 vec=168 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[76986,77162])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=108 vec=168 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[77691,77867])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=108 vec=168 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[77691,77867])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=109 vec=54 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[78396,78572])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=109 vec=54 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[77691,77867])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=109 vec=54 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[78396,78572])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=109 vec=54 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[77691,77867])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=109 vec=54 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[78396,78572])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=109 vec=54 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[77691,77867])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=109 vec=54 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[78396,78572])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=109 vec=54 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[77691,77867])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=109 vec=54 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[78396,78572])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=109 vec=54 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[78396,78572])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=110 vec=226 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[79101,79277])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=110 vec=226 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[78396,78572])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=110 vec=226 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[79101,79277])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=110 vec=226 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[78396,78572])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=110 vec=226 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[79101,79277])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=110 vec=226 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[78396,78572])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=110 vec=226 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[79101,79277])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=110 vec=226 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[78396,78572])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=110 vec=226 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[79101,79277])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=110 vec=226 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[79101,79277])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=111 vec=277 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[79806,79982])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=111 vec=277 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[79101,79277])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=111 vec=277 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[79806,79982])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=111 vec=277 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[79101,79277])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=111 vec=277 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[79806,79982])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=111 vec=277 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[79101,79277])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=111 vec=277 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[79806,79982])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=111 vec=277 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[79101,79277])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=111 vec=277 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[79806,79982])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=111 vec=277 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[79806,79982])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=112 vec=4 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[80511,80687])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=112 vec=4 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[79806,79982])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=112 vec=4 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[80511,80687])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=112 vec=4 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[79806,79982])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=112 vec=4 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[80511,80687])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=112 vec=4 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[79806,79982])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=112 vec=4 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[80511,80687])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=112 vec=4 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[79806,79982])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=112 vec=4 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[80511,80687])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=112 vec=4 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[80511,80687])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=113 vec=145 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[81216,81392])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=113 vec=145 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[80511,80687])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=113 vec=145 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[81216,81392])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=113 vec=145 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[80511,80687])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=113 vec=145 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[81216,81392])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=113 vec=145 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[80511,80687])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=113 vec=145 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[81216,81392])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=113 vec=145 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[80511,80687])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=113 vec=145 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[81216,81392])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=113 vec=145 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[81216,81392])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=114 vec=68 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[81921,82097])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=114 vec=68 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[81216,81392])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=114 vec=68 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[81921,82097])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=114 vec=68 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[81216,81392])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=114 vec=68 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[81921,82097])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=114 vec=68 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[81216,81392])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=114 vec=68 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[81921,82097])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=114 vec=68 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[81216,81392])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=114 vec=68 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[81921,82097])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=114 vec=68 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[81921,82097])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=115 vec=448 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[82626,82802])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=115 vec=448 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[81921,82097])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=115 vec=448 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[82626,82802])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=115 vec=448 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[81921,82097])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=115 vec=448 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[82626,82802])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=115 vec=448 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[81921,82097])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=115 vec=448 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[82626,82802])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=115 vec=448 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[81921,82097])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=115 vec=448 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[82626,82802])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=115 vec=448 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[82626,82802])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=116 vec=314 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[83331,83507])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=116 vec=314 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[82626,82802])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=116 vec=314 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[83331,83507])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=116 vec=314 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[82626,82802])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=116 vec=314 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[83331,83507])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=116 vec=314 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[82626,82802])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=116 vec=314 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[83331,83507])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=116 vec=314 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[82626,82802])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=116 vec=314 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[83331,83507])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=116 vec=314 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[83331,83507])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=117 vec=370 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[84036,84212])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=117 vec=370 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[83331,83507])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=117 vec=370 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[84036,84212])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=117 vec=370 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[83331,83507])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=117 vec=370 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[84036,84212])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=117 vec=370 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[83331,83507])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=117 vec=370 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[84036,84212])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=117 vec=370 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[83331,83507])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=117 vec=370 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[84036,84212])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=117 vec=370 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[84036,84212])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=118 vec=182 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[84741,84917])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=118 vec=182 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[84036,84212])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=118 vec=182 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[84741,84917])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=118 vec=182 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[84036,84212])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=118 vec=182 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[84741,84917])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=118 vec=182 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[84036,84212])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=118 vec=182 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[84741,84917])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=118 vec=182 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[84036,84212])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=118 vec=182 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[84741,84917])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=118 vec=182 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[84741,84917])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=119 vec=126 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[85446,85622])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=119 vec=126 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[84741,84917])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=119 vec=126 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[85446,85622])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=119 vec=126 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[84741,84917])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=119 vec=126 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[85446,85622])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=119 vec=126 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[84741,84917])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=119 vec=126 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[85446,85622])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=119 vec=126 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[84741,84917])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=119 vec=126 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[85446,85622])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=119 vec=126 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[85446,85622])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=120 vec=372 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[86151,86327])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=120 vec=372 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[85446,85622])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=120 vec=372 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[86151,86327])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=120 vec=372 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[85446,85622])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=120 vec=372 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[86151,86327])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=120 vec=372 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[85446,85622])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=120 vec=372 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[86151,86327])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=120 vec=372 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[85446,85622])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=120 vec=372 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[86151,86327])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=120 vec=372 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[86151,86327])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=121 vec=440 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[86856,87032])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=121 vec=440 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[86151,86327])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=121 vec=440 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[86856,87032])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=121 vec=440 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[86151,86327])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=121 vec=440 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[86856,87032])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=121 vec=440 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[86151,86327])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=121 vec=440 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[86856,87032])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=121 vec=440 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[86151,86327])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=121 vec=440 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[86856,87032])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=121 vec=440 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[86856,87032])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=122 vec=439 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[87561,87737])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=122 vec=439 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[86856,87032])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=122 vec=439 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[87561,87737])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=122 vec=439 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[86856,87032])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=122 vec=439 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[87561,87737])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=122 vec=439 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[86856,87032])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=122 vec=439 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[87561,87737])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=122 vec=439 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[86856,87032])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=122 vec=439 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[87561,87737])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=122 vec=439 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[87561,87737])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=123 vec=71 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[88266,88442])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=123 vec=71 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[87561,87737])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=123 vec=71 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[88266,88442])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=123 vec=71 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[87561,87737])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=123 vec=71 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[88266,88442])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=123 vec=71 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[87561,87737])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=123 vec=71 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[88266,88442])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=123 vec=71 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[87561,87737])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=123 vec=71 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[88266,88442])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=123 vec=71 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[88266,88442])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=124 vec=364 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[88971,89147])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=124 vec=364 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[88266,88442])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=124 vec=364 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[88971,89147])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=124 vec=364 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[88266,88442])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=124 vec=364 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[88971,89147])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=124 vec=364 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[88266,88442])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=124 vec=364 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[88971,89147])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=124 vec=364 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[88266,88442])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=124 vec=364 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[88971,89147])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=124 vec=364 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[88971,89147])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=125 vec=443 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[89676,89852])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=125 vec=443 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[88971,89147])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=125 vec=443 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[89676,89852])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=125 vec=443 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[88971,89147])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=125 vec=443 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[89676,89852])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=125 vec=443 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[88971,89147])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=125 vec=443 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[89676,89852])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=125 vec=443 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[88971,89147])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=125 vec=443 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[89676,89852])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=125 vec=443 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[89676,89852])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=126 vec=95 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[90381,90557])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=126 vec=95 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[89676,89852])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=126 vec=95 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[90381,90557])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=126 vec=95 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[89676,89852])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=126 vec=95 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[90381,90557])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=126 vec=95 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[89676,89852])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=126 vec=95 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[90381,90557])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=126 vec=95 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[89676,89852])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=126 vec=95 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[90381,90557])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=126 vec=95 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[90381,90557])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=127 vec=114 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[91086,91262])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=127 vec=114 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[90381,90557])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=127 vec=114 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[91086,91262])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=127 vec=114 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[90381,90557])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=127 vec=114 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[91086,91262])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=127 vec=114 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[90381,90557])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=127 vec=114 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[91086,91262])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=127 vec=114 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[90381,90557])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=127 vec=114 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[91086,91262])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=127 vec=114 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[91086,91262])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=128 vec=469 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[91791,91967])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=128 vec=469 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[91086,91262])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=128 vec=469 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[91791,91967])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=128 vec=469 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[91086,91262])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=128 vec=469 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[91791,91967])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=128 vec=469 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[91086,91262])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=128 vec=469 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[91791,91967])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=128 vec=469 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[91086,91262])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=128 vec=469 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[91791,91967])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T705_c3 k=128 vec=469 reg c4 expected=1 measured=$&m"
end
echo "CHKVEC k=128 vec=469 done"
echo "FUNC_RESULT confirm_T705_c3 checks=$&nchk failures=$&nfail registered_failures=$&nfreg core_window_failures=$&nfcore"

.endc
.end
