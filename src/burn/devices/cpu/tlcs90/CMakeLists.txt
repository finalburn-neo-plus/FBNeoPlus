# Toshiba TLCS-90 CPU core.
fbneo_components(
	COMPONENTS tlcs90
	DEFAULT_OFF
	DESCRIPTION "Toshiba TLCS-90 CPU core."
)

if(FBNEO_COMPONENT_TLCS90)
	fbneo_declare_subsystem(fbneo_cpu_tlcs90)
	target_include_directories(fbneo_cpu_tlcs90 PRIVATE
		"${CMAKE_CURRENT_SOURCE_DIR}"
	)

	fbneo_add_sources(
		TARGET fbneo_cpu_tlcs90
		CORE cpu-tlcs90
		PRIMARY
			tlcs90.cpp
			tlcs90_intf.cpp
		INCLUDED
			tlcs90_intf.h
	)
endif()
