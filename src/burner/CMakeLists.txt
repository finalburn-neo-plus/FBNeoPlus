if(FBNEO_OS STREQUAL "windows")
  add_subdirectory("${CMAKE_CURRENT_SOURCE_DIR}/win32" "${CMAKE_CURRENT_BINARY_DIR}/win32")
endif()
