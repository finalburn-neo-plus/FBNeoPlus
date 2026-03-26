# Hitachi HMCS40 MCU core.
fbneo_components(
	COMPONENTS hmcs40
	DEFAULT_OFF
	DESCRIPTION "Hitachi HMCS40 MCU core."
)

if(FBNEO_COMPONENT_HMCS40)
	fbneo_declare_subsystem(fbneo_cpu_hmcs40)
	target_include_directories(fbneo_cpu_hmcs40 PRIVATE
		"${CMAKE_CURRENT_SOURCE_DIR}"
	)

	fbneo_add_sources(
		TARGET fbneo_cpu_hmcs40
		CORE cpu-hmcs40
		PRIMARY
			hmcs40.cpp
		INCLUDED
			hmcs40.h
			hmcs40op.cpp
	)
endif()
