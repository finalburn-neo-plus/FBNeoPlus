fbneo_components(
  COMPONENTS pce
  DEFAULT_ON
  DESCRIPTION "Enable the pce driver component."
)

if(FBNEO_COMPONENT_PCE)
  add_library(fbneo_component_pce OBJECT)
  set_target_properties(fbneo_component_pce PROPERTIES FOLDER "Components")
  target_include_directories(fbneo_component_pce PRIVATE ${FBNEO_PUBLIC_INCLUDE_DIRS} "${CMAKE_CURRENT_SOURCE_DIR}")
  fbneo_apply_common_compiler_settings(fbneo_component_pce)

  fbneo_add_sources(
    TARGET fbneo_component_pce
    CORE pce
    PRIMARY
      pce.cpp
      d_pce.cpp
    INCLUDED
      pce.h
  )

  # Register this directory so driverlist.h generation discovers all d_*.cpp files.
  fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}")

  target_link_libraries(fbneo PRIVATE fbneo_component_pce)
endif()
