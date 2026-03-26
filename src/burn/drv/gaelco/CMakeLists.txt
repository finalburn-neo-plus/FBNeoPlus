fbneo_require_cpus(i8051 m6809 m68k z80)
fbneo_components(
	COMPONENTS gaelco
	DEFAULT_ON
	DESCRIPTION "Enable the gaelco driver component."
)

if(FBNEO_COMPONENT_GAELCO)
	fbneo_declare_component(gaelco
		EXTRA_INCLUDES
			"${FBNEO_SOURCE_ROOT}/burn/drv/konami"
			"${FBNEO_SOURCE_ROOT}/burn/drv/dataeast"
	)

	fbneo_components(
		COMPONENTS
			gaelco-blmbycar
			gaelco-gaelco
			gaelco-gaelco2
			gaelco-glass
			gaelco-mastboyo
			gaelco-splash
			gaelco-targeth
			gaelco-thoop2
			gaelco-wrally
			gaelco-xorworld
			gaelco-xorworld_ms
		DEFAULT_ON
		DESCRIPTION "Enable individual gaelco machine drivers."
	)

	if(FBNEO_COMPONENT_GAELCO_BLMBYCAR)
		fbneo_add_sources(
			TARGET fbneo_component_gaelco
			CORE   gaelco-blmbycar
			PRIMARY
				blmbycar/d_blmbycar.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/blmbycar")
	endif()

	if(FBNEO_COMPONENT_GAELCO_GAELCO)
		fbneo_add_sources(
			TARGET fbneo_component_gaelco
			CORE   gaelco-gaelco
			PRIMARY
				gaelco/d_gaelco.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/gaelco")
	endif()

	if(FBNEO_COMPONENT_GAELCO_GAELCO2)
		fbneo_add_sources(
			TARGET fbneo_component_gaelco
			CORE   gaelco-gaelco2
			PRIMARY
				gaelco2/d_gaelco2.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/gaelco2")
	endif()

	if(FBNEO_COMPONENT_GAELCO_GLASS)
		fbneo_add_sources(
			TARGET fbneo_component_gaelco
			CORE   gaelco-glass
			PRIMARY
				glass/d_glass.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/glass")
	endif()

	if(FBNEO_COMPONENT_GAELCO_MASTBOYO)
		fbneo_add_sources(
			TARGET fbneo_component_gaelco
			CORE   gaelco-mastboyo
			PRIMARY
				mastboyo/d_mastboyo.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/mastboyo")
	endif()

	if(FBNEO_COMPONENT_GAELCO_SPLASH)
		fbneo_add_sources(
			TARGET fbneo_component_gaelco
			CORE   gaelco-splash
			PRIMARY
				splash/d_splash.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/splash")
	endif()

	if(FBNEO_COMPONENT_GAELCO_TARGETH)
		fbneo_add_sources(
			TARGET fbneo_component_gaelco
			CORE   gaelco-targeth
			PRIMARY
				targeth/d_targeth.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/targeth")
	endif()

	if(FBNEO_COMPONENT_GAELCO_THOOP2)
		fbneo_add_sources(
			TARGET fbneo_component_gaelco
			CORE   gaelco-thoop2
			PRIMARY
				thoop2/d_thoop2.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/thoop2")
	endif()

	if(FBNEO_COMPONENT_GAELCO_WRALLY)
		fbneo_add_sources(
			TARGET fbneo_component_gaelco
			CORE   gaelco-wrally
			PRIMARY
				wrally/d_wrally.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/wrally")
	endif()

	if(FBNEO_COMPONENT_GAELCO_XORWORLD)
		fbneo_add_sources(
			TARGET fbneo_component_gaelco
			CORE   gaelco-xorworld
			PRIMARY
				xorworld/d_xorworld.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/xorworld")
	endif()

	if(FBNEO_COMPONENT_GAELCO_XORWORLD_MS)
		fbneo_add_sources(
			TARGET fbneo_component_gaelco
			CORE   gaelco-xorworld_ms
			PRIMARY
				xorworld_ms/d_xorworld_ms.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/xorworld_ms")
	endif()

	target_link_libraries(fbneo PRIVATE fbneo_component_gaelco)
endif()
