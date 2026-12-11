# LeetCode 2291. Maximum Profit From Trading Stocks
# int maximumProfit(int *present, int presentSize, int *future, int futureSize,
#                   int budget)
# 0/1 背包。每只股票的成本是 present[i]，利润是 future[i] - present[i]。
#
# System V AMD64 ABI: rdi = present, esi = presentSize, rdx = future,
#                     ecx = futureSize, r8d = budget

    .text
    .globl  maximumProfit
    .type   maximumProfit, @function
maximumProfit:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movq    %rdi, %r12
    movl    %esi, %r13d
    movq    %rdx, %r14
    movl    %r8d, %r15d
    leaq    mp_dp(%rip), %rbx

    # dp[0..budget] = 0
    movq    %rbx, %rdi
    xorl    %eax, %eax
    movl    %r15d, %ecx
    incl    %ecx
    cld
    rep stosl

    xorl    %ebp, %ebp              # i
.Lmp_item:
    cmpl    %r13d, %ebp
    jge     .Lmp_done
    movl    (%r12,%rbp,4), %eax     # cost
    cmpl    %r15d, %eax
    jg      .Lmp_next_item
    movl    (%r14,%rbp,4), %edx
    subl    %eax, %edx              # profit
    jle     .Lmp_next_item

    movl    %r15d, %ecx             # b = budget
.Lmp_capacity:
    cmpl    %eax, %ecx
    jl      .Lmp_next_item
    movl    (%rbx,%rcx,4), %esi
    movl    %ecx, %edi
    subl    %eax, %edi
    movl    (%rbx,%rdi,4), %edi
    addl    %edx, %edi
    cmpl    %esi, %edi
    jle     .Lmp_skip
    movl    %edi, (%rbx,%rcx,4)
.Lmp_skip:
    decl    %ecx
    jmp     .Lmp_capacity

.Lmp_next_item:
    incl    %ebp
    jmp     .Lmp_item

.Lmp_done:
    movl    (%rbx,%r15,4), %eax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   maximumProfit, .-maximumProfit

    .bss
    .align  4
mp_dp:
    .zero   400020

    .section .note.GNU-stack,"",@progbits