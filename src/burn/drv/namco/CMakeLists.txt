fbneo_require_cpus(i8085 m377 m6502 m6800 m6805 m6809 m68k z180 z80)
fbneo_components(
	COMPONENTS namco
	DEFAULT_ON
	DESCRIPTION "Enable the namco driver component."
)

if(FBNEO_COMPONENT_NAMCO)
	fbneo_declare_component(namco
		EXTRA_INCLUDES
			"${FBNEO_SOURCE_ROOT}/burn/drv/konami"
			"${FBNEO_SOURCE_ROOT}/burn/drv/dataeast"
	)

	fbneo_components(
		COMPONENTS
			namco-20pacgal
			namco-baraduke
			namco-galaga
			namco-gaplus
			namco-mappy
			namco-namcona1
			namco-namconb1
			namco-namcos1
			namco-namcos2
			namco-namcos86
			namco-pacland
			namco-rallyx
			namco-skykid
			namco-tceptor
			namco-toypop
			namco-warpwarp
		DEFAULT_ON
		DESCRIPTION "Enable individual namco machine drivers."
	)

	if(FBNEO_COMPONENT_NAMCO_20PACGAL)
		fbneo_add_sources(
			TARGET fbneo_component_namco
			CORE   namco-20pacgal
			PRIMARY
				20pacgal/d_20pacgal.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/20pacgal")
	endif()

	if(FBNEO_COMPONENT_NAMCO_BARADUKE)
		fbneo_add_sources(
			TARGET fbneo_component_namco
			CORE   namco-baraduke
			PRIMARY
				baraduke/d_baraduke.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/baraduke")
	endif()

	if(FBNEO_COMPONENT_NAMCO_GALAGA)
		fbneo_add_sources(
			TARGET fbneo_component_namco
			CORE   namco-galaga
			PRIMARY
				galaga/d_galaga.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/galaga")
	endif()

	if(FBNEO_COMPONENT_NAMCO_GAPLUS)
		fbneo_add_sources(
			TARGET fbneo_component_namco
			CORE   namco-gaplus
			PRIMARY
				gaplus/d_gaplus.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/gaplus")
	endif()

	if(FBNEO_COMPONENT_NAMCO_MAPPY)
		fbneo_add_sources(
			TARGET fbneo_component_namco
			CORE   namco-mappy
			PRIMARY
				mappy/d_mappy.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/mappy")
	endif()

	if(FBNEO_COMPONENT_NAMCO_NAMCONA1)
		fbneo_add_sources(
			TARGET fbneo_component_namco
			CORE   namco-namcona1
			PRIMARY
				namcona1/d_namcona1.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/namcona1")
	endif()

	if(FBNEO_COMPONENT_NAMCO_NAMCONB1)
		fbneo_add_sources(
			TARGET fbneo_component_namco
			CORE   namco-namconb1
			PRIMARY
				namconb1/d_namconb1.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/namconb1")
	endif()

	if(FBNEO_COMPONENT_NAMCO_NAMCOS1)
		fbneo_add_sources(
			TARGET fbneo_component_namco
			CORE   namco-namcos1
			PRIMARY
				namcos1/d_namcos1.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/namcos1")
	endif()

	if(FBNEO_COMPONENT_NAMCO_NAMCOS2)
		fbneo_add_sources(
			TARGET fbneo_component_namco
			CORE   namco-namcos2
			PRIMARY
				namcos2/d_namcos2.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/namcos2")
	endif()

	if(FBNEO_COMPONENT_NAMCO_NAMCOS86)
		fbneo_add_sources(
			TARGET fbneo_component_namco
			CORE   namco-namcos86
			PRIMARY
				namcos86/d_namcos86.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/namcos86")
	endif()

	if(FBNEO_COMPONENT_NAMCO_PACLAND)
		fbneo_add_sources(
			TARGET fbneo_component_namco
			CORE   namco-pacland
			PRIMARY
				pacland/d_pacland.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/pacland")
	endif()

	if(FBNEO_COMPONENT_NAMCO_RALLYX)
		fbneo_add_sources(
			TARGET fbneo_component_namco
			CORE   namco-rallyx
			PRIMARY
				rallyx/d_rallyx.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/rallyx")
	endif()

	if(FBNEO_COMPONENT_NAMCO_SKYKID)
		fbneo_add_sources(
			TARGET fbneo_component_namco
			CORE   namco-skykid
			PRIMARY
				skykid/d_skykid.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/skykid")
	endif()

	if(FBNEO_COMPONENT_NAMCO_TCEPTOR)
		fbneo_add_sources(
			TARGET fbneo_component_namco
			CORE   namco-tceptor
			PRIMARY
				tceptor/d_tceptor.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/tceptor")
	endif()

	if(FBNEO_COMPONENT_NAMCO_TOYPOP)
		fbneo_add_sources(
			TARGET fbneo_component_namco
			CORE   namco-toypop
			PRIMARY
				toypop/d_toypop.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/toypop")
	endif()

	if(FBNEO_COMPONENT_NAMCO_WARPWARP)
		fbneo_add_sources(
			TARGET fbneo_component_namco
			CORE   namco-warpwarp
			PRIMARY
				warpwarp/d_warpwarp.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/warpwarp")
	endif()

	target_link_libraries(fbneo PRIVATE fbneo_component_namco)
endif()
