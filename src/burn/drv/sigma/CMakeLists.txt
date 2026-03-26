fbneo_require_cpus(m6800 m6809)
fbneo_components(
	COMPONENTS sigma
	DEFAULT_ON
	DESCRIPTION "Enable the sigma driver component."
)

if(FBNEO_COMPONENT_SIGMA)
	fbneo_declare_component(sigma
		EXTRA_INCLUDES
			"${FBNEO_SOURCE_ROOT}/burn/drv/sega"
			"${FBNEO_SOURCE_ROOT}/burn/drv/dataeast"
			"${FBNEO_SOURCE_ROOT}/burn/drv/taito"
			"${FBNEO_SOURCE_ROOT}/burn/drv/konami"
			"${FBNEO_SOURCE_ROOT}/burn/drv/irem"
	)

	fbneo_components(
		COMPONENTS
			sigma-r2dtank
		DEFAULT_ON
		DESCRIPTION "Enable individual sigma machine drivers."
	)

	if(FBNEO_COMPONENT_SIGMA_R2DTANK)
		fbneo_add_sources(
			TARGET fbneo_component_sigma
			CORE   sigma-r2dtank
			PRIMARY
				r2dtank/d_r2dtank.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/r2dtank")
	endif()

	target_link_libraries(fbneo PRIVATE fbneo_component_sigma)
endif()
