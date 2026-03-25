fbneo_components(
  COMPONENTS megadrive
  DEFAULT_ON
  DESCRIPTION "Enable the megadrive driver component."
)

if(FBNEO_COMPONENT_MEGADRIVE)
  add_library(fbneo_component_megadrive OBJECT)
  set_target_properties(fbneo_component_megadrive PROPERTIES FOLDER "Components")
  target_include_directories(fbneo_component_megadrive PRIVATE ${FBNEO_PUBLIC_INCLUDE_DIRS} "${CMAKE_CURRENT_SOURCE_DIR}")
  fbneo_apply_common_compiler_settings(fbneo_component_megadrive)

  fbneo_add_sources(
    TARGET fbneo_component_megadrive
    CORE megadrive
    PRIMARY
      megadrive.cpp
      stm95.cpp
      d_mdarcbl.cpp
      d_megadrive.cpp
    INCLUDED
      megadrive.h
      paprium.h
  )

  # Register this directory so driverlist.h generation discovers all d_*.cpp files.
  fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}")

  target_link_libraries(fbneo PRIVATE fbneo_component_megadrive)
endif()
