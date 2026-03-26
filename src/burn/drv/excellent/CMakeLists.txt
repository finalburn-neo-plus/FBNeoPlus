fbneo_require_cpus(m68k z80)
fbneo_components(
	COMPONENTS excellent
	DEFAULT_ON
	DESCRIPTION "Enable the excellent driver component."
)

if(FBNEO_COMPONENT_EXCELLENT)
	fbneo_declare_component(excellent
		EXTRA_INCLUDES
			"${FBNEO_SOURCE_ROOT}/burn/drv/konami"
			"${FBNEO_SOURCE_ROOT}/burn/drv/dataeast"
	)

	fbneo_components(
		COMPONENTS
			excellent-aquarium
		DEFAULT_ON
		DESCRIPTION "Enable individual excellent machine drivers."
	)

	if(FBNEO_COMPONENT_EXCELLENT_AQUARIUM)
		fbneo_add_sources(
			TARGET fbneo_component_excellent
			CORE   excellent-aquarium
			PRIMARY
				aquarium/d_aquarium.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/aquarium")
	endif()

	target_link_libraries(fbneo PRIVATE fbneo_component_excellent)
endif()
