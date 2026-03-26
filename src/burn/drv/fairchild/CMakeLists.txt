fbneo_require_cpus(f8)
fbneo_components(
	COMPONENTS fairchild
	DEFAULT_ON
	DESCRIPTION "Enable the fairchild driver component."
)

if(FBNEO_COMPONENT_FAIRCHILD)
	fbneo_declare_component(fairchild
		EXTRA_INCLUDES
	)

	fbneo_components(
		COMPONENTS
			fairchild-channelf
		DEFAULT_ON
		DESCRIPTION "Enable individual fairchild machine drivers."
	)

	if(FBNEO_COMPONENT_FAIRCHILD_CHANNELF)
		fbneo_add_sources(
			TARGET fbneo_component_fairchild
			CORE   fairchild-channelf
			PRIMARY
				channelf/d_channelf.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/channelf")
	endif()

	target_link_libraries(fbneo PRIVATE fbneo_component_fairchild)
endif()
