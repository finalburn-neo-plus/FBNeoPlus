fbneo_require_cpus(z80)
fbneo_components(
	COMPONENTS universal
	DEFAULT_ON
	DESCRIPTION "Enable the universal driver component."
)

if(FBNEO_COMPONENT_UNIVERSAL)
	fbneo_declare_component(universal
		EXTRA_INCLUDES
			"${FBNEO_SOURCE_ROOT}/burn/drv/sega"
			"${FBNEO_SOURCE_ROOT}/burn/drv/dataeast"
			"${FBNEO_SOURCE_ROOT}/burn/drv/taito"
			"${FBNEO_SOURCE_ROOT}/burn/drv/konami"
			"${FBNEO_SOURCE_ROOT}/burn/drv/irem"
	)

	fbneo_components(
		COMPONENTS
			universal-cheekyms
			universal-docastle
			universal-ladybug
			universal-mrdo
			universal-redclash
		DEFAULT_ON
		DESCRIPTION "Enable individual universal machine drivers."
	)

	if(FBNEO_COMPONENT_UNIVERSAL_CHEEKYMS)
		fbneo_add_sources(
			TARGET fbneo_component_universal
			CORE   universal-cheekyms
			PRIMARY
				cheekyms/d_cheekyms.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/cheekyms")
	endif()

	if(FBNEO_COMPONENT_UNIVERSAL_DOCASTLE)
		fbneo_add_sources(
			TARGET fbneo_component_universal
			CORE   universal-docastle
			PRIMARY
				docastle/d_docastle.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/docastle")
	endif()

	if(FBNEO_COMPONENT_UNIVERSAL_LADYBUG)
		fbneo_add_sources(
			TARGET fbneo_component_universal
			CORE   universal-ladybug
			PRIMARY
				ladybug/d_ladybug.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/ladybug")
	endif()

	if(FBNEO_COMPONENT_UNIVERSAL_MRDO)
		fbneo_add_sources(
			TARGET fbneo_component_universal
			CORE   universal-mrdo
			PRIMARY
				mrdo/d_mrdo.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/mrdo")
	endif()


	if(FBNEO_COMPONENT_UNIVERSAL_REDCLASH)
		fbneo_add_sources(
			TARGET fbneo_component_universal
			CORE   universal-redclash
			PRIMARY
				redclash/d_redclash.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/redclash")
	endif()
	target_link_libraries(fbneo PRIVATE fbneo_component_universal)
endif()
