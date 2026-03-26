include_guard(GLOBAL)

include(CMakeParseArguments)

# ---------------------------------------------------------------------------

# fbneo_require_cpus(<cpu1> [cpu2 ...])
# Declare that the calling vendor needs these CPU cores.
# The cpu/CMakeLists.txt will read the accumulated list and force-enable them.
function(fbneo_require_cpus)
	set_property(GLOBAL APPEND PROPERTY FBNEO_REQUIRED_CPUS ${ARGN})
endfunction()

# fbneo_declare_subsystem(<name>)
#
# Creates an OBJECT library named <name> with standard FBNeo compiler
# settings and the project-wide include directories applied. Use this for
# every core subsystem (fbneo_core, fbneo_snd, fbneo_cpu_z80, …).
# The caller is responsible for adding sources via fbneo_add_sources(TARGET
# <name> …) afterwards.
# ---------------------------------------------------------------------------
function(fbneo_declare_subsystem name)
  add_library(${name} OBJECT)
  set_target_properties(${name} PROPERTIES
    FOLDER "Subsystems"
    C_STANDARD 99
    C_STANDARD_REQUIRED ON
    CXX_STANDARD 98
    CXX_STANDARD_REQUIRED ON
  )
  target_include_directories(${name} PRIVATE ${FBNEO_PUBLIC_INCLUDE_DIRS})
  fbneo_apply_common_compiler_settings(${name})
endfunction()

# ---------------------------------------------------------------------------
# fbneo_add_exe_generator(
#   NAME    <custom-target-name>
#   EXE     <cmake-executable-target>
#   OUTPUT  <absolute-path-to-output-file>
#   [DEPENDS <extra-file-deps…>]
# )
#
# Builds a small generator executable (EXE) and runs it at build time,
# capturing its stdout into OUTPUT. Creates a named custom target (NAME)
# that downstream targets can depend on.
# Cross-platform: uses cmake -P to avoid shell-redirect portability issues.
# ---------------------------------------------------------------------------
function(fbneo_add_exe_generator)
  set(oneValueArgs NAME EXE OUTPUT)
  set(multiValueArgs DEPENDS)
  cmake_parse_arguments(_feg "" "${oneValueArgs}" "${multiValueArgs}" ${ARGN})

  if(NOT _feg_NAME OR NOT _feg_EXE OR NOT _feg_OUTPUT)
    message(FATAL_ERROR "fbneo_add_exe_generator requires NAME, EXE, and OUTPUT")
  endif()
  if(NOT TARGET "${_feg_EXE}")
    message(FATAL_ERROR "fbneo_add_exe_generator: EXE target '${_feg_EXE}' is not defined yet")
  endif()

  # Write a tiny cmake -P runner script once at configure time so the
  # add_custom_command below stays clean and cross-platform.
  set(_codegen_dir "${CMAKE_BINARY_DIR}/cmake_codegen")
  set(_runner "${_codegen_dir}/run_${_feg_NAME}.cmake")
  file(MAKE_DIRECTORY "${_codegen_dir}")
  file(WRITE "${_runner}" [=[
    get_filename_component(_out_dir "${GEN_OUT}" DIRECTORY)
    file(MAKE_DIRECTORY "${_out_dir}")
    execute_process(
      COMMAND "${GEN_EXE}"
      OUTPUT_FILE "${GEN_OUT}"
      RESULT_VARIABLE _result
    )
    if(NOT _result EQUAL 0)
      message(FATAL_ERROR "Generator '${GEN_EXE}' exited with code ${_result}")
    endif()
    ]=])

  add_custom_command(
    OUTPUT  "${_feg_OUTPUT}"
    COMMAND ${CMAKE_COMMAND}
    -DGEN_EXE=$<TARGET_FILE:${_feg_EXE}>
    -DGEN_OUT=${_feg_OUTPUT}
    -P "${_runner}"
    DEPENDS ${_feg_EXE} ${_feg_DEPENDS}
    COMMENT "Generating ${_feg_OUTPUT}"
    VERBATIM
  )

  add_custom_target(${_feg_NAME} DEPENDS "${_feg_OUTPUT}")
endfunction()

