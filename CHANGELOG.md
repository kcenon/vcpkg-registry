# Changelog

All notable changes to this project are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this repository operates as a rolling custom vcpkg registry (`BSD-3-Clause`).

## [Unreleased]

### Added

- Korean landing page ([README.kr.md](README.kr.md)), repository guide ([CLAUDE.md](CLAUDE.md)), this [CHANGELOG.md](CHANGELOG.md), and SSOT documentation index ([docs/README.md](docs/README.md), `VCP-*` identifiers).
- Light/dark declarative SVG diagrams under `docs/assets/diagrams/` (`ecosystem-self`, `registry-sync-workflow`, `official-registry-tier-dag`, `dual-registry-strategy`) embedded via `<picture>` elements in `README.md`, `README.kr.md`, `docs/ECOSYSTEM.md`, and `docs/PUBLISHING_TO_OFFICIAL_REGISTRY.md`.

### Changed

- Updated `docs/ECOSYSTEM.md` baseline table (`kcenon-container-system` `1.0.0#2`, `kcenon-logger-system` `0.1.3#11`) to match `versions/baseline.json`.
- Corrected Tier 6 language labels for `pacs_bridge` and `dicom_viewer` from `C++20` to `C++23` in `README.md` and `docs/ECOSYSTEM.md`.
- Removed marketing wording from the example `vcpkg.json` and strategy overview in `docs/PUBLISHING_TO_OFFICIAL_REGISTRY.md`, and added YAML frontmatter across active `docs/*.md` files.
- Extended `scripts/readme_lint.py`, `scripts/tests/test_readme_lint.py`, `docs/README_POLICY.md`, and `.github/workflows/doc-audit.yml` to support local diagram SVGs and lint both `README.md` and `README.kr.md`.

## Registry Milestones (2026)

### 2026-12

- Enforced `scripts/readme_lint.py`, `docs/README_POLICY.md`, and `.github/workflows/doc-audit.yml`; removed unsupported qualifiers from `README.md` and clarified validation cadence ([#116](https://github.com/kcenon/vcpkg-registry/pull/116)).
- Synced `kcenon-logger-system` (`0.1.3#11`) and `kcenon-container-system` (`1.0.0#2`) archive SHA512 hashes ([#114](https://github.com/kcenon/vcpkg-registry/pull/114)).
- Pinned E2E Linux runner to `ubuntu-24.04`, upgraded workflow actions, and added initial `docs/ECOSYSTEM.md` ([#110](https://github.com/kcenon/vcpkg-registry/pull/110), [#112](https://github.com/kcenon/vcpkg-registry/pull/112)).
- Aligned `kcenon-pacs-system` (`0.1.0#12`) `usage` targets and enforced `scripts/port_table.py --check` in `validate-registry.yml` ([#111](https://github.com/kcenon/vcpkg-registry/pull/111)).

### 2026-09 — 2026-10

- Backported public CMake/`pkg-config` ABI definitions to `kcenon-thread-system` (`0.3.2#3`) and added `scripts/verify_thread_package.py` plus `x64-windows-asan` verification ([#109](https://github.com/kcenon/vcpkg-registry/pull/109)).
- Pinned vcpkg tool checkout (`2200159cd465157f20133e363e4604ac4d68181b`) with MSYS2 refresh and external manifest consumer tests (`scripts/create_e2e_consumer.py`) ([#107](https://github.com/kcenon/vcpkg-registry/pull/107)).
- Published `kcenon-container-system` `1.0.0` port with legacy CMake discovery compatibility ([#105](https://github.com/kcenon/vcpkg-registry/pull/105)).
- Added `LICENSE` (`BSD-3-Clause`) and automated `scripts/port_table.py` generator ([#101](https://github.com/kcenon/vcpkg-registry/pull/101), [#102](https://github.com/kcenon/vcpkg-registry/pull/102)).

### 2026-03 — 2026-05

- Added daily `03:17 UTC` fresh-download (`VCPKG_BINARY_SOURCES=clear`) E2E validation across all 8 Core ports and 3 platforms (21 matrix jobs) ([#86](https://github.com/kcenon/vcpkg-registry/pull/86), [#92](https://github.com/kcenon/vcpkg-registry/pull/92), [#96](https://github.com/kcenon/vcpkg-registry/pull/96)).
- Standardized `version-semver` version database entries, corrected `SHA512` hashes across all 8 ports, and installed `usage` files in every portfile ([#85](https://github.com/kcenon/vcpkg-registry/pull/85), [#88](https://github.com/kcenon/vcpkg-registry/pull/88), [#90](https://github.com/kcenon/vcpkg-registry/pull/90)).
- Documented Strategy B (Local + Registry Sync) port management ([#38](https://github.com/kcenon/vcpkg-registry/pull/38)) and official `microsoft/vcpkg` publishing workflow ([docs/PUBLISHING_TO_OFFICIAL_REGISTRY.md](docs/PUBLISHING_TO_OFFICIAL_REGISTRY.md), [#50](https://github.com/kcenon/vcpkg-registry/pull/50)).
