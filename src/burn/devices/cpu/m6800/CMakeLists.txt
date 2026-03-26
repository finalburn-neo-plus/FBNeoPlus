# Motorola 6800 CPU core.
fbneo_components(
	COMPONENTS m6800
	DEFAULT_OFF
	DESCRIPTION "Motorola 6800 CPU core."
)

if(FBNEO_COMPONENT_M6800)
	fbneo_declare_subsystem(fbneo_cpu_m6800)
	target_include_directories(fbneo_cpu_m6800 PRIVATE
		"${CMAKE_CURRENT_SOURCE_DIR}"
	)

	fbneo_add_sources(
		TARGET fbneo_cpu_m6800
		CORE cpu-m6800
		PRIMARY
			m6800.cpp
			m6800_intf.cpp
		INCLUDED
			m6800.h
			m6800_intf.h
	)
endif()
