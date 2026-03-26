fbneo_require_cpus(z80)
fbneo_components(
	COMPONENTS phoenix
	DEFAULT_ON
	DESCRIPTION "Enable the phoenix driver component."
)

if(FBNEO_COMPONENT_PHOENIX)
	fbneo_declare_component(phoenix
		EXTRA_INCLUDES
			"${FBNEO_SOURCE_ROOT}/burn/drv/sega"
			"${FBNEO_SOURCE_ROOT}/burn/drv/dataeast"
			"${FBNEO_SOURCE_ROOT}/burn/drv/taito"
			"${FBNEO_SOURCE_ROOT}/burn/drv/konami"
			"${FBNEO_SOURCE_ROOT}/burn/drv/irem"
	)

	fbneo_components(
		COMPONENTS
			phoenix-naughtyb
			phoenix-phoenix
			phoenix-safarir
		DEFAULT_ON
		DESCRIPTION "Enable individual phoenix machine drivers."
	)

	if(FBNEO_COMPONENT_PHOENIX_NAUGHTYB)
		fbneo_add_sources(
			TARGET fbneo_component_phoenix
			CORE   phoenix-naughtyb
			PRIMARY
				naughtyb/d_naughtyb.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/naughtyb")
	endif()

	if(FBNEO_COMPONENT_PHOENIX_PHOENIX)
		fbneo_add_sources(
			TARGET fbneo_component_phoenix
			CORE   phoenix-phoenix
			PRIMARY
				phoenix/d_phoenix.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/phoenix")
	endif()

	if(FBNEO_COMPONENT_PHOENIX_SAFARIR)
		fbneo_add_sources(
			TARGET fbneo_component_phoenix
			CORE   phoenix-safarir
			PRIMARY
				safarir/d_safarir.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/safarir")
	endif()

	target_link_libraries(fbneo PRIVATE fbneo_component_phoenix)
endif()
