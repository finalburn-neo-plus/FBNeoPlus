fbneo_require_cpus(m68k z80)
fbneo_components(
	COMPONENTS alliedleisure
	DEFAULT_ON
	DESCRIPTION "Enable the alliedleisure driver component."
)

if(FBNEO_COMPONENT_ALLIEDLEISURE)
	fbneo_declare_component(alliedleisure
		EXTRA_INCLUDES
			"${FBNEO_SOURCE_ROOT}/burn/drv/sega"
			"${FBNEO_SOURCE_ROOT}/burn/drv/dataeast"
			"${FBNEO_SOURCE_ROOT}/burn/drv/taito"
			"${FBNEO_SOURCE_ROOT}/burn/drv/konami"
			"${FBNEO_SOURCE_ROOT}/burn/drv/irem"
	)

	fbneo_components(
		COMPONENTS
			alliedleisure-aztarac
		DEFAULT_ON
		DESCRIPTION "Enable individual alliedleisure machine drivers."
	)

	if(FBNEO_COMPONENT_ALLIEDLEISURE_AZTARAC)
		fbneo_add_sources(
			TARGET fbneo_component_alliedleisure
			CORE   alliedleisure-aztarac
			PRIMARY
				aztarac/d_aztarac.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/aztarac")
	endif()

	target_link_libraries(fbneo PRIVATE fbneo_component_alliedleisure)
endif()
