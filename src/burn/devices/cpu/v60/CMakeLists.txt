# NEC V60 CPU core.
fbneo_components(
	COMPONENTS v60
	DEFAULT_OFF
	DESCRIPTION "NEC V60 CPU core."
)

if(FBNEO_COMPONENT_V60)
	fbneo_declare_subsystem(fbneo_cpu_v60)
	target_include_directories(fbneo_cpu_v60 PRIVATE
		"${CMAKE_CURRENT_SOURCE_DIR}"
	)

	fbneo_add_sources(
		TARGET fbneo_cpu_v60
		CORE cpu-v60
		PRIMARY
			v60.cpp
		INCLUDED
			v60.h
			v60_intf.h
	)
endif()
