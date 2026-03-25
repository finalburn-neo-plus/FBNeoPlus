include_guard(GLOBAL)

include(CMakeParseArguments)

function(fbneo_components)
    set(options DEFAULT_ON)
    set(oneValueArgs DESCRIPTION)
    set(multiValueArgs COMPONENTS)

    cmake_parse_arguments(FBC "${options}" "${oneValueArgs}" "${multiValueArgs}" ${ARGN})

    if(NOT FBC_COMPONENTS)
        set(FBC_COMPONENTS ${FBC_UNPARSED_ARGUMENTS})
    endif()

    if(NOT FBC_COMPONENTS)
        message(FATAL_ERROR "fbneo_components requires at least one component name.")
    endif()

    if(FBC_DEFAULT_ON)
        set(_fbneo_component_default ON)
    else()
        set(_fbneo_component_default OFF)
    endif()

    foreach(_fbneo_component IN LISTS FBC_COMPONENTS)
        string(TOUPPER "${_fbneo_component}" _fbneo_component_upper)
        set(_fbneo_option_name "FBNEO_COMPONENT_${_fbneo_component_upper}")

        if(NOT DEFINED ${_fbneo_option_name})
            if(FBC_DESCRIPTION)
                set(_fbneo_description "${FBC_DESCRIPTION}")
            else()
                set(_fbneo_description "Enable the ${_fbneo_component} FBNeo component.")
            endif()

            option(${_fbneo_option_name} "${_fbneo_description}" ${_fbneo_component_default})
        endif()

        set_property(GLOBAL APPEND PROPERTY FBNEO_REGISTERED_COMPONENTS "${_fbneo_component}")
    endforeach()
endfunction()

function(_fbneo_resolve_component_paths out_var)
    set(_fbneo_resolved_paths)

    foreach(_fbneo_path IN LISTS ARGN)
        if(IS_ABSOLUTE "${_fbneo_path}")
            list(APPEND _fbneo_resolved_paths "${_fbneo_path}")
        else()
            cmake_path(ABSOLUTE_PATH _fbneo_path BASE_DIRECTORY "${CMAKE_CURRENT_SOURCE_DIR}" NORMALIZE OUTPUT_VARIABLE _fbneo_abs_path)
            list(APPEND _fbneo_resolved_paths "${_fbneo_abs_path}")
        endif()
    endforeach()

    set(${out_var} "${_fbneo_resolved_paths}" PARENT_SCOPE)
endfunction()

function(_fbneo_include_component_overlay)
    get_property(_fbneo_overlay_loaded DIRECTORY PROPERTY FBNEO_OS_OVERLAY_LOADED)

    if(_fbneo_overlay_loaded)
        return()
    endif()

    set(_fbneo_overlay "${CMAKE_CURRENT_SOURCE_DIR}/cmake/os-${FBNEO_OS}.cmake")

    if(EXISTS "${_fbneo_overlay}")
        include("${_fbneo_overlay}")
    endif()

    set_property(DIRECTORY PROPERTY FBNEO_OS_OVERLAY_LOADED TRUE)
endfunction()

function(fbneo_add_sources)
    set(oneValueArgs TARGET CORE)
    set(multiValueArgs PRIMARY INCLUDED)

    cmake_parse_arguments(FBAS "" "${oneValueArgs}" "${multiValueArgs}" ${ARGN})

    if(NOT FBAS_TARGET)
        set(FBAS_TARGET fbneo)
    endif()

    if(NOT TARGET "${FBAS_TARGET}")
        message(FATAL_ERROR "fbneo_add_sources requires an existing target. Missing target: ${FBAS_TARGET}")
    endif()

    if(NOT FBAS_CORE)
        message(FATAL_ERROR "fbneo_add_sources requires CORE to be specified.")
    endif()

    _fbneo_include_component_overlay()
    _fbneo_resolve_component_paths(_fbneo_primary_sources ${FBAS_PRIMARY})
    _fbneo_resolve_component_paths(_fbneo_included_sources ${FBAS_INCLUDED})

    if(_fbneo_primary_sources)
        target_sources(${FBAS_TARGET} PRIVATE ${_fbneo_primary_sources})
        set_property(GLOBAL PROPERTY FBNEO_HAS_PRIMARY_SOURCES TRUE)
    endif()

    if(_fbneo_included_sources)
        set_source_files_properties(${_fbneo_included_sources} PROPERTIES HEADER_FILE_ONLY TRUE)
        target_sources(${FBAS_TARGET} PRIVATE ${_fbneo_included_sources})
    endif()

    set(_fbneo_group_name "Core\\${FBAS_CORE}")
    source_group("${_fbneo_group_name}" FILES ${_fbneo_primary_sources} ${_fbneo_included_sources})
endfunction()

# Register a driver source file so it can be included in the aggregated driverlist during
# top-level generation. Components should call this for each d_*.cpp that implements a
# BurnDriver structure for that component.
function(fbneo_register_driver_source drv)
	if(NOT drv)
		message(FATAL_ERROR "fbneo_register_driver_source requires a driver source path")
	endif()
	# Resolve to absolute path relative to the current source dir if needed
	if(IS_ABSOLUTE "${drv}")
		set(_drv_abs "${drv}")
	else()
		cmake_path(ABSOLUTE_PATH _drv_abs BASE_DIRECTORY "${CMAKE_CURRENT_SOURCE_DIR}" NORMALIZE OUTPUT_VARIABLE _drv_abs)
	endif()
	get_property(_fbneo_registered_driver_srcs GLOBAL PROPERTY FBNEO_REGISTERED_DRIVER_SRCS)
	list(FIND _fbneo_registered_driver_srcs "${_drv_abs}" _fbneo_driver_index)
	if(_fbneo_driver_index EQUAL -1)
		set_property(GLOBAL APPEND PROPERTY FBNEO_REGISTERED_DRIVER_SRCS "${_drv_abs}")
	endif()
endfunction()
