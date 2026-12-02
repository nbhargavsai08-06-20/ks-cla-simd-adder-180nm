# Part III board photos [Meas], Dec 2 2026 (Bhargav Sai N, 2025102032)

These photos come from Bhargav's PDF `PDF_Gallery_20261202_184706.pdf` (27 pages). Each one is cropped to the monitor or the board only, and the two portrait board photos are rotated upright. Page 14 (the friend photo used as a separator) is left out. Contact sheet: `00_contact_sheet.jpg`.

## Part I: 4-bit KS CLA (`fpga_cla4_hdmi_top`), PDF pages 1-13
| File | PDF page | What it shows |
|---|---|---|
| c0a_monitor_manual_0p0 | 1 | manual, all switches down: 0 + 0 + 0 = 00 |
| c0b_board_manual_4p4 / c0b_monitor_manual_4p4 | 2 / 3 | manual 4 + 4 = 08; 7-seg `4 4 | 0 8` |
| c1_board_manual_8p8 / c1_monitor_manual_8p8 | 4 / 5 | **C1** 8 + 8 = 0x10 (16); 7-seg `8 8 | 1 0`, so the left/right swap fix is confirmed |
| c2a_board_manual_FplusO / c2a_monitor_manual_FplusO | 6 / 7 | F + 0 + 0 = 0F; 7-seg `F 0 | 0 F` |
| c2_board_manual_F0_cin1 / c2_monitor_manual_F0_cin1 | 8 / 9 | **C2** BTN0 held: F + 0 + 1 = 10, carry through all 4 bits; 7-seg `F 0 | 1 0` |
| c3_monitor_directed_still / c3_board_directed_fast | 10 / 11 | **C3** directed loop at 1 MHz, still picture, OK; the 7-seg digits change 10^6 times/s so every segment looks lit (`8`) |
| c4_monitor_rolling_1, _2 | 12, 13 | **C4** slow, rolling view: 3 + 3 = 06 and 6 + 9 + 1 = 10, OK |
| (none) | – | C5 CLA4 exhaustive was not photographed (optional; the sim covers all 512) |

## Part II: SIMD 8-bit adder (`fpga_simd_hdmi_top`), PDF pages 15-27
| File | PDF page | What it shows |
|---|---|---|
| s1_board_manual_8bit_FFp01 / s1_monitor_manual_8bit_FFp01 | 15 / 16 | **S1** SIMD = 0: FF + 01 = 100 (256); 7-seg `FF 01 | 1 1 00` |
| s2_board_manual_simd_FFp01 / s2_monitor_manual_simd_FFp01 | 17 / 18 | **S2** SIMD = 1: lanes F + 1 = 10 and F + 0 = 0F; 7-seg `FF 01 | 0 1 F0` (Cout 0, cout0 1) |
| s3_monitor_directed_still | 19 | **S3** directed loop, still, SIMD lane 5 + A + 1 = 10 / A + 5 + 0 = 0F, OK |
| s4_monitor_rolling_1, _2, _3 | 20, 21, 22 | **S4** rolling view: F + F + 1 = 1F / F + F = 1E (SIMD), 00 + 00 = 000, 0F + 01 = 010 (8-bit), OK |
| s5_monitor_exhaustive_1.._4 | 23-26 | **S5** exhaustive counter, A counting up, OK throughout. The bottom text looks doubled because it changes on every frame and the camera exposure caught two frames. |
| s5_board_exhaustive_fast | 27 | **S5** board during exhaustive (all digits change too fast to read), LD15 ERR off |

**Result [Meas].** Every on-screen and 7-seg value matches hand calculation, and the checker showed **OK** in every photo, in every mode.
