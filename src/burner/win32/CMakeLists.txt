fbneo_components(
  COMPONENTS win32_ui
  DEFAULT_ON
  DESCRIPTION "Enable the native Win32 frontend."
)

if(FBNEO_COMPONENT_WIN32_UI)
  fbneo_declare_subsystem(fbneo_burner)

  fbneo_add_sources(
    TARGET fbneo_burner
    CORE win32_ui
    PRIMARY
      main.cpp
      about.cpp
      bzip.cpp
      choose_monitor.cpp
      cona.cpp
      d3dkmt_sync.cpp
      debugger.cpp
      drv.cpp
      fba_kaillera.cpp
      gameinfo.cpp
      image_win32.cpp
      inpc.cpp
      inpcheat.cpp
      inpd.cpp
      inpdipsw.cpp
      inps.cpp
      ips_manager.cpp
      localise.cpp
      localise_download.cpp
      localise_gamelist.cpp
      luaconsole.cpp
      mbtwc.cpp
      media.cpp
      memcard.cpp
      menu.cpp
      misc_win32.cpp
      numdial.cpp
      paletteviewer.cpp
      placeholder.cpp
      popup_win32.cpp
      progress.cpp
      replay.cpp
      res.cpp
      romdata.cpp
      roms.cpp
      run.cpp
      scrn.cpp
      sel.cpp
      sfactd.cpp
      splash.cpp
      stated.cpp
      support_paths.cpp
      systeminfo.cpp
      wave.cpp
      resource.rc
      # Shared burner utilities
      ../conc.cpp
      ../cong.cpp
      ../dat.cpp
      ../gamc.cpp
      ../gami.cpp
      ../image.cpp
      ../inputbuf.cpp
      ../ioapi.c
      ../luaengine.cpp
      ../luasav.cpp
      ../misc.cpp
      ../nvram.cpp
      ../un7z.cpp
      ../sshot.cpp
      ../state.cpp
      ../statec.cpp
      ../unzip.c
      ../zipfn.cpp
    INCLUDED
      burner_win32.h
      resource.h
      resource_string.h
  )

  if(BUILD_NEOGEO_CORE)
    target_sources(fbneo_burner PRIVATE
      neocdlist.cpp
      neocdsel.cpp
    )
    target_compile_definitions(fbneo_burner PRIVATE BUILD_NEOGEO_CORE)
  endif()
endif()
