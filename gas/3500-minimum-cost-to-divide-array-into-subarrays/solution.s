# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3500. Minimum Cost to Divide Array Into Subarrays
    # long long minimumCost(int *nums, int numsSize, int *cost, int costSize, int k)
    # 前缀和 + 区间 DP：
    #   dp[i] = min_j ( prefixNums[j+1]*(prefixCost[j+1]-prefixCost[i])
    #                   + k*(prefixCost[n]-prefixCost[i]) + dp[j+1] )
    #
    # System V AMD64 ABI:
    #   rdi = nums, esi = numsSize, rdx = cost, ecx = costSize, r8d = k
    .bss
    .balign 8
mc_pn:
    .zero 1005 * 8
mc_pc:
    .zero 1005 * 8
mc_dp:
    .zero 1005 * 8
    .text
    .globl minimumCost
minimumCost:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # nums
    movl %esi, %r13d  # n
    movq %rdx, %r14  # cost
    movl %r8d, %r15d  # k
    leaq mc_pn(%rip), %rbx
    leaq mc_pc(%rip), %rbp
    movq $0, (%rbx)
    movq $0, (%rbp)
    xorl %ecx, %ecx
.LminimumCostprefix:
    cmpl %r13d, %ecx
    jge .LminimumCostp_done
    movslq %ecx, %rax
    movl (%r12,%rax,4), %edx
    movslq %edx, %rdx
    addq (%rbx,%rax,8), %rdx
    movq %rdx, 8(%rbx,%rax,8)
    movl (%r14,%rax,4), %edx
    movslq %edx, %rdx
    addq (%rbp,%rax,8), %rdx
    movq %rdx, 8(%rbp,%rax,8)
    incl %ecx
    jmp .LminimumCostprefix
.LminimumCostp_done:
    leaq mc_dp(%rip), %r8
    movslq %r13d, %rax
    movq $0, (%r8,%rax,8)  # dp[n] = 0
    movl %r13d, %ecx
    decl %ecx  # i = n-1
.LminimumCosti_loop:
    cmpl $0, %ecx
    jl .LminimumCostdone
    movq $9223372036854775807, %r9  # best = INT64_MAX
    movl %ecx, %edx  # j = i
.LminimumCostj_loop:
    cmpl %r13d, %edx
    jge .LminimumCostj_done
    movslq %edx, %rax
    movq 8(%rbx,%rax,8), %r10  # prefixNums[j+1]
    movslq %ecx, %rsi
    movq 8(%rbp,%rax,8), %r11  # prefixCost[j+1]
    subq (%rbp,%rsi,8), %r11  # - prefixCost[i]
    imulq %r11, %r10
    movq (%rbp,%r13,8), %r11  # prefixCost[n]
    subq (%rbp,%rsi,8), %r11
    imulq %r15, %r11  # k * (...)
    addq %r11, %r10
    addq 8(%r8,%rax,8), %r10  # + dp[j+1]
    cmpq %r9, %r10
    jge .LminimumCostj_next
    movq %r10, %r9
.LminimumCostj_next:
    incl %edx
    jmp .LminimumCostj_loop
.LminimumCostj_done:
    movslq %ecx, %rax
    movq %r9, (%r8,%rax,8)
    decl %ecx
    jmp .LminimumCosti_loop
.LminimumCostdone:
    movq (%r8), %rax  # dp[0]
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

