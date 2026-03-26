fbneo_require_cpus(m6800 z80)
fbneo_components(
	COMPONENTS zaccaria
	DEFAULT_ON
	DESCRIPTION "Enable the zaccaria driver component."
)

if(FBNEO_COMPONENT_ZACCARIA)
	fbneo_declare_component(zaccaria
		EXTRA_INCLUDES
			"${FBNEO_SOURCE_ROOT}/burn/drv/sega"
			"${FBNEO_SOURCE_ROOT}/burn/drv/dataeast"
			"${FBNEO_SOURCE_ROOT}/burn/drv/taito"
			"${FBNEO_SOURCE_ROOT}/burn/drv/konami"
			"${FBNEO_SOURCE_ROOT}/burn/drv/irem"
	)

	fbneo_components(
		COMPONENTS
			zaccaria-zaccaria
		DEFAULT_ON
		DESCRIPTION "Enable individual zaccaria machine drivers."
	)

	if(FBNEO_COMPONENT_ZACCARIA_ZACCARIA)
		fbneo_add_sources(
			TARGET fbneo_component_zaccaria
			CORE   zaccaria-zaccaria
			PRIMARY
				zaccaria/d_zaccaria.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/zaccaria")
	endif()

	target_link_libraries(fbneo PRIVATE fbneo_component_zaccaria)
endif()
