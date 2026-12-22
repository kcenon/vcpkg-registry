# kcenon vcpkg Registry

**Status: active** | **Published packages:** 8 Core kcenon C++20 ports

kcenon C++20 생태계 패키지를 위한 공개 vcpkg 커스텀 Git 레지스트리입니다.

**언어:** [English](README.md) | **한국어**

[![Validate Registry](https://github.com/kcenon/vcpkg-registry/actions/workflows/validate-registry.yml/badge.svg)](https://github.com/kcenon/vcpkg-registry/actions/workflows/validate-registry.yml)
[![E2E Port Validation](https://github.com/kcenon/vcpkg-registry/actions/workflows/validate-e2e.yml/badge.svg)](https://github.com/kcenon/vcpkg-registry/actions/workflows/validate-e2e.yml)

## 제공 포트

`versions/baseline.json`과 `ports/*/vcpkg.json`을 기준으로 `python3 scripts/port_table.py`로
생성합니다. 버전이나 port-version이 바뀔 때마다 다시 실행해 동기화하세요.
소비자는 `<version>#<port-version>`(예: `0.3.2#3`) 형식으로 해석합니다.

| 패키지 | 버전 | Port version | 설명 |
|--------|------|--------------|------|
| kcenon-common-system | 0.2.0 | 3 | `Result<T>` 패턴, 공통 인터페이스, 유틸리티를 제공하는 C++20 기반 라이브러리 |
| kcenon-thread-system | 0.3.2 | 3 | 락프리 큐와 적응형 최적화를 지원하는 C++20 멀티스레딩 프레임워크 |
| kcenon-logger-system | 0.1.3 | 11 | 플러그인 작성기, 암호화, 모듈 아키텍처를 지원하는 C++20 비동기 로깅 프레임워크 |
| kcenon-container-system | 1.0.0 | 2 | 스레드 안전 연산과 메시징 연동을 제공하는 C++20 컨테이너 시스템 |
| kcenon-monitoring-system | 0.1.0 | 8 | 메트릭 수집, 분산 추적, 컨테이너 모니터링을 제공하는 C++20 모니터링 시스템 |
| kcenon-database-system | 0.1.1 | 4 | PostgreSQL, SQLite, MongoDB, Redis 통합 접근을 제공하는 C++20 Core DAL 라이브러리 |
| kcenon-network-system | 0.1.1 | 10 | TCP/UDP, HTTP/1.1, WebSocket, TLS 1.3을 지원하는 C++20 비동기 네트워크 라이브러리 |
| kcenon-pacs-system | 0.1.0 | 12 | kcenon 생태계 기반의 C++20 PACS(Picture Archiving and Communication System) |

버전과 port-version은 `versions/baseline.json`과 일치합니다. 벤치마크 측정 결과는
이 레지스트리가 아니라 각 원본 저장소(예:
[logger_system docs/BENCHMARKS.md](https://github.com/kcenon/logger_system/blob/main/docs/BENCHMARKS.md))에서
관리합니다.

## 생태계 범위

이 레지스트리는 14개 저장소로 구성된 kcenon 생태계 중 **Core 8** C++20 패키지를 배포합니다.
나머지 4개 라이브러리/애플리케이션 저장소인 [messaging_system](https://github.com/kcenon/messaging_system)
(`C++20`, `experimental`), [file_trans_system](https://github.com/kcenon/file_trans_system) (`C++20`),
[pacs_bridge](https://github.com/kcenon/pacs_bridge) (`C++23`),
[dicom_viewer](https://github.com/kcenon/dicom_viewer) (`C++23`)는 아직 이 레지스트리에
등록되지 않았으며 CMake / `FetchContent`로 소비됩니다.
[dcmtk-docker](https://github.com/kcenon/dcmtk-docker)는 독립 실행형 Docker 통합 테스트 피어입니다.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/assets/diagrams/ecosystem-self-dark.svg">
  <source media="(prefers-color-scheme: light)" srcset="docs/assets/diagrams/ecosystem-self.svg">
  <img src="docs/assets/diagrams/ecosystem-self.svg" alt="vcpkg-registry를 강조한 kcenon 14개 저장소 생태계 토폴로지">
</picture>

전체 14개 저장소 카탈로그, 의존성 그래프, 기준선 매트릭스는 [docs/ECOSYSTEM.md](docs/ECOSYSTEM.md) 및
[kcenon Ecosystem Overview](https://github.com/kcenon/common_system/blob/main/docs/ECOSYSTEM_OVERVIEW.md)를 참고하세요.

## 의존성 그래프

`ports/*/vcpkg.json`에서 도출되며 [docs/ECOSYSTEM.md](docs/ECOSYSTEM.md)에 정리되어 있습니다:
Tier 0 (`common-system`) -> Tier 1 (`thread-system`, `container-system`) ->
Tier 2 (`logger-system`) -> Tier 3 (`monitoring-system`, `database-system`) ->
Tier 4 (`network-system`) -> Tier 5 (`pacs-system`). 자세한 흐름은 아래
[포트 관리 전략](#포트-관리-전략) 다이어그램을 참고하세요.

## 소비자 설정

프로젝트의 `vcpkg-configuration.json`에 다음 설정을 추가하세요:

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

이후 일반 vcpkg 명령으로 패키지를 설치합니다:

```bash
vcpkg install kcenon-monitoring-system
```

vcpkg 체크아웃은 builtin 기준선과 별도로 다운로드 도구를 제공합니다. 검증된 Windows 환경에서는
도구 체크아웃을 `2200159cd465157f20133e363e4604ac4d68181b`(MSYS2 갱신 포함)로 고정하고
builtin 기준선 `b02e341c927f16d991edbd915d8ea43eac52096c`를 사용하세요.
해당 기준선의 이전 도구 체크아웃은 만료된 MSYS2 런타임 아카이브를 요청하며, 매니페스트 기준선만
변경해서는 도우미 스크립트가 교체되지 않습니다. E2E 워크플로는 외부 매니페스트에서 Git 레지스트리
기준선과 참조를 테스트 커밋으로 지정하며, 21개 매트릭스 작업 전체에서 바이너리 캐시 없이 새로 다운로드합니다.

## 포트 관리 전략

이 레지스트리는 **Strategy B: Local + Registry Sync** 방식을 따릅니다. 각 원본 저장소가 자체
포트파일을 유지하고 릴리스 시점에 이 레지스트리로 동기화합니다.

### 동작 방식

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/assets/diagrams/registry-sync-workflow-dark.svg">
  <source media="(prefers-color-scheme: light)" srcset="docs/assets/diagrams/registry-sync-workflow.svg">
  <img src="docs/assets/diagrams/registry-sync-workflow.svg" alt="Strategy B 로컬 포트파일 동기화 흐름과 Core 8 의존성 계층">
</picture>

### 주요 이점

- **원자적 커밋**: 소스와 포트파일 변경을 단일 PR에서 함께 관리
- **독립 CI 검증**: 각 저장소에서 자체 포트파일을 독립적으로 검증
- **가시성 확보**: 저장소를 전환하지 않고도 전체 패키징 구성을 확인
- **단일 배포 창구**: 소비자는 항상 이 레지스트리에서 정규 패키지를 설치

### 로컬 포트파일 위치

각 원본 시스템 저장소는 다음 경로에 자체 포트 정의를 유지합니다:

```
{repo}/vcpkg-ports/kcenon-{name}/
  ├── portfile.cmake
  └── vcpkg.json
```

### 포트 업데이트 절차

1. 원본 시스템 저장소에서 소스 변경 수행
2. 필요 시 `vcpkg-ports/kcenon-{name}/portfile.cmake` 및 `vcpkg.json` 갱신
3. 소스와 포트 변경을 함께 커밋
4. 태그 릴리스 시 이 레지스트리로 동기화:
   - 갱신된 파일을 `ports/kcenon-{name}/`으로 복사
   - 릴리스 아카이브와 일치하도록 `portfile.cmake`의 `SHA512` 해시 갱신
   - `vcpkg x-add-version --all` 실행으로 버전 데이터베이스 갱신
   - 버전 데이터베이스 변경 커밋

### 새 포트 버전 추가 (레지스트리 측)

1. 원본 저장소의 `vcpkg-ports/` 디렉터리에서 포트 파일 복사
2. `portfile.cmake`의 `SHA512` 해시와 버전 갱신
3. 포트 변경 커밋
4. `vcpkg x-add-version --all` 실행으로 버전 데이터베이스 갱신
5. 버전 데이터베이스 변경 커밋

## 종단간(E2E) 검증

`main`으로의 모든 push 및 pull request는 `.github/workflows/validate-e2e.yml`을 트리거하며,
매일 `03:17 UTC` 예약 실행이 바이너리 캐시를 끈 상태(`VCPKG_BINARY_SOURCES: clear`)로 모든
아카이브를 다시 내려받아 SHA512 체크섬, CMake `find_package(<port> CONFIG REQUIRED)`, 링크 및
바이너리 실행을 재검증합니다.

### 검증 절차

CI 파이프라인은 각 포트에 대해 다음 4단계를 수행합니다:

1. **vcpkg 설치** -- 테스트 대상 커밋의 원격 Git 레지스트리를 통해 설치
2. **CMake 구성** -- 최소 C++20 테스트 프로젝트에서 `find_package(<port> CONFIG REQUIRED)` 실행
3. **CMake 빌드** -- 설치된 포트를 대상으로 테스트 프로젝트 컴파일 및 링크
4. **바이너리 실행** -- 생성된 바이너리를 실행해 런타임 헤더 및 심볼 해석 확인

### 플랫폼 매트릭스

| 플랫폼 | Triplet |
|--------|---------|
| Ubuntu 24.04 | `x64-linux` |
| macOS (latest) | `arm64-osx` |
| Windows (latest) | `x64-windows` |

실행당 **21개 작업**(8개 포트 x 3개 플랫폼 - Windows 제외 3개)이 수행됩니다.
`kcenon-logger-system`, `kcenon-network-system`, `kcenon-pacs-system`은 이 레지스트리 범위 밖의
상위 라이브러리 링커 오류로 인해 Windows 매트릭스에서 제외됩니다.

### 테스트 프로젝트

각 포트는 `tests/e2e/<port-name>/` 아래에 `CMakeLists.txt`와 대표 헤더/API 호출을 검증하는
`main.cpp`를 둡니다.

Thread는 내보낸 피처 매크로를 실제 아카이브의 `compile_commands.json`과 추가로 대조합니다.
CMake 및 pkg-config 소비자는 common_system #751(고정 커밋 `4aa24d2650c1d3d8446f7e9f681824bec12b5112`)의
설치된 워커 enqueue/start/stop 계약을 실행합니다. Linux/macOS 소비자는 AddressSanitizer를
활성화하며, Windows는 일반 패키지 테스트 후 아카이브와 소비자 모두 계측한 `x64-windows-asan`
설치를 추가로 검증해 MSVC STL 어노테이션 일관성을 확인합니다. `USE_STD_JTHREAD`를 의도적으로
반전하면 두 빌드 인터페이스 모두 예상된 ABI 불일치 진단으로 실패해야 합니다.

Thread `0.3.2#3`은 변경되지 않은 `v0.3.2` 아카이브에 공개 CMake/pkg-config ABI 정의와
누락된 표준 헤더 2개를 백포트했습니다. 피처 선택, 기존 CMake 호환성 및 이전 버전 기록은 그대로
유지되며, 미배포 `v1.0.0` 아카이브에는 이 ABI 패치가 포함되지 않습니다.

### CI 워크플로

| 워크플로 | 파일 | 목적 |
|----------|------|------|
| Validate Registry | `.github/workflows/validate-registry.yml` | 포트 구조, 버전 데이터베이스, git-tree 무결성 |
| E2E Port Validation | `.github/workflows/validate-e2e.yml` | 전체 포트 설치, `find_package`, 링크 및 실행 검증 |
| Documentation Audit | `.github/workflows/doc-audit.yml` | README 정책 테스트 및 영문/국문 README 린트 |

### 로컬 실행

```bash
# Linux: 일부 포트(예: pacs-system의 ICU)에 필요한 시스템 의존성 설치
sudo apt-get install -y autoconf-archive
# macOS: brew install autoconf automake libtool && export SDKROOT=$(xcrun --sdk macosx --show-sdk-path)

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
  -DVCPKG_TARGET_TRIPLET=x64-linux -DVCPKG_INSTALLED_DIR="$consumer/vcpkg_installed"
cmake --build "$consumer/build" --config Release
ctest --test-dir "$consumer/build" --build-config Release --output-on-failure --no-tests=error
```

Thread의 경우 소비자 생성 전에 `COMMON_CONTRACT`를 위 고정 커밋의 `scripts/ecosystem_build.py`로
지정하고, 설치 후 CMake 구성 전에 `python3 scripts/verify_thread_package.py --prepare --consumer "$consumer" --vcpkg "$VCPKG_ROOT" --triplet x64-linux`를,
CTest 통과 후 `--prepare` 없이 동일 명령을 실행해 pkg-config 및 두 음성 대조군을 확인합니다.

## 문서 및 변경 이력

- [문서 색인](docs/README.md) — 활성 레지스트리 문서의 SSOT 카탈로그 (`VCP-*`)
- [생태계 통합](docs/ECOSYSTEM.md) — 14개 저장소 카탈로그 및 Core 8 기준선 매트릭스
- [공식 vcpkg 레지스트리 배포 가이드](docs/PUBLISHING_TO_OFFICIAL_REGISTRY.md) — `microsoft/vcpkg` PR 제출 안내
- [README 정책](docs/README_POLICY.md) — 랜딩 페이지 린트 규칙 및 근거 기준
- [저장소 가이드 (CLAUDE.md)](CLAUDE.md) — 디렉터리 구조, 불변 조건, 로컬 검증 명령
- [변경 이력](CHANGELOG.md) — 레지스트리 변경 및 유지보수 이력

## 라이선스

[BSD 3-Clause](LICENSE)
