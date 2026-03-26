fbneo_require_cpus(e132xs i8051)
fbneo_components(
	COMPONENTS eolith
	DEFAULT_ON
	DESCRIPTION "Enable the eolith driver component."
)

if(FBNEO_COMPONENT_EOLITH)
	fbneo_declare_component(eolith
		EXTRA_INCLUDES
			"${FBNEO_SOURCE_ROOT}/burn/drv/konami"
			"${FBNEO_SOURCE_ROOT}/burn/drv/dataeast"
	)

	fbneo_components(
		COMPONENTS
			eolith-eolith
			eolith-eolith16
			eolith-vegaeo
		DEFAULT_ON
		DESCRIPTION "Enable individual eolith machine drivers."
	)

	if(FBNEO_COMPONENT_EOLITH_EOLITH)
		fbneo_add_sources(
			TARGET fbneo_component_eolith
			CORE   eolith-eolith
			PRIMARY
				eolith/d_eolith.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/eolith")
	endif()

	if(FBNEO_COMPONENT_EOLITH_EOLITH16)
		fbneo_add_sources(
			TARGET fbneo_component_eolith
			CORE   eolith-eolith16
			PRIMARY
				eolith16/d_eolith16.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/eolith16")
	endif()

	if(FBNEO_COMPONENT_EOLITH_VEGAEO)
		fbneo_add_sources(
			TARGET fbneo_component_eolith
			CORE   eolith-vegaeo
			PRIMARY
				vegaeo/d_vegaeo.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/vegaeo")
	endif()

	target_link_libraries(fbneo PRIVATE fbneo_component_eolith)
endif()
