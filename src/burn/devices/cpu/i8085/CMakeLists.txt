# Intel 8085 CPU core.
fbneo_components(
	COMPONENTS i8085
	DEFAULT_OFF
	DESCRIPTION "Intel 8085 CPU core."
)

if(FBNEO_COMPONENT_I8085)
	fbneo_declare_subsystem(fbneo_cpu_i8085)
	target_include_directories(fbneo_cpu_i8085 PRIVATE
		"${CMAKE_CURRENT_SOURCE_DIR}"
	)

	fbneo_add_sources(
		TARGET fbneo_cpu_i8085
		CORE cpu-i8085
		PRIMARY
			i8085.cpp
		INCLUDED
			i8085.h
			i8085_intf.h
	)
endif()
