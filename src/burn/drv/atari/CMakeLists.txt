fbneo_require_cpus(m6502 m6809 m68k)
fbneo_components(
	COMPONENTS atari
	DEFAULT_ON
	DESCRIPTION "Enable the atari driver component."
)

if(FBNEO_COMPONENT_ATARI)
	fbneo_declare_component(atari
		EXTRA_INCLUDES
			"${FBNEO_SOURCE_ROOT}/burn/drv/sega"
			"${FBNEO_SOURCE_ROOT}/burn/drv/dataeast"
			"${FBNEO_SOURCE_ROOT}/burn/drv/taito"
			"${FBNEO_SOURCE_ROOT}/burn/drv/konami"
			"${FBNEO_SOURCE_ROOT}/burn/drv/irem"
	)

	fbneo_components(
		COMPONENTS
			atari-akkaarrh
			atari-arcadecl
			atari-atarig1
			atari-atetris
			atari-badlands
			atari-batman
			atari-blstroid
			atari-bwidow
			atari-bzone
			atari-canyon
			atari-ccastles
			atari-cloak
			atari-cloud9
			atari-copsnrob
			atari-eprom
			atari-foodf
			atari-gauntlet
			atari-jedi
			atari-klax
			atari-marblmd2
			atari-mhavoc
			atari-missile
			atari-nitedrvr
			atari-offtwall
			atari-quantum
			atari-rampart
			atari-relief
			atari-shuuz
			atari-skullxbo
			atari-starwars
			atari-tempest
			atari-thunderj
			atari-toobin
			atari-vindictr
			atari-xybots
			atari-asteroids
			atari-millipede
		DEFAULT_ON
		DESCRIPTION "Enable individual atari machine drivers."
	)

	if(FBNEO_COMPONENT_ATARI_AKKAARRH)
		fbneo_add_sources(
			TARGET fbneo_component_atari
			CORE   atari-akkaarrh
			PRIMARY
				akkaarrh/d_akkaarrh.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/akkaarrh")
	endif()

	if(FBNEO_COMPONENT_ATARI_ARCADECL)
		fbneo_add_sources(
			TARGET fbneo_component_atari
			CORE   atari-arcadecl
			PRIMARY
				arcadecl/d_arcadecl.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/arcadecl")
	endif()

	if(FBNEO_COMPONENT_ATARI_ATARIG1)
		fbneo_add_sources(
			TARGET fbneo_component_atari
			CORE   atari-atarig1
			PRIMARY
				atarig1/d_atarig1.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/atarig1")
	endif()

	if(FBNEO_COMPONENT_ATARI_ATETRIS)
		fbneo_add_sources(
			TARGET fbneo_component_atari
			CORE   atari-atetris
			PRIMARY
				atetris/d_atetris.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/atetris")
	endif()

	if(FBNEO_COMPONENT_ATARI_BADLANDS)
		fbneo_add_sources(
			TARGET fbneo_component_atari
			CORE   atari-badlands
			PRIMARY
				badlands/d_badlands.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/badlands")
	endif()

	if(FBNEO_COMPONENT_ATARI_BATMAN)
		fbneo_add_sources(
			TARGET fbneo_component_atari
			CORE   atari-batman
			PRIMARY
				batman/d_batman.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/batman")
	endif()

	if(FBNEO_COMPONENT_ATARI_BLSTROID)
		fbneo_add_sources(
			TARGET fbneo_component_atari
			CORE   atari-blstroid
			PRIMARY
				blstroid/d_blstroid.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/blstroid")
	endif()

	if(FBNEO_COMPONENT_ATARI_BWIDOW)
		fbneo_add_sources(
			TARGET fbneo_component_atari
			CORE   atari-bwidow
			PRIMARY
				bwidow/d_bwidow.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/bwidow")
	endif()

	if(FBNEO_COMPONENT_ATARI_BZONE)
		fbneo_add_sources(
			TARGET fbneo_component_atari
			CORE   atari-bzone
			PRIMARY
				bzone/d_bzone.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/bzone")
	endif()

	if(FBNEO_COMPONENT_ATARI_CANYON)
		fbneo_add_sources(
			TARGET fbneo_component_atari
			CORE   atari-canyon
			PRIMARY
				canyon/d_canyon.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/canyon")
	endif()

	if(FBNEO_COMPONENT_ATARI_CCASTLES)
		fbneo_add_sources(
			TARGET fbneo_component_atari
			CORE   atari-ccastles
			PRIMARY
				ccastles/d_ccastles.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/ccastles")
	endif()

	if(FBNEO_COMPONENT_ATARI_CLOAK)
		fbneo_add_sources(
			TARGET fbneo_component_atari
			CORE   atari-cloak
			PRIMARY
				cloak/d_cloak.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/cloak")
	endif()

	if(FBNEO_COMPONENT_ATARI_CLOUD9)
		fbneo_add_sources(
			TARGET fbneo_component_atari
			CORE   atari-cloud9
			PRIMARY
				cloud9/d_cloud9.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/cloud9")
	endif()

	if(FBNEO_COMPONENT_ATARI_COPSNROB)
		fbneo_add_sources(
			TARGET fbneo_component_atari
			CORE   atari-copsnrob
			PRIMARY
				copsnrob/d_copsnrob.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/copsnrob")
	endif()

	if(FBNEO_COMPONENT_ATARI_EPROM)
		fbneo_add_sources(
			TARGET fbneo_component_atari
			CORE   atari-eprom
			PRIMARY
				eprom/d_eprom.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/eprom")
	endif()

	if(FBNEO_COMPONENT_ATARI_FOODF)
		fbneo_add_sources(
			TARGET fbneo_component_atari
			CORE   atari-foodf
			PRIMARY
				foodf/d_foodf.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/foodf")
	endif()

	if(FBNEO_COMPONENT_ATARI_GAUNTLET)
		fbneo_add_sources(
			TARGET fbneo_component_atari
			CORE   atari-gauntlet
			PRIMARY
				gauntlet/d_gauntlet.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/gauntlet")
	endif()

	if(FBNEO_COMPONENT_ATARI_JEDI)
		fbneo_add_sources(
			TARGET fbneo_component_atari
			CORE   atari-jedi
			PRIMARY
				jedi/d_jedi.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/jedi")
	endif()

	if(FBNEO_COMPONENT_ATARI_KLAX)
		fbneo_add_sources(
			TARGET fbneo_component_atari
			CORE   atari-klax
			PRIMARY
				klax/d_klax.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/klax")
	endif()

	if(FBNEO_COMPONENT_ATARI_MARBLMD2)
		fbneo_add_sources(
			TARGET fbneo_component_atari
			CORE   atari-marblmd2
			PRIMARY
				marblmd2/d_marblmd2.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/marblmd2")
	endif()

	if(FBNEO_COMPONENT_ATARI_MHAVOC)
		fbneo_add_sources(
			TARGET fbneo_component_atari
			CORE   atari-mhavoc
			PRIMARY
				mhavoc/d_mhavoc.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/mhavoc")
	endif()

	if(FBNEO_COMPONENT_ATARI_MISSILE)
		fbneo_add_sources(
			TARGET fbneo_component_atari
			CORE   atari-missile
			PRIMARY
				missile/d_missile.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/missile")
	endif()

	if(FBNEO_COMPONENT_ATARI_NITEDRVR)
		fbneo_add_sources(
			TARGET fbneo_component_atari
			CORE   atari-nitedrvr
			PRIMARY
				nitedrvr/d_nitedrvr.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/nitedrvr")
	endif()

	if(FBNEO_COMPONENT_ATARI_OFFTWALL)
		fbneo_add_sources(
			TARGET fbneo_component_atari
			CORE   atari-offtwall
			PRIMARY
				offtwall/d_offtwall.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/offtwall")
	endif()

	if(FBNEO_COMPONENT_ATARI_QUANTUM)
		fbneo_add_sources(
			TARGET fbneo_component_atari
			CORE   atari-quantum
			PRIMARY
				quantum/d_quantum.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/quantum")
	endif()

	if(FBNEO_COMPONENT_ATARI_RAMPART)
		fbneo_add_sources(
			TARGET fbneo_component_atari
			CORE   atari-rampart
			PRIMARY
				rampart/d_rampart.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/rampart")
	endif()

	if(FBNEO_COMPONENT_ATARI_RELIEF)
		fbneo_add_sources(
			TARGET fbneo_component_atari
			CORE   atari-relief
			PRIMARY
				relief/d_relief.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/relief")
	endif()

	if(FBNEO_COMPONENT_ATARI_SHUUZ)
		fbneo_add_sources(
			TARGET fbneo_component_atari
			CORE   atari-shuuz
			PRIMARY
				shuuz/d_shuuz.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/shuuz")
	endif()

	if(FBNEO_COMPONENT_ATARI_SKULLXBO)
		fbneo_add_sources(
			TARGET fbneo_component_atari
			CORE   atari-skullxbo
			PRIMARY
				skullxbo/d_skullxbo.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/skullxbo")
	endif()

	if(FBNEO_COMPONENT_ATARI_STARWARS)
		fbneo_add_sources(
			TARGET fbneo_component_atari
			CORE   atari-starwars
			PRIMARY
				starwars/d_starwars.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/starwars")
	endif()

	if(FBNEO_COMPONENT_ATARI_TEMPEST)
		fbneo_add_sources(
			TARGET fbneo_component_atari
			CORE   atari-tempest
			PRIMARY
				tempest/d_tempest.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/tempest")
	endif()

	if(FBNEO_COMPONENT_ATARI_THUNDERJ)
		fbneo_add_sources(
			TARGET fbneo_component_atari
			CORE   atari-thunderj
			PRIMARY
				thunderj/d_thunderj.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/thunderj")
	endif()

	if(FBNEO_COMPONENT_ATARI_TOOBIN)
		fbneo_add_sources(
			TARGET fbneo_component_atari
			CORE   atari-toobin
			PRIMARY
				toobin/d_toobin.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/toobin")
	endif()

	if(FBNEO_COMPONENT_ATARI_VINDICTR)
		fbneo_add_sources(
			TARGET fbneo_component_atari
			CORE   atari-vindictr
			PRIMARY
				vindictr/d_vindictr.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/vindictr")
	endif()

	if(FBNEO_COMPONENT_ATARI_XYBOTS)
		fbneo_add_sources(
			TARGET fbneo_component_atari
			CORE   atari-xybots
			PRIMARY
				xybots/d_xybots.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/xybots")
	endif()


	if(FBNEO_COMPONENT_ATARI_ASTEROIDS)
		fbneo_add_sources(
			TARGET fbneo_component_atari
			CORE   atari-asteroids
			PRIMARY
				asteroids/d_asteroids.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/asteroids")
	endif()

	if(FBNEO_COMPONENT_ATARI_MILLIPEDE)
		fbneo_add_sources(
			TARGET fbneo_component_atari
			CORE   atari-millipede
			PRIMARY
				millipede/d_millipede.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/millipede")
	endif()
	target_link_libraries(fbneo PRIVATE fbneo_component_atari)
endif()
