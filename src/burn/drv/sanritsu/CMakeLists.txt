fbneo_require_cpus(z80)
fbneo_components(
	COMPONENTS sanritsu
	DEFAULT_ON
	DESCRIPTION "Enable the sanritsu driver component."
)

if(FBNEO_COMPONENT_SANRITSU)
	fbneo_declare_component(sanritsu
		EXTRA_INCLUDES
			"${FBNEO_SOURCE_ROOT}/burn/drv/sega"
			"${FBNEO_SOURCE_ROOT}/burn/drv/dataeast"
			"${FBNEO_SOURCE_ROOT}/burn/drv/taito"
			"${FBNEO_SOURCE_ROOT}/burn/drv/konami"
			"${FBNEO_SOURCE_ROOT}/burn/drv/irem"
	)

	fbneo_components(
		COMPONENTS
			sanritsu-appoooh
			sanritsu-bankp
			sanritsu-drmicro
			sanritsu-mjkjidai
			sanritsu-mrjong
			sanritsu-sprcros2
		DEFAULT_ON
		DESCRIPTION "Enable individual sanritsu machine drivers."
	)

	if(FBNEO_COMPONENT_SANRITSU_APPOOOH)
		fbneo_add_sources(
			TARGET fbneo_component_sanritsu
			CORE   sanritsu-appoooh
			PRIMARY
				appoooh/d_appoooh.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/appoooh")
	endif()

	if(FBNEO_COMPONENT_SANRITSU_BANKP)
		fbneo_add_sources(
			TARGET fbneo_component_sanritsu
			CORE   sanritsu-bankp
			PRIMARY
				bankp/d_bankp.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/bankp")
	endif()

	if(FBNEO_COMPONENT_SANRITSU_DRMICRO)
		fbneo_add_sources(
			TARGET fbneo_component_sanritsu
			CORE   sanritsu-drmicro
			PRIMARY
				drmicro/d_drmicro.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/drmicro")
	endif()

	if(FBNEO_COMPONENT_SANRITSU_MJKJIDAI)
		fbneo_add_sources(
			TARGET fbneo_component_sanritsu
			CORE   sanritsu-mjkjidai
			PRIMARY
				mjkjidai/d_mjkjidai.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/mjkjidai")
	endif()

	if(FBNEO_COMPONENT_SANRITSU_MRJONG)
		fbneo_add_sources(
			TARGET fbneo_component_sanritsu
			CORE   sanritsu-mrjong
			PRIMARY
				mrjong/d_mrjong.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/mrjong")
	endif()

	if(FBNEO_COMPONENT_SANRITSU_SPRCROS2)
		fbneo_add_sources(
			TARGET fbneo_component_sanritsu
			CORE   sanritsu-sprcros2
			PRIMARY
				sprcros2/d_sprcros2.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/sprcros2")
	endif()

	target_link_libraries(fbneo PRIVATE fbneo_component_sanritsu)
endif()
