fbneo_components(
  COMPONENTS spectrum
  DEFAULT_ON
  DESCRIPTION "Enable the spectrum driver component."
)

if(FBNEO_COMPONENT_SPECTRUM)
  add_library(fbneo_component_spectrum OBJECT)
  set_target_properties(fbneo_component_spectrum PROPERTIES FOLDER "Components")
  target_include_directories(fbneo_component_spectrum PRIVATE ${FBNEO_PUBLIC_INCLUDE_DIRS} "${CMAKE_CURRENT_SOURCE_DIR}")
  fbneo_apply_common_compiler_settings(fbneo_component_spectrum)

  fbneo_add_sources(
    TARGET fbneo_component_spectrum
    CORE spectrum
    PRIMARY
      spectrum.cpp
      d_spectrum.cpp
    INCLUDED
      spectrum.h
  )

  # Register this directory so driverlist.h generation discovers all d_*.cpp files.
  fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}")

  target_link_libraries(fbneo PRIVATE fbneo_component_spectrum)
endif()
