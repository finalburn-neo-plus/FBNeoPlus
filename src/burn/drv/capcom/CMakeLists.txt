add_subdirectory("${CMAKE_CURRENT_SOURCE_DIR}/cps2" "${CMAKE_CURRENT_BINARY_DIR}/cps2")

# CPS1 component: d_cps1.cpp plus CPS1-specific support code.
# The shared CPS core (cps.cpp etc.) is compiled into fbneo_component_cps2;
# symbols from that component are available at link time.
fbneo_components(
  COMPONENTS cps1
  DEFAULT_ON
  DESCRIPTION "Enable the CPS1 driver component."
)

if(FBNEO_COMPONENT_CPS1)
  add_library(fbneo_component_cps1 OBJECT)
  set_target_properties(fbneo_component_cps1 PROPERTIES FOLDER "Components")
  target_include_directories(fbneo_component_cps1 PRIVATE ${FBNEO_PUBLIC_INCLUDE_DIRS} "${CMAKE_CURRENT_SOURCE_DIR}")
  fbneo_apply_common_compiler_settings(fbneo_component_cps1)

  fbneo_add_sources(
    TARGET fbneo_component_cps1
    CORE cps1
    PRIMARY
      fcrash_snd.cpp
      kabuki.cpp
      sf2mdt_snd.cpp
      d_cps1.cpp
    INCLUDED
      cps.h
      d_kenseim.h
  )

  # Register this directory so gamelist.pl discovers both d_cps1.cpp and d_cps2.cpp.
  fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}")

  target_link_libraries(fbneo PRIVATE fbneo_component_cps1)
endif()

