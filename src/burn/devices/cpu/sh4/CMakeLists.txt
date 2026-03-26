# Hitachi SH-4 CPU core.
fbneo_components(
	COMPONENTS sh4
	DEFAULT_OFF
	DESCRIPTION "Hitachi SH-4 CPU core."
)

if(FBNEO_COMPONENT_SH4)
	fbneo_declare_subsystem(fbneo_cpu_sh4)
	target_include_directories(fbneo_cpu_sh4 PRIVATE
		"${CMAKE_CURRENT_SOURCE_DIR}"
	)

	fbneo_add_sources(
		TARGET fbneo_cpu_sh4
		CORE cpu-sh4
		PRIMARY
			sh4.cpp
		INCLUDED
			sh3comn.h
			sh4.h
			sh4_intf.h
			sh4comn.h
			sh4dmac.h
			sh4regs.h
			sh4tmu.h
	)
endif()
