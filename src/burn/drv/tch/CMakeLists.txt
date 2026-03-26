fbneo_require_cpus(m68k pic16c5x z80)
fbneo_components(
	COMPONENTS tch
	DEFAULT_ON
	DESCRIPTION "Enable the tch driver component."
)

if(FBNEO_COMPONENT_TCH)
	fbneo_declare_component(tch
		EXTRA_INCLUDES
			"${FBNEO_SOURCE_ROOT}/burn/drv/konami"
			"${FBNEO_SOURCE_ROOT}/burn/drv/dataeast"
	)

	fbneo_components(
		COMPONENTS
			tch-kickgoal
			tch-speedspn
			tch-topdrive
		DEFAULT_ON
		DESCRIPTION "Enable individual tch machine drivers."
	)

	if(FBNEO_COMPONENT_TCH_KICKGOAL)
		fbneo_add_sources(
			TARGET fbneo_component_tch
			CORE   tch-kickgoal
			PRIMARY
				kickgoal/d_kickgoal.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/kickgoal")
	endif()

	if(FBNEO_COMPONENT_TCH_SPEEDSPN)
		fbneo_add_sources(
			TARGET fbneo_component_tch
			CORE   tch-speedspn
			PRIMARY
				speedspn/d_speedspn.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/speedspn")
	endif()

	if(FBNEO_COMPONENT_TCH_TOPDRIVE)
		fbneo_add_sources(
			TARGET fbneo_component_tch
			CORE   tch-topdrive
			PRIMARY
				topdrive/d_topdrive.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/topdrive")
	endif()

	target_link_libraries(fbneo PRIVATE fbneo_component_tch)
endif()
