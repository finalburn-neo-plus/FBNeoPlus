fbneo_require_cpus(m68k pic16c5x z80)
fbneo_components(
	COMPONENTS dgrm
	DEFAULT_ON
	DESCRIPTION "Enable the dgrm driver component."
)

if(FBNEO_COMPONENT_DGRM)
	fbneo_declare_component(dgrm
		EXTRA_INCLUDES
			"${FBNEO_SOURCE_ROOT}/burn/drv/konami"
			"${FBNEO_SOURCE_ROOT}/burn/drv/dataeast"
	)

	fbneo_components(
		COMPONENTS
			dgrm-blackt96
			dgrm-onetwo
		DEFAULT_ON
		DESCRIPTION "Enable individual dgrm machine drivers."
	)

	if(FBNEO_COMPONENT_DGRM_BLACKT96)
		fbneo_add_sources(
			TARGET fbneo_component_dgrm
			CORE   dgrm-blackt96
			PRIMARY
				blackt96/d_blackt96.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/blackt96")
	endif()

	if(FBNEO_COMPONENT_DGRM_ONETWO)
		fbneo_add_sources(
			TARGET fbneo_component_dgrm
			CORE   dgrm-onetwo
			PRIMARY
				onetwo/d_onetwo.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/onetwo")
	endif()

	target_link_libraries(fbneo PRIVATE fbneo_component_dgrm)
endif()
