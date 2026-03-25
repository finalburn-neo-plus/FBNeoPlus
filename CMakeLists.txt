cmake_minimum_required(VERSION 3.24)

project(FBNeo LANGUAGES C CXX RC)
set_property(GLOBAL PROPERTY USE_FOLDERS ON)
# Set the VS debugger working directory to the repository root so the ./roms folder is found.
set_property(DIRECTORY PROPERTY VS_DEBUGGER_WORKING_DIRECTORY "${CMAKE_SOURCE_DIR}")

set_property(GLOBAL PROPERTY USE_FOLDERS ON)

option(BUILD_NEOGEO_CORE "Enable NeoGeo CD core support" OFF)


include("${CMAKE_CURRENT_SOURCE_DIR}/cmake/common/bootstrap.cmake")
include("${CMAKE_CURRENT_SOURCE_DIR}/cmake/common/osconfig.cmake")
include("${CMAKE_CURRENT_SOURCE_DIR}/cmake/common/dependencies_common.cmake")
include("${CMAKE_CURRENT_SOURCE_DIR}/cmake/common/compiler_common.cmake")
include("${CMAKE_CURRENT_SOURCE_DIR}/cmake/common/helpers_common.cmake")

add_executable(fbneo)
add_executable(FBNeo::fbneo ALIAS fbneo)

set_target_properties(fbneo PROPERTIES
    FOLDER "Targets"
    OUTPUT_NAME "fbneo"
    C_STANDARD 99
    C_STANDARD_REQUIRED ON
    CXX_STANDARD 98
    CXX_STANDARD_REQUIRED ON
)

if(FBNEO_OS STREQUAL "windows" AND FBNEO_DEFAULT_FRONTEND STREQUAL "win32")
    set_target_properties(fbneo PROPERTIES WIN32_EXECUTABLE OFF)
endif()

target_include_directories(fbneo PRIVATE ${FBNEO_PUBLIC_INCLUDE_DIRS})

fbneo_apply_common_compiler_settings(fbneo)
fbneo_link_common_dependencies(fbneo)

if(BUILD_NEOGEO_CORE)
    target_compile_definitions(fbneo PRIVATE BUILD_NEOGEO_CORE)
endif()

add_subdirectory("${CMAKE_CURRENT_SOURCE_DIR}/src" "${CMAKE_CURRENT_BINARY_DIR}/src")

# After components are processed, wire generator targets into the fbneo build so that
# generated fragments are produced before compilation begins.
if(TARGET fbneo_generate_driverlist)
    add_dependencies(fbneo fbneo_generate_driverlist)
endif()
if(TARGET fbneo_generate_app_gnuc)
    add_dependencies(fbneo fbneo_generate_app_gnuc)
endif()

# Also add any per-component generation targets named fbneo_generate_driverlist_<component>
get_property(_fbneo_registered_components GLOBAL PROPERTY FBNEO_REGISTERED_COMPONENTS)
if(_fbneo_registered_components)
    foreach(_fbneo_comp IN LISTS _fbneo_registered_components)
        string(TOLOWER "${_fbneo_comp}" _fbneo_comp_low)
        set(_tname "fbneo_generate_driverlist_${_fbneo_comp_low}")
        if(TARGET ${_tname})
            add_dependencies(fbneo ${_tname})
        endif()
    endforeach()
endif()

get_property(_fbneo_has_primary_sources GLOBAL PROPERTY FBNEO_HAS_PRIMARY_SOURCES)

if(NOT _fbneo_has_primary_sources)
    message(STATUS "No FBNeo component sources are enabled yet; no primary sources configured for fbneo.")
endif()
