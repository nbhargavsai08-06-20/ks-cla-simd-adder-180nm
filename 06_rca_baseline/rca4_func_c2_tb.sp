* rca4_func_c2_tb.sp - RCA baseline registered CLA, all 512 inputs, T = 4000 ps (Bhargav 2025102032)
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

VCLK clk 0 PULSE(0 {supply} 1.975000e-09 5.000e-11 5.000e-11 1.950000e-09 4.000000e-09)

VA0 a0 0 PWL(0.000000n {supply} 12.075000n {supply} 12.125000n 0 28.075000n 0 28.125000n {supply} 36.075000n {supply} 36.125000n 0 40.075000n 0 40.125000n {supply} 44.075000n {supply} 44.125000n 0 52.075000n 0 52.125000n {supply} 60.075000n {supply} 60.125000n 0 64.075000n 0 64.125000n {supply} 76.075000n {supply} 76.125000n 0 80.075000n 0 80.125000n {supply} 84.075000n {supply} 84.125000n 0 96.075000n 0 96.125000n {supply} 108.075000n {supply} 108.125000n 0 112.075000n 0 112.125000n {supply} 120.075000n {supply} 120.125000n 0 124.075000n 0 124.125000n {supply} 128.075000n {supply} 128.125000n 0 132.075000n 0 132.125000n {supply} 140.075000n {supply} 140.125000n 0 148.075000n 0 148.125000n {supply} 160.075000n {supply} 160.125000n 0 164.075000n 0 164.125000n {supply} 172.075000n {supply} 172.125000n 0 176.075000n 0 176.125000n {supply} 196.075000n {supply} 196.125000n 0 204.075000n 0 204.125000n {supply} 208.075000n {supply} 208.125000n 0 212.075000n 0 212.125000n {supply} 216.075000n {supply} 216.125000n 0 220.075000n 0 220.125000n {supply} 224.075000n {supply} 224.125000n 0 232.075000n 0 232.125000n {supply} 244.075000n {supply} 244.125000n 0 252.075000n 0 252.125000n {supply} 260.075000n {supply} 260.125000n 0 264.075000n 0 264.125000n {supply} 268.075000n {supply} 268.125000n 0 272.075000n 0 272.125000n {supply} 276.075000n {supply} 276.125000n 0 280.075000n 0 280.125000n {supply} 288.075000n {supply} 288.125000n 0 292.075000n 0 292.125000n {supply} 320.075000n {supply} 320.125000n 0 324.075000n 0 324.125000n {supply} 328.075000n {supply} 328.125000n 0 332.075000n 0 332.125000n {supply} 340.075000n {supply} 340.125000n 0 344.075000n 0 344.125000n {supply} 348.075000n {supply} 348.125000n 0 352.075000n 0 352.125000n {supply} 356.075000n {supply} 356.125000n 0 380.075000n 0 380.125000n {supply} 388.075000n {supply} 388.125000n 0 392.075000n 0 392.125000n {supply} 396.075000n {supply} 396.125000n 0 400.075000n 0 400.125000n {supply} 404.075000n {supply} 404.125000n 0 416.075000n 0 416.125000n {supply} 420.075000n {supply} 420.125000n 0 424.075000n 0 424.125000n {supply} 428.075000n {supply} 428.125000n 0 432.075000n 0 432.125000n {supply} 440.075000n {supply} 440.125000n 0 456.075000n 0 456.125000n {supply} 464.075000n {supply} 464.125000n 0 468.075000n 0 468.125000n {supply} 476.075000n {supply} 476.125000n 0 484.075000n 0 484.125000n {supply} 488.075000n {supply} 488.125000n 0 496.075000n 0 496.125000n {supply} 508.075000n {supply} 508.125000n 0 512.075000n 0 512.125000n {supply})
VA1 a1 0 PWL(0.000000n {supply} 8.075000n {supply} 8.125000n 0 16.075000n 0 16.125000n {supply} 20.075000n {supply} 20.125000n 0 36.075000n 0 36.125000n {supply} 40.075000n {supply} 40.125000n 0 48.075000n 0 48.125000n {supply} 56.075000n {supply} 56.125000n 0 60.075000n 0 60.125000n {supply} 64.075000n {supply} 64.125000n 0 72.075000n 0 72.125000n {supply} 88.075000n {supply} 88.125000n 0 92.075000n 0 92.125000n {supply} 104.075000n {supply} 104.125000n 0 108.075000n 0 108.125000n {supply} 112.075000n {supply} 112.125000n 0 116.075000n 0 116.125000n {supply} 128.075000n {supply} 128.125000n 0 140.075000n 0 140.125000n {supply} 152.075000n {supply} 152.125000n 0 160.075000n 0 160.125000n {supply} 164.075000n {supply} 164.125000n 0 172.075000n 0 172.125000n {supply} 180.075000n {supply} 180.125000n 0 196.075000n 0 196.125000n {supply} 212.075000n {supply} 212.125000n 0 224.075000n 0 224.125000n {supply} 228.075000n {supply} 228.125000n 0 232.075000n 0 232.125000n {supply} 236.075000n {supply} 236.125000n 0 240.075000n 0 240.125000n {supply} 248.075000n {supply} 248.125000n 0 264.075000n 0 264.125000n {supply} 268.075000n {supply} 268.125000n 0 280.075000n 0 280.125000n {supply} 288.075000n {supply} 288.125000n 0 300.075000n 0 300.125000n {supply} 304.075000n {supply} 304.125000n 0 312.075000n 0 312.125000n {supply} 316.075000n {supply} 316.125000n 0 320.075000n 0 320.125000n {supply} 328.075000n {supply} 328.125000n 0 332.075000n 0 332.125000n {supply} 336.075000n {supply} 336.125000n 0 340.075000n 0 340.125000n {supply} 348.075000n {supply} 348.125000n 0 352.075000n 0 352.125000n {supply} 356.075000n {supply} 356.125000n 0 360.075000n 0 360.125000n {supply} 364.075000n {supply} 364.125000n 0 376.075000n 0 376.125000n {supply} 392.075000n {supply} 392.125000n 0 400.075000n 0 400.125000n {supply} 412.075000n {supply} 412.125000n 0 424.075000n 0 424.125000n {supply} 436.075000n {supply} 436.125000n 0 440.075000n 0 440.125000n {supply} 448.075000n {supply} 448.125000n 0 472.075000n 0 472.125000n {supply} 484.075000n {supply} 484.125000n 0 488.075000n 0 488.125000n {supply} 492.075000n {supply} 492.125000n 0 504.075000n 0 504.125000n {supply} 512.075000n {supply} 512.125000n 0)
VA2 a2 0 PWL(0.000000n {supply} 4.075000n {supply} 4.125000n 0 8.075000n 0 8.125000n {supply} 16.075000n {supply} 16.125000n 0 20.075000n 0 20.125000n {supply} 24.075000n {supply} 24.125000n 0 28.075000n 0 28.125000n {supply} 32.075000n {supply} 32.125000n 0 52.075000n 0 52.125000n {supply} 60.075000n {supply} 60.125000n 0 68.075000n 0 68.125000n {supply} 72.075000n {supply} 72.125000n 0 76.075000n 0 76.125000n {supply} 80.075000n {supply} 80.125000n 0 92.075000n 0 92.125000n {supply} 100.075000n {supply} 100.125000n 0 120.075000n 0 120.125000n {supply} 124.075000n {supply} 124.125000n 0 148.075000n 0 148.125000n {supply} 160.075000n {supply} 160.125000n 0 172.075000n 0 172.125000n {supply} 176.075000n {supply} 176.125000n 0 184.075000n 0 184.125000n {supply} 188.075000n {supply} 188.125000n 0 196.075000n 0 196.125000n {supply} 216.075000n {supply} 216.125000n 0 228.075000n 0 228.125000n {supply} 244.075000n {supply} 244.125000n 0 248.075000n 0 248.125000n {supply} 252.075000n {supply} 252.125000n 0 256.075000n 0 256.125000n {supply} 260.075000n {supply} 260.125000n 0 272.075000n 0 272.125000n {supply} 280.075000n {supply} 280.125000n 0 284.075000n 0 284.125000n {supply} 288.075000n {supply} 288.125000n 0 292.075000n 0 292.125000n {supply} 300.075000n {supply} 300.125000n 0 312.075000n 0 312.125000n {supply} 340.075000n {supply} 340.125000n 0 348.075000n 0 348.125000n {supply} 364.075000n {supply} 364.125000n 0 368.075000n 0 368.125000n {supply} 372.075000n {supply} 372.125000n 0 380.075000n 0 380.125000n {supply} 388.075000n {supply} 388.125000n 0 392.075000n 0 392.125000n {supply} 404.075000n {supply} 404.125000n 0 408.075000n 0 408.125000n {supply} 424.075000n {supply} 424.125000n 0 428.075000n 0 428.125000n {supply} 436.075000n {supply} 436.125000n 0 444.075000n 0 444.125000n {supply} 448.075000n {supply} 448.125000n 0 456.075000n 0 456.125000n {supply} 460.075000n {supply} 460.125000n 0 468.075000n 0 468.125000n {supply} 472.075000n {supply} 472.125000n 0 500.075000n 0 500.125000n {supply} 508.075000n {supply} 508.125000n 0)
VA3 a3 0 PWL(0.000000n 0 8.075000n 0 8.125000n {supply} 24.075000n {supply} 24.125000n 0 28.075000n 0 28.125000n {supply} 32.075000n {supply} 32.125000n 0 44.075000n 0 44.125000n {supply} 48.075000n {supply} 48.125000n 0 52.075000n 0 52.125000n {supply} 60.075000n {supply} 60.125000n 0 72.075000n 0 72.125000n {supply} 76.075000n {supply} 76.125000n 0 80.075000n 0 80.125000n {supply} 84.075000n {supply} 84.125000n 0 88.075000n 0 88.125000n {supply} 92.075000n {supply} 92.125000n 0 96.075000n 0 96.125000n {supply} 104.075000n {supply} 104.125000n 0 112.075000n 0 112.125000n {supply} 116.075000n {supply} 116.125000n 0 124.075000n 0 124.125000n {supply} 128.075000n {supply} 128.125000n 0 132.075000n 0 132.125000n {supply} 136.075000n {supply} 136.125000n 0 152.075000n 0 152.125000n {supply} 172.075000n {supply} 172.125000n 0 184.075000n 0 184.125000n {supply} 188.075000n {supply} 188.125000n 0 192.075000n 0 192.125000n {supply} 204.075000n {supply} 204.125000n 0 208.075000n 0 208.125000n {supply} 212.075000n {supply} 212.125000n 0 220.075000n 0 220.125000n {supply} 224.075000n {supply} 224.125000n 0 228.075000n 0 228.125000n {supply} 232.075000n {supply} 232.125000n 0 244.075000n 0 244.125000n {supply} 248.075000n {supply} 248.125000n 0 256.075000n 0 256.125000n {supply} 260.075000n {supply} 260.125000n 0 264.075000n 0 264.125000n {supply} 268.075000n {supply} 268.125000n 0 280.075000n 0 280.125000n {supply} 284.075000n {supply} 284.125000n 0 288.075000n 0 288.125000n {supply} 292.075000n {supply} 292.125000n 0 296.075000n 0 296.125000n {supply} 300.075000n {supply} 300.125000n 0 308.075000n 0 308.125000n {supply} 324.075000n {supply} 324.125000n 0 328.075000n 0 328.125000n {supply} 332.075000n {supply} 332.125000n 0 340.075000n 0 340.125000n {supply} 368.075000n {supply} 368.125000n 0 380.075000n 0 380.125000n {supply} 388.075000n {supply} 388.125000n 0 392.075000n 0 392.125000n {supply} 396.075000n {supply} 396.125000n 0 412.075000n 0 412.125000n {supply} 424.075000n {supply} 424.125000n 0 432.075000n 0 432.125000n {supply} 440.075000n {supply} 440.125000n 0 456.075000n 0 456.125000n {supply} 464.075000n {supply} 464.125000n 0 468.075000n 0 468.125000n {supply} 472.075000n {supply} 472.125000n 0 476.075000n 0 476.125000n {supply} 480.075000n {supply} 480.125000n 0 484.075000n 0 484.125000n {supply} 488.075000n {supply} 488.125000n 0 496.075000n 0 496.125000n {supply} 500.075000n {supply} 500.125000n 0 504.075000n 0 504.125000n {supply} 508.075000n {supply} 508.125000n 0 512.075000n 0 512.125000n {supply})
VB0 b0 0 PWL(0.000000n 0 4.075000n 0 4.125000n {supply} 8.075000n {supply} 8.125000n 0 12.075000n 0 12.125000n {supply} 36.075000n {supply} 36.125000n 0 40.075000n 0 40.125000n {supply} 52.075000n {supply} 52.125000n 0 60.075000n 0 60.125000n {supply} 68.075000n {supply} 68.125000n 0 88.075000n 0 88.125000n {supply} 100.075000n {supply} 100.125000n 0 104.075000n 0 104.125000n {supply} 116.075000n {supply} 116.125000n 0 120.075000n 0 120.125000n {supply} 136.075000n {supply} 136.125000n 0 140.075000n 0 140.125000n {supply} 144.075000n {supply} 144.125000n 0 148.075000n 0 148.125000n {supply} 152.075000n {supply} 152.125000n 0 160.075000n 0 160.125000n {supply} 164.075000n {supply} 164.125000n 0 176.075000n 0 176.125000n {supply} 200.075000n {supply} 200.125000n 0 204.075000n 0 204.125000n {supply} 208.075000n {supply} 208.125000n 0 224.075000n 0 224.125000n {supply} 228.075000n {supply} 228.125000n 0 232.075000n 0 232.125000n {supply} 252.075000n {supply} 252.125000n 0 256.075000n 0 256.125000n {supply} 268.075000n {supply} 268.125000n 0 280.075000n 0 280.125000n {supply} 284.075000n {supply} 284.125000n 0 288.075000n 0 288.125000n {supply} 300.075000n {supply} 300.125000n 0 308.075000n 0 308.125000n {supply} 324.075000n {supply} 324.125000n 0 328.075000n 0 328.125000n {supply} 336.075000n {supply} 336.125000n 0 340.075000n 0 340.125000n {supply} 356.075000n {supply} 356.125000n 0 380.075000n 0 380.125000n {supply} 384.075000n {supply} 384.125000n 0 404.075000n 0 404.125000n {supply} 416.075000n {supply} 416.125000n 0 424.075000n 0 424.125000n {supply} 428.075000n {supply} 428.125000n 0 444.075000n 0 444.125000n {supply} 448.075000n {supply} 448.125000n 0 452.075000n 0 452.125000n {supply} 460.075000n {supply} 460.125000n 0 464.075000n 0 464.125000n {supply} 468.075000n {supply} 468.125000n 0 472.075000n 0 472.125000n {supply} 480.075000n {supply} 480.125000n 0 488.075000n 0 488.125000n {supply} 504.075000n {supply} 504.125000n 0)
VB1 b1 0 PWL(0.000000n {supply} 4.075000n {supply} 4.125000n 0 12.075000n 0 12.125000n {supply} 16.075000n {supply} 16.125000n 0 20.075000n 0 20.125000n {supply} 28.075000n {supply} 28.125000n 0 32.075000n 0 32.125000n {supply} 36.075000n {supply} 36.125000n 0 44.075000n 0 44.125000n {supply} 48.075000n {supply} 48.125000n 0 56.075000n 0 56.125000n {supply} 60.075000n {supply} 60.125000n 0 64.075000n 0 64.125000n {supply} 72.075000n {supply} 72.125000n 0 80.075000n 0 80.125000n {supply} 84.075000n {supply} 84.125000n 0 92.075000n 0 92.125000n {supply} 108.075000n {supply} 108.125000n 0 116.075000n 0 116.125000n {supply} 124.075000n {supply} 124.125000n 0 128.075000n 0 128.125000n {supply} 132.075000n {supply} 132.125000n 0 136.075000n 0 136.125000n {supply} 140.075000n {supply} 140.125000n 0 144.075000n 0 144.125000n {supply} 148.075000n {supply} 148.125000n 0 152.075000n 0 152.125000n {supply} 156.075000n {supply} 156.125000n 0 160.075000n 0 160.125000n {supply} 176.075000n {supply} 176.125000n 0 192.075000n 0 192.125000n {supply} 196.075000n {supply} 196.125000n 0 216.075000n 0 216.125000n {supply} 220.075000n {supply} 220.125000n 0 232.075000n 0 232.125000n {supply} 264.075000n {supply} 264.125000n 0 272.075000n 0 272.125000n {supply} 276.075000n {supply} 276.125000n 0 288.075000n 0 288.125000n {supply} 300.075000n {supply} 300.125000n 0 316.075000n 0 316.125000n {supply} 324.075000n {supply} 324.125000n 0 332.075000n 0 332.125000n {supply} 336.075000n {supply} 336.125000n 0 344.075000n 0 344.125000n {supply} 348.075000n {supply} 348.125000n 0 364.075000n 0 364.125000n {supply} 368.075000n {supply} 368.125000n 0 372.075000n 0 372.125000n {supply} 376.075000n {supply} 376.125000n 0 380.075000n 0 380.125000n {supply} 384.075000n {supply} 384.125000n 0 388.075000n 0 388.125000n {supply} 392.075000n {supply} 392.125000n 0 396.075000n 0 396.125000n {supply} 400.075000n {supply} 400.125000n 0 408.075000n 0 408.125000n {supply} 412.075000n {supply} 412.125000n 0 424.075000n 0 424.125000n {supply} 432.075000n {supply} 432.125000n 0 452.075000n 0 452.125000n {supply} 456.075000n {supply} 456.125000n 0 460.075000n 0 460.125000n {supply} 464.075000n {supply} 464.125000n 0 468.075000n 0 468.125000n {supply} 472.075000n {supply} 472.125000n 0 476.075000n 0 476.125000n {supply} 484.075000n {supply} 484.125000n 0 488.075000n 0 488.125000n {supply} 496.075000n {supply} 496.125000n 0 500.075000n 0 500.125000n {supply})
VB2 b2 0 PWL(0.000000n 0 8.075000n 0 8.125000n {supply} 28.075000n {supply} 28.125000n 0 32.075000n 0 32.125000n {supply} 52.075000n {supply} 52.125000n 0 60.075000n 0 60.125000n {supply} 64.075000n {supply} 64.125000n 0 68.075000n 0 68.125000n {supply} 76.075000n {supply} 76.125000n 0 88.075000n 0 88.125000n {supply} 92.075000n {supply} 92.125000n 0 120.075000n 0 120.125000n {supply} 140.075000n {supply} 140.125000n 0 144.075000n 0 144.125000n {supply} 148.075000n {supply} 148.125000n 0 152.075000n 0 152.125000n {supply} 168.075000n {supply} 168.125000n 0 172.075000n 0 172.125000n {supply} 180.075000n {supply} 180.125000n 0 196.075000n 0 196.125000n {supply} 208.075000n {supply} 208.125000n 0 216.075000n 0 216.125000n {supply} 228.075000n {supply} 228.125000n 0 232.075000n 0 232.125000n {supply} 244.075000n {supply} 244.125000n 0 252.075000n 0 252.125000n {supply} 256.075000n {supply} 256.125000n 0 260.075000n 0 260.125000n {supply} 264.075000n {supply} 264.125000n 0 268.075000n 0 268.125000n {supply} 272.075000n {supply} 272.125000n 0 280.075000n 0 280.125000n {supply} 292.075000n {supply} 292.125000n 0 312.075000n 0 312.125000n {supply} 324.075000n {supply} 324.125000n 0 336.075000n 0 336.125000n {supply} 340.075000n {supply} 340.125000n 0 344.075000n 0 344.125000n {supply} 352.075000n {supply} 352.125000n 0 356.075000n 0 356.125000n {supply} 364.075000n {supply} 364.125000n 0 368.075000n 0 368.125000n {supply} 372.075000n {supply} 372.125000n 0 384.075000n 0 384.125000n {supply} 388.075000n {supply} 388.125000n 0 392.075000n 0 392.125000n {supply} 412.075000n {supply} 412.125000n 0 424.075000n 0 424.125000n {supply} 428.075000n {supply} 428.125000n 0 436.075000n 0 436.125000n {supply} 440.075000n {supply} 440.125000n 0 444.075000n 0 444.125000n {supply} 448.075000n {supply} 448.125000n 0 460.075000n 0 460.125000n {supply} 468.075000n {supply} 468.125000n 0 472.075000n 0 472.125000n {supply} 480.075000n {supply} 480.125000n 0 496.075000n 0 496.125000n {supply} 504.075000n {supply} 504.125000n 0 508.075000n 0 508.125000n {supply})
VB3 b3 0 PWL(0.000000n {supply} 4.075000n {supply} 4.125000n 0 20.075000n 0 20.125000n {supply} 32.075000n {supply} 32.125000n 0 40.075000n 0 40.125000n {supply} 56.075000n {supply} 56.125000n 0 60.075000n 0 60.125000n {supply} 64.075000n {supply} 64.125000n 0 72.075000n 0 72.125000n {supply} 76.075000n {supply} 76.125000n 0 80.075000n 0 80.125000n {supply} 84.075000n {supply} 84.125000n 0 88.075000n 0 88.125000n {supply} 92.075000n {supply} 92.125000n 0 104.075000n 0 104.125000n {supply} 108.075000n {supply} 108.125000n 0 116.075000n 0 116.125000n {supply} 120.075000n {supply} 120.125000n 0 128.075000n 0 128.125000n {supply} 152.075000n {supply} 152.125000n 0 156.075000n 0 156.125000n {supply} 160.075000n {supply} 160.125000n 0 164.075000n 0 164.125000n {supply} 168.075000n {supply} 168.125000n 0 172.075000n 0 172.125000n {supply} 176.075000n {supply} 176.125000n 0 184.075000n 0 184.125000n {supply} 192.075000n {supply} 192.125000n 0 196.075000n 0 196.125000n {supply} 204.075000n {supply} 204.125000n 0 212.075000n 0 212.125000n {supply} 216.075000n {supply} 216.125000n 0 220.075000n 0 220.125000n {supply} 224.075000n {supply} 224.125000n 0 236.075000n 0 236.125000n {supply} 240.075000n {supply} 240.125000n 0 252.075000n 0 252.125000n {supply} 260.075000n {supply} 260.125000n 0 268.075000n 0 268.125000n {supply} 272.075000n {supply} 272.125000n 0 276.075000n 0 276.125000n {supply} 284.075000n {supply} 284.125000n 0 304.075000n 0 304.125000n {supply} 308.075000n {supply} 308.125000n 0 312.075000n 0 312.125000n {supply} 332.075000n {supply} 332.125000n 0 336.075000n 0 336.125000n {supply} 340.075000n {supply} 340.125000n 0 344.075000n 0 344.125000n {supply} 348.075000n {supply} 348.125000n 0 356.075000n 0 356.125000n {supply} 360.075000n {supply} 360.125000n 0 372.075000n 0 372.125000n {supply} 376.075000n {supply} 376.125000n 0 384.075000n 0 384.125000n {supply} 388.075000n {supply} 388.125000n 0 400.075000n 0 400.125000n {supply} 404.075000n {supply} 404.125000n 0 420.075000n 0 420.125000n {supply} 424.075000n {supply} 424.125000n 0 432.075000n 0 432.125000n {supply} 436.075000n {supply} 436.125000n 0 440.075000n 0 440.125000n {supply} 444.075000n {supply} 444.125000n 0 468.075000n 0 468.125000n {supply} 484.075000n {supply} 484.125000n 0 488.075000n 0 488.125000n {supply} 492.075000n {supply} 492.125000n 0 500.075000n 0 500.125000n {supply} 504.075000n {supply} 504.125000n 0 512.075000n 0 512.125000n {supply})
VCIN cin 0 PWL(0.000000n {supply} 20.075000n {supply} 20.125000n 0 32.075000n 0 32.125000n {supply} 36.075000n {supply} 36.125000n 0 40.075000n 0 40.125000n {supply} 44.075000n {supply} 44.125000n 0 48.075000n 0 48.125000n {supply} 52.075000n {supply} 52.125000n 0 64.075000n 0 64.125000n {supply} 68.075000n {supply} 68.125000n 0 72.075000n 0 72.125000n {supply} 80.075000n {supply} 80.125000n 0 84.075000n 0 84.125000n {supply} 100.075000n {supply} 100.125000n 0 104.075000n 0 104.125000n {supply} 112.075000n {supply} 112.125000n 0 120.075000n 0 120.125000n {supply} 156.075000n {supply} 156.125000n 0 168.075000n 0 168.125000n {supply} 172.075000n {supply} 172.125000n 0 180.075000n 0 180.125000n {supply} 204.075000n {supply} 204.125000n 0 212.075000n 0 212.125000n {supply} 236.075000n {supply} 236.125000n 0 256.075000n 0 256.125000n {supply} 264.075000n {supply} 264.125000n 0 280.075000n 0 280.125000n {supply} 288.075000n {supply} 288.125000n 0 292.075000n 0 292.125000n {supply} 296.075000n {supply} 296.125000n 0 308.075000n 0 308.125000n {supply} 312.075000n {supply} 312.125000n 0 316.075000n 0 316.125000n {supply} 324.075000n {supply} 324.125000n 0 332.075000n 0 332.125000n {supply} 336.075000n {supply} 336.125000n 0 344.075000n 0 344.125000n {supply} 360.075000n {supply} 360.125000n 0 368.075000n 0 368.125000n {supply} 376.075000n {supply} 376.125000n 0 388.075000n 0 388.125000n {supply} 392.075000n {supply} 392.125000n 0 396.075000n 0 396.125000n {supply} 400.075000n {supply} 400.125000n 0 420.075000n 0 420.125000n {supply} 436.075000n {supply} 436.125000n 0 440.075000n 0 440.125000n {supply} 448.075000n {supply} 448.125000n 0 452.075000n 0 452.125000n {supply} 468.075000n {supply} 468.125000n 0 480.075000n 0 480.125000n {supply} 492.075000n {supply} 492.125000n 0 500.075000n 0 500.125000n {supply} 504.075000n {supply} 504.125000n 0 508.075000n 0 508.125000n {supply})

