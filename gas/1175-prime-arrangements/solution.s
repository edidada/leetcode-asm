# LeetCode 1175. Prime Arrangements
# int numPrimeArrangements(int n)
# GAS (AT&T syntax) / System V AMD64 ABI
# edi = n, 返回值 eax
# 统计 1..n 中的质数个数 p，答案为 p! * (n-p)! mod 1e9+7

    .text
    .globl  numPrimeArrangements
    .type   numPrimeArrangements, @function
numPrimeArrangements:
    xorl    %r8d, %r8d              # 质数个数
    movl    $2, %ecx
.Lnpa_outer:
    cmpl    %edi, %ecx
    jg      .Lnpa_factorials
    movl    $1, %r9d                # is_prime
    movl    $2, %r10d               # 试除因子
.Lnpa_inner:
    movl    %r10d, %eax
    imull   %eax, %eax
    cmpl    %ecx, %eax
    jg      .Lnpa_prime_done
    movl    %ecx, %eax
    xorl    %edx, %edx
    divl    %r10d
    testl   %edx, %edx
    jz      .Lnpa_not_prime
    incl    %r10d
    jmp     .Lnpa_inner
.Lnpa_not_prime:
    xorl    %r9d, %r9d
.Lnpa_prime_done:
    testl   %r9d, %r9d
    jz      .Lnpa_next
    incl    %r8d
.Lnpa_next:
    incl    %ecx
    jmp     .Lnpa_outer
.Lnpa_factorials:
    movl    $1, %r11d               # 结果
    movl    $1, %r9d
.Lnpa_fact_p:
    cmpl    %r8d, %r9d
    jg      .Lnpa_fact_q_init
    movq    %r11, %rax
    imulq   %r9, %rax
    xorl    %edx, %edx
    movl    $1000000007, %r10d
    divq    %r10
    movl    %edx, %r11d
    incl    %r9d
    jmp     .Lnpa_fact_p
.Lnpa_fact_q_init:
    movl    %edi, %ecx
    subl    %r8d, %ecx              # n - p
    movl    $1, %r9d
.Lnpa_fact_q:
    cmpl    %ecx, %r9d
    jg      .Lnpa_done
    movq    %r11, %rax
    imulq   %r9, %rax
    xorl    %edx, %edx
    movl    $1000000007, %r10d
    divq    %r10
    movl    %edx, %r11d
    incl    %r9d
    jmp     .Lnpa_fact_q
.Lnpa_done:
    movl    %r11d, %eax
    ret
    .size   numPrimeArrangements, .-numPrimeArrangements

    .section .note.GNU-stack,"",@progbits