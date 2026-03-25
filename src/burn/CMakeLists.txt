fbneo_add_sources(
	CORE burn-support
	PRIMARY
		burn.cpp
		burn_bitmap.cpp
		burn_gun.cpp
		burn_led.cpp
		burn_memory.cpp
		burn_pal.cpp
		burn_sha1.cpp
		burn_shift.cpp
		burn_sound.cpp
		burn_sound_c.cpp
		cheat.cpp
		debug_track.cpp
		hiscore.cpp
		load.cpp
		tilemap_generic.cpp
		tiles_generic.cpp
		timer.cpp
		vector.cpp
	INCLUDED
		burn.h
		burnint.h
		burn_endian.h
		burn_sound.h
		state.h
		stdfunc.h
	)

add_subdirectory("${CMAKE_CURRENT_SOURCE_DIR}/devices" "${CMAKE_CURRENT_BINARY_DIR}/devices")
add_subdirectory("${CMAKE_CURRENT_SOURCE_DIR}/snd" "${CMAKE_CURRENT_BINARY_DIR}/snd")
add_subdirectory("${CMAKE_CURRENT_SOURCE_DIR}/drv" "${CMAKE_CURRENT_BINARY_DIR}/drv")

# Aggregate registered driver sources and invoke gamelist.pl to produce the single
# driverlist.h used by the build. Components should register their d_*.cpp files via
# fbneo_register_driver_source().
get_property(_fbneo_registered_driver_srcs GLOBAL PROPERTY FBNEO_REGISTERED_DRIVER_SRCS)
if(_fbneo_registered_driver_srcs)
	find_program(PERL_EXECUTABLE perl)
	if(PERL_EXECUTABLE)
		set(_gen_args -o "${FBNEO_GENERATED_DIR}/driverlist.h" -l "${FBNEO_GENERATED_DIR}/gamelist.txt")
		set(_gen_deps "${FBNEO_SOURCE_ROOT}/dep/scripts/gamelist.pl")
		foreach(_drv IN LISTS _fbneo_registered_driver_srcs)
			list(APPEND _gen_args "${_drv}")
			list(APPEND _gen_deps "${_drv}")
		endforeach()

		fbneo_add_generated_file("${FBNEO_GENERATED_DIR}/driverlist.h" "${PERL_EXECUTABLE}" ARGS "${FBNEO_SOURCE_ROOT}/dep/scripts/gamelist.pl" ${_gen_args} DEPENDS ${_gen_deps} TARGET_NAME fbneo_generate_driverlist)
	else()
		message(WARNING "Perl not found. driverlist.h will not be auto-generated; builds may fail if generated headers are missing.")
	endif()
endif()
