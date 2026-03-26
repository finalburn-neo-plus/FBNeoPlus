# Texas Instruments TMS32010 DSP core.
fbneo_components(
	COMPONENTS tms32010
	DEFAULT_OFF
	DESCRIPTION "Texas Instruments TMS32010 DSP core."
)

if(FBNEO_COMPONENT_TMS32010)
	fbneo_declare_subsystem(fbneo_cpu_tms32010)
	target_include_directories(fbneo_cpu_tms32010 PRIVATE
		"${CMAKE_CURRENT_SOURCE_DIR}"
	)

	fbneo_add_sources(
		TARGET fbneo_cpu_tms32010
		CORE cpu-tms32010
		PRIMARY
			tms32010.cpp
		INCLUDED
			tms32010.h
	)
endif()
