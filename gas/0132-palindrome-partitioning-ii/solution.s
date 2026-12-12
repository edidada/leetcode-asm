# LeetCode 132. Palindrome Partitioning II
# int minCut(char *s)
# GAS (AT&T syntax) / System V AMD64 ABI
#
# 先 O(n^2) 求出所有回文子串表，再一维 DP：dp[j] = min(dp[i-1]+1)。

    .bss
    .align  8
pal132:
    .zero   2001*2001
dp132:
    .zero   2048*4

    .text
    .globl  minCut
    .type   minCut, @function
minCut:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14

    xorl    %ecx, %ecx
.Lmc_sl:
    cmpb    $0, (%rdi,%rcx)
    je      .Lmc_sld
    incl    %ecx
    jmp     .Lmc_sl
.Lmc_sld:
    movl    %ecx, %r13d
    testl   %r13d, %r13d
    jz      .Lmc_zero
    movq    %rdi, %r12
    leaq    pal132(%rip), %r14

    movl    %r13d, %eax
    imull   %r13d, %eax
    xorl    %ecx, %ecx
.Lmc_clr:
    cmpl    %eax, %ecx
    jge     .Lmc_clrd
    movb    $0, (%r14,%rcx)
    incl    %ecx
    jmp     .Lmc_clr
.Lmc_clrd:

    xorl    %ebx, %ebx
.Lmc_pi:
    cmpl    %r13d, %ebx
    jge     .Lmc_pid
    movl    %ebx, %eax
    imull   %r13d, %eax
    addl    %ebx, %eax
    movb    $1, (%r14,%rax)

    leal    1(%rbx), %edx
    cmpl    %r13d, %edx
    jge     .Lmc_pin
    movzbl  (%r12,%rbx), %ecx
    movzbl  1(%r12,%rbx), %edx
    cmpl    %edx, %ecx
    jne     .Lmc_pin
    movl    %ebx, %eax
    imull   %r13d, %eax
    addl    %ebx, %eax
    incl    %eax
    movb    $1, (%r14,%rax)
.Lmc_pin:
    incl    %ebx
    jmp     .Lmc_pi
.Lmc_pid:
    movl    $2, %ebp
.Lmc_pl:
    cmpl    %r13d, %ebp
    jge     .Lmc_pld
    xorl    %ebx, %ebx
.Lmc_pli:
    movl    %ebx, %eax
    addl    %ebp, %eax
    cmpl    %r13d, %eax
    jge     .Lmc_pln
    movzbl  (%r12,%rbx), %ecx
    movl    %eax, %edx
    movzbl  (%r12,%rdx), %r8d
    cmpl    %r8d, %ecx
    jne     .Lmc_plin
    leal    1(%rbx), %ecx
    imull   %r13d, %ecx
    addl    %eax, %ecx
    decl    %ecx
    cmpb    $0, (%r14,%rcx)
    je      .Lmc_plin
    movl    %ebx, %ecx
    imull   %r13d, %ecx
    addl    %eax, %ecx
    movb    $1, (%r14,%rcx)
.Lmc_plin:
    incl    %ebx
    jmp     .Lmc_pli
.Lmc_pln:
    incl    %ebp
    jmp     .Lmc_pl
.Lmc_pld:
    leaq    dp132(%rip), %r8
    movl    $0, (%r8)
    movl    $1, %ebx
.Lmc_dj:
    cmpl    %r13d, %ebx
    jge     .Lmc_djd
    movl    %ebx, (%r8,%rbx,4)
    xorl    %ebp, %ebp
.Lmc_di:
    cmpl    %ebx, %ebp
    jg      .Lmc_djn
    movl    %ebp, %eax
    imull   %r13d, %eax
    addl    %ebx, %eax
    cmpb    $0, (%r14,%rax)
    je      .Lmc_din
    xorl    %edx, %edx
    testl   %ebp, %ebp
    jz      .Lmc_dcand
    movl    -4(%r8,%rbp,4), %edx
    incl    %edx
.Lmc_dcand:
    cmpl    (%r8,%rbx,4), %edx
    jge     .Lmc_din
    movl    %edx, (%r8,%rbx,4)
.Lmc_din:
    incl    %ebp
    jmp     .Lmc_di
.Lmc_djn:
    incl    %ebx
    jmp     .Lmc_dj
.Lmc_djd:
    movl    -4(%r8,%rbx,4), %eax
    jmp     .Lmc_ret
.Lmc_zero:
    xorl    %eax, %eax
.Lmc_ret:
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   minCut, .-minCut

    .section .note.GNU-stack,"",@progbits