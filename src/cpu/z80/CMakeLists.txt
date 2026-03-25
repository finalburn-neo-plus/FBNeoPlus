fbneo_components(
  COMPONENTS z80
  DEFAULT_ON
  DESCRIPTION "Enable the Z80 CPU component."
)

if(FBNEO_COMPONENT_Z80)
  fbneo_declare_subsystem(fbneo_cpu_z80)

  fbneo_add_sources(
    TARGET fbneo_cpu_z80
    CORE z80
    PRIMARY
    z80.cpp
    z80ctc.cpp
    z80daisy.cpp
    z80pio.cpp
    ../z80_intf.cpp
    INCLUDED
    z80.h
    z80ctc.h
    z80daisy.h
    z80pio.h
    ../z80_intf.h
  )
endif()

