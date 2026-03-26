# Konami custom CPU core.
fbneo_components(
	COMPONENTS konami
	DEFAULT_OFF
	DESCRIPTION "Konami custom CPU core."
)

if(FBNEO_COMPONENT_KONAMI)
	fbneo_declare_subsystem(fbneo_cpu_konami)
	target_include_directories(fbneo_cpu_konami PRIVATE
		"${CMAKE_CURRENT_SOURCE_DIR}"
	)

	fbneo_add_sources(
		TARGET fbneo_cpu_konami
		CORE cpu-konami
		PRIMARY
			konami.cpp
			konami_intf.cpp
		INCLUDED
			konami.h
			konami_intf.h
	)
endif()
