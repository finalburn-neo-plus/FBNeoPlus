fbneo_require_cpus(s2650 z80)
fbneo_components(
	COMPONENTS pacman
	DEFAULT_ON
	DESCRIPTION "Enable the pacman driver component."
)

if(FBNEO_COMPONENT_PACMAN)
	fbneo_declare_component(pacman
		EXTRA_INCLUDES
			"${FBNEO_SOURCE_ROOT}/burn/drv/sega"
			"${FBNEO_SOURCE_ROOT}/burn/drv/dataeast"
			"${FBNEO_SOURCE_ROOT}/burn/drv/taito"
			"${FBNEO_SOURCE_ROOT}/burn/drv/konami"
			"${FBNEO_SOURCE_ROOT}/burn/drv/irem"
	)

	fbneo_components(
		COMPONENTS
			pacman-jrpacman
			pacman-pacman
			pacman-pac2650
		DEFAULT_ON
		DESCRIPTION "Enable individual pacman machine drivers."
	)

	if(FBNEO_COMPONENT_PACMAN_JRPACMAN)
		fbneo_add_sources(
			TARGET fbneo_component_pacman
			CORE   pacman-jrpacman
			PRIMARY
				jrpacman/d_jrpacman.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/jrpacman")
	endif()

	if(FBNEO_COMPONENT_PACMAN_PACMAN)
		fbneo_add_sources(
			TARGET fbneo_component_pacman
			CORE   pacman-pacman
			PRIMARY
				pacman/d_pacman.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/pacman")
	endif()


	if(FBNEO_COMPONENT_PACMAN_PAC2650)
		fbneo_add_sources(
			TARGET fbneo_component_pacman
			CORE   pacman-pac2650
			PRIMARY
				pac2650/d_pac2650.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/pac2650")
	endif()
	target_link_libraries(fbneo PRIVATE fbneo_component_pacman)
endif()
