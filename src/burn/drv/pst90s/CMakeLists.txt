fbneo_components(
  COMPONENTS pst90s
  DEFAULT_ON
  DESCRIPTION "Enable the pst90s driver component."
)

if(FBNEO_COMPONENT_PST90S)
  add_library(fbneo_component_pst90s OBJECT)
  set_target_properties(fbneo_component_pst90s PROPERTIES FOLDER "Components")
  target_include_directories(fbneo_component_pst90s PRIVATE ${FBNEO_PUBLIC_INCLUDE_DIRS} "${CMAKE_CURRENT_SOURCE_DIR}"
    "${FBNEO_SOURCE_ROOT}/cpu/upd7725" "${FBNEO_SOURCE_ROOT}/cpu/i8051"
    # Cross-vendor shared headers
    "${FBNEO_SOURCE_ROOT}/burn/drv/konami"
    "${FBNEO_SOURCE_ROOT}/burn/drv/dataeast"
  )
  fbneo_apply_common_compiler_settings(fbneo_component_pst90s)

  fbneo_add_sources(
    TARGET fbneo_component_pst90s
    CORE pst90s
    PRIMARY
      d_1945kiii.cpp
      d_20pacgal.cpp
      d_3x3puzzl.cpp
      d_aerofgt.cpp
      d_airbustr.cpp
      d_aquarium.cpp
      d_artmagic.cpp
      d_bestleag.cpp
      d_bigstrkb.cpp
      d_blackt96.cpp
      d_blmbycar.cpp
      d_bloodbro_ms.cpp
      d_bloodbro.cpp
      d_btoads.cpp
      d_cischeat.cpp
      d_crospang.cpp
      d_crshrace.cpp
      d_cultures.cpp
      d_dcon.cpp
      d_ddragon3.cpp
      d_deniam.cpp
      d_discoboy.cpp
      d_diverboy.cpp
      d_dooyong.cpp
      d_dreamwld.cpp
      d_drgnmst.cpp
      d_drtomy.cpp
      d_egghunt.cpp
      d_eolith.cpp
      d_eolith16.cpp
      d_esd16.cpp
      d_expro02.cpp
      d_f-32.cpp
      d_f1gp.cpp
      d_funybubl.cpp
      d_fuukifg2.cpp
      d_fuukifg3.cpp
      d_gaelco.cpp
      d_gaelco2.cpp
      d_gaiden.cpp
      d_galpani3.cpp
      d_galpanic.cpp
      d_galspnbl.cpp
      d_glass.cpp
      d_go2000.cpp
      d_goori.cpp
      d_gotcha.cpp
      d_gstream.cpp
      d_gumbo.cpp
      d_hyperpac.cpp
      d_hyprduel.cpp
      d_igs011.cpp
      d_inufuku.cpp
      d_itech32.cpp
      d_itech8.cpp
      d_jchan.cpp
      d_kaneko16.cpp
      d_kickgoal.cpp
      d_ladyfrog.cpp
      d_legionna.cpp
      d_limenko.cpp
      d_lordgun.cpp
      d_macrossp.cpp
      d_mcatadv.cpp
      d_metro.cpp
      d_midas.cpp
      d_mirage.cpp
      d_missb2.cpp
      d_mosaic.cpp
      d_ms32.cpp
      d_mugsmash.cpp
      d_musclem.cpp
      d_mwarr.cpp
      d_namcona1.cpp
      d_namconb1.cpp
      d_namcos2.cpp
      d_news.cpp
      d_ngp.cpp
      d_nmg5.cpp
      d_nmk16.cpp
      d_ohmygod.cpp
      d_oneshot.cpp
      d_onetwo.cpp
      d_pasha2.cpp
      d_pass.cpp
      d_patapata.cpp
      d_pipedrm.cpp
      d_pirates.cpp
      d_pkscram.cpp
      d_playmark.cpp
      d_powerbal.cpp
      d_powerins.cpp
      d_ppmast93.cpp
      d_pushman.cpp
      d_rabbit.cpp
      d_raiden.cpp
      d_raiden2.cpp
      d_sandscrp.cpp
      d_sderby.cpp
      d_seibuspi.cpp
      d_seta.cpp
      d_seta2.cpp
      d_shadfrce.cpp
      d_shangha3.cpp
      d_silkroad.cpp
      d_silvmil.cpp
      d_speedspn.cpp
      d_splash.cpp
      d_ssv.cpp
      d_suna16.cpp
      d_supduck.cpp
      d_suprnova.cpp
      d_taotaido.cpp
      d_targeth.cpp
      d_tecmo16.cpp
      d_tecmosys.cpp
      d_tetrisp2.cpp
      d_thoop2.cpp
      d_topdrive.cpp
      d_tumbleb.cpp
      d_unico.cpp
      d_vamphalf.cpp
      d_vegaeo.cpp
      d_welltris.cpp
      d_wrally.cpp
      d_wwfwfest.cpp
      d_x2222.cpp
      d_xorworld_ms.cpp
      d_xorworld.cpp
      d_yunsun16.cpp
      d_yunsung8.cpp
      d_zerozone.cpp
    INCLUDED
      kanekotb.h
  )

  # d_seibuspi.cpp is ~200 KB and triggers a GCC 4.9.2 32-bit relocation bug at -O3.
  # Compile it at -O1 to avoid the "bad reloc address 0x0 in section .data" linker error.
  if(CMAKE_CXX_COMPILER_ID MATCHES "GNU" AND CMAKE_SIZEOF_VOID_P EQUAL 4)
    set_source_files_properties(d_seibuspi.cpp PROPERTIES COMPILE_FLAGS "-O1")
  endif()

  # Register this directory so driverlist.h generation discovers all d_*.cpp files.
  fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}")

  target_link_libraries(fbneo PRIVATE fbneo_component_pst90s)
endif()
