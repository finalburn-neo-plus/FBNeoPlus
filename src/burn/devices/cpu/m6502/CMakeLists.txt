# MOS 6502 CPU core.
fbneo_components(
	COMPONENTS m6502
	DEFAULT_OFF
	DESCRIPTION "MOS 6502 CPU core."
)

if(FBNEO_COMPONENT_M6502)
	fbneo_declare_subsystem(fbneo_cpu_m6502)
	target_include_directories(fbneo_cpu_m6502 PRIVATE
		"${CMAKE_CURRENT_SOURCE_DIR}"
	)

	fbneo_add_sources(
		TARGET fbneo_cpu_m6502
		CORE cpu-m6502
		PRIMARY
			m6502.cpp
			m6502_intf.cpp
		INCLUDED
			ill02.h
			m6502.h
			m6502_intf.h
			ops02.h
			opsc02.h
			opsn2a03.h
	)
endif()
