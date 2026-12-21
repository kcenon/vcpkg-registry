# kcenon vcpkg Registry

**Status: active** | **Published packages:** 8 Core kcenon C++20 ports

Public vcpkg custom registry for the kcenon C++20 ecosystem packages.

**Language:** **English** | [한국어](README.kr.md)

[![Validate Registry](https://github.com/kcenon/vcpkg-registry/actions/workflows/validate-registry.yml/badge.svg)](https://github.com/kcenon/vcpkg-registry/actions/workflows/validate-registry.yml)
[![E2E Port Validation](https://github.com/kcenon/vcpkg-registry/actions/workflows/validate-e2e.yml/badge.svg)](https://github.com/kcenon/vcpkg-registry/actions/workflows/validate-e2e.yml)

## Available Ports

Generated with `python3 scripts/port_table.py` from `versions/baseline.json` and
`ports/*/vcpkg.json`. Re-run it after every version or port-version change.
A consumer resolves `<version>#<port-version>`, for example `0.3.2#3`.

| Package | Version | Port version | Description |
|---------|---------|--------------|-------------|
| kcenon-common-system | 0.2.0 | 3 | C++20 foundation library providing Result<T> pattern, interfaces, and common utilities |
| kcenon-thread-system | 0.3.2 | 3 | C++20 multithreading framework with lock-free queues and adaptive optimization |
| kcenon-logger-system | 0.1.3 | 11 | C++20 async logging framework with pluggable writers, encryption, and modular architecture |
| kcenon-container-system | 1.0.0 | 2 | Advanced C++20 Container System with Thread-Safe Operations and Messaging Integration |
| kcenon-monitoring-system | 0.1.0 | 8 | C++20 monitoring system with metrics collection, distributed tracing, and container monitoring |
| kcenon-database-system | 0.1.1 | 4 | Pure, lightweight C++20 Core DAL library with unified access to PostgreSQL, SQLite, MongoDB, and Redis |
| kcenon-network-system | 0.1.1 | 10 | Modern C++20 async network library with TCP/UDP, HTTP/1.1, WebSocket, and TLS 1.3 support |
| kcenon-pacs-system | 0.1.0 | 12 | Modern C++20 PACS (Picture Archiving and Communication System) built on the kcenon ecosystem |

Versions and port-versions match `versions/baseline.json`. Benchmark measurements are
maintained in each source repository (for example,
[logger_system docs/BENCHMARKS.md](https://github.com/kcenon/logger_system/blob/main/docs/BENCHMARKS.md)),
not in this registry.

## Ecosystem Scope

This registry hosts the **Core 8** C++20 packages of the 14-repository kcenon ecosystem.
The remaining 4 library and application repositories — [messaging_system](https://github.com/kcenon/messaging_system)
(`C++20`, `experimental`), [file_trans_system](https://github.com/kcenon/file_trans_system) (`C++20`),
[pacs_bridge](https://github.com/kcenon/pacs_bridge) (`C++23`), and
[dicom_viewer](https://github.com/kcenon/dicom_viewer) (`C++23`) — are not yet published in this registry
and are consumed via CMake / `FetchContent`; [dcmtk-docker](https://github.com/kcenon/dcmtk-docker)
is a standalone Docker integration test peer.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/assets/diagrams/ecosystem-self-dark.svg">
  <source media="(prefers-color-scheme: light)" srcset="docs/assets/diagrams/ecosystem-self.svg">
  <img src="docs/assets/diagrams/ecosystem-self.svg" alt="kcenon 14-repository ecosystem topology highlighting vcpkg-registry">
</picture>

See [docs/ECOSYSTEM.md](docs/ECOSYSTEM.md) and
[kcenon Ecosystem Overview](https://github.com/kcenon/common_system/blob/main/docs/ECOSYSTEM_OVERVIEW.md)
for the complete 14-repository catalog, dependency graph, and baseline matrix.

## Dependency Graph

Derived from `ports/*/vcpkg.json` and documented in [docs/ECOSYSTEM.md](docs/ECOSYSTEM.md):
Tier 0 (`common-system`) -> Tier 1 (`thread-system`, `container-system`) ->
Tier 2 (`logger-system`) -> Tier 3 (`monitoring-system`, `database-system`) ->
Tier 4 (`network-system`) -> Tier 5 (`pacs-system`). See the Strategy B and tier
diagram under [Port Management Strategy](#port-management-strategy).

## Consumer Setup

Add the following to your project's `vcpkg-configuration.json`:

```json
{
  "default-registry": {
    "kind": "builtin",
    "baseline": "<microsoft-vcpkg-baseline>"
  },
  "registries": [
    {
      "kind": "git",
      "repository": "https://github.com/kcenon/vcpkg-registry.git",
      "baseline": "<latest-commit-sha>",
      "packages": ["kcenon-*"]
    }
  ]
}
```

Then install packages normally:

```bash
vcpkg install kcenon-monitoring-system
```

The vcpkg checkout supplies download helpers independently of the builtin
baseline. For the tested Windows setup, pin the tool checkout to
`2200159cd465157f20133e363e4604ac4d68181b` (includes the MSYS2 refresh) and
use builtin baseline `b02e341c927f16d991edbd915d8ea43eac52096c`.
The older tool checkout at that baseline requests an expired MSYS2 runtime
archive; changing only a manifest baseline does not replace those helpers.
The E2E workflow uses an external manifest with a Git registry baseline and reference set to the tested commit,
fresh downloads, and binary caching disabled on all 21 existing matrix jobs.

## Port Management Strategy

This registry follows **Strategy B: Local + Registry Sync**, where each source
repository maintains its own portfile locally and syncs to this registry on release.

### How It Works

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/assets/diagrams/registry-sync-workflow-dark.svg">
  <source media="(prefers-color-scheme: light)" srcset="docs/assets/diagrams/registry-sync-workflow.svg">
  <img src="docs/assets/diagrams/registry-sync-workflow.svg" alt="Strategy B local portfile sync workflow and Core 8 dependency tier hierarchy">
</picture>

### Benefits

- **Atomic commits**: Source changes and portfile updates in a single PR
- **CI validation**: Each repo validates its portfile independently
- **Developer visibility**: Full packaging setup visible without switching repos
- **Registry remains canonical**: Consumers always install from this registry

### Local Portfile Locations

Each source repository maintains its port definition at:

```
{repo}/vcpkg-ports/kcenon-{name}/
  ├── portfile.cmake
  └── vcpkg.json
```

### Updating a Port

1. Make source changes in the system repository
2. Update `vcpkg-ports/kcenon-{name}/portfile.cmake` and `vcpkg.json` if needed
3. Commit both source and port changes together
4. On tagged release, sync port files to this registry:
   - Copy updated files to `ports/kcenon-{name}/`
   - Update SHA512 hash in `portfile.cmake` to match the release archive
   - Run `vcpkg x-add-version --all` to update the version database
   - Commit version database changes

### Adding a New Port Version (Registry Side)

1. Copy port files from the source repo's `vcpkg-ports/` directory
2. Update `SHA512` hash and version in `portfile.cmake`
3. Commit the port changes
4. Run `vcpkg x-add-version --all` to update version database
5. Commit version database changes

## End-to-End Validation

Every push and pull request to `main` triggers the workflow
(`.github/workflows/validate-e2e.yml`), and a daily `03:17 UTC` scheduled run
re-downloads every archive with the binary cache disabled
(`VCPKG_BINARY_SOURCES: clear`) to re-verify SHA512 checksums, CMake
discovery (`find_package(<port> CONFIG REQUIRED)`), and linkage.

### What Is Validated

For each port the CI pipeline performs four steps:

1. **vcpkg install** -- installs through the remote Git registry at the tested commit
2. **CMake configure** -- runs `find_package(<port> CONFIG REQUIRED)` in a
   minimal C++20 test project
3. **CMake build** -- compiles and links the test project against the installed
   port
4. **Run binary** -- executes the resulting binary to confirm headers and
   symbols resolve at runtime

### Platform Matrix

| Platform | Triplet |
|----------|---------|
| Ubuntu 24.04 | `x64-linux` |
| macOS (latest) | `arm64-osx` |
| Windows (latest) | `x64-windows` |

This produces **21 jobs** per run (8 ports x 3 platforms, minus 3 Windows exclusions).
Three ports -- `kcenon-logger-system`, `kcenon-network-system`, and `kcenon-pacs-system`
-- are excluded from the Windows matrix due to upstream library linker errors that are
outside the scope of this registry to fix.

### Test Projects

Each port has a minimal test project under `tests/e2e/<port-name>/`:

```
tests/e2e/
  kcenon-common-system/
    CMakeLists.txt
    main.cpp
  kcenon-thread-system/
    ...
  (one directory per port)
```

Each `main.cpp` includes a representative header and exercises a basic API call
to verify both header availability and linkage.

Thread additionally compares exported feature macros with the actual archive's
`compile_commands.json`. Its CMake and pkg-config consumers run the installed
worker enqueue/start/stop contract from common_system #751 (pinned commit
`4aa24d2650c1d3d8446f7e9f681824bec12b5112`). Linux/macOS consumers enable
AddressSanitizer. Windows first tests the regular package, then adds an
`x64-windows-asan` install with both the archive and consumers instrumented.
This preserves MSVC's required STL annotation consistency without disabling
annotations. The extra profile verifies ASan flags in every archive translation
unit. Deliberately reversing `USE_STD_JTHREAD` must fail compilation
with the expected ABI mismatch diagnostic through both build interfaces.
The regular production archive retains its normal vcpkg instrumentation; the Thread
source repository separately tests instrumented libraries with jthread ON/OFF.

Thread 0.3.2#3 backports public CMake/pkg-config ABI definitions and two missing
standard includes to the unchanged v0.3.2 archive. It preserves feature selection,
existing CMake compatibility, and all historical version entries. The undeployed
v1.0.0 archive is unchanged and does not contain this ABI repair.

### CI Workflows

| Workflow | File | Purpose |
|----------|------|---------|
| Validate Registry | `.github/workflows/validate-registry.yml` | Port structure, version database, git-tree integrity |
| E2E Port Validation | `.github/workflows/validate-e2e.yml` | Install, find_package, link, and run for all ports |

### Running Locally

To validate a single port locally (requires vcpkg installed):

```bash
# Linux: install system dependencies required by some ports (e.g., pacs-system via ICU)
sudo apt-get install -y autoconf-archive

# macOS: install system dependencies required by ICU and OpenSSL builds
brew install autoconf automake libtool
export SDKROOT=$(xcrun --sdk macosx --show-sdk-path)

# Use a pushed registry commit and the pinned tool checkout described above.
export PORT=kcenon-common-system
export REGISTRY_COMMIT=$(git rev-parse HEAD)
export VCPKG_BUILTIN_BASELINE=b02e341c927f16d991edbd915d8ea43eac52096c
export VCPKG_BINARY_SOURCES=clear
export VCPKG_DOWNLOADS=$(mktemp -d)
consumer=$(mktemp -d)/consumer
python3 scripts/create_e2e_consumer.py "$consumer"
"$VCPKG_ROOT/vcpkg" install --x-manifest-root="$consumer" \
  --triplet=x64-linux --x-install-root="$consumer/vcpkg_installed"

cmake -B "$consumer/build" -S "$consumer" \
  -DCMAKE_TOOLCHAIN_FILE="$VCPKG_ROOT/scripts/buildsystems/vcpkg.cmake" \
  -DVCPKG_TARGET_TRIPLET=x64-linux \
  -DVCPKG_INSTALLED_DIR="$consumer/vcpkg_installed"
cmake --build "$consumer/build" --config Release
ctest --test-dir "$consumer/build" --build-config Release \
  --output-on-failure --no-tests=error
```

For Thread, set `COMMON_CONTRACT` to `scripts/ecosystem_build.py` in a checkout
of the pinned common_system commit above before creating the consumer. After
installation and before configuring CMake, run
`python3 scripts/verify_thread_package.py --prepare --consumer "$consumer" --vcpkg "$VCPKG_ROOT" --triplet x64-linux`.
After CTest passes, run the same command without `--prepare` to check pkg-config
and both negative controls. Use the platform triplet in the matrix above;
Windows also needs an MSVC developer shell and pkgconf (the workflow pins its
installer and checksum).

## Documentation & Changelog

- [Documentation Index](docs/README.md) — SSOT catalog (`VCP-*`) of active registry documentation
- [Ecosystem Integration](docs/ECOSYSTEM.md) — 14-repository catalog and Core 8 baseline matrix
- [Publishing to Official vcpkg Registry](docs/PUBLISHING_TO_OFFICIAL_REGISTRY.md) — `microsoft/vcpkg` submission guide
- [README Policy](docs/README_POLICY.md) — landing-page lint rules and evidence constraints
- [Repository Guide (CLAUDE.md)](CLAUDE.md) — layout, invariants, and local validation commands
- [Changelog](CHANGELOG.md) — registry history and maintenance updates

## License

[BSD 3-Clause](LICENSE)
