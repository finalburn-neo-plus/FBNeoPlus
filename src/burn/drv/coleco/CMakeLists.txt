fbneo_components(
  COMPONENTS coleco
  DEFAULT_ON
  DESCRIPTION "Enable the coleco driver component."
)

if(FBNEO_COMPONENT_COLECO)
  add_library(fbneo_component_coleco OBJECT)
  set_target_properties(fbneo_component_coleco PROPERTIES FOLDER "Components")
  target_include_directories(fbneo_component_coleco PRIVATE ${FBNEO_PUBLIC_INCLUDE_DIRS} "${CMAKE_CURRENT_SOURCE_DIR}")
  fbneo_apply_common_compiler_settings(fbneo_component_coleco)

  fbneo_add_sources(
    TARGET fbneo_component_coleco
    CORE coleco
    PRIMARY
      d_coleco.cpp
  )

  # Register this directory so driverlist.h generation discovers all d_*.cpp files.
  fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}")

  target_link_libraries(fbneo PRIVATE fbneo_component_coleco)
endif()
