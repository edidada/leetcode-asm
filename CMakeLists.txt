cmake_minimum_required(VERSION 3.20)

project(leetcode-asm LANGUAGES C ASM_NASM)

if(WIN32)
    message(FATAL_ERROR
        "This project targets the System V x86-64 ABI used by Linux. "
        "Please build inside WSL, a Linux container, or Linux CI.")
endif()

set(CMAKE_C_STANDARD 11)
set(CMAKE_C_STANDARD_REQUIRED ON)
set(CMAKE_ASM_NASM_OBJECT_FORMAT elf64)
set(CMAKE_ASM_NASM_FLAGS "${CMAKE_ASM_NASM_FLAGS} -Ox -Wall")

# NASM 目标普遍使用绝对寻址的静态数据（重定位 R_X86_64_32S），
# PIE 链接会直接失败，因此在 Linux 上关闭 PIE。
if(CMAKE_SYSTEM_NAME STREQUAL "Linux")
    add_link_options(-no-pie)
endif()

if(NOT CMAKE_BUILD_TYPE AND NOT CMAKE_CONFIGURATION_TYPES)
    set(CMAKE_BUILD_TYPE Release CACHE STRING "Build type" FORCE)
endif()

enable_testing()

add_library(leetcode_test_util INTERFACE)
target_include_directories(leetcode_test_util INTERFACE
    "${CMAKE_CURRENT_SOURCE_DIR}/include"
    "${CMAKE_CURRENT_SOURCE_DIR}/tests")

function(add_leetcode_test dir)
    string(REPLACE "-" "_" target "${dir}")
    add_executable("${target}"
        "problems/${dir}/test.c"
        "problems/${dir}/solution.asm")
    target_link_libraries("${target}" PRIVATE leetcode_test_util)
    # 只给 C 编译器加警告选项，避免把 -Wextra 传给 NASM。
    target_compile_options("${target}" PRIVATE
        "$<$<COMPILE_LANGUAGE:C>:-Wall>"
        "$<$<COMPILE_LANGUAGE:C>:-Wextra>")
    add_test(NAME "${target}" COMMAND "${target}")
endfunction()

# 自动发现 problems/*/solution.asm，新增题目无需修改 CMakeLists.txt。
file(GLOB LEETCODE_PROBLEM_DIRS RELATIVE
    "${CMAKE_CURRENT_SOURCE_DIR}/problems"
    "${CMAKE_CURRENT_SOURCE_DIR}/problems/*")

foreach(problem IN LISTS LEETCODE_PROBLEM_DIRS)
    if(IS_DIRECTORY "${CMAKE_CURRENT_SOURCE_DIR}/problems/${problem}"
       AND EXISTS "${CMAKE_CURRENT_SOURCE_DIR}/problems/${problem}/solution.asm"
       AND EXISTS "${CMAKE_CURRENT_SOURCE_DIR}/problems/${problem}/test.c")
        add_leetcode_test("${problem}")
    endif()
endforeach()
