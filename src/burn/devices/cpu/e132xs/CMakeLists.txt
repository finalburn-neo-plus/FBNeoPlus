# Hyperstone E1-32XS CPU core.
fbneo_components(
	COMPONENTS e132xs
	DEFAULT_OFF
	DESCRIPTION "Hyperstone E1-32XS CPU core."
)

if(FBNEO_COMPONENT_E132XS)
	fbneo_declare_subsystem(fbneo_cpu_e132xs)
	target_include_directories(fbneo_cpu_e132xs PRIVATE
		"${CMAKE_CURRENT_SOURCE_DIR}"
	)

	fbneo_add_sources(
		TARGET fbneo_cpu_e132xs
		CORE cpu-e132xs
		PRIMARY
			e132xs.cpp
		INCLUDED
			e132xs.h
			e132xs_intf.h
	)
endif()
