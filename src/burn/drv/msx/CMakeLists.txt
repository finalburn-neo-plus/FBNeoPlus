fbneo_components(
  COMPONENTS msx
  DEFAULT_ON
  DESCRIPTION "Enable the msx driver component."
)

if(FBNEO_COMPONENT_MSX)
  add_library(fbneo_component_msx OBJECT)
  set_target_properties(fbneo_component_msx PROPERTIES FOLDER "Components")
  target_include_directories(fbneo_component_msx PRIVATE ${FBNEO_PUBLIC_INCLUDE_DIRS} "${CMAKE_CURRENT_SOURCE_DIR}")
  fbneo_apply_common_compiler_settings(fbneo_component_msx)

  fbneo_add_sources(
    TARGET fbneo_component_msx
    CORE msx
    PRIMARY
      d_msx.cpp
  )

  # Register this directory so driverlist.h generation discovers all d_*.cpp files.
  fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}")

  target_link_libraries(fbneo PRIVATE fbneo_component_msx)
endif()
