# NEC V20/V25/V30 CPU core.
fbneo_components(
	COMPONENTS nec
	DEFAULT_OFF
	DESCRIPTION "NEC V20/V25/V30 CPU core."
)

if(FBNEO_COMPONENT_NEC)
	fbneo_declare_subsystem(fbneo_cpu_nec)
	target_include_directories(fbneo_cpu_nec PRIVATE
		"${CMAKE_CURRENT_SOURCE_DIR}"
	)

	fbneo_add_sources(
		TARGET fbneo_cpu_nec
		CORE cpu-nec
		PRIMARY
			nec.cpp
			nec_intf.cpp
			v25.cpp
		INCLUDED
			nec.h
			nec_intf.h
			necea.h
			necinstr.h
			necmacro.h
			necmodrm.h
			necpriv.h
			v25instr.h
			v25priv.h
	)
endif()
