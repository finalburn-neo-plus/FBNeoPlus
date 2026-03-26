fbneo_require_cpus(h6280)
fbneo_components(
	COMPONENTS nec
	DEFAULT_ON
	DESCRIPTION "Enable the nec driver component."
)

if(FBNEO_COMPONENT_NEC)
	fbneo_declare_component(nec)

	# Shared hardware support code – compiled for every nec machine.
	fbneo_add_sources(
		TARGET fbneo_component_nec
		CORE   nec-shared
		PRIMARY
			pce.cpp
	)

	fbneo_components(
		COMPONENTS
			nec-pce
		DEFAULT_ON
		DESCRIPTION "Enable individual nec machine drivers."
	)

	if(FBNEO_COMPONENT_NEC_PCE)
		fbneo_add_sources(
			TARGET fbneo_component_nec
			CORE   nec-pce
			PRIMARY
				pce/d_pce.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/pce")
	endif()

	target_link_libraries(fbneo PRIVATE fbneo_component_nec)
endif()
