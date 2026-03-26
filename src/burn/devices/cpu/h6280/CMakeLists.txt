# Hudson HuC6280 (PC Engine) CPU core.
fbneo_components(
	COMPONENTS h6280
	DEFAULT_OFF
	DESCRIPTION "Hudson HuC6280 (PC Engine) CPU core."
)

if(FBNEO_COMPONENT_H6280)
	fbneo_declare_subsystem(fbneo_cpu_h6280)
	target_include_directories(fbneo_cpu_h6280 PRIVATE
		"${CMAKE_CURRENT_SOURCE_DIR}"
	)

	fbneo_add_sources(
		TARGET fbneo_cpu_h6280
		CORE cpu-h6280
		PRIMARY
			h6280.cpp
			h6280_intf.cpp
		INCLUDED
			h6280.h
			h6280_intf.h
			h6280ops.h
	)
endif()
