fbneo_require_cpus(hd6309 m6502 m6800 m6805 m6809 m68k z80)
fbneo_components(
	COMPONENTS technos
	DEFAULT_ON
	DESCRIPTION "Enable the technos driver component."
)

if(FBNEO_COMPONENT_TECHNOS)
	fbneo_declare_component(technos
		EXTRA_INCLUDES
			"${FBNEO_SOURCE_ROOT}/burn/drv/konami"
			"${FBNEO_SOURCE_ROOT}/burn/drv/dataeast"
			"${FBNEO_SOURCE_ROOT}/burn/drv/taito"
	)

	fbneo_components(
		COMPONENTS
			technos-battlane
			technos-blockout
			technos-bogeyman
			technos-chinagat
			technos-ddragon
			technos-ddragon3
			technos-dogfgt
			technos-matmania
			technos-mystston
			technos-renegade
			technos-shadfrce
			technos-spdodgeb
			technos-ssozumo
			technos-tagteam
			technos-vball
			technos-wwfsstar
			technos-xain
			technos-wwfwfest
		DEFAULT_ON
		DESCRIPTION "Enable individual technos machine drivers."
	)

	if(FBNEO_COMPONENT_TECHNOS_BATTLANE)
		fbneo_add_sources(
			TARGET fbneo_component_technos
			CORE   technos-battlane
			PRIMARY
				battlane/d_battlane.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/battlane")
	endif()

	if(FBNEO_COMPONENT_TECHNOS_BLOCKOUT)
		fbneo_add_sources(
			TARGET fbneo_component_technos
			CORE   technos-blockout
			PRIMARY
				blockout/d_blockout.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/blockout")
	endif()

	if(FBNEO_COMPONENT_TECHNOS_BOGEYMAN)
		fbneo_add_sources(
			TARGET fbneo_component_technos
			CORE   technos-bogeyman
			PRIMARY
				bogeyman/d_bogeyman.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/bogeyman")
	endif()

	if(FBNEO_COMPONENT_TECHNOS_CHINAGAT)
		fbneo_add_sources(
			TARGET fbneo_component_technos
			CORE   technos-chinagat
			PRIMARY
				chinagat/d_chinagat.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/chinagat")
	endif()

	if(FBNEO_COMPONENT_TECHNOS_DDRAGON)
		fbneo_add_sources(
			TARGET fbneo_component_technos
			CORE   technos-ddragon
			PRIMARY
				ddragon/d_ddragon.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/ddragon")
	endif()

	if(FBNEO_COMPONENT_TECHNOS_DDRAGON3)
		fbneo_add_sources(
			TARGET fbneo_component_technos
			CORE   technos-ddragon3
			PRIMARY
				ddragon3/d_ddragon3.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/ddragon3")
	endif()

	if(FBNEO_COMPONENT_TECHNOS_DOGFGT)
		fbneo_add_sources(
			TARGET fbneo_component_technos
			CORE   technos-dogfgt
			PRIMARY
				dogfgt/d_dogfgt.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/dogfgt")
	endif()

	if(FBNEO_COMPONENT_TECHNOS_MATMANIA)
		fbneo_add_sources(
			TARGET fbneo_component_technos
			CORE   technos-matmania
			PRIMARY
				matmania/d_matmania.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/matmania")
	endif()

	if(FBNEO_COMPONENT_TECHNOS_MYSTSTON)
		fbneo_add_sources(
			TARGET fbneo_component_technos
			CORE   technos-mystston
			PRIMARY
				mystston/d_mystston.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/mystston")
	endif()

	if(FBNEO_COMPONENT_TECHNOS_RENEGADE)
		fbneo_add_sources(
			TARGET fbneo_component_technos
			CORE   technos-renegade
			PRIMARY
				renegade/d_renegade.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/renegade")
	endif()

	if(FBNEO_COMPONENT_TECHNOS_SHADFRCE)
		fbneo_add_sources(
			TARGET fbneo_component_technos
			CORE   technos-shadfrce
			PRIMARY
				shadfrce/d_shadfrce.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/shadfrce")
	endif()

	if(FBNEO_COMPONENT_TECHNOS_SPDODGEB)
		fbneo_add_sources(
			TARGET fbneo_component_technos
			CORE   technos-spdodgeb
			PRIMARY
				spdodgeb/d_spdodgeb.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/spdodgeb")
	endif()

	if(FBNEO_COMPONENT_TECHNOS_SSOZUMO)
		fbneo_add_sources(
			TARGET fbneo_component_technos
			CORE   technos-ssozumo
			PRIMARY
				ssozumo/d_ssozumo.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/ssozumo")
	endif()

	if(FBNEO_COMPONENT_TECHNOS_TAGTEAM)
		fbneo_add_sources(
			TARGET fbneo_component_technos
			CORE   technos-tagteam
			PRIMARY
				tagteam/d_tagteam.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/tagteam")
	endif()

	if(FBNEO_COMPONENT_TECHNOS_VBALL)
		fbneo_add_sources(
			TARGET fbneo_component_technos
			CORE   technos-vball
			PRIMARY
				vball/d_vball.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/vball")
	endif()

	if(FBNEO_COMPONENT_TECHNOS_WWFSSTAR)
		fbneo_add_sources(
			TARGET fbneo_component_technos
			CORE   technos-wwfsstar
			PRIMARY
				wwfsstar/d_wwfsstar.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/wwfsstar")
	endif()

	if(FBNEO_COMPONENT_TECHNOS_XAIN)
		fbneo_add_sources(
			TARGET fbneo_component_technos
			CORE   technos-xain
			PRIMARY
				xain/d_xain.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/xain")
	endif()


	if(FBNEO_COMPONENT_TECHNOS_WWFWFEST)
		fbneo_add_sources(
			TARGET fbneo_component_technos
			CORE   technos-wwfwfest
			PRIMARY
				wwfwfest/d_wwfwfest.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/wwfwfest")
	endif()
	target_link_libraries(fbneo PRIVATE fbneo_component_technos)
endif()