# ---------------------------------------------------------------------------
# fbneo_declare_component(<name> [EXTRA_INCLUDES dir1 dir2 ...])
#
# Declares an OBJECT library for a driver vendor component following the
# FBNeo standard pattern:
#   - Target name:  fbneo_component_<lower-name>
#   - Folder:       Components
#   - Includes:     FBNEO_PUBLIC_INCLUDE_DIRS + current source dir + any extras
#   - Compiler:     fbneo_apply_common_compiler_settings applied
#
# After calling this the caller must:
#   fbneo_add_sources(TARGET fbneo_component_<name> CORE <name> PRIMARY ...)
#   fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}")
#   target_link_libraries(fbneo PRIVATE fbneo_component_<name>)
# ---------------------------------------------------------------------------
function(fbneo_declare_component name)
  set(multiValueArgs EXTRA_INCLUDES)
  cmake_parse_arguments(_fdc "" "" "${multiValueArgs}" ${ARGN})

  string(TOLOWER "${name}" _lname)
  set(_target "fbneo_component_${_lname}")

  # OBJECT libraries require at least one source; generate a stub so the target
  # is always valid even when all real sources are added later via target_sources.
  set(_stub "${CMAKE_CURRENT_BINARY_DIR}/${_lname}_stub.cpp")
  if(NOT EXISTS "${_stub}")
    file(WRITE "${_stub}" "/* auto-generated stub for ${_lname} component */\n")
  endif()
  add_library(${_target} OBJECT "${_stub}")
  set_target_properties(${_target} PROPERTIES FOLDER "Components")
  target_include_directories(${_target} PRIVATE
    ${FBNEO_PUBLIC_INCLUDE_DIRS}
    "${CMAKE_CURRENT_SOURCE_DIR}"
    ${_fdc_EXTRA_INCLUDES}
  )
  fbneo_apply_common_compiler_settings(${_target})
endfunction()

function(fbneo_components)
  set(options DEFAULT_ON)
  set(oneValueArgs DESCRIPTION)
  set(multiValueArgs COMPONENTS)

  cmake_parse_arguments(FBC "${options}" "${oneValueArgs}" "${multiValueArgs}" ${ARGN})

  if(NOT FBC_COMPONENTS)
    set(FBC_COMPONENTS ${FBC_UNPARSED_ARGUMENTS})
  endif()

  if(NOT FBC_COMPONENTS)
    message(FATAL_ERROR "fbneo_components requires at least one component name.")
  endif()

  if(FBC_DEFAULT_ON)
    set(_fbneo_component_default ON)
  else()
    set(_fbneo_component_default OFF)
  endif()

  foreach(_fbneo_component IN LISTS FBC_COMPONENTS)
    string(TOUPPER "${_fbneo_component}" _fbneo_component_upper)
    string(REPLACE "-" "_" _fbneo_component_upper "${_fbneo_component_upper}")
    set(_fbneo_option_name "FBNEO_COMPONENT_${_fbneo_component_upper}")

    if(NOT DEFINED ${_fbneo_option_name})
      if(FBC_DESCRIPTION)
        set(_fbneo_description "${FBC_DESCRIPTION}")
      else()
        set(_fbneo_description "Enable the ${_fbneo_component} FBNeo component.")
      endif()

      option(${_fbneo_option_name} "${_fbneo_description}" ${_fbneo_component_default})
    endif()

    set_property(GLOBAL APPEND PROPERTY FBNEO_REGISTERED_COMPONENTS "${_fbneo_component}")
  endforeach()
endfunction()

function(_fbneo_resolve_component_paths out_var)
  set(_fbneo_resolved_paths)

  foreach(_fbneo_path IN LISTS ARGN)
    if(IS_ABSOLUTE "${_fbneo_path}")
      list(APPEND _fbneo_resolved_paths "${_fbneo_path}")
    else()
      cmake_path(ABSOLUTE_PATH _fbneo_path BASE_DIRECTORY "${CMAKE_CURRENT_SOURCE_DIR}" NORMALIZE OUTPUT_VARIABLE _fbneo_abs_path)
      list(APPEND _fbneo_resolved_paths "${_fbneo_abs_path}")
    endif()
  endforeach()

  set(${out_var} "${_fbneo_resolved_paths}" PARENT_SCOPE)
endfunction()

