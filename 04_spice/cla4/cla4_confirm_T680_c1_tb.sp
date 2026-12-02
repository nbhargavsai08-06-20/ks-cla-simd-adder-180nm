* cla4_confirm_T680_c1_tb.sp - Step 4F registered CLA, all 512 inputs, T = 680 ps (Bhargav 2025102032)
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

VCLK clk 0 PULSE(0 {supply} 3.150000e-10 5.000e-11 5.000e-11 2.900000e-10 6.800000e-10)

VA0 a0 0 PWL(0.000000n 0 0.755000n 0 0.805000n {supply} 1.435000n {supply} 1.485000n 0 2.795000n 0 2.845000n {supply} 4.155000n {supply} 4.205000n 0 4.835000n 0 4.885000n {supply} 5.515000n {supply} 5.565000n 0 6.195000n 0 6.245000n {supply} 6.875000n {supply} 6.925000n 0 7.555000n 0 7.605000n {supply} 8.235000n {supply} 8.285000n 0 10.275000n 0 10.325000n {supply} 11.635000n {supply} 11.685000n 0 12.315000n 0 12.365000n {supply} 13.675000n {supply} 13.725000n 0 15.035000n 0 15.085000n {supply} 16.395000n {supply} 16.445000n 0 17.075000n 0 17.125000n {supply} 19.115000n {supply} 19.165000n 0 19.795000n 0 19.845000n {supply} 20.475000n {supply} 20.525000n 0 22.515000n 0 22.565000n {supply} 25.915000n {supply} 25.965000n 0 26.595000n 0 26.645000n {supply} 27.275000n {supply} 27.325000n 0 27.955000n 0 28.005000n {supply} 28.635000n {supply} 28.685000n 0 29.315000n 0 29.365000n {supply} 31.355000n {supply} 31.405000n 0 32.035000n 0 32.085000n {supply} 32.715000n {supply} 32.765000n 0 34.075000n 0 34.125000n {supply} 35.435000n {supply} 35.485000n 0 36.115000n 0 36.165000n {supply} 37.475000n {supply} 37.525000n 0 38.835000n 0 38.885000n {supply} 39.515000n {supply} 39.565000n 0 42.915000n 0 42.965000n {supply} 48.355000n {supply} 48.405000n 0 49.035000n 0 49.085000n {supply} 49.715000n {supply} 49.765000n 0 50.395000n 0 50.445000n {supply} 51.755000n {supply} 51.805000n 0 52.435000n 0 52.485000n {supply} 53.795000n {supply} 53.845000n 0 55.155000n 0 55.205000n {supply} 55.835000n {supply} 55.885000n 0 56.515000n 0 56.565000n {supply} 57.195000n {supply} 57.245000n 0 58.555000n 0 58.605000n {supply} 59.235000n {supply} 59.285000n 0 59.915000n 0 59.965000n {supply} 60.595000n {supply} 60.645000n 0 62.635000n 0 62.685000n {supply} 63.995000n {supply} 64.045000n 0 64.675000n 0 64.725000n {supply} 68.755000n {supply} 68.805000n 0 69.435000n 0 69.485000n {supply} 71.475000n {supply} 71.525000n 0 72.155000n 0 72.205000n {supply} 72.835000n {supply} 72.885000n 0 74.195000n 0 74.245000n {supply} 74.875000n {supply} 74.925000n 0 75.555000n 0 75.605000n {supply} 76.235000n {supply} 76.285000n 0 77.595000n 0 77.645000n {supply} 78.275000n {supply} 78.325000n 0 78.955000n 0 79.005000n {supply} 81.675000n {supply} 81.725000n 0 85.075000n 0 85.125000n {supply} 85.755000n {supply} 85.805000n 0 87.115000n 0 87.165000n {supply})
VA1 a1 0 PWL(0.000000n {supply} 2.115000n {supply} 2.165000n 0 3.475000n 0 3.525000n {supply} 4.155000n {supply} 4.205000n 0 4.835000n 0 4.885000n {supply} 5.515000n {supply} 5.565000n 0 7.555000n 0 7.605000n {supply} 8.235000n {supply} 8.285000n 0 8.915000n 0 8.965000n {supply} 9.595000n {supply} 9.645000n 0 10.955000n 0 11.005000n {supply} 11.635000n {supply} 11.685000n 0 12.315000n 0 12.365000n {supply} 15.035000n {supply} 15.085000n 0 17.075000n 0 17.125000n {supply} 18.435000n {supply} 18.485000n 0 19.115000n 0 19.165000n {supply} 19.795000n {supply} 19.845000n 0 21.155000n 0 21.205000n {supply} 24.555000n {supply} 24.605000n 0 25.915000n 0 25.965000n {supply} 31.355000n {supply} 31.405000n 0 32.035000n 0 32.085000n {supply} 32.715000n {supply} 32.765000n 0 33.395000n 0 33.445000n {supply} 34.755000n {supply} 34.805000n 0 36.115000n 0 36.165000n {supply} 36.795000n {supply} 36.845000n 0 37.475000n 0 37.525000n {supply} 38.835000n {supply} 38.885000n 0 39.515000n 0 39.565000n {supply} 40.195000n {supply} 40.245000n 0 42.915000n 0 42.965000n {supply} 47.675000n {supply} 47.725000n 0 49.715000n 0 49.765000n {supply} 53.795000n {supply} 53.845000n 0 54.475000n 0 54.525000n {supply} 55.835000n {supply} 55.885000n 0 57.195000n 0 57.245000n {supply} 59.235000n {supply} 59.285000n 0 59.915000n 0 59.965000n {supply} 60.595000n {supply} 60.645000n 0 61.955000n 0 62.005000n {supply} 63.315000n {supply} 63.365000n 0 63.995000n 0 64.045000n {supply} 65.355000n {supply} 65.405000n 0 66.035000n 0 66.085000n {supply} 67.395000n {supply} 67.445000n 0 68.755000n 0 68.805000n {supply} 70.795000n {supply} 70.845000n 0 71.475000n 0 71.525000n {supply} 72.835000n {supply} 72.885000n 0 73.515000n 0 73.565000n {supply} 74.195000n {supply} 74.245000n 0 75.555000n 0 75.605000n {supply} 76.915000n {supply} 76.965000n 0 78.275000n 0 78.325000n {supply} 78.955000n {supply} 79.005000n 0 80.315000n 0 80.365000n {supply} 80.995000n {supply} 81.045000n 0 81.675000n 0 81.725000n {supply} 83.035000n {supply} 83.085000n 0 86.435000n 0 86.485000n {supply})
VA2 a2 0 PWL(0.000000n 0 1.435000n 0 1.485000n {supply} 2.795000n {supply} 2.845000n 0 4.835000n 0 4.885000n {supply} 6.195000n {supply} 6.245000n 0 8.915000n 0 8.965000n {supply} 9.595000n {supply} 9.645000n 0 10.275000n 0 10.325000n {supply} 10.955000n {supply} 11.005000n 0 12.315000n 0 12.365000n {supply} 12.995000n {supply} 13.045000n 0 13.675000n 0 13.725000n {supply} 15.035000n {supply} 15.085000n 0 17.755000n 0 17.805000n {supply} 19.795000n {supply} 19.845000n 0 21.835000n 0 21.885000n {supply} 22.515000n {supply} 22.565000n 0 23.195000n 0 23.245000n {supply} 23.875000n {supply} 23.925000n 0 24.555000n 0 24.605000n {supply} 25.235000n {supply} 25.285000n 0 29.995000n 0 30.045000n {supply} 30.675000n {supply} 30.725000n 0 32.035000n 0 32.085000n {supply} 33.395000n {supply} 33.445000n 0 34.755000n 0 34.805000n {supply} 35.435000n {supply} 35.485000n 0 36.115000n 0 36.165000n {supply} 36.795000n {supply} 36.845000n 0 37.475000n 0 37.525000n {supply} 40.195000n {supply} 40.245000n 0 40.875000n 0 40.925000n {supply} 41.555000n {supply} 41.605000n 0 42.915000n 0 42.965000n {supply} 43.595000n {supply} 43.645000n 0 45.635000n 0 45.685000n {supply} 46.315000n {supply} 46.365000n 0 46.995000n 0 47.045000n {supply} 51.075000n {supply} 51.125000n 0 51.755000n 0 51.805000n {supply} 52.435000n {supply} 52.485000n 0 57.195000n 0 57.245000n {supply} 57.875000n {supply} 57.925000n 0 58.555000n 0 58.605000n {supply} 59.915000n {supply} 59.965000n 0 60.595000n 0 60.645000n {supply} 61.275000n {supply} 61.325000n 0 61.955000n 0 62.005000n {supply} 63.995000n {supply} 64.045000n 0 66.715000n 0 66.765000n {supply} 67.395000n {supply} 67.445000n 0 69.435000n 0 69.485000n {supply} 70.795000n {supply} 70.845000n 0 72.155000n 0 72.205000n {supply} 73.515000n {supply} 73.565000n 0 74.195000n 0 74.245000n {supply} 75.555000n {supply} 75.605000n 0 76.235000n 0 76.285000n {supply} 76.915000n {supply} 76.965000n 0 78.275000n 0 78.325000n {supply} 78.955000n {supply} 79.005000n 0 79.635000n 0 79.685000n {supply} 81.675000n {supply} 81.725000n 0 83.035000n 0 83.085000n {supply} 84.395000n {supply} 84.445000n 0 85.755000n 0 85.805000n {supply})
VA3 a3 0 PWL(0.000000n {supply} 2.115000n {supply} 2.165000n 0 2.795000n 0 2.845000n {supply} 4.155000n {supply} 4.205000n 0 4.835000n 0 4.885000n {supply} 6.195000n {supply} 6.245000n 0 7.555000n 0 7.605000n {supply} 9.595000n {supply} 9.645000n 0 10.275000n 0 10.325000n {supply} 10.955000n {supply} 11.005000n 0 12.995000n 0 13.045000n {supply} 13.675000n {supply} 13.725000n 0 14.355000n 0 14.405000n {supply} 15.035000n {supply} 15.085000n 0 17.075000n 0 17.125000n {supply} 17.755000n {supply} 17.805000n 0 19.115000n 0 19.165000n {supply} 21.155000n {supply} 21.205000n 0 21.835000n 0 21.885000n {supply} 22.515000n {supply} 22.565000n 0 23.195000n 0 23.245000n {supply} 25.235000n {supply} 25.285000n 0 25.915000n 0 25.965000n {supply} 26.595000n {supply} 26.645000n 0 27.275000n 0 27.325000n {supply} 27.955000n {supply} 28.005000n 0 28.635000n 0 28.685000n {supply} 29.995000n {supply} 30.045000n 0 31.355000n 0 31.405000n {supply} 33.395000n {supply} 33.445000n 0 34.075000n 0 34.125000n {supply} 34.755000n {supply} 34.805000n 0 35.435000n 0 35.485000n {supply} 36.115000n {supply} 36.165000n 0 38.835000n 0 38.885000n {supply} 40.875000n {supply} 40.925000n 0 41.555000n 0 41.605000n {supply} 43.595000n {supply} 43.645000n 0 45.635000n 0 45.685000n {supply} 46.315000n {supply} 46.365000n 0 49.035000n 0 49.085000n {supply} 51.075000n {supply} 51.125000n 0 54.475000n 0 54.525000n {supply} 56.515000n {supply} 56.565000n 0 57.875000n 0 57.925000n {supply} 58.555000n {supply} 58.605000n 0 59.235000n 0 59.285000n {supply} 60.595000n {supply} 60.645000n 0 61.275000n 0 61.325000n {supply} 63.995000n {supply} 64.045000n 0 64.675000n 0 64.725000n {supply} 66.035000n {supply} 66.085000n 0 67.395000n 0 67.445000n {supply} 68.075000n {supply} 68.125000n 0 68.755000n 0 68.805000n {supply} 69.435000n {supply} 69.485000n 0 71.475000n 0 71.525000n {supply} 72.155000n {supply} 72.205000n 0 72.835000n 0 72.885000n {supply} 74.195000n {supply} 74.245000n 0 74.875000n 0 74.925000n {supply} 76.235000n {supply} 76.285000n 0 76.915000n 0 76.965000n {supply} 78.955000n {supply} 79.005000n 0 79.635000n 0 79.685000n {supply} 80.995000n {supply} 81.045000n 0 81.675000n 0 81.725000n {supply} 82.355000n {supply} 82.405000n 0 83.035000n 0 83.085000n {supply} 83.715000n {supply} 83.765000n 0 85.075000n 0 85.125000n {supply} 86.435000n {supply} 86.485000n 0)
VB0 b0 0 PWL(0.000000n 0 3.475000n 0 3.525000n {supply} 4.835000n {supply} 4.885000n 0 8.235000n 0 8.285000n {supply} 8.915000n {supply} 8.965000n 0 9.595000n 0 9.645000n {supply} 13.675000n {supply} 13.725000n 0 15.035000n 0 15.085000n {supply} 15.715000n {supply} 15.765000n 0 18.435000n 0 18.485000n {supply} 23.195000n {supply} 23.245000n 0 23.875000n 0 23.925000n {supply} 24.555000n {supply} 24.605000n 0 26.595000n 0 26.645000n {supply} 27.275000n {supply} 27.325000n 0 28.635000n 0 28.685000n {supply} 29.315000n {supply} 29.365000n 0 31.355000n 0 31.405000n {supply} 32.035000n {supply} 32.085000n 0 34.075000n 0 34.125000n {supply} 34.755000n {supply} 34.805000n 0 38.835000n 0 38.885000n {supply} 40.195000n {supply} 40.245000n 0 42.915000n 0 42.965000n {supply} 43.595000n {supply} 43.645000n 0 45.635000n 0 45.685000n {supply} 46.315000n {supply} 46.365000n 0 46.995000n 0 47.045000n {supply} 49.715000n {supply} 49.765000n 0 50.395000n 0 50.445000n {supply} 51.075000n {supply} 51.125000n 0 53.115000n 0 53.165000n {supply} 53.795000n {supply} 53.845000n 0 57.195000n 0 57.245000n {supply} 57.875000n {supply} 57.925000n 0 59.235000n 0 59.285000n {supply} 59.915000n {supply} 59.965000n 0 61.275000n 0 61.325000n {supply} 61.955000n {supply} 62.005000n 0 63.315000n 0 63.365000n {supply} 63.995000n {supply} 64.045000n 0 64.675000n 0 64.725000n {supply} 65.355000n {supply} 65.405000n 0 66.715000n 0 66.765000n {supply} 67.395000n {supply} 67.445000n 0 68.075000n 0 68.125000n {supply} 68.755000n {supply} 68.805000n 0 69.435000n 0 69.485000n {supply} 72.835000n {supply} 72.885000n 0 74.195000n 0 74.245000n {supply} 74.875000n {supply} 74.925000n 0 76.235000n 0 76.285000n {supply} 77.595000n {supply} 77.645000n 0 78.275000n 0 78.325000n {supply} 78.955000n {supply} 79.005000n 0 80.995000n 0 81.045000n {supply} 81.675000n {supply} 81.725000n 0 83.715000n 0 83.765000n {supply} 85.755000n {supply} 85.805000n 0 86.435000n 0 86.485000n {supply} 87.115000n {supply} 87.165000n 0)
VB1 b1 0 PWL(0.000000n 0 0.755000n 0 0.805000n {supply} 2.115000n {supply} 2.165000n 0 2.795000n 0 2.845000n {supply} 4.835000n {supply} 4.885000n 0 10.275000n 0 10.325000n {supply} 10.955000n {supply} 11.005000n 0 11.635000n 0 11.685000n {supply} 12.315000n {supply} 12.365000n 0 14.355000n 0 14.405000n {supply} 15.715000n {supply} 15.765000n 0 16.395000n 0 16.445000n {supply} 17.075000n {supply} 17.125000n 0 17.755000n 0 17.805000n {supply} 19.795000n {supply} 19.845000n 0 21.155000n 0 21.205000n {supply} 22.515000n {supply} 22.565000n 0 23.195000n 0 23.245000n {supply} 23.875000n {supply} 23.925000n 0 24.555000n 0 24.605000n {supply} 27.275000n {supply} 27.325000n 0 28.635000n 0 28.685000n {supply} 29.315000n {supply} 29.365000n 0 30.675000n 0 30.725000n {supply} 34.755000n {supply} 34.805000n 0 38.155000n 0 38.205000n {supply} 40.195000n {supply} 40.245000n 0 40.875000n 0 40.925000n {supply} 41.555000n {supply} 41.605000n 0 42.235000n 0 42.285000n {supply} 43.595000n {supply} 43.645000n 0 44.275000n 0 44.325000n {supply} 44.955000n {supply} 45.005000n 0 48.355000n 0 48.405000n {supply} 49.035000n {supply} 49.085000n 0 50.395000n 0 50.445000n {supply} 53.795000n {supply} 53.845000n 0 55.835000n 0 55.885000n {supply} 57.195000n {supply} 57.245000n 0 57.875000n 0 57.925000n {supply} 58.555000n {supply} 58.605000n 0 59.235000n 0 59.285000n {supply} 61.275000n {supply} 61.325000n 0 61.955000n 0 62.005000n {supply} 62.635000n {supply} 62.685000n 0 63.995000n 0 64.045000n {supply} 66.035000n {supply} 66.085000n 0 66.715000n 0 66.765000n {supply} 67.395000n {supply} 67.445000n 0 69.435000n 0 69.485000n {supply} 71.475000n {supply} 71.525000n 0 74.195000n 0 74.245000n {supply} 75.555000n {supply} 75.605000n 0 78.955000n 0 79.005000n {supply} 79.635000n {supply} 79.685000n 0 80.315000n 0 80.365000n {supply} 81.675000n {supply} 81.725000n 0 83.035000n 0 83.085000n {supply} 83.715000n {supply} 83.765000n 0 85.075000n 0 85.125000n {supply})
VB2 b2 0 PWL(0.000000n {supply} 0.755000n {supply} 0.805000n 0 3.475000n 0 3.525000n {supply} 6.195000n {supply} 6.245000n 0 14.355000n 0 14.405000n {supply} 17.075000n {supply} 17.125000n 0 18.435000n 0 18.485000n {supply} 19.115000n {supply} 19.165000n 0 20.475000n 0 20.525000n {supply} 21.155000n {supply} 21.205000n 0 24.555000n 0 24.605000n {supply} 25.235000n {supply} 25.285000n 0 27.955000n 0 28.005000n {supply} 28.635000n {supply} 28.685000n 0 32.035000n 0 32.085000n {supply} 33.395000n {supply} 33.445000n 0 34.075000n 0 34.125000n {supply} 34.755000n {supply} 34.805000n 0 36.795000n 0 36.845000n {supply} 38.155000n {supply} 38.205000n 0 38.835000n 0 38.885000n {supply} 39.515000n {supply} 39.565000n 0 40.195000n 0 40.245000n {supply} 42.235000n {supply} 42.285000n 0 44.955000n 0 45.005000n {supply} 45.635000n {supply} 45.685000n 0 46.315000n 0 46.365000n {supply} 47.675000n {supply} 47.725000n 0 49.715000n 0 49.765000n {supply} 51.755000n {supply} 51.805000n 0 53.115000n 0 53.165000n {supply} 54.475000n {supply} 54.525000n 0 55.155000n 0 55.205000n {supply} 56.515000n {supply} 56.565000n 0 57.195000n 0 57.245000n {supply} 57.875000n {supply} 57.925000n 0 59.915000n 0 59.965000n {supply} 60.595000n {supply} 60.645000n 0 61.275000n 0 61.325000n {supply} 61.955000n {supply} 62.005000n 0 63.315000n 0 63.365000n {supply} 63.995000n {supply} 64.045000n 0 64.675000n 0 64.725000n {supply} 65.355000n {supply} 65.405000n 0 66.715000n 0 66.765000n {supply} 67.395000n {supply} 67.445000n 0 68.075000n 0 68.125000n {supply} 70.115000n {supply} 70.165000n 0 70.795000n 0 70.845000n {supply} 72.835000n {supply} 72.885000n 0 74.875000n 0 74.925000n {supply} 76.235000n {supply} 76.285000n 0 77.595000n 0 77.645000n {supply} 78.955000n {supply} 79.005000n 0 80.315000n 0 80.365000n {supply} 83.715000n {supply} 83.765000n 0 84.395000n 0 84.445000n {supply} 85.075000n {supply} 85.125000n 0)
VB3 b3 0 PWL(0.000000n 0 1.435000n 0 1.485000n {supply} 2.795000n {supply} 2.845000n 0 5.515000n 0 5.565000n {supply} 6.195000n {supply} 6.245000n 0 8.235000n 0 8.285000n {supply} 8.915000n {supply} 8.965000n 0 10.275000n 0 10.325000n {supply} 12.315000n {supply} 12.365000n 0 13.675000n 0 13.725000n {supply} 14.355000n {supply} 14.405000n 0 16.395000n 0 16.445000n {supply} 18.435000n {supply} 18.485000n 0 19.795000n 0 19.845000n {supply} 20.475000n {supply} 20.525000n 0 21.155000n 0 21.205000n {supply} 22.515000n {supply} 22.565000n 0 23.195000n 0 23.245000n {supply} 24.555000n {supply} 24.605000n 0 25.235000n 0 25.285000n {supply} 25.915000n {supply} 25.965000n 0 27.275000n 0 27.325000n {supply} 27.955000n {supply} 28.005000n 0 28.635000n 0 28.685000n {supply} 29.315000n {supply} 29.365000n 0 30.675000n 0 30.725000n {supply} 33.395000n {supply} 33.445000n 0 35.435000n 0 35.485000n {supply} 36.115000n {supply} 36.165000n 0 37.475000n 0 37.525000n {supply} 38.835000n {supply} 38.885000n 0 39.515000n 0 39.565000n {supply} 40.195000n {supply} 40.245000n 0 40.875000n 0 40.925000n {supply} 43.595000n {supply} 43.645000n 0 44.955000n 0 45.005000n {supply} 46.315000n {supply} 46.365000n 0 46.995000n 0 47.045000n {supply} 48.355000n {supply} 48.405000n 0 49.715000n 0 49.765000n {supply} 51.075000n {supply} 51.125000n 0 53.115000n 0 53.165000n {supply} 53.795000n {supply} 53.845000n 0 54.475000n 0 54.525000n {supply} 55.155000n {supply} 55.205000n 0 56.515000n 0 56.565000n {supply} 59.235000n {supply} 59.285000n 0 60.595000n 0 60.645000n {supply} 61.275000n {supply} 61.325000n 0 63.995000n 0 64.045000n {supply} 72.155000n {supply} 72.205000n 0 72.835000n 0 72.885000n {supply} 73.515000n {supply} 73.565000n 0 74.195000n 0 74.245000n {supply} 76.915000n {supply} 76.965000n 0 77.595000n 0 77.645000n {supply} 78.275000n {supply} 78.325000n 0 82.355000n 0 82.405000n {supply} 83.035000n {supply} 83.085000n 0 83.715000n 0 83.765000n {supply})
VCIN cin 0 PWL(0.000000n 0 0.755000n 0 0.805000n {supply} 1.435000n {supply} 1.485000n 0 2.115000n 0 2.165000n {supply} 2.795000n {supply} 2.845000n 0 3.475000n 0 3.525000n {supply} 4.155000n {supply} 4.205000n 0 4.835000n 0 4.885000n {supply} 5.515000n {supply} 5.565000n 0 6.195000n 0 6.245000n {supply} 7.555000n {supply} 7.605000n 0 8.235000n 0 8.285000n {supply} 10.275000n {supply} 10.325000n 0 12.315000n 0 12.365000n {supply} 13.675000n {supply} 13.725000n 0 14.355000n 0 14.405000n {supply} 15.035000n {supply} 15.085000n 0 16.395000n 0 16.445000n {supply} 17.075000n {supply} 17.125000n 0 19.115000n 0 19.165000n {supply} 20.475000n {supply} 20.525000n 0 23.195000n 0 23.245000n {supply} 24.555000n {supply} 24.605000n 0 25.235000n 0 25.285000n {supply} 25.915000n {supply} 25.965000n 0 27.275000n 0 27.325000n {supply} 27.955000n {supply} 28.005000n 0 28.635000n 0 28.685000n {supply} 31.355000n {supply} 31.405000n 0 34.755000n 0 34.805000n {supply} 35.435000n {supply} 35.485000n 0 36.795000n 0 36.845000n {supply} 37.475000n {supply} 37.525000n 0 38.155000n 0 38.205000n {supply} 40.195000n {supply} 40.245000n 0 42.235000n 0 42.285000n {supply} 44.955000n {supply} 45.005000n 0 46.315000n 0 46.365000n {supply} 49.035000n {supply} 49.085000n 0 51.075000n 0 51.125000n {supply} 51.755000n {supply} 51.805000n 0 53.115000n 0 53.165000n {supply} 53.795000n {supply} 53.845000n 0 55.155000n 0 55.205000n {supply} 55.835000n {supply} 55.885000n 0 58.555000n 0 58.605000n {supply} 60.595000n {supply} 60.645000n 0 61.275000n 0 61.325000n {supply} 61.955000n {supply} 62.005000n 0 63.315000n 0 63.365000n {supply} 63.995000n {supply} 64.045000n 0 65.355000n 0 65.405000n {supply} 66.035000n {supply} 66.085000n 0 66.715000n 0 66.765000n {supply} 68.075000n {supply} 68.125000n 0 68.755000n 0 68.805000n {supply} 69.435000n {supply} 69.485000n 0 70.795000n 0 70.845000n {supply} 72.835000n {supply} 72.885000n 0 73.515000n 0 73.565000n {supply} 74.195000n {supply} 74.245000n 0 74.875000n 0 74.925000n {supply} 75.555000n {supply} 75.605000n 0 76.915000n 0 76.965000n {supply} 77.595000n {supply} 77.645000n 0 78.275000n 0 78.325000n {supply} 78.955000n {supply} 79.005000n 0 79.635000n 0 79.685000n {supply} 80.315000n {supply} 80.365000n 0 80.995000n 0 81.045000n {supply} 83.035000n {supply} 83.085000n 0 83.715000n 0 83.765000n {supply} 84.395000n {supply} 84.445000n 0 85.755000n 0 85.805000n {supply})

