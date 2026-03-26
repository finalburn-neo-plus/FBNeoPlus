fbneo_require_cpus(i8039 i8051 m68k nec v60 z80)
fbneo_components(
	COMPONENTS sega
	DEFAULT_ON
	DESCRIPTION "Enable the sega driver component."
)

if(FBNEO_COMPONENT_SEGA)
	fbneo_declare_component(sega
		EXTRA_INCLUDES
			"${FBNEO_SOURCE_ROOT}/burn/drv/konami"
			"${FBNEO_SOURCE_ROOT}/burn/drv/dataeast"
	)

	# Shared hardware support code – compiled for every sega machine.
	fbneo_add_sources(
		TARGET fbneo_component_sega
		CORE   sega-shared
		PRIMARY
			fd1089.cpp
			fd1094.cpp
			fd1094_intf.cpp
			genesis_vid.cpp
			mc8123.cpp
			sega_315_5195.cpp
			sms.cpp
			smsfmintf.cpp
			smspio.cpp
			smsrender.cpp
			smssound.cpp
			smssystem.cpp
			smstms.cpp
			smsvdp.cpp
			sys16_fd1094.cpp
			sys16_gfx.cpp
			sys16_run.cpp
			usb_snd.cpp
	)
	fbneo_components(
		COMPONENTS
			sega-angelkds
			sega-blockade
			sega-deniam
			sega-dotrikun
			sega-hangon
			sega-outrun
			sega-segac2
			sega-segae
			sega-segag80v
			sega-segas32
			sega-sg1000
			sega-sms
			sega-suprloco
			sega-sys1
			sega-sys16a
			sega-sys16b
			sega-sys18
			sega-sys24
			sega-turbo
			sega-vicdual
			sega-xbrd
			sega-ybrd
			sega-zaxxon
			sega-headonb
		DEFAULT_ON
		DESCRIPTION "Enable individual sega machine drivers."
	)

	if(FBNEO_COMPONENT_SEGA_ANGELKDS)
		fbneo_add_sources(
			TARGET fbneo_component_sega
			CORE   sega-angelkds
			PRIMARY
				angelkds/d_angelkds.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/angelkds")
	endif()

	if(FBNEO_COMPONENT_SEGA_BLOCKADE)
		fbneo_add_sources(
			TARGET fbneo_component_sega
			CORE   sega-blockade
			PRIMARY
				blockade/d_blockade.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/blockade")
	endif()

	if(FBNEO_COMPONENT_SEGA_DENIAM)
		fbneo_add_sources(
			TARGET fbneo_component_sega
			CORE   sega-deniam
			PRIMARY
				deniam/d_deniam.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/deniam")
	endif()

	if(FBNEO_COMPONENT_SEGA_DOTRIKUN)
		fbneo_add_sources(
			TARGET fbneo_component_sega
			CORE   sega-dotrikun
			PRIMARY
				dotrikun/d_dotrikun.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/dotrikun")
	endif()

	if(FBNEO_COMPONENT_SEGA_HANGON)
		fbneo_add_sources(
			TARGET fbneo_component_sega
			CORE   sega-hangon
			PRIMARY
				hangon/d_hangon.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/hangon")
	endif()

	if(FBNEO_COMPONENT_SEGA_OUTRUN)
		fbneo_add_sources(
			TARGET fbneo_component_sega
			CORE   sega-outrun
			PRIMARY
				outrun/d_outrun.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/outrun")
	endif()

	if(FBNEO_COMPONENT_SEGA_SEGAC2)
		fbneo_add_sources(
			TARGET fbneo_component_sega
			CORE   sega-segac2
			PRIMARY
				segac2/d_segac2.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/segac2")
	endif()

	if(FBNEO_COMPONENT_SEGA_SEGAE)
		fbneo_add_sources(
			TARGET fbneo_component_sega
			CORE   sega-segae
			PRIMARY
				segae/d_segae.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/segae")
	endif()

	if(FBNEO_COMPONENT_SEGA_SEGAG80V)
		fbneo_add_sources(
			TARGET fbneo_component_sega
			CORE   sega-segag80v
			PRIMARY
				segag80v/d_segag80v.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/segag80v")
	endif()

	if(FBNEO_COMPONENT_SEGA_SEGAS32)
		fbneo_add_sources(
			TARGET fbneo_component_sega
			CORE   sega-segas32
			PRIMARY
				segas32/d_segas32.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/segas32")
	endif()

	if(FBNEO_COMPONENT_SEGA_SG1000)
		fbneo_add_sources(
			TARGET fbneo_component_sega
			CORE   sega-sg1000
			PRIMARY
				sg1000/d_sg1000.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/sg1000")
	endif()

	if(FBNEO_COMPONENT_SEGA_SMS)
		fbneo_add_sources(
			TARGET fbneo_component_sega
			CORE   sega-sms
			PRIMARY
				sms/d_sms.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/sms")
	endif()

	if(FBNEO_COMPONENT_SEGA_SUPRLOCO)
		fbneo_add_sources(
			TARGET fbneo_component_sega
			CORE   sega-suprloco
			PRIMARY
				suprloco/d_suprloco.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/suprloco")
	endif()

	if(FBNEO_COMPONENT_SEGA_SYS1)
		fbneo_add_sources(
			TARGET fbneo_component_sega
			CORE   sega-sys1
			PRIMARY
				sys1/d_sys1.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/sys1")
	endif()

	if(FBNEO_COMPONENT_SEGA_SYS16A)
		fbneo_add_sources(
			TARGET fbneo_component_sega
			CORE   sega-sys16a
			PRIMARY
				sys16a/d_sys16a.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/sys16a")
	endif()

	if(FBNEO_COMPONENT_SEGA_SYS16B)
		fbneo_add_sources(
			TARGET fbneo_component_sega
			CORE   sega-sys16b
			PRIMARY
				sys16b/d_sys16b.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/sys16b")
	endif()

	if(FBNEO_COMPONENT_SEGA_SYS18)
		fbneo_add_sources(
			TARGET fbneo_component_sega
			CORE   sega-sys18
			PRIMARY
				sys18/d_sys18.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/sys18")
	endif()

	if(FBNEO_COMPONENT_SEGA_SYS24)
		fbneo_add_sources(
			TARGET fbneo_component_sega
			CORE   sega-sys24
			PRIMARY
				sys24/d_sys24.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/sys24")
	endif()

	if(FBNEO_COMPONENT_SEGA_TURBO)
		fbneo_add_sources(
			TARGET fbneo_component_sega
			CORE   sega-turbo
			PRIMARY
				turbo/d_turbo.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/turbo")
	endif()

	if(FBNEO_COMPONENT_SEGA_VICDUAL)
		fbneo_add_sources(
			TARGET fbneo_component_sega
			CORE   sega-vicdual
			PRIMARY
				vicdual/d_vicdual.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/vicdual")
	endif()

	if(FBNEO_COMPONENT_SEGA_XBRD)
		fbneo_add_sources(
			TARGET fbneo_component_sega
			CORE   sega-xbrd
			PRIMARY
				xbrd/d_xbrd.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/xbrd")
	endif()

	if(FBNEO_COMPONENT_SEGA_YBRD)
		fbneo_add_sources(
			TARGET fbneo_component_sega
			CORE   sega-ybrd
			PRIMARY
				ybrd/d_ybrd.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/ybrd")
	endif()

	if(FBNEO_COMPONENT_SEGA_ZAXXON)
		fbneo_add_sources(
			TARGET fbneo_component_sega
			CORE   sega-zaxxon
			PRIMARY
				zaxxon/d_zaxxon.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/zaxxon")
	endif()


	if(FBNEO_COMPONENT_SEGA_HEADONB)
		fbneo_add_sources(
			TARGET fbneo_component_sega
			CORE   sega-headonb
			PRIMARY
				headonb/d_headonb.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/headonb")
	endif()
	target_link_libraries(fbneo PRIVATE fbneo_component_sega)
endif()
