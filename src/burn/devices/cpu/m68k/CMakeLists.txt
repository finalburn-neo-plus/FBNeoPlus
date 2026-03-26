# Musashi MC68000 core — code-gen required.
fbneo_components(
	COMPONENTS m68k
	DEFAULT_ON
	DESCRIPTION "Musashi MC68000 CPU core."
)

if(FBNEO_COMPONENT_M68K)
	set(_m68k_gen_dir "${FBNEO_GENERATED_DIR}/m68k")
	file(MAKE_DIRECTORY "${_m68k_gen_dir}")

	add_executable(fbneo-m68kmake EXCLUDE_FROM_ALL
		"${CMAKE_CURRENT_SOURCE_DIR}/m68kmake.c")
	set_target_properties(fbneo-m68kmake PROPERTIES FOLDER "Tools")
	target_include_directories(fbneo-m68kmake PRIVATE ${FBNEO_PUBLIC_INCLUDE_DIRS})
	fbneo_apply_common_compiler_settings(fbneo-m68kmake)

	add_custom_command(
		OUTPUT
			"${_m68k_gen_dir}/m68kops.c"
			"${_m68k_gen_dir}/m68kops.h"
		COMMAND "$<TARGET_FILE:fbneo-m68kmake>" "${_m68k_gen_dir}/" "${CMAKE_CURRENT_SOURCE_DIR}/m68k_in.c"
		DEPENDS
			fbneo-m68kmake
			"${CMAKE_CURRENT_SOURCE_DIR}/m68k_in.c"
		COMMENT "Generating Musashi opcode tables"
		VERBATIM
	)
	add_custom_target(fbneo_generate_m68kops
		DEPENDS
			"${_m68k_gen_dir}/m68kops.c"
			"${_m68k_gen_dir}/m68kops.h"
	)

	fbneo_declare_subsystem(fbneo_cpu_m68k)
	target_include_directories(fbneo_cpu_m68k PRIVATE
		"${CMAKE_CURRENT_SOURCE_DIR}"
		"${_m68k_gen_dir}"
	)
	add_dependencies(fbneo_cpu_m68k fbneo_generate_m68kops)

	set(_m68k_srcs
		"${CMAKE_CURRENT_SOURCE_DIR}/m68000_intf.cpp"
		"${CMAKE_CURRENT_SOURCE_DIR}/m68kcpu.c"
		"${_m68k_gen_dir}/m68kops.c"
	)
	if(CMAKE_CONFIGURATION_TYPES)
		list(APPEND _m68k_srcs $<$<CONFIG:Debug>:"${CMAKE_CURRENT_SOURCE_DIR}/m68kdasm.c">)
	elseif(CMAKE_BUILD_TYPE STREQUAL "Debug")
		list(APPEND _m68k_srcs "${CMAKE_CURRENT_SOURCE_DIR}/m68kdasm.c")
	endif()

	fbneo_add_sources(
		TARGET fbneo_cpu_m68k
		CORE cpu-m68k
		PRIMARY ${_m68k_srcs}
		INCLUDED
			"${CMAKE_CURRENT_SOURCE_DIR}/m68000_intf.h"
			"${CMAKE_CURRENT_SOURCE_DIR}/m68000_debug.h"
			"${CMAKE_CURRENT_SOURCE_DIR}/m68k.h"
			"${CMAKE_CURRENT_SOURCE_DIR}/m68kconf.h"
			"${CMAKE_CURRENT_SOURCE_DIR}/m68kcpu.h"
			"${_m68k_gen_dir}/m68kops.h"
	)
endif()
