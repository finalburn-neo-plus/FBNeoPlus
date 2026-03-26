# Intel 8051 / MCS-51 CPU core.
fbneo_components(
	COMPONENTS i8051
	DEFAULT_OFF
	DESCRIPTION "Intel 8051 / MCS-51 CPU core."
)

if(FBNEO_COMPONENT_I8051)
	fbneo_declare_subsystem(fbneo_cpu_i8051)
	target_include_directories(fbneo_cpu_i8051 PRIVATE
		"${CMAKE_CURRENT_SOURCE_DIR}"
	)

	fbneo_add_sources(
		TARGET fbneo_cpu_i8051
		CORE cpu-i8051
		PRIMARY
			mcs51.cpp
		INCLUDED
			mcs51.h
	)
endif()
