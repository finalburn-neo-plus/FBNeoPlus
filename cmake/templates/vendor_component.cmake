# ===========================================================================
# FBNeo Vendor Driver Component — Canonical CMakeLists.txt Template
# ===========================================================================
#
# Copy this file to src/burn/drv/<vendor>/CMakeLists.txt and replace every
# occurrence of VENDOR_NAME with the lower-case vendor name (e.g. "taito").
#
# For the simplest case (no cross-vendor includes, no generator):
#
#   fbneo_components(
#     COMPONENTS VENDOR_NAME
#     DEFAULT_ON
#     DESCRIPTION "Enable the VENDOR_NAME driver component."
#   )
#
#   if(FBNEO_COMPONENT_VENDOR_NAME_UPPER)
#     fbneo_declare_component(VENDOR_NAME)
#
#     fbneo_add_sources(
#       TARGET fbneo_component_VENDOR_NAME
#       CORE VENDOR_NAME
#       PRIMARY
#         d_foo.cpp
#         d_bar.cpp
#       INCLUDED
#         # header-only / unity-build files that must not compile standalone:
#         foo_shared.h
#         bar_tables.c
#     )
#
#     fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}")
#     target_link_libraries(fbneo PRIVATE fbneo_component_VENDOR_NAME)
#   endif()
#
# ---------------------------------------------------------------------------
# Extended: cross-vendor includes
# ---------------------------------------------------------------------------
# Some drivers include headers from sibling vendor directories.  Pass those
# directories through EXTRA_INCLUDES so the dependency is explicit:
#
#   fbneo_declare_component(VENDOR_NAME
#     EXTRA_INCLUDES
#       "${FBNEO_SOURCE_ROOT}/burn/drv/sega"
#       "${FBNEO_SOURCE_ROOT}/burn/drv/konami"
#   )
#
# ---------------------------------------------------------------------------
# Extended: code-generator integration
# ---------------------------------------------------------------------------
# If the vendor produces a generated header (e.g. cps2/ctv.h) wire the
# generator with fbneo_add_exe_generator().  See src/burn/drv/capcom/cps2/
# CMakeLists.txt for a live example.
#
# ---------------------------------------------------------------------------
# Naming conventions
# ---------------------------------------------------------------------------
# target:       fbneo_component_<vendor>       (OBJECT library)
# option:       FBNEO_COMPONENT_<VENDOR>       (CMake cache boolean)
# folder:       Components                     (IDE folder grouping)
# source group: Core\<vendor>                  (IDE source group)
# ---------------------------------------------------------------------------
#
# DO NOT add global include_directories() or add_definitions() calls here.
# All configuration must go through target_* APIs scoped to the component
# target so it does not leak into unrelated translation units.
# ===========================================================================

# ----- Replace VENDOR_NAME below with your actual vendor name -----

fbneo_components(
  COMPONENTS VENDOR_NAME
  DEFAULT_ON
  DESCRIPTION "Enable the VENDOR_NAME driver component."
)

if(FBNEO_COMPONENT_VENDOR_NAME_UPPER)
  fbneo_declare_component(VENDOR_NAME)

  fbneo_add_sources(
    TARGET fbneo_component_VENDOR_NAME
    CORE VENDOR_NAME
    PRIMARY
      d_REPLACE_ME.cpp
  )

  fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}")
  target_link_libraries(fbneo PRIVATE fbneo_component_VENDOR_NAME)
endif()
