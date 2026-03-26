fbneo_require_cpus(z80)
fbneo_components(
	COMPONENTS sinclair
	DEFAULT_ON
	DESCRIPTION "Enable the sinclair driver component."
)

if(FBNEO_COMPONENT_SINCLAIR)
	fbneo_declare_component(sinclair)

	# Shared hardware support code – compiled for every sinclair machine.
	fbneo_add_sources(
		TARGET fbneo_component_sinclair
		CORE   sinclair-shared
		PRIMARY
			spectrum.cpp
	)

	fbneo_components(
		COMPONENTS
			sinclair-spectrum
		DEFAULT_ON
		DESCRIPTION "Enable individual sinclair machine drivers."
	)

	if(FBNEO_COMPONENT_SINCLAIR_SPECTRUM)
		fbneo_add_sources(
			TARGET fbneo_component_sinclair
			CORE   sinclair-spectrum
			PRIMARY
				spectrum/d_spectrum.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/spectrum")
	endif()

	target_link_libraries(fbneo PRIVATE fbneo_component_sinclair)
endif()
