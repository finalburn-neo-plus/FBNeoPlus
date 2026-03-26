# Motorola 6809 CPU core.
fbneo_components(
	COMPONENTS m6809
	DEFAULT_OFF
	DESCRIPTION "Motorola 6809 CPU core."
)

if(FBNEO_COMPONENT_M6809)
	fbneo_declare_subsystem(fbneo_cpu_m6809)
	target_include_directories(fbneo_cpu_m6809 PRIVATE
		"${CMAKE_CURRENT_SOURCE_DIR}"
	)

	fbneo_add_sources(
		TARGET fbneo_cpu_m6809
		CORE cpu-m6809
		PRIMARY
			m6809.cpp
			m6809_intf.cpp
		INCLUDED
			m6809.h
			m6809_intf.h
	)
endif()
