include_guard(GLOBAL)

if(WIN32)
  set(FBNEO_OS windows)
elseif(APPLE)
  set(FBNEO_OS macos)
elseif(UNIX)
  set(FBNEO_OS linux)
else()
  message(FATAL_ERROR "Unsupported host platform for FBNeo.")
endif()

include("${CMAKE_CURRENT_LIST_DIR}/../${FBNEO_OS}/defaults.cmake")
include("${CMAKE_CURRENT_LIST_DIR}/../${FBNEO_OS}/compilerconfig.cmake")
