fbneo_require_cpus(z80)
fbneo_components(
	COMPONENTS meadows
	DEFAULT_ON
	DESCRIPTION "Enable the meadows driver component."
)

if(FBNEO_COMPONENT_MEADOWS)
	fbneo_declare_component(meadows
		EXTRA_INCLUDES
			"${FBNEO_SOURCE_ROOT}/burn/drv/sega"
			"${FBNEO_SOURCE_ROOT}/burn/drv/dataeast"
			"${FBNEO_SOURCE_ROOT}/burn/drv/taito"
			"${FBNEO_SOURCE_ROOT}/burn/drv/konami"
			"${FBNEO_SOURCE_ROOT}/burn/drv/irem"
	)

	fbneo_components(
		COMPONENTS
			meadows-warpsped
		DEFAULT_ON
		DESCRIPTION "Enable individual meadows machine drivers."
	)

	if(FBNEO_COMPONENT_MEADOWS_WARPSPED)
		fbneo_add_sources(
			TARGET fbneo_component_meadows
			CORE   meadows-warpsped
			PRIMARY
				warpsped/d_warpsped.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/warpsped")
	endif()

	target_link_libraries(fbneo PRIVATE fbneo_component_meadows)
endif()
