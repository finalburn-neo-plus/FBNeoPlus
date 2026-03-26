fbneo_require_cpus(m6502 nec tms34)
fbneo_components(
	COMPONENTS gottlieb
	DEFAULT_ON
	DESCRIPTION "Enable the gottlieb driver component."
)

if(FBNEO_COMPONENT_GOTTLIEB)
	fbneo_declare_component(gottlieb
		EXTRA_INCLUDES
			"${FBNEO_SOURCE_ROOT}/burn/drv/sega"
			"${FBNEO_SOURCE_ROOT}/burn/drv/dataeast"
			"${FBNEO_SOURCE_ROOT}/burn/drv/taito"
			"${FBNEO_SOURCE_ROOT}/burn/drv/konami"
			"${FBNEO_SOURCE_ROOT}/burn/drv/irem"
	)

	fbneo_components(
		COMPONENTS
			gottlieb-exterm
			gottlieb-qbert
		DEFAULT_ON
		DESCRIPTION "Enable individual gottlieb machine drivers."
	)

	if(FBNEO_COMPONENT_GOTTLIEB_EXTERM)
		fbneo_add_sources(
			TARGET fbneo_component_gottlieb
			CORE   gottlieb-exterm
			PRIMARY
				exterm/d_exterm.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/exterm")
	endif()


	if(FBNEO_COMPONENT_GOTTLIEB_QBERT)
		fbneo_add_sources(
			TARGET fbneo_component_gottlieb
			CORE   gottlieb-qbert
			PRIMARY
				qbert/d_qbert.cpp
		)
		fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}/qbert")
	endif()
	target_link_libraries(fbneo PRIVATE fbneo_component_gottlieb)
endif()
