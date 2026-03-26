# Texas Instruments TMS34010 GPU core.
fbneo_components(
	COMPONENTS tms34010
	DEFAULT_OFF
	DESCRIPTION "Texas Instruments TMS34010 GPU core."
)

if(FBNEO_COMPONENT_TMS34010)
	fbneo_declare_subsystem(fbneo_cpu_tms34010)
	target_include_directories(fbneo_cpu_tms34010 PRIVATE
		"${CMAKE_CURRENT_SOURCE_DIR}"
	)

	fbneo_add_sources(
		TARGET fbneo_cpu_tms34010
		CORE cpu-tms34010
		PRIMARY
			tms34010.cpp
			tms34010_intf.cpp
		INCLUDED
			tms34010.h
      tms34010_arithm.h
      tms34010_ctrl.h
			tms34010_intf.h
	)
endif()
