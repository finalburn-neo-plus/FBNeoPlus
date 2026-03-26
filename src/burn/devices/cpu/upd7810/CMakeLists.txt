# NEC uPD7810 MCU core.
fbneo_components(
	COMPONENTS upd7810
	DEFAULT_OFF
	DESCRIPTION "NEC uPD7810 MCU core."
)

if(FBNEO_COMPONENT_UPD7810)
	fbneo_declare_subsystem(fbneo_cpu_upd7810)
	target_include_directories(fbneo_cpu_upd7810 PRIVATE
		"${CMAKE_CURRENT_SOURCE_DIR}"
	)

	fbneo_add_sources(
		TARGET fbneo_cpu_upd7810
		CORE cpu-upd7810
		PRIMARY
			upd7810.cpp
		INCLUDED
			upd7810.h
			upd7810_intf.h
	)
endif()
