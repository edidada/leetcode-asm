# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3573. Best Time to Buy and Sell Stock V
    # long long maximumProfit(int *prices, int pricesSize, int k)
    # DP：dp0[j] = 不持仓，dp1[j] = 持有多头，dp2[j] = 持有空头，
    # j 表示最多已用交易次数。每天从后往前更新，避免覆盖 dp0[j-1]。
    #
    # System V AMD64 ABI: rdi = prices, esi = pricesSize, edx = k
    .bss
    .balign 8
pz_dp0:
    .zero 1024 * 8
pz_dp1:
    .zero 1024 * 8
pz_dp2:
    .zero 1024 * 8
    .text
    .globl maximumProfit
maximumProfit:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # prices
    movl %esi, %r13d  # n
    movl %edx, %r14d  # k
    leaq pz_dp0(%rip), %r8
    leaq pz_dp1(%rip), %r9
    leaq pz_dp2(%rip), %r10
    movq $0, (%r8)
    movslq (%r12), %rax  # prices[0]
    movq %rax, %rdx
    negq %rdx
    movl $1, %ecx
.LmaximumProfitinit:
    cmpl %r14d, %ecx
    jg .LmaximumProfitinit_done
    movq $0, (%r8,%rcx,8)
    movq %rdx, (%r9,%rcx,8)
    movq %rax, (%r10,%rcx,8)
    incl %ecx
    jmp .LmaximumProfitinit
.LmaximumProfitinit_done:
    movl $1, %ebx
.LmaximumProfitday:
    cmpl %r13d, %ebx
    jge .LmaximumProfitdone
    movslq (%r12,%rbx,4), %r11  # 今日价格
    movl %r14d, %ecx
.LmaximumProfittx:
    testl %ecx, %ecx
    jle .LmaximumProfitnext_day
    movq (%r8,%rcx,8), %rax  # dp0[j]
    movq (%r9,%rcx,8), %rsi  # dp1[j]
    movq (%r10,%rcx,8), %rdi  # dp2[j]
    movq -8(%r8,%rcx,8), %rdx  # dp0[j-1]
    # new dp0 = max(dp0[j], dp1[j] + p, dp2[j] - p)
    movq %rsi, %r15
    addq %r11, %r15
    cmpq %rax, %r15
    jle .LmaximumProfitn0a
    movq %r15, %rax
.LmaximumProfitn0a:
    movq %rdi, %r15
    subq %r11, %r15
    cmpq %rax, %r15
    jle .LmaximumProfitn0b
    movq %r15, %rax
.LmaximumProfitn0b:
    # new dp1 = max(dp1[j], dp0[j-1] - p)
    movq %rdx, %r15
    subq %r11, %r15
    cmpq %rsi, %r15
    jle .LmaximumProfitn1
    movq %r15, %rsi
.LmaximumProfitn1:
    # new dp2 = max(dp2[j], dp0[j-1] + p)
    movq %rdx, %r15
    addq %r11, %r15
    cmpq %rdi, %r15
    jle .LmaximumProfitn2
    movq %r15, %rdi
.LmaximumProfitn2:
    movq %rax, (%r8,%rcx,8)
    movq %rsi, (%r9,%rcx,8)
    movq %rdi, (%r10,%rcx,8)
    decl %ecx
    jmp .LmaximumProfittx
.LmaximumProfitnext_day:
    incl %ebx
    jmp .LmaximumProfitday
.LmaximumProfitdone:
    leaq pz_dp0(%rip), %r8
    movslq %r14d, %rcx
    movq (%r8,%rcx,8), %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

