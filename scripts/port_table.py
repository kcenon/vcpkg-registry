"""Print the README "Available Ports" table from the registry itself.

Reads versions/baseline.json (the version a consumer resolves) and each
ports/<name>/vcpkg.json (description and port-version), checks that the two
agree, and prints a Markdown table. Paste the output into README.md.

Usage: python3 scripts/port_table.py [--check]
"""

import argparse
import json
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
VERSION_KEYS = ("version-semver", "version", "version-string", "version-date")


def main() -> int:
    parser = argparse.ArgumentParser(description="Generate or validate README port table.")
    parser.add_argument(
        "--check",
        action="store_true",
        help="Verify that README.md matches the generated port table.",
    )
    args = parser.parse_args()

    baseline = json.loads((ROOT / "versions" / "baseline.json").read_text(encoding="utf-8"))["default"]
    rows = []
    for name, entry in baseline.items():  # baseline order follows the dependency tiers
        manifest = json.loads((ROOT / "ports" / name / "vcpkg.json").read_text(encoding="utf-8"))
        version = next(manifest[key] for key in VERSION_KEYS if key in manifest)
        port_version = manifest.get("port-version", 0)
        if (version, port_version) != (entry["baseline"], entry["port-version"]):
            print(f"{name}: ports/ has {version}#{port_version} but versions/baseline.json has "
                  f"{entry['baseline']}#{entry['port-version']}", file=sys.stderr)
            return 1
        description = manifest.get("description", "")
        if isinstance(description, list):
            description = " ".join(description)
        rows.append(f"| {name} | {version} | {port_version} | {description.replace('|', '/')} |")
    table = "\n".join([
        "| Package | Version | Port version | Description |",
        "|---------|---------|--------------|-------------|",
        *rows,
    ])
    if args.check:
        readme = (ROOT / "README.md").read_text(encoding="utf-8")
        expected_triples = []
        for name, entry in baseline.items():
            expected_triples.append((name, str(entry["baseline"]), str(entry["port-version"])))
        actual_triples = []
        for line in readme.splitlines():
            if not line.startswith("| kcenon-"):
                continue
            parts = [p.strip() for p in line.strip("|").split("|")]
            if len(parts) >= 3:
                actual_triples.append((parts[0], parts[1], parts[2]))
        if actual_triples != expected_triples:
            print("ERROR: README.md Available Ports versions are out of sync with versions/baseline.json.", file=sys.stderr)
            print(f"Expected: {expected_triples}", file=sys.stderr)
            print(f"Actual:   {actual_triples}", file=sys.stderr)
            return 1
        print("README.md Available Ports versions match versions/baseline.json")
        return 0
    print(table)
    return 0


if __name__ == "__main__":
    sys.exit(main())
