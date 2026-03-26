fbneo_require_cpus(m68k z80)
fbneo_components(
	COMPONENTS megadrive
	DEFAULT_ON
	DESCRIPTION "Enable the megadrive driver component."
)

if(FBNEO_COMPONENT_MEGADRIVE)
	fbneo_declare_component(megadrive)

	# Shared hardware support code – compiled for every megadrive machine.
	fbneo_add_sources(
		TARGET fbneo_component_megadrive
		CORE   megadrive-shared
		PRIMARY
			megadrive.cpp
			stm95.cpp
	)

	fbneo_components(
		COMPONENTS
			megadrive-mdarcbl
			megadrive-megadrive
		DEFAULT_ON
		DESCRIPTION "Enable individual megadrive machine drivers."
	)

	if(FBNEO_COMPONENT_MEGADRIVE_MDARCBL)
		fbneo_add_sources(
			TARGET fbneo_component_megadrive
			CORE   megadrive-mdarcbl
			PRIMARY
				mdarcbl/d_mdarcbl.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/mdarcbl")
	endif()

	if(FBNEO_COMPONENT_MEGADRIVE_MEGADRIVE)
		fbneo_add_sources(
			TARGET fbneo_component_megadrive
			CORE   megadrive-megadrive
			PRIMARY
				megadrive/d_megadrive.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/megadrive")
	endif()

	target_link_libraries(fbneo PRIVATE fbneo_component_megadrive)
endif()
