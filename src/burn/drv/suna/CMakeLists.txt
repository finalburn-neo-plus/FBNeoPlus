fbneo_require_cpus(m68k z80)
fbneo_components(
	COMPONENTS suna
	DEFAULT_ON
	DESCRIPTION "Enable the suna driver component."
)

if(FBNEO_COMPONENT_SUNA)
	fbneo_declare_component(suna
		EXTRA_INCLUDES
			"${FBNEO_SOURCE_ROOT}/burn/drv/konami"
			"${FBNEO_SOURCE_ROOT}/burn/drv/dataeast"
	)

	fbneo_components(
		COMPONENTS
			suna-go2000
			suna-goindol
			suna-suna16
			suna-suna8
		DEFAULT_ON
		DESCRIPTION "Enable individual suna machine drivers."
	)

	if(FBNEO_COMPONENT_SUNA_GO2000)
		fbneo_add_sources(
			TARGET fbneo_component_suna
			CORE   suna-go2000
			PRIMARY
				go2000/d_go2000.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/go2000")
	endif()

	if(FBNEO_COMPONENT_SUNA_GOINDOL)
		fbneo_add_sources(
			TARGET fbneo_component_suna
			CORE   suna-goindol
			PRIMARY
				goindol/d_goindol.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/goindol")
	endif()

	if(FBNEO_COMPONENT_SUNA_SUNA16)
		fbneo_add_sources(
			TARGET fbneo_component_suna
			CORE   suna-suna16
			PRIMARY
				suna16/d_suna16.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/suna16")
	endif()

	if(FBNEO_COMPONENT_SUNA_SUNA8)
		fbneo_add_sources(
			TARGET fbneo_component_suna
			CORE   suna-suna8
			PRIMARY
				suna8/d_suna8.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/suna8")
	endif()

	target_link_libraries(fbneo PRIVATE fbneo_component_suna)
endif()
