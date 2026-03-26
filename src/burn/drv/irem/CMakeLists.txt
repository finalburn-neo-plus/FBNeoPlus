fbneo_require_cpus(i8039 i8051 m6800 nec z80)
fbneo_components(
	COMPONENTS irem
	DEFAULT_ON
	DESCRIPTION "Enable the irem driver component."
)

if(FBNEO_COMPONENT_IREM)
	fbneo_declare_component(irem
		EXTRA_INCLUDES
			"${FBNEO_SOURCE_ROOT}/burn/drv/sega"
			"${FBNEO_SOURCE_ROOT}/burn/drv/dataeast"
			"${FBNEO_SOURCE_ROOT}/burn/drv/taito"
			"${FBNEO_SOURCE_ROOT}/burn/drv/konami"
			"${FBNEO_SOURCE_ROOT}/burn/drv/irem"
	)

	# Shared hardware support code – compiled for every irem machine.
	fbneo_add_sources(
		TARGET fbneo_component_irem
		CORE   irem-shared
		PRIMARY
			irem_cpu.cpp
			irem_sound.cpp
	)

	fbneo_components(
		COMPONENTS
			irem-m107
			irem-m52
			irem-m57
			irem-m58
			irem-m62
			irem-m63
			irem-m72
			irem-m90
			irem-m92
			irem-olibochu
			irem-travrusa
			irem-vigilant
			irem-shisen
		DEFAULT_ON
		DESCRIPTION "Enable individual irem machine drivers."
	)

	if(FBNEO_COMPONENT_IREM_M107)
		fbneo_add_sources(
			TARGET fbneo_component_irem
			CORE   irem-m107
			PRIMARY
				m107/d_m107.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/m107")
	endif()

	if(FBNEO_COMPONENT_IREM_M52)
		fbneo_add_sources(
			TARGET fbneo_component_irem
			CORE   irem-m52
			PRIMARY
				m52/d_m52.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/m52")
	endif()

	if(FBNEO_COMPONENT_IREM_M57)
		fbneo_add_sources(
			TARGET fbneo_component_irem
			CORE   irem-m57
			PRIMARY
				m57/d_m57.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/m57")
	endif()

	if(FBNEO_COMPONENT_IREM_M58)
		fbneo_add_sources(
			TARGET fbneo_component_irem
			CORE   irem-m58
			PRIMARY
				m58/d_m58.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/m58")
	endif()

	if(FBNEO_COMPONENT_IREM_M62)
		fbneo_add_sources(
			TARGET fbneo_component_irem
			CORE   irem-m62
			PRIMARY
				m62/d_m62.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/m62")
	endif()

	if(FBNEO_COMPONENT_IREM_M63)
		fbneo_add_sources(
			TARGET fbneo_component_irem
			CORE   irem-m63
			PRIMARY
				m63/d_m63.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/m63")
	endif()

	if(FBNEO_COMPONENT_IREM_M72)
		fbneo_add_sources(
			TARGET fbneo_component_irem
			CORE   irem-m72
			PRIMARY
				m72/d_m72.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/m72")
	endif()

	if(FBNEO_COMPONENT_IREM_M90)
		fbneo_add_sources(
			TARGET fbneo_component_irem
			CORE   irem-m90
			PRIMARY
				m90/d_m90.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/m90")
	endif()

	if(FBNEO_COMPONENT_IREM_M92)
		fbneo_add_sources(
			TARGET fbneo_component_irem
			CORE   irem-m92
			PRIMARY
				m92/d_m92.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/m92")
	endif()

	if(FBNEO_COMPONENT_IREM_OLIBOCHU)
		fbneo_add_sources(
			TARGET fbneo_component_irem
			CORE   irem-olibochu
			PRIMARY
				olibochu/d_olibochu.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/olibochu")
	endif()

	if(FBNEO_COMPONENT_IREM_TRAVRUSA)
		fbneo_add_sources(
			TARGET fbneo_component_irem
			CORE   irem-travrusa
			PRIMARY
				travrusa/d_travrusa.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/travrusa")
	endif()

	if(FBNEO_COMPONENT_IREM_VIGILANT)
		fbneo_add_sources(
			TARGET fbneo_component_irem
			CORE   irem-vigilant
			PRIMARY
				vigilant/d_vigilant.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/vigilant")
	endif()


	if(FBNEO_COMPONENT_IREM_SHISEN)
		fbneo_add_sources(
			TARGET fbneo_component_irem
			CORE   irem-shisen
			PRIMARY
				shisen/d_shisen.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/shisen")
	endif()
	target_link_libraries(fbneo PRIVATE fbneo_component_irem)
endif()
