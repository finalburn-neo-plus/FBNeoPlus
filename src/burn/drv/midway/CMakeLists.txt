fbneo_components(
  COMPONENTS midway
  DEFAULT_ON
  DESCRIPTION "Enable the midway driver component."
)

if(FBNEO_COMPONENT_MIDWAY)
  add_library(fbneo_component_midway OBJECT)
  set_target_properties(fbneo_component_midway PROPERTIES FOLDER "Components")
  target_include_directories(fbneo_component_midway PRIVATE ${FBNEO_PUBLIC_INCLUDE_DIRS} "${CMAKE_CURRENT_SOURCE_DIR}")
  fbneo_apply_common_compiler_settings(fbneo_component_midway)

  fbneo_add_sources(
    TARGET fbneo_component_midway
    CORE midway
    PRIMARY
      dcs2k.cpp
      ide.cpp
      midtunit.cpp
      midwayic.cpp
      midwunit.cpp
      narc_sound.cpp
      williams_adpcm.cpp
      williams_cvsd.cpp
      yawdim_sound.cpp
      d_kinst.cpp
      d_tunit.cpp
      d_wunit.cpp
      d_xunit.cpp
      d_yunit.cpp
    INCLUDED
      dcs2k.h
      ide.h
      midtunit_dma.h
      midtunit.h
      midwayic.h
      midwunit.h
      narc_sound.h
      williams_adpcm.h
      williams_cvsd.h
      yawdim_sound.h
  )

  # Register this directory so driverlist.h generation discovers all d_*.cpp files.
  fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}")

  target_link_libraries(fbneo PRIVATE fbneo_component_midway)
endif()
