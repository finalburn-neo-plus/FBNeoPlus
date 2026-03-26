fbneo_require_cpus(nec z80)
fbneo_components(
	COMPONENTS tatsumi
	DEFAULT_ON
	DESCRIPTION "Enable the tatsumi driver component."
)

if(FBNEO_COMPONENT_TATSUMI)
	fbneo_declare_component(tatsumi
		EXTRA_INCLUDES
			"${FBNEO_SOURCE_ROOT}/burn/drv/sega"
			"${FBNEO_SOURCE_ROOT}/burn/drv/dataeast"
			"${FBNEO_SOURCE_ROOT}/burn/drv/taito"
			"${FBNEO_SOURCE_ROOT}/burn/drv/konami"
			"${FBNEO_SOURCE_ROOT}/burn/drv/irem"
	)

	fbneo_components(
		COMPONENTS
			tatsumi-lockon
		DEFAULT_ON
		DESCRIPTION "Enable individual tatsumi machine drivers."
	)

	if(FBNEO_COMPONENT_TATSUMI_LOCKON)
		fbneo_add_sources(
			TARGET fbneo_component_tatsumi
			CORE   tatsumi-lockon
			PRIMARY
				lockon/d_lockon.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/lockon")
	endif()

	target_link_libraries(fbneo PRIVATE fbneo_component_tatsumi)
endif()
