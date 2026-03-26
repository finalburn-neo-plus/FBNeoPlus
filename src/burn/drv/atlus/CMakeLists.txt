fbneo_require_cpus(m68k z80)
fbneo_components(
	COMPONENTS atlus
	DEFAULT_ON
	DESCRIPTION "Enable the atlus driver component."
)

if(FBNEO_COMPONENT_ATLUS)
	fbneo_declare_component(atlus
		EXTRA_INCLUDES
			"${FBNEO_SOURCE_ROOT}/burn/drv/konami"
			"${FBNEO_SOURCE_ROOT}/burn/drv/dataeast"
	)

	fbneo_components(
		COMPONENTS
			atlus-ohmygod
			atlus-patapata
		DEFAULT_ON
		DESCRIPTION "Enable individual atlus machine drivers."
	)

	if(FBNEO_COMPONENT_ATLUS_OHMYGOD)
		fbneo_add_sources(
			TARGET fbneo_component_atlus
			CORE   atlus-ohmygod
			PRIMARY
				ohmygod/d_ohmygod.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/ohmygod")
	endif()

	if(FBNEO_COMPONENT_ATLUS_PATAPATA)
		fbneo_add_sources(
			TARGET fbneo_component_atlus
			CORE   atlus-patapata
			PRIMARY
				patapata/d_patapata.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/patapata")
	endif()

	target_link_libraries(fbneo PRIVATE fbneo_component_atlus)
endif()
