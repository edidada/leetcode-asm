# LeetCode 3191. Minimum Operations to Make Binary Array Elements Equal to One I
# int minOperations(int *nums, int numsSize)
# 从左到右贪心：遇到 0 就翻转以它为起点的连续 3 个元素。
# 最后若尾部仍有 0，则无法完成，返回 -1。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

    .text
    .globl  minOperations
    .type   minOperations, @function
minOperations:
    xorl    %eax, %eax              # 操作次数
    cmpl    $3, %esi
    jl      .Lmo_check
    xorl    %ecx, %ecx
.Lmo_loop:
    movl    %esi, %edx
    subl    $3, %edx
    cmpl    %edx, %ecx
    jg      .Lmo_check
    cmpl    $0, (%rdi,%rcx,4)
    jne     .Lmo_next
    xorl    $1, (%rdi,%rcx,4)
    xorl    $1, 4(%rdi,%rcx,4)
    xorl    $1, 8(%rdi,%rcx,4)
    incl    %eax
.Lmo_next:
    incl    %ecx
    jmp     .Lmo_loop
.Lmo_check:
    xorl    %ecx, %ecx
.Lmo_chk:
    cmpl    %esi, %ecx
    jge     .Lmo_ok
    cmpl    $1, (%rdi,%rcx,4)
    jne     .Lmo_fail
    incl    %ecx
    jmp     .Lmo_chk
.Lmo_fail:
    movl    $-1, %eax
.Lmo_ok:
    ret
    .size   minOperations, .-minOperations

    .section .note.GNU-stack,"",@progbits