fbneo_require_cpus(e132xs m68k)
fbneo_components(
	COMPONENTS promat
	DEFAULT_ON
	DESCRIPTION "Enable the promat driver component."
)

if(FBNEO_COMPONENT_PROMAT)
	fbneo_declare_component(promat
		EXTRA_INCLUDES
			"${FBNEO_SOURCE_ROOT}/burn/drv/konami"
			"${FBNEO_SOURCE_ROOT}/burn/drv/dataeast"
	)

	fbneo_components(
		COMPONENTS
			promat-1945kiii
			promat-3x3puzzl
			promat-gstream
			promat-x2222
		DEFAULT_ON
		DESCRIPTION "Enable individual promat machine drivers."
	)

	if(FBNEO_COMPONENT_PROMAT_1945KIII)
		fbneo_add_sources(
			TARGET fbneo_component_promat
			CORE   promat-1945kiii
			PRIMARY
				1945kiii/d_1945kiii.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/1945kiii")
	endif()

	if(FBNEO_COMPONENT_PROMAT_3X3PUZZL)
		fbneo_add_sources(
			TARGET fbneo_component_promat
			CORE   promat-3x3puzzl
			PRIMARY
				3x3puzzl/d_3x3puzzl.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/3x3puzzl")
	endif()

	if(FBNEO_COMPONENT_PROMAT_GSTREAM)
		fbneo_add_sources(
			TARGET fbneo_component_promat
			CORE   promat-gstream
			PRIMARY
				gstream/d_gstream.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/gstream")
	endif()


	if(FBNEO_COMPONENT_PROMAT_X2222)
		fbneo_add_sources(
			TARGET fbneo_component_promat
			CORE   promat-x2222
			PRIMARY
				x2222/d_x2222.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/x2222")
	endif()
	target_link_libraries(fbneo PRIVATE fbneo_component_promat)
endif()
