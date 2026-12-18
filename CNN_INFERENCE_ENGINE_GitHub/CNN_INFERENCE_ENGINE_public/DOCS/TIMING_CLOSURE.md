# Timing closure analysis

**Goal:** achieve 140 MHz setup and hold closure in the configured setup and hold views without degrading the achieved setup timing during hold repair.

## Stage-by-stage progression

All values below are from archived timing summaries for the "all" path group, in ns unless otherwise specified.

| Stage | Setup WNS | Setup TNS | Setup paths | Hold WNS | Hold TNS | Hold paths |
|---|---:|---:|---:|---:|---:|---:|
| Pre-placement | +1.983 | 0 | 0 | −0.030 | −0.324 | 15 |
| Final placement | −0.007 | −0.031 | 17 | −0.013 | −0.122 | 14 |
| Post-CTS optimization | +0.002 | 0 | 0 | +0.001 | 0 | 0 |
| Initial post-route | +0.675 | 0 | 0 | −0.302 | −504.017 | 9,333 |
| RouteOpt baseline | — | — | — | −0.029 | −0.493 | 59 |
| Post-filler | +0.675 | 0 | 0 | +0.007 | 0 | 0 |

Post-route optimized setup WNS is independently reported as +0.675 ns. The RouteOpt baseline row intentionally does not pair a setup result with the pre-repair hold report.

## Hold repair

```mermaid
flowchart LR
  A["Initial route: 9,333 paths<br/>WNS −302 ps"] --> B["First repair: 59 paths<br/>WNS −29 ps"]
  B --> C["Incremental repair and final verification: 0 paths<br/>WNS +7 ps"]
```

Initial post-route violations appear in the default group; register-to-register hold timing was already positive (+29 ps). This directs attention to non-reg2reg paths in the default group rather than assuming the entire clock tree is deficient.

The routing-stage `opt_design -post_route -hold` first reduces violations. The RouteOpt stage uses:

```tcl
set_db opt_hold_target_slack 0.01
set_db opt_fix_hold_allow_setup_tns_degradation false
opt_design -post_route -hold
```

The final report records zero setup and hold violations; the final +7 ps all-path hold margin is positive but below the 10 ps optimization target. It should not be presented as a large guardband. The final reg2reg hold WNS is +29 ps, and reg2reg setup WNS is +675 ps.

The recorded setup WNS remains +675 ps from initial route to post-route optimization and post-filler. This demonstrates closure without degradation of that reported setup statistic; it does not mean every setup path is identical.

## Evidence

| Analysis | Archived report |
|---|---|
| Pre-place setup | [summary](../speed_area_opt_github/OUTPUTS/reports/02.place/pre_place_setup.summary.rpt) |
| Pre-place hold | [summary](../speed_area_opt_github/OUTPUTS/reports/02.place/pre_place_hold_hold.summary.rpt) |
| Placement setup | [summary](../speed_area_opt_github/OUTPUTS/reports/02.place/verify_place_setup.summary.rpt) |
| Placement hold | [summary](../speed_area_opt_github/OUTPUTS/reports/02.place/verify_place_hold_hold.summary.rpt) |
| Post-CTS setup | [summary](../speed_area_opt_github/OUTPUTS/reports/03.cts/postcts_hold.summary.rpt) |
| Post-CTS hold | [summary](../speed_area_opt_github/OUTPUTS/reports/03.cts/postcts_hold_hold.summary.rpt) |
| Initial post-route setup | [summary](../speed_area_opt_github/OUTPUTS/reports/04.route/initial_route_setup.summary.rpt) |
| Initial post-route hold | [summary](../speed_area_opt_github/OUTPUTS/reports/04.route/initial_route_hold_hold.summary.rpt) |
| Before second repair | [summary](../speed_area_opt_github/OUTPUTS/reports/05.post_route_opt/route_opt_baselibe_hold_hold.summary.rpt) |
| Optimized post-route setup | [summary](../speed_area_opt_github/OUTPUTS/reports/05.post_route_opt/final_opt_setup.summary.rpt) |
| Final post-filler setup | [summary](../speed_area_opt_github/OUTPUTS/reports/06.filler/final_post_filler.summary.rpt) |
| Final post-filler hold | [summary](../speed_area_opt_github/OUTPUTS/reports/06.filler/final_post_filler_hold.summary.rpt) |

Timing closure is established for the recorded analysis views, not every process, voltage, temperature or RC sign-off scenario.
