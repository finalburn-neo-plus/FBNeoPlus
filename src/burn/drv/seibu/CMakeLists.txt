fbneo_require_cpus(i386 m6800 m68k nec z80)
fbneo_components(
	COMPONENTS seibu
	DEFAULT_ON
	DESCRIPTION "Enable the seibu driver component."
)

if(FBNEO_COMPONENT_SEIBU)
	fbneo_declare_component(seibu
		EXTRA_INCLUDES
			"${FBNEO_SOURCE_ROOT}/burn/drv/konami"
			"${FBNEO_SOURCE_ROOT}/burn/drv/dataeast"
			"${FBNEO_SOURCE_ROOT}/burn/drv/taito"
	)

	fbneo_components(
		COMPONENTS
			seibu-bloodbro
			seibu-bloodbro_ms
			seibu-cabal
			seibu-darkmist
			seibu-dcon
			seibu-deadang
			seibu-dynduke
			seibu-kncljoe
			seibu-legionna
			seibu-metlfrzr
			seibu-mustache
			seibu-raiden
			seibu-raiden2
			seibu-seibuspi
			seibu-stfight
			seibu-toki
			seibu-wiz
		DEFAULT_ON
		DESCRIPTION "Enable individual seibu machine drivers."
	)

	if(FBNEO_COMPONENT_SEIBU_BLOODBRO)
		fbneo_add_sources(
			TARGET fbneo_component_seibu
			CORE   seibu-bloodbro
			PRIMARY
				bloodbro/d_bloodbro.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/bloodbro")
	endif()

	if(FBNEO_COMPONENT_SEIBU_BLOODBRO_MS)
		fbneo_add_sources(
			TARGET fbneo_component_seibu
			CORE   seibu-bloodbro_ms
			PRIMARY
				bloodbro_ms/d_bloodbro_ms.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/bloodbro_ms")
	endif()

	if(FBNEO_COMPONENT_SEIBU_CABAL)
		fbneo_add_sources(
			TARGET fbneo_component_seibu
			CORE   seibu-cabal
			PRIMARY
				cabal/d_cabal.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/cabal")
	endif()

	if(FBNEO_COMPONENT_SEIBU_DARKMIST)
		fbneo_add_sources(
			TARGET fbneo_component_seibu
			CORE   seibu-darkmist
			PRIMARY
				darkmist/d_darkmist.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/darkmist")
	endif()

	if(FBNEO_COMPONENT_SEIBU_DCON)
		fbneo_add_sources(
			TARGET fbneo_component_seibu
			CORE   seibu-dcon
			PRIMARY
				dcon/d_dcon.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/dcon")
	endif()

	if(FBNEO_COMPONENT_SEIBU_DEADANG)
		fbneo_add_sources(
			TARGET fbneo_component_seibu
			CORE   seibu-deadang
			PRIMARY
				deadang/d_deadang.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/deadang")
	endif()

	if(FBNEO_COMPONENT_SEIBU_DYNDUKE)
		fbneo_add_sources(
			TARGET fbneo_component_seibu
			CORE   seibu-dynduke
			PRIMARY
				dynduke/d_dynduke.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/dynduke")
	endif()

	if(FBNEO_COMPONENT_SEIBU_KNCLJOE)
		fbneo_add_sources(
			TARGET fbneo_component_seibu
			CORE   seibu-kncljoe
			PRIMARY
				kncljoe/d_kncljoe.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/kncljoe")
	endif()

	if(FBNEO_COMPONENT_SEIBU_LEGIONNA)
		fbneo_add_sources(
			TARGET fbneo_component_seibu
			CORE   seibu-legionna
			PRIMARY
				legionna/d_legionna.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/legionna")
	endif()

	if(FBNEO_COMPONENT_SEIBU_METLFRZR)
		fbneo_add_sources(
			TARGET fbneo_component_seibu
			CORE   seibu-metlfrzr
			PRIMARY
				metlfrzr/d_metlfrzr.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/metlfrzr")
	endif()

	if(FBNEO_COMPONENT_SEIBU_MUSTACHE)
		fbneo_add_sources(
			TARGET fbneo_component_seibu
			CORE   seibu-mustache
			PRIMARY
				mustache/d_mustache.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/mustache")
	endif()

	if(FBNEO_COMPONENT_SEIBU_RAIDEN)
		fbneo_add_sources(
			TARGET fbneo_component_seibu
			CORE   seibu-raiden
			PRIMARY
				raiden/d_raiden.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/raiden")
	endif()

	if(FBNEO_COMPONENT_SEIBU_RAIDEN2)
		fbneo_add_sources(
			TARGET fbneo_component_seibu
			CORE   seibu-raiden2
			PRIMARY
				raiden2/d_raiden2.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/raiden2")
	endif()

	if(FBNEO_COMPONENT_SEIBU_SEIBUSPI)
		fbneo_add_sources(
			TARGET fbneo_component_seibu
			CORE   seibu-seibuspi
			PRIMARY
				seibuspi/d_seibuspi.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/seibuspi")
	endif()

	if(FBNEO_COMPONENT_SEIBU_STFIGHT)
		fbneo_add_sources(
			TARGET fbneo_component_seibu
			CORE   seibu-stfight
			PRIMARY
				stfight/d_stfight.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/stfight")
	endif()

	if(FBNEO_COMPONENT_SEIBU_TOKI)
		fbneo_add_sources(
			TARGET fbneo_component_seibu
			CORE   seibu-toki
			PRIMARY
				toki/d_toki.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/toki")
	endif()

	if(FBNEO_COMPONENT_SEIBU_WIZ)
		fbneo_add_sources(
			TARGET fbneo_component_seibu
			CORE   seibu-wiz
			PRIMARY
				wiz/d_wiz.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/wiz")
	endif()

	target_link_libraries(fbneo PRIVATE fbneo_component_seibu)
endif()