function(_fbneo_include_component_overlay)
  get_property(_fbneo_overlay_loaded DIRECTORY PROPERTY FBNEO_OS_OVERLAY_LOADED)

  if(_fbneo_overlay_loaded)
    return()
  endif()

  set(_fbneo_overlay "${CMAKE_CURRENT_SOURCE_DIR}/cmake/os-${FBNEO_OS}.cmake")

  if(EXISTS "${_fbneo_overlay}")
    include("${_fbneo_overlay}")
  endif()

  set_property(DIRECTORY PROPERTY FBNEO_OS_OVERLAY_LOADED TRUE)
endfunction()

function(fbneo_add_sources)
  set(oneValueArgs TARGET CORE)
  set(multiValueArgs PRIMARY INCLUDED)

  cmake_parse_arguments(FBAS "" "${oneValueArgs}" "${multiValueArgs}" ${ARGN})

  if(NOT FBAS_TARGET)
    set(FBAS_TARGET fbneo)
  endif()

  if(NOT TARGET "${FBAS_TARGET}")
    message(FATAL_ERROR "fbneo_add_sources requires an existing target. Missing target: ${FBAS_TARGET}")
  endif()

  if(NOT FBAS_CORE)
    message(FATAL_ERROR "fbneo_add_sources requires CORE to be specified.")
  endif()

  _fbneo_include_component_overlay()
  _fbneo_resolve_component_paths(_fbneo_primary_sources ${FBAS_PRIMARY})
  _fbneo_resolve_component_paths(_fbneo_included_sources ${FBAS_INCLUDED})

  if(_fbneo_primary_sources)
    target_sources(${FBAS_TARGET} PRIVATE ${_fbneo_primary_sources})
    set_property(GLOBAL PROPERTY FBNEO_HAS_PRIMARY_SOURCES TRUE)
  endif()

  if(_fbneo_included_sources)
    set_source_files_properties(${_fbneo_included_sources} PROPERTIES HEADER_FILE_ONLY TRUE)
    target_sources(${FBAS_TARGET} PRIVATE ${_fbneo_included_sources})
  endif()

  set(_fbneo_group_name "Core\\${FBAS_CORE}")
  source_group("${_fbneo_group_name}" FILES ${_fbneo_primary_sources} ${_fbneo_included_sources})
endfunction()

# Register a driver source file so it can be included in the aggregated driverlist during
# top-level generation. Components should call this for each d_*.cpp that implements a
# BurnDriver structure for that component.
function(fbneo_register_driver_source drv)
  if(NOT drv)
    message(FATAL_ERROR "fbneo_register_driver_source requires a driver source path")
  endif()
  if(IS_ABSOLUTE "${drv}")
    set(_drv_abs "${drv}")
  else()
    cmake_path(ABSOLUTE_PATH _drv_abs BASE_DIRECTORY "${CMAKE_CURRENT_SOURCE_DIR}" NORMALIZE OUTPUT_VARIABLE _drv_abs)
  endif()
  get_property(_dirs GLOBAL PROPERTY FBNEO_REGISTERED_DRIVER_SRCS)
  list(FIND _dirs "${_drv_abs}" _idx)
  if(_idx EQUAL -1)
    set_property(GLOBAL APPEND PROPERTY FBNEO_REGISTERED_DRIVER_SRCS "${_drv_abs}")
  endif()
endfunction()

# Register a directory so gamelist.pl can scan it for d_*.cpp driver files.
# Prefer this over fbneo_register_driver_source for vendor/component directories:
# it passes a single directory argument to gamelist.pl instead of hundreds of
# individual file paths, avoiding Windows command-line length limits.
function(fbneo_register_driver_dir dir)
  if(NOT dir)
    message(FATAL_ERROR "fbneo_register_driver_dir requires a directory path")
  endif()
  if(IS_ABSOLUTE "${dir}")
    set(_abs "${dir}")
  else()
    cmake_path(ABSOLUTE_PATH _abs BASE_DIRECTORY "${CMAKE_CURRENT_SOURCE_DIR}" NORMALIZE OUTPUT_VARIABLE _abs)
  endif()
  get_property(_dirs GLOBAL PROPERTY FBNEO_REGISTERED_DRIVER_DIRS)
  list(FIND _dirs "${_abs}" _idx)
  if(_idx EQUAL -1)
    set_property(GLOBAL APPEND PROPERTY FBNEO_REGISTERED_DRIVER_DIRS "${_abs}")
  endif()
endfunction()
