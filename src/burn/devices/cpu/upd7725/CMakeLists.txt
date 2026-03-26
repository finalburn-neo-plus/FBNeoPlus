# NEC uPD7725 DSP core.
fbneo_components(
	COMPONENTS upd7725
	DEFAULT_OFF
	DESCRIPTION "NEC uPD7725 DSP core."
)

if(FBNEO_COMPONENT_UPD7725)
	fbneo_declare_subsystem(fbneo_cpu_upd7725)
	target_include_directories(fbneo_cpu_upd7725 PRIVATE
		"${CMAKE_CURRENT_SOURCE_DIR}"
	)

	fbneo_add_sources(
		TARGET fbneo_cpu_upd7725
		CORE cpu-upd7725
		PRIMARY
			upd7725.cpp
		INCLUDED
			upd7725.h
	)
endif()
