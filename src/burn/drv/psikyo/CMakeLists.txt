fbneo_require_cpus(m68k sh2 z80)
fbneo_components(
	COMPONENTS psikyo
	DEFAULT_ON
	DESCRIPTION "Enable the psikyo driver component."
)

if(FBNEO_COMPONENT_PSIKYO)
	fbneo_declare_component(psikyo)

	# Shared hardware support code – compiled for every psikyo machine.
	fbneo_add_sources(
		TARGET fbneo_component_psikyo
		CORE   psikyo-shared
		PRIMARY
			psikyo_palette.cpp
			psikyo_sprite.cpp
			psikyo_tile.cpp
			psikyosh_render.cpp
	)

	fbneo_components(
		COMPONENTS
			psikyo-psikyo
			psikyo-psikyo4
			psikyo-psikyosh
		DEFAULT_ON
		DESCRIPTION "Enable individual psikyo machine drivers."
	)

	if(FBNEO_COMPONENT_PSIKYO_PSIKYO)
		fbneo_add_sources(
			TARGET fbneo_component_psikyo
			CORE   psikyo-psikyo
			PRIMARY
				psikyo/d_psikyo.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/psikyo")
	endif()

	if(FBNEO_COMPONENT_PSIKYO_PSIKYO4)
		fbneo_add_sources(
			TARGET fbneo_component_psikyo
			CORE   psikyo-psikyo4
			PRIMARY
				psikyo4/d_psikyo4.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/psikyo4")
	endif()

	if(FBNEO_COMPONENT_PSIKYO_PSIKYOSH)
		fbneo_add_sources(
			TARGET fbneo_component_psikyo
			CORE   psikyo-psikyosh
			PRIMARY
				psikyosh/d_psikyosh.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/psikyosh")
	endif()

	target_link_libraries(fbneo PRIVATE fbneo_component_psikyo)
endif()
