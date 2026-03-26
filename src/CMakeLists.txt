add_subdirectory("${CMAKE_CURRENT_SOURCE_DIR}/burn"   "${CMAKE_CURRENT_BINARY_DIR}/burn")
add_subdirectory("${CMAKE_CURRENT_SOURCE_DIR}/burner" "${CMAKE_CURRENT_BINARY_DIR}/burner")
add_subdirectory("${CMAKE_CURRENT_SOURCE_DIR}/intf"   "${CMAKE_CURRENT_BINARY_DIR}/intf")
add_subdirectory("${CMAKE_CURRENT_SOURCE_DIR}/dep"    "${CMAKE_CURRENT_BINARY_DIR}/dep")

# Link all subsystem OBJECT libs into the fbneo executable.
# Each subsystem is created conditionally so the TARGET check keeps things safe.
foreach(_fbneo_sub
  fbneo_core
  fbneo_snd
  fbneo_devices
  fbneo_cpu_adsp2100
  fbneo_cpu_arm
  fbneo_cpu_arm7
  fbneo_cpu_e132xs
  fbneo_cpu_f8
  fbneo_cpu_h6280
  fbneo_cpu_hd6309
  fbneo_cpu_hmcs40
  fbneo_cpu_i386
  fbneo_cpu_i8039
  fbneo_cpu_i8051
  fbneo_cpu_i8085
  fbneo_cpu_i8x41
  fbneo_cpu_konami
  fbneo_cpu_m377
  fbneo_cpu_m6502
  fbneo_cpu_m6800
  fbneo_cpu_m6805
  fbneo_cpu_m6809
  fbneo_cpu_m68k
  fbneo_cpu_mb88xx
  fbneo_cpu_mips3
  fbneo_cpu_nec
  fbneo_cpu_pic16c5x
  fbneo_cpu_s2650
  fbneo_cpu_sh2
  fbneo_cpu_sh4
  fbneo_cpu_tlcs90
  fbneo_cpu_tlcs900
  fbneo_cpu_tms32010
  fbneo_cpu_tms34
  fbneo_cpu_upd7725
  fbneo_cpu_upd7810
  fbneo_cpu_v60
  fbneo_cpu_z180
  fbneo_cpu_z80
  fbneo_intf
  fbneo_deps
  fbneo_burner
)
  if(TARGET "${_fbneo_sub}")
    target_link_libraries(fbneo PRIVATE "${_fbneo_sub}")
  endif()
endforeach()
