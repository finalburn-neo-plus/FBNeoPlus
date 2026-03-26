fbneo_require_cpus(m68k pic16c5x)
fbneo_components(
	COMPONENTS unico
	DEFAULT_ON
	DESCRIPTION "Enable the unico driver component."
)

if(FBNEO_COMPONENT_UNICO)
	fbneo_declare_component(unico
		EXTRA_INCLUDES
			"${FBNEO_SOURCE_ROOT}/burn/drv/konami"
			"${FBNEO_SOURCE_ROOT}/burn/drv/dataeast"
	)

	fbneo_components(
		COMPONENTS
			unico-drgnmst
			unico-goori
			unico-silkroad
			unico-unico
		DEFAULT_ON
		DESCRIPTION "Enable individual unico machine drivers."
	)

	if(FBNEO_COMPONENT_UNICO_DRGNMST)
		fbneo_add_sources(
			TARGET fbneo_component_unico
			CORE   unico-drgnmst
			PRIMARY
				drgnmst/d_drgnmst.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/drgnmst")
	endif()

	if(FBNEO_COMPONENT_UNICO_GOORI)
		fbneo_add_sources(
			TARGET fbneo_component_unico
			CORE   unico-goori
			PRIMARY
				goori/d_goori.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/goori")
	endif()

	if(FBNEO_COMPONENT_UNICO_SILKROAD)
		fbneo_add_sources(
			TARGET fbneo_component_unico
			CORE   unico-silkroad
			PRIMARY
				silkroad/d_silkroad.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/silkroad")
	endif()

	if(FBNEO_COMPONENT_UNICO_UNICO)
		fbneo_add_sources(
			TARGET fbneo_component_unico
			CORE   unico-unico
			PRIMARY
				unico/d_unico.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/unico")
	endif()

	target_link_libraries(fbneo PRIVATE fbneo_component_unico)
endif()