XDUT a0 a1 a2 a3 b0 b1 b2 b3 cin clk q0 q1 q2 q3 qc vddi vddc vddo 0 cla4_reg
* revised F3: handout 20λ/10λ inverter on each registered Sum Q; FO1 measurement load on Cout Q
XLS0 q0 l0 vddl 0 inv
XLS1 q1 l1 vddl 0 inv
XLS2 q2 l2 vddl 0 inv
XLS3 q3 l3 vddl 0 inv
XLCO qc lc vddl 0 inv

.save v(clk) v(xdut.qa0) v(xdut.qa1) v(xdut.qa2) v(xdut.qa3) v(xdut.qb0) v(xdut.qb1) v(xdut.qb2) v(xdut.qb3) v(xdut.qcin) v(xdut.s0) v(xdut.s1) v(xdut.s2) v(xdut.s3) v(xdut.c4) v(q0) v(q1) v(q2) v(q3) v(qc) i(vddi) i(vddc) i(vddo) i(vddl)
.tran 1e-12 88.7400n
.control
run
set curplottitle="Bhargav-2025102032-Step4F-confirm_T680_c1"
* (no raw file for confirmation runs)
linearize
let nfail = 0
let nchk = 0
let nfreg = 0
let nfcore = 0
let m = mean(v(xdut.s0)[1496,1666])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=1 vec=299 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[2176,2346])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=1 vec=299 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[1496,1666])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=1 vec=299 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[2176,2346])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=1 vec=299 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[1496,1666])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=1 vec=299 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[2176,2346])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=1 vec=299 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[1496,1666])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=1 vec=299 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[2176,2346])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=1 vec=299 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[1496,1666])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=1 vec=299 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[2176,2346])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=1 vec=299 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[2176,2346])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=2 vec=174 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[2856,3026])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=2 vec=174 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[2176,2346])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=2 vec=174 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[2856,3026])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=2 vec=174 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[2176,2346])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=2 vec=174 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[2856,3026])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=2 vec=174 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[2176,2346])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=2 vec=174 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[2856,3026])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=2 vec=174 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[2176,2346])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=2 vec=174 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[2856,3026])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=2 vec=174 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[2856,3026])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=3 vec=388 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[3536,3706])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=3 vec=388 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[2856,3026])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=3 vec=388 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[3536,3706])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=3 vec=388 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[2856,3026])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=3 vec=388 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[3536,3706])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=3 vec=388 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[2856,3026])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=3 vec=388 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[3536,3706])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=3 vec=388 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[2856,3026])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=3 vec=388 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[3536,3706])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=3 vec=388 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[3536,3706])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=4 vec=41 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[4216,4386])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=4 vec=41 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[3536,3706])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=4 vec=41 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[4216,4386])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=4 vec=41 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[3536,3706])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=4 vec=41 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[4216,4386])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=4 vec=41 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[3536,3706])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=4 vec=41 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[4216,4386])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=4 vec=41 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[3536,3706])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=4 vec=41 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[4216,4386])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=4 vec=41 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[4216,4386])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=5 vec=379 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[4896,5066])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=5 vec=379 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[4216,4386])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=5 vec=379 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[4896,5066])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=5 vec=379 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[4216,4386])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=5 vec=379 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[4896,5066])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=5 vec=379 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[4216,4386])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=5 vec=379 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[4896,5066])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=5 vec=379 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[4216,4386])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=5 vec=379 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[4896,5066])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=5 vec=379 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[4896,5066])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=6 vec=112 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[5576,5746])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=6 vec=112 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[4896,5066])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=6 vec=112 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[5576,5746])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=6 vec=112 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[4896,5066])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=6 vec=112 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[5576,5746])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=6 vec=112 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[4896,5066])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=6 vec=112 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[5576,5746])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=6 vec=112 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[4896,5066])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=6 vec=112 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[5576,5746])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=6 vec=112 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[5576,5746])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=7 vec=335 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[6256,6426])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=7 vec=335 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[5576,5746])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=7 vec=335 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[6256,6426])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=7 vec=335 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[5576,5746])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=7 vec=335 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[6256,6426])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=7 vec=335 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[5576,5746])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=7 vec=335 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[6256,6426])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=7 vec=335 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[5576,5746])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=7 vec=335 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[6256,6426])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=7 vec=335 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[6256,6426])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=8 vec=204 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[6936,7106])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=8 vec=204 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[6256,6426])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=8 vec=204 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[6936,7106])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=8 vec=204 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[6256,6426])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=8 vec=204 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[6936,7106])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=8 vec=204 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[6256,6426])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=8 vec=204 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[6936,7106])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=8 vec=204 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[6256,6426])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=8 vec=204 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[6936,7106])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=8 vec=204 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[6936,7106])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=9 vec=257 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[7616,7786])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=9 vec=257 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[6936,7106])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=9 vec=257 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[7616,7786])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=9 vec=257 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[6936,7106])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=9 vec=257 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[7616,7786])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=9 vec=257 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[6936,7106])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=9 vec=257 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[7616,7786])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=9 vec=257 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[6936,7106])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=9 vec=257 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[7616,7786])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=9 vec=257 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[7616,7786])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=10 vec=256 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[8296,8466])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=10 vec=256 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[7616,7786])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=10 vec=256 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[8296,8466])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=10 vec=256 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[7616,7786])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=10 vec=256 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[8296,8466])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=10 vec=256 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[7616,7786])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=10 vec=256 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[8296,8466])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=10 vec=256 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[7616,7786])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=10 vec=256 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[8296,8466])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=10 vec=256 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[8296,8466])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=11 vec=11 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[8976,9146])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=11 vec=11 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[8296,8466])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=11 vec=11 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[8976,9146])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=11 vec=11 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[8296,8466])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=11 vec=11 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[8976,9146])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=11 vec=11 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[8296,8466])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=11 vec=11 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[8976,9146])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=11 vec=11 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[8296,8466])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=11 vec=11 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[8976,9146])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=11 vec=11 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[8976,9146])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=12 vec=408 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[9656,9826])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=12 vec=408 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[8976,9146])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=12 vec=408 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[9656,9826])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=12 vec=408 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[8976,9146])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=12 vec=408 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[9656,9826])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=12 vec=408 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[8976,9146])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=12 vec=408 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[9656,9826])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=12 vec=408 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[8976,9146])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=12 vec=408 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[9656,9826])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=12 vec=408 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[9656,9826])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=13 vec=270 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[10336,10506])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=13 vec=270 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[9656,9826])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=13 vec=270 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[10336,10506])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=13 vec=270 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[9656,9826])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=13 vec=270 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[10336,10506])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=13 vec=270 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[9656,9826])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=13 vec=270 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[10336,10506])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=13 vec=270 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[9656,9826])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=13 vec=270 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[10336,10506])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=13 vec=270 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[10336,10506])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=14 vec=272 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[11016,11186])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=14 vec=272 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[10336,10506])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=14 vec=272 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[11016,11186])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=14 vec=272 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[10336,10506])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=14 vec=272 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[11016,11186])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=14 vec=272 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[10336,10506])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=14 vec=272 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[11016,11186])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=14 vec=272 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[10336,10506])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=14 vec=272 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[11016,11186])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=14 vec=272 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[11016,11186])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=15 vec=189 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[11696,11866])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=15 vec=189 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[11016,11186])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=15 vec=189 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[11696,11866])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=15 vec=189 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[11016,11186])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=15 vec=189 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[11696,11866])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=15 vec=189 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[11016,11186])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=15 vec=189 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[11696,11866])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=15 vec=189 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[11016,11186])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=15 vec=189 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[11696,11866])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=15 vec=189 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[11696,11866])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=16 vec=147 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[12376,12546])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=16 vec=147 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[11696,11866])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=16 vec=147 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[12376,12546])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=16 vec=147 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[11696,11866])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=16 vec=147 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[12376,12546])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=16 vec=147 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[11696,11866])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=16 vec=147 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[12376,12546])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=16 vec=147 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[11696,11866])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=16 vec=147 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[12376,12546])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=16 vec=147 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[12376,12546])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=17 vec=176 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[13056,13226])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=17 vec=176 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[12376,12546])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=17 vec=176 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[13056,13226])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=17 vec=176 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[12376,12546])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=17 vec=176 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[13056,13226])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=17 vec=176 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[12376,12546])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=17 vec=176 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[13056,13226])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=17 vec=176 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[12376,12546])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=17 vec=176 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[13056,13226])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=17 vec=176 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[13056,13226])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=18 vec=279 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[13736,13906])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=18 vec=279 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[13056,13226])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=18 vec=279 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[13736,13906])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=18 vec=279 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[13056,13226])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=18 vec=279 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[13736,13906])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=18 vec=279 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[13056,13226])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=18 vec=279 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[13736,13906])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=18 vec=279 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[13056,13226])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=18 vec=279 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[13736,13906])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=18 vec=279 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[13736,13906])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=19 vec=283 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[14416,14586])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=19 vec=283 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[13736,13906])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=19 vec=283 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[14416,14586])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=19 vec=283 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[13736,13906])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=19 vec=283 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[14416,14586])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=19 vec=283 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[13736,13906])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=19 vec=283 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[14416,14586])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=19 vec=283 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[13736,13906])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=19 vec=283 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[14416,14586])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=19 vec=283 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[14416,14586])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=20 vec=134 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[15096,15266])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=20 vec=134 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[14416,14586])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=20 vec=134 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[15096,15266])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=20 vec=134 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[14416,14586])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=20 vec=134 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[15096,15266])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=20 vec=134 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[14416,14586])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=20 vec=134 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[15096,15266])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=20 vec=134 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[14416,14586])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=20 vec=134 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[15096,15266])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=20 vec=134 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[15096,15266])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=21 vec=366 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[15776,15946])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=21 vec=366 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[15096,15266])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=21 vec=366 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[15776,15946])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=21 vec=366 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[15096,15266])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=21 vec=366 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[15776,15946])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=21 vec=366 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[15096,15266])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=21 vec=366 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[15776,15946])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=21 vec=366 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[15096,15266])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=21 vec=366 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[15776,15946])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=21 vec=366 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[15776,15946])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=22 vec=113 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[16456,16626])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=22 vec=113 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[15776,15946])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=22 vec=113 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[16456,16626])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=22 vec=113 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[15776,15946])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=22 vec=113 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[16456,16626])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=22 vec=113 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[15776,15946])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=22 vec=113 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[16456,16626])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=22 vec=113 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[15776,15946])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=22 vec=113 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[16456,16626])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=22 vec=113 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[16456,16626])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=23 vec=65 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[17136,17306])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=23 vec=65 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[16456,16626])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=23 vec=65 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[17136,17306])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=23 vec=65 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[16456,16626])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=23 vec=65 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[17136,17306])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=23 vec=65 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[16456,16626])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=23 vec=65 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[17136,17306])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=23 vec=65 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[16456,16626])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=23 vec=65 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[17136,17306])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=23 vec=65 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[17136,17306])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=24 vec=480 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[17816,17986])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=24 vec=480 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[17136,17306])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=24 vec=480 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[17816,17986])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=24 vec=480 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[17136,17306])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=24 vec=480 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[17816,17986])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=24 vec=480 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[17136,17306])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=24 vec=480 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[17816,17986])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=24 vec=480 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[17136,17306])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=24 vec=480 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[17816,17986])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=24 vec=480 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[17816,17986])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=25 vec=139 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[18496,18666])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=25 vec=139 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[17816,17986])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=25 vec=139 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[18496,18666])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=25 vec=139 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[17816,17986])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=25 vec=139 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[18496,18666])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=25 vec=139 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[17816,17986])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=25 vec=139 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[18496,18666])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=25 vec=139 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[17816,17986])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=25 vec=139 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[18496,18666])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=25 vec=139 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[18496,18666])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=26 vec=167 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[19176,19346])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=26 vec=167 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[18496,18666])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=26 vec=167 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[19176,19346])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=26 vec=167 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[18496,18666])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=26 vec=167 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[19176,19346])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=26 vec=167 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[18496,18666])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=26 vec=167 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[19176,19346])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=26 vec=167 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[18496,18666])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=26 vec=167 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[19176,19346])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=26 vec=167 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[19176,19346])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=27 vec=117 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[19856,20026])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=27 vec=117 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[19176,19346])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=27 vec=117 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[19856,20026])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=27 vec=117 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[19176,19346])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=27 vec=117 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[19856,20026])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=27 vec=117 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[19176,19346])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=27 vec=117 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[19856,20026])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=27 vec=117 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[19176,19346])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=27 vec=117 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[19856,20026])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=27 vec=117 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[19856,20026])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=28 vec=318 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[20536,20706])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=28 vec=318 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[19856,20026])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=28 vec=318 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[20536,20706])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=28 vec=318 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[19856,20026])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=28 vec=318 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[20536,20706])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=28 vec=318 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[19856,20026])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=28 vec=318 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[20536,20706])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=28 vec=318 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[19856,20026])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=28 vec=318 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[20536,20706])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=28 vec=318 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[20536,20706])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=29 vec=409 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[21216,21386])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=29 vec=409 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[20536,20706])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=29 vec=409 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[21216,21386])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=29 vec=409 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[20536,20706])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=29 vec=409 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[21216,21386])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=29 vec=409 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[20536,20706])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=29 vec=409 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[21216,21386])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=29 vec=409 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[20536,20706])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=29 vec=409 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[21216,21386])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=29 vec=409 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[21216,21386])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=30 vec=88 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[21896,22066])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=30 vec=88 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[21216,21386])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=30 vec=88 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[21896,22066])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=30 vec=88 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[21216,21386])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=30 vec=88 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[21896,22066])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=30 vec=88 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[21216,21386])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=30 vec=88 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[21896,22066])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=30 vec=88 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[21216,21386])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=30 vec=88 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[21896,22066])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=30 vec=88 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[21896,22066])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=31 vec=178 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[22576,22746])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=31 vec=178 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[21896,22066])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=31 vec=178 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[22576,22746])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=31 vec=178 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[21896,22066])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=31 vec=178 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[22576,22746])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=31 vec=178 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[21896,22066])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=31 vec=178 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[22576,22746])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=31 vec=178 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[21896,22066])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=31 vec=178 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[22576,22746])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=31 vec=178 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[22576,22746])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=32 vec=190 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[23256,23426])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=32 vec=190 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[22576,22746])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=32 vec=190 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[23256,23426])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=32 vec=190 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[22576,22746])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=32 vec=190 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[23256,23426])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=32 vec=190 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[22576,22746])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=32 vec=190 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[23256,23426])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=32 vec=190 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[22576,22746])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=32 vec=190 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[23256,23426])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=32 vec=190 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[23256,23426])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=33 vec=19 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[23936,24106])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=33 vec=19 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[23256,23426])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=33 vec=19 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[23936,24106])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=33 vec=19 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[23256,23426])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=33 vec=19 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[23936,24106])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=33 vec=19 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[23256,23426])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=33 vec=19 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[23936,24106])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=33 vec=19 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[23256,23426])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=33 vec=19 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[23936,24106])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=33 vec=19 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[23936,24106])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=34 vec=431 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[24616,24786])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=34 vec=431 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[23936,24106])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=34 vec=431 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[24616,24786])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=34 vec=431 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[23936,24106])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=34 vec=431 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[24616,24786])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=34 vec=431 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[23936,24106])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=34 vec=431 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[24616,24786])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=34 vec=431 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[23936,24106])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=34 vec=431 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[24616,24786])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=34 vec=431 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[24616,24786])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=35 vec=411 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[25296,25466])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=35 vec=411 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[24616,24786])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=35 vec=411 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[25296,25466])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=35 vec=411 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[24616,24786])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=35 vec=411 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[25296,25466])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=35 vec=411 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[24616,24786])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=35 vec=411 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[25296,25466])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=35 vec=411 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[24616,24786])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=35 vec=411 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[25296,25466])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=35 vec=411 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[25296,25466])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=36 vec=109 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[25976,26146])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=36 vec=109 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[25296,25466])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=36 vec=109 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[25976,26146])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=36 vec=109 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[25296,25466])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=36 vec=109 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[25976,26146])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=36 vec=109 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[25296,25466])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=36 vec=109 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[25976,26146])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=36 vec=109 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[25296,25466])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=36 vec=109 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[25976,26146])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=36 vec=109 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[25976,26146])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=37 vec=417 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[26656,26826])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=37 vec=417 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[25976,26146])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=37 vec=417 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[26656,26826])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=37 vec=417 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[25976,26146])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=37 vec=417 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[26656,26826])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=37 vec=417 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[25976,26146])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=37 vec=417 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[26656,26826])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=37 vec=417 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[25976,26146])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=37 vec=417 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[26656,26826])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=37 vec=417 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[26656,26826])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=38 vec=42 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[27336,27506])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=38 vec=42 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[26656,26826])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=38 vec=42 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[27336,27506])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=38 vec=42 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[26656,26826])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=38 vec=42 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[27336,27506])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=38 vec=42 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[26656,26826])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=38 vec=42 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[27336,27506])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=38 vec=42 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[26656,26826])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=38 vec=42 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[27336,27506])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=38 vec=42 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[27336,27506])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=39 vec=51 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[28016,28186])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=39 vec=51 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[27336,27506])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=39 vec=51 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[28016,28186])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=39 vec=51 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[27336,27506])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=39 vec=51 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[28016,28186])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=39 vec=51 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[27336,27506])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=39 vec=51 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[28016,28186])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=39 vec=51 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[27336,27506])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=39 vec=51 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[28016,28186])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=39 vec=51 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[28016,28186])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=40 vec=394 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[28696,28866])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=40 vec=394 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[28016,28186])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=40 vec=394 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[28696,28866])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=40 vec=394 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[28016,28186])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=40 vec=394 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[28696,28866])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=40 vec=394 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[28016,28186])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=40 vec=394 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[28696,28866])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=40 vec=394 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[28016,28186])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=40 vec=394 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[28696,28866])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=40 vec=394 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[28696,28866])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=41 vec=67 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[29376,29546])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=41 vec=67 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[28696,28866])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=41 vec=67 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[29376,29546])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=41 vec=67 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[28696,28866])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=41 vec=67 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[29376,29546])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=41 vec=67 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[28696,28866])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=41 vec=67 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[29376,29546])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=41 vec=67 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[28696,28866])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=41 vec=67 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[29376,29546])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=41 vec=67 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[29376,29546])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=42 vec=442 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[30056,30226])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=42 vec=442 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[29376,29546])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=42 vec=442 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[30056,30226])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=42 vec=442 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[29376,29546])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=42 vec=442 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[30056,30226])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=42 vec=442 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[29376,29546])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=42 vec=442 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[30056,30226])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=42 vec=442 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[29376,29546])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=42 vec=442 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[30056,30226])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=42 vec=442 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[30056,30226])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=43 vec=267 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[30736,30906])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=43 vec=267 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[30056,30226])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=43 vec=267 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[30736,30906])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=43 vec=267 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[30056,30226])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=43 vec=267 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[30736,30906])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=43 vec=267 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[30056,30226])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=43 vec=267 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[30736,30906])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=43 vec=267 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[30056,30226])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=43 vec=267 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[30736,30906])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=43 vec=267 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[30736,30906])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=44 vec=263 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[31416,31586])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=44 vec=263 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[30736,30906])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=44 vec=263 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[31416,31586])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=44 vec=263 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[30736,30906])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=44 vec=263 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[31416,31586])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=44 vec=263 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[30736,30906])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=44 vec=263 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[31416,31586])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=44 vec=263 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[30736,30906])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=44 vec=263 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[31416,31586])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=44 vec=263 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[31416,31586])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=45 vec=419 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[32096,32266])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=45 vec=419 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[31416,31586])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=45 vec=419 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[32096,32266])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=45 vec=419 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[31416,31586])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=45 vec=419 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[32096,32266])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=45 vec=419 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[31416,31586])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=45 vec=419 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[32096,32266])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=45 vec=419 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[31416,31586])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=45 vec=419 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[32096,32266])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=45 vec=419 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[32096,32266])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=46 vec=184 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[32776,32946])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=46 vec=184 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[32096,32266])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=46 vec=184 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[32776,32946])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=46 vec=184 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[32096,32266])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=46 vec=184 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[32776,32946])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=46 vec=184 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[32096,32266])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=46 vec=184 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[32776,32946])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=46 vec=184 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[32096,32266])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=46 vec=184 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[32776,32946])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=46 vec=184 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[32776,32946])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=47 vec=239 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[33456,33626])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=47 vec=239 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[32776,32946])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=47 vec=239 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[33456,33626])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=47 vec=239 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[32776,32946])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=47 vec=239 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[33456,33626])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=47 vec=239 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[32776,32946])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=47 vec=239 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[33456,33626])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=47 vec=239 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[32776,32946])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=47 vec=239 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[33456,33626])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=47 vec=239 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[33456,33626])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=48 vec=236 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[34136,34306])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=48 vec=236 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[33456,33626])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=48 vec=236 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[34136,34306])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=48 vec=236 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[33456,33626])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=48 vec=236 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[34136,34306])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=48 vec=236 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[33456,33626])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=48 vec=236 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[34136,34306])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=48 vec=236 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[33456,33626])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=48 vec=236 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[34136,34306])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=48 vec=236 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[34136,34306])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=49 vec=34 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[34816,34986])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=49 vec=34 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[34136,34306])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=49 vec=34 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[34816,34986])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=49 vec=34 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[34136,34306])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=49 vec=34 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[34816,34986])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=49 vec=34 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[34136,34306])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=49 vec=34 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[34816,34986])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=49 vec=34 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[34136,34306])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=49 vec=34 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[34816,34986])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=49 vec=34 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[34816,34986])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=50 vec=123 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[35496,35666])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=50 vec=123 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[34816,34986])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=50 vec=123 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[35496,35666])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=50 vec=123 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[34816,34986])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=50 vec=123 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[35496,35666])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=50 vec=123 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[34816,34986])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=50 vec=123 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[35496,35666])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=50 vec=123 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[34816,34986])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=50 vec=123 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[35496,35666])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=50 vec=123 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[35496,35666])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=51 vec=261 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[36176,36346])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=51 vec=261 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[35496,35666])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=51 vec=261 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[36176,36346])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=51 vec=261 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[35496,35666])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=51 vec=261 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[36176,36346])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=51 vec=261 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[35496,35666])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=51 vec=261 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[36176,36346])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=51 vec=261 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[35496,35666])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=51 vec=261 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[36176,36346])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=51 vec=261 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[36176,36346])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=52 vec=136 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[36856,37026])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=52 vec=136 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[36176,36346])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=52 vec=136 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[36856,37026])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=52 vec=136 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[36176,36346])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=52 vec=136 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[36856,37026])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=52 vec=136 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[36176,36346])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=52 vec=136 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[36856,37026])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=52 vec=136 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[36176,36346])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=52 vec=136 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[36856,37026])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=52 vec=136 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[36856,37026])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=53 vec=7 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[37536,37706])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=53 vec=7 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[36856,37026])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=53 vec=7 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[37536,37706])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=53 vec=7 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[36856,37026])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=53 vec=7 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[37536,37706])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=53 vec=7 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[36856,37026])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=53 vec=7 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[37536,37706])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=53 vec=7 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[36856,37026])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=53 vec=7 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[37536,37706])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=53 vec=7 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[37536,37706])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=54 vec=321 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[38216,38386])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=54 vec=321 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[37536,37706])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=54 vec=321 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[38216,38386])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=54 vec=321 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[37536,37706])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=54 vec=321 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[38216,38386])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=54 vec=321 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[37536,37706])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=54 vec=321 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[38216,38386])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=54 vec=321 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[37536,37706])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=54 vec=321 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[38216,38386])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=54 vec=321 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[38216,38386])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=55 vec=198 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[38896,39066])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=55 vec=198 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[38216,38386])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=55 vec=198 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[38896,39066])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=55 vec=198 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[38216,38386])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=55 vec=198 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[38896,39066])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=55 vec=198 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[38216,38386])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=55 vec=198 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[38896,39066])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=55 vec=198 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[38216,38386])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=55 vec=198 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[38896,39066])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=55 vec=198 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[38896,39066])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=56 vec=422 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[39576,39746])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=56 vec=422 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[38896,39066])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=56 vec=422 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[39576,39746])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=56 vec=422 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[38896,39066])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=56 vec=422 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[39576,39746])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=56 vec=422 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[38896,39066])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=56 vec=422 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[39576,39746])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=56 vec=422 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[38896,39066])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=56 vec=422 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[39576,39746])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=56 vec=422 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[39576,39746])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=57 vec=381 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[40256,40426])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=57 vec=381 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[39576,39746])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=57 vec=381 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[40256,40426])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=57 vec=381 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[39576,39746])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=57 vec=381 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[40256,40426])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=57 vec=381 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[39576,39746])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=57 vec=381 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[40256,40426])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=57 vec=381 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[39576,39746])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=57 vec=381 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[40256,40426])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=57 vec=381 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[40256,40426])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=58 vec=446 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[40936,41106])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=58 vec=446 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[40256,40426])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=58 vec=446 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[40936,41106])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=58 vec=446 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[40256,40426])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=58 vec=446 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[40936,41106])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=58 vec=446 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[40256,40426])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=58 vec=446 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[40936,41106])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=58 vec=446 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[40256,40426])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=58 vec=446 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[40936,41106])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=58 vec=446 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[40936,41106])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=59 vec=72 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[41616,41786])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=59 vec=72 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[40936,41106])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=59 vec=72 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[41616,41786])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=59 vec=72 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[40936,41106])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=59 vec=72 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[41616,41786])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=59 vec=72 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[40936,41106])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=59 vec=72 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[41616,41786])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=59 vec=72 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[40936,41106])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=59 vec=72 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[41616,41786])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=59 vec=72 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[41616,41786])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=60 vec=228 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[42296,42466])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=60 vec=228 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[41616,41786])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=60 vec=228 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[42296,42466])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=60 vec=228 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[41616,41786])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=60 vec=228 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[42296,42466])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=60 vec=228 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[41616,41786])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=60 vec=228 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[42296,42466])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=60 vec=228 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[41616,41786])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=60 vec=228 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[42296,42466])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=60 vec=228 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[42296,42466])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=61 vec=200 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[42976,43146])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=61 vec=200 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[42296,42466])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=61 vec=200 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[42976,43146])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=61 vec=200 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[42296,42466])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=61 vec=200 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[42976,43146])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=61 vec=200 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[42296,42466])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=61 vec=200 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[42976,43146])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=61 vec=200 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[42296,42466])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=61 vec=200 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[42976,43146])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=61 vec=200 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[42976,43146])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=62 vec=424 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[43656,43826])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=62 vec=424 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[42976,43146])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=62 vec=424 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[43656,43826])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=62 vec=424 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[42976,43146])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=62 vec=424 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[43656,43826])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=62 vec=424 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[42976,43146])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=62 vec=424 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[43656,43826])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=62 vec=424 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[42976,43146])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=62 vec=424 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[43656,43826])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=62 vec=424 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[43656,43826])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=63 vec=447 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[44336,44506])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=63 vec=447 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[43656,43826])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=63 vec=447 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[44336,44506])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=63 vec=447 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[43656,43826])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=63 vec=447 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[44336,44506])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=63 vec=447 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[43656,43826])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=63 vec=447 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[44336,44506])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=63 vec=447 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[43656,43826])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=63 vec=447 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[44336,44506])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=63 vec=447 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[44336,44506])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=64 vec=259 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[45016,45186])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=64 vec=259 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[44336,44506])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=64 vec=259 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[45016,45186])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=64 vec=259 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[44336,44506])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=64 vec=259 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[45016,45186])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=64 vec=259 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[44336,44506])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=64 vec=259 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[45016,45186])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=64 vec=259 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[44336,44506])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=64 vec=259 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[45016,45186])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=64 vec=259 reg c4 expected=0 measured=$&m"
end
echo "CHKVEC k=64 vec=259 done"
let m = mean(v(xdut.s0)[45016,45186])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=65 vec=291 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[45696,45866])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=65 vec=291 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[45016,45186])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=65 vec=291 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[45696,45866])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=65 vec=291 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[45016,45186])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=65 vec=291 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[45696,45866])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=65 vec=291 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[45016,45186])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=65 vec=291 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[45696,45866])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=65 vec=291 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[45016,45186])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=65 vec=291 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[45696,45866])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=65 vec=291 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[45696,45866])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=66 vec=195 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[46376,46546])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=66 vec=195 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[45696,45866])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=66 vec=195 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[46376,46546])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=66 vec=195 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[45696,45866])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=66 vec=195 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[46376,46546])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=66 vec=195 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[45696,45866])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=66 vec=195 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[46376,46546])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=66 vec=195 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[45696,45866])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=66 vec=195 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[46376,46546])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=66 vec=195 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[46376,46546])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=67 vec=159 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[47056,47226])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=67 vec=159 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[46376,46546])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=67 vec=159 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[47056,47226])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=67 vec=159 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[46376,46546])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=67 vec=159 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[47056,47226])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=67 vec=159 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[46376,46546])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=67 vec=159 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[47056,47226])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=67 vec=159 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[46376,46546])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=67 vec=159 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[47056,47226])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=67 vec=159 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[47056,47226])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=68 vec=323 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[47736,47906])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=68 vec=323 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[47056,47226])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=68 vec=323 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[47736,47906])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=68 vec=323 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[47056,47226])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=68 vec=323 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[47736,47906])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=68 vec=323 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[47056,47226])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=68 vec=323 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[47736,47906])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=68 vec=323 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[47056,47226])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=68 vec=323 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[47736,47906])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=68 vec=323 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[47736,47906])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=69 vec=471 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[48416,48586])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=69 vec=471 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[47736,47906])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=69 vec=471 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[48416,48586])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=69 vec=471 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[47736,47906])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=69 vec=471 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[48416,48586])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=69 vec=471 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[47736,47906])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=69 vec=471 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[48416,48586])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=69 vec=471 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[47736,47906])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=69 vec=471 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[48416,48586])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=69 vec=471 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[48416,48586])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=70 vec=405 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[49096,49266])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=70 vec=405 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[48416,48586])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=70 vec=405 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[49096,49266])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=70 vec=405 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[48416,48586])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=70 vec=405 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[49096,49266])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=70 vec=405 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[48416,48586])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=70 vec=405 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[49096,49266])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=70 vec=405 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[48416,48586])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=70 vec=405 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[49096,49266])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=70 vec=405 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[49096,49266])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=71 vec=308 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[49776,49946])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=71 vec=308 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[49096,49266])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=71 vec=308 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[49776,49946])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=71 vec=308 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[49096,49266])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=71 vec=308 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[49776,49946])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=71 vec=308 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[49096,49266])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=71 vec=308 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[49776,49946])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=71 vec=308 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[49096,49266])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=71 vec=308 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[49776,49946])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=71 vec=308 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[49776,49946])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=72 vec=29 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[50456,50626])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=72 vec=29 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[49776,49946])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=72 vec=29 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[50456,50626])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=72 vec=29 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[49776,49946])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=72 vec=29 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[50456,50626])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=72 vec=29 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[49776,49946])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=72 vec=29 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[50456,50626])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=72 vec=29 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[49776,49946])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=72 vec=29 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[50456,50626])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=72 vec=29 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[50456,50626])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=73 vec=206 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[51136,51306])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=73 vec=206 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[50456,50626])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=73 vec=206 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[51136,51306])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=73 vec=206 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[50456,50626])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=73 vec=206 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[51136,51306])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=73 vec=206 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[50456,50626])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=73 vec=206 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[51136,51306])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=73 vec=206 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[50456,50626])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=73 vec=206 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[51136,51306])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=73 vec=206 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[51136,51306])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=74 vec=255 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[51816,51986])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=74 vec=255 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[51136,51306])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=74 vec=255 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[51816,51986])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=74 vec=255 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[51136,51306])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=74 vec=255 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[51816,51986])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=74 vec=255 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[51136,51306])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=74 vec=255 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[51816,51986])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=74 vec=255 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[51136,51306])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=74 vec=255 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[51816,51986])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=74 vec=255 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[51816,51986])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=75 vec=355 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[52496,52666])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=75 vec=355 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[51816,51986])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=75 vec=355 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[52496,52666])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=75 vec=355 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[51816,51986])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=75 vec=355 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[52496,52666])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=75 vec=355 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[51816,51986])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=75 vec=355 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[52496,52666])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=75 vec=355 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[51816,51986])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=75 vec=355 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[52496,52666])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=75 vec=355 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[52496,52666])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=76 vec=38 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[53176,53346])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=76 vec=38 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[52496,52666])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=76 vec=38 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[53176,53346])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=76 vec=38 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[52496,52666])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=76 vec=38 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[53176,53346])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=76 vec=38 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[52496,52666])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=76 vec=38 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[53176,53346])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=76 vec=38 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[52496,52666])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=76 vec=38 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[53176,53346])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=76 vec=38 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[53176,53346])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=77 vec=35 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[53856,54026])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=77 vec=35 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[53176,53346])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=77 vec=35 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[53856,54026])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=77 vec=35 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[53176,53346])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=77 vec=35 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[53856,54026])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=77 vec=35 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[53176,53346])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=77 vec=35 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[53856,54026])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=77 vec=35 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[53176,53346])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=77 vec=35 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[53856,54026])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=77 vec=35 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[53856,54026])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=78 vec=499 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[54536,54706])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=78 vec=499 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[53856,54026])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=78 vec=499 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[54536,54706])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=78 vec=499 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[53856,54026])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=78 vec=499 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[54536,54706])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=78 vec=499 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[53856,54026])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=78 vec=499 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[54536,54706])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=78 vec=499 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[53856,54026])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=78 vec=499 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[54536,54706])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=78 vec=499 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[54536,54706])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=79 vec=64 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[55216,55386])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=79 vec=64 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[54536,54706])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=79 vec=64 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[55216,55386])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=79 vec=64 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[54536,54706])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=79 vec=64 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[55216,55386])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=79 vec=64 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[54536,54706])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=79 vec=64 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[55216,55386])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=79 vec=64 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[54536,54706])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=79 vec=64 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[55216,55386])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=79 vec=64 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[55216,55386])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=80 vec=138 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[55896,56066])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=80 vec=138 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[55216,55386])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=80 vec=138 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[55896,56066])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=80 vec=138 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[55216,55386])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=80 vec=138 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[55896,56066])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=80 vec=138 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[55216,55386])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=80 vec=138 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[55896,56066])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=80 vec=138 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[55216,55386])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=80 vec=138 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[55896,56066])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=80 vec=138 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[55896,56066])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=81 vec=331 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[56576,56746])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=81 vec=331 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[55896,56066])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=81 vec=331 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[56576,56746])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=81 vec=331 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[55896,56066])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=81 vec=331 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[56576,56746])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=81 vec=331 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[55896,56066])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=81 vec=331 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[56576,56746])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=81 vec=331 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[55896,56066])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=81 vec=331 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[56576,56746])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=81 vec=331 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[56576,56746])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=82 vec=104 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[57256,57426])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=82 vec=104 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[56576,56746])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=82 vec=104 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[57256,57426])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=82 vec=104 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[56576,56746])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=82 vec=104 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[57256,57426])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=82 vec=104 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[56576,56746])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=82 vec=104 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[57256,57426])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=82 vec=104 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[56576,56746])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=82 vec=104 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[57256,57426])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=82 vec=104 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[57256,57426])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=83 vec=161 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[57936,58106])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=83 vec=161 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[57256,57426])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=83 vec=161 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[57936,58106])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=83 vec=161 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[57256,57426])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=83 vec=161 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[57936,58106])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=83 vec=161 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[57256,57426])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=83 vec=161 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[57936,58106])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=83 vec=161 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[57256,57426])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=83 vec=161 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[57936,58106])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=83 vec=161 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[57936,58106])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=84 vec=214 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[58616,58786])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=84 vec=214 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[57936,58106])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=84 vec=214 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[58616,58786])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=84 vec=214 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[57936,58106])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=84 vec=214 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[58616,58786])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=84 vec=214 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[57936,58106])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=84 vec=214 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[58616,58786])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=84 vec=214 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[57936,58106])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=84 vec=214 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[58616,58786])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=84 vec=214 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[58616,58786])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=85 vec=170 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[59296,59466])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=85 vec=170 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[58616,58786])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=85 vec=170 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[59296,59466])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=85 vec=170 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[58616,58786])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=85 vec=170 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[59296,59466])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=85 vec=170 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[58616,58786])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=85 vec=170 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[59296,59466])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=85 vec=170 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[58616,58786])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=85 vec=170 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[59296,59466])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=85 vec=170 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[59296,59466])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=86 vec=391 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[59976,60146])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=86 vec=391 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[59296,59466])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=86 vec=391 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[59976,60146])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=86 vec=391 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[59296,59466])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=86 vec=391 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[59976,60146])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=86 vec=391 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[59296,59466])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=86 vec=391 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[59976,60146])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=86 vec=391 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[59296,59466])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=86 vec=391 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[59976,60146])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=86 vec=391 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[59976,60146])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=87 vec=316 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[60656,60826])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=87 vec=316 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[59976,60146])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=87 vec=316 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[60656,60826])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=87 vec=316 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[59976,60146])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=87 vec=316 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[60656,60826])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=87 vec=316 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[59976,60146])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=87 vec=316 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[60656,60826])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=87 vec=316 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[59976,60146])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=87 vec=316 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[60656,60826])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=87 vec=316 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[60656,60826])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=88 vec=363 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[61336,61506])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=88 vec=363 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[60656,60826])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=88 vec=363 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[61336,61506])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=88 vec=363 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[60656,60826])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=88 vec=363 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[61336,61506])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=88 vec=363 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[60656,60826])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=88 vec=363 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[61336,61506])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=88 vec=363 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[60656,60826])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=88 vec=363 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[61336,61506])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=88 vec=363 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[61336,61506])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=89 vec=164 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[62016,62186])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=89 vec=164 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[61336,61506])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=89 vec=164 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[62016,62186])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=89 vec=164 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[61336,61506])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=89 vec=164 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[62016,62186])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=89 vec=164 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[61336,61506])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=89 vec=164 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[62016,62186])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=89 vec=164 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[61336,61506])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=89 vec=164 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[62016,62186])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=89 vec=164 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[62016,62186])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=90 vec=344 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[62696,62866])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=90 vec=344 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[62016,62186])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=90 vec=344 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[62696,62866])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=90 vec=344 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[62016,62186])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=90 vec=344 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[62696,62866])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=90 vec=344 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[62016,62186])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=90 vec=344 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[62696,62866])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=90 vec=344 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[62016,62186])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=90 vec=344 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[62696,62866])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=90 vec=344 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[62696,62866])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=91 vec=46 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[63376,63546])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=91 vec=46 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[62696,62866])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=91 vec=46 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[63376,63546])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=91 vec=46 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[62696,62866])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=91 vec=46 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[63376,63546])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=91 vec=46 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[62696,62866])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=91 vec=46 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[63376,63546])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=91 vec=46 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[62696,62866])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=91 vec=46 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[63376,63546])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=91 vec=46 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[63376,63546])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=92 vec=15 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[64056,64226])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=92 vec=15 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[63376,63546])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=92 vec=15 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[64056,64226])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=92 vec=15 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[63376,63546])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=92 vec=15 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[64056,64226])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=92 vec=15 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[63376,63546])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=92 vec=15 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[64056,64226])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=92 vec=15 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[63376,63546])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=92 vec=15 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[64056,64226])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=92 vec=15 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[64056,64226])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=93 vec=349 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[64736,64906])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=93 vec=349 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[64056,64226])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=93 vec=349 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[64736,64906])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=93 vec=349 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[64056,64226])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=93 vec=349 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[64736,64906])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=93 vec=349 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[64056,64226])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=93 vec=349 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[64736,64906])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=93 vec=349 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[64056,64226])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=93 vec=349 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[64736,64906])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=93 vec=349 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[64736,64906])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=94 vec=162 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[65416,65586])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=94 vec=162 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[64736,64906])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=94 vec=162 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[65416,65586])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=94 vec=162 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[64736,64906])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=94 vec=162 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[65416,65586])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=94 vec=162 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[64736,64906])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=94 vec=162 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[65416,65586])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=94 vec=162 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[64736,64906])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=94 vec=162 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[65416,65586])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=94 vec=162 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[65416,65586])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=95 vec=251 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[66096,66266])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=95 vec=251 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[65416,65586])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=95 vec=251 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[66096,66266])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=95 vec=251 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[65416,65586])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=95 vec=251 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[66096,66266])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=95 vec=251 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[65416,65586])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=95 vec=251 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[66096,66266])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=95 vec=251 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[65416,65586])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=95 vec=251 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[66096,66266])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=95 vec=251 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[66096,66266])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=96 vec=425 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[66776,66946])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=96 vec=425 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[66096,66266])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=96 vec=425 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[66776,66946])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=96 vec=425 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[66096,66266])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=96 vec=425 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[66776,66946])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=96 vec=425 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[66096,66266])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=96 vec=425 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[66776,66946])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=96 vec=425 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[66096,66266])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=96 vec=425 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[66776,66946])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=96 vec=425 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[66776,66946])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=97 vec=131 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[67456,67626])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=97 vec=131 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[66776,66946])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=97 vec=131 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[67456,67626])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=97 vec=131 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[66776,66946])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=97 vec=131 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[67456,67626])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=97 vec=131 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[66776,66946])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=97 vec=131 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[67456,67626])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=97 vec=131 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[66776,66946])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=97 vec=131 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[67456,67626])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=97 vec=131 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[67456,67626])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=98 vec=503 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[68136,68306])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=98 vec=503 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[67456,67626])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=98 vec=503 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[68136,68306])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=98 vec=503 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[67456,67626])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=98 vec=503 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[68136,68306])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=98 vec=503 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[67456,67626])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=98 vec=503 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[68136,68306])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=98 vec=503 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[67456,67626])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=98 vec=503 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[68136,68306])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=98 vec=503 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[68136,68306])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=99 vec=393 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[68816,68986])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=99 vec=393 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[68136,68306])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=99 vec=393 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[68816,68986])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=99 vec=393 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[68136,68306])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=99 vec=393 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[68816,68986])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=99 vec=393 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[68136,68306])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=99 vec=393 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[68816,68986])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=99 vec=393 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[68136,68306])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=99 vec=393 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[68816,68986])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=99 vec=393 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[68816,68986])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=100 vec=209 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[69496,69666])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=100 vec=209 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[68816,68986])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=100 vec=209 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[69496,69666])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=100 vec=209 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[68816,68986])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=100 vec=209 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[69496,69666])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=100 vec=209 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[68816,68986])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=100 vec=209 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[69496,69666])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=100 vec=209 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[68816,68986])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=100 vec=209 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[69496,69666])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=100 vec=209 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[69496,69666])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=101 vec=458 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[70176,70346])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=101 vec=458 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[69496,69666])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=101 vec=458 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[70176,70346])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=101 vec=458 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[69496,69666])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=101 vec=458 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[70176,70346])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=101 vec=458 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[69496,69666])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=101 vec=458 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[70176,70346])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=101 vec=458 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[69496,69666])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=101 vec=458 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[70176,70346])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=101 vec=458 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[70176,70346])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=102 vec=247 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[70856,71026])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=102 vec=247 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[70176,70346])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=102 vec=247 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[70856,71026])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=102 vec=247 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[70176,70346])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=102 vec=247 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[70856,71026])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=102 vec=247 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[70176,70346])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=102 vec=247 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[70856,71026])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=102 vec=247 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[70176,70346])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=102 vec=247 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[70856,71026])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=102 vec=247 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[70856,71026])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=103 vec=183 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[71536,71706])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=103 vec=183 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[70856,71026])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=103 vec=183 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[71536,71706])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=103 vec=183 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[70856,71026])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=103 vec=183 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[71536,71706])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=103 vec=183 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[70856,71026])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=103 vec=183 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[71536,71706])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=103 vec=183 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[70856,71026])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=103 vec=183 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[71536,71706])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=103 vec=183 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[71536,71706])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=104 vec=497 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[72216,72386])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=104 vec=497 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[71536,71706])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=104 vec=497 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[72216,72386])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=104 vec=497 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[71536,71706])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=104 vec=497 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[72216,72386])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=104 vec=497 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[71536,71706])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=104 vec=497 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[72216,72386])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=104 vec=497 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[71536,71706])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=104 vec=497 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[72216,72386])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=104 vec=497 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[72216,72386])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=105 vec=474 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[72896,73066])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=105 vec=474 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[72216,72386])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=105 vec=474 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[72896,73066])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=105 vec=474 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[72216,72386])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=105 vec=474 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[72896,73066])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=105 vec=474 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[72216,72386])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=105 vec=474 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[72896,73066])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=105 vec=474 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[72216,72386])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=105 vec=474 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[72896,73066])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=105 vec=474 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[72896,73066])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=106 vec=343 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[73576,73746])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=106 vec=343 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[72896,73066])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=106 vec=343 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[73576,73746])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=106 vec=343 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[72896,73066])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=106 vec=343 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[73576,73746])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=106 vec=343 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[72896,73066])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=106 vec=343 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[73576,73746])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=106 vec=343 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[72896,73066])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=106 vec=343 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[73576,73746])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=106 vec=343 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[73576,73746])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=107 vec=140 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[74256,74426])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=107 vec=140 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[73576,73746])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=107 vec=140 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[74256,74426])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=107 vec=140 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[73576,73746])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=107 vec=140 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[74256,74426])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=107 vec=140 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[73576,73746])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=107 vec=140 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[74256,74426])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=107 vec=140 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[73576,73746])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=107 vec=140 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[74256,74426])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=107 vec=140 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[74256,74426])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=108 vec=266 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[74936,75106])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=108 vec=266 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[74256,74426])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=108 vec=266 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[74936,75106])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=108 vec=266 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[74256,74426])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=108 vec=266 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[74936,75106])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=108 vec=266 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[74256,74426])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=108 vec=266 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[74936,75106])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=108 vec=266 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[74256,74426])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=108 vec=266 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[74936,75106])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=108 vec=266 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[74936,75106])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=109 vec=181 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[75616,75786])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=109 vec=181 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[74936,75106])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=109 vec=181 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[75616,75786])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=109 vec=181 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[74936,75106])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=109 vec=181 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[75616,75786])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=109 vec=181 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[74936,75106])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=109 vec=181 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[75616,75786])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=109 vec=181 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[74936,75106])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=109 vec=181 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[75616,75786])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=109 vec=181 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[75616,75786])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=110 vec=492 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[76296,76466])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=110 vec=492 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[75616,75786])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=110 vec=492 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[76296,76466])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=110 vec=492 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[75616,75786])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=110 vec=492 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[76296,76466])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=110 vec=492 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[75616,75786])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=110 vec=492 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[76296,76466])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=110 vec=492 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[75616,75786])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=110 vec=492 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[76296,76466])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=110 vec=492 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[76296,76466])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=111 vec=203 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[76976,77146])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=111 vec=203 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[76296,76466])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=111 vec=203 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[76976,77146])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=111 vec=203 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[76296,76466])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=111 vec=203 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[76976,77146])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=111 vec=203 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[76296,76466])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=111 vec=203 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[76976,77146])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=111 vec=203 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[76296,76466])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=111 vec=203 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[76976,77146])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=111 vec=203 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[76976,77146])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=112 vec=150 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[77656,77826])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=112 vec=150 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[76976,77146])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=112 vec=150 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[77656,77826])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=112 vec=150 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[76976,77146])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=112 vec=150 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[77656,77826])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=112 vec=150 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[76976,77146])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=112 vec=150 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[77656,77826])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=112 vec=150 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[76976,77146])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=112 vec=150 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[77656,77826])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=112 vec=150 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[77656,77826])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=113 vec=280 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[78336,78506])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=113 vec=280 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[77656,77826])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=113 vec=280 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[78336,78506])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=113 vec=280 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[77656,77826])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=113 vec=280 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[78336,78506])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=113 vec=280 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[77656,77826])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=113 vec=280 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[78336,78506])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=113 vec=280 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[77656,77826])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=113 vec=280 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[78336,78506])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=113 vec=280 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[78336,78506])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=114 vec=201 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[79016,79186])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=114 vec=201 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[78336,78506])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=114 vec=201 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[79016,79186])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=114 vec=201 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[78336,78506])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=114 vec=201 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[79016,79186])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=114 vec=201 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[78336,78506])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=114 vec=201 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[79016,79186])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=114 vec=201 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[78336,78506])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=114 vec=201 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[79016,79186])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=114 vec=201 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[79016,79186])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=115 vec=350 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[79696,79866])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=115 vec=350 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[79016,79186])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=115 vec=350 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[79696,79866])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=115 vec=350 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[79016,79186])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=115 vec=350 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[79696,79866])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=115 vec=350 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[79016,79186])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=115 vec=350 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[79696,79866])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=115 vec=350 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[79016,79186])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=115 vec=350 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[79696,79866])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=115 vec=350 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[79696,79866])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=116 vec=33 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[80376,80546])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=116 vec=33 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[79696,79866])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=116 vec=33 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[80376,80546])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=116 vec=33 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[79696,79866])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=116 vec=33 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[80376,80546])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=116 vec=33 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[79696,79866])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=116 vec=33 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[80376,80546])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=116 vec=33 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[79696,79866])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=116 vec=33 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[80376,80546])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=116 vec=33 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[80376,80546])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=117 vec=269 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[81056,81226])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=117 vec=269 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[80376,80546])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=117 vec=269 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[81056,81226])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=117 vec=269 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[80376,80546])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=117 vec=269 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[81056,81226])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=117 vec=269 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[80376,80546])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=117 vec=269 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[81056,81226])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=117 vec=269 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[80376,80546])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=117 vec=269 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[81056,81226])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=117 vec=269 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[81056,81226])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=118 vec=111 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[81736,81906])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=118 vec=111 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[81056,81226])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=118 vec=111 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[81736,81906])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=118 vec=111 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[81056,81226])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=118 vec=111 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[81736,81906])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=118 vec=111 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[81056,81226])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=118 vec=111 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[81736,81906])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=118 vec=111 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[81056,81226])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=118 vec=111 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[81736,81906])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=118 vec=111 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[81736,81906])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=119 vec=373 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[82416,82586])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=119 vec=373 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[81736,81906])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=119 vec=373 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[82416,82586])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=119 vec=373 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[81736,81906])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=119 vec=373 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[82416,82586])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=119 vec=373 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[81736,81906])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=119 vec=373 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[82416,82586])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=119 vec=373 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[81736,81906])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=119 vec=373 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[82416,82586])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=119 vec=373 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[82416,82586])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=120 vec=330 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[83096,83266])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=120 vec=330 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[82416,82586])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=120 vec=330 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[83096,83266])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=120 vec=330 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[82416,82586])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=120 vec=330 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[83096,83266])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=120 vec=330 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[82416,82586])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=120 vec=330 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[83096,83266])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=120 vec=330 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[82416,82586])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=120 vec=330 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[83096,83266])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=120 vec=330 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[83096,83266])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=121 vec=450 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[83776,83946])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=121 vec=450 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[83096,83266])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=121 vec=450 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[83776,83946])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=121 vec=450 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[83096,83266])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=121 vec=450 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[83776,83946])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=121 vec=450 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[83096,83266])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=121 vec=450 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[83776,83946])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=121 vec=450 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[83096,83266])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=121 vec=450 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[83776,83946])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=121 vec=450 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[83776,83946])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=122 vec=108 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[84456,84626])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=122 vec=108 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[83776,83946])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=122 vec=108 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[84456,84626])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=122 vec=108 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[83776,83946])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=122 vec=108 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[84456,84626])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=122 vec=108 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[83776,83946])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=122 vec=108 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[84456,84626])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=122 vec=108 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[83776,83946])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=122 vec=108 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[84456,84626])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=122 vec=108 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[84456,84626])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=123 vec=404 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[85136,85306])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=123 vec=404 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[84456,84626])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=123 vec=404 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[85136,85306])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=123 vec=404 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[84456,84626])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=123 vec=404 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[85136,85306])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=123 vec=404 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[84456,84626])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=123 vec=404 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[85136,85306])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=123 vec=404 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[84456,84626])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=123 vec=404 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[85136,85306])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=123 vec=404 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[85136,85306])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=124 vec=208 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[85816,85986])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=124 vec=208 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[85136,85306])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=124 vec=208 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[85816,85986])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=124 vec=208 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[85136,85306])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=124 vec=208 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[85816,85986])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=124 vec=208 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[85136,85306])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=124 vec=208 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[85816,85986])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=124 vec=208 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[85136,85306])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=124 vec=208 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[85816,85986])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=124 vec=208 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[85816,85986])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=125 vec=185 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[86496,86666])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=125 vec=185 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[85816,85986])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=125 vec=185 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[86496,86666])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=125 vec=185 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[85816,85986])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=125 vec=185 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[86496,86666])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=125 vec=185 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[85816,85986])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=125 vec=185 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[86496,86666])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=125 vec=185 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[85816,85986])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=125 vec=185 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[86496,86666])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=125 vec=185 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[86496,86666])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=126 vec=428 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[87176,87346])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=126 vec=428 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[86496,86666])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=126 vec=428 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[87176,87346])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=126 vec=428 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[86496,86666])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=126 vec=428 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[87176,87346])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=126 vec=428 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[86496,86666])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=126 vec=428 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[87176,87346])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=126 vec=428 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[86496,86666])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=126 vec=428 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[87176,87346])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=126 vec=428 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[87176,87346])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=127 vec=438 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[87856,88026])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=127 vec=438 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[87176,87346])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=127 vec=438 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[87856,88026])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=127 vec=438 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[87176,87346])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=127 vec=438 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[87856,88026])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=127 vec=438 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[87176,87346])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=127 vec=438 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[87856,88026])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=127 vec=438 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[87176,87346])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=127 vec=438 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[87856,88026])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=127 vec=438 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[87856,88026])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=128 vec=423 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[88536,88706])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=128 vec=423 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[87856,88026])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=128 vec=423 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[88536,88706])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=128 vec=423 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[87856,88026])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=128 vec=423 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[88536,88706])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=128 vec=423 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[87856,88026])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=128 vec=423 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[88536,88706])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=128 vec=423 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[87856,88026])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=128 vec=423 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[88536,88706])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK confirm_T680_c1 k=128 vec=423 reg c4 expected=1 measured=$&m"
end
echo "CHKVEC k=128 vec=423 done"
echo "FUNC_RESULT confirm_T680_c1 checks=$&nchk failures=$&nfail registered_failures=$&nfreg core_window_failures=$&nfcore"

.endc
.end
