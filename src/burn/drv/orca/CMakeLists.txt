fbneo_require_cpus(z80)
fbneo_components(
	COMPONENTS orca
	DEFAULT_ON
	DESCRIPTION "Enable the orca driver component."
)

if(FBNEO_COMPONENT_ORCA)
	fbneo_declare_component(orca
		EXTRA_INCLUDES
			"${FBNEO_SOURCE_ROOT}/burn/drv/sega"
			"${FBNEO_SOURCE_ROOT}/burn/drv/dataeast"
			"${FBNEO_SOURCE_ROOT}/burn/drv/taito"
			"${FBNEO_SOURCE_ROOT}/burn/drv/konami"
			"${FBNEO_SOURCE_ROOT}/burn/drv/irem"
	)

	fbneo_components(
		COMPONENTS
			orca-akazukin
			orca-espial
			orca-funkybee
			orca-kyugo
			orca-marineb
			orca-sub
			orca-vastar
			orca-zodiack
		DEFAULT_ON
		DESCRIPTION "Enable individual orca machine drivers."
	)

	if(FBNEO_COMPONENT_ORCA_AKAZUKIN)
		fbneo_add_sources(
			TARGET fbneo_component_orca
			CORE   orca-akazukin
			PRIMARY
				akazukin/d_akazukin.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/akazukin")
	endif()

	if(FBNEO_COMPONENT_ORCA_ESPIAL)
		fbneo_add_sources(
			TARGET fbneo_component_orca
			CORE   orca-espial
			PRIMARY
				espial/d_espial.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/espial")
	endif()

	if(FBNEO_COMPONENT_ORCA_FUNKYBEE)
		fbneo_add_sources(
			TARGET fbneo_component_orca
			CORE   orca-funkybee
			PRIMARY
				funkybee/d_funkybee.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/funkybee")
	endif()

	if(FBNEO_COMPONENT_ORCA_KYUGO)
		fbneo_add_sources(
			TARGET fbneo_component_orca
			CORE   orca-kyugo
			PRIMARY
				kyugo/d_kyugo.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/kyugo")
	endif()

	if(FBNEO_COMPONENT_ORCA_MARINEB)
		fbneo_add_sources(
			TARGET fbneo_component_orca
			CORE   orca-marineb
			PRIMARY
				marineb/d_marineb.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/marineb")
	endif()

	if(FBNEO_COMPONENT_ORCA_SUB)
		fbneo_add_sources(
			TARGET fbneo_component_orca
			CORE   orca-sub
			PRIMARY
				sub/d_sub.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/sub")
	endif()

	if(FBNEO_COMPONENT_ORCA_VASTAR)
		fbneo_add_sources(
			TARGET fbneo_component_orca
			CORE   orca-vastar
			PRIMARY
				vastar/d_vastar.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/vastar")
	endif()

	if(FBNEO_COMPONENT_ORCA_ZODIACK)
		fbneo_add_sources(
			TARGET fbneo_component_orca
			CORE   orca-zodiack
			PRIMARY
				zodiack/d_zodiack.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/zodiack")
	endif()

	target_link_libraries(fbneo PRIVATE fbneo_component_orca)
endif()
