# Analog Devices ADSP-2100 DSP core.
fbneo_components(
	COMPONENTS adsp2100
	DEFAULT_OFF
	DESCRIPTION "Analog Devices ADSP-2100 DSP core."
)

if(FBNEO_COMPONENT_ADSP2100)
	fbneo_declare_subsystem(fbneo_cpu_adsp2100)
	target_include_directories(fbneo_cpu_adsp2100 PRIVATE
		"${CMAKE_CURRENT_SOURCE_DIR}"
	)

	fbneo_add_sources(
		TARGET fbneo_cpu_adsp2100
		CORE cpu-adsp2100
		PRIMARY
			2100dasm.cpp
			adsp2100.cpp
			adsp2100_intf.cpp
		INCLUDED
			adsp2100.h
			adsp2100_defs.h
			adsp2100_intf.h
	)
endif()
