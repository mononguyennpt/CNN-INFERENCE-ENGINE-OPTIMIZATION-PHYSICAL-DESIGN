#!/usr/bin/env python3
'''Verify the packaged public snapshot and key timing evidence (Python 3).'''
from pathlib import Path
import hashlib
import sys
import re

root = Path(__file__).resolve().parents[1]
manifest = root / "MANIFEST.sha256"
errors = []
count = 0
for line in manifest.read_text(encoding="utf-8").splitlines():
    expected, name = line.split("  ", 1)
    path = root / name
    if not path.is_file() or hashlib.sha256(path.read_bytes()).hexdigest() != expected:
        errors.append(name)
    count += 1

base = root / "speed_area_opt_github" / "OUTPUTS" / "reports"
checks = {
    "04.route/initial_route_hold_hold.summary.rpt": (-0.302, -504.017, 9333),
    "05.post_route_opt/route_opt_baselibe_hold_hold.summary.rpt": (-0.029, -0.493, 59),
    "06.filler/final_post_filler_hold.summary.rpt": (0.007, 0.0, 0),
    "06.filler/final_post_filler.summary.rpt": (0.675, 0.0, 0),
}
for name, expected in checks.items():
    text = (base / name).read_text(encoding="utf-8")
    match = lambda label: re.search(r"\b" + label + r"\s*:\|\s*([-0-9.]+)", text)
    values = (float(match(r"WNS \(ns\)").group(1)),
              float(match(r"TNS \(ns\)").group(1)),
              int(match("Violating Paths").group(1)))
    if values != expected:
        errors.append(f"Timing mismatch: {name}: {values}")
if errors:
    print("FAIL:", *errors, sep="\n")
    sys.exit(1)
print(f"PASS: {count} archive checksums and {len(checks)} key timing summaries.")
