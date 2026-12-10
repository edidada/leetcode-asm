# LeetCode 2221. Find Triangular Sum of an Array
# int triangularSum(int *nums, int numsSize)
# 直接模拟：复制一份到静态缓冲，每轮用相邻两数之和（对 10 取模）覆盖，
# 长度减一，直到只剩一个数。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize

    .text
    .globl  triangularSum
    .type   triangularSum, @function
triangularSum:
    leaq    tri_buf(%rip), %r8
    xorl    %ecx, %ecx
.Lts_copy:
    cmpl    %esi, %ecx
    jge     .Lts_copied
    movl    (%rdi,%rcx,4), %eax
    movl    %eax, (%r8,%rcx,4)
    incl    %ecx
    jmp     .Lts_copy

.Lts_copied:
.Lts_outer:
    cmpl    $1, %esi
    jle     .Lts_finish
    xorl    %ecx, %ecx
    movl    %esi, %edx
    decl    %edx
.Lts_inner:
    cmpl    %edx, %ecx
    jge     .Lts_inner_done
    movl    (%r8,%rcx,4), %eax
    addl    4(%r8,%rcx,4), %eax
    cmpl    $10, %eax
    jl      .Lts_store
    subl    $10, %eax
.Lts_store:
    movl    %eax, (%r8,%rcx,4)
    incl    %ecx
    jmp     .Lts_inner
.Lts_inner_done:
    decl    %esi
    jmp     .Lts_outer

.Lts_finish:
    movl    (%r8), %eax
    ret
    .size   triangularSum, .-triangularSum

    .bss
    .align  4
tri_buf:
    .zero   40000

    .section .note.GNU-stack,"",@progbits