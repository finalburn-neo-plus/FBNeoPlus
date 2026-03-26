fbneo_require_cpus(m68k pic16c5x)
fbneo_components(
	COMPONENTS playmark
	DEFAULT_ON
	DESCRIPTION "Enable the playmark driver component."
)

if(FBNEO_COMPONENT_PLAYMARK)
	fbneo_declare_component(playmark
		EXTRA_INCLUDES
			"${FBNEO_SOURCE_ROOT}/burn/drv/konami"
			"${FBNEO_SOURCE_ROOT}/burn/drv/dataeast"
	)

	fbneo_components(
		COMPONENTS
			playmark-drtomy
			playmark-playmark
			playmark-powerbal
			playmark-sderby
		DEFAULT_ON
		DESCRIPTION "Enable individual playmark machine drivers."
	)

	if(FBNEO_COMPONENT_PLAYMARK_DRTOMY)
		fbneo_add_sources(
			TARGET fbneo_component_playmark
			CORE   playmark-drtomy
			PRIMARY
				drtomy/d_drtomy.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/drtomy")
	endif()

	if(FBNEO_COMPONENT_PLAYMARK_PLAYMARK)
		fbneo_add_sources(
			TARGET fbneo_component_playmark
			CORE   playmark-playmark
			PRIMARY
				playmark/d_playmark.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/playmark")
	endif()

	if(FBNEO_COMPONENT_PLAYMARK_POWERBAL)
		fbneo_add_sources(
			TARGET fbneo_component_playmark
			CORE   playmark-powerbal
			PRIMARY
				powerbal/d_powerbal.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/powerbal")
	endif()

	if(FBNEO_COMPONENT_PLAYMARK_SDERBY)
		fbneo_add_sources(
			TARGET fbneo_component_playmark
			CORE   playmark-sderby
			PRIMARY
				sderby/d_sderby.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/sderby")
	endif()

	target_link_libraries(fbneo PRIVATE fbneo_component_playmark)
endif()
