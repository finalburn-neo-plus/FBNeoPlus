fbneo_require_cpus(m68k z80)
fbneo_components(
	COMPONENTS vsystem
	DEFAULT_ON
	DESCRIPTION "Enable the vsystem driver component."
)

if(FBNEO_COMPONENT_VSYSTEM)
	fbneo_declare_component(vsystem
		EXTRA_INCLUDES
			"${FBNEO_SOURCE_ROOT}/burn/drv/konami"
			"${FBNEO_SOURCE_ROOT}/burn/drv/dataeast"
	)

	fbneo_components(
		COMPONENTS
			vsystem-aerofgt
			vsystem-crshrace
			vsystem-f1gp
			vsystem-inufuku
			vsystem-pipedrm
			vsystem-rpunch
			vsystem-taotaido
			vsystem-welltris
			vsystem-tail2nose
		DEFAULT_ON
		DESCRIPTION "Enable individual vsystem machine drivers."
	)

	if(FBNEO_COMPONENT_VSYSTEM_AEROFGT)
		fbneo_add_sources(
			TARGET fbneo_component_vsystem
			CORE   vsystem-aerofgt
			PRIMARY
				aerofgt/d_aerofgt.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/aerofgt")
	endif()

	if(FBNEO_COMPONENT_VSYSTEM_CRSHRACE)
		fbneo_add_sources(
			TARGET fbneo_component_vsystem
			CORE   vsystem-crshrace
			PRIMARY
				crshrace/d_crshrace.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/crshrace")
	endif()

	if(FBNEO_COMPONENT_VSYSTEM_F1GP)
		fbneo_add_sources(
			TARGET fbneo_component_vsystem
			CORE   vsystem-f1gp
			PRIMARY
				f1gp/d_f1gp.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/f1gp")
	endif()

	if(FBNEO_COMPONENT_VSYSTEM_INUFUKU)
		fbneo_add_sources(
			TARGET fbneo_component_vsystem
			CORE   vsystem-inufuku
			PRIMARY
				inufuku/d_inufuku.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/inufuku")
	endif()

	if(FBNEO_COMPONENT_VSYSTEM_PIPEDRM)
		fbneo_add_sources(
			TARGET fbneo_component_vsystem
			CORE   vsystem-pipedrm
			PRIMARY
				pipedrm/d_pipedrm.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/pipedrm")
	endif()

	if(FBNEO_COMPONENT_VSYSTEM_RPUNCH)
		fbneo_add_sources(
			TARGET fbneo_component_vsystem
			CORE   vsystem-rpunch
			PRIMARY
				rpunch/d_rpunch.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/rpunch")
	endif()

	if(FBNEO_COMPONENT_VSYSTEM_TAOTAIDO)
		fbneo_add_sources(
			TARGET fbneo_component_vsystem
			CORE   vsystem-taotaido
			PRIMARY
				taotaido/d_taotaido.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/taotaido")
	endif()

	if(FBNEO_COMPONENT_VSYSTEM_WELLTRIS)
		fbneo_add_sources(
			TARGET fbneo_component_vsystem
			CORE   vsystem-welltris
			PRIMARY
				welltris/d_welltris.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/welltris")
	endif()


	if(FBNEO_COMPONENT_VSYSTEM_TAIL2NOSE)
		fbneo_add_sources(
			TARGET fbneo_component_vsystem
			CORE   vsystem-tail2nose
			PRIMARY
				tail2nose/d_tail2nose.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/tail2nose")
	endif()
	target_link_libraries(fbneo PRIVATE fbneo_component_vsystem)
endif()
