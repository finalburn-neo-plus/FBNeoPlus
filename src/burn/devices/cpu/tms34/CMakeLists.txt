# Texas Instruments TMS34010 GPU core.
fbneo_components(
	COMPONENTS tms34
	DEFAULT_OFF
	DESCRIPTION "Texas Instruments TMS34010 GPU core."
)

if(FBNEO_COMPONENT_TMS34)
	fbneo_declare_subsystem(fbneo_cpu_tms34)
	target_include_directories(fbneo_cpu_tms34 PRIVATE
		"${CMAKE_CURRENT_SOURCE_DIR}"
	)

	fbneo_add_sources(
		TARGET fbneo_cpu_tms34
		CORE cpu-tms34
		PRIMARY
			tms34010.cpp
			tms34_intf.cpp
		INCLUDED
      34010fld.c
      34010gfx.c
      34010ops.c
			34010ops.h
      34010tbl.c
			tms34010.h
			tms34_intf.h
	)
endif()
