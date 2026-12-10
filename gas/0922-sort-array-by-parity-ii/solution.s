# LeetCode 922. Sort Array By Parity II
# int *sortArrayByParityII(int *nums, int numsSize, int *returnSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = nums, esi = numsSize, rdx = returnSize
# 偶数下标应放偶数、奇数下标应放奇数，两个指针交换错位元素

    .text
    .globl  sortArrayByParityII
    .type   sortArrayByParityII, @function
sortArrayByParityII:
    movl    %esi, (%rdx)
    xorl    %ecx, %ecx              # 偶数下标
    movl    $1, %r8d                # 奇数下标
.Lsap2_loop:
    cmpl    %esi, %ecx
    jge     .Lsap2_done
    cmpl    %esi, %r8d
    jge     .Lsap2_done
.Lsap2_find_even:
    cmpl    %esi, %ecx
    jge     .Lsap2_done
    testl   $1, (%rdi,%rcx,4)
    jnz     .Lsap2_find_odd
    addl    $2, %ecx
    jmp     .Lsap2_find_even
.Lsap2_find_odd:
    cmpl    %esi, %r8d
    jge     .Lsap2_done
    testl   $1, (%rdi,%r8,4)
    jz      .Lsap2_swap
    addl    $2, %r8d
    jmp     .Lsap2_find_odd
.Lsap2_swap:
    movl    (%rdi,%rcx,4), %eax
    movl    (%rdi,%r8,4), %r9d
    movl    %r9d, (%rdi,%rcx,4)
    movl    %eax, (%rdi,%r8,4)
    addl    $2, %ecx
    addl    $2, %r8d
    jmp     .Lsap2_loop
.Lsap2_done:
    movq    %rdi, %rax
    ret
    .size   sortArrayByParityII, .-sortArrayByParityII

    .section .note.GNU-stack,"",@progbits