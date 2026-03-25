# Generate ctv.h by running the ctv_make tool and capturing stdout to the requested path.
if(NOT DEFINED GEN_EXE)
	message(FATAL_ERROR "GEN_EXE is required for ctv_generate.cmake")
endif()

if(NOT DEFINED GEN_OUT)
	message(FATAL_ERROR "GEN_OUT is required for ctv_generate.cmake")
endif()

get_filename_component(_ctv_out_dir "${GEN_OUT}" DIRECTORY)
file(MAKE_DIRECTORY "${_ctv_out_dir}")

execute_process(
	COMMAND "${GEN_EXE}"
	OUTPUT_FILE "${GEN_OUT}"
	RESULT_VARIABLE _ctv_gen_result
)

if(NOT _ctv_gen_result EQUAL 0)
	message(FATAL_ERROR "ctv_make failed with exit code ${_ctv_gen_result}")
endif()
