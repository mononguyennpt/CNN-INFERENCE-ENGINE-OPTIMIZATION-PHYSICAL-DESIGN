# CNN Inference Engine | Physical Design

**140 MHz | GPDK045 (45 nm) | Cadence Innovus**

A large-scale, standard-cell ASIC physical implementation of a CNN inference engine, from a technology-mapped synthesis handoff through floorplanning, power planning, placement, clock tree synthesis, routing, timing closure and filler insertion.

**Author:** Nguyen Phu Trong

<p align="center">
  <img src="CNN_INFERENCE_ENGINE_GitHub/CNN_INFERENCE_ENGINE_public/LAYOUT/08.%20post-route-final-layout.png" alt="Final routed layout in Cadence Innovus" width="620">
</p>

*Final routed layout of the implemented design.*

## Results

| Metric | Final result |
|---|---:|
| Target clock frequency | 140 MHz |
| Clock period | 7.143 ns |
| Core size / area | 2736.6 &times; 2736.0 &micro;m / 7.487 mm&sup2; |
| Instances (excluding fillers) | 1,221,813 |
| Sequential cells | 288,309 |
| Signal I/O pins | 134 |
| Clock buffers | 3,100 |
| Clock skew (setup / hold corner) | 79 / 64 ps |
| Setup WNS / TNS | +0.675 ns / 0 ns |
| Hold WNS / TNS | +0.007 ns / 0 ns |
| Setup / hold violating paths | 0 / 0 |
| Electrical DRVs (timing report) | 0 |
| Cell density (excluding / including fillers) | 59.884% / 99.248% |
| Estimated post-route power | 672.708 mW |
| Innovus internal routing DRC / antenna | 0 / 0 |
| Signal and PG connectivity | PASS |

The physical implementation meets setup and hold timing at 140 MHz in the configured analysis views. These are **implementation-level results, not full foundry sign-off**. The 0.150 ns CTS slew target has 97 reported clock-pin target exceptions with very small reported excess; see [verification limitations](CNN_INFERENCE_ENGINE_GitHub/CNN_INFERENCE_ENGINE_public/DOCS/VERIFICATION_LIMITATIONS.md).

## Timing closure

Detailed routing introduced **9,333 hold-violating paths**. Two hold-optimization passes resolved these without degrading the reported setup WNS of +0.675 ns. Final post-filler timing confirms closure.

| Hold metric | Initial route | RouteOpt baseline | Final post-filler |
|---|---:|---:|---:|
| WNS | -0.302 ns | -0.029 ns | **+0.007 ns** |
| TNS | -504.017 ns | -0.493 ns | **0 ns** |
| Violating paths | 9,333 | 59 | **0** |

Evidence: [initial route hold](CNN_INFERENCE_ENGINE_GitHub/CNN_INFERENCE_ENGINE_public/speed_area_opt_github/OUTPUTS/reports/04.route/initial_route_hold_hold.summary.rpt) | [RouteOpt baseline](CNN_INFERENCE_ENGINE_GitHub/CNN_INFERENCE_ENGINE_public/speed_area_opt_github/OUTPUTS/reports/05.post_route_opt/route_opt_baselibe_hold_hold.summary.rpt) | [final hold](CNN_INFERENCE_ENGINE_GitHub/CNN_INFERENCE_ENGINE_public/speed_area_opt_github/OUTPUTS/reports/06.filler/final_post_filler_hold.summary.rpt) | [final setup](CNN_INFERENCE_ENGINE_GitHub/CNN_INFERENCE_ENGINE_public/speed_area_opt_github/OUTPUTS/reports/06.filler/final_post_filler.summary.rpt)

## Physical implementation flow

```mermaid
%%{init: {"flowchart": {"wrappingWidth": 280, "padding": 25, "nodeSpacing": 50, "rankSpacing": 35}}}%%
flowchart TD
    A["Mapped Netlist + SDC"]
    B["Import and Floorplanning"]
    C["Power Planning"]
    D["Placement and Legalization"]
    E["CTS and Post-CTS Optimization"]
    F["Global and Detailed Routing"]
    G["Post-Route Hold Optimization"]
    H["Filler Insertion and Verification"]

    A --> B --> C --> D --> E --> F --> G --> H
```


| Floorplan and power grid | Placement | Clock network |
|:---:|:---:|:---:|
| <img src="CNN_INFERENCE_ENGINE_GitHub/CNN_INFERENCE_ENGINE_public/LAYOUT/01.%20floorplan.png" alt="Floorplan and power grid" width="240"> | <img src="CNN_INFERENCE_ENGINE_GitHub/CNN_INFERENCE_ENGINE_public/LAYOUT/02.%20placement.png" alt="Placed standard cells" width="240"> | <img src="CNN_INFERENCE_ENGINE_GitHub/CNN_INFERENCE_ENGINE_public/LAYOUT/04.%20clock-tree.png" alt="Physical clock network view" width="240"> |

