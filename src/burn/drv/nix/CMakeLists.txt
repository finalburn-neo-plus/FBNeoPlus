fbneo_require_cpus(m68k)
fbneo_components(
	COMPONENTS nix
	DEFAULT_ON
	DESCRIPTION "Enable the nix driver component."
)

if(FBNEO_COMPONENT_NIX)
	fbneo_declare_component(nix
		EXTRA_INCLUDES
			"${FBNEO_SOURCE_ROOT}/burn/drv/konami"
			"${FBNEO_SOURCE_ROOT}/burn/drv/dataeast"
	)

	fbneo_components(
		COMPONENTS
			nix-pirates
		DEFAULT_ON
		DESCRIPTION "Enable individual nix machine drivers."
	)

	if(FBNEO_COMPONENT_NIX_PIRATES)
		fbneo_add_sources(
			TARGET fbneo_component_nix
			CORE   nix-pirates
			PRIMARY
				pirates/d_pirates.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/pirates")
	endif()

	target_link_libraries(fbneo PRIVATE fbneo_component_nix)
endif()
