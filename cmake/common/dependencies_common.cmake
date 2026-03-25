include_guard(GLOBAL)

if(FBNEO_NEEDS_SDL2)
  find_package(SDL2 QUIET CONFIG)

  if(NOT TARGET SDL2::SDL2 AND NOT TARGET SDL2::SDL2-static)
    find_package(SDL2 QUIET)
  endif()
endif()

find_package(ZLIB QUIET)
find_package(PNG QUIET)

function(fbneo_link_common_dependencies target)
  if(TARGET SDL2::SDL2)
    target_link_libraries(${target} PRIVATE SDL2::SDL2)
  elseif(TARGET SDL2::SDL2-static)
    target_link_libraries(${target} PRIVATE SDL2::SDL2-static)
  elseif(SDL2_LIBRARIES)
    target_include_directories(${target} PRIVATE ${SDL2_INCLUDE_DIRS})
    target_link_libraries(${target} PRIVATE ${SDL2_LIBRARIES})
  endif()

  if(TARGET ZLIB::ZLIB)
    target_link_libraries(${target} PRIVATE ZLIB::ZLIB)
  endif()

  if(TARGET PNG::PNG)
    target_link_libraries(${target} PRIVATE PNG::PNG)
  endif()

  if(FBNEO_PLATFORM_LINK_LIBRARIES)
    target_link_libraries(${target} PRIVATE ${FBNEO_PLATFORM_LINK_LIBRARIES})
  endif()
endfunction()
