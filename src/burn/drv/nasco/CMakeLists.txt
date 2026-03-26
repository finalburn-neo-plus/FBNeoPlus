fbneo_require_cpus(z80)
fbneo_components(
	COMPONENTS nasco
	DEFAULT_ON
	DESCRIPTION "Enable the nasco driver component."
)

if(FBNEO_COMPONENT_NASCO)
	fbneo_declare_component(nasco
		EXTRA_INCLUDES
			"${FBNEO_SOURCE_ROOT}/burn/drv/sega"
			"${FBNEO_SOURCE_ROOT}/burn/drv/dataeast"
			"${FBNEO_SOURCE_ROOT}/burn/drv/taito"
			"${FBNEO_SOURCE_ROOT}/burn/drv/konami"
			"${FBNEO_SOURCE_ROOT}/burn/drv/irem"
	)

	fbneo_components(
		COMPONENTS
			nasco-himesiki
		DEFAULT_ON
		DESCRIPTION "Enable individual nasco machine drivers."
	)

	if(FBNEO_COMPONENT_NASCO_HIMESIKI)
		fbneo_add_sources(
			TARGET fbneo_component_nasco
			CORE   nasco-himesiki
			PRIMARY
				himesiki/d_himesiki.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/himesiki")
	endif()

	target_link_libraries(fbneo PRIVATE fbneo_component_nasco)
endif()
