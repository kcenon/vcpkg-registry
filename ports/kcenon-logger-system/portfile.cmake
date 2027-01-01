# kcenon-logger-system portfile
# High-performance C++20 async logging library with 4.34M msg/sec throughput

vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO kcenon/logger_system
    REF "v${VERSION}"
    SHA512 6bf29e071f96d2d3fa9671b6290a7367f39b3a3117102a943937e8161b1659050e62de27560d0767fba0dd0a6f8e88ecfc5ddfb4a59270e41d03c162997330f9
    HEAD_REF main
)

# Feature-based options
vcpkg_check_features(OUT_FEATURE_OPTIONS FEATURE_OPTIONS
    FEATURES
        encryption    LOGGER_USE_ENCRYPTION
        otlp          LOGGER_ENABLE_OTLP
        thread-system LOGGER_USE_THREAD_SYSTEM
        thread-system KCENON_WITH_THREAD_SYSTEM
)

vcpkg_cmake_configure(
    SOURCE_PATH "${SOURCE_PATH}"
    OPTIONS
        -DBUILD_TESTS=OFF
        -DBUILD_BENCHMARKS=OFF
        -DBUILD_SAMPLES=OFF
        -DLOGGER_BUILD_INTEGRATION_TESTS=OFF
        -DLOGGER_ENABLE_COVERAGE=OFF
        -DBUILD_WITH_COMMON_SYSTEM=ON
        -DKCENON_WITH_COMMON_SYSTEM=ON
        -DFETCHCONTENT_FULLY_DISCONNECTED=ON
        ${FEATURE_OPTIONS}
)

vcpkg_cmake_install()

vcpkg_cmake_config_fixup(
    PACKAGE_NAME logger_system
    CONFIG_PATH lib/cmake/logger_system
)

# Released downstream packages still call find_package(LoggerSystem).
file(INSTALL
    "${CMAKE_CURRENT_LIST_DIR}/LoggerSystemConfig.cmake"
    "${CMAKE_CURRENT_LIST_DIR}/LoggerSystemConfigVersion.cmake"
    DESTINATION "${CURRENT_PACKAGES_DIR}/share/LoggerSystem"
)

file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/debug/include")
file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/debug/share")

vcpkg_install_copyright(FILE_LIST "${SOURCE_PATH}/LICENSE")

configure_file("${CMAKE_CURRENT_LIST_DIR}/usage" "${CURRENT_PACKAGES_DIR}/share/${PORT}/usage" COPYONLY)
