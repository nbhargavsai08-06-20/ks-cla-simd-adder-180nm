"""make_vectors.py - Step 4F (Bhargav 2025102032): write verilog/vectors_512.hex, the same
512-vector order (seed 2025102032) as the NGSPICE functional run, one line per vector:
9-bit input {Cin,B,A} and the 5-bit integer-arithmetic expectation {Cout,Sum}.
Run from 04_spice/cla4:  python3 verilog/make_vectors.py
"""
import sys; sys.path.insert(0, ".")
from gen4f import perm512, expect
with open("verilog/vectors_512.hex", "w") as f:
    for v in perm512():
        e = expect(v); r = e["s0"] | e["s1"] << 1 | e["s2"] << 2 | e["s3"] << 3 | e["c4"] << 4
        f.write(f"{v:03x} {r:02x}\n")
print("wrote verilog/vectors_512.hex")
