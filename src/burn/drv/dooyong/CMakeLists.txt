fbneo_require_cpus(m68k z80)
fbneo_components(
	COMPONENTS dooyong
	DEFAULT_ON
	DESCRIPTION "Enable the dooyong driver component."
)

if(FBNEO_COMPONENT_DOOYONG)
	fbneo_declare_component(dooyong
		EXTRA_INCLUDES
			"${FBNEO_SOURCE_ROOT}/burn/drv/konami"
			"${FBNEO_SOURCE_ROOT}/burn/drv/dataeast"
	)

	fbneo_components(
		COMPONENTS
			dooyong-dooyong
		DEFAULT_ON
		DESCRIPTION "Enable individual dooyong machine drivers."
	)

	if(FBNEO_COMPONENT_DOOYONG_DOOYONG)
		fbneo_add_sources(
			TARGET fbneo_component_dooyong
			CORE   dooyong-dooyong
			PRIMARY
				dooyong/d_dooyong.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/dooyong")
	endif()

	target_link_libraries(fbneo PRIVATE fbneo_component_dooyong)
endif()
