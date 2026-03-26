# Sharp M37710 (Super Nintendo DSP) CPU core.
fbneo_components(
	COMPONENTS m377
	DEFAULT_OFF
	DESCRIPTION "Sharp M37710 (Super Nintendo DSP) CPU core."
)

if(FBNEO_COMPONENT_M377)
	fbneo_declare_subsystem(fbneo_cpu_m377)
	target_include_directories(fbneo_cpu_m377 PRIVATE
		"${CMAKE_CURRENT_SOURCE_DIR}"
	)

	fbneo_add_sources(
		TARGET fbneo_cpu_m377
		CORE cpu-m377
		PRIMARY
			m37710.cpp
		INCLUDED
			m37710.h
			m37710cm.h
			m37710il.h
			m37710op.h
			m377_intf.h
	)
endif()
