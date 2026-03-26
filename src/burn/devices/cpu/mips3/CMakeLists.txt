# MIPS R3000/R4000 CPU core.
fbneo_components(
	COMPONENTS mips3
	DEFAULT_OFF
	DESCRIPTION "MIPS R3000/R4000 CPU core."
)

if(FBNEO_COMPONENT_MIPS3)
	fbneo_declare_subsystem(fbneo_cpu_mips3)
	target_include_directories(fbneo_cpu_mips3 PRIVATE
		"${CMAKE_CURRENT_SOURCE_DIR}"
	)

	fbneo_add_sources(
		TARGET fbneo_cpu_mips3
		CORE cpu-mips3
		PRIMARY
			cop0.cpp
			cop1.cpp
			mips3.cpp
			mips3_dasm.cpp
			mips3_intf.cpp
		INCLUDED
			mips3.h
			mips3_arithm.h
			mips3_bitops.h
			mips3_branch.h
			mips3_common.h
			mips3_intf.h
			mips3_memory.h
			mips3_misc.h
			mips3_rw.h
			mips3_shift.h
			mipsdef.h
	)
endif()
