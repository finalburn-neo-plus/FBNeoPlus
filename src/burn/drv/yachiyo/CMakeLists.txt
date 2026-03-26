fbneo_require_cpus(m6502 z80)
fbneo_components(
	COMPONENTS yachiyo
	DEFAULT_ON
	DESCRIPTION "Enable the yachiyo driver component."
)

if(FBNEO_COMPONENT_YACHIYO)
	fbneo_declare_component(yachiyo
		EXTRA_INCLUDES
			"${FBNEO_SOURCE_ROOT}/burn/drv/sega"
			"${FBNEO_SOURCE_ROOT}/burn/drv/dataeast"
			"${FBNEO_SOURCE_ROOT}/burn/drv/taito"
			"${FBNEO_SOURCE_ROOT}/burn/drv/konami"
			"${FBNEO_SOURCE_ROOT}/burn/drv/irem"
	)

	fbneo_components(
		COMPONENTS
			yachiyo-mole
			yachiyo-sstrangr
		DEFAULT_ON
		DESCRIPTION "Enable individual yachiyo machine drivers."
	)

	if(FBNEO_COMPONENT_YACHIYO_MOLE)
		fbneo_add_sources(
			TARGET fbneo_component_yachiyo
			CORE   yachiyo-mole
			PRIMARY
				mole/d_mole.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/mole")
	endif()

	if(FBNEO_COMPONENT_YACHIYO_SSTRANGR)
		fbneo_add_sources(
			TARGET fbneo_component_yachiyo
			CORE   yachiyo-sstrangr
			PRIMARY
				sstrangr/d_sstrangr.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/sstrangr")
	endif()

	target_link_libraries(fbneo PRIVATE fbneo_component_yachiyo)
endif()
