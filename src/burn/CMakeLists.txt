fbneo_declare_subsystem(fbneo_core)

fbneo_add_sources(
  TARGET fbneo_core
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

add_subdirectory("${CMAKE_CURRENT_SOURCE_DIR}/drv"     "${CMAKE_CURRENT_BINARY_DIR}/drv")
add_subdirectory("${CMAKE_CURRENT_SOURCE_DIR}/devices" "${CMAKE_CURRENT_BINARY_DIR}/devices")
add_subdirectory("${CMAKE_CURRENT_SOURCE_DIR}/snd"     "${CMAKE_CURRENT_BINARY_DIR}/snd")

# Aggregate registered driver directories (preferred) and individual driver source files,
# then invoke gamelist.pl to produce driverlist.h.
# On Windows, cmd.exe limits command-line length to ~8191 characters, which is easily
# exceeded with hundreds of machine subdirectories.  Write all paths to a response file
# and pass it to gamelist.pl via the -f flag instead.
find_program(PERL_EXECUTABLE perl)
if(PERL_EXECUTABLE)
  get_property(_drv_dirs  GLOBAL PROPERTY FBNEO_REGISTERED_DRIVER_DIRS)
  get_property(_drv_files GLOBAL PROPERTY FBNEO_REGISTERED_DRIVER_SRCS)

  set(_gen_deps "${FBNEO_SOURCE_ROOT}/dep/scripts/gamelist.pl")

  if(_drv_dirs OR _drv_files)
    # Write all input paths to a response file to avoid command-line length limits.
    set(_drv_dirs_file "${CMAKE_CURRENT_BINARY_DIR}/driver_dirs.txt")
    set(_drv_dirs_content "")
    foreach(_d IN LISTS _drv_dirs)
      string(APPEND _drv_dirs_content "${_d}\n")
      list(APPEND _gen_deps "${_d}")
    endforeach()
    foreach(_f IN LISTS _drv_files)
      string(APPEND _drv_dirs_content "${_f}\n")
      list(APPEND _gen_deps "${_f}")
    endforeach()
    file(WRITE "${_drv_dirs_file}" "${_drv_dirs_content}")

    fbneo_add_generated_file(
      "${FBNEO_GENERATED_DIR}/driverlist.h"
      "${PERL_EXECUTABLE}"
      ARGS
        "${FBNEO_SOURCE_ROOT}/dep/scripts/gamelist.pl"
        -o "${FBNEO_GENERATED_DIR}/driverlist.h"
        -l "${FBNEO_GENERATED_DIR}/gamelist.txt"
        -f "${_drv_dirs_file}"
      DEPENDS ${_gen_deps}
      TARGET_NAME fbneo_generate_driverlist
    )
  else()
    message(STATUS "No driver directories or sources registered; driverlist.h will not be generated.")
  endif()
else()
  message(WARNING "Perl not found. driverlist.h will not be auto-generated; builds may fail.")
endif()
