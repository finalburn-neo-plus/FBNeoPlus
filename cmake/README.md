# FBNeo CMake Architecture

This document describes the CMake build system, available helper macros, and how to add or extend a driver vendor component.

---

## Directory Layout

```
CMakeLists.txt                    Root entry point
cmake/
  common/
    bootstrap.cmake               Minimal project bootstrap
    compiler.cmake                Compiler flags and standards
    helpers_common.cmake          Shared helper macros (see below)
    platform_detect.cmake         OS/CPU detection
  os-windows.cmake                Windows-specific defaults
  os-linux.cmake                  Linux-specific defaults
  os-darwin.cmake                 macOS-specific defaults
  templates/
    vendor_component.cmake        Canonical template for new vendor CMakeLists
src/
  burn/
    CMakeLists.txt                Core burn library
    drv/
      CMakeLists.txt              Discovers all vendor subdirs
      <vendor>/
        CMakeLists.txt            Per-vendor component (see pattern below)
  burner/
    win32/CMakeLists.txt          Win32 frontend
  cpu/CMakeLists.txt              CPU core OBJECT libraries
```

---

## Key Helper Macros

All helpers are defined in `cmake/common/helpers_common.cmake`.

### `fbneo_declare_component(<name> [EXTRA_INCLUDES dir1 dir2 ...])`

Creates a standard OBJECT library for a vendor driver component:
- Target name: `fbneo_component_<lower-name>`
- IDE folder: `Components`
- Include dirs: `${FBNEO_PUBLIC_INCLUDE_DIRS}` + `CMAKE_CURRENT_SOURCE_DIR` + any `EXTRA_INCLUDES`
- Compiler settings: `fbneo_apply_common_compiler_settings` applied

**Usage — simple vendor:**
```cmake
fbneo_declare_component(atari)
```

**Usage — vendor with cross-vendor header deps:**
```cmake
fbneo_declare_component(pre90s
  EXTRA_INCLUDES
    "${FBNEO_SOURCE_ROOT}/burn/drv/sega"
    "${FBNEO_SOURCE_ROOT}/burn/drv/dataeast"
)
```

### `fbneo_add_sources(TARGET <t> CORE <name> PRIMARY ... [INCLUDED ...])`

Adds source files to an existing OBJECT target.  
`PRIMARY` files are compiled; `INCLUDED` files are marked header-only and grouped in the IDE.

### `fbneo_register_driver_dir(<dir>)`

Registers a directory for driverlist.h generation.  
Prefer this over registering individual files when a directory contains multiple `d_*.cpp` files.

### `fbneo_declare_subsystem(<name>)`

Same as `fbneo_declare_component` but places the target in the `Subsystems` IDE folder.  
Use for core subsystems (CPU, sound, burn core) rather than driver vendor components.

### `fbneo_add_exe_generator(NAME EXE OUTPUT [DEPENDS ...])`

Builds a small generator tool at build time and captures its stdout into a header.  
Used by the CPS2 `ctv.h` and M68K opcode generators.

---

## Adding a New Vendor Component

1. Create `src/burn/drv/<vendor>/CMakeLists.txt` using the canonical template in `cmake/templates/vendor_component.cmake`.

2. Minimal file:
   ```cmake
   fbneo_components(
     COMPONENTS <vendor>
     DEFAULT_ON
     DESCRIPTION "Enable the <vendor> driver component."
   )

   if(FBNEO_COMPONENT_<VENDOR>)
     fbneo_declare_component(<vendor>)

     fbneo_add_sources(
       TARGET fbneo_component_<vendor>
       CORE   <vendor>
       PRIMARY
         d_<game1>.cpp
         d_<game2>.cpp
     )

     fbneo_register_driver_dir("${CMAKE_CURRENT_SOURCE_DIR}")
     target_link_libraries(fbneo PRIVATE fbneo_component_<vendor>)
   endif()
   ```

3. Add `add_subdirectory(${CMAKE_CURRENT_SOURCE_DIR}/<vendor>)` in `src/burn/drv/CMakeLists.txt`.

4. Run `cmake -B build` and check for configure errors, then `cmake --build build`.

---

## State Saving Note

Any new global/static variable that affects emulation state **must** be registered in `DrvScan` for Savestate and Netplay compatibility.  See `src/burn/drv/` driver examples for the `DrvScan` pattern.

---

## Build Commands

```sh
# Configure (Ninja, Debug)
cmake -G Ninja -B build -DCMAKE_BUILD_TYPE=Debug -DCMAKE_EXPORT_COMPILE_COMMANDS=ON

# Build
cmake --build build

# Run
./build/fbneo.exe
```
