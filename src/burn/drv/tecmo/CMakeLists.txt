fbneo_require_cpus(m68k z80)
fbneo_components(
	COMPONENTS tecmo
	DEFAULT_ON
	DESCRIPTION "Enable the tecmo driver component."
)

if(FBNEO_COMPONENT_TECMO)
	fbneo_declare_component(tecmo
		EXTRA_INCLUDES
			"${FBNEO_SOURCE_ROOT}/burn/drv/konami"
			"${FBNEO_SOURCE_ROOT}/burn/drv/dataeast"
	)

	fbneo_components(
		COMPONENTS
			tecmo-bombjack
			tecmo-gaiden
			tecmo-pbaction
			tecmo-senjyo
			tecmo-solomon
			tecmo-tbowl
			tecmo-tecmo
			tecmo-tecmo16
			tecmo-tecmosys
			tecmo-tehkanwc
			tecmo-wc90
			tecmo-wc90b
			tecmo-calorie
		DEFAULT_ON
		DESCRIPTION "Enable individual tecmo machine drivers."
	)

	if(FBNEO_COMPONENT_TECMO_BOMBJACK)
		fbneo_add_sources(
			TARGET fbneo_component_tecmo
			CORE   tecmo-bombjack
			PRIMARY
				bombjack/d_bombjack.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/bombjack")
	endif()

	if(FBNEO_COMPONENT_TECMO_GAIDEN)
		fbneo_add_sources(
			TARGET fbneo_component_tecmo
			CORE   tecmo-gaiden
			PRIMARY
				gaiden/d_gaiden.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/gaiden")
	endif()

	if(FBNEO_COMPONENT_TECMO_PBACTION)
		fbneo_add_sources(
			TARGET fbneo_component_tecmo
			CORE   tecmo-pbaction
			PRIMARY
				pbaction/d_pbaction.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/pbaction")
	endif()

	if(FBNEO_COMPONENT_TECMO_SENJYO)
		fbneo_add_sources(
			TARGET fbneo_component_tecmo
			CORE   tecmo-senjyo
			PRIMARY
				senjyo/d_senjyo.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/senjyo")
	endif()

	if(FBNEO_COMPONENT_TECMO_SOLOMON)
		fbneo_add_sources(
			TARGET fbneo_component_tecmo
			CORE   tecmo-solomon
			PRIMARY
				solomon/d_solomon.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/solomon")
	endif()

	if(FBNEO_COMPONENT_TECMO_TBOWL)
		fbneo_add_sources(
			TARGET fbneo_component_tecmo
			CORE   tecmo-tbowl
			PRIMARY
				tbowl/d_tbowl.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/tbowl")
	endif()

	if(FBNEO_COMPONENT_TECMO_TECMO)
		fbneo_add_sources(
			TARGET fbneo_component_tecmo
			CORE   tecmo-tecmo
			PRIMARY
				tecmo/d_tecmo.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/tecmo")
	endif()

	if(FBNEO_COMPONENT_TECMO_TECMO16)
		fbneo_add_sources(
			TARGET fbneo_component_tecmo
			CORE   tecmo-tecmo16
			PRIMARY
				tecmo16/d_tecmo16.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/tecmo16")
	endif()

	if(FBNEO_COMPONENT_TECMO_TECMOSYS)
		fbneo_add_sources(
			TARGET fbneo_component_tecmo
			CORE   tecmo-tecmosys
			PRIMARY
				tecmosys/d_tecmosys.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/tecmosys")
	endif()

	if(FBNEO_COMPONENT_TECMO_TEHKANWC)
		fbneo_add_sources(
			TARGET fbneo_component_tecmo
			CORE   tecmo-tehkanwc
			PRIMARY
				tehkanwc/d_tehkanwc.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/tehkanwc")
	endif()

	if(FBNEO_COMPONENT_TECMO_WC90)
		fbneo_add_sources(
			TARGET fbneo_component_tecmo
			CORE   tecmo-wc90
			PRIMARY
				wc90/d_wc90.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/wc90")
	endif()

	if(FBNEO_COMPONENT_TECMO_WC90B)
		fbneo_add_sources(
			TARGET fbneo_component_tecmo
			CORE   tecmo-wc90b
			PRIMARY
				wc90b/d_wc90b.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/wc90b")
	endif()


	if(FBNEO_COMPONENT_TECMO_CALORIE)
		fbneo_add_sources(
			TARGET fbneo_component_tecmo
			CORE   tecmo-calorie
			PRIMARY
				calorie/d_calorie.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/calorie")
	endif()
	target_link_libraries(fbneo PRIVATE fbneo_component_tecmo)
endif()
