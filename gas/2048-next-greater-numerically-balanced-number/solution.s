# LeetCode 2048. Next Greater Numerically Balanced Number
# int nextBeautifulNumber(int n)
# 从 n+1 开始暴力检查：每个出现的数字 d 必须恰好出现 d 次。
#
# System V AMD64 ABI: edi = n

    .text
    .globl  nextBeautifulNumber
    .type   nextBeautifulNumber, @function
nextBeautifulNumber:
    movl    %edi, %r9d

.Lnb_try_next:
    incl    %r9d
    leaq    beauty_digit_counts(%rip), %r10
    xorl    %ecx, %ecx
.Lnb_clear:
    movl    $0, (%r10,%rcx,4)
    incl    %ecx
    cmpl    $10, %ecx
    jl      .Lnb_clear

    movl    %r9d, %eax
.Lnb_count_digits:
    testl   %eax, %eax
    jz      .Lnb_verify
    xorl    %edx, %edx
    movl    $10, %ecx
    divl    %ecx
    incl    (%r10,%rdx,4)
    jmp     .Lnb_count_digits

.Lnb_verify:
    xorl    %ecx, %ecx
.Lnb_check_digit:
    movl    (%r10,%rcx,4), %eax
    testl   %eax, %eax
    jz      .Lnb_check_next
    cmpl    %ecx, %eax
    jne     .Lnb_try_next
.Lnb_check_next:
    incl    %ecx
    cmpl    $10, %ecx
    jl      .Lnb_check_digit

    movl    %r9d, %eax
    ret
    .size   nextBeautifulNumber, .-nextBeautifulNumber

    .bss
    .align  4
beauty_digit_counts:
    .zero   40

    .section .note.GNU-stack,"",@progbits