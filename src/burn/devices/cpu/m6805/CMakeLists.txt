# Motorola 6805 / 68HC05 CPU core.
fbneo_components(
	COMPONENTS m6805
	DEFAULT_OFF
	DESCRIPTION "Motorola 6805 / 68HC05 CPU core."
)

if(FBNEO_COMPONENT_M6805)
	fbneo_declare_subsystem(fbneo_cpu_m6805)
	target_include_directories(fbneo_cpu_m6805 PRIVATE
		"${CMAKE_CURRENT_SOURCE_DIR}"
	)

	fbneo_add_sources(
		TARGET fbneo_cpu_m6805
		CORE cpu-m6805
		PRIMARY
			m6805.cpp
			m6805_intf.cpp
		INCLUDED
			m6805.h
			m6805_intf.h
	)
endif()
