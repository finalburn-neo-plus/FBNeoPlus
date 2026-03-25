fbneo_components(
  COMPONENTS dataeast
  DEFAULT_ON
  DESCRIPTION "Enable the dataeast driver component."
)

if(FBNEO_COMPONENT_DATAEAST)
  add_library(fbneo_component_dataeast OBJECT)
  set_target_properties(fbneo_component_dataeast PROPERTIES FOLDER "Components")
  target_include_directories(fbneo_component_dataeast PRIVATE ${FBNEO_PUBLIC_INCLUDE_DIRS} "${CMAKE_CURRENT_SOURCE_DIR}" "${FBNEO_SOURCE_ROOT}/cpu/i8x41" "${FBNEO_SOURCE_ROOT}/cpu/i8051")
  fbneo_apply_common_compiler_settings(fbneo_component_dataeast)

  fbneo_add_sources(
    TARGET fbneo_component_dataeast
    CORE dataeast
    PRIMARY
      deco146.cpp
      deco16ic.cpp
      decobac06.cpp
      d_actfancr.cpp
      d_backfire.cpp
      d_boogwing.cpp
      d_brkthru.cpp
      d_bwing.cpp
      d_cbuster.cpp
      d_chanbara.cpp
      d_cninja.cpp
      d_compgolf.cpp
      d_darkseal.cpp
      d_dassault.cpp
      d_dblewing.cpp
      d_dec0.cpp
      d_dec8.cpp
      d_deco156.cpp
      d_deco32.cpp
      d_decocass.cpp
      d_decomlc.cpp
      d_dietgogo.cpp
      d_dreambal.cpp
      d_funkyjet.cpp
      d_karnov.cpp
      d_kchamp.cpp
      d_lemmings.cpp
      d_liberate.cpp
      d_metlclsh.cpp
      d_pcktgal.cpp
      d_pktgaldx.cpp
      d_progolf.cpp
      d_rohga.cpp
      d_shootout.cpp
      d_sidepckt.cpp
      d_simpl156.cpp
      d_sshangha.cpp
      d_stadhero.cpp
      d_supbtime.cpp
      d_tumblep.cpp
      d_vaportra.cpp
    INCLUDED
      deco146.h
      deco16ic.h
      decobac06.h
  )

  # Register this directory so driverlist.h generation discovers all d_*.cpp files.
  fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}")

  target_link_libraries(fbneo PRIVATE fbneo_component_dataeast)
endif()
