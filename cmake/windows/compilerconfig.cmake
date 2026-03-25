include_guard(GLOBAL)

if(MSVC)
  list(APPEND FBNEO_PLATFORM_COMPILE_OPTIONS /utf-8)
endif()
