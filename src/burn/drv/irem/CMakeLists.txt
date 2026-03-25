fbneo_components(
  COMPONENTS irem
  DEFAULT_ON
  DESCRIPTION "Enable the irem driver component."
)

if(FBNEO_COMPONENT_IREM)
  add_library(fbneo_component_irem OBJECT)
  set_target_properties(fbneo_component_irem PROPERTIES FOLDER "Components")
  target_include_directories(fbneo_component_irem PRIVATE ${FBNEO_PUBLIC_INCLUDE_DIRS} "${CMAKE_CURRENT_SOURCE_DIR}" "${FBNEO_SOURCE_ROOT}/cpu/i8051" "${FBNEO_SOURCE_ROOT}/cpu/i8039")
  fbneo_apply_common_compiler_settings(fbneo_component_irem)

  fbneo_add_sources(
    TARGET fbneo_component_irem
    CORE irem
    PRIMARY
      irem_cpu.cpp
      irem_sound.cpp
      d_m107.cpp
      d_m52.cpp
      d_m57.cpp
      d_m58.cpp
      d_m62.cpp
      d_m63.cpp
      d_m72.cpp
      d_m90.cpp
      d_m92.cpp
      d_vigilant.cpp
    INCLUDED
      irem_cpu.h
      irem_sound.h
  )

  # Register this directory so driverlist.h generation discovers all d_*.cpp files.
  fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}")

  target_link_libraries(fbneo PRIVATE fbneo_component_irem)
endif()
