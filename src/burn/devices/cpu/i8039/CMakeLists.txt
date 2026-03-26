# Intel 8039 / MCS-48 CPU core.
fbneo_components(
	COMPONENTS i8039
	DEFAULT_OFF
	DESCRIPTION "Intel 8039 / MCS-48 CPU core."
)

if(FBNEO_COMPONENT_I8039)
	fbneo_declare_subsystem(fbneo_cpu_i8039)
	target_include_directories(fbneo_cpu_i8039 PRIVATE
		"${CMAKE_CURRENT_SOURCE_DIR}"
	)

	fbneo_add_sources(
		TARGET fbneo_cpu_i8039
		CORE cpu-i8039
		PRIMARY
			i8039.cpp
		INCLUDED
			i8039.h
	)
endif()
