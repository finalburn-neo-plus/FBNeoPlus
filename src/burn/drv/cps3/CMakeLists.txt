fbneo_components(
  COMPONENTS cps3
  DEFAULT_ON
  DESCRIPTION "Enable the cps3 driver component."
)

if(FBNEO_COMPONENT_CPS3)
  add_library(fbneo_component_cps3 OBJECT)
  set_target_properties(fbneo_component_cps3 PROPERTIES FOLDER "Components")
  target_include_directories(fbneo_component_cps3 PRIVATE ${FBNEO_PUBLIC_INCLUDE_DIRS} "${CMAKE_CURRENT_SOURCE_DIR}")
  fbneo_apply_common_compiler_settings(fbneo_component_cps3)

  fbneo_add_sources(
    TARGET fbneo_component_cps3
    CORE cps3
    PRIMARY
      cps3run.cpp
      cps3snd.cpp
      d_cps3.cpp
    INCLUDED
      cps3.h
  )

  # Register this directory so driverlist.h generation discovers all d_*.cpp files.
  fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}")

  target_link_libraries(fbneo PRIVATE fbneo_component_cps3)
endif()
