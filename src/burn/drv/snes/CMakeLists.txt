fbneo_components(
  COMPONENTS snes
  DEFAULT_ON
  DESCRIPTION "Enable the snes driver component."
)

if(FBNEO_COMPONENT_SNES)
  add_library(fbneo_component_snes OBJECT)
  set_target_properties(fbneo_component_snes PROPERTIES FOLDER "Components")
  target_include_directories(fbneo_component_snes PRIVATE ${FBNEO_PUBLIC_INCLUDE_DIRS} "${CMAKE_CURRENT_SOURCE_DIR}" "${FBNEO_SOURCE_ROOT}/cpu/upd7725")
  fbneo_apply_common_compiler_settings(fbneo_component_snes)

  fbneo_add_sources(
    TARGET fbneo_component_snes
    CORE snes
    PRIMARY
      apu.cpp
      cart.cpp
      cpu_sa1.cpp
      cpu.cpp
      cx4.cpp
      dma.cpp
      dsp.cpp
      input.cpp
      ppu.cpp
      sa1.cpp
      sdd1.cpp
      snes_other.cpp
      snes.cpp
      spc.cpp
      statehandler.cpp
      d_snes.cpp
    INCLUDED
      apu.h
      cart.h
      cpu_sa1.h
      cpu.h
      cx4.h
      dma.h
      dsp.h
      input.h
      ppu.h
      sa1.h
      sdd1.h
      snes.h
      spc.h
      statehandler.h
  )

  # Register this directory so driverlist.h generation discovers all d_*.cpp files.
  fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}")

  target_link_libraries(fbneo PRIVATE fbneo_component_snes)
endif()
