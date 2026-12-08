# LeetCode 1. Two Sum
# int *twoSum(int *nums, int numsSize, int target, int *returnSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi=nums, esi=numsSize, edx=target, rcx=returnSize, rax=return

    .text
    .globl  twoSum
    .type   twoSum, @function
twoSum:
    leaq    two_sum_result(%rip), %r8
    movl    $2, (%rcx)             # *returnSize = 2
    xorl    %r9d, %r9d            # i = 0
.Louter:
    movl    %r9d, %r10d
    incl    %r10d                 # j = i + 1
.Linner:
    cmpl    %esi, %r10d
    jge     .Lnext_i
    movl    (%rdi,%r9,4), %eax
    addl    (%rdi,%r10,4), %eax
    cmpl    %edx, %eax
    je      .Lfound
    incl    %r10d
    jmp     .Linner
.Lnext_i:
    incl    %r9d
    cmpl    %esi, %r9d
    jl      .Louter
    movl    $0, (%rcx)            # defensive: no solution
.Lreturn:
    movq    %r8, %rax
    ret
.Lfound:
    movl    %r9d, (%r8)
    movl    %r10d, 4(%r8)
    jmp     .Lreturn
    .size   twoSum, .-twoSum

    .bss
    .align 4
two_sum_result:
    .zero   8

    .section .note.GNU-stack,"",@progbits
