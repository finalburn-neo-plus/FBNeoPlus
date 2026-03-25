fbneo_components(
	COMPONENTS win32_ui
	DEFAULT_ON
	DESCRIPTION "Enable the native Win32 frontend."
)

if(FBNEO_COMPONENT_WIN32_UI)
	# Always build the full Win32 frontend for native Windows targets.
	fbneo_add_sources(
		CORE win32_ui
		PRIMARY
			main.cpp
			menu.cpp
			scrn.cpp
			run.cpp
			media.cpp
			wave.cpp
			misc_win32.cpp
			progress.cpp
			res.cpp
			placeholder.cpp
			support_paths.cpp
			about.cpp
			bzip.cpp
			choose_monitor.cpp
			debugger.cpp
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
			popup_win32.cpp
			progress.cpp
			replay.cpp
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
			# Win32-specific helpers
			cona.cpp
			d3dkmt_sync.cpp
			drv.cpp
		INCLUDED
			burner_win32.h
			resource.h
			resource_string.h
	)

	if(BUILD_NEOGEO_CORE)
		target_sources(fbneo PRIVATE
			neocdlist.cpp
			neocdsel.cpp
		)
	endif()
endif()
