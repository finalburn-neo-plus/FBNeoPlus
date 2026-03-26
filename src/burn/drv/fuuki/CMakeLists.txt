fbneo_require_cpus(m68k z80)
fbneo_components(
	COMPONENTS fuuki
	DEFAULT_ON
	DESCRIPTION "Enable the fuuki driver component."
)

if(FBNEO_COMPONENT_FUUKI)
	fbneo_declare_component(fuuki
		EXTRA_INCLUDES
			"${FBNEO_SOURCE_ROOT}/burn/drv/konami"
			"${FBNEO_SOURCE_ROOT}/burn/drv/dataeast"
	)

	fbneo_components(
		COMPONENTS
			fuuki-fuukifg2
			fuuki-fuukifg3
		DEFAULT_ON
		DESCRIPTION "Enable individual fuuki machine drivers."
	)

	if(FBNEO_COMPONENT_FUUKI_FUUKIFG2)
		fbneo_add_sources(
			TARGET fbneo_component_fuuki
			CORE   fuuki-fuukifg2
			PRIMARY
				fuukifg2/d_fuukifg2.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/fuukifg2")
	endif()

	if(FBNEO_COMPONENT_FUUKI_FUUKIFG3)
		fbneo_add_sources(
			TARGET fbneo_component_fuuki
			CORE   fuuki-fuukifg3
			PRIMARY
				fuukifg3/d_fuukifg3.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/fuukifg3")
	endif()

	target_link_libraries(fbneo PRIVATE fbneo_component_fuuki)
endif()
