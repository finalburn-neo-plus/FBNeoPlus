fbneo_components(
  COMPONENTS sms
  DEFAULT_ON
  DESCRIPTION "Enable the sms driver component."
)

if(FBNEO_COMPONENT_SMS)
  add_library(fbneo_component_sms OBJECT)
  set_target_properties(fbneo_component_sms PROPERTIES FOLDER "Components")
  target_include_directories(fbneo_component_sms PRIVATE ${FBNEO_PUBLIC_INCLUDE_DIRS} "${CMAKE_CURRENT_SOURCE_DIR}")
  fbneo_apply_common_compiler_settings(fbneo_component_sms)

  fbneo_add_sources(
    TARGET fbneo_component_sms
    CORE sms
    PRIMARY
      sms.cpp
      smsfmintf.cpp
      smspio.cpp
      smsrender.cpp
      smssound.cpp
      smssystem.cpp
      smstms.cpp
      smsvdp.cpp
      d_sms.cpp
    INCLUDED
      sms.h
      smsfmintf.h
      smshvc.h
      smspio.h
      smsrender.h
      smsshared.h
      smssound.h
      smssystem.h
      smstms.h
      smsvdp.h
  )

  # Register this directory so driverlist.h generation discovers all d_*.cpp files.
  fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}")

  target_link_libraries(fbneo PRIVATE fbneo_component_sms)
endif()
