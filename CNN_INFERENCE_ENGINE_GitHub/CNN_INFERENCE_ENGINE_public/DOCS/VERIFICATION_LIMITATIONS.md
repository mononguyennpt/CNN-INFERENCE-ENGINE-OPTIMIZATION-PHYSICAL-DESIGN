# Verification boundaries

The physical implementation achieved setup and hold timing closure at 140 MHz in the configured Innovus views. Internal routing DRC, antenna and regular/special connectivity checks are clean in the archived reports. This is a **physical design portfolio project**, not a claim of tape-out or production readiness.

## Functional and handoff status

The original upstream RTL was intentionally preserved. Historical handoff verification passed 28 of 31 directed tests; three failed tests concern signed classification behavior, classification arithmetic overflow and repeated activation data during classification. No formal RTL-to-gate equivalence or full gate-level functional sign-off is recorded. Synthesis ignored RTL memory initialization blocks. The handoff also records unloaded input bits and 14,064 hierarchical undriven (zero-fanout) pins. No internal undriven sequential or combinational pins were reported at synthesis.

These facts come from [historical known limitations](../speed_area_opt_github/INPUTS/syn2pd/docs/KNOWN_LIMITATIONS.md). They are not remedied by clean physical connectivity alone.

## Timing and CTS

- Two timing views use slow and fast libraries with a shared nominal RC model. Full multi-PVT, multi-RC sign-off coverage is not established.
- Final hold margin is +7 ps; this is a small positive margin, not a large robustness guardband.
- Post-route optimized CTS report shows 97 clock pins exceeding its explicit 150 ps target, with the reported excess rounding to 0.000 ns in its table. This differs from final timing electrical DRV checks, which report zero.
- Clock skew achieves the explicit 100 ps setup target (79 ps observed).
- Interface constraints are modeled assumptions; system-level timing validation is not established.

## Physical and power limitations

- Internal Innovus DRC, antenna and connectivity checks do not establish independent foundry DRC/LVS, electrical rule sign-off, density/fill sign-off, IR-drop, electromigration or thermal sign-off.
- No independent sign-off STA report or final GDSII verification is supplied.
- Power is a vectorless post-route estimate. There is no VCD/SAIF workload activity; reported dynamic power depends on the tool's activity assumptions.
- The power tool's instance statistic excludes fillers. Exact final physical instance count is not independently verified in the supplied archive.
- Placement pin report proves legal assignment at placement; the finish Tcl invokes a final pin check, but a separately archived final pin file was not provided.

## Reproducibility and publication

The underlying physical design flow was executed and the Tcl recovered from executed commands, with additional commands for report generation and safe replay. The normalized public paths and additional reporting commands have not been independently rerun through Cadence. The public archive omits the gate-level netlist, tool databases, upstream RTL and licensed technology files. Review redistribution rights for design-specific reports and screenshots before public push.
