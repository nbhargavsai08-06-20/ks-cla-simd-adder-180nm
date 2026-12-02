// ============================================================================
// carry_gate.v  --  SIMD carry-gating cell between CLA0 and CLA1 (Part II)
// Project : VLSI Design Course Project, Part II (SIMD-reconfigurable 8-bit adder)
// Author  : Bhargav Sai N, 2025102032
//
//   CLA0 (bits 3:0) --cout0--> [ carry_gate ] --cin1--> CLA1 (bits 7:4)
//                                   ^
//                               simd_mode
//
// simd_mode = 0 : 8-bit mode       -> cin1 = cout0 (carry crosses the lane boundary)
// simd_mode = 1 : dual 4-bit mode  -> cin1 = 0     (carry blocked; lanes independent)
//
// Equation (frozen, docs/step2_architecture_review.md section 5):
//     cin1 = cout0 & ~simd_mode
//
// Style: positive-logic dataflow, purely combinational. No clock/registers.
// Transistor level (approved G-B dual-rail carry-in, review section 3) is
// DIFFERENT in form but identical in Boolean function:
//     cin1_b = NAND2(cout0, simd_mode_b)   (simd_mode_b = INV(simd_mode), static)
//     cin1   = INV(cin1_b)
// Both rails feed CLA1, whose tree needs Cin in both polarities.
// ============================================================================
`timescale 1ns/1ps
`default_nettype none

module carry_gate (
    input  wire cout0,       // carry-out of the lower 4-bit CLA (CLA0)
    input  wire simd_mode,   // 0 = 8-bit mode, 1 = two independent 4-bit lanes
    output wire cin1         // carry-in of the upper 4-bit CLA (CLA1)
);

    assign cin1 = cout0 & ~simd_mode;   // pass the carry only in 8-bit mode

endmodule

`default_nettype wire
