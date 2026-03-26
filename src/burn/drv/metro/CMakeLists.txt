fbneo_require_cpus(m68k upd7810 z80)
fbneo_components(
	COMPONENTS metro
	DEFAULT_ON
	DESCRIPTION "Enable the metro driver component."
)

if(FBNEO_COMPONENT_METRO)
	fbneo_declare_component(metro
		EXTRA_INCLUDES
			"${FBNEO_SOURCE_ROOT}/burn/drv/konami"
			"${FBNEO_SOURCE_ROOT}/burn/drv/dataeast"
	)

	fbneo_components(
		COMPONENTS
			metro-hyprduel
			metro-metro
			metro-rabbit
		DEFAULT_ON
		DESCRIPTION "Enable individual metro machine drivers."
	)

	if(FBNEO_COMPONENT_METRO_HYPRDUEL)
		fbneo_add_sources(
			TARGET fbneo_component_metro
			CORE   metro-hyprduel
			PRIMARY
				hyprduel/d_hyprduel.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/hyprduel")
	endif()

	if(FBNEO_COMPONENT_METRO_METRO)
		fbneo_add_sources(
			TARGET fbneo_component_metro
			CORE   metro-metro
			PRIMARY
				metro/d_metro.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/metro")
	endif()

	if(FBNEO_COMPONENT_METRO_RABBIT)
		fbneo_add_sources(
			TARGET fbneo_component_metro
			CORE   metro-rabbit
			PRIMARY
				rabbit/d_rabbit.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/rabbit")
	endif()

	target_link_libraries(fbneo PRIVATE fbneo_component_metro)
endif()
