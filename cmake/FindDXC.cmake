find_file(DXCOMPILER_LIBRARY
    NAMES libdxcompiler.so
    PATHS "${CMAKE_SOURCE_DIR}/lib/linux64/dxc/lib"
    NO_CACHE
    NO_DEFAULT_PATH
    REQUIRED
)

mark_as_advanced(DXCOMPILER_LIBRARY)

add_library(dxc_dxcompiler SHARED IMPORTED GLOBAL)
add_library(dxc::dxcompiler ALIAS dxc_dxcompiler)

#if(OS_WINDOWS)
#    set_target_properties(dxc_dxcompiler PROPERTIES IMPORTED_IMPLIB "${DXCOMPILER_LIBRARY}")
#elseif(OS_LINUX OR OS_MACOS)
    set_target_properties(dxc_dxcompiler PROPERTIES
        IMPORTED_LOCATION "${DXCOMPILER_LIBRARY}"
        #IMPORTED_NO_SONAME TRUE
    )
#endif()

set_target_properties(dxc_dxcompiler PROPERTIES INTERFACE_INCLUDE_DIRECTORIES "${CMAKE_SOURCE_DIR}/lib/linux64/dxc/include")

find_file(DXIL_LIBRARY
    NAMES libdxil.so
    PATHS "${CMAKE_SOURCE_DIR}/lib/linux64/dxc/lib"
    NO_CACHE
    NO_DEFAULT_PATH
    REQUIRED
)

mark_as_advanced(DXIL_LIBRARY)

add_library(dxc_dxil SHARED IMPORTED GLOBAL)
add_library(dxc::dxil ALIAS dxc_dxil)

#if(OS_WINDOWS)
#    set_target_properties(dxc_dxil PROPERTIES IMPORTED_IMPLIB "${DXCOMPILER_LIBRARY}")
#elseif(OS_LINUX OR OS_MACOS)
    set_target_properties(dxc_dxil PROPERTIES
        IMPORTED_LOCATION "${DXIL_LIBRARY}"
        #IMPORTED_NO_SONAME TRUE
    )
#endif()