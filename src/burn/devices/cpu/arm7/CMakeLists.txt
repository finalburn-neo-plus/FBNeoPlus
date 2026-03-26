# ARM7 CPU core.
fbneo_components(
	COMPONENTS arm7
	DEFAULT_OFF
	DESCRIPTION "ARM7 CPU core."
)

if(FBNEO_COMPONENT_ARM7)
	fbneo_declare_subsystem(fbneo_cpu_arm7)
	target_include_directories(fbneo_cpu_arm7 PRIVATE
		"${CMAKE_CURRENT_SOURCE_DIR}"
	)

	fbneo_add_sources(
		TARGET fbneo_cpu_arm7
		CORE cpu-arm7
		PRIMARY
			arm7.cpp
			arm7_intf.cpp
		INCLUDED
			arm7_intf.h
			arm7core.h
	)
endif()
