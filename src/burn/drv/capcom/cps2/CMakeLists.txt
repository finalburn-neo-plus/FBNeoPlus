fbneo_components(
	COMPONENTS cps2
	DESCRIPTION "Enable the CPS2 driver example component."
)

if(FBNEO_COMPONENT_CPS2)
	set(_fbneo_ctv_header "${FBNEO_GENERATED_DIR}/ctv.h")

	add_executable(fbneo-ctvmake EXCLUDE_FROM_ALL "${CMAKE_CURRENT_SOURCE_DIR}/../ctv_make.cpp")
	set_target_properties(fbneo-ctvmake PROPERTIES FOLDER "Tools")
	target_include_directories(fbneo-ctvmake PRIVATE ${FBNEO_PUBLIC_INCLUDE_DIRS})
	fbneo_apply_common_compiler_settings(fbneo-ctvmake)

	add_custom_command(
		OUTPUT "${_fbneo_ctv_header}"
		COMMAND ${CMAKE_COMMAND} -E make_directory "${FBNEO_GENERATED_DIR}"
		COMMAND ${CMAKE_COMMAND} -DGEN_EXE=$<TARGET_FILE:fbneo-ctvmake> -DGEN_OUT=${_fbneo_ctv_header} -P "${CMAKE_CURRENT_SOURCE_DIR}/ctv_generate.cmake"
		DEPENDS
			fbneo-ctvmake
			"${CMAKE_CURRENT_SOURCE_DIR}/../ctv_make.cpp"
			"${CMAKE_CURRENT_SOURCE_DIR}/../ctv_do.h"
			"${CMAKE_CURRENT_SOURCE_DIR}/ctv_generate.cmake"
		COMMENT "Generating CPS tile variant header"
		VERBATIM
	)

	add_custom_target(fbneo_generate_ctv
		DEPENDS "${_fbneo_ctv_header}"
	)

	add_library(fbneo_component_cps2 STATIC)
	set_target_properties(fbneo_component_cps2 PROPERTIES FOLDER "Components")
	target_include_directories(fbneo_component_cps2 PRIVATE ${FBNEO_PUBLIC_INCLUDE_DIRS} "${CMAKE_CURRENT_SOURCE_DIR}/..")
	fbneo_apply_common_compiler_settings(fbneo_component_cps2)

	fbneo_add_sources(
		TARGET fbneo_component_cps2
		CORE cps2
		PRIMARY
			../cps.cpp
			../cps_config.cpp
			../cps_draw.cpp
			../cps_mem.cpp
			../cps_obj.cpp
			../cps_pal.cpp
			../cps_rw.cpp
			../cps_run.cpp
			../cpsr.cpp
			../cpsrd.cpp
			../cpst.cpp
			../cps2_crpt.cpp
			../cps_scr.cpp
			../ctv.cpp
			../d_cps2.cpp
			../ps.cpp
			../ps_z.cpp
			../ps_m.cpp
			../qs.cpp
			../qs_c.cpp
			../qs_z.cpp
		INCLUDED
			../cps.h
			"${_fbneo_ctv_header}"
	)

	# Register driver source(s) for this component so the top-level driverlist generation
	# can collect them into the aggregated driverlist.h
	fbneo_register_driver_source("${CMAKE_CURRENT_SOURCE_DIR}/../d_cps2.cpp")

	add_dependencies(fbneo_component_cps2 fbneo_generate_ctv)
	add_dependencies(fbneo fbneo_generate_ctv)
	target_link_libraries(fbneo PRIVATE fbneo_component_cps2)
endif()
