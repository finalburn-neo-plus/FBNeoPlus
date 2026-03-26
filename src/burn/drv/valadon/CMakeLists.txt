fbneo_require_cpus(z80)
fbneo_components(
	COMPONENTS valadon
	DEFAULT_ON
	DESCRIPTION "Enable the valadon driver component."
)

if(FBNEO_COMPONENT_VALADON)
	fbneo_declare_component(valadon
		EXTRA_INCLUDES
			"${FBNEO_SOURCE_ROOT}/burn/drv/sega"
			"${FBNEO_SOURCE_ROOT}/burn/drv/dataeast"
			"${FBNEO_SOURCE_ROOT}/burn/drv/taito"
			"${FBNEO_SOURCE_ROOT}/burn/drv/konami"
			"${FBNEO_SOURCE_ROOT}/burn/drv/irem"
	)

	fbneo_components(
		COMPONENTS
			valadon-bagman
			valadon-tankbust
		DEFAULT_ON
		DESCRIPTION "Enable individual valadon machine drivers."
	)

	if(FBNEO_COMPONENT_VALADON_BAGMAN)
		fbneo_add_sources(
			TARGET fbneo_component_valadon
			CORE   valadon-bagman
			PRIMARY
				bagman/d_bagman.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/bagman")
	endif()

	if(FBNEO_COMPONENT_VALADON_TANKBUST)
		fbneo_add_sources(
			TARGET fbneo_component_valadon
			CORE   valadon-tankbust
			PRIMARY
				tankbust/d_tankbust.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/tankbust")
	endif()

	target_link_libraries(fbneo PRIVATE fbneo_component_valadon)
endif()
