fbneo_components(
  DEFAULT_ON
  COMPONENTS m68k
  DESCRIPTION "Enable the Musashi MC68000 component."
)

if(FBNEO_COMPONENT_M68K)
  set(_fbneo_m68k_generated_dir "${FBNEO_GENERATED_DIR}/m68k")

  file(MAKE_DIRECTORY "${_fbneo_m68k_generated_dir}")

  add_executable(fbneo-m68kmake EXCLUDE_FROM_ALL m68kmake.c)
  set_target_properties(fbneo-m68kmake PROPERTIES FOLDER "Tools")
  target_include_directories(fbneo-m68kmake PRIVATE ${FBNEO_PUBLIC_INCLUDE_DIRS})
  fbneo_apply_common_compiler_settings(fbneo-m68kmake)

  add_custom_command(
    OUTPUT
    "${_fbneo_m68k_generated_dir}/m68kops.c"
    "${_fbneo_m68k_generated_dir}/m68kops.h"
    COMMAND "$<TARGET_FILE:fbneo-m68kmake>" "${_fbneo_m68k_generated_dir}/" "${CMAKE_CURRENT_SOURCE_DIR}/m68k_in.c"
    DEPENDS
    fbneo-m68kmake
    "${CMAKE_CURRENT_SOURCE_DIR}/m68k_in.c"
    COMMENT "Generating Musashi opcode tables"
    VERBATIM
  )

  add_custom_target(fbneo_generate_m68kops
    DEPENDS
    "${_fbneo_m68k_generated_dir}/m68kops.c"
    "${_fbneo_m68k_generated_dir}/m68kops.h"
  )

  fbneo_declare_subsystem(fbneo_cpu_m68k)
  target_include_directories(fbneo_cpu_m68k PRIVATE
    "${CMAKE_CURRENT_SOURCE_DIR}"
    "${_fbneo_m68k_generated_dir}"
  )
  add_dependencies(fbneo_cpu_m68k fbneo_generate_m68kops)

  set(_fbneo_m68k_primary_sources
    "${CMAKE_CURRENT_SOURCE_DIR}/../m68000_intf.cpp"
    m68kcpu.c
    "${_fbneo_m68k_generated_dir}/m68kops.c"
  )

  if(CMAKE_CONFIGURATION_TYPES)
    list(APPEND _fbneo_m68k_primary_sources $<$<CONFIG:Debug>:m68kdasm.c>)
  elseif(CMAKE_BUILD_TYPE STREQUAL "Debug")
    list(APPEND _fbneo_m68k_primary_sources m68kdasm.c)
  endif()

  fbneo_add_sources(
    TARGET fbneo_cpu_m68k
    CORE m68k
    PRIMARY ${_fbneo_m68k_primary_sources}
    INCLUDED
    "${CMAKE_CURRENT_SOURCE_DIR}/../m68000_intf.h"
    "${CMAKE_CURRENT_SOURCE_DIR}/../m68000_debug.h"
    m68k.h
    m68kconf.h
    m68kcpu.h
    "${_fbneo_m68k_generated_dir}/m68kops.h"
  )
endif()
