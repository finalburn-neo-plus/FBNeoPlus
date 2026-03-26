fbneo_require_cpus(s2650 z80)
fbneo_components(
	COMPONENTS galaxian
	DEFAULT_ON
	DESCRIPTION "Enable the galaxian driver component."
)

if(FBNEO_COMPONENT_GALAXIAN)
	fbneo_declare_component(galaxian
		EXTRA_INCLUDES
			"${FBNEO_SOURCE_ROOT}/burn/drv/sega"
			"${FBNEO_SOURCE_ROOT}/burn/drv/dataeast"
			"${FBNEO_SOURCE_ROOT}/burn/drv/taito"
			"${FBNEO_SOURCE_ROOT}/burn/drv/konami"
			"${FBNEO_SOURCE_ROOT}/burn/drv/irem"
	)

	# Shared hardware support code – compiled for every galaxian machine.
	fbneo_add_sources(
		TARGET fbneo_component_galaxian
		CORE   galaxian-shared
		PRIMARY
			gal_gfx.cpp
			gal_run.cpp
			gal_sound.cpp
			gal_stars.cpp
	)

	fbneo_components(
		COMPONENTS
			galaxian-119
			galaxian-fastfred
			galaxian-galaxian
		DEFAULT_ON
		DESCRIPTION "Enable individual galaxian machine drivers."
	)

	if(FBNEO_COMPONENT_GALAXIAN_119)
		fbneo_add_sources(
			TARGET fbneo_component_galaxian
			CORE   galaxian-119
			PRIMARY
				119/d_119.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/119")
	endif()

	if(FBNEO_COMPONENT_GALAXIAN_FASTFRED)
		fbneo_add_sources(
			TARGET fbneo_component_galaxian
			CORE   galaxian-fastfred
			PRIMARY
				fastfred/d_fastfred.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/fastfred")
	endif()

	if(FBNEO_COMPONENT_GALAXIAN_GALAXIAN)
		fbneo_add_sources(
			TARGET fbneo_component_galaxian
			CORE   galaxian-galaxian
			PRIMARY
				galaxian/d_galaxian.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/galaxian")
	endif()

	target_link_libraries(fbneo PRIVATE fbneo_component_galaxian)
endif()
