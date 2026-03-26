fbneo_require_cpus(m6809 m68k v60 z80)
fbneo_components(
	COMPONENTS jaleco
	DEFAULT_ON
	DESCRIPTION "Enable the jaleco driver component."
)

if(FBNEO_COMPONENT_JALECO)
	fbneo_declare_component(jaleco
		EXTRA_INCLUDES
			"${FBNEO_SOURCE_ROOT}/burn/drv/konami"
			"${FBNEO_SOURCE_ROOT}/burn/drv/dataeast"
	)

	fbneo_components(
		COMPONENTS
			jaleco-aeroboto
			jaleco-argus
			jaleco-bestleag
			jaleco-bigstrkb
			jaleco-blueprnt
			jaleco-cischeat
			jaleco-citycon
			jaleco-dday
			jaleco-exerion
			jaleco-fcombat
			jaleco-ginganin
			jaleco-megasys1
			jaleco-momoko
			jaleco-ms32
			jaleco-psychic5
			jaleco-pturn
			jaleco-skyfox
			jaleco-tetrisp2
			jaleco-ddayjlc
		DEFAULT_ON
		DESCRIPTION "Enable individual jaleco machine drivers."
	)

	if(FBNEO_COMPONENT_JALECO_AEROBOTO)
		fbneo_add_sources(
			TARGET fbneo_component_jaleco
			CORE   jaleco-aeroboto
			PRIMARY
				aeroboto/d_aeroboto.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/aeroboto")
	endif()

	if(FBNEO_COMPONENT_JALECO_ARGUS)
		fbneo_add_sources(
			TARGET fbneo_component_jaleco
			CORE   jaleco-argus
			PRIMARY
				argus/d_argus.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/argus")
	endif()

	if(FBNEO_COMPONENT_JALECO_BESTLEAG)
		fbneo_add_sources(
			TARGET fbneo_component_jaleco
			CORE   jaleco-bestleag
			PRIMARY
				bestleag/d_bestleag.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/bestleag")
	endif()

	if(FBNEO_COMPONENT_JALECO_BIGSTRKB)
		fbneo_add_sources(
			TARGET fbneo_component_jaleco
			CORE   jaleco-bigstrkb
			PRIMARY
				bigstrkb/d_bigstrkb.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/bigstrkb")
	endif()

	if(FBNEO_COMPONENT_JALECO_BLUEPRNT)
		fbneo_add_sources(
			TARGET fbneo_component_jaleco
			CORE   jaleco-blueprnt
			PRIMARY
				blueprnt/d_blueprnt.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/blueprnt")
	endif()

	if(FBNEO_COMPONENT_JALECO_CISCHEAT)
		fbneo_add_sources(
			TARGET fbneo_component_jaleco
			CORE   jaleco-cischeat
			PRIMARY
				cischeat/d_cischeat.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/cischeat")
	endif()

	if(FBNEO_COMPONENT_JALECO_CITYCON)
		fbneo_add_sources(
			TARGET fbneo_component_jaleco
			CORE   jaleco-citycon
			PRIMARY
				citycon/d_citycon.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/citycon")
	endif()

	if(FBNEO_COMPONENT_JALECO_DDAY)
		fbneo_add_sources(
			TARGET fbneo_component_jaleco
			CORE   jaleco-dday
			PRIMARY
				dday/d_dday.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/dday")
	endif()

	if(FBNEO_COMPONENT_JALECO_EXERION)
		fbneo_add_sources(
			TARGET fbneo_component_jaleco
			CORE   jaleco-exerion
			PRIMARY
				exerion/d_exerion.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/exerion")
	endif()

	if(FBNEO_COMPONENT_JALECO_FCOMBAT)
		fbneo_add_sources(
			TARGET fbneo_component_jaleco
			CORE   jaleco-fcombat
			PRIMARY
				fcombat/d_fcombat.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/fcombat")
	endif()

	if(FBNEO_COMPONENT_JALECO_GINGANIN)
		fbneo_add_sources(
			TARGET fbneo_component_jaleco
			CORE   jaleco-ginganin
			PRIMARY
				ginganin/d_ginganin.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/ginganin")
	endif()

	if(FBNEO_COMPONENT_JALECO_MEGASYS1)
		fbneo_add_sources(
			TARGET fbneo_component_jaleco
			CORE   jaleco-megasys1
			PRIMARY
				megasys1/d_megasys1.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/megasys1")
	endif()

	if(FBNEO_COMPONENT_JALECO_MOMOKO)
		fbneo_add_sources(
			TARGET fbneo_component_jaleco
			CORE   jaleco-momoko
			PRIMARY
				momoko/d_momoko.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/momoko")
	endif()

	if(FBNEO_COMPONENT_JALECO_MS32)
		fbneo_add_sources(
			TARGET fbneo_component_jaleco
			CORE   jaleco-ms32
			PRIMARY
				ms32/d_ms32.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/ms32")
	endif()

	if(FBNEO_COMPONENT_JALECO_PSYCHIC5)
		fbneo_add_sources(
			TARGET fbneo_component_jaleco
			CORE   jaleco-psychic5
			PRIMARY
				psychic5/d_psychic5.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/psychic5")
	endif()

	if(FBNEO_COMPONENT_JALECO_PTURN)
		fbneo_add_sources(
			TARGET fbneo_component_jaleco
			CORE   jaleco-pturn
			PRIMARY
				pturn/d_pturn.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/pturn")
	endif()

	if(FBNEO_COMPONENT_JALECO_SKYFOX)
		fbneo_add_sources(
			TARGET fbneo_component_jaleco
			CORE   jaleco-skyfox
			PRIMARY
				skyfox/d_skyfox.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/skyfox")
	endif()

	if(FBNEO_COMPONENT_JALECO_TETRISP2)
		fbneo_add_sources(
			TARGET fbneo_component_jaleco
			CORE   jaleco-tetrisp2
			PRIMARY
				tetrisp2/d_tetrisp2.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/tetrisp2")
	endif()


	if(FBNEO_COMPONENT_JALECO_DDAYJLC)
		fbneo_add_sources(
			TARGET fbneo_component_jaleco
			CORE   jaleco-ddayjlc
			PRIMARY
				ddayjlc/d_ddayjlc.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/ddayjlc")
	endif()
	target_link_libraries(fbneo PRIVATE fbneo_component_jaleco)
endif()
