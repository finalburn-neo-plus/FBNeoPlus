fbneo_require_cpus(i8051 i8x41 m6800 m6805 m6809 m68k upd7810 z80)
fbneo_components(
	COMPONENTS taito
	DEFAULT_ON
	DESCRIPTION "Enable the taito driver component."
)

if(FBNEO_COMPONENT_TAITO)
	fbneo_declare_component(taito
		EXTRA_INCLUDES
			"${FBNEO_SOURCE_ROOT}/burn/drv/konami"
			"${FBNEO_SOURCE_ROOT}/burn/drv/dataeast"
	)

	# Shared hardware support code – compiled for every taito machine.
	fbneo_add_sources(
		TARGET fbneo_component_taito
		CORE   taito-shared
		PRIMARY
			cchip.cpp
			pc080sn.cpp
			pc090oj.cpp
			taito.cpp
			taito_ic.cpp
			taito_m68705.cpp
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
	)

	fbneo_components(
		COMPONENTS
			taito-arkanoid
			taito-ashnojoe
			taito-asuka
			taito-bublbobl
			taito-buggychl
			taito-chaknpop
			taito-crbaloon
			taito-cyclemb
			taito-darius2
			taito-exzisus
			taito-flstory
			taito-galastrm
			taito-gladiatr
			taito-groundfx
			taito-gunbuster
			taito-halleys
			taito-jollyjgr
			taito-ksayakyu
			taito-lkage
			taito-lsasquad
			taito-mexico86
			taito-minivdr
			taito-missb2
			taito-msisaac
			taito-nycaptor
			taito-othunder
			taito-pitnrun
			taito-qix
			taito-retofinv
			taito-rollrace
			taito-slapshot
			taito-ssrj
			taito-superchs
			taito-superqix
			taito-supridr
			taito-taitob
			taito-taitof2
			taito-taitof3
			taito-taitoh
			taito-taitol
			taito-taitomisc
			taito-taitosj
			taito-taitox
			taito-taitoz
			taito-tnzs
			taito-tsamurai
			taito-undrfire
			taito-wyvernf0
			taito-thepit
		DEFAULT_ON
		DESCRIPTION "Enable individual taito machine drivers."
	)

	if(FBNEO_COMPONENT_TAITO_ARKANOID)
		fbneo_add_sources(
			TARGET fbneo_component_taito
			CORE   taito-arkanoid
			PRIMARY
				arkanoid/d_arkanoid.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/arkanoid")
	endif()

	if(FBNEO_COMPONENT_TAITO_ASHNOJOE)
		fbneo_add_sources(
			TARGET fbneo_component_taito
			CORE   taito-ashnojoe
			PRIMARY
				ashnojoe/d_ashnojoe.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/ashnojoe")
	endif()

	if(FBNEO_COMPONENT_TAITO_ASUKA)
		fbneo_add_sources(
			TARGET fbneo_component_taito
			CORE   taito-asuka
			PRIMARY
				asuka/d_asuka.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/asuka")
	endif()

	if(FBNEO_COMPONENT_TAITO_BUBLBOBL)
		fbneo_add_sources(
			TARGET fbneo_component_taito
			CORE   taito-bublbobl
			PRIMARY
				bublbobl/d_bublbobl.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/bublbobl")
	endif()

	if(FBNEO_COMPONENT_TAITO_BUGGYCHL)
		fbneo_add_sources(
			TARGET fbneo_component_taito
			CORE   taito-buggychl
			PRIMARY
				buggychl/d_buggychl.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/buggychl")
	endif()

	if(FBNEO_COMPONENT_TAITO_CHAKNPOP)
		fbneo_add_sources(
			TARGET fbneo_component_taito
			CORE   taito-chaknpop
			PRIMARY
				chaknpop/d_chaknpop.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/chaknpop")
	endif()

	if(FBNEO_COMPONENT_TAITO_CRBALOON)
		fbneo_add_sources(
			TARGET fbneo_component_taito
			CORE   taito-crbaloon
			PRIMARY
				crbaloon/d_crbaloon.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/crbaloon")
	endif()

	if(FBNEO_COMPONENT_TAITO_CYCLEMB)
		fbneo_add_sources(
			TARGET fbneo_component_taito
			CORE   taito-cyclemb
			PRIMARY
				cyclemb/d_cyclemb.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/cyclemb")
	endif()

	if(FBNEO_COMPONENT_TAITO_DARIUS2)
		fbneo_add_sources(
			TARGET fbneo_component_taito
			CORE   taito-darius2
			PRIMARY
				darius2/d_darius2.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/darius2")
	endif()

	if(FBNEO_COMPONENT_TAITO_EXZISUS)
		fbneo_add_sources(
			TARGET fbneo_component_taito
			CORE   taito-exzisus
			PRIMARY
				exzisus/d_exzisus.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/exzisus")
	endif()

	if(FBNEO_COMPONENT_TAITO_FLSTORY)
		fbneo_add_sources(
			TARGET fbneo_component_taito
			CORE   taito-flstory
			PRIMARY
				flstory/d_flstory.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/flstory")
	endif()

	if(FBNEO_COMPONENT_TAITO_GALASTRM)
		fbneo_add_sources(
			TARGET fbneo_component_taito
			CORE   taito-galastrm
			PRIMARY
				galastrm/d_galastrm.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/galastrm")
	endif()

	if(FBNEO_COMPONENT_TAITO_GLADIATR)
		fbneo_add_sources(
			TARGET fbneo_component_taito
			CORE   taito-gladiatr
			PRIMARY
				gladiatr/d_gladiatr.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/gladiatr")
	endif()

	if(FBNEO_COMPONENT_TAITO_GROUNDFX)
		fbneo_add_sources(
			TARGET fbneo_component_taito
			CORE   taito-groundfx
			PRIMARY
				groundfx/d_groundfx.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/groundfx")
	endif()

	if(FBNEO_COMPONENT_TAITO_GUNBUSTER)
		fbneo_add_sources(
			TARGET fbneo_component_taito
			CORE   taito-gunbuster
			PRIMARY
				gunbuster/d_gunbuster.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/gunbuster")
	endif()

	if(FBNEO_COMPONENT_TAITO_HALLEYS)
		fbneo_add_sources(
			TARGET fbneo_component_taito
			CORE   taito-halleys
			PRIMARY
				halleys/d_halleys.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/halleys")
	endif()

	if(FBNEO_COMPONENT_TAITO_JOLLYJGR)
		fbneo_add_sources(
			TARGET fbneo_component_taito
			CORE   taito-jollyjgr
			PRIMARY
				jollyjgr/d_jollyjgr.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/jollyjgr")
	endif()

	if(FBNEO_COMPONENT_TAITO_KSAYAKYU)
		fbneo_add_sources(
			TARGET fbneo_component_taito
			CORE   taito-ksayakyu
			PRIMARY
				ksayakyu/d_ksayakyu.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/ksayakyu")
	endif()

	if(FBNEO_COMPONENT_TAITO_LKAGE)
		fbneo_add_sources(
			TARGET fbneo_component_taito
			CORE   taito-lkage
			PRIMARY
				lkage/d_lkage.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/lkage")
	endif()

	if(FBNEO_COMPONENT_TAITO_LSASQUAD)
		fbneo_add_sources(
			TARGET fbneo_component_taito
			CORE   taito-lsasquad
			PRIMARY
				lsasquad/d_lsasquad.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/lsasquad")
	endif()

	if(FBNEO_COMPONENT_TAITO_MEXICO86)
		fbneo_add_sources(
			TARGET fbneo_component_taito
			CORE   taito-mexico86
			PRIMARY
				mexico86/d_mexico86.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/mexico86")
	endif()

	if(FBNEO_COMPONENT_TAITO_MINIVDR)
		fbneo_add_sources(
			TARGET fbneo_component_taito
			CORE   taito-minivdr
			PRIMARY
				minivdr/d_minivdr.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/minivdr")
	endif()

	if(FBNEO_COMPONENT_TAITO_MISSB2)
		fbneo_add_sources(
			TARGET fbneo_component_taito
			CORE   taito-missb2
			PRIMARY
				missb2/d_missb2.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/missb2")
	endif()

	if(FBNEO_COMPONENT_TAITO_MSISAAC)
		fbneo_add_sources(
			TARGET fbneo_component_taito
			CORE   taito-msisaac
			PRIMARY
				msisaac/d_msisaac.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/msisaac")
	endif()

	if(FBNEO_COMPONENT_TAITO_NYCAPTOR)
		fbneo_add_sources(
			TARGET fbneo_component_taito
			CORE   taito-nycaptor
			PRIMARY
				nycaptor/d_nycaptor.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/nycaptor")
	endif()

	if(FBNEO_COMPONENT_TAITO_OTHUNDER)
		fbneo_add_sources(
			TARGET fbneo_component_taito
			CORE   taito-othunder
			PRIMARY
				othunder/d_othunder.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/othunder")
	endif()

	if(FBNEO_COMPONENT_TAITO_PITNRUN)
		fbneo_add_sources(
			TARGET fbneo_component_taito
			CORE   taito-pitnrun
			PRIMARY
				pitnrun/d_pitnrun.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/pitnrun")
	endif()

	if(FBNEO_COMPONENT_TAITO_QIX)
		fbneo_add_sources(
			TARGET fbneo_component_taito
			CORE   taito-qix
			PRIMARY
				qix/d_qix.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/qix")
	endif()

	if(FBNEO_COMPONENT_TAITO_RETOFINV)
		fbneo_add_sources(
			TARGET fbneo_component_taito
			CORE   taito-retofinv
			PRIMARY
				retofinv/d_retofinv.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/retofinv")
	endif()

	if(FBNEO_COMPONENT_TAITO_ROLLRACE)
		fbneo_add_sources(
			TARGET fbneo_component_taito
			CORE   taito-rollrace
			PRIMARY
				rollrace/d_rollrace.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/rollrace")
	endif()

	if(FBNEO_COMPONENT_TAITO_SLAPSHOT)
		fbneo_add_sources(
			TARGET fbneo_component_taito
			CORE   taito-slapshot
			PRIMARY
				slapshot/d_slapshot.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/slapshot")
	endif()

	if(FBNEO_COMPONENT_TAITO_SSRJ)
		fbneo_add_sources(
			TARGET fbneo_component_taito
			CORE   taito-ssrj
			PRIMARY
				ssrj/d_ssrj.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/ssrj")
	endif()

	if(FBNEO_COMPONENT_TAITO_SUPERCHS)
		fbneo_add_sources(
			TARGET fbneo_component_taito
			CORE   taito-superchs
			PRIMARY
				superchs/d_superchs.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/superchs")
	endif()

	if(FBNEO_COMPONENT_TAITO_SUPERQIX)
		fbneo_add_sources(
			TARGET fbneo_component_taito
			CORE   taito-superqix
			PRIMARY
				superqix/d_superqix.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/superqix")
	endif()

	if(FBNEO_COMPONENT_TAITO_SUPRIDR)
		fbneo_add_sources(
			TARGET fbneo_component_taito
			CORE   taito-supridr
			PRIMARY
				supridr/d_supridr.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/supridr")
	endif()

	if(FBNEO_COMPONENT_TAITO_TAITOB)
		fbneo_add_sources(
			TARGET fbneo_component_taito
			CORE   taito-taitob
			PRIMARY
				taitob/d_taitob.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/taitob")
	endif()

	if(FBNEO_COMPONENT_TAITO_TAITOF2)
		fbneo_add_sources(
			TARGET fbneo_component_taito
			CORE   taito-taitof2
			PRIMARY
				taitof2/d_taitof2.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/taitof2")
	endif()

	if(FBNEO_COMPONENT_TAITO_TAITOF3)
		fbneo_add_sources(
			TARGET fbneo_component_taito
			CORE   taito-taitof3
			PRIMARY
				taitof3/d_taitof3.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/taitof3")
	endif()

	if(FBNEO_COMPONENT_TAITO_TAITOH)
		fbneo_add_sources(
			TARGET fbneo_component_taito
			CORE   taito-taitoh
			PRIMARY
				taitoh/d_taitoh.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/taitoh")
	endif()

	if(FBNEO_COMPONENT_TAITO_TAITOL)
		fbneo_add_sources(
			TARGET fbneo_component_taito
			CORE   taito-taitol
			PRIMARY
				taitol/d_taitol.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/taitol")
	endif()

	if(FBNEO_COMPONENT_TAITO_TAITOMISC)
		fbneo_add_sources(
			TARGET fbneo_component_taito
			CORE   taito-taitomisc
			PRIMARY
				taitomisc/d_taitomisc.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/taitomisc")
	endif()

	if(FBNEO_COMPONENT_TAITO_TAITOSJ)
		fbneo_add_sources(
			TARGET fbneo_component_taito
			CORE   taito-taitosj
			PRIMARY
				taitosj/d_taitosj.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/taitosj")
	endif()

	if(FBNEO_COMPONENT_TAITO_TAITOX)
		fbneo_add_sources(
			TARGET fbneo_component_taito
			CORE   taito-taitox
			PRIMARY
				taitox/d_taitox.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/taitox")
	endif()

	if(FBNEO_COMPONENT_TAITO_TAITOZ)
		fbneo_add_sources(
			TARGET fbneo_component_taito
			CORE   taito-taitoz
			PRIMARY
				taitoz/d_taitoz.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/taitoz")
	endif()

	if(FBNEO_COMPONENT_TAITO_TNZS)
		fbneo_add_sources(
			TARGET fbneo_component_taito
			CORE   taito-tnzs
			PRIMARY
				tnzs/d_tnzs.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/tnzs")
	endif()

	if(FBNEO_COMPONENT_TAITO_TSAMURAI)
		fbneo_add_sources(
			TARGET fbneo_component_taito
			CORE   taito-tsamurai
			PRIMARY
				tsamurai/d_tsamurai.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/tsamurai")
	endif()

	if(FBNEO_COMPONENT_TAITO_UNDRFIRE)
		fbneo_add_sources(
			TARGET fbneo_component_taito
			CORE   taito-undrfire
			PRIMARY
				undrfire/d_undrfire.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/undrfire")
	endif()

	if(FBNEO_COMPONENT_TAITO_WYVERNF0)
		fbneo_add_sources(
			TARGET fbneo_component_taito
			CORE   taito-wyvernf0
			PRIMARY
				wyvernf0/d_wyvernf0.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/wyvernf0")
	endif()


	if(FBNEO_COMPONENT_TAITO_THEPIT)
		fbneo_add_sources(
			TARGET fbneo_component_taito
			CORE   taito-thepit
			PRIMARY
				thepit/d_thepit.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/thepit")
	endif()
	target_link_libraries(fbneo PRIVATE fbneo_component_taito)
endif()
