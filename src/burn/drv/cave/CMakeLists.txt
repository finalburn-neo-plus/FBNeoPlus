fbneo_components(
  COMPONENTS cave
  DEFAULT_ON
  DESCRIPTION "Enable the cave driver component."
)

if(FBNEO_COMPONENT_CAVE)
  add_library(fbneo_component_cave OBJECT)
  set_target_properties(fbneo_component_cave PROPERTIES FOLDER "Components")
  target_include_directories(fbneo_component_cave PRIVATE ${FBNEO_PUBLIC_INCLUDE_DIRS} "${CMAKE_CURRENT_SOURCE_DIR}" "${FBNEO_SOURCE_ROOT}/cpu/sh4")
  fbneo_apply_common_compiler_settings(fbneo_component_cave)

  fbneo_add_sources(
    TARGET fbneo_component_cave
    CORE cave
    PRIMARY
      cave_palette.cpp
      cave_sprite.cpp
      cave_tile.cpp
      cave.cpp
      d_cv1k.cpp
      d_dodonpachi.cpp
      d_donpachi.cpp
      d_esprade.cpp
      d_feversos.cpp
      d_gaia.cpp
      d_guwange.cpp
      d_hotdogst.cpp
      d_korokoro.cpp
      d_mazinger.cpp
      d_metmqstr.cpp
      d_pwrinst2.cpp
      d_sailormn.cpp
      d_tjumpman.cpp
      d_uopoko.cpp
    INCLUDED
      cave_sprite_render_zoom.h
      cave_sprite_render.h
      cave_tile_render.h
      cave.h
  )

  # Register this directory so driverlist.h generation discovers all d_*.cpp files.
  fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}")

  target_link_libraries(fbneo PRIVATE fbneo_component_cave)
endif()
