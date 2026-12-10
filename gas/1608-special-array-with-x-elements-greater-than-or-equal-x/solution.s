# LeetCode 1608. Special Array With X Elements Greater Than or Equal X
# int specialArray(int *nums, int numsSize)
# 枚举 x = 0..n，统计大于等于 x 的元素个数，若恰好等于 x 则返回 x。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

    .text
    .globl  specialArray
    .type   specialArray, @function
specialArray:
    xorl    %ecx, %ecx              # x
.Lsa_outer:
    cmpl    %esi, %ecx
    jg      .Lsa_none
    xorl    %eax, %eax              # count
    xorl    %edx, %edx              # i
.Lsa_inner:
    cmpl    %esi, %edx
    jge     .Lsa_check
    cmpl    %ecx, (%rdi,%rdx,4)
    jl      .Lsa_skip
    incl    %eax
.Lsa_skip:
    incl    %edx
    jmp     .Lsa_inner
.Lsa_check:
    cmpl    %ecx, %eax
    je      .Lsa_found
    incl    %ecx
    jmp     .Lsa_outer
.Lsa_found:
    movl    %ecx, %eax
    ret
.Lsa_none:
    movl    $-1, %eax
    ret
    .size   specialArray, .-specialArray

    .section .note.GNU-stack,"",@progbits