| Routed detail | High-density routing detail |
|:---:|:---:|
| <img src="CNN_INFERENCE_ENGINE_GitHub/CNN_INFERENCE_ENGINE_public/LAYOUT/09.%20post-route-zoom.png" alt="Routed layout close-up" width="360"> | <img src="CNN_INFERENCE_ENGINE_GitHub/CNN_INFERENCE_ENGINE_public/LAYOUT/10.%20highest-density-zoom.png" alt="High-density routing close-up" width="360"> |

See [Implementation Flow](CNN_INFERENCE_ENGINE_GitHub/CNN_INFERENCE_ENGINE_public/DOCS/IMPLEMENTATION_FLOW.md) for stage decisions, checkpoints and report links.

## Design and implementation environment

- **Top:** `CNN_Inference_Engine`
- **Technology:** GPDK045, 45 nm, standard cells; no hard macros
- **Tools:** Cadence Genus 25.12-s067_1 (synthesis handoff), Innovus 25.12-s079_1 (physical implementation)
- **Architecture:** 864 processing elements (9 &times; 96), 16-bit datapath, 9 line memories, one primary clock domain
- **MMMC:** slow-library setup / fast-library hold, shared nominal RC corner
- **Scope:** emphasis on netlist-to-layout implementation and physical timing closure; original RTL is not claimed as original work here.

## Repository guide

| Location | Contents |
|---|---|
| [SCRIPTS](CNN_INFERENCE_ENGINE_GitHub/CNN_INFERENCE_ENGINE_public/speed_area_opt_github/SCRIPTS/) | Recovered Tcl implementation stages and portable setup |
| [INPUTS/syn2pd](CNN_INFERENCE_ENGINE_GitHub/CNN_INFERENCE_ENGINE_public/speed_area_opt_github/INPUTS/syn2pd/) | SDC, MMMC, synthesis handoff configuration and reports |
| [OUTPUTS/reports](CNN_INFERENCE_ENGINE_GitHub/CNN_INFERENCE_ENGINE_public/speed_area_opt_github/OUTPUTS/reports/) | Archived reports by implementation stage |
| [LAYOUT](CNN_INFERENCE_ENGINE_GitHub/CNN_INFERENCE_ENGINE_public/LAYOUT/) | Innovus screenshots of the completed flow |
| [DOCS](CNN_INFERENCE_ENGINE_GitHub/CNN_INFERENCE_ENGINE_public/DOCS/) | Engineering notes and verification boundaries |

### Start here

- [Design overview](CNN_INFERENCE_ENGINE_GitHub/CNN_INFERENCE_ENGINE_public/DOCS/DESIGN_OVERVIEW.md)
- [Implementation flow](CNN_INFERENCE_ENGINE_GitHub/CNN_INFERENCE_ENGINE_public/DOCS/IMPLEMENTATION_FLOW.md)
- [Final metrics and source reports](CNN_INFERENCE_ENGINE_GitHub/CNN_INFERENCE_ENGINE_public/DOCS/FINAL_METRICS.md)
- [Timing closure analysis](CNN_INFERENCE_ENGINE_GitHub/CNN_INFERENCE_ENGINE_public/DOCS/TIMING_CLOSURE.md)
- [Reproducibility and setup](CNN_INFERENCE_ENGINE_GitHub/CNN_INFERENCE_ENGINE_public/DOCS/REPRODUCIBILITY.md)
- [Verification limitations](CNN_INFERENCE_ENGINE_GitHub/CNN_INFERENCE_ENGINE_public/DOCS/VERIFICATION_LIMITATIONS.md)
- [Archive provenance](CNN_INFERENCE_ENGINE_GitHub/CNN_INFERENCE_ENGINE_public/DOCS/ARCHIVE_PROVENANCE.md)
- [Package validation](CNN_INFERENCE_ENGINE_GitHub/CNN_INFERENCE_ENGINE_public/DOCS/VALIDATION.md)

The original physical flow was executed and the Tcl was reconstructed from the executed commands, with additional commands for reporting and replay safety. This package normalizes the filesystem paths; that portable version has not been independently rerun in Innovus.

The repository excludes licensed PDK assets, tool databases, upstream RTL pending redistribution clearance, and the 199.17 MiB gate-level netlist. It is a reviewable engineering portfolio; a full replay requires authorized local inputs and the Cadence environment.
