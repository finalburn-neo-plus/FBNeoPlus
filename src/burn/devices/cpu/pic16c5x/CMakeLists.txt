# Microchip PIC16C5x MCU core.
fbneo_components(
	COMPONENTS pic16c5x
	DEFAULT_OFF
	DESCRIPTION "Microchip PIC16C5x MCU core."
)

if(FBNEO_COMPONENT_PIC16C5X)
	fbneo_declare_subsystem(fbneo_cpu_pic16c5x)
	target_include_directories(fbneo_cpu_pic16c5x PRIVATE
		"${CMAKE_CURRENT_SOURCE_DIR}"
	)

	fbneo_add_sources(
		TARGET fbneo_cpu_pic16c5x
		CORE cpu-pic16c5x
		PRIMARY
			pic16c5x.cpp
			pic16c5x_intf.cpp
		INCLUDED
			pic16c5x.h
			pic16c5x_intf.h
	)
endif()
