# vcpkg-registry

## Overview

Public rolling vcpkg custom Git registry (`BSD-3-Clause`) publishing the **Core 8** C++20
libraries of the 14-repository kcenon ecosystem with automated structural validation and
21-job cross-platform end-to-end consumer verification.

## Repository Structure

```
ports/kcenon-*/           - Port definitions (portfile.cmake, vcpkg.json, usage, patches)
versions/
  baseline.json           - Authoritative baseline version#port-version map
  k-/kcenon-*.json        - Per-port version history indexed by git-tree SHA
tests/
  e2e/kcenon-*/           - Minimal consumer CMakeLists.txt + main.cpp per port
  triplets/               - Custom x64-windows-asan.cmake triplet for Windows Thread ASan
scripts/
  port_table.py           - Generates & checks README Available Ports against baseline.json
  create_e2e_consumer.py  - Builds isolated manifest consumer against a registry commit
  verify_thread_package.py- Verifies Thread compile_commands.json ABI & pkg-config parity
  readme_lint.py          - Offline landing-page lint enforcing docs/README_POLICY.md
  tests/test_readme_lint.py
docs/
  README.md               - SSOT documentation index (VCP-*)
  ECOSYSTEM.md            - 14-repository catalog & Core 8 baseline matrix
  PUBLISHING_TO_OFFICIAL_REGISTRY.md - Guide for submitting ports to microsoft/vcpkg
  README_POLICY.md        - README landing-page rules and evidence constraints
  assets/diagrams/        - Light/dark declarative SVGs (ecosystem-self, workflows, DAGs)
.github/workflows/
  validate-registry.yml   - Port structure, JSON validity, git-tree SHAs, port_table check
  validate-e2e.yml        - 21-job E2E matrix (Ubuntu 24.04, macOS, Windows; no binary cache)
  doc-audit.yml           - Reusable documentation audit, diagram lint, and README policy check
```

## Published Core 8 Ports (`versions/baseline.json`)

| Tier | Package | Baseline | Source Repository |
|------|---------|----------|-------------------|
| 0 | `kcenon-common-system` | `0.2.0#3` | `kcenon/common_system` |
| 1 | `kcenon-thread-system` | `0.3.2#3` | `kcenon/thread_system` |
| 1 | `kcenon-container-system` | `1.0.0#2` | `kcenon/container_system` |
| 2 | `kcenon-logger-system` | `0.1.3#11` | `kcenon/logger_system` |
| 3 | `kcenon-monitoring-system` | `0.1.0#8` | `kcenon/monitoring_system` |
| 3 | `kcenon-database-system` | `0.1.1#4` | `kcenon/database_system` |
| 4 | `kcenon-network-system` | `0.1.1#10` | `kcenon/network_system` |
| 5 | `kcenon-pacs-system` | `0.1.0#12` | `kcenon/pacs_system` |

## Local Verification Commands

```bash
# 1. Verify README port table matches versions/baseline.json and ports/*/vcpkg.json
python3 scripts/port_table.py --check

# 2. Run README policy tests and lint English & Korean landing pages
python3 -m unittest discover -s scripts/tests -p 'test_readme_lint.py'
python3 scripts/readme_lint.py README.md README.kr.md

# 3. Validate JSON files in ports/ and versions/
python3 -m json.tool versions/baseline.json > /dev/null
```

For full consumer E2E validation of a single port (requires a pushed commit SHA and
bootstrapped vcpkg checkout at `2200159cd465157f20133e363e4604ac4d68181b` with builtin
baseline `b02e341c927f16d991edbd915d8ea43eac52096c` and `VCPKG_BINARY_SOURCES=clear`), use
`scripts/create_e2e_consumer.py` and `scripts/verify_thread_package.py` as documented in
[README.md](README.md).

## Ecosystem Position

**Supporting Infrastructure (`Infra`)** in the 14-repository kcenon ecosystem:
- Hosts the **Core 8** `C++20` packages.
- Outer repositories (`messaging_system` [`C++20`, `experimental`], `file_trans_system`
  [`C++20`], `pacs_bridge` [`C++23`], and `dicom_viewer` [`C++23`]) are not published here
  and are consumed via CMake / `FetchContent`.
- `dcmtk-docker` (`Infra`, `active`) provides the standalone Dockerized DCMTK 3.6.9 test peer.

## Critical Invariants & Constraints

- **Git-tree SHA integrity**: Every `versions/k-/<port>.json` stores `versions[0].git-tree`,
  verified by `.github/workflows/validate-registry.yml` via `git cat-file -e`. Never edit
  files under `ports/` or `versions/` manually without regenerating the version database via
  `vcpkg x-add-version` and committing matching git-tree objects.
- **Strategy B (Local + Registry Sync)**: Canonical port definitions originate in each source
  repository under `{repo}/vcpkg-ports/kcenon-{name}/` and are synced here on tagged release
  with updated archive `SHA512` hashes.
- **E2E matrix exclusions**: `validate-e2e.yml` runs 21 jobs (`8 ports x 3 platforms` minus 3
  Windows exclusions for `kcenon-logger-system`, `kcenon-network-system`, and
  `kcenon-pacs-system` due to upstream Windows linker errors).
- **Thread ABI & ASan verification**: `kcenon-thread-system` (`0.3.2#3`) verifies
  `compile_commands.json` feature parity, CMake + `pkg-config` consumers against the
  `common_system` worker contract (`4aa24d2650c1d3d8446f7e9f681824bec12b5112`),
  `x64-windows-asan` instrumentation, and deliberate `USE_STD_JTHREAD` mismatch rejection.
- **Documentation governance**: Keep `README.md` and `README.kr.md` `<= 300` lines with
  `<= 1.0/100` claim density under `scripts/readme_lint.py`, and keep `docs/README.md`
  (`VCP-*`) synchronized with all active `docs/*.md` files.

## Documentation & Branching Conventions

- **Diagrams**: Active Markdown docs use declarative Light/Dark SVG pairs under `docs/assets/diagrams/`. Do not embed Mermaid blocks in active docs.
- **Branching**: Feature PRs squash-merge into `develop`; `develop` promotes to `main` via merge commit (`gh pr merge --merge`). Never direct-push to `main` or `develop`.
- **Local macOS verification**: Ready same-repository PRs into `develop` and `develop -> main` promotions verify `scripts/ci/macos-arm64.yml` locally via `kcenon-ci run --repo vcpkg-registry --pr <number> --merge-sha <sha> --publish` and the read-only `.github/workflows/local-macos.yml` gate.
