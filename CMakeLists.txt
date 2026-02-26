cmake_minimum_required(VERSION 3.25)

project(ShaderCompile CXX)

list(APPEND CMAKE_MODULE_PATH "${CMAKE_SOURCE_DIR}/cmake")

option(RE2_BUILD_TESTING "" OFF)

add_subdirectory(shared/re2)
add_subdirectory(shared/gsl)

add_subdirectory(shared/DirectXShaderCompiler/external/DirectX-Headers)

set(CMAKE_CXX_STANDARD 23)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

#set(CMAKE_FIND_DEBUG_MODE TRUE)
find_package(DXC)
#set(CMAKE_FIND_DEBUG_MODE FALSE)

add_executable(ShaderCompile)

target_link_libraries(ShaderCompile
    PRIVATE
    re2::re2
    Microsoft.GSL::GSL
    Microsoft::DirectX-Headers
    Microsoft::DirectX-Guids
    dxc::dxcompiler
)

target_include_directories(ShaderCompile
    PRIVATE
    ShaderCompile/include
    ShaderCompile/include/stubs
    shared/gsl/include
    shared/DirectXShaderCompiler/include
)

#set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} /Zc:__cplusplus")
set_property(TARGET ShaderCompile PROPERTY MSVC_RUNTIME_LIBRARY "MultiThreaded$<$<CONFIG:Debug>:Debug>")
set_property(TARGET re2 PROPERTY MSVC_RUNTIME_LIBRARY "MultiThreaded$<$<CONFIG:Debug>:Debug>")

target_compile_definitions(ShaderCompile PRIVATE _ITERATOR_DEBUG_LEVEL=0)
target_compile_definitions(re2 PRIVATE _ITERATOR_DEBUG_LEVEL=0)

target_sources(ShaderCompile
    PRIVATE
    ShaderCompile/basetypes.h
    ShaderCompile/cfgprocessor.cpp ShaderCompile/cfgprocessor.h
    ShaderCompile/cmdsink.h
    ShaderCompile/d3dcomp.cpp
    ShaderCompile/d3dcompiler.h
    ShaderCompile/d3dxfxc.cpp ShaderCompile/d3dxfxc.h
    ShaderCompile/LZMA.hpp
    ShaderCompile/movingaverage.hpp
    ShaderCompile/shader_vcs_version.h
    ShaderCompile/ShaderCompile.cpp
    ShaderCompile/shaderparser.cpp ShaderCompile/shaderparser.h
    ShaderCompile/strmanip.hpp
    ShaderCompile/termcolors.hpp
    ShaderCompile/utlbuffer.cpp
    ShaderCompile/utlbuffer.h
    ShaderCompile/utlintrusivelist.h
    ShaderCompile/utlmemory.h
    ShaderCompile/utlnodehash.h
)

configure_file(${DXCOMPILER_LIBRARY} ${CMAKE_BINARY_DIR} COPYONLY)
configure_file(${DXIL_LIBRARY} ${CMAKE_BINARY_DIR} COPYONLY)
