# Replay and reproducibility

The historical implementation ran successfully in Cadence Innovus 25.12-s079_1, Stylus Common UI. These scripts recover its commands and include additional reporting and replay controls. The portable repository path adaptation has been statically checked, not replayed in Innovus.

## Requirements

- An authorized Cadence Innovus installation and compatible license (version above recommended).
- Authorized GPDK045 distribution containing `LIBS/GPDK045/timing/{slow,fast,typical}.lib`, `LIBS/GPDK045/gsclib045.lef`, and `TECH/{capTable,qrcTechFile,qrc.conf,mapFile}`.
- Original optimized gate-level netlist `cnn_140mhz_mapped.v`; see [netlist file requirements and SHA-256](../speed_area_opt_github/INPUTS/syn2pd/netlist/README.md).
- A separate working directory with sufficient memory and disk for a million-instance design and checkpoint databases.

The source SDC is included. The MMMC uses the same setup/hold libraries, RC corner and constraint mode as the executed flow. Do not substitute unrelated libraries or a different netlist while expecting matching results.

## Linux setup

Clone the repository, then use your own authorized paths:

```bash
REPO="$(pwd -P)"                    # run from repository root
export CNN_PDK_ROOT="/path/to/authorized/GPDK"
export CNN_NETLIST="/path/to/cnn_140mhz_mapped.v"
mkdir -p "$REPO/runs/replay_01"
cd "$REPO/runs/replay_01"
```

If the netlist is installed under the documented handoff directory, `CNN_NETLIST` is optional. `CNN_PDK_ROOT` must be provided. The scripts use paths relative to their own location rather than the original server path.

Launch a **fresh** Innovus Stylus/Common UI session for each stage, keeping the same replay working directory. In the Innovus console, source the stage file using the absolute repository path. For example, from the above shell you can print the command for each stage:

```bash
printf 'source {%s}
' "$REPO/speed_area_opt_github/SCRIPTS/01. import.tcl"
```

Run the printed Tcl command in Innovus, verify results and checkpoint creation, exit the session, and proceed:

| Order | Script | Required checkpoint |
|---|---|---|
| 1 | 01. import.tcl | external mapped netlist |
| 2 | 02. floorplan.tcl | import.db |
| 3 | 03. place.tcl | floorplan.db |
| 4 | 04. post_place.tcl | place_initial.db |
| 5 | 05. cts.tcl | place.db |
| 6 | 06. route.tcl | cts.db |
| 7 | 07. routeopt.tcl | route.db |
| 8 | 09. finish.tcl | post_route_opt.db |

Do not source several implementation stages in the same Innovus session: `pd_begin` deliberately blocks multiple stages and existing output checkpoints. Run generated reports into the separate working directory. Never overwrite the archive below `speed_area_opt_github/OUTPUTS/reports`.

## Review without Cadence

Open the archived stage reports and uncompressed timing summaries. Compare against [Final Metrics](FINAL_METRICS.md), [Timing Closure](TIMING_CLOSURE.md) and [Archive Provenance](ARCHIVE_PROVENANCE.md).

Run `python tools/verify_archive.py` to verify the package checksums and four key timing summaries. See [package validation](VALIDATION.md).

A replay matching these results may depend on the exact tool build, library and netlist bytes, hardware, placement/routing seed and historical interactive decisions. A full end-to-end rerun has not been verified for the normalized copy.
