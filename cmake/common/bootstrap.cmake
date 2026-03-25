include_guard(GLOBAL)

file(REAL_PATH "${CMAKE_CURRENT_LIST_DIR}/../.." FBNEO_ROOT_DIR)

set(FBNEO_SOURCE_ROOT "${FBNEO_ROOT_DIR}/src")
set(FBNEO_GENERATED_DIR "${CMAKE_BINARY_DIR}/generated")

file(MAKE_DIRECTORY "${FBNEO_GENERATED_DIR}")

# Helper function to add generated-file build steps driven by scripts (Perl or otherwise).
# Usage: fbneo_add_generated_file(<OUT> <SCRIPT> ARGS <...> [DEPENDS <...>] [TARGET_NAME <name>])
function(fbneo_add_generated_file OUT SCRIPT)
  set(options)
  set(oneValueArgs)
  set(multiValueArgs ARGS DEPENDS TARGET_NAME)
  cmake_parse_arguments(_gen "${options}" "${oneValueArgs}" "${multiValueArgs}" "${ARGN}")

  if(NOT SCRIPT)
    message(FATAL_ERROR "fbneo_add_generated_file requires SCRIPT and OUT parameters")
  endif()

  add_custom_command(
    OUTPUT "${OUT}"
    COMMAND ${CMAKE_COMMAND} -E echo "Generating ${OUT}..."
    COMMAND ${SCRIPT} ${_gen_ARGS}
    DEPENDS ${_gen_DEPENDS}
    WORKING_DIRECTORY "${CMAKE_SOURCE_DIR}"
    COMMENT "Generating ${OUT} via ${SCRIPT}"
    VERBATIM
  )

  if(_gen_TARGET_NAME)
    add_custom_target(${_gen_TARGET_NAME} ALL DEPENDS "${OUT}")
  else()
    get_filename_component(_bn "${OUT}" NAME)
    string(REPLACE "." "_" _tname "gen_${_bn}")
    add_custom_target(${_tname} ALL DEPENDS "${OUT}")
  endif()
endfunction()

set(FBNEO_PUBLIC_INCLUDE_DIRS
  "${FBNEO_SOURCE_ROOT}"
  "${FBNEO_SOURCE_ROOT}/burn"
  "${FBNEO_SOURCE_ROOT}/burn/devices"
  "${FBNEO_SOURCE_ROOT}/burn/snd"
  "${FBNEO_SOURCE_ROOT}/burner"
  "${FBNEO_SOURCE_ROOT}/cpu"
  # CPU subdirectories whose own headers (e.g. m6805.h, z180.h) are included by the _intf.h
  # files that live in src/cpu/ — all must be visible globally to avoid transitive-include failures.
  "${FBNEO_SOURCE_ROOT}/cpu/hmcs40"
  "${FBNEO_SOURCE_ROOT}/cpu/i8051"
  "${FBNEO_SOURCE_ROOT}/cpu/i8085"
  "${FBNEO_SOURCE_ROOT}/cpu/m377"
  "${FBNEO_SOURCE_ROOT}/cpu/m6805"
  "${FBNEO_SOURCE_ROOT}/cpu/sh4"
  "${FBNEO_SOURCE_ROOT}/cpu/tms32010"
  "${FBNEO_SOURCE_ROOT}/cpu/tlcs900"
  "${FBNEO_SOURCE_ROOT}/cpu/upd7810"
  "${FBNEO_SOURCE_ROOT}/cpu/v60"
  "${FBNEO_SOURCE_ROOT}/cpu/z180"
  "${FBNEO_SOURCE_ROOT}/dep"
  "${FBNEO_SOURCE_ROOT}/dep/generated"
  "${FBNEO_SOURCE_ROOT}/dep/kaillera/client"
  "${FBNEO_SOURCE_ROOT}/dep/libs/lua"
  "${FBNEO_SOURCE_ROOT}/dep/libs/libspng"
  "${FBNEO_SOURCE_ROOT}/dep/libs/lib7z"
  "${FBNEO_SOURCE_ROOT}/dep/libs/zlib"
  "${FBNEO_SOURCE_ROOT}/dep/libs/dr_libs"
  "${FBNEO_SOURCE_ROOT}/dep/mingw/include"
  "${FBNEO_SOURCE_ROOT}/dep/mingw/include/directx9"
  "${FBNEO_SOURCE_ROOT}/dep/mingw/include/xaudio2"
  "${FBNEO_SOURCE_ROOT}/burner/win32"
  "${FBNEO_SOURCE_ROOT}/intf"
  "${FBNEO_SOURCE_ROOT}/intf/input"
  "${FBNEO_SOURCE_ROOT}/intf/cd"
  "${FBNEO_SOURCE_ROOT}/intf/audio"
  "${FBNEO_SOURCE_ROOT}/intf/video"
  "${FBNEO_SOURCE_ROOT}/intf/video/scalers"
  "${FBNEO_SOURCE_ROOT}/intf/video/win32"
  "${FBNEO_SOURCE_ROOT}/intf/perfcount"
  "${FBNEO_GENERATED_DIR}"
  CACHE INTERNAL "Shared FBNeo include directories"
)

