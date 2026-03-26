fbneo_require_cpus(m68k tlcs90 z80)
fbneo_components(
	COMPONENTS nmk
	DEFAULT_ON
	DESCRIPTION "Enable the nmk driver component."
)

if(FBNEO_COMPONENT_NMK)
	fbneo_declare_component(nmk
		EXTRA_INCLUDES
			"${FBNEO_SOURCE_ROOT}/burn/drv/konami"
			"${FBNEO_SOURCE_ROOT}/burn/drv/dataeast"
	)

	fbneo_components(
		COMPONENTS
			nmk-cultures
			nmk-macrossp
			nmk-nmk16
			nmk-powerins
		DEFAULT_ON
		DESCRIPTION "Enable individual nmk machine drivers."
	)

	if(FBNEO_COMPONENT_NMK_CULTURES)
		fbneo_add_sources(
			TARGET fbneo_component_nmk
			CORE   nmk-cultures
			PRIMARY
				cultures/d_cultures.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/cultures")
	endif()

	if(FBNEO_COMPONENT_NMK_MACROSSP)
		fbneo_add_sources(
			TARGET fbneo_component_nmk
			CORE   nmk-macrossp
			PRIMARY
				macrossp/d_macrossp.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/macrossp")
	endif()

	if(FBNEO_COMPONENT_NMK_NMK16)
		fbneo_add_sources(
			TARGET fbneo_component_nmk
			CORE   nmk-nmk16
			PRIMARY
				nmk16/d_nmk16.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/nmk16")
	endif()


	if(FBNEO_COMPONENT_NMK_POWERINS)
		fbneo_add_sources(
			TARGET fbneo_component_nmk
			CORE   nmk-powerins
			PRIMARY
				powerins/d_powerins.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/powerins")
	endif()
	target_link_libraries(fbneo PRIVATE fbneo_component_nmk)
endif()
