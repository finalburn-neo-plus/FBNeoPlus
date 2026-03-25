fbneo_declare_subsystem(fbneo_deps)

set(_fbneo_zlib_sources
  libs/zlib/adler32.c
  libs/zlib/compress.c
  libs/zlib/crc32.c
  libs/zlib/deflate.c
  libs/zlib/gzclose.c
  libs/zlib/gzlib.c
  libs/zlib/gzread.c
  libs/zlib/gzwrite.c
  libs/zlib/infback.c
  libs/zlib/inffast.c
  libs/zlib/inflate.c
  libs/zlib/inftrees.c
  libs/zlib/trees.c
  libs/zlib/uncompr.c
  libs/zlib/zutil.c
)

set(_fbneo_lua_sources
  libs/lua/lapi.c
  libs/lua/lauxlib.c
  libs/lua/lbaselib.c
  libs/lua/lcode.c
  libs/lua/ldblib.c
  libs/lua/ldebug.c
  libs/lua/ldo.c
  libs/lua/ldump.c
  libs/lua/lfunc.c
  libs/lua/lgc.c
  libs/lua/linit.c
  libs/lua/liolib.c
  libs/lua/llex.c
  libs/lua/lmathlib.c
  libs/lua/lmem.c
  libs/lua/loadlib.c
  libs/lua/lobject.c
  libs/lua/lopcodes.c
  libs/lua/loslib.c
  libs/lua/lparser.c
  libs/lua/lstate.c
  libs/lua/lstring.c
  libs/lua/lstrlib.c
  libs/lua/ltable.c
  libs/lua/ltablib.c
  libs/lua/ltm.c
  libs/lua/lundump.c
  libs/lua/lvm.c
  libs/lua/lzio.c
  libs/lua/print.c
)

file(GLOB _fbneo_7z_sources "${CMAKE_CURRENT_SOURCE_DIR}/libs/lib7z/*.c")

fbneo_add_sources(
  TARGET fbneo_deps
  CORE deps
  PRIMARY
    kaillera/client/net.cpp
    libs/libspng/spng.c
    ${_fbneo_zlib_sources}
    ${_fbneo_lua_sources}
    ${_fbneo_7z_sources}
)
