fbneo_require_cpus(m68k z80)
fbneo_components(
	COMPONENTS yunsung
	DEFAULT_ON
	DESCRIPTION "Enable the yunsung driver component."
)

if(FBNEO_COMPONENT_YUNSUNG)
	fbneo_declare_component(yunsung
		EXTRA_INCLUDES
			"${FBNEO_SOURCE_ROOT}/burn/drv/konami"
			"${FBNEO_SOURCE_ROOT}/burn/drv/dataeast"
	)

	fbneo_components(
		COMPONENTS
			yunsung-nmg5
			yunsung-yunsun16
			yunsung-yunsung8
		DEFAULT_ON
		DESCRIPTION "Enable individual yunsung machine drivers."
	)

	if(FBNEO_COMPONENT_YUNSUNG_NMG5)
		fbneo_add_sources(
			TARGET fbneo_component_yunsung
			CORE   yunsung-nmg5
			PRIMARY
				nmg5/d_nmg5.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/nmg5")
	endif()

	if(FBNEO_COMPONENT_YUNSUNG_YUNSUN16)
		fbneo_add_sources(
			TARGET fbneo_component_yunsung
			CORE   yunsung-yunsun16
			PRIMARY
				yunsun16/d_yunsun16.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/yunsun16")
	endif()

	if(FBNEO_COMPONENT_YUNSUNG_YUNSUNG8)
		fbneo_add_sources(
			TARGET fbneo_component_yunsung
			CORE   yunsung-yunsung8
			PRIMARY
				yunsung8/d_yunsung8.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/yunsung8")
	endif()

	target_link_libraries(fbneo PRIVATE fbneo_component_yunsung)
endif()
