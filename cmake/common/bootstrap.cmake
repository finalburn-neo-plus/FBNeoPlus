include_guard(GLOBAL)

file(REAL_PATH "${CMAKE_CURRENT_LIST_DIR}/../.." FBNEO_ROOT_DIR)

set(FBNEO_SOURCE_ROOT "${FBNEO_ROOT_DIR}/src")
set(FBNEO_GENERATED_DIR "${CMAKE_BINARY_DIR}/generated")

file(MAKE_DIRECTORY "${FBNEO_GENERATED_DIR}")

# Helper function to add generated-file build steps driven by scripts (Perl or otherwise).
# Usage: fbneo_add_generated_file(<OUT> <SCRIPT> <ARGS...>)
function(fbneo_add_generated_file OUT SCRIPT)
	set(options)
	set(oneValueArgs)
	set(multiValueArgs ARGS DEPENDS TARGET_NAME)
	cmake_parse_arguments(_gen "${options}" "${oneValueArgs}" "${multiValueArgs}" "${ARGN}")

	if(NOT SCRIPT)
		message(FATAL_ERROR "fbneo_add_generated_file requires SCRIPT and OUT parameters")
	endif()

	set(_out ${OUT})
	set(_script ${SCRIPT})

	add_custom_command(
		OUTPUT "${_out}"
		COMMAND ${CMAKE_COMMAND} -E echo "Generating ${_out}..."
		COMMAND ${_script} ${_gen_ARGS}
		DEPENDS ${_gen_DEPENDS}
		WORKING_DIRECTORY "${CMAKE_SOURCE_DIR}"
		COMMENT "Generating ${_out} via ${_script}"
		VERBATIM
	)

	if(_gen_TARGET_NAME)
		add_custom_target(${_gen_TARGET_NAME} ALL DEPENDS "${_out}")
	else()
		# Create a fallback target name based on the output filename
		get_filename_component(_bn "${_out}" NAME)
		string(REPLACE "." "_" _tname "gen_${_bn}")
		add_custom_target(${_tname} ALL DEPENDS "${_out}")
	endif()
endfunction()

set(FBNEO_PUBLIC_INCLUDE_DIRS
	"${FBNEO_SOURCE_ROOT}"
	"${FBNEO_SOURCE_ROOT}/burn"
	"${FBNEO_SOURCE_ROOT}/burn/devices"
	"${FBNEO_SOURCE_ROOT}/burn/snd"
	"${FBNEO_SOURCE_ROOT}/burner"
	"${FBNEO_SOURCE_ROOT}/cpu"
	"${FBNEO_SOURCE_ROOT}/dep"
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

# Reset the registered driver source list on each configure pass to avoid stale entries
set_property(GLOBAL PROPERTY FBNEO_REGISTERED_DRIVER_SRCS "")

find_program(PERL_EXECUTABLE perl)

# Generate a windres-friendly version of app.rc for GNU windres
if(PERL_EXECUTABLE)
	set(_app_rc_in "${FBNEO_SOURCE_ROOT}/burner/win32/app.rc")
	set(_app_gnuc_out "${FBNEO_GENERATED_DIR}/app_gnuc.rc")
	if(EXISTS "${_app_rc_in}")
		fbneo_add_generated_file("${_app_gnuc_out}" "${PERL_EXECUTABLE}" ARGS "${FBNEO_SOURCE_ROOT}/dep/scripts/fixrc.pl" "${_app_rc_in}" -o "${_app_gnuc_out}" DEPENDS "${FBNEO_SOURCE_ROOT}/dep/scripts/fixrc.pl" "${_app_rc_in}" TARGET_NAME fbneo_generate_app_gnuc)
	endif()
else()
	message(WARNING "Perl not found. app_gnuc.rc will not be auto-generated; resource compilation may fail.")
endif()

# Generate build_details.h with compiler/date metadata for Win32 resources
set(_fbneo_build_cpu "X86")
if(CMAKE_SIZEOF_VOID_P EQUAL 8)
	set(_fbneo_build_cpu "X64")
endif()

set(_fbneo_build_char "Unicode")
set(_fbneo_build_comp "${CMAKE_CXX_COMPILER_ID} ${CMAKE_CXX_COMPILER_VERSION}")

set(_fbneo_build_details "${FBNEO_GENERATED_DIR}/build_details.h")
file(WRITE "${_fbneo_build_details}" "/* Auto-generated build details */\n")
file(APPEND "${_fbneo_build_details}" "#pragma once\n")
file(APPEND "${_fbneo_build_details}" "#define MAKE_STRING_2(s) #s\n")
file(APPEND "${_fbneo_build_details}" "#define MAKE_STRING(s) MAKE_STRING_2(s)\n")
file(APPEND "${_fbneo_build_details}" "#define BUILD_TIME __TIME__\n")
file(APPEND "${_fbneo_build_details}" "#define BUILD_DATE __DATE__\n")
file(APPEND "${_fbneo_build_details}" "#define BUILD_CHAR ${_fbneo_build_char}\n")
file(APPEND "${_fbneo_build_details}" "#define BUILD_CPU ${_fbneo_build_cpu}\n")
file(APPEND "${_fbneo_build_details}" "#define BUILD_COMP ${_fbneo_build_comp}\n")

# Generate driverlist.h from registered driver source files (registered via fbneo_register_driver_source)
get_property(_fbneo_registered_driver_srcs GLOBAL PROPERTY FBNEO_REGISTERED_DRIVER_SRCS)
if(_fbneo_registered_driver_srcs)
	if(PERL_EXECUTABLE)
		# Build the argument list and dependencies for the gamelist generation
		set(_gen_args -o "${FBNEO_GENERATED_DIR}/driverlist.h" -l "${FBNEO_GENERATED_DIR}/gamelist.txt")
		set(_gen_deps "${FBNEO_SOURCE_ROOT}/dep/scripts/gamelist.pl")
		foreach(_drv IN LISTS _fbneo_registered_driver_srcs)
			list(APPEND _gen_args "${_drv}")
			list(APPEND _gen_deps "${_drv}")
		endforeach()

		# Use helper to create the custom command that invokes Perl to generate driverlist.h
		fbneo_add_generated_file("${FBNEO_GENERATED_DIR}/driverlist.h" "${PERL_EXECUTABLE}" ARGS "${FBNEO_SOURCE_ROOT}/dep/scripts/gamelist.pl" ${_gen_args} DEPENDS ${_gen_deps} TARGET_NAME fbneo_generate_driverlist)
	else()
		message(WARNING "Perl not found. driverlist.h will not be auto-generated; builds may fail if generated headers are missing.")
	endif()
endif()


# Bootstrap helper: generate only the minimal support symbols required when the real frontend
# is not available. The stubbed main() is no longer generated; full Win32 frontend is used on
# Windows targets instead.
function(fbneo_enable_bootstrap_stub target)
	set(_support_source "${FBNEO_GENERATED_DIR}/fbneo_bootstrap_support.cpp")

	file(WRITE "${_support_source}" [=[
#include "burnint.h"

#ifndef __LIBRETRO__
static INT32 __cdecl FBNeoBootstrapPrint(INT32, TCHAR*, ...)
{
	return 0;
}

INT32 (__cdecl *bprintf)(INT32, TCHAR*, ...) = FBNeoBootstrapPrint;
#endif

INT32 (__cdecl *BurnAcb)(struct BurnArea*) = nullptr;
]=])

	target_sources(${target} PRIVATE "${_support_source}")
	source_group("Bootstrap" FILES "${_support_source}")
endfunction()
