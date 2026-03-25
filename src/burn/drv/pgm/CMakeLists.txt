fbneo_components(
  COMPONENTS pgm
  DEFAULT_ON
  DESCRIPTION "Enable the pgm driver component."
)

if(FBNEO_COMPONENT_PGM)
  add_library(fbneo_component_pgm OBJECT)
  set_target_properties(fbneo_component_pgm PROPERTIES FOLDER "Components")
  target_include_directories(fbneo_component_pgm PRIVATE ${FBNEO_PUBLIC_INCLUDE_DIRS} "${CMAKE_CURRENT_SOURCE_DIR}")
  fbneo_apply_common_compiler_settings(fbneo_component_pgm)

  fbneo_add_sources(
    TARGET fbneo_component_pgm
    CORE pgm
    PRIMARY
      pgm_asic25.cpp
      pgm_asic27a_type1.cpp
      pgm_asic27a_type2.cpp
      pgm_asic27a_type3.cpp
      pgm_asic3.cpp
      pgm_crypt.cpp
      pgm_draw.cpp
      pgm_run.cpp
      d_pgm.cpp
    INCLUDED
      pgm.h
  )

  # Register this directory so driverlist.h generation discovers all d_*.cpp files.
  fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}")

  target_link_libraries(fbneo PRIVATE fbneo_component_pgm)
endif()
