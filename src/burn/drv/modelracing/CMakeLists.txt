fbneo_require_cpus(z80)
fbneo_components(
	COMPONENTS modelracing
	DEFAULT_ON
	DESCRIPTION "Enable the modelracing driver component."
)

if(FBNEO_COMPONENT_MODELRACING)
	fbneo_declare_component(modelracing
		EXTRA_INCLUDES
			"${FBNEO_SOURCE_ROOT}/burn/drv/sega"
			"${FBNEO_SOURCE_ROOT}/burn/drv/dataeast"
			"${FBNEO_SOURCE_ROOT}/burn/drv/taito"
			"${FBNEO_SOURCE_ROOT}/burn/drv/konami"
			"${FBNEO_SOURCE_ROOT}/burn/drv/irem"
	)

	fbneo_components(
		COMPONENTS
			modelracing-dribling
		DEFAULT_ON
		DESCRIPTION "Enable individual modelracing machine drivers."
	)

	if(FBNEO_COMPONENT_MODELRACING_DRIBLING)
		fbneo_add_sources(
			TARGET fbneo_component_modelracing
			CORE   modelracing-dribling
			PRIMARY
				dribling/d_dribling.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/dribling")
	endif()

	target_link_libraries(fbneo PRIVATE fbneo_component_modelracing)
endif()
