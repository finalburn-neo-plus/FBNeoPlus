add_subdirectory("${CMAKE_CURRENT_SOURCE_DIR}/m68k" "${CMAKE_CURRENT_BINARY_DIR}/m68k")
add_subdirectory("${CMAKE_CURRENT_SOURCE_DIR}/z80" "${CMAKE_CURRENT_BINARY_DIR}/z80")

# All remaining CPU implementations bundled as a single OBJECT library.
# fbneo_cpu_m68k and fbneo_cpu_z80 are separate (they have code-gen steps).
# Note: "glue" .c files that are #included by their parent .cpp are omitted;
# debugger/disassembler files that depend on MAME or Qt frameworks are also omitted.
fbneo_declare_subsystem(fbneo_cpu_misc)
# z180 includes z80daisy.h which lives in the z80 subdir.
target_include_directories(fbneo_cpu_misc PRIVATE "${CMAKE_CURRENT_SOURCE_DIR}/z80")

fbneo_add_sources(
  TARGET fbneo_cpu_misc
  CORE cpu
  PRIMARY
    adsp2100_intf.cpp
    adsp2100/2100dasm.cpp
    adsp2100/adsp2100.cpp
    arm_intf.cpp
    arm/arm.cpp
    arm7_intf.cpp
    arm7/arm7.cpp
    e132xs/e132xs.cpp
    f8/f8.cpp
    h6280_intf.cpp
    h6280/h6280.cpp
    hd6309_intf.cpp
    hd6309/hd6309.cpp
    hmcs40/hmcs40.cpp
    i386/i386.cpp
    i8039/i8039.cpp
    i8051/mcs51.cpp
    i8085/i8085.cpp
    i8x41/mcs48.cpp
    konami_intf.cpp
    konami/konami.cpp
    m377/m37710.cpp
    m6502_intf.cpp
    m6502/m6502.cpp
    m6800_intf.cpp
    m6800/m6800.cpp
    m6805_intf.cpp
    m6805/m6805.cpp
    m6809_intf.cpp
    m6809/m6809.cpp
    mb88xx/mb88xx.cpp
    mips3_intf.cpp
    mips3/cop0.cpp
    mips3/cop1.cpp
    mips3/mips3_dasm.cpp
    mips3/mips3.cpp
    nec_intf.cpp
    nec/nec.cpp
    nec/v25.cpp
    pic16c5x_intf.cpp
    pic16c5x/pic16c5x.cpp
    s2650_intf.cpp
    s2650/s2650.cpp
    sh2/sh2.cpp
    sh4/sh4.cpp
    tlcs90_intf.cpp
    tlcs90/tlcs90.cpp
    tlcs900/tlcs900.cpp
    tms32010/tms32010.cpp
    tms34_intf.cpp
    tms34/tms34010.cpp
    upd7725/upd7725.cpp
    upd7810/upd7810.cpp
    v60/v60.cpp
    z180_intf.cpp
    z180/z180.cpp
)

