# Intel 8X41 / UPI-41 MCU core.
fbneo_components(
	COMPONENTS i8x41
	DEFAULT_OFF
	DESCRIPTION "Intel 8X41 / UPI-41 MCU core."
)

if(FBNEO_COMPONENT_I8X41)
	fbneo_declare_subsystem(fbneo_cpu_i8x41)
	target_include_directories(fbneo_cpu_i8x41 PRIVATE
		"${CMAKE_CURRENT_SOURCE_DIR}"
	)

	fbneo_add_sources(
		TARGET fbneo_cpu_i8x41
		CORE cpu-i8x41
		PRIMARY
			mcs48.cpp
		INCLUDED
			mcs48.h
	)
endif()
