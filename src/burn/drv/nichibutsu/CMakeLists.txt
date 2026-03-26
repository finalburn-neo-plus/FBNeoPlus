fbneo_require_cpus(i8051 m6800 m68k z80)
fbneo_components(
	COMPONENTS nichibutsu
	DEFAULT_ON
	DESCRIPTION "Enable the nichibutsu driver component."
)

if(FBNEO_COMPONENT_NICHIBUTSU)
	fbneo_declare_component(nichibutsu
		EXTRA_INCLUDES
			"${FBNEO_SOURCE_ROOT}/burn/drv/sega"
			"${FBNEO_SOURCE_ROOT}/burn/drv/dataeast"
			"${FBNEO_SOURCE_ROOT}/burn/drv/taito"
			"${FBNEO_SOURCE_ROOT}/burn/drv/konami"
			"${FBNEO_SOURCE_ROOT}/burn/drv/irem"
	)

	fbneo_components(
		COMPONENTS
			nichibutsu-armedf
			nichibutsu-cclimber
			nichibutsu-clshroad
			nichibutsu-cop01
			nichibutsu-dacholer
			nichibutsu-galivan
			nichibutsu-magmax
			nichibutsu-seicross
			nichibutsu-terracre
			nichibutsu-tubep
			nichibutsu-wiping
		DEFAULT_ON
		DESCRIPTION "Enable individual nichibutsu machine drivers."
	)

	if(FBNEO_COMPONENT_NICHIBUTSU_ARMEDF)
		fbneo_add_sources(
			TARGET fbneo_component_nichibutsu
			CORE   nichibutsu-armedf
			PRIMARY
				armedf/d_armedf.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/armedf")
	endif()

	if(FBNEO_COMPONENT_NICHIBUTSU_CCLIMBER)
		fbneo_add_sources(
			TARGET fbneo_component_nichibutsu
			CORE   nichibutsu-cclimber
			PRIMARY
				cclimber/d_cclimber.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/cclimber")
	endif()

	if(FBNEO_COMPONENT_NICHIBUTSU_CLSHROAD)
		fbneo_add_sources(
			TARGET fbneo_component_nichibutsu
			CORE   nichibutsu-clshroad
			PRIMARY
				clshroad/d_clshroad.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/clshroad")
	endif()

	if(FBNEO_COMPONENT_NICHIBUTSU_COP01)
		fbneo_add_sources(
			TARGET fbneo_component_nichibutsu
			CORE   nichibutsu-cop01
			PRIMARY
				cop01/d_cop01.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/cop01")
	endif()

	if(FBNEO_COMPONENT_NICHIBUTSU_DACHOLER)
		fbneo_add_sources(
			TARGET fbneo_component_nichibutsu
			CORE   nichibutsu-dacholer
			PRIMARY
				dacholer/d_dacholer.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/dacholer")
	endif()

	if(FBNEO_COMPONENT_NICHIBUTSU_GALIVAN)
		fbneo_add_sources(
			TARGET fbneo_component_nichibutsu
			CORE   nichibutsu-galivan
			PRIMARY
				galivan/d_galivan.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/galivan")
	endif()

	if(FBNEO_COMPONENT_NICHIBUTSU_MAGMAX)
		fbneo_add_sources(
			TARGET fbneo_component_nichibutsu
			CORE   nichibutsu-magmax
			PRIMARY
				magmax/d_magmax.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/magmax")
	endif()

	if(FBNEO_COMPONENT_NICHIBUTSU_SEICROSS)
		fbneo_add_sources(
			TARGET fbneo_component_nichibutsu
			CORE   nichibutsu-seicross
			PRIMARY
				seicross/d_seicross.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/seicross")
	endif()

	if(FBNEO_COMPONENT_NICHIBUTSU_TERRACRE)
		fbneo_add_sources(
			TARGET fbneo_component_nichibutsu
			CORE   nichibutsu-terracre
			PRIMARY
				terracre/d_terracre.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/terracre")
	endif()

	if(FBNEO_COMPONENT_NICHIBUTSU_TUBEP)
		fbneo_add_sources(
			TARGET fbneo_component_nichibutsu
			CORE   nichibutsu-tubep
			PRIMARY
				tubep/d_tubep.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/tubep")
	endif()

	if(FBNEO_COMPONENT_NICHIBUTSU_WIPING)
		fbneo_add_sources(
			TARGET fbneo_component_nichibutsu
			CORE   nichibutsu-wiping
			PRIMARY
				wiping/d_wiping.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/wiping")
	endif()

	target_link_libraries(fbneo PRIVATE fbneo_component_nichibutsu)
endif()
