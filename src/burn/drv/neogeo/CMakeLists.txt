fbneo_require_cpus(m68k z80)
fbneo_components(
	COMPONENTS neogeo
	DEFAULT_ON
	DESCRIPTION "Enable the neogeo driver component."
)

if(FBNEO_COMPONENT_NEOGEO)
	# Set as a CMake cache variable so the burner CMakeLists.txt can conditionally
	# compile neocdlist.cpp / neocdsel.cpp via if(BUILD_NEOGEO_CORE).
	set(BUILD_NEOGEO_CORE ON CACHE BOOL "NeoGeo CD support enabled by neogeo component" FORCE)

	fbneo_declare_component(neogeo
		EXTRA_INCLUDES
			"${FBNEO_SOURCE_ROOT}/burn/drv/konami"
			"${FBNEO_SOURCE_ROOT}/burn/drv/dataeast"
	)

	# neo_run.cpp includes neocdlist.h which guards the real IsNeoGeoCD() declaration
	# behind BUILD_NEOGEO_CORE; define it so the correct branch is compiled.
	target_compile_definitions(fbneo_component_neogeo PRIVATE BUILD_NEOGEO_CORE)
	# Propagate to the final executable so any frontend code also sees the real declarations.
	target_compile_definitions(fbneo PRIVATE BUILD_NEOGEO_CORE)

	# Shared hardware support code – compiled for every neogeo machine.
	fbneo_add_sources(
		TARGET fbneo_component_neogeo
		CORE   neogeo-shared
		PRIMARY
			neo_decrypt.cpp
			neo_palette.cpp
			neo_run.cpp
			neo_sprite.cpp
			neo_text.cpp
			neo_upd4990a.cpp
			neogeo.cpp
	)

	fbneo_components(
		COMPONENTS
			neogeo-midas
			neogeo-neogeo
		DEFAULT_ON
		DESCRIPTION "Enable individual neogeo machine drivers."
	)

	if(FBNEO_COMPONENT_NEOGEO_MIDAS)
		fbneo_add_sources(
			TARGET fbneo_component_neogeo
			CORE   neogeo-midas
			PRIMARY
				midas/d_midas.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/midas")
	endif()

	if(FBNEO_COMPONENT_NEOGEO_NEOGEO)
		fbneo_add_sources(
			TARGET fbneo_component_neogeo
			CORE   neogeo-neogeo
			PRIMARY
				neogeo/d_neogeo.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/neogeo")
	endif()

	target_link_libraries(fbneo PRIVATE fbneo_component_neogeo)
endif()
