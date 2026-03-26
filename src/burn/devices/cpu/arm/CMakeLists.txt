# ARM (v2/v3) CPU core.
fbneo_components(
	COMPONENTS arm
	DEFAULT_OFF
	DESCRIPTION "ARM (v2/v3) CPU core."
)

if(FBNEO_COMPONENT_ARM)
	fbneo_declare_subsystem(fbneo_cpu_arm)
	target_include_directories(fbneo_cpu_arm PRIVATE
		"${CMAKE_CURRENT_SOURCE_DIR}"
	)

	fbneo_add_sources(
		TARGET fbneo_cpu_arm
		CORE cpu-arm
		PRIMARY
			arm.cpp
			arm_intf.cpp
		INCLUDED
			arm_intf.h
	)
endif()
