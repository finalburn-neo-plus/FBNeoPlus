fbneo_require_cpus(z80)
fbneo_components(
	COMPONENTS cinematronics
	DEFAULT_ON
	DESCRIPTION "Enable the cinematronics driver component."
)

if(FBNEO_COMPONENT_CINEMATRONICS)
	fbneo_declare_component(cinematronics
		EXTRA_INCLUDES
			"${FBNEO_SOURCE_ROOT}/burn/drv/sega"
			"${FBNEO_SOURCE_ROOT}/burn/drv/dataeast"
			"${FBNEO_SOURCE_ROOT}/burn/drv/taito"
			"${FBNEO_SOURCE_ROOT}/burn/drv/konami"
			"${FBNEO_SOURCE_ROOT}/burn/drv/irem"
	)

	fbneo_components(
		COMPONENTS
			cinematronics-jack
		DEFAULT_ON
		DESCRIPTION "Enable individual cinematronics machine drivers."
	)

	if(FBNEO_COMPONENT_CINEMATRONICS_JACK)
		fbneo_add_sources(
			TARGET fbneo_component_cinematronics
			CORE   cinematronics-jack
			PRIMARY
				jack/d_jack.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/jack")
	endif()

	target_link_libraries(fbneo PRIVATE fbneo_component_cinematronics)
endif()
