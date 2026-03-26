# Hitachi HD6309 CPU core.
fbneo_components(
	COMPONENTS hd6309
	DEFAULT_OFF
	DESCRIPTION "Hitachi HD6309 CPU core."
)

if(FBNEO_COMPONENT_HD6309)
	fbneo_declare_subsystem(fbneo_cpu_hd6309)
	target_include_directories(fbneo_cpu_hd6309 PRIVATE
		"${CMAKE_CURRENT_SOURCE_DIR}"
	)

	fbneo_add_sources(
		TARGET fbneo_cpu_hd6309
		CORE cpu-hd6309
		PRIMARY
			hd6309.cpp
			hd6309_intf.cpp
		INCLUDED
			hd6309.h
			hd6309_intf.h
	)
endif()
