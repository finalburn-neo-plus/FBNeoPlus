fbneo_require_cpus(m68k z80)
fbneo_components(
	COMPONENTS alpha
	DEFAULT_ON
	DESCRIPTION "Enable the alpha driver component."
)

if(FBNEO_COMPONENT_ALPHA)
	fbneo_declare_component(alpha
		EXTRA_INCLUDES
			"${FBNEO_SOURCE_ROOT}/burn/drv/sega"
			"${FBNEO_SOURCE_ROOT}/burn/drv/dataeast"
			"${FBNEO_SOURCE_ROOT}/burn/drv/taito"
			"${FBNEO_SOURCE_ROOT}/burn/drv/konami"
			"${FBNEO_SOURCE_ROOT}/burn/drv/irem"
	)

	fbneo_components(
		COMPONENTS
			alpha-alpha68k
			alpha-champbas
			alpha-equites
			alpha-meijinsn
			alpha-alpha68k1
			alpha-alpha68k2
			alpha-splndrbt
		DEFAULT_ON
		DESCRIPTION "Enable individual alpha machine drivers."
	)

	if(FBNEO_COMPONENT_ALPHA_ALPHA68K)
		fbneo_add_sources(
			TARGET fbneo_component_alpha
			CORE   alpha-alpha68k
			PRIMARY
				alpha68k/d_alpha68k.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/alpha68k")
	endif()

	if(FBNEO_COMPONENT_ALPHA_CHAMPBAS)
		fbneo_add_sources(
			TARGET fbneo_component_alpha
			CORE   alpha-champbas
			PRIMARY
				champbas/d_champbas.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/champbas")
	endif()

	if(FBNEO_COMPONENT_ALPHA_EQUITES)
		fbneo_add_sources(
			TARGET fbneo_component_alpha
			CORE   alpha-equites
			PRIMARY
				equites/d_equites.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/equites")
	endif()

	if(FBNEO_COMPONENT_ALPHA_MEIJINSN)
		fbneo_add_sources(
			TARGET fbneo_component_alpha
			CORE   alpha-meijinsn
			PRIMARY
				meijinsn/d_meijinsn.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/meijinsn")
	endif()


	if(FBNEO_COMPONENT_ALPHA_ALPHA68K1)
		fbneo_add_sources(
			TARGET fbneo_component_alpha
			CORE   alpha-alpha68k1
			PRIMARY
				alpha68k1/d_alpha68k1.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/alpha68k1")
	endif()

	if(FBNEO_COMPONENT_ALPHA_ALPHA68K2)
		fbneo_add_sources(
			TARGET fbneo_component_alpha
			CORE   alpha-alpha68k2
			PRIMARY
				alpha68k2/d_alpha68k2.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/alpha68k2")
	endif()

	if(FBNEO_COMPONENT_ALPHA_SPLNDRBT)
		fbneo_add_sources(
			TARGET fbneo_component_alpha
			CORE   alpha-splndrbt
			PRIMARY
				splndrbt/d_splndrbt.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/splndrbt")
	endif()
	target_link_libraries(fbneo PRIVATE fbneo_component_alpha)
endif()
