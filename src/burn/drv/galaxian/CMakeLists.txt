fbneo_components(
  COMPONENTS galaxian
  DEFAULT_ON
  DESCRIPTION "Enable the galaxian driver component."
)

if(FBNEO_COMPONENT_GALAXIAN)
  add_library(fbneo_component_galaxian OBJECT)
  set_target_properties(fbneo_component_galaxian PROPERTIES FOLDER "Components")
  target_include_directories(fbneo_component_galaxian PRIVATE ${FBNEO_PUBLIC_INCLUDE_DIRS} "${CMAKE_CURRENT_SOURCE_DIR}")
  fbneo_apply_common_compiler_settings(fbneo_component_galaxian)

  fbneo_add_sources(
    TARGET fbneo_component_galaxian
    CORE galaxian
    PRIMARY
      gal_gfx.cpp
      gal_run.cpp
      gal_sound.cpp
      gal_stars.cpp
      d_galaxian.cpp
    INCLUDED
      gal.h
  )

  # Register this directory so driverlist.h generation discovers all d_*.cpp files.
  fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}")

  target_link_libraries(fbneo PRIVATE fbneo_component_galaxian)
endif()
