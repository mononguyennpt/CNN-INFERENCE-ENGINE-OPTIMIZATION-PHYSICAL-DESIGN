
# CNN Inference Engine - Known Limitations

## LIM-001: RTL Functional Verification

Status: OPEN

28 of 31 directed tests passed.

The three failed tests concern signed classification
behavior, arithmetic overflow in classification logic,
and repeated activation data during classification.

The original RTL was intentionally preserved.

## LIM-002: Hierarchical Undriven Pins

Status: ACCEPTED FOR EXPERIMENTAL PD

Total hierarchical undriven pins: 14,064

- BIAS_Bus_packed: 128
- LM_INPUTS_packed: 128
- WEIGHTS_packed: 13,808

All reported hierarchical undriven pins have zero fanout.

No undriven combinational or sequential pins were reported.

The results are consistent with redundant broadcast
connection optimization, but formal equivalence has
not been established.

Recheck connectivity during Innovus Import.

## LIM-003: Unloaded Input Ports

Status: ACCEPTED FOR EXPERIMENTAL PD

Five unloaded input bits remain:

- layer_comp_type[2:0]
- dram_W_valid
- dram_B_valid

These limitations originate from the original RTL.

## LIM-004: Setup Timing Margin

Status: OPEN

The optimized design meets the synthesis setup target
at 140 MHz with reported WNS of 0.0 ps.

There is no demonstrated positive timing headroom
for subsequent physical implementation.

## LIM-005: Hold Timing

Status: OPEN

Fast-corner hold timing has not been verified.

Perform hold analysis using validated MMMC views
during Physical Design.

## LIM-006: Memory Initialization

Status: OPEN

RTL initial blocks used for memory initialization
were ignored during synthesis.

Hardware initialization behavior requires further
verification.

## LIM-007: Formal Equivalence

Status: OPEN

RTL-to-gate-level formal equivalence checking
has not been performed.

Gate-level functional correctness is not established
by structural checks alone.

## LIM-008: Liberty and LEF Warnings

Status: KNOWN PDK LIMITATION

Known message codes include:

- LBR-43
- LBR-516
- LBR-518
- PHYS-279

Liberty cell area values are zero.

Physical cell areas are obtained from the LEF library.
Physical library area reporting was validated.

## LIM-009: MMMC Configuration

Status: PENDING INNOVUS VALIDATION

Proposed setup library: slow.lib
Proposed hold library: fast.lib

The actual timing corner ordering requires validation.

A shared nominal RC corner at 25 degrees Celsius
is proposed because only one RC technology model
was identified.

This is not a complete sign-off corner configuration.

MMMC command compatibility and SDC interpretation
must be checked in Innovus.

## LIM-010: Power Estimation

Status: PRELIMINARY

Power is estimated using pre-layout vectorless analysis.

No workload-specific switching activity, extracted
parasitics or implemented clock tree is included.

## LIM-011: Physical Implementation

Status: NOT STARTED

Floorplan utilization, aspect ratio, power planning,
placement, CTS, routing and physical verification
remain pending.

VDD and VSS are proposed power and ground net names.
Library PG pin compatibility must be verified.

## LIM-012: Synthesis Message Report

Status: KNOWN REPORTING LIMITATION

The archived messages.rpt file is empty.

An empty redirected message report does not establish
that the synthesis run was warning-free.

## LIM-013: Netlist Import Validation

Status: OPEN

The exported gate-level netlist passed preliminary
module structure and file integrity checks.

Independent netlist elaboration and Innovus Import
validation remain pending.

