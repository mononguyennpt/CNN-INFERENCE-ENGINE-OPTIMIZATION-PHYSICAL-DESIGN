# Archive provenance

This package is a public-facing copy of the completed physical implementation archive, prepared from the existing local project. It does not contain tool databases, licensed process files, the large gate-level netlist, or upstream RTL.

- Original handoff manifest: [historical SHA-256 list](../speed_area_opt_github/INPUTS/syn2pd/docs/ORIGINAL_HANDOFF_MANIFEST.sha256). Its paths refer to the original server handoff; it is **not** a checksum list for this transformed repository.
- Original mapped-netlist SHA-256: `a21448cda4195b46641e2f3ade508d21899200f944f39609eaf9a5c88c776bbd`; verified against the historical manifest on the local source copy.
- The timing report companions ending in `.summary.rpt` are decompressed copies of the corresponding archived `.summary.gz` reports, provided for direct review on GitHub.
- Report values, path names inside the design, and timestamps are retained. Original server project/PDK prefixes and host identifiers are replaced with placeholders in 128 archived reports or generated CTS specification files. Compression and checksums may therefore differ from the original. The historical optimized-database checksum keeps the original digest but uses a relative path.
- Historical synthesis documents describe the state at the pre-PD handoff; later physical implementation results are documented separately. The preserved handoff limitations are not silently rewritten.
- The original physical implementation flow was executed successfully. Stage scripts were recovered from executed commands, with additional commands for reporting and safety. The paths were adapted for this repository; this normalized copy has not been independently re-executed in Cadence Innovus.

Original files remain unchanged in the private project.

## Public-script adjustments

- Replaced original server-specific paths with a script-relative handoff and the `CNN_PDK_ROOT` / `CNN_NETLIST` environment variables.
- Corrected the path to the MMMC configuration and added file-existence checks prior to import.
- Restricted replay to a separate working directory; original stage checkpoints and fresh-session rules remain.
- Added a post-RouteOpt hold report and explicit post-filler timing report prefix and final pin-assignment report.
- Kept the first post-filler checkpoint save and removed the redundant second write of the same filler database. The physical filler, DRC, antenna and connectivity commands remain.
- No changes to core sizing, power grid parameters, library/corner selection, SDC, placement/CTS/routing algorithms, or hold-target settings.
