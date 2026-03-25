fbneo_components(
  COMPONENTS neogeo
  DEFAULT_ON
  DESCRIPTION "Enable the neogeo driver component."
)

if(FBNEO_COMPONENT_NEOGEO)
  # Set as a CMake cache variable so the burner CMakeLists.txt can conditionally
  # compile neocdlist.cpp / neocdsel.cpp via if(BUILD_NEOGEO_CORE).
  set(BUILD_NEOGEO_CORE ON CACHE BOOL "NeoGeo CD support enabled by neogeo component" FORCE)

  add_library(fbneo_component_neogeo OBJECT)
  set_target_properties(fbneo_component_neogeo PROPERTIES FOLDER "Components")
  target_include_directories(fbneo_component_neogeo PRIVATE ${FBNEO_PUBLIC_INCLUDE_DIRS} "${CMAKE_CURRENT_SOURCE_DIR}")
  fbneo_apply_common_compiler_settings(fbneo_component_neogeo)
  # neo_run.cpp includes neocdlist.h which guards the real IsNeoGeoCD() declaration
  # behind BUILD_NEOGEO_CORE; define it so the correct branch is compiled.
  target_compile_definitions(fbneo_component_neogeo PRIVATE BUILD_NEOGEO_CORE)
  # Propagate to the final executable so any frontend code also sees the real declarations.
  target_compile_definitions(fbneo PRIVATE BUILD_NEOGEO_CORE)

  fbneo_add_sources(
    TARGET fbneo_component_neogeo
    CORE neogeo
    PRIMARY
      neo_decrypt.cpp
      neo_palette.cpp
      neo_run.cpp
      neo_sprite.cpp
      neo_text.cpp
      neo_upd4990a.cpp
      neogeo.cpp
      d_neogeo.cpp
    INCLUDED
      neo_sprite_render.h
      neo_text_render.h
      neogeo.h
  )

  # Register this directory so driverlist.h generation discovers all d_*.cpp files.
  fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}")

  target_link_libraries(fbneo PRIVATE fbneo_component_neogeo)
endif()
