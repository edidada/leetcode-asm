# gas/CMakeLists.txt —— GAS（AT&T 语法）题解的独立构建入口。
#
# 与仓库顶层的 CMakeLists.txt（NASM 主线）完全隔离：
#   cmake -S gas -B build-gas
#   cmake --build build-gas --parallel
#   ctest --test-dir build-gas --output-on-failure
#
# 每道题自动发现为一个可执行目标：gas/<题号-slug>/{solution.s,test.c}
cmake_minimum_required(VERSION 3.20)

project(leetcode-gas LANGUAGES C ASM)

if(WIN32)
    message(FATAL_ERROR
        "This project targets the System V x86-64 ABI used by Linux. "
        "Please build inside WSL, a Linux container, or Linux CI.")
endif()

set(CMAKE_C_STANDARD 11)
set(CMAKE_C_STANDARD_REQUIRED ON)

if(NOT CMAKE_BUILD_TYPE AND NOT CMAKE_CONFIGURATION_TYPES)
    set(CMAKE_BUILD_TYPE Release CACHE STRING "Build type" FORCE)
endif()

enable_testing()

include("${CMAKE_CURRENT_SOURCE_DIR}/../cmake/GasSamples.cmake")

add_library(gas_test_util INTERFACE)
target_include_directories(gas_test_util INTERFACE
    "${CMAKE_CURRENT_SOURCE_DIR}/../include"
    "${CMAKE_CURRENT_SOURCE_DIR}/../tests")

gas_add_samples("${CMAKE_CURRENT_SOURCE_DIR}")