fbneo_require_cpus(z80)
fbneo_components(
	COMPONENTS midcoin
	DEFAULT_ON
	DESCRIPTION "Enable the midcoin driver component."
)

if(FBNEO_COMPONENT_MIDCOIN)
	fbneo_declare_component(midcoin
		EXTRA_INCLUDES
			"${FBNEO_SOURCE_ROOT}/burn/drv/sega"
			"${FBNEO_SOURCE_ROOT}/burn/drv/dataeast"
			"${FBNEO_SOURCE_ROOT}/burn/drv/taito"
			"${FBNEO_SOURCE_ROOT}/burn/drv/konami"
			"${FBNEO_SOURCE_ROOT}/burn/drv/irem"
	)

	fbneo_components(
		COMPONENTS
			midcoin-wallc
			midcoin-wink
		DEFAULT_ON
		DESCRIPTION "Enable individual midcoin machine drivers."
	)

	if(FBNEO_COMPONENT_MIDCOIN_WALLC)
		fbneo_add_sources(
			TARGET fbneo_component_midcoin
			CORE   midcoin-wallc
			PRIMARY
				wallc/d_wallc.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/wallc")
	endif()

	if(FBNEO_COMPONENT_MIDCOIN_WINK)
		fbneo_add_sources(
			TARGET fbneo_component_midcoin
			CORE   midcoin-wink
			PRIMARY
				wink/d_wink.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/wink")
	endif()

	target_link_libraries(fbneo PRIVATE fbneo_component_midcoin)
endif()
