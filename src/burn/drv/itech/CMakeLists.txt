fbneo_require_cpus(hd6309 m6809 m68k)
fbneo_components(
	COMPONENTS itech
	DEFAULT_ON
	DESCRIPTION "Enable the itech driver component."
)

if(FBNEO_COMPONENT_ITECH)
	fbneo_declare_component(itech
		EXTRA_INCLUDES
			"${FBNEO_SOURCE_ROOT}/burn/drv/konami"
			"${FBNEO_SOURCE_ROOT}/burn/drv/dataeast"
	)

	fbneo_components(
		COMPONENTS
			itech-capbowl
			itech-itech32
			itech-itech8
		DEFAULT_ON
		DESCRIPTION "Enable individual itech machine drivers."
	)

	if(FBNEO_COMPONENT_ITECH_CAPBOWL)
		fbneo_add_sources(
			TARGET fbneo_component_itech
			CORE   itech-capbowl
			PRIMARY
				capbowl/d_capbowl.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/capbowl")
	endif()

	if(FBNEO_COMPONENT_ITECH_ITECH32)
		fbneo_add_sources(
			TARGET fbneo_component_itech
			CORE   itech-itech32
			PRIMARY
				itech32/d_itech32.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/itech32")
	endif()

	if(FBNEO_COMPONENT_ITECH_ITECH8)
		fbneo_add_sources(
			TARGET fbneo_component_itech
			CORE   itech-itech8
			PRIMARY
				itech8/d_itech8.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/itech8")
	endif()

	target_link_libraries(fbneo PRIVATE fbneo_component_itech)
endif()
