fbneo_require_cpus(m6502 m68k upd7725 v60 z80)
fbneo_components(
	COMPONENTS seta
	DEFAULT_ON
	DESCRIPTION "Enable the seta driver component."
)

if(FBNEO_COMPONENT_SETA)
	fbneo_declare_component(seta
		EXTRA_INCLUDES
			"${FBNEO_SOURCE_ROOT}/burn/drv/konami"
			"${FBNEO_SOURCE_ROOT}/burn/drv/dataeast"
	)

	fbneo_components(
		COMPONENTS
			seta-seta
			seta-seta2
			seta-ssv
		DEFAULT_ON
		DESCRIPTION "Enable individual seta machine drivers."
	)

	if(FBNEO_COMPONENT_SETA_SETA)
		fbneo_add_sources(
			TARGET fbneo_component_seta
			CORE   seta-seta
			PRIMARY
				seta/d_seta.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/seta")
	endif()

	if(FBNEO_COMPONENT_SETA_SETA2)
		fbneo_add_sources(
			TARGET fbneo_component_seta
			CORE   seta-seta2
			PRIMARY
				seta2/d_seta2.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/seta2")
	endif()

	if(FBNEO_COMPONENT_SETA_SSV)
		fbneo_add_sources(
			TARGET fbneo_component_seta
			CORE   seta-ssv
			PRIMARY
				ssv/d_ssv.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/ssv")
	endif()

	target_link_libraries(fbneo PRIVATE fbneo_component_seta)
endif()
