fbneo_require_cpus(e132xs i8051 m6502 m6800 m6809 m68k tms34 z180 z80)
fbneo_components(
	COMPONENTS misc
	DEFAULT_ON
	DESCRIPTION "Enable the misc driver component."
)

if(FBNEO_COMPONENT_MISC)
	fbneo_declare_component(misc
		EXTRA_INCLUDES
			"${FBNEO_SOURCE_ROOT}/burn/drv/konami"
			"${FBNEO_SOURCE_ROOT}/burn/drv/dataeast"
			"${FBNEO_SOURCE_ROOT}/burn/drv/sega"
			"${FBNEO_SOURCE_ROOT}/burn/drv/taito"
	)

	fbneo_components(
		COMPONENTS
			misc-4enraya
			misc-alinvade
			misc-amspdwy
			misc-artmagic
			misc-beaminv
			misc-cybertnk
			misc-discoboy
			misc-dorachan
			misc-dreamwld
			misc-efdt
			misc-epos
			misc-esd16
			misc-ettrivia
			misc-flipjack
			misc-flower
			misc-freekick
			misc-gotcha
			misc-gumbo
			misc-ladyfrog
			misc-limenko
			misc-mcatadv
			misc-mirax
			misc-mosaic
			misc-musclem
			misc-news
			misc-oneshot
			misc-pasha2
			misc-pass
			misc-pkscram
			misc-quizo
			misc-shangkid
			misc-skyarmy
			misc-stuntair
			misc-taxidriv
			misc-timelimt
			misc-usgames
			misc-vamphalf
			misc-vampire
			misc-xyonix
		DEFAULT_ON
		DESCRIPTION "Enable individual misc machine drivers."
	)

	if(FBNEO_COMPONENT_MISC_4ENRAYA)
		fbneo_add_sources(
			TARGET fbneo_component_misc
			CORE   misc-4enraya
			PRIMARY
				4enraya/d_4enraya.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/4enraya")
	endif()

	if(FBNEO_COMPONENT_MISC_ALINVADE)
		fbneo_add_sources(
			TARGET fbneo_component_misc
			CORE   misc-alinvade
			PRIMARY
				alinvade/d_alinvade.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/alinvade")
	endif()

	if(FBNEO_COMPONENT_MISC_AMSPDWY)
		fbneo_add_sources(
			TARGET fbneo_component_misc
			CORE   misc-amspdwy
			PRIMARY
				amspdwy/d_amspdwy.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/amspdwy")
	endif()

	if(FBNEO_COMPONENT_MISC_ARTMAGIC)
		fbneo_add_sources(
			TARGET fbneo_component_misc
			CORE   misc-artmagic
			PRIMARY
				artmagic/d_artmagic.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/artmagic")
	endif()

	if(FBNEO_COMPONENT_MISC_BEAMINV)
		fbneo_add_sources(
			TARGET fbneo_component_misc
			CORE   misc-beaminv
			PRIMARY
				beaminv/d_beaminv.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/beaminv")
	endif()

	if(FBNEO_COMPONENT_MISC_CYBERTNK)
		fbneo_add_sources(
			TARGET fbneo_component_misc
			CORE   misc-cybertnk
			PRIMARY
				cybertnk/d_cybertnk.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/cybertnk")
	endif()

	if(FBNEO_COMPONENT_MISC_DISCOBOY)
		fbneo_add_sources(
			TARGET fbneo_component_misc
			CORE   misc-discoboy
			PRIMARY
				discoboy/d_discoboy.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/discoboy")
	endif()

	if(FBNEO_COMPONENT_MISC_DORACHAN)
		fbneo_add_sources(
			TARGET fbneo_component_misc
			CORE   misc-dorachan
			PRIMARY
				dorachan/d_dorachan.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/dorachan")
	endif()

	if(FBNEO_COMPONENT_MISC_DREAMWLD)
		fbneo_add_sources(
			TARGET fbneo_component_misc
			CORE   misc-dreamwld
			PRIMARY
				dreamwld/d_dreamwld.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/dreamwld")
	endif()

	if(FBNEO_COMPONENT_MISC_EFDT)
		fbneo_add_sources(
			TARGET fbneo_component_misc
			CORE   misc-efdt
			PRIMARY
				efdt/d_efdt.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/efdt")
	endif()

	if(FBNEO_COMPONENT_MISC_EPOS)
		fbneo_add_sources(
			TARGET fbneo_component_misc
			CORE   misc-epos
			PRIMARY
				epos/d_epos.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/epos")
	endif()

	if(FBNEO_COMPONENT_MISC_ESD16)
		fbneo_add_sources(
			TARGET fbneo_component_misc
			CORE   misc-esd16
			PRIMARY
				esd16/d_esd16.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/esd16")
	endif()

	if(FBNEO_COMPONENT_MISC_ETTRIVIA)
		fbneo_add_sources(
			TARGET fbneo_component_misc
			CORE   misc-ettrivia
			PRIMARY
				ettrivia/d_ettrivia.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/ettrivia")
	endif()

	if(FBNEO_COMPONENT_MISC_FLIPJACK)
		fbneo_add_sources(
			TARGET fbneo_component_misc
			CORE   misc-flipjack
			PRIMARY
				flipjack/d_flipjack.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/flipjack")
	endif()

	if(FBNEO_COMPONENT_MISC_FLOWER)
		fbneo_add_sources(
			TARGET fbneo_component_misc
			CORE   misc-flower
			PRIMARY
				flower/d_flower.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/flower")
	endif()

	if(FBNEO_COMPONENT_MISC_FREEKICK)
		fbneo_add_sources(
			TARGET fbneo_component_misc
			CORE   misc-freekick
			PRIMARY
				freekick/d_freekick.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/freekick")
	endif()

	if(FBNEO_COMPONENT_MISC_GOTCHA)
		fbneo_add_sources(
			TARGET fbneo_component_misc
			CORE   misc-gotcha
			PRIMARY
				gotcha/d_gotcha.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/gotcha")
	endif()

	if(FBNEO_COMPONENT_MISC_GUMBO)
		fbneo_add_sources(
			TARGET fbneo_component_misc
			CORE   misc-gumbo
			PRIMARY
				gumbo/d_gumbo.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/gumbo")
	endif()

	if(FBNEO_COMPONENT_MISC_LADYFROG)
		fbneo_add_sources(
			TARGET fbneo_component_misc
			CORE   misc-ladyfrog
			PRIMARY
				ladyfrog/d_ladyfrog.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/ladyfrog")
	endif()

	if(FBNEO_COMPONENT_MISC_LIMENKO)
		fbneo_add_sources(
			TARGET fbneo_component_misc
			CORE   misc-limenko
			PRIMARY
				limenko/d_limenko.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/limenko")
	endif()

	if(FBNEO_COMPONENT_MISC_MCATADV)
		fbneo_add_sources(
			TARGET fbneo_component_misc
			CORE   misc-mcatadv
			PRIMARY
				mcatadv/d_mcatadv.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/mcatadv")
	endif()

	if(FBNEO_COMPONENT_MISC_MIRAX)
		fbneo_add_sources(
			TARGET fbneo_component_misc
			CORE   misc-mirax
			PRIMARY
				mirax/d_mirax.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/mirax")
	endif()

	if(FBNEO_COMPONENT_MISC_MOSAIC)
		fbneo_add_sources(
			TARGET fbneo_component_misc
			CORE   misc-mosaic
			PRIMARY
				mosaic/d_mosaic.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/mosaic")
	endif()

	if(FBNEO_COMPONENT_MISC_MUSCLEM)
		fbneo_add_sources(
			TARGET fbneo_component_misc
			CORE   misc-musclem
			PRIMARY
				musclem/d_musclem.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/musclem")
	endif()

	if(FBNEO_COMPONENT_MISC_NEWS)
		fbneo_add_sources(
			TARGET fbneo_component_misc
			CORE   misc-news
			PRIMARY
				news/d_news.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/news")
	endif()

	if(FBNEO_COMPONENT_MISC_ONESHOT)
		fbneo_add_sources(
			TARGET fbneo_component_misc
			CORE   misc-oneshot
			PRIMARY
				oneshot/d_oneshot.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/oneshot")
	endif()

	if(FBNEO_COMPONENT_MISC_PASHA2)
		fbneo_add_sources(
			TARGET fbneo_component_misc
			CORE   misc-pasha2
			PRIMARY
				pasha2/d_pasha2.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/pasha2")
	endif()

	if(FBNEO_COMPONENT_MISC_PASS)
		fbneo_add_sources(
			TARGET fbneo_component_misc
			CORE   misc-pass
			PRIMARY
				pass/d_pass.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/pass")
	endif()

	if(FBNEO_COMPONENT_MISC_PKSCRAM)
		fbneo_add_sources(
			TARGET fbneo_component_misc
			CORE   misc-pkscram
			PRIMARY
				pkscram/d_pkscram.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/pkscram")
	endif()

	if(FBNEO_COMPONENT_MISC_QUIZO)
		fbneo_add_sources(
			TARGET fbneo_component_misc
			CORE   misc-quizo
			PRIMARY
				quizo/d_quizo.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/quizo")
	endif()

	if(FBNEO_COMPONENT_MISC_SHANGKID)
		fbneo_add_sources(
			TARGET fbneo_component_misc
			CORE   misc-shangkid
			PRIMARY
				shangkid/d_shangkid.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/shangkid")
	endif()

	if(FBNEO_COMPONENT_MISC_SKYARMY)
		fbneo_add_sources(
			TARGET fbneo_component_misc
			CORE   misc-skyarmy
			PRIMARY
				skyarmy/d_skyarmy.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/skyarmy")
	endif()

	if(FBNEO_COMPONENT_MISC_STUNTAIR)
		fbneo_add_sources(
			TARGET fbneo_component_misc
			CORE   misc-stuntair
			PRIMARY
				stuntair/d_stuntair.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/stuntair")
	endif()

	if(FBNEO_COMPONENT_MISC_TAXIDRIV)
		fbneo_add_sources(
			TARGET fbneo_component_misc
			CORE   misc-taxidriv
			PRIMARY
				taxidriv/d_taxidriv.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/taxidriv")
	endif()

	if(FBNEO_COMPONENT_MISC_TIMELIMT)
		fbneo_add_sources(
			TARGET fbneo_component_misc
			CORE   misc-timelimt
			PRIMARY
				timelimt/d_timelimt.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/timelimt")
	endif()

	if(FBNEO_COMPONENT_MISC_USGAMES)
		fbneo_add_sources(
			TARGET fbneo_component_misc
			CORE   misc-usgames
			PRIMARY
				usgames/d_usgames.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/usgames")
	endif()

	if(FBNEO_COMPONENT_MISC_VAMPHALF)
		fbneo_add_sources(
			TARGET fbneo_component_misc
			CORE   misc-vamphalf
			PRIMARY
				vamphalf/d_vamphalf.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/vamphalf")
	endif()

	if(FBNEO_COMPONENT_MISC_VAMPIRE)
		fbneo_add_sources(
			TARGET fbneo_component_misc
			CORE   misc-vampire
			PRIMARY
				vampire/d_vampire.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/vampire")
	endif()

	if(FBNEO_COMPONENT_MISC_XYONIX)
		fbneo_add_sources(
			TARGET fbneo_component_misc
			CORE   misc-xyonix
			PRIMARY
				xyonix/d_xyonix.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/xyonix")
	endif()

	target_link_libraries(fbneo PRIVATE fbneo_component_misc)
endif()
