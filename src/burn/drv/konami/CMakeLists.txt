fbneo_require_cpus(hd6309 i8039 i8x41 konami m6800 m6809 m68k z80)
fbneo_components(
	COMPONENTS konami
	DEFAULT_ON
	DESCRIPTION "Enable the konami driver component."
)

if(FBNEO_COMPONENT_KONAMI)
	fbneo_declare_component(konami
		EXTRA_INCLUDES
	)

	# Shared hardware support code – compiled for every konami machine.
	fbneo_add_sources(
		TARGET fbneo_component_konami
		CORE   konami-shared
		PRIMARY
			k007121.cpp
			k007342_k007420.cpp
			k007452.cpp
			k051316.cpp
			k051733.cpp
			k051960.cpp
			k052109.cpp
			k053245.cpp
			k053247.cpp
			k053250.cpp
			k053251.cpp
			k053936.cpp
			k054000.cpp
			k054338.cpp
			k055555.cpp
			k056832.cpp
			konamigx.cpp
			konamiic.cpp
			timeplt_snd.cpp
	)

	fbneo_components(
		COMPONENTS
			konami-88games
			konami-ajax
			konami-aliens
			konami-asterix
			konami-battlnts
			konami-bishi
			konami-bladestl
			konami-blockhl
			konami-bottom9
			konami-chqflag
			konami-circusc
			konami-combatsc
			konami-contra
			konami-crimfght
			konami-dbz
			konami-ddribble
			konami-divebomb
			konami-fastlane
			konami-finalzr
			konami-flkatck
			konami-gberet
			konami-gbusters
			konami-gijoe
			konami-gradius3
			konami-gyruss
			konami-hcastle
			konami-hexion
			konami-hyperspt
			konami-ironhors
			konami-jackal
			konami-jailbrek
			konami-junofrst
			konami-kontest
			konami-labyrunr
			konami-lethal
			konami-mainevt
			konami-megazone
			konami-mikie
			konami-mogura
			konami-moo
			konami-mystwarr
			konami-nemesis
			konami-pandoras
			konami-parodius
			konami-pingpong
			konami-pooyan
			konami-rockrage
			konami-rocnrope
			konami-rollerg
			konami-sbasketb
			konami-scotrsht
			konami-shaolins
			konami-simpsons
			konami-spy
			konami-surpratk
			konami-thunderx
			konami-timeplt
			konami-tmnt
			konami-tp84
			konami-trackfld
			konami-tutankhm
			konami-twin16
			konami-ultraman
			konami-vendetta
			konami-wecleman
			konami-xexex
			konami-xmen
			konami-yiear
		DEFAULT_ON
		DESCRIPTION "Enable individual konami machine drivers."
	)

	if(FBNEO_COMPONENT_KONAMI_88GAMES)
		fbneo_add_sources(
			TARGET fbneo_component_konami
			CORE   konami-88games
			PRIMARY
				88games/d_88games.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/88games")
	endif()

	if(FBNEO_COMPONENT_KONAMI_AJAX)
		fbneo_add_sources(
			TARGET fbneo_component_konami
			CORE   konami-ajax
			PRIMARY
				ajax/d_ajax.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/ajax")
	endif()

	if(FBNEO_COMPONENT_KONAMI_ALIENS)
		fbneo_add_sources(
			TARGET fbneo_component_konami
			CORE   konami-aliens
			PRIMARY
				aliens/d_aliens.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/aliens")
	endif()

	if(FBNEO_COMPONENT_KONAMI_ASTERIX)
		fbneo_add_sources(
			TARGET fbneo_component_konami
			CORE   konami-asterix
			PRIMARY
				asterix/d_asterix.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/asterix")
	endif()

	if(FBNEO_COMPONENT_KONAMI_BATTLNTS)
		fbneo_add_sources(
			TARGET fbneo_component_konami
			CORE   konami-battlnts
			PRIMARY
				battlnts/d_battlnts.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/battlnts")
	endif()

	if(FBNEO_COMPONENT_KONAMI_BISHI)
		fbneo_add_sources(
			TARGET fbneo_component_konami
			CORE   konami-bishi
			PRIMARY
				bishi/d_bishi.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/bishi")
	endif()

	if(FBNEO_COMPONENT_KONAMI_BLADESTL)
		fbneo_add_sources(
			TARGET fbneo_component_konami
			CORE   konami-bladestl
			PRIMARY
				bladestl/d_bladestl.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/bladestl")
	endif()

	if(FBNEO_COMPONENT_KONAMI_BLOCKHL)
		fbneo_add_sources(
			TARGET fbneo_component_konami
			CORE   konami-blockhl
			PRIMARY
				blockhl/d_blockhl.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/blockhl")
	endif()

	if(FBNEO_COMPONENT_KONAMI_BOTTOM9)
		fbneo_add_sources(
			TARGET fbneo_component_konami
			CORE   konami-bottom9
			PRIMARY
				bottom9/d_bottom9.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/bottom9")
	endif()

	if(FBNEO_COMPONENT_KONAMI_CHQFLAG)
		fbneo_add_sources(
			TARGET fbneo_component_konami
			CORE   konami-chqflag
			PRIMARY
				chqflag/d_chqflag.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/chqflag")
	endif()

	if(FBNEO_COMPONENT_KONAMI_CIRCUSC)
		fbneo_add_sources(
			TARGET fbneo_component_konami
			CORE   konami-circusc
			PRIMARY
				circusc/d_circusc.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/circusc")
	endif()

	if(FBNEO_COMPONENT_KONAMI_COMBATSC)
		fbneo_add_sources(
			TARGET fbneo_component_konami
			CORE   konami-combatsc
			PRIMARY
				combatsc/d_combatsc.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/combatsc")
	endif()

	if(FBNEO_COMPONENT_KONAMI_CONTRA)
		fbneo_add_sources(
			TARGET fbneo_component_konami
			CORE   konami-contra
			PRIMARY
				contra/d_contra.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/contra")
	endif()

	if(FBNEO_COMPONENT_KONAMI_CRIMFGHT)
		fbneo_add_sources(
			TARGET fbneo_component_konami
			CORE   konami-crimfght
			PRIMARY
				crimfght/d_crimfght.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/crimfght")
	endif()

	if(FBNEO_COMPONENT_KONAMI_DBZ)
		fbneo_add_sources(
			TARGET fbneo_component_konami
			CORE   konami-dbz
			PRIMARY
				dbz/d_dbz.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/dbz")
	endif()

	if(FBNEO_COMPONENT_KONAMI_DDRIBBLE)
		fbneo_add_sources(
			TARGET fbneo_component_konami
			CORE   konami-ddribble
			PRIMARY
				ddribble/d_ddribble.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/ddribble")
	endif()

	if(FBNEO_COMPONENT_KONAMI_DIVEBOMB)
		fbneo_add_sources(
			TARGET fbneo_component_konami
			CORE   konami-divebomb
			PRIMARY
				divebomb/d_divebomb.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/divebomb")
	endif()

	if(FBNEO_COMPONENT_KONAMI_FASTLANE)
		fbneo_add_sources(
			TARGET fbneo_component_konami
			CORE   konami-fastlane
			PRIMARY
				fastlane/d_fastlane.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/fastlane")
	endif()

	if(FBNEO_COMPONENT_KONAMI_FINALZR)
		fbneo_add_sources(
			TARGET fbneo_component_konami
			CORE   konami-finalzr
			PRIMARY
				finalzr/d_finalzr.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/finalzr")
	endif()

	if(FBNEO_COMPONENT_KONAMI_FLKATCK)
		fbneo_add_sources(
			TARGET fbneo_component_konami
			CORE   konami-flkatck
			PRIMARY
				flkatck/d_flkatck.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/flkatck")
	endif()

	if(FBNEO_COMPONENT_KONAMI_GBERET)
		fbneo_add_sources(
			TARGET fbneo_component_konami
			CORE   konami-gberet
			PRIMARY
				gberet/d_gberet.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/gberet")
	endif()

	if(FBNEO_COMPONENT_KONAMI_GBUSTERS)
		fbneo_add_sources(
			TARGET fbneo_component_konami
			CORE   konami-gbusters
			PRIMARY
				gbusters/d_gbusters.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/gbusters")
	endif()

	if(FBNEO_COMPONENT_KONAMI_GIJOE)
		fbneo_add_sources(
			TARGET fbneo_component_konami
			CORE   konami-gijoe
			PRIMARY
				gijoe/d_gijoe.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/gijoe")
	endif()

	if(FBNEO_COMPONENT_KONAMI_GRADIUS3)
		fbneo_add_sources(
			TARGET fbneo_component_konami
			CORE   konami-gradius3
			PRIMARY
				gradius3/d_gradius3.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/gradius3")
	endif()

	if(FBNEO_COMPONENT_KONAMI_GYRUSS)
		fbneo_add_sources(
			TARGET fbneo_component_konami
			CORE   konami-gyruss
			PRIMARY
				gyruss/d_gyruss.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/gyruss")
	endif()

	if(FBNEO_COMPONENT_KONAMI_HCASTLE)
		fbneo_add_sources(
			TARGET fbneo_component_konami
			CORE   konami-hcastle
			PRIMARY
				hcastle/d_hcastle.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/hcastle")
	endif()

	if(FBNEO_COMPONENT_KONAMI_HEXION)
		fbneo_add_sources(
			TARGET fbneo_component_konami
			CORE   konami-hexion
			PRIMARY
				hexion/d_hexion.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/hexion")
	endif()

	if(FBNEO_COMPONENT_KONAMI_HYPERSPT)
		fbneo_add_sources(
			TARGET fbneo_component_konami
			CORE   konami-hyperspt
			PRIMARY
				hyperspt/d_hyperspt.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/hyperspt")
	endif()

	if(FBNEO_COMPONENT_KONAMI_IRONHORS)
		fbneo_add_sources(
			TARGET fbneo_component_konami
			CORE   konami-ironhors
			PRIMARY
				ironhors/d_ironhors.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/ironhors")
	endif()

	if(FBNEO_COMPONENT_KONAMI_JACKAL)
		fbneo_add_sources(
			TARGET fbneo_component_konami
			CORE   konami-jackal
			PRIMARY
				jackal/d_jackal.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/jackal")
	endif()

	if(FBNEO_COMPONENT_KONAMI_JAILBREK)
		fbneo_add_sources(
			TARGET fbneo_component_konami
			CORE   konami-jailbrek
			PRIMARY
				jailbrek/d_jailbrek.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/jailbrek")
	endif()

	if(FBNEO_COMPONENT_KONAMI_JUNOFRST)
		fbneo_add_sources(
			TARGET fbneo_component_konami
			CORE   konami-junofrst
			PRIMARY
				junofrst/d_junofrst.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/junofrst")
	endif()

	if(FBNEO_COMPONENT_KONAMI_KONTEST)
		fbneo_add_sources(
			TARGET fbneo_component_konami
			CORE   konami-kontest
			PRIMARY
				kontest/d_kontest.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/kontest")
	endif()

	if(FBNEO_COMPONENT_KONAMI_LABYRUNR)
		fbneo_add_sources(
			TARGET fbneo_component_konami
			CORE   konami-labyrunr
			PRIMARY
				labyrunr/d_labyrunr.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/labyrunr")
	endif()

	if(FBNEO_COMPONENT_KONAMI_LETHAL)
		fbneo_add_sources(
			TARGET fbneo_component_konami
			CORE   konami-lethal
			PRIMARY
				lethal/d_lethal.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/lethal")
	endif()

	if(FBNEO_COMPONENT_KONAMI_MAINEVT)
		fbneo_add_sources(
			TARGET fbneo_component_konami
			CORE   konami-mainevt
			PRIMARY
				mainevt/d_mainevt.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/mainevt")
	endif()

	if(FBNEO_COMPONENT_KONAMI_MEGAZONE)
		fbneo_add_sources(
			TARGET fbneo_component_konami
			CORE   konami-megazone
			PRIMARY
				megazone/d_megazone.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/megazone")
	endif()

	if(FBNEO_COMPONENT_KONAMI_MIKIE)
		fbneo_add_sources(
			TARGET fbneo_component_konami
			CORE   konami-mikie
			PRIMARY
				mikie/d_mikie.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/mikie")
	endif()

	if(FBNEO_COMPONENT_KONAMI_MOGURA)
		fbneo_add_sources(
			TARGET fbneo_component_konami
			CORE   konami-mogura
			PRIMARY
				mogura/d_mogura.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/mogura")
	endif()

	if(FBNEO_COMPONENT_KONAMI_MOO)
		fbneo_add_sources(
			TARGET fbneo_component_konami
			CORE   konami-moo
			PRIMARY
				moo/d_moo.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/moo")
	endif()

	if(FBNEO_COMPONENT_KONAMI_MYSTWARR)
		fbneo_add_sources(
			TARGET fbneo_component_konami
			CORE   konami-mystwarr
			PRIMARY
				mystwarr/d_mystwarr.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/mystwarr")
	endif()

	if(FBNEO_COMPONENT_KONAMI_NEMESIS)
		fbneo_add_sources(
			TARGET fbneo_component_konami
			CORE   konami-nemesis
			PRIMARY
				nemesis/d_nemesis.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/nemesis")
	endif()

	if(FBNEO_COMPONENT_KONAMI_PANDORAS)
		fbneo_add_sources(
			TARGET fbneo_component_konami
			CORE   konami-pandoras
			PRIMARY
				pandoras/d_pandoras.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/pandoras")
	endif()

	if(FBNEO_COMPONENT_KONAMI_PARODIUS)
		fbneo_add_sources(
			TARGET fbneo_component_konami
			CORE   konami-parodius
			PRIMARY
				parodius/d_parodius.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/parodius")
	endif()

	if(FBNEO_COMPONENT_KONAMI_PINGPONG)
		fbneo_add_sources(
			TARGET fbneo_component_konami
			CORE   konami-pingpong
			PRIMARY
				pingpong/d_pingpong.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/pingpong")
	endif()

	if(FBNEO_COMPONENT_KONAMI_POOYAN)
		fbneo_add_sources(
			TARGET fbneo_component_konami
			CORE   konami-pooyan
			PRIMARY
				pooyan/d_pooyan.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/pooyan")
	endif()

	if(FBNEO_COMPONENT_KONAMI_ROCKRAGE)
		fbneo_add_sources(
			TARGET fbneo_component_konami
			CORE   konami-rockrage
			PRIMARY
				rockrage/d_rockrage.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/rockrage")
	endif()

	if(FBNEO_COMPONENT_KONAMI_ROCNROPE)
		fbneo_add_sources(
			TARGET fbneo_component_konami
			CORE   konami-rocnrope
			PRIMARY
				rocnrope/d_rocnrope.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/rocnrope")
	endif()

	if(FBNEO_COMPONENT_KONAMI_ROLLERG)
		fbneo_add_sources(
			TARGET fbneo_component_konami
			CORE   konami-rollerg
			PRIMARY
				rollerg/d_rollerg.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/rollerg")
	endif()

	if(FBNEO_COMPONENT_KONAMI_SBASKETB)
		fbneo_add_sources(
			TARGET fbneo_component_konami
			CORE   konami-sbasketb
			PRIMARY
				sbasketb/d_sbasketb.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/sbasketb")
	endif()

	if(FBNEO_COMPONENT_KONAMI_SCOTRSHT)
		fbneo_add_sources(
			TARGET fbneo_component_konami
			CORE   konami-scotrsht
			PRIMARY
				scotrsht/d_scotrsht.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/scotrsht")
	endif()

	if(FBNEO_COMPONENT_KONAMI_SHAOLINS)
		fbneo_add_sources(
			TARGET fbneo_component_konami
			CORE   konami-shaolins
			PRIMARY
				shaolins/d_shaolins.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/shaolins")
	endif()

	if(FBNEO_COMPONENT_KONAMI_SIMPSONS)
		fbneo_add_sources(
			TARGET fbneo_component_konami
			CORE   konami-simpsons
			PRIMARY
				simpsons/d_simpsons.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/simpsons")
	endif()

	if(FBNEO_COMPONENT_KONAMI_SPY)
		fbneo_add_sources(
			TARGET fbneo_component_konami
			CORE   konami-spy
			PRIMARY
				spy/d_spy.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/spy")
	endif()

	if(FBNEO_COMPONENT_KONAMI_SURPRATK)
		fbneo_add_sources(
			TARGET fbneo_component_konami
			CORE   konami-surpratk
			PRIMARY
				surpratk/d_surpratk.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/surpratk")
	endif()

	if(FBNEO_COMPONENT_KONAMI_THUNDERX)
		fbneo_add_sources(
			TARGET fbneo_component_konami
			CORE   konami-thunderx
			PRIMARY
				thunderx/d_thunderx.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/thunderx")
	endif()

	if(FBNEO_COMPONENT_KONAMI_TIMEPLT)
		fbneo_add_sources(
			TARGET fbneo_component_konami
			CORE   konami-timeplt
			PRIMARY
				timeplt/d_timeplt.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/timeplt")
	endif()

	if(FBNEO_COMPONENT_KONAMI_TMNT)
		fbneo_add_sources(
			TARGET fbneo_component_konami
			CORE   konami-tmnt
			PRIMARY
				tmnt/d_tmnt.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/tmnt")
	endif()

	if(FBNEO_COMPONENT_KONAMI_TP84)
		fbneo_add_sources(
			TARGET fbneo_component_konami
			CORE   konami-tp84
			PRIMARY
				tp84/d_tp84.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/tp84")
	endif()

	if(FBNEO_COMPONENT_KONAMI_TRACKFLD)
		fbneo_add_sources(
			TARGET fbneo_component_konami
			CORE   konami-trackfld
			PRIMARY
				trackfld/d_trackfld.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/trackfld")
	endif()

	if(FBNEO_COMPONENT_KONAMI_TUTANKHM)
		fbneo_add_sources(
			TARGET fbneo_component_konami
			CORE   konami-tutankhm
			PRIMARY
				tutankhm/d_tutankhm.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/tutankhm")
	endif()

	if(FBNEO_COMPONENT_KONAMI_TWIN16)
		fbneo_add_sources(
			TARGET fbneo_component_konami
			CORE   konami-twin16
			PRIMARY
				twin16/d_twin16.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/twin16")
	endif()

	if(FBNEO_COMPONENT_KONAMI_ULTRAMAN)
		fbneo_add_sources(
			TARGET fbneo_component_konami
			CORE   konami-ultraman
			PRIMARY
				ultraman/d_ultraman.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/ultraman")
	endif()

	if(FBNEO_COMPONENT_KONAMI_VENDETTA)
		fbneo_add_sources(
			TARGET fbneo_component_konami
			CORE   konami-vendetta
			PRIMARY
				vendetta/d_vendetta.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/vendetta")
	endif()

	if(FBNEO_COMPONENT_KONAMI_WECLEMAN)
		fbneo_add_sources(
			TARGET fbneo_component_konami
			CORE   konami-wecleman
			PRIMARY
				wecleman/d_wecleman.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/wecleman")
	endif()

	if(FBNEO_COMPONENT_KONAMI_XEXEX)
		fbneo_add_sources(
			TARGET fbneo_component_konami
			CORE   konami-xexex
			PRIMARY
				xexex/d_xexex.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/xexex")
	endif()

	if(FBNEO_COMPONENT_KONAMI_XMEN)
		fbneo_add_sources(
			TARGET fbneo_component_konami
			CORE   konami-xmen
			PRIMARY
				xmen/d_xmen.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/xmen")
	endif()

	if(FBNEO_COMPONENT_KONAMI_YIEAR)
		fbneo_add_sources(
			TARGET fbneo_component_konami
			CORE   konami-yiear
			PRIMARY
				yiear/d_yiear.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/yiear")
	endif()

	target_link_libraries(fbneo PRIVATE fbneo_component_konami)
endif()
