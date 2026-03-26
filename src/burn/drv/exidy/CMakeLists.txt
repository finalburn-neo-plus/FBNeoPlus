fbneo_require_cpus(m6502 m6809 z80)
fbneo_components(
	COMPONENTS exidy
	DEFAULT_ON
	DESCRIPTION "Enable the exidy driver component."
)

if(FBNEO_COMPONENT_EXIDY)
	fbneo_declare_component(exidy
		EXTRA_INCLUDES
			"${FBNEO_SOURCE_ROOT}/burn/drv/sega"
			"${FBNEO_SOURCE_ROOT}/burn/drv/dataeast"
			"${FBNEO_SOURCE_ROOT}/burn/drv/taito"
			"${FBNEO_SOURCE_ROOT}/burn/drv/konami"
			"${FBNEO_SOURCE_ROOT}/burn/drv/irem"
	)

	fbneo_components(
		COMPONENTS
			exidy-circus
			exidy-exidy
			exidy-exidy440
		DEFAULT_ON
		DESCRIPTION "Enable individual exidy machine drivers."
	)

	if(FBNEO_COMPONENT_EXIDY_CIRCUS)
		fbneo_add_sources(
			TARGET fbneo_component_exidy
			CORE   exidy-circus
			PRIMARY
				circus/d_circus.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/circus")
	endif()

	if(FBNEO_COMPONENT_EXIDY_EXIDY)
		fbneo_add_sources(
			TARGET fbneo_component_exidy
			CORE   exidy-exidy
			PRIMARY
				exidy/d_exidy.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/exidy")
	endif()

	if(FBNEO_COMPONENT_EXIDY_EXIDY440)
		fbneo_add_sources(
			TARGET fbneo_component_exidy
			CORE   exidy-exidy440
			PRIMARY
				exidy440/d_exidy440.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/exidy440")
	endif()

	target_link_libraries(fbneo PRIVATE fbneo_component_exidy)
endif()
