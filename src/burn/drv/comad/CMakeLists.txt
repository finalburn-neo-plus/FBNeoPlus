fbneo_require_cpus(m68k z80)
fbneo_components(
	COMPONENTS comad
	DEFAULT_ON
	DESCRIPTION "Enable the comad driver component."
)

if(FBNEO_COMPONENT_COMAD)
	fbneo_declare_component(comad
		EXTRA_INCLUDES
			"${FBNEO_SOURCE_ROOT}/burn/drv/konami"
			"${FBNEO_SOURCE_ROOT}/burn/drv/dataeast"
	)

	fbneo_components(
		COMPONENTS
			comad-funybubl
			comad-galspnbl
			comad-zerozone
		DEFAULT_ON
		DESCRIPTION "Enable individual comad machine drivers."
	)

	if(FBNEO_COMPONENT_COMAD_FUNYBUBL)
		fbneo_add_sources(
			TARGET fbneo_component_comad
			CORE   comad-funybubl
			PRIMARY
				funybubl/d_funybubl.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/funybubl")
	endif()

	if(FBNEO_COMPONENT_COMAD_GALSPNBL)
		fbneo_add_sources(
			TARGET fbneo_component_comad
			CORE   comad-galspnbl
			PRIMARY
				galspnbl/d_galspnbl.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/galspnbl")
	endif()

	if(FBNEO_COMPONENT_COMAD_ZEROZONE)
		fbneo_add_sources(
			TARGET fbneo_component_comad
			CORE   comad-zerozone
			PRIMARY
				zerozone/d_zerozone.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/zerozone")
	endif()

	target_link_libraries(fbneo PRIVATE fbneo_component_comad)
endif()
