fbneo_components(
  COMPONENTS taito
  DEFAULT_ON
  DESCRIPTION "Enable the taito driver component."
)

if(FBNEO_COMPONENT_TAITO)
  add_library(fbneo_component_taito OBJECT)
  set_target_properties(fbneo_component_taito PROPERTIES FOLDER "Components")
  target_include_directories(fbneo_component_taito PRIVATE ${FBNEO_PUBLIC_INCLUDE_DIRS} "${CMAKE_CURRENT_SOURCE_DIR}" "${FBNEO_SOURCE_ROOT}/cpu/i8x41" "${FBNEO_SOURCE_ROOT}/cpu/i8051")
  fbneo_apply_common_compiler_settings(fbneo_component_taito)

  fbneo_add_sources(
    TARGET fbneo_component_taito
    CORE taito
    PRIMARY
      cchip.cpp
      pc080sn.cpp
      pc090oj.cpp
      taito_ic.cpp
      taito_m68705.cpp
      taito.cpp
      taitof3_snd.cpp
      taitof3_video.cpp
      tc0100scn.cpp
      tc0110pcr.cpp
      tc0140syt.cpp
      tc0150rod.cpp
      tc0180vcu.cpp
      tc0220ioc.cpp
      tc0280grd.cpp
      tc0360pri.cpp
      tc0480scp.cpp
      tc0510nio.cpp
      tc0640fio.cpp
      tnzs_prot.cpp
      d_arkanoid.cpp
      d_ashnojoe.cpp
      d_asuka.cpp
      d_bublbobl.cpp
      d_buggychl.cpp
      d_chaknpop.cpp
      d_crbaloon.cpp
      d_cyclemb.cpp
      d_darius2.cpp
      d_exzisus.cpp
      d_flstory.cpp
      d_galastrm.cpp
      d_gladiatr.cpp
      d_groundfx.cpp
      d_gunbuster.cpp
      d_halleys.cpp
      d_jollyjgr.cpp
      d_ksayakyu.cpp
      d_lkage.cpp
      d_lsasquad.cpp
      d_mexico86.cpp
      d_minivdr.cpp
      d_msisaac.cpp
      d_nycaptor.cpp
      d_othunder.cpp
      d_qix.cpp
      d_retofinv.cpp
      d_rollrace.cpp
      d_slapshot.cpp
      d_ssrj.cpp
      d_superchs.cpp
      d_superqix.cpp
      d_supridr.cpp
      d_taitob.cpp
      d_taitof2.cpp
      d_taitof3.cpp
      d_taitoh.cpp
      d_taitol.cpp
      d_taitomisc.cpp
      d_taitosj.cpp
      d_taitox.cpp
      d_taitoz.cpp
      d_tnzs.cpp
      d_undrfire.cpp
      d_wyvernf0.cpp
    INCLUDED
      cchip.h
      taito_ic.h
      taito_m68705.h
      taito.h
      taitof3_snd.h
      taitof3_video.h
      tnzs_prot.h
  )

  # Register this directory so driverlist.h generation discovers all d_*.cpp files.
  fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}")

  target_link_libraries(fbneo PRIVATE fbneo_component_taito)
endif()
