# Intel x86 (i386/i486/Pentium) CPU core.
fbneo_components(
	COMPONENTS i386
	DEFAULT_OFF
	DESCRIPTION "Intel x86 (i386/i486/Pentium) CPU core."
)

if(FBNEO_COMPONENT_I386)
	fbneo_declare_subsystem(fbneo_cpu_i386)
	target_include_directories(fbneo_cpu_i386 PRIVATE
		"${CMAKE_CURRENT_SOURCE_DIR}"
	)

	fbneo_add_sources(
		TARGET fbneo_cpu_i386
		CORE cpu-i386
		PRIMARY
			i386.cpp
		INCLUDED
			cycles.h
			i386.h
			i386_intf.h
			i386intf.h
			i386ops.h
	)
endif()
