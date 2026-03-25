include_guard(GLOBAL)

set(FBNEO_DEFAULT_FRONTEND "win32")
set(FBNEO_NEEDS_SDL2 OFF)
set(FBNEO_COMPONENT_CPS2 ON CACHE BOOL "Enable the CPS2 driver example component." FORCE)

list(APPEND FBNEO_PLATFORM_COMPILE_DEFINITIONS
    BUILD_WIN32
    UNICODE
    _UNICODE
    WIN32_LEAN_AND_MEAN
    NOMINMAX
)

list(APPEND FBNEO_PLATFORM_LINK_LIBRARIES
    user32
    gdi32
    comdlg32
    comctl32
    shell32
    winmm
    shlwapi
    advapi32
    setupapi
    ole32
    uuid
    wininet
    dsound
    dinput8
    ddraw
    dxguid
)
