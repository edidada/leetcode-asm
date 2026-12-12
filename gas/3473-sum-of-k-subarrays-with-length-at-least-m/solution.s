# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3473. Sum of K Subarrays With Length at Least M
    # int maxSum(int *nums, int numsSize, int k, int m)
    # dp[j][i] = best sum using j subarrays inside the first i elements.
    #   dp[j][i] = max(dp[j][i-1],
    #                  max_{t <= i-m} dp[j-1][t] + prefix[i] - prefix[t])
    # The inner maximum is maintained while i grows.
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k, ecx = m
    .equ DK_MAX, 2005
    .bss
    .balign 8
dk_prefix:
    .zero 2005 * 8
dk_prev:
    .zero 2005 * 8
dk_cur:
    .zero 2005 * 8
    .text
    .globl maxSum
maxSum:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # nums
    movl %esi, %r13d  # n
    movl %edx, %r14d  # k
    movl %ecx, %r15d  # m
    movq $-4000000000000000000, %rdi  # negative infinity
    movq $-1000000000000000, %rsi  # still infeasible below this
    # k * m must fit in n
    movl %r14d, %eax
    imull %r15d, %eax
    cmpl %r13d, %eax
    jg .LmaxSumzero
    # prefix sums
    leaq dk_prefix(%rip), %r10
    movq $0, (%r10)
    movl $1, %ecx
.LmaxSumprefix_loop:
    cmpl %r13d, %ecx
    jg .LmaxSumprefix_done
    movslq -4(%r12,%rcx,4), %rax
    addq -8(%r10,%rcx,8), %rax
    movq %rax, (%r10,%rcx,8)
    incl %ecx
    jmp .LmaxSumprefix_loop
.LmaxSumprefix_done:
    # prev[i] = 0 for zero subarrays
    leaq dk_prev(%rip), %r10
    leaq dk_cur(%rip), %r11
    xorl %ecx, %ecx
.LmaxSumzero_prev:
    cmpl %r13d, %ecx
    jg .LmaxSumprev_done
    movq $0, (%r10,%rcx,8)
    incl %ecx
    jmp .LmaxSumzero_prev
.LmaxSumprev_done:
    movl $1, %ebx  # j
.LmaxSumsubarray_loop:
    cmpl %r14d, %ebx
    jg .LmaxSumsubarrays_done
    # cur[0..n] = -INF
    movq %rdi, %rax
    xorl %ecx, %ecx
.LmaxSuminit_cur:
    cmpl %r13d, %ecx
    jg .LmaxSuminit_done
    movq %rax, (%r11,%rcx,8)
    incl %ecx
    jmp .LmaxSuminit_cur
.LmaxSuminit_done:
    movq %rax, %r8  # best = -INF
    movl $1, %ebp  # i
.LmaxSumi_loop:
    cmpl %r13d, %ebp
    jg .LmaxSumi_done
    # fold t = i - m into best
    cmpl %r15d, %ebp
    jl .LmaxSumskip_fold
    movl %ebp, %eax
    subl %r15d, %eax
    movslq %eax, %rcx
    movq (%r10,%rcx,8), %r9
    leaq dk_prefix(%rip), %rax
    subq (%rax,%rcx,8), %r9
    cmpq %r8, %r9
    cmovgq %r9, %r8
.LmaxSumskip_fold:
    # cur[i] = cur[i-1]
    movq -8(%r11,%rbp,8), %rax
    movslq %ebp, %rcx
    movq %rax, (%r11,%rcx,8)
    # cur[i] = max(cur[i], best + prefix[i])
    cmpq %rsi, %r8
    jl .LmaxSumskip_take
    movq %r8, %r9
    leaq dk_prefix(%rip), %rdx
    addq (%rdx,%rcx,8), %r9
    cmpq %rax, %r9
    jle .LmaxSumskip_take
    movq %r9, (%r11,%rcx,8)
.LmaxSumskip_take:
    incl %ebp
    jmp .LmaxSumi_loop
.LmaxSumi_done:
    # swap prev and cur
    movq %r10, %rax
    movq %r11, %r10
    movq %rax, %r11
    incl %ebx
    jmp .LmaxSumsubarray_loop
.LmaxSumsubarrays_done:
    movslq %r13d, %rcx
    movq (%r10,%rcx,8), %rax
    cmpq %rsi, %rax
    jl .LmaxSumzero
    movl %eax, %eax
    jmp .LmaxSumout
.LmaxSumzero:
    xorl %eax, %eax
.LmaxSumout:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

