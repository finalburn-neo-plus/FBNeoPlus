fbneo_require_cpus(m6502 m68k tlcs900 z80)
fbneo_components(
	COMPONENTS snk
	DEFAULT_ON
	DESCRIPTION "Enable the snk driver component."
)

if(FBNEO_COMPONENT_SNK)
	fbneo_declare_component(snk
		EXTRA_INCLUDES
			"${FBNEO_SOURCE_ROOT}/burn/drv/konami"
			"${FBNEO_SOURCE_ROOT}/burn/drv/dataeast"
	)

	fbneo_components(
		COMPONENTS
			snk-bbusters
			snk-lasso
			snk-mainsnk
			snk-miconkit
			snk-munchmo
			snk-ngp
			snk-prehisle
			snk-snk
			snk-snk6502
			snk-snk68
		DEFAULT_ON
		DESCRIPTION "Enable individual snk machine drivers."
	)

	if(FBNEO_COMPONENT_SNK_BBUSTERS)
		fbneo_add_sources(
			TARGET fbneo_component_snk
			CORE   snk-bbusters
			PRIMARY
				bbusters/d_bbusters.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/bbusters")
	endif()

	if(FBNEO_COMPONENT_SNK_LASSO)
		fbneo_add_sources(
			TARGET fbneo_component_snk
			CORE   snk-lasso
			PRIMARY
				lasso/d_lasso.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/lasso")
	endif()

	if(FBNEO_COMPONENT_SNK_MAINSNK)
		fbneo_add_sources(
			TARGET fbneo_component_snk
			CORE   snk-mainsnk
			PRIMARY
				mainsnk/d_mainsnk.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/mainsnk")
	endif()

	if(FBNEO_COMPONENT_SNK_MICONKIT)
		fbneo_add_sources(
			TARGET fbneo_component_snk
			CORE   snk-miconkit
			PRIMARY
				miconkit/d_miconkit.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/miconkit")
	endif()

	if(FBNEO_COMPONENT_SNK_MUNCHMO)
		fbneo_add_sources(
			TARGET fbneo_component_snk
			CORE   snk-munchmo
			PRIMARY
				munchmo/d_munchmo.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/munchmo")
	endif()

	if(FBNEO_COMPONENT_SNK_NGP)
		fbneo_add_sources(
			TARGET fbneo_component_snk
			CORE   snk-ngp
			PRIMARY
				ngp/d_ngp.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/ngp")
	endif()

	if(FBNEO_COMPONENT_SNK_PREHISLE)
		fbneo_add_sources(
			TARGET fbneo_component_snk
			CORE   snk-prehisle
			PRIMARY
				prehisle/d_prehisle.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/prehisle")
	endif()

	if(FBNEO_COMPONENT_SNK_SNK)
		fbneo_add_sources(
			TARGET fbneo_component_snk
			CORE   snk-snk
			PRIMARY
				snk/d_snk.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/snk")
	endif()

	if(FBNEO_COMPONENT_SNK_SNK6502)
		fbneo_add_sources(
			TARGET fbneo_component_snk
			CORE   snk-snk6502
			PRIMARY
				snk6502/d_snk6502.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/snk6502")
	endif()

	if(FBNEO_COMPONENT_SNK_SNK68)
		fbneo_add_sources(
			TARGET fbneo_component_snk
			CORE   snk-snk68
			PRIMARY
				snk68/d_snk68.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/snk68")
	endif()

	target_link_libraries(fbneo PRIVATE fbneo_component_snk)
endif()