XDUT a0 a1 a2 a3 b0 b1 b2 b3 cin clk q0 q1 q2 q3 qc vddi vddc vddo 0 rca4_reg
* revised F3: handout 20λ/10λ inverter on each registered Sum Q; FO1 measurement load on Cout Q
XLS0 q0 l0 vddl 0 inv
XLS1 q1 l1 vddl 0 inv
XLS2 q2 l2 vddl 0 inv
XLS3 q3 l3 vddl 0 inv
XLCO qc lc vddl 0 inv

.save v(clk) v(xdut.qa0) v(xdut.qa1) v(xdut.qa2) v(xdut.qa3) v(xdut.qb0) v(xdut.qb1) v(xdut.qb2) v(xdut.qb3) v(xdut.qcin) v(xdut.s0) v(xdut.s1) v(xdut.s2) v(xdut.s3) v(xdut.c4) v(q0) v(q1) v(q2) v(q3) v(qc) i(vddi) i(vddc) i(vddo) i(vddl)
.tran 5e-12 522.0000n
.control
run
set curplottitle="Bhargav-2025102032-RCAbase-func_c2"
write rca4_func_c2_tb.raw
linearize
let nfail = 0
let nchk = 0
let nfreg = 0
let nfcore = 0
let m = mean(v(xdut.s0)[960,1160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=0 vec=423 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[1760,1960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=0 vec=423 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[960,1160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=0 vec=423 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[1760,1960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=0 vec=423 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[960,1160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=0 vec=423 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[1760,1960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=0 vec=423 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[960,1160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=0 vec=423 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[1760,1960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=0 vec=423 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[960,1160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=0 vec=423 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[1760,1960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=0 vec=423 reg c4 expected=1 measured=$&m"
end
echo "CHKVEC k=0 vec=423 done"
let m = mean(v(xdut.s0)[1760,1960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=1 vec=275 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[2560,2760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=1 vec=275 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[1760,1960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=1 vec=275 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[2560,2760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=1 vec=275 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[1760,1960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=1 vec=275 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[2560,2760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=1 vec=275 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[1760,1960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=1 vec=275 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[2560,2760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=1 vec=275 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[1760,1960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=1 vec=275 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[2560,2760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=1 vec=275 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[2560,2760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=2 vec=333 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[3360,3560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=2 vec=333 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[2560,2760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=2 vec=333 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[3360,3560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=2 vec=333 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[2560,2760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=2 vec=333 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[3360,3560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=2 vec=333 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[2560,2760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=2 vec=333 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[3360,3560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=2 vec=333 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[2560,2760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=2 vec=333 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[3360,3560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=2 vec=333 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[3360,3560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=3 vec=380 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[4160,4360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=3 vec=380 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[3360,3560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=3 vec=380 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[4160,4360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=3 vec=380 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[3360,3560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=3 vec=380 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[4160,4360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=3 vec=380 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[3360,3560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=3 vec=380 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[4160,4360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=3 vec=380 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[3360,3560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=3 vec=380 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[4160,4360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=3 vec=380 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[4160,4360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=4 vec=346 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[4960,5160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=4 vec=346 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[4160,4360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=4 vec=346 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[4960,5160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=4 vec=346 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[4160,4360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=4 vec=346 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[4960,5160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=4 vec=346 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[4160,4360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=4 vec=346 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[4960,5160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=4 vec=346 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[4160,4360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=4 vec=346 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[4960,5160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=4 vec=346 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[4960,5160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=5 vec=252 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[5760,5960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=5 vec=252 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[4960,5160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=5 vec=252 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[5760,5960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=5 vec=252 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[4960,5160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=5 vec=252 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[5760,5960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=5 vec=252 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[4960,5160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=5 vec=252 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[5760,5960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=5 vec=252 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[4960,5160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=5 vec=252 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[5760,5960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=5 vec=252 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[5760,5960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=6 vec=240 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[6560,6760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=6 vec=240 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[5760,5960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=6 vec=240 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[6560,6760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=6 vec=240 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[5760,5960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=6 vec=240 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[6560,6760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=6 vec=240 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[5760,5960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=6 vec=240 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[6560,6760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=6 vec=240 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[5760,5960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=6 vec=240 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[6560,6760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=6 vec=240 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[6560,6760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=7 vec=157 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[7360,7560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=7 vec=157 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[6560,6760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=7 vec=157 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[7360,7560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=7 vec=157 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[6560,6760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=7 vec=157 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[7360,7560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=7 vec=157 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[6560,6760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=7 vec=157 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[7360,7560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=7 vec=157 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[6560,6760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=7 vec=157 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[7360,7560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=7 vec=157 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[7360,7560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=8 vec=369 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[8160,8360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=8 vec=369 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[7360,7560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=8 vec=369 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[8160,8360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=8 vec=369 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[7360,7560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=8 vec=369 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[8160,8360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=8 vec=369 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[7360,7560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=8 vec=369 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[8160,8360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=8 vec=369 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[7360,7560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=8 vec=369 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[8160,8360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=8 vec=369 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[8160,8360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=9 vec=66 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[8960,9160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=9 vec=66 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[8160,8360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=9 vec=66 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[8960,9160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=9 vec=66 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[8160,8360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=9 vec=66 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[8960,9160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=9 vec=66 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[8160,8360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=9 vec=66 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[8960,9160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=9 vec=66 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[8160,8360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=9 vec=66 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[8960,9160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=9 vec=66 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[8960,9160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=10 vec=465 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[9760,9960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=10 vec=465 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[8960,9160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=10 vec=465 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[9760,9960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=10 vec=465 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[8960,9160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=10 vec=465 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[9760,9960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=10 vec=465 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[8960,9160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=10 vec=465 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[9760,9960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=10 vec=465 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[8960,9160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=10 vec=465 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[9760,9960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=10 vec=465 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[9760,9960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=11 vec=248 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[10560,10760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=11 vec=248 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[9760,9960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=11 vec=248 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[10560,10760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=11 vec=248 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[9760,9960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=11 vec=248 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[10560,10760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=11 vec=248 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[9760,9960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=11 vec=248 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[10560,10760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=11 vec=248 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[9760,9960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=11 vec=248 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[10560,10760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=11 vec=248 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[10560,10760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=12 vec=466 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[11360,11560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=12 vec=466 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[10560,10760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=12 vec=466 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[11360,11560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=12 vec=466 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[10560,10760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=12 vec=466 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[11360,11560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=12 vec=466 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[10560,10760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=12 vec=466 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[11360,11560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=12 vec=466 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[10560,10760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=12 vec=466 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[11360,11560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=12 vec=466 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[11360,11560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=13 vec=143 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[12160,12360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=13 vec=143 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[11360,11560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=13 vec=143 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[12160,12360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=13 vec=143 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[11360,11560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=13 vec=143 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[12160,12360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=13 vec=143 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[11360,11560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=13 vec=143 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[12160,12360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=13 vec=143 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[11360,11560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=13 vec=143 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[12160,12360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=13 vec=143 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[12160,12360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=14 vec=45 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[12960,13160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=14 vec=45 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[12160,12360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=14 vec=45 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[12960,13160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=14 vec=45 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[12160,12360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=14 vec=45 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[12960,13160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=14 vec=45 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[12160,12360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=14 vec=45 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[12960,13160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=14 vec=45 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[12160,12360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=14 vec=45 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[12960,13160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=14 vec=45 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[12960,13160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=15 vec=210 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[13760,13960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=15 vec=210 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[12960,13160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=15 vec=210 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[13760,13960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=15 vec=210 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[12960,13160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=15 vec=210 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[13760,13960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=15 vec=210 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[12960,13160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=15 vec=210 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[13760,13960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=15 vec=210 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[12960,13160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=15 vec=210 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[13760,13960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=15 vec=210 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[13760,13960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=16 vec=305 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[14560,14760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=16 vec=305 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[13760,13960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=16 vec=305 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[14560,14760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=16 vec=305 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[13760,13960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=16 vec=305 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[14560,14760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=16 vec=305 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[13760,13960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=16 vec=305 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[14560,14760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=16 vec=305 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[13760,13960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=16 vec=305 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[14560,14760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=16 vec=305 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[14560,14760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=17 vec=101 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[15360,15560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=17 vec=101 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[14560,14760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=17 vec=101 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[15360,15560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=17 vec=101 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[14560,14760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=17 vec=101 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[15360,15560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=17 vec=101 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[14560,14760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=17 vec=101 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[15360,15560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=17 vec=101 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[14560,14760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=17 vec=101 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[15360,15560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=17 vec=101 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[15360,15560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=18 vec=459 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[16160,16360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=18 vec=459 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[15360,15560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=18 vec=459 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[16160,16360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=18 vec=459 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[15360,15560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=18 vec=459 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[16160,16360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=18 vec=459 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[15360,15560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=18 vec=459 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[16160,16360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=18 vec=459 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[15360,15560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=18 vec=459 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[16160,16360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=18 vec=459 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[16160,16360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=19 vec=262 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[16960,17160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=19 vec=262 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[16160,16360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=19 vec=262 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[16960,17160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=19 vec=262 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[16160,16360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=19 vec=262 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[16960,17160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=19 vec=262 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[16160,16360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=19 vec=262 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[16960,17160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=19 vec=262 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[16160,16360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=19 vec=262 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[16960,17160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=19 vec=262 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[16960,17160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=20 vec=171 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[17760,17960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=20 vec=171 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[16960,17160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=20 vec=171 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[17760,17960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=20 vec=171 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[16960,17160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=20 vec=171 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[17760,17960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=20 vec=171 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[16960,17160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=20 vec=171 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[17760,17960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=20 vec=171 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[16960,17160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=20 vec=171 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[17760,17960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=20 vec=171 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[17760,17960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=21 vec=258 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[18560,18760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=21 vec=258 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[17760,17960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=21 vec=258 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[18560,18760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=21 vec=258 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[17760,17960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=21 vec=258 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[18560,18760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=21 vec=258 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[17760,17960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=21 vec=258 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[18560,18760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=21 vec=258 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[17760,17960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=21 vec=258 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[18560,18760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=21 vec=258 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[18560,18760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=22 vec=472 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[19360,19560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=22 vec=472 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[18560,18760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=22 vec=472 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[19360,19560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=22 vec=472 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[18560,18760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=22 vec=472 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[19360,19560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=22 vec=472 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[18560,18760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=22 vec=472 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[19360,19560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=22 vec=472 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[18560,18760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=22 vec=472 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[19360,19560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=22 vec=472 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[19360,19560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=23 vec=310 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[20160,20360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=23 vec=310 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[19360,19560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=23 vec=310 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[20160,20360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=23 vec=310 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[19360,19560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=23 vec=310 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[20160,20360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=23 vec=310 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[19360,19560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=23 vec=310 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[20160,20360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=23 vec=310 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[19360,19560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=23 vec=310 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[20160,20360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=23 vec=310 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[20160,20360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=24 vec=319 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[20960,21160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=24 vec=319 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[20160,20360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=24 vec=319 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[20960,21160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=24 vec=319 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[20160,20360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=24 vec=319 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[20960,21160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=24 vec=319 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[20160,20360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=24 vec=319 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[20960,21160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=24 vec=319 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[20160,20360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=24 vec=319 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[20960,21160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=24 vec=319 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[20960,21160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=25 vec=43 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[21760,21960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=25 vec=43 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[20960,21160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=25 vec=43 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[21760,21960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=25 vec=43 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[20960,21160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=25 vec=43 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[21760,21960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=25 vec=43 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[20960,21160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=25 vec=43 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[21760,21960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=25 vec=43 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[20960,21160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=25 vec=43 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[21760,21960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=25 vec=43 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[21760,21960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=26 vec=433 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[22560,22760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=26 vec=433 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[21760,21960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=26 vec=433 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[22560,22760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=26 vec=433 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[21760,21960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=26 vec=433 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[22560,22760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=26 vec=433 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[21760,21960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=26 vec=433 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[22560,22760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=26 vec=433 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[21760,21960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=26 vec=433 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[22560,22760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=26 vec=433 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[22560,22760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=27 vec=274 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[23360,23560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=27 vec=274 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[22560,22760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=27 vec=274 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[23360,23560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=27 vec=274 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[22560,22760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=27 vec=274 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[23360,23560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=27 vec=274 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[22560,22760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=27 vec=274 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[23360,23560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=27 vec=274 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[22560,22760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=27 vec=274 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[23360,23560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=27 vec=274 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[23360,23560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=28 vec=25 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[24160,24360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=28 vec=25 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[23360,23560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=28 vec=25 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[24160,24360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=28 vec=25 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[23360,23560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=28 vec=25 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[24160,24360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=28 vec=25 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[23360,23560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=28 vec=25 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[24160,24360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=28 vec=25 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[23360,23560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=28 vec=25 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[24160,24360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=28 vec=25 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[24160,24360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=29 vec=163 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[24960,25160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=29 vec=163 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[24160,24360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=29 vec=163 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[24960,25160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=29 vec=163 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[24160,24360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=29 vec=163 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[24960,25160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=29 vec=163 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[24160,24360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=29 vec=163 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[24960,25160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=29 vec=163 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[24160,24360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=29 vec=163 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[24960,25160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=29 vec=163 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[24960,25160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=30 vec=374 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[25760,25960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=30 vec=374 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[24960,25160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=30 vec=374 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[25760,25960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=30 vec=374 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[24960,25160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=30 vec=374 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[25760,25960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=30 vec=374 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[24960,25160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=30 vec=374 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[25760,25960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=30 vec=374 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[24960,25160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=30 vec=374 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[25760,25960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=30 vec=374 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[25760,25960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=31 vec=347 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[26560,26760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=31 vec=347 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[25760,25960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=31 vec=347 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[26560,26760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=31 vec=347 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[25760,25960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=31 vec=347 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[26560,26760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=31 vec=347 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[25760,25960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=31 vec=347 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[26560,26760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=31 vec=347 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[25760,25960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=31 vec=347 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[26560,26760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=31 vec=347 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[26560,26760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=32 vec=496 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[27360,27560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=32 vec=496 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[26560,26760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=32 vec=496 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[27360,27560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=32 vec=496 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[26560,26760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=32 vec=496 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[27360,27560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=32 vec=496 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[26560,26760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=32 vec=496 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[27360,27560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=32 vec=496 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[26560,26760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=32 vec=496 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[27360,27560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=32 vec=496 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[27360,27560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=33 vec=473 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[28160,28360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=33 vec=473 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[27360,27560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=33 vec=473 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[28160,28360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=33 vec=473 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[27360,27560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=33 vec=473 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[28160,28360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=33 vec=473 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[27360,27560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=33 vec=473 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[28160,28360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=33 vec=473 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[27360,27560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=33 vec=473 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[28160,28360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=33 vec=473 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[28160,28360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=34 vec=481 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[28960,29160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=34 vec=481 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[28160,28360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=34 vec=481 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[28960,29160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=34 vec=481 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[28160,28360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=34 vec=481 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[28960,29160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=34 vec=481 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[28160,28360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=34 vec=481 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[28960,29160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=34 vec=481 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[28160,28360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=34 vec=481 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[28960,29160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=34 vec=481 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[28960,29160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=35 vec=402 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[29760,29960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=35 vec=402 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[28960,29160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=35 vec=402 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[29760,29960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=35 vec=402 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[28960,29160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=35 vec=402 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[29760,29960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=35 vec=402 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[28960,29160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=35 vec=402 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[29760,29960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=35 vec=402 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[28960,29160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=35 vec=402 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[29760,29960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=35 vec=402 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[29760,29960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=36 vec=482 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[30560,30760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=36 vec=482 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[29760,29960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=36 vec=482 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[30560,30760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=36 vec=482 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[29760,29960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=36 vec=482 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[30560,30760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=36 vec=482 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[29760,29960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=36 vec=482 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[30560,30760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=36 vec=482 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[29760,29960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=36 vec=482 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[30560,30760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=36 vec=482 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[30560,30760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=37 vec=407 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[31360,31560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=37 vec=407 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[30560,30760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=37 vec=407 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[31360,31560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=37 vec=407 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[30560,30760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=37 vec=407 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[31360,31560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=37 vec=407 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[30560,30760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=37 vec=407 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[31360,31560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=37 vec=407 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[30560,30760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=37 vec=407 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[31360,31560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=37 vec=407 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[31360,31560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=38 vec=365 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[32160,32360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=38 vec=365 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[31360,31560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=38 vec=365 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[32160,32360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=38 vec=365 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[31360,31560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=38 vec=365 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[32160,32360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=38 vec=365 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[31360,31560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=38 vec=365 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[32160,32360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=38 vec=365 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[31360,31560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=38 vec=365 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[32160,32360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=38 vec=365 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[32160,32360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=39 vec=205 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[32960,33160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=39 vec=205 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[32160,32360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=39 vec=205 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[32960,33160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=39 vec=205 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[32160,32360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=39 vec=205 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[32960,33160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=39 vec=205 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[32160,32360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=39 vec=205 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[32960,33160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=39 vec=205 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[32160,32360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=39 vec=205 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[32960,33160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=39 vec=205 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[32960,33160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=40 vec=122 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[33760,33960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=40 vec=122 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[32960,33160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=40 vec=122 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[33760,33960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=40 vec=122 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[32960,33160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=40 vec=122 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[33760,33960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=40 vec=122 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[32960,33160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=40 vec=122 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[33760,33960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=40 vec=122 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[32960,33160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=40 vec=122 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[33760,33960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=40 vec=122 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[33760,33960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=41 vec=233 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[34560,34760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=41 vec=233 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[33760,33960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=41 vec=233 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[34560,34760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=41 vec=233 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[33760,33960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=41 vec=233 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[34560,34760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=41 vec=233 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[33760,33960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=41 vec=233 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[34560,34760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=41 vec=233 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[33760,33960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=41 vec=233 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[34560,34760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=41 vec=233 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[34560,34760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=42 vec=297 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[35360,35560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=42 vec=297 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[34560,34760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=42 vec=297 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[35360,35560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=42 vec=297 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[34560,34760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=42 vec=297 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[35360,35560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=42 vec=297 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[34560,34760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=42 vec=297 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[35360,35560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=42 vec=297 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[34560,34760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=42 vec=297 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[35360,35560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=42 vec=297 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[35360,35560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=43 vec=230 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[36160,36360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=43 vec=230 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[35360,35560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=43 vec=230 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[36160,36360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=43 vec=230 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[35360,35560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=43 vec=230 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[36160,36360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=43 vec=230 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[35360,35560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=43 vec=230 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[36160,36360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=43 vec=230 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[35360,35560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=43 vec=230 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[36160,36360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=43 vec=230 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[36160,36360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=44 vec=83 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[36960,37160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=44 vec=83 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[36160,36360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=44 vec=83 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[36960,37160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=44 vec=83 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[36160,36360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=44 vec=83 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[36960,37160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=44 vec=83 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[36160,36360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=44 vec=83 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[36960,37160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=44 vec=83 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[36160,36360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=44 vec=83 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[36960,37160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=44 vec=83 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[36960,37160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=45 vec=273 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[37760,37960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=45 vec=273 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[36960,37160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=45 vec=273 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[37760,37960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=45 vec=273 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[36960,37160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=45 vec=273 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[37760,37960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=45 vec=273 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[36960,37160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=45 vec=273 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[37760,37960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=45 vec=273 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[36960,37160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=45 vec=273 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[37760,37960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=45 vec=273 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[37760,37960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=46 vec=413 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[38560,38760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=46 vec=413 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[37760,37960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=46 vec=413 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[38560,38760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=46 vec=413 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[37760,37960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=46 vec=413 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[38560,38760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=46 vec=413 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[37760,37960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=46 vec=413 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[38560,38760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=46 vec=413 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[37760,37960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=46 vec=413 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[38560,38760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=46 vec=413 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[38560,38760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=47 vec=401 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[39360,39560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=47 vec=401 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[38560,38760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=47 vec=401 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[39360,39560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=47 vec=401 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[38560,38760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=47 vec=401 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[39360,39560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=47 vec=401 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[38560,38760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=47 vec=401 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[39360,39560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=47 vec=401 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[38560,38760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=47 vec=401 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[39360,39560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=47 vec=401 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[39360,39560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=48 vec=313 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[40160,40360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=48 vec=313 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[39360,39560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=48 vec=313 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[40160,40360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=48 vec=313 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[39360,39560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=48 vec=313 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[40160,40360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=48 vec=313 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[39360,39560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=48 vec=313 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[40160,40360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=48 vec=313 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[39360,39560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=48 vec=313 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[40160,40360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=48 vec=313 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[40160,40360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=49 vec=478 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[40960,41160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=49 vec=478 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[40160,40360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=49 vec=478 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[40960,41160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=49 vec=478 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[40160,40360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=49 vec=478 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[40960,41160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=49 vec=478 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[40160,40360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=49 vec=478 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[40960,41160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=49 vec=478 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[40160,40360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=49 vec=478 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[40960,41160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=49 vec=478 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[40960,41160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=50 vec=462 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[41760,41960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=50 vec=462 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[40960,41160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=50 vec=462 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[41760,41960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=50 vec=462 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[40960,41160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=50 vec=462 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[41760,41960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=50 vec=462 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[40960,41160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=50 vec=462 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[41760,41960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=50 vec=462 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[40960,41160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=50 vec=462 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[41760,41960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=50 vec=462 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[41760,41960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=51 vec=87 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[42560,42760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=51 vec=87 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[41760,41960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=51 vec=87 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[42560,42760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=51 vec=87 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[41760,41960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=51 vec=87 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[42560,42760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=51 vec=87 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[41760,41960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=51 vec=87 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[42560,42760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=51 vec=87 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[41760,41960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=51 vec=87 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[42560,42760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=51 vec=87 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[42560,42760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=52 vec=14 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[43360,43560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=52 vec=14 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[42560,42760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=52 vec=14 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[43360,43560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=52 vec=14 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[42560,42760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=52 vec=14 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[43360,43560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=52 vec=14 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[42560,42760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=52 vec=14 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[43360,43560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=52 vec=14 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[42560,42760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=52 vec=14 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[43360,43560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=52 vec=14 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[43360,43560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=53 vec=389 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[44160,44360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=53 vec=389 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[43360,43560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=53 vec=389 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[44160,44360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=53 vec=389 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[43360,43560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=53 vec=389 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[44160,44360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=53 vec=389 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[43360,43560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=53 vec=389 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[44160,44360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=53 vec=389 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[43360,43560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=53 vec=389 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[44160,44360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=53 vec=389 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[44160,44360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=54 vec=352 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[44960,45160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=54 vec=352 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[44160,44360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=54 vec=352 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[44960,45160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=54 vec=352 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[44160,44360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=54 vec=352 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[44960,45160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=54 vec=352 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[44160,44360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=54 vec=352 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[44960,45160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=54 vec=352 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[44160,44360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=54 vec=352 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[44960,45160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=54 vec=352 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[44960,45160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=55 vec=457 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[45760,45960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=55 vec=457 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[44960,45160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=55 vec=457 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[45760,45960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=55 vec=457 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[44960,45160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=55 vec=457 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[45760,45960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=55 vec=457 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[44960,45160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=55 vec=457 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[45760,45960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=55 vec=457 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[44960,45160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=55 vec=457 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[45760,45960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=55 vec=457 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[45760,45960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=56 vec=338 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[46560,46760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=56 vec=338 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[45760,45960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=56 vec=338 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[46560,46760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=56 vec=338 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[45760,45960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=56 vec=338 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[46560,46760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=56 vec=338 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[45760,45960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=56 vec=338 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[46560,46760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=56 vec=338 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[45760,45960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=56 vec=338 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[46560,46760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=56 vec=338 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[46560,46760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=57 vec=268 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[47360,47560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=57 vec=268 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[46560,46760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=57 vec=268 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[47360,47560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=57 vec=268 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[46560,46760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=57 vec=268 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[47360,47560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=57 vec=268 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[46560,46760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=57 vec=268 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[47360,47560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=57 vec=268 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[46560,46760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=57 vec=268 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[47360,47560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=57 vec=268 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[47360,47560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=58 vec=375 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[48160,48360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=58 vec=375 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[47360,47560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=58 vec=375 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[48160,48360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=58 vec=375 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[47360,47560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=58 vec=375 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[48160,48360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=58 vec=375 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[47360,47560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=58 vec=375 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[48160,48360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=58 vec=375 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[47360,47560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=58 vec=375 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[48160,48360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=58 vec=375 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[48160,48360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=59 vec=245 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[48960,49160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=59 vec=245 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[48160,48360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=59 vec=245 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[48960,49160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=59 vec=245 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[48160,48360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=59 vec=245 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[48960,49160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=59 vec=245 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[48160,48360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=59 vec=245 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[48960,49160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=59 vec=245 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[48160,48360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=59 vec=245 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[48960,49160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=59 vec=245 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[48960,49160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=60 vec=119 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[49760,49960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=60 vec=119 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[48960,49160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=60 vec=119 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[49760,49960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=60 vec=119 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[48960,49160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=60 vec=119 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[49760,49960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=60 vec=119 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[48960,49160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=60 vec=119 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[49760,49960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=60 vec=119 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[48960,49160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=60 vec=119 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[49760,49960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=60 vec=119 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[49760,49960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=61 vec=58 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[50560,50760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=61 vec=58 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[49760,49960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=61 vec=58 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[50560,50760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=61 vec=58 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[49760,49960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=61 vec=58 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[50560,50760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=61 vec=58 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[49760,49960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=61 vec=58 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[50560,50760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=61 vec=58 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[49760,49960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=61 vec=58 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[50560,50760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=61 vec=58 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[50560,50760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=62 vec=52 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[51360,51560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=62 vec=52 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[50560,50760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=62 vec=52 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[51360,51560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=62 vec=52 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[50560,50760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=62 vec=52 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[51360,51560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=62 vec=52 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[50560,50760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=62 vec=52 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[51360,51560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=62 vec=52 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[50560,50760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=62 vec=52 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[51360,51560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=62 vec=52 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[51360,51560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=63 vec=225 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[52160,52360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=63 vec=225 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[51360,51560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=63 vec=225 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[52160,52360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=63 vec=225 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[51360,51560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=63 vec=225 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[52160,52360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=63 vec=225 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[51360,51560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=63 vec=225 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[52160,52360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=63 vec=225 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[51360,51560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=63 vec=225 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[52160,52360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=63 vec=225 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[52160,52360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=64 vec=445 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[52960,53160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=64 vec=445 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[52160,52360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=64 vec=445 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[52960,53160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=64 vec=445 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[52160,52360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=64 vec=445 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[52960,53160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=64 vec=445 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[52160,52360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=64 vec=445 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[52960,53160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=64 vec=445 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[52160,52360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=64 vec=445 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[52960,53160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=64 vec=445 reg c4 expected=1 measured=$&m"
end
echo "CHKVEC k=64 vec=445 done"
let m = mean(v(xdut.s0)[52960,53160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=65 vec=368 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[53760,53960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=65 vec=368 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[52960,53160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=65 vec=368 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[53760,53960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=65 vec=368 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[52960,53160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=65 vec=368 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[53760,53960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=65 vec=368 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[52960,53160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=65 vec=368 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[53760,53960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=65 vec=368 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[52960,53160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=65 vec=368 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[53760,53960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=65 vec=368 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[53760,53960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=66 vec=27 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[54560,54760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=66 vec=27 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[53760,53960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=66 vec=27 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[54560,54760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=66 vec=27 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[53760,53960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=66 vec=27 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[54560,54760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=66 vec=27 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[53760,53960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=66 vec=27 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[54560,54760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=66 vec=27 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[53760,53960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=66 vec=27 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[54560,54760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=66 vec=27 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[54560,54760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=67 vec=192 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[55360,55560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=67 vec=192 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[54560,54760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=67 vec=192 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[55360,55560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=67 vec=192 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[54560,54760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=67 vec=192 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[55360,55560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=67 vec=192 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[54560,54760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=67 vec=192 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[55360,55560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=67 vec=192 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[54560,54760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=67 vec=192 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[55360,55560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=67 vec=192 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[55360,55560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=68 vec=37 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[56160,56360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=68 vec=37 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[55360,55560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=68 vec=37 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[56160,56360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=68 vec=37 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[55360,55560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=68 vec=37 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[56160,56360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=68 vec=37 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[55360,55560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=68 vec=37 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[56160,56360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=68 vec=37 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[55360,55560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=68 vec=37 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[56160,56360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=68 vec=37 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[56160,56360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=69 vec=132 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[56960,57160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=69 vec=132 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[56160,56360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=69 vec=132 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[56960,57160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=69 vec=132 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[56160,56360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=69 vec=132 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[56960,57160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=69 vec=132 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[56160,56360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=69 vec=132 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[56960,57160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=69 vec=132 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[56160,56360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=69 vec=132 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[56960,57160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=69 vec=132 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[56960,57160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=70 vec=475 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[57760,57960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=70 vec=475 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[56960,57160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=70 vec=475 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[57760,57960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=70 vec=475 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[56960,57160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=70 vec=475 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[57760,57960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=70 vec=475 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[56960,57160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=70 vec=475 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[57760,57960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=70 vec=475 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[56960,57160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=70 vec=475 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[57760,57960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=70 vec=475 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[57760,57960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=71 vec=327 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[58560,58760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=71 vec=327 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[57760,57960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=71 vec=327 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[58560,58760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=71 vec=327 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[57760,57960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=71 vec=327 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[58560,58760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=71 vec=327 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[57760,57960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=71 vec=327 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[58560,58760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=71 vec=327 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[57760,57960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=71 vec=327 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[58560,58760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=71 vec=327 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[58560,58760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=72 vec=120 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[59360,59560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=72 vec=120 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[58560,58760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=72 vec=120 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[59360,59560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=72 vec=120 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[58560,58760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=72 vec=120 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[59360,59560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=72 vec=120 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[58560,58760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=72 vec=120 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[59360,59560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=72 vec=120 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[58560,58760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=72 vec=120 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[59360,59560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=72 vec=120 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[59360,59560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=73 vec=309 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[60160,60360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=73 vec=309 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[59360,59560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=73 vec=309 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[60160,60360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=73 vec=309 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[59360,59560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=73 vec=309 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[60160,60360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=73 vec=309 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[59360,59560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=73 vec=309 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[60160,60360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=73 vec=309 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[59360,59560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=73 vec=309 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[60160,60360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=73 vec=309 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[60160,60360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=74 vec=61 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[60960,61160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=74 vec=61 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[60160,60360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=74 vec=61 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[60960,61160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=74 vec=61 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[60160,60360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=74 vec=61 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[60960,61160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=74 vec=61 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[60160,60360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=74 vec=61 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[60960,61160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=74 vec=61 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[60160,60360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=74 vec=61 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[60960,61160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=74 vec=61 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[60960,61160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=75 vec=3 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[61760,61960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=75 vec=3 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[60960,61160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=75 vec=3 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[61760,61960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=75 vec=3 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[60960,61160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=75 vec=3 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[61760,61960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=75 vec=3 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[60960,61160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=75 vec=3 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[61760,61960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=75 vec=3 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[60960,61160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=75 vec=3 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[61760,61960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=75 vec=3 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[61760,61960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=76 vec=129 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[62560,62760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=76 vec=129 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[61760,61960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=76 vec=129 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[62560,62760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=76 vec=129 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[61760,61960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=76 vec=129 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[62560,62760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=76 vec=129 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[61760,61960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=76 vec=129 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[62560,62760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=76 vec=129 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[61760,61960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=76 vec=129 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[62560,62760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=76 vec=129 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[62560,62760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=77 vec=281 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[63360,63560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=77 vec=281 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[62560,62760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=77 vec=281 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[63360,63560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=77 vec=281 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[62560,62760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=77 vec=281 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[63360,63560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=77 vec=281 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[62560,62760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=77 vec=281 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[63360,63560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=77 vec=281 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[62560,62760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=77 vec=281 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[63360,63560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=77 vec=281 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[63360,63560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=78 vec=223 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[64160,64360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=78 vec=223 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[63360,63560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=78 vec=223 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[64160,64360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=78 vec=223 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[63360,63560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=78 vec=223 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[64160,64360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=78 vec=223 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[63360,63560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=78 vec=223 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[64160,64360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=78 vec=223 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[63360,63560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=78 vec=223 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[64160,64360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=78 vec=223 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[64160,64360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=79 vec=509 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[64960,65160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=79 vec=509 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[64160,64360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=79 vec=509 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[64960,65160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=79 vec=509 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[64160,64360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=79 vec=509 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[64960,65160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=79 vec=509 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[64160,64360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=79 vec=509 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[64960,65160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=79 vec=509 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[64160,64360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=79 vec=509 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[64960,65160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=79 vec=509 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[64960,65160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=80 vec=510 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[65760,65960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=80 vec=510 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[64960,65160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=80 vec=510 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[65760,65960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=80 vec=510 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[64960,65160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=80 vec=510 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[65760,65960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=80 vec=510 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[64960,65160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=80 vec=510 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[65760,65960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=80 vec=510 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[64960,65160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=80 vec=510 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[65760,65960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=80 vec=510 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[65760,65960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=81 vec=135 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[66560,66760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=81 vec=135 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[65760,65960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=81 vec=135 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[66560,66760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=81 vec=135 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[65760,65960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=81 vec=135 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[66560,66760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=81 vec=135 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[65760,65960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=81 vec=135 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[66560,66760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=81 vec=135 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[65760,65960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=81 vec=135 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[66560,66760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=81 vec=135 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[66560,66760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=82 vec=156 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[67360,67560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=82 vec=156 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[66560,66760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=82 vec=156 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[67360,67560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=82 vec=156 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[66560,66760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=82 vec=156 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[67360,67560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=82 vec=156 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[66560,66760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=82 vec=156 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[67360,67560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=82 vec=156 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[66560,66760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=82 vec=156 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[67360,67560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=82 vec=156 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[67360,67560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=83 vec=311 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[68160,68360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=83 vec=311 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[67360,67560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=83 vec=311 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[68160,68360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=83 vec=311 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[67360,67560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=83 vec=311 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[68160,68360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=83 vec=311 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[67360,67560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=83 vec=311 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[68160,68360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=83 vec=311 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[67360,67560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=83 vec=311 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[68160,68360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=83 vec=311 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[68160,68360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=84 vec=197 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[68960,69160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=84 vec=197 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[68160,68360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=84 vec=197 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[68960,69160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=84 vec=197 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[68160,68360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=84 vec=197 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[68960,69160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=84 vec=197 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[68160,68360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=84 vec=197 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[68960,69160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=84 vec=197 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[68160,68360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=84 vec=197 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[68960,69160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=84 vec=197 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[68960,69160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=85 vec=26 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[69760,69960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=85 vec=26 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[68960,69160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=85 vec=26 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[69760,69960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=85 vec=26 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[68960,69160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=85 vec=26 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[69760,69960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=85 vec=26 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[68960,69160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=85 vec=26 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[69760,69960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=85 vec=26 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[68960,69160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=85 vec=26 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[69760,69960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=85 vec=26 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[69760,69960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=86 vec=507 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[70560,70760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=86 vec=507 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[69760,69960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=86 vec=507 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[70560,70760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=86 vec=507 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[69760,69960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=86 vec=507 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[70560,70760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=86 vec=507 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[69760,69960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=86 vec=507 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[70560,70760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=86 vec=507 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[69760,69960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=86 vec=507 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[70560,70760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=86 vec=507 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[70560,70760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=87 vec=348 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[71360,71560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=87 vec=348 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[70560,70760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=87 vec=348 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[71360,71560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=87 vec=348 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[70560,70760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=87 vec=348 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[71360,71560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=87 vec=348 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[70560,70760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=87 vec=348 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[71360,71560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=87 vec=348 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[70560,70760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=87 vec=348 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[71360,71560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=87 vec=348 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[71360,71560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=88 vec=287 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[72160,72360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=88 vec=287 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[71360,71560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=88 vec=287 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[72160,72360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=88 vec=287 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[71360,71560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=88 vec=287 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[72160,72360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=88 vec=287 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[71360,71560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=88 vec=287 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[72160,72360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=88 vec=287 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[71360,71560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=88 vec=287 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[72160,72360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=88 vec=287 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[72160,72360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=89 vec=460 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[72960,73160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=89 vec=460 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[72160,72360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=89 vec=460 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[72960,73160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=89 vec=460 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[72160,72360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=89 vec=460 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[72960,73160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=89 vec=460 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[72160,72360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=89 vec=460 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[72960,73160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=89 vec=460 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[72160,72360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=89 vec=460 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[72960,73160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=89 vec=460 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[72960,73160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=90 vec=78 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[73760,73960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=90 vec=78 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[72960,73160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=90 vec=78 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[73760,73960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=90 vec=78 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[72960,73160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=90 vec=78 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[73760,73960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=90 vec=78 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[72960,73160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=90 vec=78 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[73760,73960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=90 vec=78 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[72960,73160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=90 vec=78 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[73760,73960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=90 vec=78 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[73760,73960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=91 vec=40 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[74560,74760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=91 vec=40 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[73760,73960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=91 vec=40 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[74560,74760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=91 vec=40 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[73760,73960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=91 vec=40 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[74560,74760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=91 vec=40 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[73760,73960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=91 vec=40 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[74560,74760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=91 vec=40 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[73760,73960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=91 vec=40 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[74560,74760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=91 vec=40 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[74560,74760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=92 vec=324 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[75360,75560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=92 vec=324 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[74560,74760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=92 vec=324 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[75360,75560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=92 vec=324 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[74560,74760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=92 vec=324 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[75360,75560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=92 vec=324 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[74560,74760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=92 vec=324 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[75360,75560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=92 vec=324 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[74560,74760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=92 vec=324 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[75360,75560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=92 vec=324 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[75360,75560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=93 vec=416 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[76160,76360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=93 vec=416 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[75360,75560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=93 vec=416 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[76160,76360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=93 vec=416 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[75360,75560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=93 vec=416 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[76160,76360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=93 vec=416 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[75360,75560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=93 vec=416 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[76160,76360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=93 vec=416 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[75360,75560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=93 vec=416 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[76160,76360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=93 vec=416 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[76160,76360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=94 vec=2 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[76960,77160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=94 vec=2 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[76160,76360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=94 vec=2 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[76960,77160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=94 vec=2 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[76160,76360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=94 vec=2 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[76960,77160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=94 vec=2 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[76160,76360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=94 vec=2 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[76960,77160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=94 vec=2 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[76160,76360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=94 vec=2 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[76960,77160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=94 vec=2 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[76960,77160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=95 vec=63 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[77760,77960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=95 vec=63 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[76960,77160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=95 vec=63 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[77760,77960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=95 vec=63 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[76960,77160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=95 vec=63 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[77760,77960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=95 vec=63 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[76960,77160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=95 vec=63 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[77760,77960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=95 vec=63 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[76960,77160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=95 vec=63 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[77760,77960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=95 vec=63 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[77760,77960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=96 vec=207 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[78560,78760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=96 vec=207 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[77760,77960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=96 vec=207 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[78560,78760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=96 vec=207 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[77760,77960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=96 vec=207 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[78560,78760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=96 vec=207 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[77760,77960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=96 vec=207 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[78560,78760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=96 vec=207 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[77760,77960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=96 vec=207 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[78560,78760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=96 vec=207 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[78560,78760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=97 vec=290 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[79360,79560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=97 vec=290 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[78560,78760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=97 vec=290 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[79360,79560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=97 vec=290 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[78560,78760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=97 vec=290 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[79360,79560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=97 vec=290 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[78560,78760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=97 vec=290 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[79360,79560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=97 vec=290 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[78560,78760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=97 vec=290 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[79360,79560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=97 vec=290 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[79360,79560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=98 vec=77 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[80160,80360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=98 vec=77 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[79360,79560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=98 vec=77 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[80160,80360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=98 vec=77 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[79360,79560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=98 vec=77 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[80160,80360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=98 vec=77 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[79360,79560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=98 vec=77 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[80160,80360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=98 vec=77 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[79360,79560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=98 vec=77 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[80160,80360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=98 vec=77 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[80160,80360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=99 vec=356 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[80960,81160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=99 vec=356 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[80160,80360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=99 vec=356 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[80960,81160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=99 vec=356 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[80160,80360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=99 vec=356 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[80960,81160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=99 vec=356 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[80160,80360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=99 vec=356 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[80960,81160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=99 vec=356 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[80160,80360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=99 vec=356 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[80960,81160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=99 vec=356 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[80960,81160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=100 vec=199 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[81760,81960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=100 vec=199 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[80960,81160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=100 vec=199 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[81760,81960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=100 vec=199 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[80960,81160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=100 vec=199 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[81760,81960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=100 vec=199 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[80960,81160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=100 vec=199 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[81760,81960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=100 vec=199 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[80960,81160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=100 vec=199 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[81760,81960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=100 vec=199 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[81760,81960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=101 vec=82 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[82560,82760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=101 vec=82 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[81760,81960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=101 vec=82 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[82560,82760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=101 vec=82 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[81760,81960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=101 vec=82 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[82560,82760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=101 vec=82 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[81760,81960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=101 vec=82 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[82560,82760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=101 vec=82 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[81760,81960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=101 vec=82 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[82560,82760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=101 vec=82 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[82560,82760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=102 vec=118 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[83360,83560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=102 vec=118 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[82560,82760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=102 vec=118 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[83360,83560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=102 vec=118 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[82560,82760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=102 vec=118 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[83360,83560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=102 vec=118 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[82560,82760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=102 vec=118 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[83360,83560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=102 vec=118 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[82560,82760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=102 vec=118 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[83360,83560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=102 vec=118 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[83360,83560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=103 vec=28 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[84160,84360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=103 vec=28 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[83360,83560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=103 vec=28 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[84160,84360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=103 vec=28 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[83360,83560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=103 vec=28 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[84160,84360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=103 vec=28 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[83360,83560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=103 vec=28 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[84160,84360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=103 vec=28 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[83360,83560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=103 vec=28 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[84160,84360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=103 vec=28 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[84160,84360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=104 vec=13 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[84960,85160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=104 vec=13 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[84160,84360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=104 vec=13 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[84960,85160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=104 vec=13 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[84160,84360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=104 vec=13 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[84960,85160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=104 vec=13 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[84160,84360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=104 vec=13 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[84960,85160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=104 vec=13 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[84160,84360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=104 vec=13 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[84960,85160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=104 vec=13 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[84960,85160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=105 vec=396 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[85760,85960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=105 vec=396 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[84960,85160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=105 vec=396 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[85760,85960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=105 vec=396 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[84960,85160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=105 vec=396 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[85760,85960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=105 vec=396 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[84960,85160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=105 vec=396 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[85760,85960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=105 vec=396 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[84960,85160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=105 vec=396 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[85760,85960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=105 vec=396 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[85760,85960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=106 vec=371 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[86560,86760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=106 vec=371 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[85760,85960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=106 vec=371 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[86560,86760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=106 vec=371 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[85760,85960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=106 vec=371 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[86560,86760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=106 vec=371 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[85760,85960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=106 vec=371 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[86560,86760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=106 vec=371 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[85760,85960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=106 vec=371 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[86560,86760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=106 vec=371 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[86560,86760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=107 vec=294 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[87360,87560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=107 vec=294 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[86560,86760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=107 vec=294 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[87360,87560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=107 vec=294 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[86560,86760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=107 vec=294 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[87360,87560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=107 vec=294 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[86560,86760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=107 vec=294 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[87360,87560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=107 vec=294 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[86560,86760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=107 vec=294 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[87360,87560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=107 vec=294 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[87360,87560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=108 vec=399 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[88160,88360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=108 vec=399 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[87360,87560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=108 vec=399 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[88160,88360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=108 vec=399 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[87360,87560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=108 vec=399 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[88160,88360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=108 vec=399 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[87360,87560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=108 vec=399 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[88160,88360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=108 vec=399 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[87360,87560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=108 vec=399 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[88160,88360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=108 vec=399 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[88160,88360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=109 vec=73 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[88960,89160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=109 vec=73 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[88160,88360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=109 vec=73 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[88960,89160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=109 vec=73 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[88160,88360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=109 vec=73 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[88960,89160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=109 vec=73 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[88160,88360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=109 vec=73 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[88960,89160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=109 vec=73 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[88160,88360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=109 vec=73 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[88960,89160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=109 vec=73 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[88960,89160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=110 vec=386 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[89760,89960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=110 vec=386 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[88960,89160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=110 vec=386 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[89760,89960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=110 vec=386 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[88960,89160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=110 vec=386 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[89760,89960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=110 vec=386 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[88960,89160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=110 vec=386 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[89760,89960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=110 vec=386 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[88960,89160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=110 vec=386 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[89760,89960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=110 vec=386 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[89760,89960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=111 vec=342 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[90560,90760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=111 vec=342 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[89760,89960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=111 vec=342 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[90560,90760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=111 vec=342 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[89760,89960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=111 vec=342 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[90560,90760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=111 vec=342 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[89760,89960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=111 vec=342 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[90560,90760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=111 vec=342 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[89760,89960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=111 vec=342 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[90560,90760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=111 vec=342 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[90560,90760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=112 vec=0 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[91360,91560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=112 vec=0 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[90560,90760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=112 vec=0 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[91360,91560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=112 vec=0 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[90560,90760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=112 vec=0 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[91360,91560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=112 vec=0 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[90560,90760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=112 vec=0 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[91360,91560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=112 vec=0 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[90560,90760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=112 vec=0 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[91360,91560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=112 vec=0 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[91360,91560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=113 vec=304 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[92160,92360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=113 vec=304 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[91360,91560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=113 vec=304 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[92160,92360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=113 vec=304 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[91360,91560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=113 vec=304 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[92160,92360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=113 vec=304 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[91360,91560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=113 vec=304 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[92160,92360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=113 vec=304 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[91360,91560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=113 vec=304 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[92160,92360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=113 vec=304 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[92160,92360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=114 vec=285 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[92960,93160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=114 vec=285 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[92160,92360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=114 vec=285 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[92960,93160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=114 vec=285 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[92160,92360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=114 vec=285 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[92960,93160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=114 vec=285 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[92160,92360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=114 vec=285 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[92960,93160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=114 vec=285 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[92160,92360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=114 vec=285 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[92960,93160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=114 vec=285 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[92960,93160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=115 vec=361 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[93760,93960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=115 vec=361 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[92960,93160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=115 vec=361 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[93760,93960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=115 vec=361 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[92960,93160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=115 vec=361 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[93760,93960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=115 vec=361 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[92960,93160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=115 vec=361 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[93760,93960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=115 vec=361 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[92960,93160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=115 vec=361 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[93760,93960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=115 vec=361 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[93760,93960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=116 vec=336 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[94560,94760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=116 vec=336 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[93760,93960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=116 vec=336 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[94560,94760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=116 vec=336 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[93760,93960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=116 vec=336 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[94560,94760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=116 vec=336 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[93760,93960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=116 vec=336 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[94560,94760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=116 vec=336 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[93760,93960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=116 vec=336 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[94560,94760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=116 vec=336 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[94560,94760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=117 vec=173 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[95360,95560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=117 vec=173 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[94560,94760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=117 vec=173 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[95360,95560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=117 vec=173 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[94560,94760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=117 vec=173 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[95360,95560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=117 vec=173 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[94560,94760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=117 vec=173 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[95360,95560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=117 vec=173 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[94560,94760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=117 vec=173 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[95360,95560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=117 vec=173 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[95360,95560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=118 vec=211 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[96160,96360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=118 vec=211 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[95360,95560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=118 vec=211 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[96160,96360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=118 vec=211 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[95360,95560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=118 vec=211 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[96160,96360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=118 vec=211 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[95360,95560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=118 vec=211 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[96160,96360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=118 vec=211 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[95360,95560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=118 vec=211 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[96160,96360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=118 vec=211 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[96160,96360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=119 vec=250 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[96960,97160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=119 vec=250 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[96160,96360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=119 vec=250 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[96960,97160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=119 vec=250 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[96160,96360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=119 vec=250 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[96960,97160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=119 vec=250 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[96160,96360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=119 vec=250 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[96960,97160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=119 vec=250 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[96160,96360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=119 vec=250 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[96960,97160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=119 vec=250 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[96960,97160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=120 vec=418 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[97760,97960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=120 vec=418 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[96960,97160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=120 vec=418 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[97760,97960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=120 vec=418 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[96960,97160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=120 vec=418 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[97760,97960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=120 vec=418 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[96960,97160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=120 vec=418 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[97760,97960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=120 vec=418 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[96960,97160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=120 vec=418 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[97760,97960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=120 vec=418 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[97760,97960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=121 vec=265 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[98560,98760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=121 vec=265 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[97760,97960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=121 vec=265 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[98560,98760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=121 vec=265 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[97760,97960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=121 vec=265 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[98560,98760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=121 vec=265 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[97760,97960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=121 vec=265 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[98560,98760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=121 vec=265 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[97760,97960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=121 vec=265 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[98560,98760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=121 vec=265 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[98560,98760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=122 vec=434 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[99360,99560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=122 vec=434 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[98560,98760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=122 vec=434 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[99360,99560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=122 vec=434 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[98560,98760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=122 vec=434 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[99360,99560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=122 vec=434 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[98560,98760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=122 vec=434 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[99360,99560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=122 vec=434 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[98560,98760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=122 vec=434 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[99360,99560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=122 vec=434 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[99360,99560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=123 vec=48 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[100160,100360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=123 vec=48 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[99360,99560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=123 vec=48 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[100160,100360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=123 vec=48 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[99360,99560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=123 vec=48 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[100160,100360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=123 vec=48 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[99360,99560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=123 vec=48 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[100160,100360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=123 vec=48 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[99360,99560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=123 vec=48 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[100160,100360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=123 vec=48 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[100160,100360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=124 vec=89 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[100960,101160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=124 vec=89 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[100160,100360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=124 vec=89 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[100960,101160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=124 vec=89 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[100160,100360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=124 vec=89 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[100960,101160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=124 vec=89 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[100160,100360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=124 vec=89 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[100960,101160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=124 vec=89 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[100160,100360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=124 vec=89 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[100960,101160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=124 vec=89 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[100960,101160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=125 vec=501 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[101760,101960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=125 vec=501 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[100960,101160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=125 vec=501 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[101760,101960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=125 vec=501 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[100960,101160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=125 vec=501 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[101760,101960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=125 vec=501 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[100960,101160])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=125 vec=501 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[101760,101960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=125 vec=501 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[100960,101160])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=125 vec=501 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[101760,101960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=125 vec=501 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[101760,101960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=126 vec=47 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[102560,102760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=126 vec=47 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[101760,101960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=126 vec=47 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[102560,102760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=126 vec=47 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[101760,101960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=126 vec=47 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[102560,102760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=126 vec=47 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[101760,101960])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=126 vec=47 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[102560,102760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=126 vec=47 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[101760,101960])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=126 vec=47 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[102560,102760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=126 vec=47 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[102560,102760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=127 vec=354 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[103360,103560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=127 vec=354 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[102560,102760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=127 vec=354 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[103360,103560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=127 vec=354 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[102560,102760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=127 vec=354 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[103360,103560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=127 vec=354 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[102560,102760])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=127 vec=354 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[103360,103560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=127 vec=354 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[102560,102760])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=127 vec=354 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[103360,103560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=127 vec=354 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[103360,103560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=128 vec=489 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[104160,104360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=128 vec=489 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[103360,103560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=128 vec=489 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[104160,104360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=128 vec=489 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[103360,103560])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=128 vec=489 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[104160,104360])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=128 vec=489 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[103360,103560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=128 vec=489 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[104160,104360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=128 vec=489 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[103360,103560])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK func_c2 k=128 vec=489 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[104160,104360])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK func_c2 k=128 vec=489 reg c4 expected=1 measured=$&m"
end
echo "CHKVEC k=128 vec=489 done"
echo "FUNC_RESULT func_c2 checks=$&nchk failures=$&nfail registered_failures=$&nfreg core_window_failures=$&nfcore"

.endc
.end
