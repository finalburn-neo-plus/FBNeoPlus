fbneo_require_cpus(m68k sh2 z80)
fbneo_components(
	COMPONENTS kaneko
	DEFAULT_ON
	DESCRIPTION "Enable the kaneko driver component."
)

if(FBNEO_COMPONENT_KANEKO)
	fbneo_declare_component(kaneko
		EXTRA_INCLUDES
			"${FBNEO_SOURCE_ROOT}/burn/drv/konami"
			"${FBNEO_SOURCE_ROOT}/burn/drv/dataeast"
	)

	fbneo_components(
		COMPONENTS
			kaneko-airbustr
			kaneko-djboy
			kaneko-expro02
			kaneko-galpani3
			kaneko-galpanic
			kaneko-hvyunit
			kaneko-jchan
			kaneko-kaneko16
			kaneko-sandscrp
			kaneko-suprnova
			kaneko-hyperpac
		DEFAULT_ON
		DESCRIPTION "Enable individual kaneko machine drivers."
	)

	if(FBNEO_COMPONENT_KANEKO_AIRBUSTR)
		fbneo_add_sources(
			TARGET fbneo_component_kaneko
			CORE   kaneko-airbustr
			PRIMARY
				airbustr/d_airbustr.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/airbustr")
	endif()

	if(FBNEO_COMPONENT_KANEKO_DJBOY)
		fbneo_add_sources(
			TARGET fbneo_component_kaneko
			CORE   kaneko-djboy
			PRIMARY
				djboy/d_djboy.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/djboy")
	endif()

	if(FBNEO_COMPONENT_KANEKO_EXPRO02)
		fbneo_add_sources(
			TARGET fbneo_component_kaneko
			CORE   kaneko-expro02
			PRIMARY
				expro02/d_expro02.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/expro02")
	endif()

	if(FBNEO_COMPONENT_KANEKO_GALPANI3)
		fbneo_add_sources(
			TARGET fbneo_component_kaneko
			CORE   kaneko-galpani3
			PRIMARY
				galpani3/d_galpani3.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/galpani3")
	endif()

	if(FBNEO_COMPONENT_KANEKO_GALPANIC)
		fbneo_add_sources(
			TARGET fbneo_component_kaneko
			CORE   kaneko-galpanic
			PRIMARY
				galpanic/d_galpanic.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/galpanic")
	endif()

	if(FBNEO_COMPONENT_KANEKO_HVYUNIT)
		fbneo_add_sources(
			TARGET fbneo_component_kaneko
			CORE   kaneko-hvyunit
			PRIMARY
				hvyunit/d_hvyunit.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/hvyunit")
	endif()

	if(FBNEO_COMPONENT_KANEKO_JCHAN)
		fbneo_add_sources(
			TARGET fbneo_component_kaneko
			CORE   kaneko-jchan
			PRIMARY
				jchan/d_jchan.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/jchan")
	endif()

	if(FBNEO_COMPONENT_KANEKO_KANEKO16)
		fbneo_add_sources(
			TARGET fbneo_component_kaneko
			CORE   kaneko-kaneko16
			PRIMARY
				kaneko16/d_kaneko16.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/kaneko16")
	endif()

	if(FBNEO_COMPONENT_KANEKO_SANDSCRP)
		fbneo_add_sources(
			TARGET fbneo_component_kaneko
			CORE   kaneko-sandscrp
			PRIMARY
				sandscrp/d_sandscrp.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/sandscrp")
	endif()

	if(FBNEO_COMPONENT_KANEKO_SUPRNOVA)
		fbneo_add_sources(
			TARGET fbneo_component_kaneko
			CORE   kaneko-suprnova
			PRIMARY
				suprnova/d_suprnova.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/suprnova")
	endif()


	if(FBNEO_COMPONENT_KANEKO_HYPERPAC)
		fbneo_add_sources(
			TARGET fbneo_component_kaneko
			CORE   kaneko-hyperpac
			PRIMARY
				hyperpac/d_hyperpac.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/hyperpac")
	endif()
	target_link_libraries(fbneo PRIVATE fbneo_component_kaneko)
endif()
