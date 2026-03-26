fbneo_require_cpus(mips3 tms34 z80)
fbneo_components(
	COMPONENTS rare
	DEFAULT_ON
	DESCRIPTION "Enable the rare driver component."
)

if(FBNEO_COMPONENT_RARE)
	fbneo_declare_component(rare
		EXTRA_INCLUDES
			"${FBNEO_SOURCE_ROOT}/burn/drv/konami"
			"${FBNEO_SOURCE_ROOT}/burn/drv/dataeast"
			"${FBNEO_SOURCE_ROOT}/burn/drv/midway"
	)

	fbneo_components(
		COMPONENTS
			rare-btoads
			rare-kinst
		DEFAULT_ON
		DESCRIPTION "Enable individual rare machine drivers."
	)

	if(FBNEO_COMPONENT_RARE_BTOADS)
		fbneo_add_sources(
			TARGET fbneo_component_rare
			CORE   rare-btoads
			PRIMARY
				btoads/d_btoads.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/btoads")
	endif()

	if(FBNEO_COMPONENT_RARE_KINST)
		fbneo_add_sources(
			TARGET fbneo_component_rare
			CORE   rare-kinst
			PRIMARY
				kinst/d_kinst.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/kinst")
	endif()

	target_link_libraries(fbneo PRIVATE fbneo_component_rare)
endif()
