# Fujitsu MB88xx MCU core.
fbneo_components(
	COMPONENTS mb88xx
	DEFAULT_OFF
	DESCRIPTION "Fujitsu MB88xx MCU core."
)

if(FBNEO_COMPONENT_MB88XX)
	fbneo_declare_subsystem(fbneo_cpu_mb88xx)
	target_include_directories(fbneo_cpu_mb88xx PRIVATE
		"${CMAKE_CURRENT_SOURCE_DIR}"
	)

	fbneo_add_sources(
		TARGET fbneo_cpu_mb88xx
		CORE cpu-mb88xx
		PRIMARY
			mb88xx.cpp
		INCLUDED
			mb88xx_intf.h
	)
endif()
