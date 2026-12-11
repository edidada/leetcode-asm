# LeetCode 2297. Jump Game VIII
# long long minCost(int *nums, int numsSize, int *costs, int costsSize)
# dp[i] 表示到达 i 的最小花费。用两个单调栈维护所有可能跳到 i 的位置：
#   - maxStack 在 nums[i] >= 栈顶时弹出
#   - minStack 在 nums[i] < 栈顶时弹出
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = costs, ecx = costsSize

    .text
    .globl  minCost
    .type   minCost, @function
minCost:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movq    %rdi, %r12
    movl    %esi, %r13d
    movq    %rdx, %r14
    leaq    jg_dp(%rip), %r11
    leaq    jg_max(%rip), %rbx
    leaq    jg_min(%rip), %rbp

    movq    $0, (%r11)
    movabsq $0x3f3f3f3f3f3f3f3f, %rax
    movl    $1, %ecx
.Lmc_init:
    cmpl    %r13d, %ecx
    jge     .Lmc_init_done
    movq    %rax, (%r11,%rcx,8)
    incl    %ecx
    jmp     .Lmc_init
.Lmc_init_done:
    xorl    %r15d, %r15d            # maxStack top
    xorl    %r10d, %r10d            # minStack top
    xorl    %r8d, %r8d              # i

.Lmc_loop:
    cmpl    %r13d, %r8d
    jge     .Lmc_done
    movq    (%r11,%r8,8), %rdx      # dp[i]
    movslq  (%r14,%r8,4), %rdi      # costs[i]

    # maxStack: 弹出 nums[top] <= nums[i]
.Lmc_max_loop:
    testl   %r15d, %r15d
    jz      .Lmc_max_done
    movl    %r15d, %ecx
    decl    %ecx
    movl    (%rbx,%rcx,4), %r9d
    movl    (%r12,%r9,4), %eax
    cmpl    (%r12,%r8,4), %eax
    jg      .Lmc_max_done
    decl    %r15d
    movq    (%r11,%r9,8), %rsi
    addq    %rdi, %rsi
    cmpq    %rdx, %rsi
    jge     .Lmc_max_loop
    movq    %rsi, %rdx
    jmp     .Lmc_max_loop
.Lmc_max_done:
    movl    %r8d, (%rbx,%r15,4)
    incl    %r15d

    # minStack: 弹出 nums[top] > nums[i]
.Lmc_min_loop:
    testl   %r10d, %r10d
    jz      .Lmc_min_done
    movl    %r10d, %ecx
    decl    %ecx
    movl    (%rbp,%rcx,4), %r9d
    movl    (%r12,%r9,4), %eax
    cmpl    (%r12,%r8,4), %eax
    jle     .Lmc_min_done
    decl    %r10d
    movq    (%r11,%r9,8), %rsi
    addq    %rdi, %rsi
    cmpq    %rdx, %rsi
    jge     .Lmc_min_loop
    movq    %rsi, %rdx
    jmp     .Lmc_min_loop
.Lmc_min_done:
    movl    %r8d, (%rbp,%r10,4)
    incl    %r10d

    movq    %rdx, (%r11,%r8,8)
    incl    %r8d
    jmp     .Lmc_loop

.Lmc_done:
    movl    %r13d, %ecx
    decl    %ecx
    movq    (%r11,%rcx,8), %rax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   minCost, .-minCost

    .bss
    .align  8
jg_dp:
    .zero   800040
    .align  4
jg_max:
    .zero   400020
jg_min:
    .zero   400020

    .section .note.GNU-stack,"",@progbits