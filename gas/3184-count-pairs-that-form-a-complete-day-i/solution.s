# LeetCode 3184. Count Pairs That Form a Complete Day I
# int countCompleteDayPairs(int *hours, int hoursSize)
# 枚举所有 i < j，若 hours[i] + hours[j] 是 24 的倍数就计数。
#
# System V AMD64 ABI: rdi = hours, esi = hoursSize, 返回值 eax

    .text
    .globl  countCompleteDayPairs
    .type   countCompleteDayPairs, @function
countCompleteDayPairs:
    xorl    %r10d, %r10d            # count = 0
    xorl    %ecx, %ecx              # i = 0
.Lcdp_outer:
    leal    1(%rcx), %r11d          # j = i + 1
.Lcdp_inner:
    cmpl    %esi, %r11d
    jge     .Lcdp_next_i
    movslq  (%rdi,%rcx,4), %rax
    movslq  (%rdi,%r11,4), %r8
    addq    %r8, %rax
    xorl    %edx, %edx
    movl    $24, %r8d
    divq    %r8                     # rdx = sum % 24
    testq   %rdx, %rdx
    jnz     .Lcdp_next_j
    incl    %r10d

.Lcdp_next_j:
    incl    %r11d
    jmp     .Lcdp_inner

.Lcdp_next_i:
    incl    %ecx
    cmpl    %esi, %ecx
    jl      .Lcdp_outer
    movl    %r10d, %eax
    ret
    .size   countCompleteDayPairs, .-countCompleteDayPairs

    .section .note.GNU-stack,"",@progbits