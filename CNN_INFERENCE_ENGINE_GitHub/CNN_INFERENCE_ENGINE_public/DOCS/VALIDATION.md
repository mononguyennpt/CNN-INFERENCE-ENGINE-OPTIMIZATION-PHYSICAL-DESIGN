# Public archive validation

The source artifacts were inspected and a separate public snapshot was prepared. The following are **package-level** checks, not a new physical design run:

- The private mapped netlist SHA-256 matches the original handoff manifest. The SDC SHA-256 also matches and its bytes are unchanged.
- All local Markdown links and referenced layout images were checked.
- The 14 uncompressed timing-summary companions match their compressed archived copies.
- Original server project/PDK path prefixes and identifiable host names were scrubbed from the text reports; values and dates remain unchanged.
- Tcl command-text completeness was checked with Tcl. The portable configuration/setup and MMMC command structure were dry-run on a temporary copy; Innovus-specific MMMC commands and directory creation were stubbed to avoid performing actual tool or filesystem steps. This is not validation of Innovus command compatibility or sign-off.
- The public archive excludes the gate-level netlist, upstream RTL, PDK files, checkpoint databases and credentials.

To verify package integrity and the four principal timing summary values after extraction:

```bash
python tools/verify_archive.py
```

The historical handoff manifest has a different scope and is retained only as provenance. The root `MANIFEST.sha256` applies to the normalized public snapshot.
