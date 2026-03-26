fbneo_require_cpus(z80)
fbneo_components(
	COMPONENTS omori
	DEFAULT_ON
	DESCRIPTION "Enable the omori driver component."
)

if(FBNEO_COMPONENT_OMORI)
	fbneo_declare_component(omori
		EXTRA_INCLUDES
			"${FBNEO_SOURCE_ROOT}/burn/drv/sega"
			"${FBNEO_SOURCE_ROOT}/burn/drv/dataeast"
			"${FBNEO_SOURCE_ROOT}/burn/drv/taito"
			"${FBNEO_SOURCE_ROOT}/burn/drv/konami"
			"${FBNEO_SOURCE_ROOT}/burn/drv/irem"
	)

	fbneo_components(
		COMPONENTS
			omori-battlex
			omori-carjmbre
			omori-popper
		DEFAULT_ON
		DESCRIPTION "Enable individual omori machine drivers."
	)

	if(FBNEO_COMPONENT_OMORI_BATTLEX)
		fbneo_add_sources(
			TARGET fbneo_component_omori
			CORE   omori-battlex
			PRIMARY
				battlex/d_battlex.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/battlex")
	endif()

	if(FBNEO_COMPONENT_OMORI_CARJMBRE)
		fbneo_add_sources(
			TARGET fbneo_component_omori
			CORE   omori-carjmbre
			PRIMARY
				carjmbre/d_carjmbre.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/carjmbre")
	endif()

	if(FBNEO_COMPONENT_OMORI_POPPER)
		fbneo_add_sources(
			TARGET fbneo_component_omori
			CORE   omori-popper
			PRIMARY
				popper/d_popper.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/popper")
	endif()

	target_link_libraries(fbneo PRIVATE fbneo_component_omori)
endif()