# Reset the registered driver source list on each configure pass to avoid stale entries.
set_property(GLOBAL PROPERTY FBNEO_REGISTERED_DRIVER_SRCS "")

find_program(PERL_EXECUTABLE perl)

# Generate a windres-compatible version of app.rc for GNU windres (Windows/MinGW builds).
if(PERL_EXECUTABLE)
  set(_app_rc_in  "${FBNEO_SOURCE_ROOT}/burner/win32/app.rc")
  set(_app_gnuc_out "${FBNEO_GENERATED_DIR}/app_gnuc.rc")
  if(EXISTS "${_app_rc_in}")
    fbneo_add_generated_file(
      "${_app_gnuc_out}"
      "${PERL_EXECUTABLE}"
      ARGS    "${FBNEO_SOURCE_ROOT}/dep/scripts/fixrc.pl" "${_app_rc_in}" -o "${_app_gnuc_out}"
      DEPENDS "${FBNEO_SOURCE_ROOT}/dep/scripts/fixrc.pl" "${_app_rc_in}"
      TARGET_NAME fbneo_generate_app_gnuc
    )
  endif()
else()
  message(WARNING "Perl not found. app_gnuc.rc will not be auto-generated; resource compilation may fail.")
endif()

# Generate build_details.h with compiler/date metadata for Win32 resource scripts.
set(_fbneo_build_cpu "X86")
if(CMAKE_SIZEOF_VOID_P EQUAL 8)
  set(_fbneo_build_cpu "X64")
endif()
set(_fbneo_build_char "Unicode")
set(_fbneo_build_comp "${CMAKE_CXX_COMPILER_ID} ${CMAKE_CXX_COMPILER_VERSION}")
set(_fbneo_build_details "${FBNEO_GENERATED_DIR}/build_details.h")
file(WRITE  "${_fbneo_build_details}" "/* Auto-generated build details */\n")
file(APPEND "${_fbneo_build_details}" "#pragma once\n")
file(APPEND "${_fbneo_build_details}" "#define MAKE_STRING_2(s) #s\n")
file(APPEND "${_fbneo_build_details}" "#define MAKE_STRING(s) MAKE_STRING_2(s)\n")
file(APPEND "${_fbneo_build_details}" "#define BUILD_TIME __TIME__\n")
file(APPEND "${_fbneo_build_details}" "#define BUILD_DATE __DATE__\n")
file(APPEND "${_fbneo_build_details}" "#define BUILD_CHAR ${_fbneo_build_char}\n")
file(APPEND "${_fbneo_build_details}" "#define BUILD_CPU ${_fbneo_build_cpu}\n")
file(APPEND "${_fbneo_build_details}" "#define BUILD_COMP ${_fbneo_build_comp}\n")
