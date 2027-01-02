# Compatibility for consumers of the pre-1.0 package name.
include("${CMAKE_CURRENT_LIST_DIR}/../logger_system/logger_system-config.cmake")
if(TARGET logger_system::logger)
    if(NOT TARGET LoggerSystem::logger)
        add_library(LoggerSystem::logger INTERFACE IMPORTED)
        set_target_properties(LoggerSystem::logger PROPERTIES
            INTERFACE_LINK_LIBRARIES "logger_system::logger"
        )
    endif()
    if(NOT TARGET LoggerSystem::LoggerSystem)
        add_library(LoggerSystem::LoggerSystem INTERFACE IMPORTED)
        set_target_properties(LoggerSystem::LoggerSystem PROPERTIES
            INTERFACE_LINK_LIBRARIES "logger_system::logger"
        )
    endif()
endif()
set(LoggerSystem_FOUND TRUE)
set(LoggerSystem_VERSION ${logger_system_VERSION})
set(LoggerSystem_LIBRARIES logger_system::logger)
