fbneo_require_cpus(m68k nec z80)
fbneo_components(
	COMPONENTS edevices
	DEFAULT_ON
	DESCRIPTION "Enable the edevices driver component."
)

if(FBNEO_COMPONENT_EDEVICES)
	fbneo_declare_component(edevices
		EXTRA_INCLUDES
			"${FBNEO_SOURCE_ROOT}/burn/drv/konami"
			"${FBNEO_SOURCE_ROOT}/burn/drv/dataeast"
	)

	fbneo_components(
		COMPONENTS
			edevices-diverboy
			edevices-fantland
			edevices-mugsmash
			edevices-mwarr
			edevices-ppmast93
		DEFAULT_ON
		DESCRIPTION "Enable individual edevices machine drivers."
	)

	if(FBNEO_COMPONENT_EDEVICES_DIVERBOY)
		fbneo_add_sources(
			TARGET fbneo_component_edevices
			CORE   edevices-diverboy
			PRIMARY
				diverboy/d_diverboy.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/diverboy")
	endif()

	if(FBNEO_COMPONENT_EDEVICES_FANTLAND)
		fbneo_add_sources(
			TARGET fbneo_component_edevices
			CORE   edevices-fantland
			PRIMARY
				fantland/d_fantland.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/fantland")
	endif()

	if(FBNEO_COMPONENT_EDEVICES_MUGSMASH)
		fbneo_add_sources(
			TARGET fbneo_component_edevices
			CORE   edevices-mugsmash
			PRIMARY
				mugsmash/d_mugsmash.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/mugsmash")
	endif()

	if(FBNEO_COMPONENT_EDEVICES_MWARR)
		fbneo_add_sources(
			TARGET fbneo_component_edevices
			CORE   edevices-mwarr
			PRIMARY
				mwarr/d_mwarr.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/mwarr")
	endif()

	if(FBNEO_COMPONENT_EDEVICES_PPMAST93)
		fbneo_add_sources(
			TARGET fbneo_component_edevices
			CORE   edevices-ppmast93
			PRIMARY
				ppmast93/d_ppmast93.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/ppmast93")
	endif()

	target_link_libraries(fbneo PRIVATE fbneo_component_edevices)
endif()
