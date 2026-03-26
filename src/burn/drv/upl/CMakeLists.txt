fbneo_require_cpus(z80)
fbneo_components(
	COMPONENTS upl
	DEFAULT_ON
	DESCRIPTION "Enable the upl driver component."
)

if(FBNEO_COMPONENT_UPL)
	fbneo_declare_component(upl
		EXTRA_INCLUDES
			"${FBNEO_SOURCE_ROOT}/burn/drv/sega"
			"${FBNEO_SOURCE_ROOT}/burn/drv/dataeast"
			"${FBNEO_SOURCE_ROOT}/burn/drv/taito"
			"${FBNEO_SOURCE_ROOT}/burn/drv/konami"
			"${FBNEO_SOURCE_ROOT}/burn/drv/irem"
	)

	fbneo_components(
		COMPONENTS
			upl-mouser
			upl-ninjakd2
			upl-xxmissio
			upl-pkunwar
		DEFAULT_ON
		DESCRIPTION "Enable individual upl machine drivers."
	)

	if(FBNEO_COMPONENT_UPL_MOUSER)
		fbneo_add_sources(
			TARGET fbneo_component_upl
			CORE   upl-mouser
			PRIMARY
				mouser/d_mouser.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/mouser")
	endif()

	if(FBNEO_COMPONENT_UPL_NINJAKD2)
		fbneo_add_sources(
			TARGET fbneo_component_upl
			CORE   upl-ninjakd2
			PRIMARY
				ninjakd2/d_ninjakd2.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/ninjakd2")
	endif()

	if(FBNEO_COMPONENT_UPL_XXMISSIO)
		fbneo_add_sources(
			TARGET fbneo_component_upl
			CORE   upl-xxmissio
			PRIMARY
				xxmissio/d_xxmissio.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/xxmissio")
	endif()


	if(FBNEO_COMPONENT_UPL_PKUNWAR)
		fbneo_add_sources(
			TARGET fbneo_component_upl
			CORE   upl-pkunwar
			PRIMARY
				pkunwar/d_pkunwar.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/pkunwar")
	endif()
	target_link_libraries(fbneo PRIVATE fbneo_component_upl)
endif()
