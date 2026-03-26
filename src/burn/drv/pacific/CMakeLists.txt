fbneo_require_cpus(z80)
fbneo_components(
	COMPONENTS pacific
	DEFAULT_ON
	DESCRIPTION "Enable the pacific driver component."
)

if(FBNEO_COMPONENT_PACIFIC)
	fbneo_declare_component(pacific
		EXTRA_INCLUDES
			"${FBNEO_SOURCE_ROOT}/burn/drv/sega"
			"${FBNEO_SOURCE_ROOT}/burn/drv/dataeast"
			"${FBNEO_SOURCE_ROOT}/burn/drv/taito"
			"${FBNEO_SOURCE_ROOT}/burn/drv/konami"
			"${FBNEO_SOURCE_ROOT}/burn/drv/irem"
	)

	fbneo_components(
		COMPONENTS
			pacific-mrflea
			pacific-thief
		DEFAULT_ON
		DESCRIPTION "Enable individual pacific machine drivers."
	)

	if(FBNEO_COMPONENT_PACIFIC_MRFLEA)
		fbneo_add_sources(
			TARGET fbneo_component_pacific
			CORE   pacific-mrflea
			PRIMARY
				mrflea/d_mrflea.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/mrflea")
	endif()

	if(FBNEO_COMPONENT_PACIFIC_THIEF)
		fbneo_add_sources(
			TARGET fbneo_component_pacific
			CORE   pacific-thief
			PRIMARY
				thief/d_thief.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/thief")
	endif()

	target_link_libraries(fbneo PRIVATE fbneo_component_pacific)
endif()
