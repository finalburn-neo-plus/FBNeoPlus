fbneo_require_cpus(m68k mb88xx z80)
fbneo_components(
	COMPONENTS sunelectronics
	DEFAULT_ON
	DESCRIPTION "Enable the sunelectronics driver component."
)

if(FBNEO_COMPONENT_SUNELECTRONICS)
	fbneo_declare_component(sunelectronics
		EXTRA_INCLUDES
			"${FBNEO_SOURCE_ROOT}/burn/drv/konami"
			"${FBNEO_SOURCE_ROOT}/burn/drv/dataeast"
	)

	fbneo_components(
		COMPONENTS
			sunelectronics-arabian
			sunelectronics-kangaroo
			sunelectronics-markham
			sunelectronics-route16
			sunelectronics-shangha3
		DEFAULT_ON
		DESCRIPTION "Enable individual sunelectronics machine drivers."
	)

	if(FBNEO_COMPONENT_SUNELECTRONICS_ARABIAN)
		fbneo_add_sources(
			TARGET fbneo_component_sunelectronics
			CORE   sunelectronics-arabian
			PRIMARY
				arabian/d_arabian.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/arabian")
	endif()

	if(FBNEO_COMPONENT_SUNELECTRONICS_KANGAROO)
		fbneo_add_sources(
			TARGET fbneo_component_sunelectronics
			CORE   sunelectronics-kangaroo
			PRIMARY
				kangaroo/d_kangaroo.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/kangaroo")
	endif()

	if(FBNEO_COMPONENT_SUNELECTRONICS_MARKHAM)
		fbneo_add_sources(
			TARGET fbneo_component_sunelectronics
			CORE   sunelectronics-markham
			PRIMARY
				markham/d_markham.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/markham")
	endif()

	if(FBNEO_COMPONENT_SUNELECTRONICS_ROUTE16)
		fbneo_add_sources(
			TARGET fbneo_component_sunelectronics
			CORE   sunelectronics-route16
			PRIMARY
				route16/d_route16.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/route16")
	endif()

	if(FBNEO_COMPONENT_SUNELECTRONICS_SHANGHA3)
		fbneo_add_sources(
			TARGET fbneo_component_sunelectronics
			CORE   sunelectronics-shangha3
			PRIMARY
				shangha3/d_shangha3.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/shangha3")
	endif()

	target_link_libraries(fbneo PRIVATE fbneo_component_sunelectronics)
endif()
