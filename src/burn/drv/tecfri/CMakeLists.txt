fbneo_require_cpus(z80)
fbneo_components(
	COMPONENTS tecfri
	DEFAULT_ON
	DESCRIPTION "Enable the tecfri driver component."
)

if(FBNEO_COMPONENT_TECFRI)
	fbneo_declare_component(tecfri
		EXTRA_INCLUDES
			"${FBNEO_SOURCE_ROOT}/burn/drv/sega"
			"${FBNEO_SOURCE_ROOT}/burn/drv/dataeast"
			"${FBNEO_SOURCE_ROOT}/burn/drv/taito"
			"${FBNEO_SOURCE_ROOT}/burn/drv/konami"
			"${FBNEO_SOURCE_ROOT}/burn/drv/irem"
	)

	fbneo_components(
		COMPONENTS
			tecfri-ambush
			tecfri-holeland
			tecfri-sauro
			tecfri-speedbal
		DEFAULT_ON
		DESCRIPTION "Enable individual tecfri machine drivers."
	)

	if(FBNEO_COMPONENT_TECFRI_AMBUSH)
		fbneo_add_sources(
			TARGET fbneo_component_tecfri
			CORE   tecfri-ambush
			PRIMARY
				ambush/d_ambush.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/ambush")
	endif()

	if(FBNEO_COMPONENT_TECFRI_HOLELAND)
		fbneo_add_sources(
			TARGET fbneo_component_tecfri
			CORE   tecfri-holeland
			PRIMARY
				holeland/d_holeland.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/holeland")
	endif()

	if(FBNEO_COMPONENT_TECFRI_SAURO)
		fbneo_add_sources(
			TARGET fbneo_component_tecfri
			CORE   tecfri-sauro
			PRIMARY
				sauro/d_sauro.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/sauro")
	endif()

	if(FBNEO_COMPONENT_TECFRI_SPEEDBAL)
		fbneo_add_sources(
			TARGET fbneo_component_tecfri
			CORE   tecfri-speedbal
			PRIMARY
				speedbal/d_speedbal.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/speedbal")
	endif()

	target_link_libraries(fbneo PRIVATE fbneo_component_tecfri)
endif()
