fbneo_require_cpus(m68k sh4 z80)
fbneo_components(
	COMPONENTS cave
	DEFAULT_ON
	DESCRIPTION "Enable the cave driver component."
)

if(FBNEO_COMPONENT_CAVE)
	fbneo_declare_component(cave)

	# Shared hardware support code – compiled for every cave machine.
	fbneo_add_sources(
		TARGET fbneo_component_cave
		CORE   cave-shared
		PRIMARY
			cave.cpp
			cave_palette.cpp
			cave_sprite.cpp
			cave_tile.cpp
	)

	fbneo_components(
		COMPONENTS
			cave-cv1k
			cave-dodonpachi
			cave-donpachi
			cave-esprade
			cave-feversos
			cave-gaia
			cave-guwange
			cave-hotdogst
			cave-korokoro
			cave-mazinger
			cave-metmqstr
			cave-pwrinst2
			cave-sailormn
			cave-tjumpman
			cave-uopoko
		DEFAULT_ON
		DESCRIPTION "Enable individual cave machine drivers."
	)

	if(FBNEO_COMPONENT_CAVE_CV1K)
		fbneo_add_sources(
			TARGET fbneo_component_cave
			CORE   cave-cv1k
			PRIMARY
				cv1k/d_cv1k.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/cv1k")
	endif()

	if(FBNEO_COMPONENT_CAVE_DODONPACHI)
		fbneo_add_sources(
			TARGET fbneo_component_cave
			CORE   cave-dodonpachi
			PRIMARY
				dodonpachi/d_dodonpachi.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/dodonpachi")
	endif()

	if(FBNEO_COMPONENT_CAVE_DONPACHI)
		fbneo_add_sources(
			TARGET fbneo_component_cave
			CORE   cave-donpachi
			PRIMARY
				donpachi/d_donpachi.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/donpachi")
	endif()

	if(FBNEO_COMPONENT_CAVE_ESPRADE)
		fbneo_add_sources(
			TARGET fbneo_component_cave
			CORE   cave-esprade
			PRIMARY
				esprade/d_esprade.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/esprade")
	endif()

	if(FBNEO_COMPONENT_CAVE_FEVERSOS)
		fbneo_add_sources(
			TARGET fbneo_component_cave
			CORE   cave-feversos
			PRIMARY
				feversos/d_feversos.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/feversos")
	endif()

	if(FBNEO_COMPONENT_CAVE_GAIA)
		fbneo_add_sources(
			TARGET fbneo_component_cave
			CORE   cave-gaia
			PRIMARY
				gaia/d_gaia.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/gaia")
	endif()

	if(FBNEO_COMPONENT_CAVE_GUWANGE)
		fbneo_add_sources(
			TARGET fbneo_component_cave
			CORE   cave-guwange
			PRIMARY
				guwange/d_guwange.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/guwange")
	endif()

	if(FBNEO_COMPONENT_CAVE_HOTDOGST)
		fbneo_add_sources(
			TARGET fbneo_component_cave
			CORE   cave-hotdogst
			PRIMARY
				hotdogst/d_hotdogst.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/hotdogst")
	endif()

	if(FBNEO_COMPONENT_CAVE_KOROKORO)
		fbneo_add_sources(
			TARGET fbneo_component_cave
			CORE   cave-korokoro
			PRIMARY
				korokoro/d_korokoro.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/korokoro")
	endif()

	if(FBNEO_COMPONENT_CAVE_MAZINGER)
		fbneo_add_sources(
			TARGET fbneo_component_cave
			CORE   cave-mazinger
			PRIMARY
				mazinger/d_mazinger.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/mazinger")
	endif()

	if(FBNEO_COMPONENT_CAVE_METMQSTR)
		fbneo_add_sources(
			TARGET fbneo_component_cave
			CORE   cave-metmqstr
			PRIMARY
				metmqstr/d_metmqstr.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/metmqstr")
	endif()

	if(FBNEO_COMPONENT_CAVE_PWRINST2)
		fbneo_add_sources(
			TARGET fbneo_component_cave
			CORE   cave-pwrinst2
			PRIMARY
				pwrinst2/d_pwrinst2.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/pwrinst2")
	endif()

	if(FBNEO_COMPONENT_CAVE_SAILORMN)
		fbneo_add_sources(
			TARGET fbneo_component_cave
			CORE   cave-sailormn
			PRIMARY
				sailormn/d_sailormn.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/sailormn")
	endif()

	if(FBNEO_COMPONENT_CAVE_TJUMPMAN)
		fbneo_add_sources(
			TARGET fbneo_component_cave
			CORE   cave-tjumpman
			PRIMARY
				tjumpman/d_tjumpman.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/tjumpman")
	endif()

	if(FBNEO_COMPONENT_CAVE_UOPOKO)
		fbneo_add_sources(
			TARGET fbneo_component_cave
			CORE   cave-uopoko
			PRIMARY
				uopoko/d_uopoko.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/uopoko")
	endif()

	target_link_libraries(fbneo PRIVATE fbneo_component_cave)
endif()
