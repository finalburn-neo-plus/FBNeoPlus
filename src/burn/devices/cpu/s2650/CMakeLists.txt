# Signetics 2650 CPU core.
fbneo_components(
	COMPONENTS s2650
	DEFAULT_OFF
	DESCRIPTION "Signetics 2650 CPU core."
)

if(FBNEO_COMPONENT_S2650)
	fbneo_declare_subsystem(fbneo_cpu_s2650)
	target_include_directories(fbneo_cpu_s2650 PRIVATE
		"${CMAKE_CURRENT_SOURCE_DIR}"
	)

	fbneo_add_sources(
		TARGET fbneo_cpu_s2650
		CORE cpu-s2650
		PRIMARY
			s2650.cpp
			s2650_intf.cpp
		INCLUDED
			s2650.h
			s2650_intf.h
	)
endif()
