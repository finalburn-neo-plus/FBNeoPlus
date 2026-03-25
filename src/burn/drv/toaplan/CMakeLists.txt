fbneo_components(
  COMPONENTS toaplan
  DEFAULT_ON
  DESCRIPTION "Enable the toaplan driver component."
)

if(FBNEO_COMPONENT_TOAPLAN)
  add_library(fbneo_component_toaplan OBJECT)
  set_target_properties(fbneo_component_toaplan PROPERTIES FOLDER "Components")
  target_include_directories(fbneo_component_toaplan PRIVATE ${FBNEO_PUBLIC_INCLUDE_DIRS} "${CMAKE_CURRENT_SOURCE_DIR}"
    "${FBNEO_SOURCE_ROOT}/cpu/tms32010"
    # Cross-vendor shared headers
    "${FBNEO_SOURCE_ROOT}/burn/drv/taito"
  )
  fbneo_apply_common_compiler_settings(fbneo_component_toaplan)

  fbneo_add_sources(
    TARGET fbneo_component_toaplan
    CORE toaplan
    PRIMARY
      toa_bcu2.cpp
      toa_extratext.cpp
      toa_gp9001.cpp
      toa_palette.cpp
      toaplan.cpp
      toaplan1.cpp
      d_batrider.cpp
      d_batsugun.cpp
      d_battleg.cpp
      d_bbakraid.cpp
      d_dogyuun.cpp
      d_enmadaio.cpp
      d_fixeight.cpp
      d_ghox.cpp
      d_kbash.cpp
      d_kbash2.cpp
      d_mahoudai.cpp
      d_pipibibs.cpp
      d_shippumd.cpp
      d_slapfght.cpp
      d_snowbro2.cpp
      d_tekipaki.cpp
      d_toaplan1.cpp
      d_truxton2.cpp
      d_twincobr.cpp
      d_vfive.cpp
      d_wardner.cpp
    INCLUDED
      toa_extratext.h
      toa_gp9001_render.h
      toaplan.h
  )

  # Register this directory so driverlist.h generation discovers all d_*.cpp files.
  fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}")

  target_link_libraries(fbneo PRIVATE fbneo_component_toaplan)
endif()
