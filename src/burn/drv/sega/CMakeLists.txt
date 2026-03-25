fbneo_components(
  COMPONENTS sega
  DEFAULT_ON
  DESCRIPTION "Enable the sega driver component."
)

if(FBNEO_COMPONENT_SEGA)
  add_library(fbneo_component_sega OBJECT)
  set_target_properties(fbneo_component_sega PROPERTIES FOLDER "Components")
  target_include_directories(fbneo_component_sega PRIVATE ${FBNEO_PUBLIC_INCLUDE_DIRS} "${CMAKE_CURRENT_SOURCE_DIR}"
    "${FBNEO_SOURCE_ROOT}/cpu/i8051" "${FBNEO_SOURCE_ROOT}/cpu/i8039"
    # Cross-vendor shared headers
    "${FBNEO_SOURCE_ROOT}/burn/drv/galaxian"
  )
  fbneo_apply_common_compiler_settings(fbneo_component_sega)

  fbneo_add_sources(
    TARGET fbneo_component_sega
    CORE sega
    PRIMARY
      fd1089.cpp
      fd1094_intf.cpp
      fd1094.cpp
      genesis_vid.cpp
      mc8123.cpp
      sega_315_5195.cpp
      sys16_fd1094.cpp
      sys16_gfx.cpp
      sys16_run.cpp
      usb_snd.cpp
      d_119.cpp
      d_angelkds.cpp
      d_appoooh.cpp
      d_bankp.cpp
      d_dotrikun.cpp
      d_hangon.cpp
      d_outrun.cpp
      d_segac2.cpp
      d_segae.cpp
      d_segag80v.cpp
      d_segas32.cpp
      d_suprloco.cpp
      d_sys1.cpp
      d_sys16a.cpp
      d_sys16b.cpp
      d_sys18.cpp
      d_sys24.cpp
      d_turbo.cpp
      d_xbrd.cpp
      d_ybrd.cpp
      d_zaxxon.cpp
    INCLUDED
      fd1094_intf.h
      fd1094.h
      genesis_vid.h
      mc8123.h
      sys16.h
      usb_snd.h
  )

  # Register this directory so driverlist.h generation discovers all d_*.cpp files.
  fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}")

  target_link_libraries(fbneo PRIVATE fbneo_component_sega)
endif()
