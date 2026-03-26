# Z80 CPU core.
fbneo_components(
	COMPONENTS z80
	DEFAULT_ON
	DESCRIPTION "Z80 CPU core."
)

if(FBNEO_COMPONENT_Z80)
	fbneo_declare_subsystem(fbneo_cpu_z80)
	target_include_directories(fbneo_cpu_z80 PRIVATE "${CMAKE_CURRENT_SOURCE_DIR}")

	fbneo_add_sources(
		TARGET fbneo_cpu_z80
		CORE cpu-z80
		PRIMARY
			z80.cpp
			z80ctc.cpp
			z80daisy.cpp
			z80pio.cpp
			z80_intf.cpp
		INCLUDED
			z80.h
			z80ctc.h
			z80daisy.h
			z80pio.h
			z80_intf.h
	)
endif()
