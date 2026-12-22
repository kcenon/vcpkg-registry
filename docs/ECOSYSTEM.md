---
doc_id: "VCP-INTR-001"
doc_title: "Ecosystem Integration"
doc_version: "1.0.0"
doc_date: "2026-12-22"
doc_status: "Released"
project: "vcpkg-registry"
category: "INTR"
---

# Ecosystem Integration

## Position in kcenon Ecosystem

- **Tier:** Supporting Infrastructure (`Infra`)
- **Lifecycle Status:** `active`
- **Role:** Public vcpkg custom Git registry publishing the Core 8 kcenon C++20 packages with end-to-end consumer validation across Linux, macOS, and Windows.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="./assets/diagrams/ecosystem-self-dark.svg">
  <source media="(prefers-color-scheme: light)" srcset="./assets/diagrams/ecosystem-self.svg">
  <img src="./assets/diagrams/ecosystem-self.svg" alt="kcenon 14-repository ecosystem topology highlighting vcpkg-registry">
</picture>

## Hosted Packages (Core 8)

This registry distributes the Core 8 C++20 repositories matching `versions/baseline.json`:

| Tier | vcpkg Port | Baseline Version | Source Repository |
|------|------------|------------------|-------------------|
| 0 | `kcenon-common-system` | `0.2.0#3` | [common_system](https://github.com/kcenon/common_system) |
| 1 | `kcenon-thread-system` | `0.3.2#3` | [thread_system](https://github.com/kcenon/thread_system) |
| 1 | `kcenon-container-system` | `1.0.0#2` | [container_system](https://github.com/kcenon/container_system) |
| 2 | `kcenon-logger-system` | `0.1.3#11` | [logger_system](https://github.com/kcenon/logger_system) |
| 3 | `kcenon-monitoring-system` | `0.1.0#8` | [monitoring_system](https://github.com/kcenon/monitoring_system) |
| 3 | `kcenon-database-system` | `0.1.1#4` | [database_system](https://github.com/kcenon/database_system) |
| 4 | `kcenon-network-system` | `0.1.1#10` | [network_system](https://github.com/kcenon/network_system) |
| 5 | `kcenon-pacs-system` | `0.1.0#12` | [pacs_system](https://github.com/kcenon/pacs_system) |

## Repositories Outside This Registry

The remaining 5 repositories in the 14-repository ecosystem are not published as vcpkg ports in this registry:

- **Outer 4 library/application repositories** (consumed via CMake / `FetchContent` or sibling checkout until tagged releases are published):
  - [messaging_system](https://github.com/kcenon/messaging_system) (Tier 5, C++20, `experimental`)
  - [file_trans_system](https://github.com/kcenon/file_trans_system) (Tier 5, C++20, `active`)
  - [pacs_bridge](https://github.com/kcenon/pacs_bridge) (Tier 6, C++23, `active`) — consumes Core 8 packages from this registry via `vcpkg.json` manifest mode
  - [dicom_viewer](https://github.com/kcenon/dicom_viewer) (Tier 6, C++23, `active`)
- **Supporting Docker test peer**:
  - [dcmtk-docker](https://github.com/kcenon/dcmtk-docker) (`Infra`, `active`) — standalone Dockerized DCMTK PACS test environment

## All Ecosystem Systems

| Tier | System | Status | Description | Repository |
|------|--------|--------|-------------|------------|
| 0 | common_system | `active` | C++20: Result<T>, IExecutor, ILogger, IMonitor, DI, EventBus | [Repo](https://github.com/kcenon/common_system) |
| 1 | thread_system | `active` | C++20: Thread pools, DAG scheduler, MPMC lock-free queues | [Repo](https://github.com/kcenon/thread_system) |
| 1 | container_system | `active` | C++20: Value containers, Binary/JSON/XML/MsgPack codecs | [Repo](https://github.com/kcenon/container_system) |
| 2 | logger_system | `active` | C++20: Async logging, encrypted rotating sinks, OTLP | [Repo](https://github.com/kcenon/logger_system) |
| 3 | monitoring_system | `active` | C++20: metric_factory, TLS buffers, tracing, health alerts | [Repo](https://github.com/kcenon/monitoring_system) |
| 3 | database_system | `active` | C++20: Unified DAL (PostgreSQL/SQLite/Mongo/Redis), pool | [Repo](https://github.com/kcenon/database_system) |
| 4 | network_system | `active` | C++20: Zero-Asio I/O, OpenSSL 3.5+ TLS, HTTP1-3/QUIC/gRPC | [Repo](https://github.com/kcenon/network_system) |
| 5 | messaging_system | `experimental` | C++20: Pub/sub, task queues, topic routing (ILogger DI) | [Repo](https://github.com/kcenon/messaging_system) |
| 5 | file_trans_system | `active` | C++20: Chunked transfer, LZ4, AES-256-GCM, sliding window | [Repo](https://github.com/kcenon/file_trans_system) |
| 5 | pacs_system | `active` | C++20: DICOM DIMSE, DICOMweb, codecs, WAL storage, XDS | [Repo](https://github.com/kcenon/pacs_system) |
| 6 | pacs_bridge | `active` | C++23: HL7 v2 MLLP / FHIR R4 (Subscription) to MWL/MPPS | [Repo](https://github.com/kcenon/pacs_bridge) |
| 6 | dicom_viewer | `active` | C++23: Crow REST/WS + React 18 viewer, RenderSessionManager | [Repo](https://github.com/kcenon/dicom_viewer) |
| Infra | **vcpkg-registry** *(Current)* | `active` | C++20: Public custom registry for Core 8 kcenon ports | [Repo](https://github.com/kcenon/vcpkg-registry) |
| Infra | dcmtk-docker | `active` | C++17: Debian trixie + DCMTK 3.6.9 5-service PACS peer | [Repo](https://github.com/kcenon/dcmtk-docker) |

## Ecosystem Overview

See [kcenon Ecosystem Overview](https://github.com/kcenon/common_system/blob/main/docs/ECOSYSTEM_OVERVIEW.md) for the complete 14-repository dependency graph, version compatibility matrix, and vcpkg baseline guide.
