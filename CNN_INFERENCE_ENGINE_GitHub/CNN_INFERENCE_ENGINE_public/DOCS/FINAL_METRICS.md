# Final implementation metrics

## Physical scale

| Metric | Value | Evidence |
|---|---:|---|
| Core target dimensions | 2736.6 × 2736.0 µm | [floorplan Tcl](../speed_area_opt_github/SCRIPTS/02.%20floorplan.tcl) |
| Core area | 7.487337 mm² | [placement legality](../speed_area_opt_github/OUTPUTS/reports/02.place/final_place_legality.rpt) |
| Hard macros | 0 | [final power group summary](../speed_area_opt_github/OUTPUTS/reports/06.filler/final_power.rpt) and floorplan |
| Instances excluding fillers | 1,221,813 | [final power statistics](../speed_area_opt_github/OUTPUTS/reports/06.filler/final_power.rpt) |
| Sequential clock sinks | 288,309 | [clock tree](../speed_area_opt_github/OUTPUTS/reports/05.post_route_opt/final_opt_clock_tree.rpt) |
| Signal pins | 134, all legal at placement | [pin report](../speed_area_opt_github/OUTPUTS/reports/02.place/final_place_pins.rpt) |
| Standard-cell density | 59.884% | [final timing](../speed_area_opt_github/OUTPUTS/reports/06.filler/final_post_filler.summary.rpt) |
| Density with fillers | 99.248% | [final timing](../speed_area_opt_github/OUTPUTS/reports/06.filler/final_post_filler.summary.rpt) |

The physical instance count in the power report excludes fillers (its filler/decap count is reported as zero); it must not be interpreted as the full post-filler database count. The final post-filler total instance count is not independently recorded in the supplied archived reports.

## Timing

| Metric | Setup | Hold |
|---|---:|---:|
| WNS, all paths | +0.675 ns | +0.007 ns |
| TNS | 0 ns | 0 ns |
| Violating paths | 0 | 0 |
| Reg2reg WNS | +0.675 ns | +0.029 ns |
| Max cap / transition / fanout / length DRVs | 0 / 0 / 0 / 0 | 0 / 0 / 0 / 0 |

Sources: [setup](../speed_area_opt_github/OUTPUTS/reports/06.filler/final_post_filler.summary.rpt) and [hold](../speed_area_opt_github/OUTPUTS/reports/06.filler/final_post_filler_hold.summary.rpt).

## Clock network (post-route optimization)

| Metric | Value |
|---|---:|
| Clock roots | 1 |
| Buffers / inverters / clock gates | 3,100 / 0 / 0 |
| Positive-edge sinks | 288,309 |
| Maximum non-leaf / leaf fanout | 23 / 100 |
| Clock-wire length | 1,187,981.555 µm |
| Clock cell area | 17,796.996 µm² |
| Total gate + wire capacitance | 274.198 pF |
| Setup corner skew | 79 ps (100 ps target) |
| Hold corner skew | 64 ps |
| Setup insertion delay (min / avg / max) | 0.747 / 0.792 / 0.826 ns |
| Hold insertion delay (min / avg / max) | 0.308 / 0.344 / 0.371 ns |
| CTS pin slew target exceptions | 97 (150 ps target; reported excess rounds to 0.000 ns in table) |

Buffer population: 2,023 CLKBUFX12, 1,028 CLKBUFX16, 46 CLKBUFX20, 2 CLKBUFX8 and 1 CLKBUFX4.

Sources: [clock tree report](../speed_area_opt_github/OUTPUTS/reports/05.post_route_opt/final_opt_clock_tree.rpt), [skew groups](../speed_area_opt_github/OUTPUTS/reports/05.post_route_opt/final_opt_skew_groups.rpt). CTS-target exceptions are distinct from timing-design electrical DRVs.

## Power

Final average power estimate, `VIEW_SETUP` (slow library), 1.08 V, no activity file, default sequential and primary input activity of 0.2.

| Component | Power (mW) | Share |
|---|---:|---:|
| Internal | 496.611 | 73.8226% |
| Switching | 175.943 | 26.1545% |
| Leakage | 0.154 | 0.0229% |
| **Total** | **672.708** | **100%** |

| Group | Power (mW) | Share |
|---|---:|---:|
| Sequential | 393.6 | 58.52% |
| Combinational | 223.1 | 33.16% |
| Clock combinational | 55.97 | 8.321% |
| Clock sequential, macros, I/O | 0 | 0% |

Group totals use the rounded values from the report. This is a post-route vectorless estimate, not silicon measurement or workload-specific power analysis. It should not be compared quantitatively with pre-layout synthesis power as though the two were identical analysis conditions.

Source: [final power](../speed_area_opt_github/OUTPUTS/reports/06.filler/final_power.rpt).

## Physical verification

| Check | Recorded result | Evidence |
|---|---|---|
| Innovus internal routing DRC | No violations | [DRC](../speed_area_opt_github/OUTPUTS/reports/06.filler/final_routing_drc.rpt) |
| Antenna | No violations | [antenna](../speed_area_opt_github/OUTPUTS/reports/06.filler/final_antenna.rpt) |
| Regular connectivity | No problems or warnings | [signal connectivity](../speed_area_opt_github/OUTPUTS/reports/06.filler/final_signal_connectivity.rpt) |
| Special VDD/VSS connectivity | No problems or warnings | [PG connectivity](../speed_area_opt_github/OUTPUTS/reports/06.filler/final_pg_connectivity.rpt) |
| I/O pin legality (placement) | 134 legal; 0 illegal, 0 unplaced | [pin assignment](../speed_area_opt_github/OUTPUTS/reports/02.place/final_place_pins.rpt) |

The DRC and connectivity evidence was generated in the filler stage, and the post-filler timing/antenna evidence was archived from final verification. This is not a substitute for independent foundry sign-off.
