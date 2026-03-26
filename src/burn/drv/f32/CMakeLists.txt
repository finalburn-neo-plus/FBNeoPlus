fbneo_require_cpus(e132xs m68k z80)
fbneo_components(
	COMPONENTS f32
	DEFAULT_ON
	DESCRIPTION "Enable the f32 driver component."
)

if(FBNEO_COMPONENT_F32)
	fbneo_declare_component(f32
		EXTRA_INCLUDES
			"${FBNEO_SOURCE_ROOT}/burn/drv/konami"
			"${FBNEO_SOURCE_ROOT}/burn/drv/dataeast"
	)

	fbneo_components(
		COMPONENTS
			f32-crospang
			f32-f-32
			f32-silvmil
		DEFAULT_ON
		DESCRIPTION "Enable individual f32 machine drivers."
	)

	if(FBNEO_COMPONENT_F32_CROSPANG)
		fbneo_add_sources(
			TARGET fbneo_component_f32
			CORE   f32-crospang
			PRIMARY
				crospang/d_crospang.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/crospang")
	endif()

	if(FBNEO_COMPONENT_F32_F_32)
		fbneo_add_sources(
			TARGET fbneo_component_f32
			CORE   f32-f-32
			PRIMARY
				f-32/d_f-32.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/f-32")
	endif()

	if(FBNEO_COMPONENT_F32_SILVMIL)
		fbneo_add_sources(
			TARGET fbneo_component_f32
			CORE   f32-silvmil
			PRIMARY
				silvmil/d_silvmil.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/silvmil")
	endif()

	target_link_libraries(fbneo PRIVATE fbneo_component_f32)
endif()
