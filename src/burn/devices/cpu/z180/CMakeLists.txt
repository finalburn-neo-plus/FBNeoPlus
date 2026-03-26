# Zilog Z180 CPU core.
fbneo_components(
	COMPONENTS z180
	DEFAULT_OFF
	DESCRIPTION "Zilog Z180 CPU core."
)

if(FBNEO_COMPONENT_Z180)
	fbneo_declare_subsystem(fbneo_cpu_z180)
	target_include_directories(fbneo_cpu_z180 PRIVATE
		"${CMAKE_CURRENT_SOURCE_DIR}"
		"${CMAKE_CURRENT_SOURCE_DIR}/../z80"
	)

	fbneo_add_sources(
		TARGET fbneo_cpu_z180
		CORE cpu-z180
		PRIMARY
			z180.cpp
			z180_intf.cpp
		INCLUDED
			z180.h
			z180_intf.h
			z180ops.h
			z180tbl.h
	)
endif()
