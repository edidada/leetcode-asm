# LeetCode 1409. Queries on a Permutation With Key
# int *processQueries(int *queries, int queriesSize, int m, int *returnSize)
# 用数组模拟排列 1..m。对每个查询，线性查找其位置并记录，
# 然后把该元素移到数组最前面。
#
# System V AMD64 ABI:
#   rdi = queries, esi = queriesSize, edx = m, rcx = returnSize

    .text
    .globl  processQueries
    .type   processQueries, @function
processQueries:
    movq    %rcx, %r10              # returnSize
    leaq    permutation_list(%rip), %r8
    leaq    permutation_result(%rip), %r9

    # 初始化 1..m
    xorl    %ecx, %ecx
    movl    $1, %eax
.Lpq_init:
    cmpl    %edx, %ecx
    jge     .Lpq_init_done
    movl    %eax, (%r8,%rcx,4)
    incl    %eax
    incl    %ecx
    jmp     .Lpq_init

.Lpq_init_done:
    xorl    %ecx, %ecx              # 查询下标
.Lpq_qloop:
    cmpl    %esi, %ecx
    jge     .Lpq_done
    movl    (%rdi,%rcx,4), %r11d

    xorl    %eax, %eax              # 查找位置
.Lpq_find:
    cmpl    %r11d, (%r8,%rax,4)
    je      .Lpq_found
    incl    %eax
    jmp     .Lpq_find

.Lpq_found:
    movl    %eax, (%r9,%rcx,4)
    movl    %eax, %edx              # 从位置 p 开始右移
.Lpq_shift:
    testl   %edx, %edx
    jz      .Lpq_place
    movl    -4(%r8,%rdx,4), %eax
    movl    %eax, (%r8,%rdx,4)
    decl    %edx
    jmp     .Lpq_shift

.Lpq_place:
    movl    %r11d, (%r8)
    incl    %ecx
    jmp     .Lpq_qloop

.Lpq_done:
    movl    %esi, (%r10)
    movq    %r9, %rax
    ret
    .size   processQueries, .-processQueries

    .bss
    .align  4
permutation_list:
    .zero   4096
permutation_result:
    .zero   4096

    .section .note.GNU-stack,"",@progbits