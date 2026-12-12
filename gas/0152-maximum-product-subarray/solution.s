# LeetCode 152. Maximum Product Subarray
# int maxProductSub(int *nums, int numsSize)
# GAS (AT&T syntax) / System V AMD64 ABI
#
# 维护以当前位置结尾的最大/最小乘积；遇到负数先交换两者再更新。

    .text
    .globl  maxProductSub
    .type   maxProductSub, @function
maxProductSub:
    movl    (%rdi), %eax
    movl    %eax, %r8d
    movl    %eax, %r9d
    movl    $1, %r10d
.Lmp_l:
    cmpl    %esi, %r10d
    jge     .Lmp_d
    movl    (%rdi,%r10,4), %ecx
    cmpl    $0, %ecx
    jge     .Lmp_noswap
    xchgl   %r8d, %r9d
.Lmp_noswap:
    movl    %r8d, %edx
    imull   %ecx, %edx
    cmpl    %ecx, %edx
    jge     .Lmp_m1
    movl    %ecx, %edx
.Lmp_m1:
    movl    %edx, %r8d
    movl    %r9d, %edx
    imull   %ecx, %edx
    cmpl    %ecx, %edx
    jle     .Lmp_m2
    movl    %ecx, %edx
.Lmp_m2:
    movl    %edx, %r9d
    cmpl    %eax, %r8d
    jle     .Lmp_nx
    movl    %r8d, %eax
.Lmp_nx:
    incl    %r10d
    jmp     .Lmp_l
.Lmp_d:
    ret
    .size   maxProductSub, .-maxProductSub

    .section .note.GNU-stack,"",@progbits