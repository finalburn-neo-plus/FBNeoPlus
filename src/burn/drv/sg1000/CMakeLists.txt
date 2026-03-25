fbneo_components(
  COMPONENTS sg1000
  DEFAULT_ON
  DESCRIPTION "Enable the sg1000 driver component."
)

if(FBNEO_COMPONENT_SG1000)
  add_library(fbneo_component_sg1000 OBJECT)
  set_target_properties(fbneo_component_sg1000 PROPERTIES FOLDER "Components")
  target_include_directories(fbneo_component_sg1000 PRIVATE ${FBNEO_PUBLIC_INCLUDE_DIRS} "${CMAKE_CURRENT_SOURCE_DIR}")
  fbneo_apply_common_compiler_settings(fbneo_component_sg1000)

  fbneo_add_sources(
    TARGET fbneo_component_sg1000
    CORE sg1000
    PRIMARY
      d_sg1000.cpp
  )

  # Register this directory so driverlist.h generation discovers all d_*.cpp files.
  fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}")

  target_link_libraries(fbneo PRIVATE fbneo_component_sg1000)
endif()
