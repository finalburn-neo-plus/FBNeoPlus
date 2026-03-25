include_guard(GLOBAL)

include(TestBigEndian)

test_big_endian(FBNEO_BIG_ENDIAN)

function(fbneo_apply_common_compiler_settings target)
    if(FBNEO_BIG_ENDIAN)
        target_compile_definitions(${target} PRIVATE FBNEO_BIG_ENDIAN=1)
    else()
        target_compile_definitions(${target} PRIVATE LSB_FIRST=1)
    endif()

    if(FBNEO_PLATFORM_COMPILE_DEFINITIONS)
        target_compile_definitions(${target} PRIVATE ${FBNEO_PLATFORM_COMPILE_DEFINITIONS})
    endif()

    if(MSVC)
        target_compile_options(${target} PRIVATE /W3 /MP /O2 /Oi)
    else()
        target_compile_options(${target} PRIVATE -O3 -fomit-frame-pointer)

        if(CMAKE_C_COMPILER_ID MATCHES "GNU|Clang")
            target_compile_options(${target} PRIVATE -Wall -Wextra -Wno-write-strings)
        endif()
    endif()

    if(FBNEO_PLATFORM_COMPILE_OPTIONS)
        target_compile_options(${target} PRIVATE ${FBNEO_PLATFORM_COMPILE_OPTIONS})
    endif()

    if(FBNEO_PLATFORM_LINK_OPTIONS)
        target_link_options(${target} PRIVATE ${FBNEO_PLATFORM_LINK_OPTIONS})
    endif()

    # Debug to enable FBNEO_DEBUG define
    if(CMAKE_BUILD_TYPE STREQUAL "Debug")
        target_compile_definitions(${target} PRIVATE FBNEO_DEBUG)
    endif()
    target_compile_definitions(${target} PRIVATE FASTCALL)
endfunction()
