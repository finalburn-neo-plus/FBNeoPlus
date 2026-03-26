fbneo_require_cpus(adsp2100 m6800 m6809 m68k tms34 z80)
fbneo_components(
	COMPONENTS midway
	DEFAULT_ON
	DESCRIPTION "Enable the midway driver component."
)

if(FBNEO_COMPONENT_MIDWAY)
	fbneo_declare_component(midway
		EXTRA_INCLUDES
			"${FBNEO_SOURCE_ROOT}/burn/drv/sega"
			"${FBNEO_SOURCE_ROOT}/burn/drv/dataeast"
			"${FBNEO_SOURCE_ROOT}/burn/drv/taito"
			"${FBNEO_SOURCE_ROOT}/burn/drv/konami"
			"${FBNEO_SOURCE_ROOT}/burn/drv/irem"
	)

	# Shared hardware support code – compiled for every midway machine.
	fbneo_add_sources(
		TARGET fbneo_component_midway
		CORE   midway-shared
		PRIMARY
			dcs2k.cpp
			ide.cpp
			midtunit.cpp
			midwayic.cpp
			midwunit.cpp
			narc_sound.cpp
			williams_adpcm.cpp
			williams_cvsd.cpp
			yawdim_sound.cpp
	)

	fbneo_components(
		COMPONENTS
			midway-astrocde
			midway-gridlee
			midway-mcr
			midway-mcr3
			midway-mcr68
			midway-omegrace
			midway-tunit
			midway-williams
			midway-wunit
			midway-xunit
			midway-yunit
			midway-zwackery
			midway-invaders
		DEFAULT_ON
		DESCRIPTION "Enable individual midway machine drivers."
	)

	if(FBNEO_COMPONENT_MIDWAY_ASTROCDE)
		fbneo_add_sources(
			TARGET fbneo_component_midway
			CORE   midway-astrocde
			PRIMARY
				astrocde/d_astrocde.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/astrocde")
	endif()

	if(FBNEO_COMPONENT_MIDWAY_GRIDLEE)
		fbneo_add_sources(
			TARGET fbneo_component_midway
			CORE   midway-gridlee
			PRIMARY
				gridlee/d_gridlee.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/gridlee")
	endif()

	if(FBNEO_COMPONENT_MIDWAY_MCR)
		fbneo_add_sources(
			TARGET fbneo_component_midway
			CORE   midway-mcr
			PRIMARY
				mcr/d_mcr.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/mcr")
	endif()

	if(FBNEO_COMPONENT_MIDWAY_MCR3)
		fbneo_add_sources(
			TARGET fbneo_component_midway
			CORE   midway-mcr3
			PRIMARY
				mcr3/d_mcr3.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/mcr3")
	endif()

	if(FBNEO_COMPONENT_MIDWAY_MCR68)
		fbneo_add_sources(
			TARGET fbneo_component_midway
			CORE   midway-mcr68
			PRIMARY
				mcr68/d_mcr68.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/mcr68")
	endif()

	if(FBNEO_COMPONENT_MIDWAY_OMEGRACE)
		fbneo_add_sources(
			TARGET fbneo_component_midway
			CORE   midway-omegrace
			PRIMARY
				omegrace/d_omegrace.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/omegrace")
	endif()

	if(FBNEO_COMPONENT_MIDWAY_TUNIT)
		fbneo_add_sources(
			TARGET fbneo_component_midway
			CORE   midway-tunit
			PRIMARY
				tunit/d_tunit.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/tunit")
	endif()

	if(FBNEO_COMPONENT_MIDWAY_WILLIAMS)
		fbneo_add_sources(
			TARGET fbneo_component_midway
			CORE   midway-williams
			PRIMARY
				williams/d_williams.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/williams")
	endif()

	if(FBNEO_COMPONENT_MIDWAY_WUNIT)
		fbneo_add_sources(
			TARGET fbneo_component_midway
			CORE   midway-wunit
			PRIMARY
				wunit/d_wunit.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/wunit")
	endif()

	if(FBNEO_COMPONENT_MIDWAY_XUNIT)
		fbneo_add_sources(
			TARGET fbneo_component_midway
			CORE   midway-xunit
			PRIMARY
				xunit/d_xunit.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/xunit")
	endif()

	if(FBNEO_COMPONENT_MIDWAY_YUNIT)
		fbneo_add_sources(
			TARGET fbneo_component_midway
			CORE   midway-yunit
			PRIMARY
				yunit/d_yunit.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/yunit")
	endif()

	if(FBNEO_COMPONENT_MIDWAY_ZWACKERY)
		fbneo_add_sources(
			TARGET fbneo_component_midway
			CORE   midway-zwackery
			PRIMARY
				zwackery/d_zwackery.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/zwackery")
	endif()


	if(FBNEO_COMPONENT_MIDWAY_INVADERS)
		fbneo_add_sources(
			TARGET fbneo_component_midway
			CORE   midway-invaders
			PRIMARY
				invaders/d_invaders.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/invaders")
	endif()
	target_link_libraries(fbneo PRIVATE fbneo_component_midway)
endif()
