* cla4_confirm_T655_c3_tb.sp - Step 4F registered CLA, all 512 inputs, T = 655 ps (Bhargav 2025102032)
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

VCLK clk 0 PULSE(0 {supply} 3.025000e-10 5.000e-11 5.000e-11 2.775000e-10 6.550000e-10)

VA0 a0 0 PWL(0.000000n {supply} 1.385000n {supply} 1.435000n 0 2.040000n 0 2.090000n {supply} 4.005000n {supply} 4.055000n 0 6.625000n 0 6.675000n {supply} 7.935000n {supply} 7.985000n 0 8.590000n 0 8.640000n {supply} 9.245000n {supply} 9.295000n 0 11.210000n 0 11.260000n {supply} 12.520000n {supply} 12.570000n 0 13.830000n 0 13.880000n {supply} 15.140000n {supply} 15.190000n 0 17.760000n 0 17.810000n {supply} 18.415000n {supply} 18.465000n 0 19.070000n 0 19.120000n {supply} 19.725000n {supply} 19.775000n 0 20.380000n 0 20.430000n {supply} 22.345000n {supply} 22.395000n 0 23.655000n 0 23.705000n {supply} 24.310000n {supply} 24.360000n 0 24.965000n 0 25.015000n {supply} 25.620000n {supply} 25.670000n 0 28.895000n 0 28.945000n {supply} 29.550000n {supply} 29.600000n 0 30.205000n 0 30.255000n {supply} 30.860000n {supply} 30.910000n 0 33.480000n 0 33.530000n {supply} 35.445000n {supply} 35.495000n 0 36.100000n 0 36.150000n {supply} 37.410000n {supply} 37.460000n 0 39.375000n 0 39.425000n {supply} 40.685000n {supply} 40.735000n 0 41.340000n 0 41.390000n {supply} 41.995000n {supply} 42.045000n 0 43.305000n 0 43.355000n {supply} 44.615000n {supply} 44.665000n 0 47.235000n 0 47.285000n {supply} 47.890000n {supply} 47.940000n 0 49.200000n 0 49.250000n {supply} 49.855000n {supply} 49.905000n 0 51.165000n 0 51.215000n {supply} 53.130000n {supply} 53.180000n 0 55.095000n 0 55.145000n {supply} 55.750000n {supply} 55.800000n 0 57.060000n 0 57.110000n {supply} 57.715000n {supply} 57.765000n 0 59.025000n 0 59.075000n {supply} 60.990000n {supply} 61.040000n 0 61.645000n 0 61.695000n {supply} 62.955000n {supply} 63.005000n 0 64.265000n 0 64.315000n {supply} 65.575000n {supply} 65.625000n 0 67.540000n 0 67.590000n {supply} 69.505000n {supply} 69.555000n 0 70.160000n 0 70.210000n {supply} 70.815000n {supply} 70.865000n 0 72.780000n 0 72.830000n {supply} 73.435000n {supply} 73.485000n 0 74.090000n 0 74.140000n {supply} 74.745000n {supply} 74.795000n 0 79.985000n 0 80.035000n {supply} 81.295000n {supply} 81.345000n 0 81.950000n 0 82.000000n {supply} 83.260000n {supply} 83.310000n 0 83.915000n 0 83.965000n {supply})
VA1 a1 0 PWL(0.000000n 0 1.385000n 0 1.435000n {supply} 2.040000n {supply} 2.090000n 0 2.695000n 0 2.745000n {supply} 3.350000n {supply} 3.400000n 0 4.005000n 0 4.055000n {supply} 5.315000n {supply} 5.365000n 0 6.625000n 0 6.675000n {supply} 7.280000n {supply} 7.330000n 0 7.935000n 0 7.985000n {supply} 8.590000n {supply} 8.640000n 0 9.245000n 0 9.295000n {supply} 9.900000n {supply} 9.950000n 0 11.210000n 0 11.260000n {supply} 13.175000n {supply} 13.225000n 0 15.795000n 0 15.845000n {supply} 16.450000n {supply} 16.500000n 0 17.105000n 0 17.155000n {supply} 17.760000n {supply} 17.810000n 0 19.725000n 0 19.775000n {supply} 20.380000n {supply} 20.430000n 0 23.000000n 0 23.050000n {supply} 23.655000n {supply} 23.705000n 0 24.965000n 0 25.015000n {supply} 25.620000n {supply} 25.670000n 0 27.585000n 0 27.635000n {supply} 28.240000n {supply} 28.290000n 0 28.895000n 0 28.945000n {supply} 29.550000n {supply} 29.600000n 0 30.205000n 0 30.255000n {supply} 32.825000n {supply} 32.875000n 0 36.100000n 0 36.150000n {supply} 37.410000n {supply} 37.460000n 0 38.065000n 0 38.115000n {supply} 41.995000n {supply} 42.045000n 0 42.650000n 0 42.700000n {supply} 43.305000n {supply} 43.355000n 0 43.960000n 0 44.010000n {supply} 47.235000n {supply} 47.285000n 0 47.890000n 0 47.940000n {supply} 48.545000n {supply} 48.595000n 0 51.820000n 0 51.870000n {supply} 53.130000n {supply} 53.180000n 0 53.785000n 0 53.835000n {supply} 54.440000n {supply} 54.490000n 0 55.095000n 0 55.145000n {supply} 57.060000n {supply} 57.110000n 0 57.715000n 0 57.765000n {supply} 58.370000n {supply} 58.420000n 0 60.990000n 0 61.040000n {supply} 62.300000n {supply} 62.350000n 0 63.610000n 0 63.660000n {supply} 64.265000n {supply} 64.315000n 0 64.920000n 0 64.970000n {supply} 66.885000n {supply} 66.935000n 0 67.540000n 0 67.590000n {supply} 68.195000n {supply} 68.245000n 0 69.505000n 0 69.555000n {supply} 70.815000n {supply} 70.865000n 0 71.470000n 0 71.520000n {supply} 72.780000n {supply} 72.830000n 0 76.055000n 0 76.105000n {supply} 78.675000n {supply} 78.725000n 0 79.985000n 0 80.035000n {supply} 81.295000n {supply} 81.345000n 0 81.950000n 0 82.000000n {supply} 83.915000n {supply} 83.965000n 0)
VA2 a2 0 PWL(0.000000n 0 0.730000n 0 0.780000n {supply} 2.695000n {supply} 2.745000n 0 3.350000n 0 3.400000n {supply} 4.660000n {supply} 4.710000n 0 5.970000n 0 6.020000n {supply} 6.625000n {supply} 6.675000n 0 7.280000n 0 7.330000n {supply} 9.245000n {supply} 9.295000n 0 10.555000n 0 10.605000n {supply} 13.175000n {supply} 13.225000n 0 13.830000n 0 13.880000n {supply} 14.485000n {supply} 14.535000n 0 16.450000n 0 16.500000n {supply} 17.760000n {supply} 17.810000n 0 19.070000n 0 19.120000n {supply} 19.725000n {supply} 19.775000n 0 23.000000n 0 23.050000n {supply} 23.655000n {supply} 23.705000n 0 24.310000n 0 24.360000n {supply} 24.965000n {supply} 25.015000n 0 25.620000n 0 25.670000n {supply} 26.930000n {supply} 26.980000n 0 27.585000n 0 27.635000n {supply} 28.240000n {supply} 28.290000n 0 28.895000n 0 28.945000n {supply} 30.205000n {supply} 30.255000n 0 31.515000n 0 31.565000n {supply} 32.170000n {supply} 32.220000n 0 32.825000n 0 32.875000n {supply} 34.135000n {supply} 34.185000n 0 36.100000n 0 36.150000n {supply} 38.065000n {supply} 38.115000n 0 38.720000n 0 38.770000n {supply} 40.030000n {supply} 40.080000n 0 41.340000n 0 41.390000n {supply} 41.995000n {supply} 42.045000n 0 42.650000n 0 42.700000n {supply} 47.235000n {supply} 47.285000n 0 49.200000n 0 49.250000n {supply} 49.855000n {supply} 49.905000n 0 50.510000n 0 50.560000n {supply} 51.165000n {supply} 51.215000n 0 52.475000n 0 52.525000n {supply} 59.680000n {supply} 59.730000n 0 60.335000n 0 60.385000n {supply} 60.990000n {supply} 61.040000n 0 61.645000n 0 61.695000n {supply} 62.300000n {supply} 62.350000n 0 63.610000n 0 63.660000n {supply} 64.920000n {supply} 64.970000n 0 65.575000n 0 65.625000n {supply} 66.230000n {supply} 66.280000n 0 66.885000n 0 66.935000n {supply} 67.540000n {supply} 67.590000n 0 68.195000n 0 68.245000n {supply} 68.850000n {supply} 68.900000n 0 70.160000n 0 70.210000n {supply} 70.815000n {supply} 70.865000n 0 71.470000n 0 71.520000n {supply} 72.125000n {supply} 72.175000n 0 72.780000n 0 72.830000n {supply} 74.090000n {supply} 74.140000n 0 74.745000n 0 74.795000n {supply} 75.400000n {supply} 75.450000n 0 77.365000n 0 77.415000n {supply} 79.330000n {supply} 79.380000n 0 79.985000n 0 80.035000n {supply} 81.950000n {supply} 82.000000n 0 82.605000n 0 82.655000n {supply} 83.260000n {supply} 83.310000n 0 83.915000n 0 83.965000n {supply})
VA3 a3 0 PWL(0.000000n {supply} 0.730000n {supply} 0.780000n 0 2.695000n 0 2.745000n {supply} 3.350000n {supply} 3.400000n 0 4.005000n 0 4.055000n {supply} 4.660000n {supply} 4.710000n 0 5.315000n 0 5.365000n {supply} 5.970000n {supply} 6.020000n 0 7.935000n 0 7.985000n {supply} 10.555000n {supply} 10.605000n 0 13.175000n 0 13.225000n {supply} 15.140000n {supply} 15.190000n 0 17.105000n 0 17.155000n {supply} 17.760000n {supply} 17.810000n 0 18.415000n 0 18.465000n {supply} 23.655000n {supply} 23.705000n 0 25.620000n 0 25.670000n {supply} 27.585000n {supply} 27.635000n 0 29.550000n 0 29.600000n {supply} 30.860000n {supply} 30.910000n 0 32.825000n 0 32.875000n {supply} 33.480000n {supply} 33.530000n 0 34.790000n 0 34.840000n {supply} 38.065000n {supply} 38.115000n 0 39.375000n 0 39.425000n {supply} 41.995000n {supply} 42.045000n 0 43.305000n 0 43.355000n {supply} 43.960000n {supply} 44.010000n 0 45.270000n 0 45.320000n {supply} 48.545000n {supply} 48.595000n 0 50.510000n 0 50.560000n {supply} 51.165000n {supply} 51.215000n 0 53.130000n 0 53.180000n {supply} 59.025000n {supply} 59.075000n 0 59.680000n 0 59.730000n {supply} 60.335000n {supply} 60.385000n 0 60.990000n 0 61.040000n {supply} 61.645000n {supply} 61.695000n 0 63.610000n 0 63.660000n {supply} 64.265000n {supply} 64.315000n 0 66.230000n 0 66.280000n {supply} 66.885000n {supply} 66.935000n 0 68.195000n 0 68.245000n {supply} 69.505000n {supply} 69.555000n 0 70.160000n 0 70.210000n {supply} 71.470000n {supply} 71.520000n 0 76.055000n 0 76.105000n {supply} 76.710000n {supply} 76.760000n 0 78.020000n 0 78.070000n {supply} 78.675000n {supply} 78.725000n 0 79.330000n 0 79.380000n {supply} 79.985000n {supply} 80.035000n 0 81.295000n 0 81.345000n {supply} 83.260000n {supply} 83.310000n 0)
VB0 b0 0 PWL(0.000000n 0 2.695000n 0 2.745000n {supply} 3.350000n {supply} 3.400000n 0 4.660000n 0 4.710000n {supply} 7.935000n {supply} 7.985000n 0 8.590000n 0 8.640000n {supply} 9.245000n {supply} 9.295000n 0 10.555000n 0 10.605000n {supply} 11.865000n {supply} 11.915000n 0 15.140000n 0 15.190000n {supply} 15.795000n {supply} 15.845000n 0 16.450000n 0 16.500000n {supply} 17.105000n {supply} 17.155000n 0 19.070000n 0 19.120000n {supply} 22.345000n {supply} 22.395000n 0 24.310000n 0 24.360000n {supply} 24.965000n {supply} 25.015000n 0 25.620000n 0 25.670000n {supply} 26.275000n {supply} 26.325000n 0 26.930000n 0 26.980000n {supply} 27.585000n {supply} 27.635000n 0 28.240000n 0 28.290000n {supply} 32.825000n {supply} 32.875000n 0 36.100000n 0 36.150000n {supply} 38.065000n {supply} 38.115000n 0 38.720000n 0 38.770000n {supply} 39.375000n {supply} 39.425000n 0 40.030000n 0 40.080000n {supply} 40.685000n {supply} 40.735000n 0 41.340000n 0 41.390000n {supply} 41.995000n {supply} 42.045000n 0 43.305000n 0 43.355000n {supply} 43.960000n {supply} 44.010000n 0 44.615000n 0 44.665000n {supply} 45.925000n {supply} 45.975000n 0 48.545000n 0 48.595000n {supply} 49.855000n {supply} 49.905000n 0 50.510000n 0 50.560000n {supply} 51.820000n {supply} 51.870000n 0 53.130000n 0 53.180000n {supply} 54.440000n {supply} 54.490000n 0 55.095000n 0 55.145000n {supply} 55.750000n {supply} 55.800000n 0 56.405000n 0 56.455000n {supply} 59.025000n {supply} 59.075000n 0 59.680000n 0 59.730000n {supply} 61.645000n {supply} 61.695000n 0 64.265000n 0 64.315000n {supply} 68.195000n {supply} 68.245000n 0 68.850000n 0 68.900000n {supply} 70.815000n {supply} 70.865000n 0 71.470000n 0 71.520000n {supply} 72.125000n {supply} 72.175000n 0 72.780000n 0 72.830000n {supply} 73.435000n {supply} 73.485000n 0 74.090000n 0 74.140000n {supply} 74.745000n {supply} 74.795000n 0 76.055000n 0 76.105000n {supply} 80.640000n {supply} 80.690000n 0 81.950000n 0 82.000000n {supply})
VB1 b1 0 PWL(0.000000n {supply} 1.385000n {supply} 1.435000n 0 3.350000n 0 3.400000n {supply} 4.005000n {supply} 4.055000n 0 4.660000n 0 4.710000n {supply} 5.315000n {supply} 5.365000n 0 5.970000n 0 6.020000n {supply} 7.280000n {supply} 7.330000n 0 7.935000n 0 7.985000n {supply} 9.245000n {supply} 9.295000n 0 11.865000n 0 11.915000n {supply} 13.175000n {supply} 13.225000n 0 13.830000n 0 13.880000n {supply} 14.485000n {supply} 14.535000n 0 15.140000n 0 15.190000n {supply} 15.795000n {supply} 15.845000n 0 17.105000n 0 17.155000n {supply} 17.760000n {supply} 17.810000n 0 18.415000n 0 18.465000n {supply} 20.380000n {supply} 20.430000n 0 21.035000n 0 21.085000n {supply} 21.690000n {supply} 21.740000n 0 22.345000n 0 22.395000n {supply} 23.655000n {supply} 23.705000n 0 24.310000n 0 24.360000n {supply} 25.620000n {supply} 25.670000n 0 26.930000n 0 26.980000n {supply} 28.240000n {supply} 28.290000n 0 30.205000n 0 30.255000n {supply} 32.170000n {supply} 32.220000n 0 35.445000n 0 35.495000n {supply} 36.755000n {supply} 36.805000n 0 40.685000n 0 40.735000n {supply} 41.340000n {supply} 41.390000n 0 43.305000n 0 43.355000n {supply} 44.615000n {supply} 44.665000n 0 45.925000n 0 45.975000n {supply} 46.580000n {supply} 46.630000n 0 47.235000n 0 47.285000n {supply} 48.545000n {supply} 48.595000n 0 49.855000n 0 49.905000n {supply} 50.510000n {supply} 50.560000n 0 51.820000n 0 51.870000n {supply} 53.785000n {supply} 53.835000n 0 54.440000n 0 54.490000n {supply} 55.095000n {supply} 55.145000n 0 57.715000n 0 57.765000n {supply} 58.370000n {supply} 58.420000n 0 59.025000n 0 59.075000n {supply} 60.335000n {supply} 60.385000n 0 60.990000n 0 61.040000n {supply} 62.955000n {supply} 63.005000n 0 63.610000n 0 63.660000n {supply} 65.575000n {supply} 65.625000n 0 66.885000n 0 66.935000n {supply} 72.780000n {supply} 72.830000n 0 76.055000n 0 76.105000n {supply} 80.640000n {supply} 80.690000n 0 81.295000n 0 81.345000n {supply} 82.605000n {supply} 82.655000n 0 83.260000n 0 83.310000n {supply} 83.915000n {supply} 83.965000n 0)
VB2 b2 0 PWL(0.000000n {supply} 0.730000n {supply} 0.780000n 0 1.385000n 0 1.435000n {supply} 4.005000n {supply} 4.055000n 0 4.660000n 0 4.710000n {supply} 5.970000n {supply} 6.020000n 0 8.590000n 0 8.640000n {supply} 9.245000n {supply} 9.295000n 0 9.900000n 0 9.950000n {supply} 13.830000n {supply} 13.880000n 0 14.485000n 0 14.535000n {supply} 15.140000n {supply} 15.190000n 0 16.450000n 0 16.500000n {supply} 17.760000n {supply} 17.810000n 0 18.415000n 0 18.465000n {supply} 19.070000n {supply} 19.120000n 0 20.380000n 0 20.430000n {supply} 21.035000n {supply} 21.085000n 0 21.690000n 0 21.740000n {supply} 22.345000n {supply} 22.395000n 0 23.000000n 0 23.050000n {supply} 28.895000n {supply} 28.945000n 0 31.515000n 0 31.565000n {supply} 32.170000n {supply} 32.220000n 0 32.825000n 0 32.875000n {supply} 34.135000n {supply} 34.185000n 0 35.445000n 0 35.495000n {supply} 36.755000n {supply} 36.805000n 0 38.065000n 0 38.115000n {supply} 38.720000n {supply} 38.770000n 0 39.375000n 0 39.425000n {supply} 41.995000n {supply} 42.045000n 0 43.305000n 0 43.355000n {supply} 45.925000n {supply} 45.975000n 0 47.890000n 0 47.940000n {supply} 48.545000n {supply} 48.595000n 0 49.855000n 0 49.905000n {supply} 53.785000n {supply} 53.835000n 0 55.095000n 0 55.145000n {supply} 56.405000n {supply} 56.455000n 0 57.060000n 0 57.110000n {supply} 59.025000n {supply} 59.075000n 0 59.680000n 0 59.730000n {supply} 62.300000n {supply} 62.350000n 0 63.610000n 0 63.660000n {supply} 64.265000n {supply} 64.315000n 0 64.920000n 0 64.970000n {supply} 65.575000n {supply} 65.625000n 0 66.230000n 0 66.280000n {supply} 67.540000n {supply} 67.590000n 0 68.195000n 0 68.245000n {supply} 69.505000n {supply} 69.555000n 0 70.160000n 0 70.210000n {supply} 70.815000n {supply} 70.865000n 0 72.125000n 0 72.175000n {supply} 72.780000n {supply} 72.830000n 0 74.745000n 0 74.795000n {supply} 76.055000n {supply} 76.105000n 0 76.710000n 0 76.760000n {supply} 77.365000n {supply} 77.415000n 0 78.020000n 0 78.070000n {supply} 79.330000n {supply} 79.380000n 0 80.640000n 0 80.690000n {supply} 81.950000n {supply} 82.000000n 0 82.605000n 0 82.655000n {supply})
VB3 b3 0 PWL(0.000000n {supply} 1.385000n {supply} 1.435000n 0 2.695000n 0 2.745000n {supply} 7.280000n {supply} 7.330000n 0 11.210000n 0 11.260000n {supply} 12.520000n {supply} 12.570000n 0 13.175000n 0 13.225000n {supply} 14.485000n {supply} 14.535000n 0 15.140000n 0 15.190000n {supply} 16.450000n {supply} 16.500000n 0 17.105000n 0 17.155000n {supply} 19.070000n {supply} 19.120000n 0 19.725000n 0 19.775000n {supply} 20.380000n {supply} 20.430000n 0 21.690000n 0 21.740000n {supply} 22.345000n {supply} 22.395000n 0 23.655000n 0 23.705000n {supply} 24.310000n {supply} 24.360000n 0 25.620000n 0 25.670000n {supply} 26.275000n {supply} 26.325000n 0 26.930000n 0 26.980000n {supply} 27.585000n {supply} 27.635000n 0 29.550000n 0 29.600000n {supply} 30.205000n {supply} 30.255000n 0 31.515000n 0 31.565000n {supply} 32.170000n {supply} 32.220000n 0 34.790000n 0 34.840000n {supply} 35.445000n {supply} 35.495000n 0 36.100000n 0 36.150000n {supply} 37.410000n {supply} 37.460000n 0 38.720000n 0 38.770000n {supply} 39.375000n {supply} 39.425000n 0 40.685000n 0 40.735000n {supply} 41.340000n {supply} 41.390000n 0 41.995000n 0 42.045000n {supply} 42.650000n {supply} 42.700000n 0 43.305000n 0 43.355000n {supply} 43.960000n {supply} 44.010000n 0 45.270000n 0 45.320000n {supply} 49.855000n {supply} 49.905000n 0 51.820000n 0 51.870000n {supply} 53.130000n {supply} 53.180000n 0 55.095000n 0 55.145000n {supply} 55.750000n {supply} 55.800000n 0 56.405000n 0 56.455000n {supply} 57.060000n {supply} 57.110000n 0 58.370000n 0 58.420000n {supply} 59.025000n {supply} 59.075000n 0 62.955000n 0 63.005000n {supply} 64.265000n {supply} 64.315000n 0 64.920000n 0 64.970000n {supply} 65.575000n {supply} 65.625000n 0 66.230000n 0 66.280000n {supply} 67.540000n {supply} 67.590000n 0 68.195000n 0 68.245000n {supply} 69.505000n {supply} 69.555000n 0 70.815000n 0 70.865000n {supply} 71.470000n {supply} 71.520000n 0 72.125000n 0 72.175000n {supply} 72.780000n {supply} 72.830000n 0 74.090000n 0 74.140000n {supply} 74.745000n {supply} 74.795000n 0 75.400000n 0 75.450000n {supply} 76.055000n {supply} 76.105000n 0 77.365000n 0 77.415000n {supply} 78.020000n {supply} 78.070000n 0 79.330000n 0 79.380000n {supply} 80.640000n {supply} 80.690000n 0 81.950000n 0 82.000000n {supply} 82.605000n {supply} 82.655000n 0 83.915000n 0 83.965000n {supply})
VCIN cin 0 PWL(0.000000n {supply} 0.730000n {supply} 0.780000n 0 1.385000n 0 1.435000n {supply} 2.695000n {supply} 2.745000n 0 3.350000n 0 3.400000n {supply} 4.660000n {supply} 4.710000n 0 5.970000n 0 6.020000n {supply} 7.280000n {supply} 7.330000n 0 7.935000n 0 7.985000n {supply} 8.590000n {supply} 8.640000n 0 9.900000n 0 9.950000n {supply} 10.555000n {supply} 10.605000n 0 13.175000n 0 13.225000n {supply} 15.795000n {supply} 15.845000n 0 16.450000n 0 16.500000n {supply} 19.725000n {supply} 19.775000n 0 20.380000n 0 20.430000n {supply} 21.035000n {supply} 21.085000n 0 22.345000n 0 22.395000n {supply} 23.000000n {supply} 23.050000n 0 23.655000n 0 23.705000n {supply} 24.310000n {supply} 24.360000n 0 25.620000n 0 25.670000n {supply} 28.240000n {supply} 28.290000n 0 29.550000n 0 29.600000n {supply} 30.860000n {supply} 30.910000n 0 35.445000n 0 35.495000n {supply} 39.375000n {supply} 39.425000n 0 40.685000n 0 40.735000n {supply} 41.995000n {supply} 42.045000n 0 45.925000n 0 45.975000n {supply} 46.580000n {supply} 46.630000n 0 51.820000n 0 51.870000n {supply} 53.130000n {supply} 53.180000n 0 53.785000n 0 53.835000n {supply} 56.405000n {supply} 56.455000n 0 57.715000n 0 57.765000n {supply} 58.370000n {supply} 58.420000n 0 59.025000n 0 59.075000n {supply} 59.680000n {supply} 59.730000n 0 60.335000n 0 60.385000n {supply} 63.610000n {supply} 63.660000n 0 65.575000n 0 65.625000n {supply} 66.230000n {supply} 66.280000n 0 67.540000n 0 67.590000n {supply} 68.195000n {supply} 68.245000n 0 69.505000n 0 69.555000n {supply} 70.815000n {supply} 70.865000n 0 72.780000n 0 72.830000n {supply} 73.435000n {supply} 73.485000n 0 75.400000n 0 75.450000n {supply} 77.365000n {supply} 77.415000n 0 78.675000n 0 78.725000n {supply} 80.640000n {supply} 80.690000n 0 81.295000n 0 81.345000n {supply} 82.605000n {supply} 82.655000n 0 83.915000n 0 83.965000n {supply})

