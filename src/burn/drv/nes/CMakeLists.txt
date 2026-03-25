fbneo_components(
  COMPONENTS nes
  DEFAULT_ON
  DESCRIPTION "Enable the nes driver component."
)

if(FBNEO_COMPONENT_NES)
  add_library(fbneo_component_nes OBJECT)
  set_target_properties(fbneo_component_nes PROPERTIES FOLDER "Components")
  target_include_directories(fbneo_component_nes PRIVATE ${FBNEO_PUBLIC_INCLUDE_DIRS} "${CMAKE_CURRENT_SOURCE_DIR}")
  fbneo_apply_common_compiler_settings(fbneo_component_nes)

  fbneo_add_sources(
    TARGET fbneo_component_nes
    CORE nes
    PRIMARY
      nes.cpp
      d_nes.cpp
    INCLUDED
      nes.h
  )

  # Register this directory so driverlist.h generation discovers all d_*.cpp files.
  fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}")

  target_link_libraries(fbneo PRIVATE fbneo_component_nes)
endif()
