fbneo_components(
  COMPONENTS channelf
  DEFAULT_ON
  DESCRIPTION "Enable the channelf driver component."
)

if(FBNEO_COMPONENT_CHANNELF)
  add_library(fbneo_component_channelf OBJECT)
  set_target_properties(fbneo_component_channelf PROPERTIES FOLDER "Components")
  target_include_directories(fbneo_component_channelf PRIVATE ${FBNEO_PUBLIC_INCLUDE_DIRS} "${CMAKE_CURRENT_SOURCE_DIR}" "${FBNEO_SOURCE_ROOT}/cpu/f8")
  fbneo_apply_common_compiler_settings(fbneo_component_channelf)

  fbneo_add_sources(
    TARGET fbneo_component_channelf
    CORE channelf
    PRIMARY
      d_channelf.cpp
  )

  # Register this directory so driverlist.h generation discovers all d_*.cpp files.
  fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}")

  target_link_libraries(fbneo PRIVATE fbneo_component_channelf)
endif()