XDUT a0 a1 a2 a3 b0 b1 b2 b3 cin clk q0 q1 q2 q3 qc vddi vddc vddo 0 cla4_reg
* revised F3: handout 20λ/10λ inverter on each registered Sum Q; FO1 measurement load on Cout Q
XLS0 q0 l0 vddl 0 inv
XLS1 q1 l1 vddl 0 inv
XLS2 q2 l2 vddl 0 inv
XLS3 q3 l3 vddl 0 inv
XLCO qc lc vddl 0 inv

.save v(clk) v(xdut.qa0) v(xdut.qa1) v(xdut.qa2) v(xdut.qa3) v(xdut.qb0) v(xdut.qb1) v(xdut.qb2) v(xdut.qb3) v(xdut.qcin) v(xdut.s0) v(xdut.s1) v(xdut.s2) v(xdut.s3) v(xdut.c4) v(q0) v(q1) v(q2) v(q3) v(qc) i(vddi) i(vddc) i(vddo) i(vddl)
.tran 1e-12 85.4775n
.control
run
set curplottitle="Bhargav-2025102032-Step4F-confirm_T655_c3"
* (no raw file for confirmation runs)
linearize
let nfail = 0
let nchk = 0
let nfreg = 0
let nfcore = 0
let m = mean(v(xdut.s0)[1441,1605])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=1 vec=165 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[2096,2260])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=1 vec=165 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[1441,1605])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=1 vec=165 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[2096,2260])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=1 vec=165 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[1441,1605])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=1 vec=165 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[2096,2260])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=1 vec=165 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[1441,1605])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=1 vec=165 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[2096,2260])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=1 vec=165 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[1441,1605])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=1 vec=165 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[2096,2260])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=1 vec=165 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[2096,2260])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=2 vec=326 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[2751,2915])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=2 vec=326 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[2096,2260])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=2 vec=326 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[2751,2915])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=2 vec=326 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[2096,2260])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=2 vec=326 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[2751,2915])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=2 vec=326 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[2096,2260])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=2 vec=326 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[2751,2915])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=2 vec=326 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[2096,2260])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=2 vec=326 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[2751,2915])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=2 vec=326 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[2751,2915])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=3 vec=325 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[3406,3570])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=3 vec=325 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[2751,2915])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=3 vec=325 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[3406,3570])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=3 vec=325 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[2751,2915])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=3 vec=325 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[3406,3570])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=3 vec=325 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[2751,2915])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=3 vec=325 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[3406,3570])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=3 vec=325 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[2751,2915])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=3 vec=325 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[3406,3570])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=3 vec=325 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[3406,3570])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=4 vec=219 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[4061,4225])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=4 vec=219 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[3406,3570])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=4 vec=219 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[4061,4225])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=4 vec=219 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[3406,3570])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=4 vec=219 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[4061,4225])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=4 vec=219 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[3406,3570])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=4 vec=219 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[4061,4225])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=4 vec=219 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[3406,3570])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=4 vec=219 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[4061,4225])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=4 vec=219 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[4061,4225])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=5 vec=485 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[4716,4880])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=5 vec=485 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[4061,4225])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=5 vec=485 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[4716,4880])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=5 vec=485 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[4061,4225])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=5 vec=485 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[4716,4880])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=5 vec=485 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[4061,4225])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=5 vec=485 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[4716,4880])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=5 vec=485 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[4061,4225])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=5 vec=485 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[4716,4880])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=5 vec=485 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[4716,4880])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=6 vec=398 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[5371,5535])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=6 vec=398 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[4716,4880])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=6 vec=398 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[5371,5535])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=6 vec=398 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[4716,4880])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=6 vec=398 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[5371,5535])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=6 vec=398 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[4716,4880])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=6 vec=398 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[5371,5535])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=6 vec=398 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[4716,4880])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=6 vec=398 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[5371,5535])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=6 vec=398 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[5371,5535])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=7 vec=242 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[6026,6190])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=7 vec=242 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[5371,5535])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=7 vec=242 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[6026,6190])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=7 vec=242 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[5371,5535])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=7 vec=242 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[6026,6190])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=7 vec=242 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[5371,5535])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=7 vec=242 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[6026,6190])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=7 vec=242 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[5371,5535])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=7 vec=242 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[6026,6190])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=7 vec=242 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[6026,6190])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=8 vec=216 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[6681,6845])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=8 vec=216 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[6026,6190])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=8 vec=216 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[6681,6845])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=8 vec=216 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[6026,6190])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=8 vec=216 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[6681,6845])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=8 vec=216 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[6026,6190])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=8 vec=216 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[6681,6845])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=8 vec=216 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[6026,6190])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=8 vec=216 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[6681,6845])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=8 vec=216 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[6681,6845])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=9 vec=436 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[7336,7500])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=9 vec=436 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[6681,6845])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=9 vec=436 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[7336,7500])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=9 vec=436 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[6681,6845])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=9 vec=436 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[7336,7500])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=9 vec=436 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[6681,6845])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=9 vec=436 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[7336,7500])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=9 vec=436 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[6681,6845])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=9 vec=436 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[7336,7500])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=9 vec=436 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[7336,7500])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=10 vec=435 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[7991,8155])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=10 vec=435 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[7336,7500])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=10 vec=435 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[7991,8155])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=10 vec=435 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[7336,7500])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=10 vec=435 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[7991,8155])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=10 vec=435 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[7336,7500])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=10 vec=435 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[7991,8155])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=10 vec=435 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[7336,7500])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=10 vec=435 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[7991,8155])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=10 vec=435 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[7991,8155])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=11 vec=21 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[8646,8810])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=11 vec=21 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[7991,8155])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=11 vec=21 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[8646,8810])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=11 vec=21 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[7991,8155])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=11 vec=21 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[8646,8810])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=11 vec=21 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[7991,8155])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=11 vec=21 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[8646,8810])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=11 vec=21 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[7991,8155])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=11 vec=21 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[8646,8810])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=11 vec=21 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[8646,8810])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=12 vec=302 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[9301,9465])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=12 vec=302 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[8646,8810])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=12 vec=302 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[9301,9465])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=12 vec=302 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[8646,8810])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=12 vec=302 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[9301,9465])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=12 vec=302 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[8646,8810])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=12 vec=302 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[9301,9465])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=12 vec=302 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[8646,8810])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=12 vec=302 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[9301,9465])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=12 vec=302 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[9301,9465])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=13 vec=125 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[9956,10120])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=13 vec=125 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[9301,9465])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=13 vec=125 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[9956,10120])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=13 vec=125 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[9301,9465])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=13 vec=125 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[9956,10120])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=13 vec=125 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[9301,9465])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=13 vec=125 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[9956,10120])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=13 vec=125 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[9301,9465])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=13 vec=125 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[9956,10120])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=13 vec=125 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[9956,10120])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=14 vec=10 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[10611,10775])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=14 vec=10 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[9956,10120])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=14 vec=10 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[10611,10775])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=14 vec=10 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[9956,10120])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=14 vec=10 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[10611,10775])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=14 vec=10 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[9956,10120])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=14 vec=10 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[10611,10775])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=14 vec=10 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[9956,10120])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=14 vec=10 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[10611,10775])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=14 vec=10 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[10611,10775])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=15 vec=328 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[11266,11430])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=15 vec=328 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[10611,10775])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=15 vec=328 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[11266,11430])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=15 vec=328 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[10611,10775])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=15 vec=328 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[11266,11430])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=15 vec=328 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[10611,10775])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=15 vec=328 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[11266,11430])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=15 vec=328 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[10611,10775])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=15 vec=328 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[11266,11430])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=15 vec=328 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[11266,11430])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=16 vec=84 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[11921,12085])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=16 vec=84 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[11266,11430])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=16 vec=84 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[11921,12085])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=16 vec=84 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[11266,11430])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=16 vec=84 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[11921,12085])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=16 vec=84 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[11266,11430])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=16 vec=84 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[11921,12085])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=16 vec=84 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[11266,11430])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=16 vec=84 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[11921,12085])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=16 vec=84 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[11921,12085])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=17 vec=215 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[12576,12740])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=17 vec=215 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[11921,12085])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=17 vec=215 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[12576,12740])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=17 vec=215 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[11921,12085])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=17 vec=215 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[12576,12740])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=17 vec=215 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[11921,12085])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=17 vec=215 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[12576,12740])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=17 vec=215 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[11921,12085])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=17 vec=215 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[12576,12740])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=17 vec=215 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[12576,12740])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=18 vec=231 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[13231,13395])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=18 vec=231 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[12576,12740])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=18 vec=231 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[13231,13395])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=18 vec=231 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[12576,12740])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=18 vec=231 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[13231,13395])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=18 vec=231 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[12576,12740])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=18 vec=231 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[13231,13395])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=18 vec=231 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[12576,12740])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=18 vec=231 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[13231,13395])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=18 vec=231 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[13231,13395])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=19 vec=102 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[13886,14050])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=19 vec=102 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[13231,13395])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=19 vec=102 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[13886,14050])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=19 vec=102 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[13231,13395])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=19 vec=102 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[13886,14050])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=19 vec=102 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[13231,13395])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=19 vec=102 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[13886,14050])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=19 vec=102 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[13231,13395])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=19 vec=102 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[13886,14050])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=19 vec=102 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[13886,14050])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=20 vec=456 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[14541,14705])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=20 vec=456 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[13886,14050])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=20 vec=456 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[14541,14705])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=20 vec=456 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[13886,14050])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=20 vec=456 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[14541,14705])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=20 vec=456 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[13886,14050])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=20 vec=456 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[14541,14705])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=20 vec=456 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[13886,14050])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=20 vec=456 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[14541,14705])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=20 vec=456 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[14541,14705])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=21 vec=429 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[15196,15360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=21 vec=429 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[14541,14705])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=21 vec=429 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[15196,15360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=21 vec=429 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[14541,14705])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=21 vec=429 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[15196,15360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=21 vec=429 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[14541,14705])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=21 vec=429 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[15196,15360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=21 vec=429 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[14541,14705])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=21 vec=429 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[15196,15360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=21 vec=429 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[15196,15360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=22 vec=329 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[15851,16015])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=22 vec=329 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[15196,15360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=22 vec=329 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[15851,16015])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=22 vec=329 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[15196,15360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=22 vec=329 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[15851,16015])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=22 vec=329 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[15196,15360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=22 vec=329 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[15851,16015])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=22 vec=329 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[15196,15360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=22 vec=329 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[15851,16015])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=22 vec=329 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[15851,16015])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=23 vec=432 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[16506,16670])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=23 vec=432 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[15851,16015])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=23 vec=432 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[16506,16670])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=23 vec=432 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[15851,16015])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=23 vec=432 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[16506,16670])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=23 vec=432 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[15851,16015])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=23 vec=432 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[16506,16670])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=23 vec=432 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[15851,16015])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=23 vec=432 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[16506,16670])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=23 vec=432 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[16506,16670])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=24 vec=130 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[17161,17325])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=24 vec=130 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[16506,16670])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=24 vec=130 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[17161,17325])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=24 vec=130 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[16506,16670])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=24 vec=130 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[17161,17325])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=24 vec=130 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[16506,16670])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=24 vec=130 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[17161,17325])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=24 vec=130 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[16506,16670])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=24 vec=130 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[17161,17325])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=24 vec=130 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[17161,17325])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=25 vec=340 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[17816,17980])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=25 vec=340 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[17161,17325])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=25 vec=340 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[17816,17980])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=25 vec=340 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[17161,17325])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=25 vec=340 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[17816,17980])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=25 vec=340 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[17161,17325])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=25 vec=340 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[17816,17980])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=25 vec=340 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[17161,17325])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=25 vec=340 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[17816,17980])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=25 vec=340 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[17816,17980])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=26 vec=494 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[18471,18635])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=26 vec=494 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[17816,17980])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=26 vec=494 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[18471,18635])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=26 vec=494 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[17816,17980])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=26 vec=494 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[18471,18635])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=26 vec=494 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[17816,17980])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=26 vec=494 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[18471,18635])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=26 vec=494 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[17816,17980])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=26 vec=494 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[18471,18635])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=26 vec=494 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[18471,18635])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=27 vec=385 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[19126,19290])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=27 vec=385 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[18471,18635])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=27 vec=385 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[19126,19290])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=27 vec=385 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[18471,18635])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=27 vec=385 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[19126,19290])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=27 vec=385 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[18471,18635])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=27 vec=385 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[19126,19290])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=27 vec=385 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[18471,18635])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=27 vec=385 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[19126,19290])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=27 vec=385 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[19126,19290])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=28 vec=488 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[19781,19945])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=28 vec=488 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[19126,19290])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=28 vec=488 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[19781,19945])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=28 vec=488 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[19126,19290])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=28 vec=488 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[19781,19945])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=28 vec=488 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[19126,19290])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=28 vec=488 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[19781,19945])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=28 vec=488 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[19126,19290])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=28 vec=488 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[19781,19945])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=28 vec=488 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[19781,19945])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=29 vec=317 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[20436,20600])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=29 vec=317 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[19781,19945])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=29 vec=317 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[20436,20600])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=29 vec=317 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[19781,19945])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=29 vec=317 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[20436,20600])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=29 vec=317 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[19781,19945])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=29 vec=317 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[20436,20600])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=29 vec=317 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[19781,19945])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=29 vec=317 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[20436,20600])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=29 vec=317 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[20436,20600])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=30 vec=186 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[21091,21255])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=30 vec=186 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[20436,20600])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=30 vec=186 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[21091,21255])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=30 vec=186 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[20436,20600])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=30 vec=186 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[21091,21255])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=30 vec=186 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[20436,20600])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=30 vec=186 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[21091,21255])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=30 vec=186 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[20436,20600])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=30 vec=186 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[21091,21255])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=30 vec=186 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[21091,21255])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=31 vec=345 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[21746,21910])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=31 vec=345 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[21091,21255])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=31 vec=345 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[21746,21910])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=31 vec=345 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[21091,21255])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=31 vec=345 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[21746,21910])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=31 vec=345 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[21091,21255])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=31 vec=345 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[21746,21910])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=31 vec=345 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[21091,21255])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=31 vec=345 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[21746,21910])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=31 vec=345 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[21746,21910])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=32 vec=57 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[22401,22565])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=32 vec=57 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[21746,21910])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=32 vec=57 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[22401,22565])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=32 vec=57 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[21746,21910])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=32 vec=57 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[22401,22565])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=32 vec=57 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[21746,21910])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=32 vec=57 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[22401,22565])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=32 vec=57 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[21746,21910])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=32 vec=57 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[22401,22565])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=32 vec=57 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[22401,22565])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=33 vec=217 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[23056,23220])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=33 vec=217 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[22401,22565])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=33 vec=217 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[23056,23220])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=33 vec=217 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[22401,22565])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=33 vec=217 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[23056,23220])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=33 vec=217 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[22401,22565])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=33 vec=217 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[23056,23220])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=33 vec=217 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[22401,22565])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=33 vec=217 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[23056,23220])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=33 vec=217 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[23056,23220])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=34 vec=296 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[23711,23875])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=34 vec=296 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[23056,23220])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=34 vec=296 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[23711,23875])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=34 vec=296 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[23056,23220])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=34 vec=296 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[23711,23875])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=34 vec=296 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[23056,23220])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=34 vec=296 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[23711,23875])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=34 vec=296 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[23056,23220])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=34 vec=296 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[23711,23875])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=34 vec=296 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[23711,23875])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=35 vec=110 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[24366,24530])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=35 vec=110 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[23711,23875])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=35 vec=110 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[24366,24530])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=35 vec=110 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[23711,23875])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=35 vec=110 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[24366,24530])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=35 vec=110 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[23711,23875])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=35 vec=110 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[24366,24530])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=35 vec=110 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[23711,23875])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=35 vec=110 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[24366,24530])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=35 vec=110 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[24366,24530])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=36 vec=449 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[25021,25185])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=36 vec=449 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[24366,24530])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=36 vec=449 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[25021,25185])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=36 vec=449 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[24366,24530])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=36 vec=449 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[25021,25185])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=36 vec=449 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[24366,24530])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=36 vec=449 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[25021,25185])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=36 vec=449 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[24366,24530])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=36 vec=449 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[25021,25185])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=36 vec=449 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[25021,25185])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=37 vec=116 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[25676,25840])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=37 vec=116 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[25021,25185])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=37 vec=116 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[25676,25840])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=37 vec=116 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[25021,25185])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=37 vec=116 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[25676,25840])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=37 vec=116 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[25021,25185])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=37 vec=116 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[25676,25840])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=37 vec=116 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[25021,25185])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=37 vec=116 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[25676,25840])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=37 vec=116 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[25676,25840])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=38 vec=99 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[26331,26495])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=38 vec=99 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[25676,25840])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=38 vec=99 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[26331,26495])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=38 vec=99 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[25676,25840])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=38 vec=99 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[26331,26495])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=38 vec=99 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[25676,25840])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=38 vec=99 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[26331,26495])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=38 vec=99 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[25676,25840])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=38 vec=99 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[26331,26495])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=38 vec=99 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[26331,26495])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=39 vec=476 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[26986,27150])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=39 vec=476 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[26331,26495])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=39 vec=476 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[26986,27150])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=39 vec=476 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[26331,26495])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=39 vec=476 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[26986,27150])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=39 vec=476 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[26331,26495])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=39 vec=476 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[26986,27150])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=39 vec=476 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[26331,26495])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=39 vec=476 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[26986,27150])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=39 vec=476 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[26986,27150])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=40 vec=332 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[27641,27805])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=40 vec=332 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[26986,27150])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=40 vec=332 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[27641,27805])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=40 vec=332 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[26986,27150])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=40 vec=332 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[27641,27805])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=40 vec=332 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[26986,27150])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=40 vec=332 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[27641,27805])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=40 vec=332 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[26986,27150])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=40 vec=332 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[27641,27805])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=40 vec=332 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[27641,27805])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=41 vec=504 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[28296,28460])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=41 vec=504 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[27641,27805])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=41 vec=504 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[28296,28460])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=41 vec=504 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[27641,27805])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=41 vec=504 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[28296,28460])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=41 vec=504 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[27641,27805])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=41 vec=504 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[28296,28460])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=41 vec=504 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[27641,27805])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=41 vec=504 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[28296,28460])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=41 vec=504 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[28296,28460])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=42 vec=358 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[28951,29115])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=42 vec=358 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[28296,28460])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=42 vec=358 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[28951,29115])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=42 vec=358 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[28296,28460])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=42 vec=358 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[28951,29115])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=42 vec=358 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[28296,28460])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=42 vec=358 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[28951,29115])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=42 vec=358 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[28296,28460])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=42 vec=358 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[28951,29115])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=42 vec=358 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[28951,29115])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=43 vec=80 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[29606,29770])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=43 vec=80 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[28951,29115])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=43 vec=80 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[29606,29770])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=43 vec=80 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[28951,29115])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=43 vec=80 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[29606,29770])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=43 vec=80 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[28951,29115])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=43 vec=80 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[29606,29770])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=43 vec=80 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[28951,29115])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=43 vec=80 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[29606,29770])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=43 vec=80 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[29606,29770])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=44 vec=23 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[30261,30425])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=44 vec=23 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[29606,29770])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=44 vec=23 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[30261,30425])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=44 vec=23 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[29606,29770])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=44 vec=23 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[30261,30425])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=44 vec=23 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[29606,29770])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=44 vec=23 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[30261,30425])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=44 vec=23 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[29606,29770])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=44 vec=23 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[30261,30425])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=44 vec=23 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[30261,30425])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=45 vec=412 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[30916,31080])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=45 vec=412 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[30261,30425])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=45 vec=412 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[30916,31080])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=45 vec=412 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[30261,30425])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=45 vec=412 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[30916,31080])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=45 vec=412 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[30261,30425])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=45 vec=412 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[30916,31080])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=45 vec=412 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[30261,30425])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=45 vec=412 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[30916,31080])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=45 vec=412 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[30916,31080])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=46 vec=315 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[31571,31735])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=46 vec=315 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[30916,31080])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=46 vec=315 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[31571,31735])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=46 vec=315 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[30916,31080])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=46 vec=315 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[31571,31735])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=46 vec=315 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[30916,31080])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=46 vec=315 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[31571,31735])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=46 vec=315 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[30916,31080])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=46 vec=315 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[31571,31735])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=46 vec=315 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[31571,31735])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=47 vec=50 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[32226,32390])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=47 vec=50 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[31571,31735])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=47 vec=50 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[32226,32390])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=47 vec=50 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[31571,31735])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=47 vec=50 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[32226,32390])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=47 vec=50 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[31571,31735])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=47 vec=50 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[32226,32390])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=47 vec=50 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[31571,31735])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=47 vec=50 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[32226,32390])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=47 vec=50 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[32226,32390])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=48 vec=246 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[32881,33045])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=48 vec=246 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[32226,32390])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=48 vec=246 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[32881,33045])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=48 vec=246 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[32226,32390])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=48 vec=246 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[32881,33045])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=48 vec=246 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[32226,32390])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=48 vec=246 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[32881,33045])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=48 vec=246 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[32226,32390])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=48 vec=246 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[32881,33045])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=48 vec=246 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[32881,33045])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=49 vec=18 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[33536,33700])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=49 vec=18 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[32881,33045])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=49 vec=18 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[33536,33700])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=49 vec=18 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[32881,33045])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=49 vec=18 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[33536,33700])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=49 vec=18 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[32881,33045])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=49 vec=18 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[33536,33700])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=49 vec=18 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[32881,33045])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=49 vec=18 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[33536,33700])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=49 vec=18 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[33536,33700])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=50 vec=76 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[34191,34355])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=50 vec=76 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[33536,33700])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=50 vec=76 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[34191,34355])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=50 vec=76 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[33536,33700])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=50 vec=76 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[34191,34355])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=50 vec=76 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[33536,33700])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=50 vec=76 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[34191,34355])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=50 vec=76 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[33536,33700])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=50 vec=76 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[34191,34355])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=50 vec=76 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[34191,34355])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=51 vec=69 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[34846,35010])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=51 vec=69 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[34191,34355])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=51 vec=69 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[34846,35010])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=51 vec=69 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[34191,34355])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=51 vec=69 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[34846,35010])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=51 vec=69 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[34191,34355])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=51 vec=69 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[34846,35010])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=51 vec=69 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[34191,34355])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=51 vec=69 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[34846,35010])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=51 vec=69 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[34846,35010])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=52 vec=1 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[35501,35665])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=52 vec=1 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[34846,35010])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=52 vec=1 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[35501,35665])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=52 vec=1 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[34846,35010])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=52 vec=1 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[35501,35665])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=52 vec=1 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[34846,35010])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=52 vec=1 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[35501,35665])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=52 vec=1 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[34846,35010])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=52 vec=1 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[35501,35665])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=52 vec=1 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[35501,35665])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=53 vec=137 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[36156,36320])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=53 vec=137 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[35501,35665])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=53 vec=137 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[36156,36320])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=53 vec=137 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[35501,35665])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=53 vec=137 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[36156,36320])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=53 vec=137 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[35501,35665])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=53 vec=137 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[36156,36320])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=53 vec=137 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[35501,35665])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=53 vec=137 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[36156,36320])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=53 vec=137 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[36156,36320])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=54 vec=360 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[36811,36975])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=54 vec=360 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[36156,36320])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=54 vec=360 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[36811,36975])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=54 vec=360 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[36156,36320])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=54 vec=360 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[36811,36975])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=54 vec=360 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[36156,36320])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=54 vec=360 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[36811,36975])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=54 vec=360 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[36156,36320])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=54 vec=360 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[36811,36975])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=54 vec=360 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[36811,36975])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=55 vec=511 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[37466,37630])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=55 vec=511 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[36811,36975])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=55 vec=511 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[37466,37630])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=55 vec=511 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[36811,36975])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=55 vec=511 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[37466,37630])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=55 vec=511 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[36811,36975])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=55 vec=511 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[37466,37630])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=55 vec=511 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[36811,36975])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=55 vec=511 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[37466,37630])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=55 vec=511 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[37466,37630])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=56 vec=415 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[38121,38285])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=56 vec=415 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[37466,37630])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=56 vec=415 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[38121,38285])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=56 vec=415 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[37466,37630])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=56 vec=415 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[38121,38285])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=56 vec=415 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[37466,37630])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=56 vec=415 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[38121,38285])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=56 vec=415 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[37466,37630])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=56 vec=415 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[38121,38285])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=56 vec=415 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[38121,38285])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=57 vec=284 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[38776,38940])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=57 vec=284 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[38121,38285])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=57 vec=284 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[38776,38940])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=57 vec=284 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[38121,38285])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=57 vec=284 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[38776,38940])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=57 vec=284 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[38121,38285])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=57 vec=284 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[38776,38940])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=57 vec=284 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[38121,38285])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=57 vec=284 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[38776,38940])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=57 vec=284 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[38776,38940])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=58 vec=322 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[39431,39595])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=58 vec=322 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[38776,38940])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=58 vec=322 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[39431,39595])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=58 vec=322 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[38776,38940])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=58 vec=322 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[39431,39595])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=58 vec=322 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[38776,38940])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=58 vec=322 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[39431,39595])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=58 vec=322 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[38776,38940])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=58 vec=322 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[39431,39595])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=58 vec=322 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[39431,39595])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=59 vec=406 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[40086,40250])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=59 vec=406 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[39431,39595])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=59 vec=406 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[40086,40250])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=59 vec=406 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[39431,39595])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=59 vec=406 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[40086,40250])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=59 vec=406 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[39431,39595])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=59 vec=406 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[40086,40250])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=59 vec=406 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[39431,39595])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=59 vec=406 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[40086,40250])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=59 vec=406 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[40086,40250])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=60 vec=79 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[40741,40905])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=60 vec=79 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[40086,40250])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=60 vec=79 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[40741,40905])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=60 vec=79 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[40086,40250])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=60 vec=79 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[40741,40905])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=60 vec=79 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[40086,40250])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=60 vec=79 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[40741,40905])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=60 vec=79 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[40086,40250])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=60 vec=79 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[40741,40905])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=60 vec=79 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[40741,40905])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=61 vec=91 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[41396,41560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=61 vec=91 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[40741,40905])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=61 vec=91 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[41396,41560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=61 vec=91 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[40741,40905])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=61 vec=91 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[41396,41560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=61 vec=91 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[40741,40905])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=61 vec=91 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[41396,41560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=61 vec=91 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[40741,40905])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=61 vec=91 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[41396,41560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=61 vec=91 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[41396,41560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=62 vec=490 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[42051,42215])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=62 vec=490 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[41396,41560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=62 vec=490 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[42051,42215])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=62 vec=490 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[41396,41560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=62 vec=490 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[42051,42215])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=62 vec=490 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[41396,41560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=62 vec=490 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[42051,42215])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=62 vec=490 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[41396,41560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=62 vec=490 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[42051,42215])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=62 vec=490 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[42051,42215])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=63 vec=351 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[42706,42870])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=63 vec=351 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[42051,42215])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=63 vec=351 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[42706,42870])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=63 vec=351 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[42051,42215])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=63 vec=351 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[42706,42870])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=63 vec=351 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[42051,42215])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=63 vec=351 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[42706,42870])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=63 vec=351 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[42051,42215])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=63 vec=351 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[42706,42870])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=63 vec=351 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[42706,42870])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=64 vec=128 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[43361,43525])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=64 vec=128 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[42706,42870])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=64 vec=128 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[43361,43525])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=64 vec=128 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[42706,42870])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=64 vec=128 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[43361,43525])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=64 vec=128 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[42706,42870])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=64 vec=128 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[43361,43525])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=64 vec=128 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[42706,42870])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=64 vec=128 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[43361,43525])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=64 vec=128 reg c4 expected=0 measured=$&m"
end
echo "CHKVEC k=64 vec=128 done"
let m = mean(v(xdut.s0)[43361,43525])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=65 vec=6 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[44016,44180])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=65 vec=6 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[43361,43525])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=65 vec=6 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[44016,44180])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=65 vec=6 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[43361,43525])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=65 vec=6 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[44016,44180])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=65 vec=6 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[43361,43525])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=65 vec=6 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[44016,44180])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=65 vec=6 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[43361,43525])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=65 vec=6 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[44016,44180])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=65 vec=6 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[44016,44180])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=66 vec=253 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[44671,44835])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=66 vec=253 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[44016,44180])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=66 vec=253 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[44671,44835])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=66 vec=253 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[44016,44180])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=66 vec=253 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[44671,44835])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=66 vec=253 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[44016,44180])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=66 vec=253 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[44671,44835])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=66 vec=253 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[44016,44180])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=66 vec=253 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[44671,44835])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=66 vec=253 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[44671,44835])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=67 vec=103 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[45326,45490])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=67 vec=103 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[44671,44835])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=67 vec=103 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[45326,45490])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=67 vec=103 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[44671,44835])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=67 vec=103 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[45326,45490])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=67 vec=103 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[44671,44835])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=67 vec=103 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[45326,45490])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=67 vec=103 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[44671,44835])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=67 vec=103 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[45326,45490])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=67 vec=103 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[45326,45490])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=68 vec=86 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[45981,46145])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=68 vec=86 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[45326,45490])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=68 vec=86 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[45981,46145])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=68 vec=86 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[45326,45490])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=68 vec=86 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[45981,46145])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=68 vec=86 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[45326,45490])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=68 vec=86 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[45981,46145])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=68 vec=86 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[45326,45490])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=68 vec=86 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[45981,46145])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=68 vec=86 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[45981,46145])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=69 vec=222 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[46636,46800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=69 vec=222 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[45981,46145])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=69 vec=222 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[46636,46800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=69 vec=222 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[45981,46145])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=69 vec=222 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[46636,46800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=69 vec=222 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[45981,46145])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=69 vec=222 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[46636,46800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=69 vec=222 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[45981,46145])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=69 vec=222 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[46636,46800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=69 vec=222 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[46636,46800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=70 vec=430 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[47291,47455])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=70 vec=430 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[46636,46800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=70 vec=430 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[47291,47455])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=70 vec=430 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[46636,46800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=70 vec=430 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[47291,47455])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=70 vec=430 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[46636,46800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=70 vec=430 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[47291,47455])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=70 vec=430 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[46636,46800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=70 vec=430 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[47291,47455])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=70 vec=430 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[47291,47455])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=71 vec=142 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[47946,48110])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=71 vec=142 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[47291,47455])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=71 vec=142 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[47946,48110])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=71 vec=142 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[47291,47455])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=71 vec=142 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[47946,48110])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=71 vec=142 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[47291,47455])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=71 vec=142 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[47946,48110])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=71 vec=142 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[47291,47455])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=71 vec=142 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[47946,48110])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=71 vec=142 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[47946,48110])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=72 vec=169 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[48601,48765])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=72 vec=169 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[47946,48110])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=72 vec=169 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[48601,48765])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=72 vec=169 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[47946,48110])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=72 vec=169 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[48601,48765])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=72 vec=169 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[47946,48110])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=72 vec=169 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[48601,48765])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=72 vec=169 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[47946,48110])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=72 vec=169 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[48601,48765])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=72 vec=169 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[48601,48765])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=73 vec=234 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[49256,49420])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=73 vec=234 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[48601,48765])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=73 vec=234 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[49256,49420])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=73 vec=234 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[48601,48765])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=73 vec=234 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[49256,49420])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=73 vec=234 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[48601,48765])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=73 vec=234 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[49256,49420])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=73 vec=234 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[48601,48765])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=73 vec=234 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[49256,49420])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=73 vec=234 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[49256,49420])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=74 vec=144 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[49911,50075])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=74 vec=144 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[49256,49420])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=74 vec=144 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[49911,50075])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=74 vec=144 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[49256,49420])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=74 vec=144 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[49911,50075])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=74 vec=144 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[49256,49420])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=74 vec=144 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[49911,50075])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=74 vec=144 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[49256,49420])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=74 vec=144 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[49911,50075])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=74 vec=144 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[49911,50075])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=75 vec=149 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[50566,50730])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=75 vec=149 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[49911,50075])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=75 vec=149 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[50566,50730])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=75 vec=149 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[49911,50075])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=75 vec=149 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[50566,50730])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=75 vec=149 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[49911,50075])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=75 vec=149 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[50566,50730])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=75 vec=149 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[49911,50075])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=75 vec=149 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[50566,50730])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=75 vec=149 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[50566,50730])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=76 vec=96 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[51221,51385])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=76 vec=96 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[50566,50730])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=76 vec=96 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[51221,51385])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=76 vec=96 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[50566,50730])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=76 vec=96 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[51221,51385])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=76 vec=96 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[50566,50730])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=76 vec=96 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[51221,51385])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=76 vec=96 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[50566,50730])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=76 vec=96 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[51221,51385])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=76 vec=96 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[51221,51385])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=77 vec=92 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[51876,52040])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=77 vec=92 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[51221,51385])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=77 vec=92 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[51876,52040])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=77 vec=92 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[51221,51385])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=77 vec=92 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[51876,52040])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=77 vec=92 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[51221,51385])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=77 vec=92 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[51876,52040])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=77 vec=92 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[51221,51385])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=77 vec=92 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[51876,52040])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=77 vec=92 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[51876,52040])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=78 vec=81 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[52531,52695])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=78 vec=81 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[51876,52040])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=78 vec=81 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[52531,52695])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=78 vec=81 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[51876,52040])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=78 vec=81 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[52531,52695])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=78 vec=81 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[51876,52040])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=78 vec=81 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[52531,52695])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=78 vec=81 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[51876,52040])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=78 vec=81 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[52531,52695])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=78 vec=81 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[52531,52695])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=79 vec=483 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[53186,53350])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=79 vec=483 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[52531,52695])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=79 vec=483 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[53186,53350])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=79 vec=483 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[52531,52695])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=79 vec=483 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[53186,53350])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=79 vec=483 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[52531,52695])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=79 vec=483 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[53186,53350])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=79 vec=483 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[52531,52695])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=79 vec=483 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[53186,53350])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=79 vec=483 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[53186,53350])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=80 vec=487 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[53841,54005])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=80 vec=487 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[53186,53350])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=80 vec=487 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[53841,54005])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=80 vec=487 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[53186,53350])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=80 vec=487 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[53841,54005])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=80 vec=487 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[53186,53350])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=80 vec=487 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[53841,54005])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=80 vec=487 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[53186,53350])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=80 vec=487 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[53841,54005])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=80 vec=487 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[53841,54005])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=81 vec=124 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[54496,54660])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=81 vec=124 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[53841,54005])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=81 vec=124 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[54496,54660])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=81 vec=124 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[53841,54005])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=81 vec=124 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[54496,54660])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=81 vec=124 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[53841,54005])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=81 vec=124 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[54496,54660])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=81 vec=124 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[53841,54005])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=81 vec=124 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[54496,54660])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=81 vec=124 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[54496,54660])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=82 vec=286 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[55151,55315])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=82 vec=286 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[54496,54660])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=82 vec=286 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[55151,55315])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=82 vec=286 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[54496,54660])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=82 vec=286 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[55151,55315])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=82 vec=286 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[54496,54660])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=82 vec=286 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[55151,55315])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=82 vec=286 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[54496,54660])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=82 vec=286 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[55151,55315])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=82 vec=286 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[55151,55315])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=83 vec=300 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[55806,55970])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=83 vec=300 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[55151,55315])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=83 vec=300 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[55806,55970])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=83 vec=300 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[55151,55315])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=83 vec=300 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[55806,55970])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=83 vec=300 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[55151,55315])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=83 vec=300 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[55806,55970])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=83 vec=300 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[55151,55315])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=83 vec=300 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[55806,55970])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=83 vec=300 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[55806,55970])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=84 vec=479 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[56461,56625])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=84 vec=479 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[55806,55970])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=84 vec=479 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[56461,56625])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=84 vec=479 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[55806,55970])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=84 vec=479 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[56461,56625])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=84 vec=479 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[55806,55970])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=84 vec=479 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[56461,56625])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=84 vec=479 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[55806,55970])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=84 vec=479 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[56461,56625])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=84 vec=479 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[56461,56625])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=85 vec=334 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[57116,57280])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=85 vec=334 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[56461,56625])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=85 vec=334 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[57116,57280])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=85 vec=334 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[56461,56625])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=85 vec=334 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[57116,57280])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=85 vec=334 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[56461,56625])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=85 vec=334 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[57116,57280])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=85 vec=334 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[56461,56625])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=85 vec=334 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[57116,57280])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=85 vec=334 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[57116,57280])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=86 vec=158 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[57771,57935])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=86 vec=158 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[57116,57280])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=86 vec=158 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[57771,57935])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=86 vec=158 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[57116,57280])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=86 vec=158 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[57771,57935])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=86 vec=158 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[57116,57280])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=86 vec=158 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[57771,57935])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=86 vec=158 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[57116,57280])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=86 vec=158 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[57771,57935])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=86 vec=158 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[57771,57935])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=87 vec=93 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[58426,58590])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=87 vec=93 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[57771,57935])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=87 vec=93 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[58426,58590])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=87 vec=93 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[57771,57935])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=87 vec=93 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[58426,58590])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=87 vec=93 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[57771,57935])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=87 vec=93 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[58426,58590])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=87 vec=93 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[57771,57935])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=87 vec=93 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[58426,58590])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=87 vec=93 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[58426,58590])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=88 vec=382 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[59081,59245])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=88 vec=382 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[58426,58590])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=88 vec=382 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[59081,59245])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=88 vec=382 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[58426,58590])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=88 vec=382 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[59081,59245])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=88 vec=382 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[58426,58590])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=88 vec=382 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[59081,59245])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=88 vec=382 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[58426,58590])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=88 vec=382 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[59081,59245])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=88 vec=382 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[59081,59245])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=89 vec=220 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[59736,59900])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=89 vec=220 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[59081,59245])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=89 vec=220 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[59736,59900])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=89 vec=220 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[59081,59245])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=89 vec=220 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[59736,59900])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=89 vec=220 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[59081,59245])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=89 vec=220 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[59736,59900])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=89 vec=220 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[59081,59245])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=89 vec=220 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[59736,59900])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=89 vec=220 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[59736,59900])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=90 vec=293 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[60391,60555])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=90 vec=293 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[59736,59900])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=90 vec=293 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[60391,60555])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=90 vec=293 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[59736,59900])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=90 vec=293 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[60391,60555])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=90 vec=293 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[59736,59900])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=90 vec=293 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[60391,60555])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=90 vec=293 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[59736,59900])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=90 vec=293 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[60391,60555])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=90 vec=293 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[60391,60555])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=91 vec=121 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[61046,61210])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=91 vec=121 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[60391,60555])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=91 vec=121 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[61046,61210])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=91 vec=121 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[60391,60555])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=91 vec=121 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[61046,61210])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=91 vec=121 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[60391,60555])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=91 vec=121 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[61046,61210])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=91 vec=121 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[60391,60555])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=91 vec=121 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[61046,61210])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=91 vec=121 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[61046,61210])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=92 vec=341 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[61701,61865])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=92 vec=341 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[61046,61210])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=92 vec=341 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[61701,61865])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=92 vec=341 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[61046,61210])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=92 vec=341 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[61701,61865])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=92 vec=341 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[61046,61210])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=92 vec=341 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[61701,61865])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=92 vec=341 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[61046,61210])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=92 vec=341 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[61701,61865])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=92 vec=341 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[61701,61865])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=93 vec=378 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[62356,62520])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=93 vec=378 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[61701,61865])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=93 vec=378 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[62356,62520])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=93 vec=378 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[61701,61865])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=93 vec=378 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[62356,62520])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=93 vec=378 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[61701,61865])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=93 vec=378 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[62356,62520])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=93 vec=378 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[61701,61865])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=93 vec=378 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[62356,62520])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=93 vec=378 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[62356,62520])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=94 vec=359 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[63011,63175])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=94 vec=359 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[62356,62520])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=94 vec=359 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[63011,63175])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=94 vec=359 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[62356,62520])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=94 vec=359 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[63011,63175])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=94 vec=359 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[62356,62520])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=94 vec=359 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[63011,63175])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=94 vec=359 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[62356,62520])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=94 vec=359 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[63011,63175])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=94 vec=359 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[63011,63175])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=95 vec=289 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[63666,63830])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=95 vec=289 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[63011,63175])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=95 vec=289 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[63666,63830])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=95 vec=289 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[63011,63175])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=95 vec=289 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[63666,63830])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=95 vec=289 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[63011,63175])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=95 vec=289 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[63666,63830])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=95 vec=289 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[63011,63175])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=95 vec=289 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[63666,63830])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=95 vec=289 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[63666,63830])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=96 vec=384 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[64321,64485])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=96 vec=384 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[63666,63830])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=96 vec=384 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[64321,64485])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=96 vec=384 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[63666,63830])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=96 vec=384 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[64321,64485])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=96 vec=384 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[63666,63830])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=96 vec=384 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[64321,64485])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=96 vec=384 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[63666,63830])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=96 vec=384 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[64321,64485])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=96 vec=384 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[64321,64485])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=97 vec=238 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[64976,65140])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=97 vec=238 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[64321,64485])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=97 vec=238 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[64976,65140])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=97 vec=238 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[64321,64485])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=97 vec=238 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[64976,65140])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=97 vec=238 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[64321,64485])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=97 vec=238 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[64976,65140])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=97 vec=238 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[64321,64485])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=97 vec=238 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[64976,65140])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=97 vec=238 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[64976,65140])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=98 vec=53 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[65631,65795])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=98 vec=53 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[64976,65140])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=98 vec=53 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[65631,65795])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=98 vec=53 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[64976,65140])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=98 vec=53 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[65631,65795])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=98 vec=53 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[64976,65140])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=98 vec=53 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[65631,65795])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=98 vec=53 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[64976,65140])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=98 vec=53 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[65631,65795])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=98 vec=53 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[65631,65795])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=99 vec=243 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[66286,66450])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=99 vec=243 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[65631,65795])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=99 vec=243 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[66286,66450])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=99 vec=243 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[65631,65795])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=99 vec=243 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[66286,66450])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=99 vec=243 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[65631,65795])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=99 vec=243 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[66286,66450])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=99 vec=243 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[65631,65795])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=99 vec=243 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[66286,66450])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=99 vec=243 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[66286,66450])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=100 vec=278 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[66941,67105])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=100 vec=278 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[66286,66450])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=100 vec=278 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[66941,67105])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=100 vec=278 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[66286,66450])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=100 vec=278 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[66941,67105])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=100 vec=278 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[66286,66450])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=100 vec=278 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[66941,67105])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=100 vec=278 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[66286,66450])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=100 vec=278 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[66941,67105])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=100 vec=278 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[66941,67105])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=101 vec=218 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[67596,67760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=101 vec=218 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[66941,67105])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=101 vec=218 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[67596,67760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=101 vec=218 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[66941,67105])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=101 vec=218 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[67596,67760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=101 vec=218 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[66941,67105])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=101 vec=218 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[67596,67760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=101 vec=218 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[66941,67105])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=101 vec=218 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[67596,67760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=101 vec=218 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[67596,67760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=102 vec=244 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[68251,68415])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=102 vec=244 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[67596,67760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=102 vec=244 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[68251,68415])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=102 vec=244 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[67596,67760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=102 vec=244 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[68251,68415])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=102 vec=244 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[67596,67760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=102 vec=244 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[68251,68415])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=102 vec=244 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[67596,67760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=102 vec=244 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[68251,68415])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=102 vec=244 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[68251,68415])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=103 vec=307 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[68906,69070])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=103 vec=307 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[68251,68415])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=103 vec=307 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[68906,69070])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=103 vec=307 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[68251,68415])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=103 vec=307 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[68906,69070])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=103 vec=307 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[68251,68415])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=103 vec=307 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[68906,69070])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=103 vec=307 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[68251,68415])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=103 vec=307 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[68906,69070])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=103 vec=307 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[68906,69070])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=104 vec=237 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[69561,69725])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=104 vec=237 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[68906,69070])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=104 vec=237 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[69561,69725])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=104 vec=237 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[68906,69070])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=104 vec=237 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[69561,69725])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=104 vec=237 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[68906,69070])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=104 vec=237 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[69561,69725])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=104 vec=237 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[68906,69070])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=104 vec=237 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[69561,69725])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=104 vec=237 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[69561,69725])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=105 vec=249 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[70216,70380])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=105 vec=249 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[69561,69725])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=105 vec=249 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[70216,70380])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=105 vec=249 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[69561,69725])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=105 vec=249 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[70216,70380])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=105 vec=249 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[69561,69725])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=105 vec=249 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[70216,70380])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=105 vec=249 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[69561,69725])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=105 vec=249 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[70216,70380])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=105 vec=249 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[70216,70380])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=106 vec=306 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[70871,71035])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=106 vec=306 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[70216,70380])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=106 vec=306 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[70871,71035])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=106 vec=306 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[70216,70380])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=106 vec=306 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[70871,71035])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=106 vec=306 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[70216,70380])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=106 vec=306 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[70871,71035])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=106 vec=306 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[70216,70380])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=106 vec=306 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[70871,71035])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=106 vec=306 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[70871,71035])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=107 vec=383 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[71526,71690])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=107 vec=383 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[70871,71035])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=107 vec=383 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[71526,71690])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=107 vec=383 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[70871,71035])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=107 vec=383 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[71526,71690])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=107 vec=383 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[70871,71035])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=107 vec=383 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[71526,71690])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=107 vec=383 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[70871,71035])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=107 vec=383 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[71526,71690])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=107 vec=383 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[71526,71690])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=108 vec=168 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[72181,72345])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=108 vec=168 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[71526,71690])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=108 vec=168 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[72181,72345])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=108 vec=168 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[71526,71690])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=108 vec=168 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[72181,72345])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=108 vec=168 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[71526,71690])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=108 vec=168 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[72181,72345])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=108 vec=168 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[71526,71690])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=108 vec=168 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[72181,72345])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=108 vec=168 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[72181,72345])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=109 vec=54 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[72836,73000])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=109 vec=54 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[72181,72345])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=109 vec=54 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[72836,73000])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=109 vec=54 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[72181,72345])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=109 vec=54 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[72836,73000])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=109 vec=54 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[72181,72345])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=109 vec=54 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[72836,73000])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=109 vec=54 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[72181,72345])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=109 vec=54 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[72836,73000])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=109 vec=54 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[72836,73000])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=110 vec=226 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[73491,73655])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=110 vec=226 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[72836,73000])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=110 vec=226 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[73491,73655])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=110 vec=226 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[72836,73000])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=110 vec=226 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[73491,73655])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=110 vec=226 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[72836,73000])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=110 vec=226 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[73491,73655])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=110 vec=226 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[72836,73000])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=110 vec=226 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[73491,73655])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=110 vec=226 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[73491,73655])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=111 vec=277 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[74146,74310])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=111 vec=277 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[73491,73655])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=111 vec=277 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[74146,74310])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=111 vec=277 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[73491,73655])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=111 vec=277 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[74146,74310])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=111 vec=277 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[73491,73655])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=111 vec=277 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[74146,74310])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=111 vec=277 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[73491,73655])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=111 vec=277 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[74146,74310])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=111 vec=277 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[74146,74310])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=112 vec=4 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[74801,74965])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=112 vec=4 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[74146,74310])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=112 vec=4 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[74801,74965])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=112 vec=4 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[74146,74310])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=112 vec=4 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[74801,74965])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=112 vec=4 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[74146,74310])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=112 vec=4 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[74801,74965])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=112 vec=4 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[74146,74310])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=112 vec=4 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[74801,74965])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=112 vec=4 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[74801,74965])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=113 vec=145 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[75456,75620])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=113 vec=145 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[74801,74965])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=113 vec=145 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[75456,75620])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=113 vec=145 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[74801,74965])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=113 vec=145 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[75456,75620])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=113 vec=145 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[74801,74965])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=113 vec=145 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[75456,75620])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=113 vec=145 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[74801,74965])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=113 vec=145 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[75456,75620])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=113 vec=145 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[75456,75620])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=114 vec=68 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[76111,76275])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=114 vec=68 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[75456,75620])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=114 vec=68 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[76111,76275])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=114 vec=68 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[75456,75620])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=114 vec=68 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[76111,76275])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=114 vec=68 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[75456,75620])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=114 vec=68 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[76111,76275])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=114 vec=68 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[75456,75620])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=114 vec=68 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[76111,76275])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=114 vec=68 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[76111,76275])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=115 vec=448 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[76766,76930])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=115 vec=448 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[76111,76275])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=115 vec=448 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[76766,76930])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=115 vec=448 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[76111,76275])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=115 vec=448 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[76766,76930])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=115 vec=448 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[76111,76275])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=115 vec=448 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[76766,76930])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=115 vec=448 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[76111,76275])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=115 vec=448 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[76766,76930])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=115 vec=448 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[76766,76930])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=116 vec=314 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[77421,77585])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=116 vec=314 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[76766,76930])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=116 vec=314 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[77421,77585])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=116 vec=314 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[76766,76930])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=116 vec=314 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[77421,77585])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=116 vec=314 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[76766,76930])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=116 vec=314 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[77421,77585])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=116 vec=314 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[76766,76930])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=116 vec=314 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[77421,77585])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=116 vec=314 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[77421,77585])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=117 vec=370 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[78076,78240])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=117 vec=370 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[77421,77585])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=117 vec=370 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[78076,78240])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=117 vec=370 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[77421,77585])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=117 vec=370 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[78076,78240])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=117 vec=370 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[77421,77585])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=117 vec=370 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[78076,78240])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=117 vec=370 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[77421,77585])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=117 vec=370 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[78076,78240])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=117 vec=370 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[78076,78240])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=118 vec=182 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[78731,78895])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=118 vec=182 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[78076,78240])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=118 vec=182 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[78731,78895])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=118 vec=182 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[78076,78240])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=118 vec=182 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[78731,78895])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=118 vec=182 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[78076,78240])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=118 vec=182 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[78731,78895])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=118 vec=182 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[78076,78240])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=118 vec=182 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[78731,78895])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=118 vec=182 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[78731,78895])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=119 vec=126 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[79386,79550])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=119 vec=126 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[78731,78895])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=119 vec=126 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[79386,79550])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=119 vec=126 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[78731,78895])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=119 vec=126 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[79386,79550])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=119 vec=126 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[78731,78895])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=119 vec=126 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[79386,79550])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=119 vec=126 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[78731,78895])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=119 vec=126 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[79386,79550])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=119 vec=126 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[79386,79550])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=120 vec=372 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[80041,80205])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=120 vec=372 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[79386,79550])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=120 vec=372 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[80041,80205])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=120 vec=372 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[79386,79550])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=120 vec=372 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[80041,80205])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=120 vec=372 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[79386,79550])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=120 vec=372 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[80041,80205])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=120 vec=372 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[79386,79550])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=120 vec=372 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[80041,80205])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=120 vec=372 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[80041,80205])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=121 vec=440 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[80696,80860])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=121 vec=440 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[80041,80205])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=121 vec=440 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[80696,80860])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=121 vec=440 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[80041,80205])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=121 vec=440 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[80696,80860])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=121 vec=440 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[80041,80205])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=121 vec=440 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[80696,80860])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=121 vec=440 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[80041,80205])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=121 vec=440 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[80696,80860])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=121 vec=440 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[80696,80860])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=122 vec=439 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[81351,81515])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=122 vec=439 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[80696,80860])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=122 vec=439 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[81351,81515])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=122 vec=439 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[80696,80860])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=122 vec=439 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[81351,81515])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=122 vec=439 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[80696,80860])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=122 vec=439 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[81351,81515])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=122 vec=439 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[80696,80860])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=122 vec=439 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[81351,81515])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=122 vec=439 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[81351,81515])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=123 vec=71 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[82006,82170])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=123 vec=71 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[81351,81515])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=123 vec=71 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[82006,82170])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=123 vec=71 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[81351,81515])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=123 vec=71 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[82006,82170])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=123 vec=71 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[81351,81515])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=123 vec=71 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[82006,82170])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=123 vec=71 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[81351,81515])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=123 vec=71 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[82006,82170])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=123 vec=71 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[82006,82170])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=124 vec=364 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[82661,82825])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=124 vec=364 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[82006,82170])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=124 vec=364 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[82661,82825])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=124 vec=364 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[82006,82170])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=124 vec=364 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[82661,82825])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=124 vec=364 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[82006,82170])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=124 vec=364 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[82661,82825])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=124 vec=364 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[82006,82170])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=124 vec=364 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[82661,82825])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=124 vec=364 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[82661,82825])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=125 vec=443 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[83316,83480])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=125 vec=443 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[82661,82825])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=125 vec=443 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[83316,83480])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=125 vec=443 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[82661,82825])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=125 vec=443 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[83316,83480])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=125 vec=443 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[82661,82825])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=125 vec=443 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[83316,83480])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=125 vec=443 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[82661,82825])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=125 vec=443 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[83316,83480])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=125 vec=443 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[83316,83480])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=126 vec=95 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[83971,84135])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=126 vec=95 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[83316,83480])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=126 vec=95 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[83971,84135])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=126 vec=95 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[83316,83480])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=126 vec=95 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[83971,84135])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=126 vec=95 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[83316,83480])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=126 vec=95 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[83971,84135])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=126 vec=95 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[83316,83480])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=126 vec=95 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[83971,84135])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=126 vec=95 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[83971,84135])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=127 vec=114 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[84626,84790])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=127 vec=114 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[83971,84135])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=127 vec=114 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[84626,84790])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=127 vec=114 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[83971,84135])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=127 vec=114 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[84626,84790])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=127 vec=114 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[83971,84135])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=127 vec=114 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[84626,84790])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=127 vec=114 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[83971,84135])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=127 vec=114 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[84626,84790])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=127 vec=114 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[84626,84790])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=128 vec=469 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[85281,85445])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=128 vec=469 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[84626,84790])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=128 vec=469 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[85281,85445])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=128 vec=469 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[84626,84790])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=128 vec=469 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[85281,85445])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=128 vec=469 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[84626,84790])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=128 vec=469 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[85281,85445])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=128 vec=469 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[84626,84790])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=128 vec=469 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[85281,85445])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T655_c3 k=128 vec=469 reg c4 expected=1 measured=$&m"
end
echo "CHKVEC k=128 vec=469 done"
echo "FUNC_RESULT confirm_T655_c3 checks=$&nchk failures=$&nfail registered_failures=$&nfreg core_window_failures=$&nfcore"

.endc
.end
