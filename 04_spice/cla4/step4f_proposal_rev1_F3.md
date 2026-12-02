# Step 4F proposal, revision 1: corrected F3 (load placement) and the sections that depend on it

**Bhargav Sai N, 2025102032.**

This is a **new file**. The original proposal `04_spice/docs/step4f_cla_proposal.md` is now an existing file, so it stays unchanged (read-only rule). **Where this file and the original differ, this file wins.** Everything else in the original (F1, F2, F4–F8, Sections 1–5 and 6–12) stands as approved.

## 1. F3 as approved (replaces original §11 F3 and §4.3 rows 4–5)

| Node | Connected to | Load (λ of gate width) | Role |
|---|---|---|---|
| Core outputs s0..s3 | **only** the D pin of output registers R_S0..R_S3 | TSPC D = MP1A 40 + MN1 10 = **50** | intrinsic register input; no extra load |
| Core output c4 | **only** the D pin of R_COUT | **50** | as above |
| Registered Sum Q0..Q3 | **one** handout inverter, Wp/Wn = 20λ/10λ, L = 2λ, on VDDL | **30** | **handout load** (Part I intro) |
| Registered Cout Q | **one** unit inverter 20λ/10λ on VDDL | **30** | **measurement load only (FO1)**. The handout specifies no Cout load; this one is a documented assumption, not a handout requirement [Assump]. |
| Input-register Q (A, B, Cin) | the real core inputs only | 100 / 190 (original §4.5) | real load; no extra inverter |

**Wiring:** this is pre-layout, so the wiring capacitance is **zero** at every node. The output-register D pins therefore see only the intrinsic TSPC D gate capacitance plus the drain capacitance of the driving gate (with `ldiff = 0`, gate overlap only). That is the "intended intrinsic load". Real wiring comes only with MAGIC extraction (not in this step).

**No double counting:**
- The handout inverter on each Sum Q has the same size as the Step 4E FO1 inverter (10/20λ). So each Sum Q carries **exactly one** inverter. It is the handout load, and it is also the FO1 condition under which Step 4E measured tCQ. No second FO1 inverter is added.
- Cout Q carries one inverter of the same size, labelled as an FO1 measurement load.
- The outputs of all five load inverters are left unloaded, as in Steps 4A–4E.

## 2. Revised load table rows (replace original §4.5 rows "s0..s3 (core)" and "c4 (core)")

| Node | Drives | Load (λ) |
|---|---|---|
| s0..s3 (core) | R_S D | **50** |
| c4 (core) | R_COUT D | **50** |
| Sum Q0..Q3 (registered) | handout INV | **30** |
| Cout Q (registered) | FO1 INV [Assump] | **30** |

## 3. Revised timing methodology (replaces the affected parts of original §6.B, §7.1, §9 T3/T4)

- **t_pd (handout I.9):** from the 50 % crossing of the launching register Q (C0 = Cin register Q for the handout vector) to the 50 % crossing of each changing **core output** (s0..s3, c4) at the output-register D pins. Those nodes now carry only the 50λ register input.
- **Registered output, reported separately:** CLK 50 % → registered Sum Q 50 % (with the handout load) and → Cout Q 50 % (with the FO1 load). This is the output-register tCQ, directly comparable with Step 4E FO1 (56.93 / 105.95 ps [Prev-Sim]).
- **Also reported:** CLK (launch edge) → registered output after the next edge is **not** a meaningful single delay (it spans a cycle). Instead the report gives the chain CLK → launch Q → core output → (capture edge) → registered Q, piece by piece.
- Conventional limit T_c ≥ t_pcq + t_pd + t_setup and the handout f_max are unchanged in form. Both use the t_pd defined above.

## 4. Transistor count (replaces original §3 table caption)

**[Derived, pre-layout] cla4_reg = 300 transistors**: core 146 + 14 × 11 = 154. **This excludes the 5 external load inverters (10 transistors) on VDDL**, which are testbench loads, not part of the adder.

## 5. Verification list requested with the approval

1. Output-register D pins see only the TSPC D input (and zero wiring, pre-layout): checked by a netlist connectivity script (`check_netlist.py`) that lists every device gate on each core output node.
2. Registered Sum Q drives exactly one 20λ/10λ inverter: same script.
3. Cout load: one FO1 inverter, documented above and in the report.
4. Transistor count: counted by the same script from the flattened netlist, excluding the VDDL loads.
5. Library copies: textual comparison and FO1 regression (`check_lib.py`, `regress/`).
