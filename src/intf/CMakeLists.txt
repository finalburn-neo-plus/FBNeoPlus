fbneo_declare_subsystem(fbneo_intf)

fbneo_add_sources(
  TARGET fbneo_intf
  CORE intf
  PRIMARY
    interface.cpp
    audio/aud_dsp.cpp
    audio/aud_interface.cpp
    audio/lowpass2.cpp
    cd/cd_interface.cpp
    input/inp_interface.cpp
    perfcount/prf_interface.cpp
    video/vid_interface.cpp
    video/vid_softfx.cpp
    video/vid_support.cpp
    video/scalers/2xpm.cpp
    video/scalers/2xsai.cpp
    video/scalers/crt.cpp
    video/scalers/ddt3x.cpp
    video/scalers/epx.cpp
    video/scalers/hq2xs.cpp
    video/scalers/hq2xs_16.cpp
    video/scalers/hq3xs.cpp
    video/scalers/hq_shared32.cpp
    video/scalers/xbr.cpp
    video/scalers/xbr32.cpp
)

if(FBNEO_OS STREQUAL "windows")
  fbneo_add_sources(
    TARGET fbneo_intf
    CORE intf
    PRIMARY
      audio/win32/aud_dsound3.cpp
      audio/win32/aud_xaudio2.cpp
      audio/win32/dsound_core.cpp
      cd/win32/cd_img.cpp
      input/win32/dinput_core.cpp
      input/win32/inp_dinput.cpp
      perfcount/win32/prf_performance_counter.cpp
      video/win32/ddraw_core.cpp
      video/win32/directx9_core.cpp
      video/win32/vid_d3d.cpp
      video/win32/vid_ddraw.cpp
      video/win32/vid_ddrawfx.cpp
      video/win32/vid_directx9.cpp
      video/win32/vid_directx_support.cpp
      video/win32/vid_effect.cpp
  )
endif()
