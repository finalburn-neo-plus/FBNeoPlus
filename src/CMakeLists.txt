add_subdirectory("${CMAKE_CURRENT_SOURCE_DIR}/burn"   "${CMAKE_CURRENT_BINARY_DIR}/burn")
add_subdirectory("${CMAKE_CURRENT_SOURCE_DIR}/burner" "${CMAKE_CURRENT_BINARY_DIR}/burner")
add_subdirectory("${CMAKE_CURRENT_SOURCE_DIR}/cpu"    "${CMAKE_CURRENT_BINARY_DIR}/cpu")
add_subdirectory("${CMAKE_CURRENT_SOURCE_DIR}/intf"   "${CMAKE_CURRENT_BINARY_DIR}/intf")
add_subdirectory("${CMAKE_CURRENT_SOURCE_DIR}/dep"    "${CMAKE_CURRENT_BINARY_DIR}/dep")

# Link all subsystem OBJECT libs into the fbneo executable.
# Each subsystem is created conditionally so the TARGET check keeps things safe.
foreach(_fbneo_sub
  fbneo_core
  fbneo_snd
  fbneo_devices
  fbneo_cpu_z80
  fbneo_cpu_m68k
  fbneo_cpu_misc
  fbneo_intf
  fbneo_deps
  fbneo_burner
)
  if(TARGET "${_fbneo_sub}")
    target_link_libraries(fbneo PRIVATE "${_fbneo_sub}")
  endif()
endforeach()
