fbneo_components(
  COMPONENTS psikyo
  DEFAULT_ON
  DESCRIPTION "Enable the psikyo driver component."
)

if(FBNEO_COMPONENT_PSIKYO)
  add_library(fbneo_component_psikyo OBJECT)
  set_target_properties(fbneo_component_psikyo PROPERTIES FOLDER "Components")
  target_include_directories(fbneo_component_psikyo PRIVATE ${FBNEO_PUBLIC_INCLUDE_DIRS} "${CMAKE_CURRENT_SOURCE_DIR}")
  fbneo_apply_common_compiler_settings(fbneo_component_psikyo)

  fbneo_add_sources(
    TARGET fbneo_component_psikyo
    CORE psikyo
    PRIMARY
      psikyo_palette.cpp
      psikyo_sprite.cpp
      psikyo_tile.cpp
      psikyosh_render.cpp
      d_psikyo.cpp
      d_psikyo4.cpp
      d_psikyosh.cpp
    INCLUDED
      psikyo_render.h
      psikyo_sprite_func.h
      psikyo.h
      psikyosh_render.h
  )

  # Register this directory so driverlist.h generation discovers all d_*.cpp files.
  fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}")

  target_link_libraries(fbneo PRIVATE fbneo_component_psikyo)
endif()
