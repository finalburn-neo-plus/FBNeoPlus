fbneo_require_cpus(z80)
fbneo_components(
	COMPONENTS ussr
	DEFAULT_ON
	DESCRIPTION "Enable the ussr driver component."
)

if(FBNEO_COMPONENT_USSR)
	fbneo_declare_component(ussr
		EXTRA_INCLUDES
			"${FBNEO_SOURCE_ROOT}/burn/drv/sega"
			"${FBNEO_SOURCE_ROOT}/burn/drv/dataeast"
			"${FBNEO_SOURCE_ROOT}/burn/drv/taito"
			"${FBNEO_SOURCE_ROOT}/burn/drv/konami"
			"${FBNEO_SOURCE_ROOT}/burn/drv/irem"
	)

	fbneo_components(
		COMPONENTS
			ussr-tiamc1
		DEFAULT_ON
		DESCRIPTION "Enable individual ussr machine drivers."
	)

	if(FBNEO_COMPONENT_USSR_TIAMC1)
		fbneo_add_sources(
			TARGET fbneo_component_ussr
			CORE   ussr-tiamc1
			PRIMARY
				tiamc1/d_tiamc1.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/tiamc1")
	endif()

	target_link_libraries(fbneo PRIVATE fbneo_component_ussr)
endif()
