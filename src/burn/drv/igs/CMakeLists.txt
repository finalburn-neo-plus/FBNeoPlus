fbneo_require_cpus(arm7 m68k z80)
fbneo_components(
	COMPONENTS igs
	DEFAULT_ON
	DESCRIPTION "Enable the igs driver component."
)

if(FBNEO_COMPONENT_IGS)
	fbneo_declare_component(igs
		EXTRA_INCLUDES
			"${FBNEO_SOURCE_ROOT}/burn/drv/konami"
			"${FBNEO_SOURCE_ROOT}/burn/drv/dataeast"
	)

	# Shared hardware support code – compiled for every igs machine.
	fbneo_add_sources(
		TARGET fbneo_component_igs
		CORE   igs-shared
		PRIMARY
			pgm_asic25.cpp
			pgm_asic27a_type1.cpp
			pgm_asic27a_type2.cpp
			pgm_asic27a_type3.cpp
			pgm_asic3.cpp
			pgm_crypt.cpp
			pgm_draw.cpp
			pgm_run.cpp
	)

	fbneo_components(
		COMPONENTS
			igs-igs011
			igs-iqblock
			igs-lordgun
			igs-pgm
		DEFAULT_ON
		DESCRIPTION "Enable individual igs machine drivers."
	)

	if(FBNEO_COMPONENT_IGS_IGS011)
		fbneo_add_sources(
			TARGET fbneo_component_igs
			CORE   igs-igs011
			PRIMARY
				igs011/d_igs011.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/igs011")
	endif()

	if(FBNEO_COMPONENT_IGS_IQBLOCK)
		fbneo_add_sources(
			TARGET fbneo_component_igs
			CORE   igs-iqblock
			PRIMARY
				iqblock/d_iqblock.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/iqblock")
	endif()

	if(FBNEO_COMPONENT_IGS_LORDGUN)
		fbneo_add_sources(
			TARGET fbneo_component_igs
			CORE   igs-lordgun
			PRIMARY
				lordgun/d_lordgun.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/lordgun")
	endif()

	if(FBNEO_COMPONENT_IGS_PGM)
		fbneo_add_sources(
			TARGET fbneo_component_igs
			CORE   igs-pgm
			PRIMARY
				pgm/d_pgm.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/pgm")
	endif()

	target_link_libraries(fbneo PRIVATE fbneo_component_igs)
endif()
