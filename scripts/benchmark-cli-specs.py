#!/usr/bin/env python3
"""Measure a downloaded Linux CLI: python scripts/benchmark-cli-specs.py /path/to/dotenvx."""
import json
import os
from pathlib import Path
import statistics
import subprocess
import sys
import tempfile
import time

binary = Path(sys.argv[1]).resolve()
with tempfile.TemporaryDirectory(prefix="dotenvx-specs-") as directory:
    work = Path(directory)
    env = {"PATH": "/usr/bin:/bin", "HOME": directory, "DO_NOT_TRACK": "1", "CI": "true"}
    version = subprocess.check_output([str(binary), "--version"], env=env, text=True).strip()
    (work / ".env").write_text("".join(f'SPEC_{i:03d}="' + "x" * 32 + '"\n' for i in range(100)))
    subprocess.run([str(binary), "encrypt", "--format", "3"], cwd=work, env=env,
                   input="", text=True, check=True, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
    assert sum("DOTENV-CIPHERTEXT" in line for line in (work / ".env").read_text().splitlines()) == 100
    baseline = ["/usr/bin/true"]
    encrypted = [str(binary), "run", "--strict", "--log-level", "error", "--", "/usr/bin/true"]

    def measure(command):
        start = time.perf_counter_ns()
        subprocess.run(command, cwd=work, env=env, check=True,
                       stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
        return (time.perf_counter_ns() - start) / 1_000_000

    for _ in range(20):
        measure(baseline)
        measure(encrypted)
    plain, wrapped = [], []
    for index in range(200):
        order = [(baseline, plain), (encrypted, wrapped)]
        if index % 2 == 0:
            order.reverse()
        for command, values in order:
            values.append(measure(command))
    print(json.dumps({
        "release": version, "binary_bytes": binary.stat().st_size,
        "baseline_median_ms": statistics.median(plain),
        "encrypted_run_median_ms": statistics.median(wrapped),
        "added_median_ms": statistics.median(wrapped) - statistics.median(plain),
        "encrypted_run_p95_ms": sorted(wrapped)[189],
        "runs": 200, "warmups": 20, "variables": 100, "value_bytes": 32,
    }, indent=2))
