# LeetCode 2475. Number of Unequal Triplets in Array
# int unequalTriplets(int *nums, int numsSize)
# 三重循环枚举 i < j < k，统计三个元素两两不相等的三元组数量。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

    .text
    .globl  unequalTriplets
    .type   unequalTriplets, @function
unequalTriplets:
    xorl    %eax, %eax              # count
    xorl    %ecx, %ecx              # i
.Lut_i_loop:
    cmpl    %esi, %ecx
    jge     .Lut_done
    leal    1(%rcx), %edx           # j
.Lut_j_loop:
    cmpl    %esi, %edx
    jge     .Lut_i_next
    leal    1(%rdx), %r8d           # k
.Lut_k_loop:
    cmpl    %esi, %r8d
    jge     .Lut_j_next
    movl    (%rdi,%rcx,4), %r9d
    cmpl    (%rdi,%rdx,4), %r9d
    je      .Lut_k_next
    cmpl    (%rdi,%r8,4), %r9d
    je      .Lut_k_next
    movl    (%rdi,%rdx,4), %r10d
    cmpl    (%rdi,%r8,4), %r10d
    je      .Lut_k_next
    incl    %eax
.Lut_k_next:
    incl    %r8d
    jmp     .Lut_k_loop
.Lut_j_next:
    incl    %edx
    jmp     .Lut_j_loop
.Lut_i_next:
    incl    %ecx
    jmp     .Lut_i_loop

.Lut_done:
    ret
    .size   unequalTriplets, .-unequalTriplets

    .section .note.GNU-stack,"",@progbits