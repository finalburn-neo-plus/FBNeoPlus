# Toshiba TLCS-900 CPU core.
fbneo_components(
	COMPONENTS tlcs900
	DEFAULT_OFF
	DESCRIPTION "Toshiba TLCS-900 CPU core."
)

if(FBNEO_COMPONENT_TLCS900)
	fbneo_declare_subsystem(fbneo_cpu_tlcs900)
	target_include_directories(fbneo_cpu_tlcs900 PRIVATE
		"${CMAKE_CURRENT_SOURCE_DIR}"
	)

	fbneo_add_sources(
		TARGET fbneo_cpu_tlcs900
		CORE cpu-tlcs900
		PRIMARY
			tlcs900.cpp
		INCLUDED
			tlcs900.h
			tlcs900_intf.h
	)
endif()
