# Physical implementation flow

The historical implementation was run in Innovus Stylus Common UI (25.12-s079_1) with eight CPU workers. The recovered scripts capture the commands run and add verification/reporting controls. The archived reports remain the evidence of the completed implementation; the portable adaptation has not been replayed.

| Step | Stage script | Input → final checkpoint | Main task |
|---|---|---|---|
| 1 | [Import](../speed_area_opt_github/SCRIPTS/01.%20import.tcl) | Handoff → import.db | Read MMMC, LEF and netlist; initialize design |
| 2 | [Floorplan](../speed_area_opt_github/SCRIPTS/02.%20floorplan.tcl) | import.db → floorplan.db | Core sizing, global PG nets, rings, stripes and special routing |
| 3 | [Placement](../speed_area_opt_github/SCRIPTS/03.%20place.tcl) | floorplan.db → place_initial.db | Timing-driven placement and I/O pin placement |
| 4 | [Post-placement](../speed_area_opt_github/SCRIPTS/04.%20post_place.tcl) | place_initial.db → place.db | Detailed placement, legality, pin and congestion checks |
| 5 | [CTS](../speed_area_opt_github/SCRIPTS/05.%20cts.tcl) | place.db → cts.db | Build clock tree and optimize setup/hold |
| 6 | [Routing](../speed_area_opt_github/SCRIPTS/06.%20route.tcl) | cts.db → route.db | Global/detail route, extraction and first hold repair |
| 7 | [Post-route opt](../speed_area_opt_github/SCRIPTS/07.%20routeopt.tcl) | route.db → post_route_opt.db | Incremental hold repair while preserving setup |
| 8 | [Finish](../speed_area_opt_github/SCRIPTS/09.%20finish.tcl) | post_route_opt.db → filler.db | Filler insertion, checks, final timing and power |

The original script number 09 and historical `route_inital.db` spelling are retained.

## 1. Import and MMMC

The gate-level netlist, SDC, GPDK045 LEF and slow/fast timing libraries are loaded. `VIEW_SETUP` uses the slow library, `VIEW_HOLD` uses the fast library, and both use `RC_NOMINAL` at 25°C with the available RC model. This shared RC corner is an experimental implementation choice rather than a complete sign-off configuration.

## 2. Floorplanning and power delivery

- All-standard-cell floorplan; no hard macro placement.
- Target core dimensions: 2736.6 × 2736.0 µm; nominal 20 µm margins on each side.
- Core site: CoreSite, 0.2 µm site width, 1.71 µm row height.
- Global nets: VDD and VSS.
- Core rings: horizontal Metal9 / vertical Metal8; 6 µm width, 2 µm spacing, 2 µm offset.
- PG stripes: vertical Metal8 and horizontal Metal9; 4 µm width, 2 µm spacing, 40 µm set-to-set pitch and 20 µm start offset.
- Special routing connects standard-cell Metal1 PG pins to the grid.

[Floorplan image](../LAYOUT/01.%20floorplan.png) · [floorplan reports](../speed_area_opt_github/OUTPUTS/reports/01.floorplan/)

## 3. Placement

Timing-driven placement uses `place_opt_design` with automatic signal I/O pin placement, followed by `place_detail`. The final placement report records 1,218,832 placed instances and zero unplaced instances. All 134 signal I/O pins are legal with none unplaced. Pre-CTS placement timing still has 17 setup and 14 hold violating paths, motivating subsequent CTS and optimization.

[Placement image](../LAYOUT/02.%20placement.png) · [legality](../speed_area_opt_github/OUTPUTS/reports/02.place/final_place_legality.rpt) · [pins](../speed_area_opt_github/OUTPUTS/reports/02.place/final_place_pins.rpt) · [setup](../speed_area_opt_github/OUTPUTS/reports/02.place/verify_place_setup.summary.rpt) · [hold](../speed_area_opt_github/OUTPUTS/reports/02.place/verify_place_hold_hold.summary.rpt)

## 4. Clock tree synthesis

CCOpt builds the tree using the configured GPDK045 clock buffers/inverters. Explicit targets are 0.100 ns skew and 0.150 ns transition. Separate post-CTS setup and hold optimization follows. Archived post-CTS setup and hold WNS are +2 ps and +1 ps respectively.

The post-route optimized clock tree contains 3,100 buffers driving 288,309 positive-edge sinks, zero inverters and zero clock gates. Setup-corner skew is 79 ps, within the 100 ps target. The maximum leaf fanout is 100 and maximum non-leaf fanout is 23.

[CTS layout](../LAYOUT/03.%20cts.png) · [clock network](../LAYOUT/04.%20clock-tree.png) · [earlier clock-tree debugger](../LAYOUT/05.%20pre-cts-clock-tree-debugger.png) · [post-route debugger](../LAYOUT/07.%20post-route-clock-tree-debugger.png) · [clock report](../speed_area_opt_github/OUTPUTS/reports/05.post_route_opt/final_opt_clock_tree.rpt)

## 5. Routing and timing closure

The detailed router connects the design. Post-route extraction uses the post-route RC engine, medium effort, OCV timing analysis and CPPR both; the historical route procedure inspects the SI setting. Initial routing produces 9,333 hold-violating paths (−0.302 ns WNS). First hold repair reduces this to 59 paths. Incremental optimization sets a 0.010 ns hold target and disallows setup TNS degradation, closing hold while retaining +0.675 ns setup WNS.

[Routing image](../LAYOUT/06.%20routing.png) · [Timing Closure](TIMING_CLOSURE.md)

## 6. Filler insertion and verification

Two filler passes populate gaps using FILL64 through FILL2, then FILL64 through FILL1 (including FILL1 for smaller gaps). Final timing reports show 59.884% standard-cell density and 99.248% including fillers. Final setup/hold timing remains closed, Innovus reports no internal routing DRC or antenna violations, and regular plus special connectivity report no problems or warnings.

[Final layout](../LAYOUT/08.%20post-route-final-layout.png) · [Final Metrics](FINAL_METRICS.md)
