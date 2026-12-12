# cmake/GasSamples.cmake —— 自动发现 gas/<题号-slug>/ 下的 GAS 题解。
#
# 每个目录需要同时具备 solution.s 与 test.c，才会生成一个可执行目标
# 和对应的 CTest 用例。新增题目不需要改任何 CMake 文件。
#
# 用法（在 gas/CMakeLists.txt 中）：
#   include("${CMAKE_CURRENT_SOURCE_DIR}/../cmake/GasSamples.cmake")
#   gas_add_samples("${CMAKE_CURRENT_SOURCE_DIR}")

function(gas_add_samples root)
    file(GLOB entries RELATIVE "${root}" "${root}/*")

    set(sample_count 0)
    foreach(entry IN LISTS entries)
        if(NOT IS_DIRECTORY "${root}/${entry}")
            continue()
        endif()
        if(NOT EXISTS "${root}/${entry}/solution.s")
            continue()
        endif()
        if(NOT EXISTS "${root}/${entry}/test.c")
            message(WARNING "gas/${entry}: 缺少 test.c，跳过")
            continue()
        endif()

        string(REPLACE "-" "_" target "gas_${entry}")

        add_executable("${target}"
            "${root}/${entry}/solution.s"
            "${root}/${entry}/test.c")
        target_link_libraries("${target}" PRIVATE gas_test_util)
        # 只给 C 编译器加警告选项，避免把 -Wextra 传给汇编器。
        target_compile_options("${target}" PRIVATE
            "$<$<COMPILE_LANGUAGE:C>:-Wall>"
            "$<$<COMPILE_LANGUAGE:C>:-Wextra>")

        add_test(NAME "${target}" COMMAND "${target}")
        math(EXPR sample_count "${sample_count} + 1")
    endforeach()

    message(STATUS "GAS samples: ${sample_count}")
endfunction()