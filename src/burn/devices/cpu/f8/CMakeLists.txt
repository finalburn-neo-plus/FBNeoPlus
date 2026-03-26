# Fairchild F8 CPU core.
fbneo_components(
	COMPONENTS f8
	DEFAULT_OFF
	DESCRIPTION "Fairchild F8 CPU core."
)

if(FBNEO_COMPONENT_F8)
	fbneo_declare_subsystem(fbneo_cpu_f8)
	target_include_directories(fbneo_cpu_f8 PRIVATE
		"${CMAKE_CURRENT_SOURCE_DIR}"
	)

	fbneo_add_sources(
		TARGET fbneo_cpu_f8
		CORE cpu-f8
		PRIMARY
			f8.cpp
		INCLUDED
			f8.h
	)
endif()
