fbneo_require_cpus(z80)
fbneo_components(
	COMPONENTS coleco
	DEFAULT_ON
	DESCRIPTION "Enable the coleco driver component."
)

if(FBNEO_COMPONENT_COLECO)
	fbneo_declare_component(coleco)

	fbneo_components(
		COMPONENTS
			coleco-coleco
		DEFAULT_ON
		DESCRIPTION "Enable individual coleco machine drivers."
	)

	if(FBNEO_COMPONENT_COLECO_COLECO)
		fbneo_add_sources(
			TARGET fbneo_component_coleco
			CORE   coleco-coleco
			PRIMARY
				coleco/d_coleco.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/coleco")
	endif()

	target_link_libraries(fbneo PRIVATE fbneo_component_coleco)
endif()
