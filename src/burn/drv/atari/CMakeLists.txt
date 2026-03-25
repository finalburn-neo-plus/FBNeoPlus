fbneo_components(
  COMPONENTS atari
  DEFAULT_ON
  DESCRIPTION "Enable the atari driver component."
)

if(FBNEO_COMPONENT_ATARI)
  add_library(fbneo_component_atari OBJECT)
  set_target_properties(fbneo_component_atari PROPERTIES FOLDER "Components")
  target_include_directories(fbneo_component_atari PRIVATE ${FBNEO_PUBLIC_INCLUDE_DIRS} "${CMAKE_CURRENT_SOURCE_DIR}")
  fbneo_apply_common_compiler_settings(fbneo_component_atari)

  fbneo_add_sources(
    TARGET fbneo_component_atari
    CORE atari
    PRIMARY
      d_akkaarrh.cpp
      d_arcadecl.cpp
      d_atarig1.cpp
      d_badlands.cpp
      d_batman.cpp
      d_blstroid.cpp
      d_eprom.cpp
      d_gauntlet.cpp
      d_klax.cpp
      d_marblmd2.cpp
      d_missile.cpp
      d_offtwall.cpp
      d_rampart.cpp
      d_relief.cpp
      d_shuuz.cpp
      d_skullxbo.cpp
      d_thunderj.cpp
      d_toobin.cpp
      d_vindictr.cpp
      d_xybots.cpp
  )

  # Register this directory so driverlist.h generation discovers all d_*.cpp files.
  fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}")

  target_link_libraries(fbneo PRIVATE fbneo_component_atari)
endif()
