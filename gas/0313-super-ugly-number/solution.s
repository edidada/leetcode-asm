# LeetCode 313. Super Ugly Number
# int nthSuperUglyNumber(int n, int *primes, int k)
# GAS (AT&T syntax) / System V AMD64 ABI
# edi = n, rsi = primes, edx = k
# 多指针 DP：每个质数维护一个指针与候选值，每轮取最小候选

    .text
    .globl  nthSuperUglyNumber
    .type   nthSuperUglyNumber, @function
nthSuperUglyNumber:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    movl    %edi, %r13d             # n
    movq    %rsi, %r12              # primes
    movl    %edx, %ebx              # k
    leaq    su_dp(%rip), %r10
    leaq    su_idx(%rip), %r11
    leaq    su_pr(%rip), %rbp
    leaq    su_val(%rip), %r14
    xorl    %ecx, %ecx
.Lsu_fill:
    cmpl    %ebx, %ecx
    jge     .Lsu_fill_done
    movslq  (%r12,%rcx,4), %rax
    movq    %rax, (%rbp,%rcx,8)     # 质数
    movq    $0, (%r11,%rcx,8)       # 指针
    movq    %rax, (%r14,%rcx,8)     # 候选值
    incl    %ecx
    jmp     .Lsu_fill
.Lsu_fill_done:
    movq    $1, (%r10)              # dp[0] = 1
    movl    $1, %r9d                # i
.Lsu_outer:
    cmpl    %r13d, %r9d
    jge     .Lsu_out
    movq    (%r14), %r8             # 最小候选
    xorl    %ecx, %ecx
.Lsu_find:
    incl    %ecx
    cmpl    %ebx, %ecx
    jge     .Lsu_found
    movq    (%r14,%rcx,8), %rax
    cmpq    %r8, %rax
    jge     .Lsu_find
    movq    %rax, %r8
    jmp     .Lsu_find
.Lsu_found:
    movq    %r8, (%r10,%r9,8)       # dp[i] = min
    xorl    %ecx, %ecx
.Lsu_adv:
    cmpl    %ebx, %ecx
    jge     .Lsu_adv_done
    movq    (%r14,%rcx,8), %rax
    cmpq    %r8, %rax
    jne     .Lsu_adv_next
    movq    (%r11,%rcx,8), %rax
    incq    %rax
    movq    %rax, (%r11,%rcx,8)     # 指针前移
    movq    (%r10,%rax,8), %rdx
    imulq   (%rbp,%rcx,8), %rdx
    movq    %rdx, (%r14,%rcx,8)     # 刷新候选值
.Lsu_adv_next:
    incl    %ecx
    jmp     .Lsu_adv
.Lsu_adv_done:
    incl    %r9d
    jmp     .Lsu_outer
.Lsu_out:
    movq    -8(%r10,%r13,8), %rax   # dp[n-1]
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   nthSuperUglyNumber, .-nthSuperUglyNumber

    .bss
    .align  8
su_dp:
    .zero   8000008
su_idx:
    .zero   4096
su_pr:
    .zero   4096
su_val:
    .zero   4096

    .section .note.GNU-stack,"",@progbits