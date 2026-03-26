fbneo_require_cpus(i8039 i8x41 m6502 s2650 upd7725 z80)
fbneo_components(
	COMPONENTS nintendo
	DEFAULT_ON
	DESCRIPTION "Enable the nintendo driver component."
)

if(FBNEO_COMPONENT_NINTENDO)
	fbneo_declare_component(nintendo
		EXTRA_INCLUDES
			"${FBNEO_SOURCE_ROOT}/burn/drv/sega"
			"${FBNEO_SOURCE_ROOT}/burn/drv/dataeast"
			"${FBNEO_SOURCE_ROOT}/burn/drv/taito"
			"${FBNEO_SOURCE_ROOT}/burn/drv/konami"
			"${FBNEO_SOURCE_ROOT}/burn/drv/irem"
	)

	# Shared hardware support code – compiled for every nintendo machine.
	fbneo_add_sources(
		TARGET fbneo_component_nintendo
		CORE   nintendo-shared
		PRIMARY
			apu.cpp
			cart.cpp
			cpu.cpp
			cpu_sa1.cpp
			cx4.cpp
			dma.cpp
			dsp.cpp
			input.cpp
			nes.cpp
			ppu.cpp
			sa1.cpp
			sdd1.cpp
			snes.cpp
			snes_other.cpp
			spc.cpp
			statehandler.cpp
	)
	fbneo_components(
		COMPONENTS
			nintendo-dkong
			nintendo-mario
			nintendo-mmagic
			nintendo-nes
			nintendo-popeye
			nintendo-punchout
			nintendo-snes
			nintendo-spacefb
		DEFAULT_ON
		DESCRIPTION "Enable individual nintendo machine drivers."
	)

	if(FBNEO_COMPONENT_NINTENDO_DKONG)
		fbneo_add_sources(
			TARGET fbneo_component_nintendo
			CORE   nintendo-dkong
			PRIMARY
				dkong/d_dkong.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/dkong")
	endif()

	if(FBNEO_COMPONENT_NINTENDO_MARIO)
		fbneo_add_sources(
			TARGET fbneo_component_nintendo
			CORE   nintendo-mario
			PRIMARY
				mario/d_mario.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/mario")
	endif()

	if(FBNEO_COMPONENT_NINTENDO_MMAGIC)
		fbneo_add_sources(
			TARGET fbneo_component_nintendo
			CORE   nintendo-mmagic
			PRIMARY
				mmagic/d_mmagic.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/mmagic")
	endif()

	if(FBNEO_COMPONENT_NINTENDO_NES)
		fbneo_add_sources(
			TARGET fbneo_component_nintendo
			CORE   nintendo-nes
			PRIMARY
				nes/d_nes.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/nes")
	endif()

	if(FBNEO_COMPONENT_NINTENDO_POPEYE)
		fbneo_add_sources(
			TARGET fbneo_component_nintendo
			CORE   nintendo-popeye
			PRIMARY
				popeye/d_popeye.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/popeye")
	endif()

	if(FBNEO_COMPONENT_NINTENDO_PUNCHOUT)
		fbneo_add_sources(
			TARGET fbneo_component_nintendo
			CORE   nintendo-punchout
			PRIMARY
				punchout/d_punchout.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/punchout")
	endif()

	if(FBNEO_COMPONENT_NINTENDO_SNES)
		fbneo_add_sources(
			TARGET fbneo_component_nintendo
			CORE   nintendo-snes
			PRIMARY
				snes/d_snes.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/snes")
	endif()

	if(FBNEO_COMPONENT_NINTENDO_SPACEFB)
		fbneo_add_sources(
			TARGET fbneo_component_nintendo
			CORE   nintendo-spacefb
			PRIMARY
				spacefb/d_spacefb.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/spacefb")
	endif()

	target_link_libraries(fbneo PRIVATE fbneo_component_nintendo)
endif()
