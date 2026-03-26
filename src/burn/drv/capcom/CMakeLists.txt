fbneo_require_cpus(i8051 m6805 m6809 m68k sh2 z80)
fbneo_components(
	COMPONENTS capcom
	DEFAULT_ON
	DESCRIPTION "Enable the capcom driver component."
)

if(FBNEO_COMPONENT_CAPCOM)
	fbneo_declare_component(capcom
		EXTRA_INCLUDES
			"${FBNEO_SOURCE_ROOT}/burn/drv/konami"
			"${FBNEO_SOURCE_ROOT}/burn/drv/dataeast"
	)

	set(_fbneo_ctv_header "${FBNEO_GENERATED_DIR}/ctv.h")

	add_executable(fbneo-ctvmake EXCLUDE_FROM_ALL "${CMAKE_CURRENT_SOURCE_DIR}/ctv_make.cpp")
	set_target_properties(fbneo-ctvmake PROPERTIES FOLDER "Tools")
	target_include_directories(fbneo-ctvmake PRIVATE ${FBNEO_PUBLIC_INCLUDE_DIRS})
	fbneo_apply_common_compiler_settings(fbneo-ctvmake)

	fbneo_add_exe_generator(
		NAME    fbneo_generate_ctv
		EXE     fbneo-ctvmake
		OUTPUT  "${_fbneo_ctv_header}"
		DEPENDS
			"${CMAKE_CURRENT_SOURCE_DIR}/ctv_make.cpp"
			"${CMAKE_CURRENT_SOURCE_DIR}/ctv_do.h"
	)

	# Shared hardware support code – compiled for every capcom machine.
	fbneo_add_sources(
		TARGET fbneo_component_capcom
		CORE   capcom-shared
		PRIMARY
			cps.cpp
			cps2_crpt.cpp
			cps_config.cpp
			cps_draw.cpp
			cps_mem.cpp
			cps_obj.cpp
			cps_pal.cpp
			cps_run.cpp
			cps_rw.cpp
			cps_scr.cpp
			cpsr.cpp
			cpsrd.cpp
			cpst.cpp
			ctv.cpp
			fcrash_snd.cpp
			kabuki.cpp
			ps.cpp
			ps_m.cpp
			ps_z.cpp
			qs.cpp
			qs_c.cpp
			qs_z.cpp
			sf2mdt_snd.cpp
	)

	fbneo_components(
		COMPONENTS
			capcom-1942
			capcom-1943
			capcom-bionicc
			capcom-blktiger
			capcom-commando
			capcom-cps1
			capcom-cps2
			capcom-cps3
			capcom-egghunt
			capcom-exedexes
			capcom-gng
			capcom-gunsmoke
			capcom-higemaru
			capcom-lastduel
			capcom-lwings
			capcom-mitchell
			capcom-sf
			capcom-sidearms
			capcom-sonson
			capcom-srumbler
			capcom-supduck
			capcom-tigeroad
			capcom-vulgus
			capcom-pushman
		DEFAULT_ON
		DESCRIPTION "Enable individual capcom machine drivers."
	)

	if(FBNEO_COMPONENT_CAPCOM_1942)
		fbneo_add_sources(
			TARGET fbneo_component_capcom
			CORE   capcom-1942
			PRIMARY
				1942/d_1942.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/1942")
	endif()

	if(FBNEO_COMPONENT_CAPCOM_1943)
		fbneo_add_sources(
			TARGET fbneo_component_capcom
			CORE   capcom-1943
			PRIMARY
				1943/d_1943.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/1943")
	endif()

	if(FBNEO_COMPONENT_CAPCOM_BIONICC)
		fbneo_add_sources(
			TARGET fbneo_component_capcom
			CORE   capcom-bionicc
			PRIMARY
				bionicc/d_bionicc.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/bionicc")
	endif()

	if(FBNEO_COMPONENT_CAPCOM_BLKTIGER)
		fbneo_add_sources(
			TARGET fbneo_component_capcom
			CORE   capcom-blktiger
			PRIMARY
				blktiger/d_blktiger.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/blktiger")
	endif()

	if(FBNEO_COMPONENT_CAPCOM_COMMANDO)
		fbneo_add_sources(
			TARGET fbneo_component_capcom
			CORE   capcom-commando
			PRIMARY
				commando/d_commando.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/commando")
	endif()

	if(FBNEO_COMPONENT_CAPCOM_CPS1)
		fbneo_add_sources(
			TARGET fbneo_component_capcom
			CORE   capcom-cps1
			PRIMARY
				cps1/d_cps1.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/cps1")
	endif()

	if(FBNEO_COMPONENT_CAPCOM_CPS2)
		fbneo_add_sources(
			TARGET fbneo_component_capcom
			CORE   capcom-cps2
			PRIMARY
				cps2/d_cps2.cpp
			INCLUDED
				"${_fbneo_ctv_header}"
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/cps2")
		add_dependencies(fbneo_component_capcom fbneo_generate_ctv)
		add_dependencies(fbneo fbneo_generate_ctv)
	endif()

	if(FBNEO_COMPONENT_CAPCOM_CPS3)
		fbneo_add_sources(
			TARGET fbneo_component_capcom
			CORE   capcom-cps3
			PRIMARY
				cps3run.cpp
				cps3snd.cpp
				cps3/d_cps3.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/cps3")
	endif()

	if(FBNEO_COMPONENT_CAPCOM_EGGHUNT)
		fbneo_add_sources(
			TARGET fbneo_component_capcom
			CORE   capcom-egghunt
			PRIMARY
				egghunt/d_egghunt.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/egghunt")
	endif()

	if(FBNEO_COMPONENT_CAPCOM_EXEDEXES)
		fbneo_add_sources(
			TARGET fbneo_component_capcom
			CORE   capcom-exedexes
			PRIMARY
				exedexes/d_exedexes.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/exedexes")
	endif()

	if(FBNEO_COMPONENT_CAPCOM_GNG)
		fbneo_add_sources(
			TARGET fbneo_component_capcom
			CORE   capcom-gng
			PRIMARY
				gng/d_gng.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/gng")
	endif()

	if(FBNEO_COMPONENT_CAPCOM_GUNSMOKE)
		fbneo_add_sources(
			TARGET fbneo_component_capcom
			CORE   capcom-gunsmoke
			PRIMARY
				gunsmoke/d_gunsmoke.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/gunsmoke")
	endif()

	if(FBNEO_COMPONENT_CAPCOM_HIGEMARU)
		fbneo_add_sources(
			TARGET fbneo_component_capcom
			CORE   capcom-higemaru
			PRIMARY
				higemaru/d_higemaru.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/higemaru")
	endif()

	if(FBNEO_COMPONENT_CAPCOM_LASTDUEL)
		fbneo_add_sources(
			TARGET fbneo_component_capcom
			CORE   capcom-lastduel
			PRIMARY
				lastduel/d_lastduel.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/lastduel")
	endif()

	if(FBNEO_COMPONENT_CAPCOM_LWINGS)
		fbneo_add_sources(
			TARGET fbneo_component_capcom
			CORE   capcom-lwings
			PRIMARY
				lwings/d_lwings.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/lwings")
	endif()

	if(FBNEO_COMPONENT_CAPCOM_MITCHELL)
		fbneo_add_sources(
			TARGET fbneo_component_capcom
			CORE   capcom-mitchell
			PRIMARY
				mitchell/d_mitchell.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/mitchell")
	endif()

	if(FBNEO_COMPONENT_CAPCOM_SF)
		fbneo_add_sources(
			TARGET fbneo_component_capcom
			CORE   capcom-sf
			PRIMARY
				sf/d_sf.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/sf")
	endif()

	if(FBNEO_COMPONENT_CAPCOM_SIDEARMS)
		fbneo_add_sources(
			TARGET fbneo_component_capcom
			CORE   capcom-sidearms
			PRIMARY
				sidearms/d_sidearms.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/sidearms")
	endif()

	if(FBNEO_COMPONENT_CAPCOM_SONSON)
		fbneo_add_sources(
			TARGET fbneo_component_capcom
			CORE   capcom-sonson
			PRIMARY
				sonson/d_sonson.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/sonson")
	endif()

	if(FBNEO_COMPONENT_CAPCOM_SRUMBLER)
		fbneo_add_sources(
			TARGET fbneo_component_capcom
			CORE   capcom-srumbler
			PRIMARY
				srumbler/d_srumbler.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/srumbler")
	endif()

	if(FBNEO_COMPONENT_CAPCOM_SUPDUCK)
		fbneo_add_sources(
			TARGET fbneo_component_capcom
			CORE   capcom-supduck
			PRIMARY
				supduck/d_supduck.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/supduck")
	endif()

	if(FBNEO_COMPONENT_CAPCOM_TIGEROAD)
		fbneo_add_sources(
			TARGET fbneo_component_capcom
			CORE   capcom-tigeroad
			PRIMARY
				tigeroad/d_tigeroad.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/tigeroad")
	endif()

	if(FBNEO_COMPONENT_CAPCOM_VULGUS)
		fbneo_add_sources(
			TARGET fbneo_component_capcom
			CORE   capcom-vulgus
			PRIMARY
				vulgus/d_vulgus.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/vulgus")
	endif()


	if(FBNEO_COMPONENT_CAPCOM_PUSHMAN)
		fbneo_add_sources(
			TARGET fbneo_component_capcom
			CORE   capcom-pushman
			PRIMARY
				pushman/d_pushman.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/pushman")
	endif()
	target_link_libraries(fbneo PRIVATE fbneo_component_capcom)
endif()
