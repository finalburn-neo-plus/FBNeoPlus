fbneo_components(
  COMPONENTS konami
  DEFAULT_ON
  DESCRIPTION "Enable the konami driver component."
)

if(FBNEO_COMPONENT_KONAMI)
  add_library(fbneo_component_konami OBJECT)
  set_target_properties(fbneo_component_konami PROPERTIES FOLDER "Components")
  target_include_directories(fbneo_component_konami PRIVATE ${FBNEO_PUBLIC_INCLUDE_DIRS} "${CMAKE_CURRENT_SOURCE_DIR}" "${FBNEO_SOURCE_ROOT}/cpu/i8x41" "${FBNEO_SOURCE_ROOT}/cpu/i8039")
  fbneo_apply_common_compiler_settings(fbneo_component_konami)

  fbneo_add_sources(
    TARGET fbneo_component_konami
    CORE konami
    PRIMARY
      k007121.cpp
      k007342_k007420.cpp
      k007452.cpp
      k051316.cpp
      k051733.cpp
      k051960.cpp
      k052109.cpp
      k053245.cpp
      k053247.cpp
      k053250.cpp
      k053251.cpp
      k053936.cpp
      k054000.cpp
      k054338.cpp
      k055555.cpp
      k056832.cpp
      konamigx.cpp
      konamiic.cpp
      timeplt_snd.cpp
      d_88games.cpp
      d_ajax.cpp
      d_aliens.cpp
      d_asterix.cpp
      d_battlnts.cpp
      d_bishi.cpp
      d_bladestl.cpp
      d_blockhl.cpp
      d_bottom9.cpp
      d_chqflag.cpp
      d_circusc.cpp
      d_combatsc.cpp
      d_contra.cpp
      d_crimfght.cpp
      d_dbz.cpp
      d_ddribble.cpp
      d_divebomb.cpp
      d_fastlane.cpp
      d_finalzr.cpp
      d_flkatck.cpp
      d_gberet.cpp
      d_gbusters.cpp
      d_gijoe.cpp
      d_gradius3.cpp
      d_gyruss.cpp
      d_hcastle.cpp
      d_hexion.cpp
      d_hyperspt.cpp
      d_ironhors.cpp
      d_jackal.cpp
      d_jailbrek.cpp
      d_junofrst.cpp
      d_kontest.cpp
      d_labyrunr.cpp
      d_lethal.cpp
      d_mainevt.cpp
      d_megazone.cpp
      d_mikie.cpp
      d_mogura.cpp
      d_moo.cpp
      d_mystwarr.cpp
      d_nemesis.cpp
      d_pandoras.cpp
      d_parodius.cpp
      d_pingpong.cpp
      d_pooyan.cpp
      d_rockrage.cpp
      d_rocnrope.cpp
      d_rollerg.cpp
      d_sbasketb.cpp
      d_scotrsht.cpp
      d_shaolins.cpp
      d_simpsons.cpp
      d_spy.cpp
      d_surpratk.cpp
      d_thunderx.cpp
      d_timeplt.cpp
      d_tmnt.cpp
      d_tp84.cpp
      d_trackfld.cpp
      d_tutankhm.cpp
      d_twin16.cpp
      d_ultraman.cpp
      d_vendetta.cpp
      d_wecleman.cpp
      d_xexex.cpp
      d_xmen.cpp
      d_yiear.cpp
    INCLUDED
      k007121.h
      k007342_k007420.h
      k007452.h
      konamiic.h
      timeplt_snd.h
  )

  # Register this directory so driverlist.h generation discovers all d_*.cpp files.
  fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}")

  target_link_libraries(fbneo PRIVATE fbneo_component_konami)
endif()
