fbneo_require_cpus(m68k nec tms32010 z180 z80)
fbneo_components(
	COMPONENTS toaplan
	DEFAULT_ON
	DESCRIPTION "Enable the toaplan driver component."
)

if(FBNEO_COMPONENT_TOAPLAN)
	fbneo_declare_component(toaplan
		EXTRA_INCLUDES
			"${FBNEO_SOURCE_ROOT}/burn/drv/taito"
	)

	# Shared hardware support code – compiled for every toaplan machine.
	fbneo_add_sources(
		TARGET fbneo_component_toaplan
		CORE   toaplan-shared
		PRIMARY
			toa_bcu2.cpp
			toa_extratext.cpp
			toa_gp9001.cpp
			toa_palette.cpp
			toaplan.cpp
			toaplan1.cpp
	)

	fbneo_components(
		COMPONENTS
			toaplan-batrider
			toaplan-batsugun
			toaplan-battleg
			toaplan-bbakraid
			toaplan-dogyuun
			toaplan-enmadaio
			toaplan-fixeight
			toaplan-ghox
			toaplan-kbash
			toaplan-kbash2
			toaplan-mahoudai
			toaplan-pipibibs
			toaplan-shippumd
			toaplan-slapfght
			toaplan-snowbro2
			toaplan-tekipaki
			toaplan-toaplan1
			toaplan-truxton2
			toaplan-twincobr
			toaplan-vfive
			toaplan-wardner
		DEFAULT_ON
		DESCRIPTION "Enable individual toaplan machine drivers."
	)

	if(FBNEO_COMPONENT_TOAPLAN_BATRIDER)
		fbneo_add_sources(
			TARGET fbneo_component_toaplan
			CORE   toaplan-batrider
			PRIMARY
				batrider/d_batrider.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/batrider")
	endif()

	if(FBNEO_COMPONENT_TOAPLAN_BATSUGUN)
		fbneo_add_sources(
			TARGET fbneo_component_toaplan
			CORE   toaplan-batsugun
			PRIMARY
				batsugun/d_batsugun.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/batsugun")
	endif()

	if(FBNEO_COMPONENT_TOAPLAN_BATTLEG)
		fbneo_add_sources(
			TARGET fbneo_component_toaplan
			CORE   toaplan-battleg
			PRIMARY
				battleg/d_battleg.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/battleg")
	endif()

	if(FBNEO_COMPONENT_TOAPLAN_BBAKRAID)
		fbneo_add_sources(
			TARGET fbneo_component_toaplan
			CORE   toaplan-bbakraid
			PRIMARY
				bbakraid/d_bbakraid.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/bbakraid")
	endif()

	if(FBNEO_COMPONENT_TOAPLAN_DOGYUUN)
		fbneo_add_sources(
			TARGET fbneo_component_toaplan
			CORE   toaplan-dogyuun
			PRIMARY
				dogyuun/d_dogyuun.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/dogyuun")
	endif()

	if(FBNEO_COMPONENT_TOAPLAN_ENMADAIO)
		fbneo_add_sources(
			TARGET fbneo_component_toaplan
			CORE   toaplan-enmadaio
			PRIMARY
				enmadaio/d_enmadaio.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/enmadaio")
	endif()

	if(FBNEO_COMPONENT_TOAPLAN_FIXEIGHT)
		fbneo_add_sources(
			TARGET fbneo_component_toaplan
			CORE   toaplan-fixeight
			PRIMARY
				fixeight/d_fixeight.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/fixeight")
	endif()

	if(FBNEO_COMPONENT_TOAPLAN_GHOX)
		fbneo_add_sources(
			TARGET fbneo_component_toaplan
			CORE   toaplan-ghox
			PRIMARY
				ghox/d_ghox.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/ghox")
	endif()

	if(FBNEO_COMPONENT_TOAPLAN_KBASH)
		fbneo_add_sources(
			TARGET fbneo_component_toaplan
			CORE   toaplan-kbash
			PRIMARY
				kbash/d_kbash.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/kbash")
	endif()

	if(FBNEO_COMPONENT_TOAPLAN_KBASH2)
		fbneo_add_sources(
			TARGET fbneo_component_toaplan
			CORE   toaplan-kbash2
			PRIMARY
				kbash2/d_kbash2.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/kbash2")
	endif()

	if(FBNEO_COMPONENT_TOAPLAN_MAHOUDAI)
		fbneo_add_sources(
			TARGET fbneo_component_toaplan
			CORE   toaplan-mahoudai
			PRIMARY
				mahoudai/d_mahoudai.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/mahoudai")
	endif()

	if(FBNEO_COMPONENT_TOAPLAN_PIPIBIBS)
		fbneo_add_sources(
			TARGET fbneo_component_toaplan
			CORE   toaplan-pipibibs
			PRIMARY
				pipibibs/d_pipibibs.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/pipibibs")
	endif()

	if(FBNEO_COMPONENT_TOAPLAN_SHIPPUMD)
		fbneo_add_sources(
			TARGET fbneo_component_toaplan
			CORE   toaplan-shippumd
			PRIMARY
				shippumd/d_shippumd.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/shippumd")
	endif()

	if(FBNEO_COMPONENT_TOAPLAN_SLAPFGHT)
		fbneo_add_sources(
			TARGET fbneo_component_toaplan
			CORE   toaplan-slapfght
			PRIMARY
				slapfght/d_slapfght.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/slapfght")
	endif()

	if(FBNEO_COMPONENT_TOAPLAN_SNOWBRO2)
		fbneo_add_sources(
			TARGET fbneo_component_toaplan
			CORE   toaplan-snowbro2
			PRIMARY
				snowbro2/d_snowbro2.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/snowbro2")
	endif()

	if(FBNEO_COMPONENT_TOAPLAN_TEKIPAKI)
		fbneo_add_sources(
			TARGET fbneo_component_toaplan
			CORE   toaplan-tekipaki
			PRIMARY
				tekipaki/d_tekipaki.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/tekipaki")
	endif()

	if(FBNEO_COMPONENT_TOAPLAN_TOAPLAN1)
		fbneo_add_sources(
			TARGET fbneo_component_toaplan
			CORE   toaplan-toaplan1
			PRIMARY
				toaplan1/d_toaplan1.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/toaplan1")
	endif()

	if(FBNEO_COMPONENT_TOAPLAN_TRUXTON2)
		fbneo_add_sources(
			TARGET fbneo_component_toaplan
			CORE   toaplan-truxton2
			PRIMARY
				truxton2/d_truxton2.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/truxton2")
	endif()

	if(FBNEO_COMPONENT_TOAPLAN_TWINCOBR)
		fbneo_add_sources(
			TARGET fbneo_component_toaplan
			CORE   toaplan-twincobr
			PRIMARY
				twincobr/d_twincobr.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/twincobr")
	endif()

	if(FBNEO_COMPONENT_TOAPLAN_VFIVE)
		fbneo_add_sources(
			TARGET fbneo_component_toaplan
			CORE   toaplan-vfive
			PRIMARY
				vfive/d_vfive.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/vfive")
	endif()

	if(FBNEO_COMPONENT_TOAPLAN_WARDNER)
		fbneo_add_sources(
			TARGET fbneo_component_toaplan
			CORE   toaplan-wardner
			PRIMARY
				wardner/d_wardner.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/wardner")
	endif()

	target_link_libraries(fbneo PRIVATE fbneo_component_toaplan)
endif()
