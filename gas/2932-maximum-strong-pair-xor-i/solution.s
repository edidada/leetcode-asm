# LeetCode 2932. Maximum Strong Pair XOR I
# int maximumStrongPairXor(int *nums, int numsSize)
# 枚举所有数对，若 |a - b| <= min(a, b) 则用 a ^ b 更新最大值。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

    .text
    .globl  maximumStrongPairXor
    .type   maximumStrongPairXor, @function
maximumStrongPairXor:
    xorl    %eax, %eax              # best = 0
    xorl    %ecx, %ecx              # i = 0

.Lmsp_outer:
    leal    1(%rcx), %edx           # j = i + 1

.Lmsp_inner:
    cmpl    %esi, %edx
    jge     .Lmsp_next_i
    movl    (%rdi,%rcx,4), %r8d
    movl    (%rdi,%rdx,4), %r9d

    movl    %r8d, %r10d
    subl    %r9d, %r10d
    movl    %r10d, %r11d
    sarl    $31, %r11d
    xorl    %r11d, %r10d
    subl    %r11d, %r10d            # |a - b|

    movl    %r8d, %r11d
    cmpl    %r9d, %r11d
    jle     .Lmsp_have_min
    movl    %r9d, %r11d
.Lmsp_have_min:
    cmpl    %r11d, %r10d
    jg      .Lmsp_next_j

    movl    %r8d, %r10d
    xorl    %r9d, %r10d
    cmpl    %eax, %r10d
    jle     .Lmsp_next_j
    movl    %r10d, %eax

.Lmsp_next_j:
    incl    %edx
    jmp     .Lmsp_inner

.Lmsp_next_i:
    incl    %ecx
    cmpl    %esi, %ecx
    jl      .Lmsp_outer
    ret
    .size   maximumStrongPairXor, .-maximumStrongPairXor

    .section .note.GNU-stack,"",@progbits