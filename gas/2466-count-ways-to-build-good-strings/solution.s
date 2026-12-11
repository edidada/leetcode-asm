# LeetCode 2466. Count Ways To Build Good Strings
# int countGoodStrings(int low, int high, int zero, int one)
# dp[i] 表示构造出长度 i 的方案数：
#   dp[i] = dp[i - zero] + dp[i - one]   （下标非负时）
# 答案为 dp[low] + ... + dp[high]，所有加法对 1e9+7 取模。
#
# System V AMD64 ABI: edi = low, esi = high, edx = zero, ecx = one

    .text
    .globl  countGoodStrings
    .type   countGoodStrings, @function
countGoodStrings:
    pushq   %rbx
    movl    %edi, %ebx              # low
    leaq    cgs_dp(%rip), %r8
    movl    $1, (%r8)               # dp[0] = 1
    movl    $1, %r9d                # i
    movl    $1000000007, %r10d      # MOD
    xorl    %r11d, %r11d            # total

.Lcg_loop:
    cmpl    %esi, %r9d
    jg      .Lcg_done
    xorl    %eax, %eax

    cmpl    %edx, %r9d
    jl      .Lcg_no_zero
    movl    %r9d, %edi
    subl    %edx, %edi
    addl    (%r8,%rdi,4), %eax
    cmpl    %r10d, %eax
    jl      .Lcg_no_zero
    subl    %r10d, %eax
.Lcg_no_zero:
    cmpl    %ecx, %r9d
    jl      .Lcg_no_one
    movl    %r9d, %edi
    subl    %ecx, %edi
    addl    (%r8,%rdi,4), %eax
    cmpl    %r10d, %eax
    jl      .Lcg_no_one
    subl    %r10d, %eax
.Lcg_no_one:
    movl    %eax, (%r8,%r9,4)

    cmpl    %ebx, %r9d
    jl      .Lcg_next
    addq    %rax, %r11
    cmpq    %r10, %r11
    jl      .Lcg_next
    subq    %r10, %r11
.Lcg_next:
    incl    %r9d
    jmp     .Lcg_loop

.Lcg_done:
    movl    %r11d, %eax
    popq    %rbx
    ret
    .size   countGoodStrings, .-countGoodStrings

    .bss
    .align  4
cgs_dp:
    .zero   400020

    .section .note.GNU-stack,"",@progbits