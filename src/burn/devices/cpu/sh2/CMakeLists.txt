# Hitachi SH-2 CPU core.
fbneo_components(
	COMPONENTS sh2
	DEFAULT_OFF
	DESCRIPTION "Hitachi SH-2 CPU core."
)

if(FBNEO_COMPONENT_SH2)
	fbneo_declare_subsystem(fbneo_cpu_sh2)
	target_include_directories(fbneo_cpu_sh2 PRIVATE
		"${CMAKE_CURRENT_SOURCE_DIR}"
	)

	fbneo_add_sources(
		TARGET fbneo_cpu_sh2
		CORE cpu-sh2
		PRIMARY
			sh2.cpp
		INCLUDED
			sh2_intf.h
	)
endif()
