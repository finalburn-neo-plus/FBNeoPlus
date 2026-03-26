fbneo_require_cpus(arm h6280 hd6309 i8051 i8x41 m6502 m6809 m68k sh2 z80)
fbneo_components(
	COMPONENTS dataeast
	DEFAULT_ON
	DESCRIPTION "Enable the dataeast driver component."
)

if(FBNEO_COMPONENT_DATAEAST)
	fbneo_declare_component(dataeast
		EXTRA_INCLUDES
			"${FBNEO_SOURCE_ROOT}/burn/drv/konami"
			"${FBNEO_SOURCE_ROOT}/burn/drv/dataeast"
	)

	# Shared hardware support code – compiled for every dataeast machine.
	fbneo_add_sources(
		TARGET fbneo_component_dataeast
		CORE   dataeast-shared
		PRIMARY
			deco146.cpp
			deco16ic.cpp
			decobac06.cpp
	)

	fbneo_components(
		COMPONENTS
			dataeast-actfancr
			dataeast-backfire
			dataeast-boogwing
			dataeast-brkthru
			dataeast-btime
			dataeast-bwing
			dataeast-cbuster
			dataeast-chanbara
			dataeast-cninja
			dataeast-compgolf
			dataeast-darkseal
			dataeast-dassault
			dataeast-dblewing
			dataeast-dec0
			dataeast-dec8
			dataeast-deco156
			dataeast-deco32
			dataeast-decocass
			dataeast-decomlc
			dataeast-dietgogo
			dataeast-dreambal
			dataeast-exprraid
			dataeast-firetrap
			dataeast-funkyjet
			dataeast-karnov
			dataeast-kchamp
			dataeast-lemmings
			dataeast-liberate
			dataeast-madmotor
			dataeast-metlclsh
			dataeast-mirage
			dataeast-pcktgal
			dataeast-pktgaldx
			dataeast-progolf
			dataeast-rohga
			dataeast-shootout
			dataeast-sidepckt
			dataeast-simpl156
			dataeast-sshangha
			dataeast-stadhero
			dataeast-supbtime
			dataeast-thedeep
			dataeast-tumbleb
			dataeast-tumblep
			dataeast-vaportra
			dataeast-kingofbox
			dataeast-scregg
		DEFAULT_ON
		DESCRIPTION "Enable individual dataeast machine drivers."
	)

	if(FBNEO_COMPONENT_DATAEAST_ACTFANCR)
		fbneo_add_sources(
			TARGET fbneo_component_dataeast
			CORE   dataeast-actfancr
			PRIMARY
				actfancr/d_actfancr.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/actfancr")
	endif()

	if(FBNEO_COMPONENT_DATAEAST_BACKFIRE)
		fbneo_add_sources(
			TARGET fbneo_component_dataeast
			CORE   dataeast-backfire
			PRIMARY
				backfire/d_backfire.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/backfire")
	endif()

	if(FBNEO_COMPONENT_DATAEAST_BOOGWING)
		fbneo_add_sources(
			TARGET fbneo_component_dataeast
			CORE   dataeast-boogwing
			PRIMARY
				boogwing/d_boogwing.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/boogwing")
	endif()

	if(FBNEO_COMPONENT_DATAEAST_BRKTHRU)
		fbneo_add_sources(
			TARGET fbneo_component_dataeast
			CORE   dataeast-brkthru
			PRIMARY
				brkthru/d_brkthru.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/brkthru")
	endif()

	if(FBNEO_COMPONENT_DATAEAST_BTIME)
		fbneo_add_sources(
			TARGET fbneo_component_dataeast
			CORE   dataeast-btime
			PRIMARY
				btime/d_btime.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/btime")
	endif()

	if(FBNEO_COMPONENT_DATAEAST_BWING)
		fbneo_add_sources(
			TARGET fbneo_component_dataeast
			CORE   dataeast-bwing
			PRIMARY
				bwing/d_bwing.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/bwing")
	endif()

	if(FBNEO_COMPONENT_DATAEAST_CBUSTER)
		fbneo_add_sources(
			TARGET fbneo_component_dataeast
			CORE   dataeast-cbuster
			PRIMARY
				cbuster/d_cbuster.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/cbuster")
	endif()

	if(FBNEO_COMPONENT_DATAEAST_CHANBARA)
		fbneo_add_sources(
			TARGET fbneo_component_dataeast
			CORE   dataeast-chanbara
			PRIMARY
				chanbara/d_chanbara.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/chanbara")
	endif()

	if(FBNEO_COMPONENT_DATAEAST_CNINJA)
		fbneo_add_sources(
			TARGET fbneo_component_dataeast
			CORE   dataeast-cninja
			PRIMARY
				cninja/d_cninja.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/cninja")
	endif()

	if(FBNEO_COMPONENT_DATAEAST_COMPGOLF)
		fbneo_add_sources(
			TARGET fbneo_component_dataeast
			CORE   dataeast-compgolf
			PRIMARY
				compgolf/d_compgolf.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/compgolf")
	endif()

	if(FBNEO_COMPONENT_DATAEAST_DARKSEAL)
		fbneo_add_sources(
			TARGET fbneo_component_dataeast
			CORE   dataeast-darkseal
			PRIMARY
				darkseal/d_darkseal.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/darkseal")
	endif()

	if(FBNEO_COMPONENT_DATAEAST_DASSAULT)
		fbneo_add_sources(
			TARGET fbneo_component_dataeast
			CORE   dataeast-dassault
			PRIMARY
				dassault/d_dassault.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/dassault")
	endif()

	if(FBNEO_COMPONENT_DATAEAST_DBLEWING)
		fbneo_add_sources(
			TARGET fbneo_component_dataeast
			CORE   dataeast-dblewing
			PRIMARY
				dblewing/d_dblewing.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/dblewing")
	endif()

	if(FBNEO_COMPONENT_DATAEAST_DEC0)
		fbneo_add_sources(
			TARGET fbneo_component_dataeast
			CORE   dataeast-dec0
			PRIMARY
				dec0/d_dec0.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/dec0")
	endif()

	if(FBNEO_COMPONENT_DATAEAST_DEC8)
		fbneo_add_sources(
			TARGET fbneo_component_dataeast
			CORE   dataeast-dec8
			PRIMARY
				dec8/d_dec8.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/dec8")
	endif()

	if(FBNEO_COMPONENT_DATAEAST_DECO156)
		fbneo_add_sources(
			TARGET fbneo_component_dataeast
			CORE   dataeast-deco156
			PRIMARY
				deco156/d_deco156.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/deco156")
	endif()

	if(FBNEO_COMPONENT_DATAEAST_DECO32)
		fbneo_add_sources(
			TARGET fbneo_component_dataeast
			CORE   dataeast-deco32
			PRIMARY
				deco32/d_deco32.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/deco32")
	endif()

	if(FBNEO_COMPONENT_DATAEAST_DECOCASS)
		fbneo_add_sources(
			TARGET fbneo_component_dataeast
			CORE   dataeast-decocass
			PRIMARY
				decocass/d_decocass.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/decocass")
	endif()

	if(FBNEO_COMPONENT_DATAEAST_DECOMLC)
		fbneo_add_sources(
			TARGET fbneo_component_dataeast
			CORE   dataeast-decomlc
			PRIMARY
				decomlc/d_decomlc.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/decomlc")
	endif()

	if(FBNEO_COMPONENT_DATAEAST_DIETGOGO)
		fbneo_add_sources(
			TARGET fbneo_component_dataeast
			CORE   dataeast-dietgogo
			PRIMARY
				dietgogo/d_dietgogo.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/dietgogo")
	endif()

	if(FBNEO_COMPONENT_DATAEAST_DREAMBAL)
		fbneo_add_sources(
			TARGET fbneo_component_dataeast
			CORE   dataeast-dreambal
			PRIMARY
				dreambal/d_dreambal.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/dreambal")
	endif()

	if(FBNEO_COMPONENT_DATAEAST_EXPRRAID)
		fbneo_add_sources(
			TARGET fbneo_component_dataeast
			CORE   dataeast-exprraid
			PRIMARY
				exprraid/d_exprraid.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/exprraid")
	endif()

	if(FBNEO_COMPONENT_DATAEAST_FIRETRAP)
		fbneo_add_sources(
			TARGET fbneo_component_dataeast
			CORE   dataeast-firetrap
			PRIMARY
				firetrap/d_firetrap.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/firetrap")
	endif()

	if(FBNEO_COMPONENT_DATAEAST_FUNKYJET)
		fbneo_add_sources(
			TARGET fbneo_component_dataeast
			CORE   dataeast-funkyjet
			PRIMARY
				funkyjet/d_funkyjet.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/funkyjet")
	endif()

	if(FBNEO_COMPONENT_DATAEAST_KARNOV)
		fbneo_add_sources(
			TARGET fbneo_component_dataeast
			CORE   dataeast-karnov
			PRIMARY
				karnov/d_karnov.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/karnov")
	endif()

	if(FBNEO_COMPONENT_DATAEAST_KCHAMP)
		fbneo_add_sources(
			TARGET fbneo_component_dataeast
			CORE   dataeast-kchamp
			PRIMARY
				kchamp/d_kchamp.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/kchamp")
	endif()

	if(FBNEO_COMPONENT_DATAEAST_LEMMINGS)
		fbneo_add_sources(
			TARGET fbneo_component_dataeast
			CORE   dataeast-lemmings
			PRIMARY
				lemmings/d_lemmings.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/lemmings")
	endif()

	if(FBNEO_COMPONENT_DATAEAST_LIBERATE)
		fbneo_add_sources(
			TARGET fbneo_component_dataeast
			CORE   dataeast-liberate
			PRIMARY
				liberate/d_liberate.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/liberate")
	endif()

	if(FBNEO_COMPONENT_DATAEAST_MADMOTOR)
		fbneo_add_sources(
			TARGET fbneo_component_dataeast
			CORE   dataeast-madmotor
			PRIMARY
				madmotor/d_madmotor.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/madmotor")
	endif()

	if(FBNEO_COMPONENT_DATAEAST_METLCLSH)
		fbneo_add_sources(
			TARGET fbneo_component_dataeast
			CORE   dataeast-metlclsh
			PRIMARY
				metlclsh/d_metlclsh.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/metlclsh")
	endif()

	if(FBNEO_COMPONENT_DATAEAST_MIRAGE)
		fbneo_add_sources(
			TARGET fbneo_component_dataeast
			CORE   dataeast-mirage
			PRIMARY
				mirage/d_mirage.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/mirage")
	endif()

	if(FBNEO_COMPONENT_DATAEAST_PCKTGAL)
		fbneo_add_sources(
			TARGET fbneo_component_dataeast
			CORE   dataeast-pcktgal
			PRIMARY
				pcktgal/d_pcktgal.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/pcktgal")
	endif()

	if(FBNEO_COMPONENT_DATAEAST_PKTGALDX)
		fbneo_add_sources(
			TARGET fbneo_component_dataeast
			CORE   dataeast-pktgaldx
			PRIMARY
				pktgaldx/d_pktgaldx.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/pktgaldx")
	endif()

	if(FBNEO_COMPONENT_DATAEAST_PROGOLF)
		fbneo_add_sources(
			TARGET fbneo_component_dataeast
			CORE   dataeast-progolf
			PRIMARY
				progolf/d_progolf.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/progolf")
	endif()

	if(FBNEO_COMPONENT_DATAEAST_ROHGA)
		fbneo_add_sources(
			TARGET fbneo_component_dataeast
			CORE   dataeast-rohga
			PRIMARY
				rohga/d_rohga.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/rohga")
	endif()

	if(FBNEO_COMPONENT_DATAEAST_SHOOTOUT)
		fbneo_add_sources(
			TARGET fbneo_component_dataeast
			CORE   dataeast-shootout
			PRIMARY
				shootout/d_shootout.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/shootout")
	endif()

	if(FBNEO_COMPONENT_DATAEAST_SIDEPCKT)
		fbneo_add_sources(
			TARGET fbneo_component_dataeast
			CORE   dataeast-sidepckt
			PRIMARY
				sidepckt/d_sidepckt.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/sidepckt")
	endif()

	if(FBNEO_COMPONENT_DATAEAST_SIMPL156)
		fbneo_add_sources(
			TARGET fbneo_component_dataeast
			CORE   dataeast-simpl156
			PRIMARY
				simpl156/d_simpl156.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/simpl156")
	endif()

	if(FBNEO_COMPONENT_DATAEAST_SSHANGHA)
		fbneo_add_sources(
			TARGET fbneo_component_dataeast
			CORE   dataeast-sshangha
			PRIMARY
				sshangha/d_sshangha.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/sshangha")
	endif()

	if(FBNEO_COMPONENT_DATAEAST_STADHERO)
		fbneo_add_sources(
			TARGET fbneo_component_dataeast
			CORE   dataeast-stadhero
			PRIMARY
				stadhero/d_stadhero.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/stadhero")
	endif()

	if(FBNEO_COMPONENT_DATAEAST_SUPBTIME)
		fbneo_add_sources(
			TARGET fbneo_component_dataeast
			CORE   dataeast-supbtime
			PRIMARY
				supbtime/d_supbtime.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/supbtime")
	endif()

	if(FBNEO_COMPONENT_DATAEAST_THEDEEP)
		fbneo_add_sources(
			TARGET fbneo_component_dataeast
			CORE   dataeast-thedeep
			PRIMARY
				thedeep/d_thedeep.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/thedeep")
	endif()

	if(FBNEO_COMPONENT_DATAEAST_TUMBLEB)
		fbneo_add_sources(
			TARGET fbneo_component_dataeast
			CORE   dataeast-tumbleb
			PRIMARY
				tumbleb/d_tumbleb.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/tumbleb")
	endif()

	if(FBNEO_COMPONENT_DATAEAST_TUMBLEP)
		fbneo_add_sources(
			TARGET fbneo_component_dataeast
			CORE   dataeast-tumblep
			PRIMARY
				tumblep/d_tumblep.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/tumblep")
	endif()

	if(FBNEO_COMPONENT_DATAEAST_VAPORTRA)
		fbneo_add_sources(
			TARGET fbneo_component_dataeast
			CORE   dataeast-vaportra
			PRIMARY
				vaportra/d_vaportra.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/vaportra")
	endif()


	if(FBNEO_COMPONENT_DATAEAST_KINGOFBOX)
		fbneo_add_sources(
			TARGET fbneo_component_dataeast
			CORE   dataeast-kingofbox
			PRIMARY
				kingofbox/d_kingofbox.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/kingofbox")
	endif()

	if(FBNEO_COMPONENT_DATAEAST_SCREGG)
		fbneo_add_sources(
			TARGET fbneo_component_dataeast
			CORE   dataeast-scregg
			PRIMARY
				scregg/d_scregg.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/scregg")
	endif()
	target_link_libraries(fbneo PRIVATE fbneo_component_dataeast)
endif()
