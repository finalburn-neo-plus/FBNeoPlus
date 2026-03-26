fbneo_require_cpus(z80)
fbneo_components(
	COMPONENTS stern
	DEFAULT_ON
	DESCRIPTION "Enable the stern driver component."
)

if(FBNEO_COMPONENT_STERN)
	fbneo_declare_component(stern
		EXTRA_INCLUDES
			"${FBNEO_SOURCE_ROOT}/burn/drv/sega"
			"${FBNEO_SOURCE_ROOT}/burn/drv/dataeast"
			"${FBNEO_SOURCE_ROOT}/burn/drv/taito"
			"${FBNEO_SOURCE_ROOT}/burn/drv/konami"
			"${FBNEO_SOURCE_ROOT}/burn/drv/irem"
	)

	fbneo_components(
		COMPONENTS
			stern-berzerk
		DEFAULT_ON
		DESCRIPTION "Enable individual stern machine drivers."
	)

	if(FBNEO_COMPONENT_STERN_BERZERK)
		fbneo_add_sources(
			TARGET fbneo_component_stern
			CORE   stern-berzerk
			PRIMARY
				berzerk/d_berzerk.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/berzerk")
	endif()

	target_link_libraries(fbneo PRIVATE fbneo_component_stern)
endif()
