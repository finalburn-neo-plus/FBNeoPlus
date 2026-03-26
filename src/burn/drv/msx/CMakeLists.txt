fbneo_require_cpus(z80)
fbneo_components(
	COMPONENTS msx
	DEFAULT_ON
	DESCRIPTION "Enable the msx driver component."
)

if(FBNEO_COMPONENT_MSX)
	fbneo_declare_component(msx
		EXTRA_INCLUDES
			"${FBNEO_SOURCE_ROOT}/burn/drv/sega"
			"${FBNEO_SOURCE_ROOT}/burn/drv/dataeast"
			"${FBNEO_SOURCE_ROOT}/burn/drv/taito"
			"${FBNEO_SOURCE_ROOT}/burn/drv/konami"
			"${FBNEO_SOURCE_ROOT}/burn/drv/irem"
	)

	fbneo_components(
		COMPONENTS
			msx-msx
			msx-pengadvb
		DEFAULT_ON
		DESCRIPTION "Enable individual msx machine drivers."
	)

	if(FBNEO_COMPONENT_MSX_MSX)
		fbneo_add_sources(
			TARGET fbneo_component_msx
			CORE   msx-msx
			PRIMARY
				msx/d_msx.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/msx")
	endif()

	if(FBNEO_COMPONENT_MSX_PENGADVB)
		fbneo_add_sources(
			TARGET fbneo_component_msx
			CORE   msx-pengadvb
			PRIMARY
				pengadvb/d_pengadvb.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/pengadvb")
	endif()

	target_link_libraries(fbneo PRIVATE fbneo_component_msx)
endif()
