# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3469. Find Minimum Cost to Remove Array Elements
    # int minCost(int *nums, int numsSize)
    # State: (pos, carry) where nums[carry] is the single surviving element of
    # the already processed prefix and nums[pos..] are untouched.  Remove two of
    # {carry, nums[pos], nums[pos+1]} and keep the third.
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize, return value eax
    .equ STRIDE, 1005
    .bss
    .balign 8
mc_dp:
    .zero 1010025 * 8
    .text
    .globl minCost
minCost:
    testl %esi, %esi
    jle .LminCostzero
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # nums
    movl %esi, %r13d  # n
    leaq mc_dp(%rip), %r14
    movq $1152921504606846976, %r15  # INF
    # clear (n + 2) rows
    movl %r13d, %edx
    addl $2, %edx
    imull $1005, %edx
    xorl %ecx, %ecx
    movq %r15, %rax
.LminCostclear:
    cmpl %edx, %ecx
    jge .LminCostcleared
    movq %rax, (%r14,%rcx,8)
    incl %ecx
    jmp .LminCostclear
.LminCostcleared:
    # dp[1][0] = 0
    movq $0, 8040(%r14)
    movl $1, %ebx  # pos
.LminCostpos_loop:
    cmpl %r13d, %ebx
    jg .LminCostpos_done
    xorl %ebp, %ebp  # carry
.LminCostcarry_loop:
    cmpl %ebx, %ebp
    jge .LminCostnext_pos
    movl %ebx, %eax
    imull $1005, %eax
    addl %ebp, %eax
    movslq %eax, %rax
    movq (%r14,%rax,8), %r9
    cmpq %r15, %r9
    jge .LminCostnext_carry
    # final states
    cmpl %r13d, %ebx
    jl .LminCostnot_finished
    movslq (%r12,%rbp,4), %rax
    addq %r9, %rax
    cmpq %r15, %rax
    jge .LminCostnext_carry
    movq %rax, %r15
    jmp .LminCostnext_carry
.LminCostnot_finished:
    leal 1(%rbx), %eax
    cmpl %r13d, %eax
    jl .LminCostcan_transition
    # exactly two elements remain
    movslq (%r12,%rbp,4), %r10
    movslq (%r12,%rbx,4), %r11
    cmpq %r10, %r11
    cmovgq %r11, %r10
    addq %r9, %r10
    cmpq %r15, %r10
    jge .LminCostnext_carry
    movq %r10, %r15
    jmp .LminCostnext_carry
.LminCostcan_transition:
    movslq (%r12,%rbp,4), %r10  # a
    movslq (%r12,%rbx,4), %r11  # b
    leal 1(%rbx), %eax
    movslq (%r12,%rax,4), %rdx  # c
    # keep a, remove b and c, cost max(b,c)
    movl %r11d, %eax
    cmpl %eax, %edx
    cmovgl %edx, %eax
    movslq %eax, %rax
    addq %r9, %rax
    movl %ebx, %edi
    addl $2, %edi
    imull $1005, %edi
    addl %ebp, %edi
    movslq %edi, %rdi
    cmpq (%r14,%rdi,8), %rax
    jge .LminCostkeep_b
    movq %rax, (%r14,%rdi,8)
.LminCostkeep_b:
    # keep b, remove a and c, cost max(a,c)
    movl %r10d, %eax
    cmpl %eax, %edx
    cmovgl %edx, %eax
    movslq %eax, %rax
    addq %r9, %rax
    movl %ebx, %edi
    addl $2, %edi
    imull $1005, %edi
    addl %ebx, %edi
    movslq %edi, %rdi
    cmpq (%r14,%rdi,8), %rax
    jge .LminCostkeep_c
    movq %rax, (%r14,%rdi,8)
.LminCostkeep_c:
    # keep c, remove a and b, cost max(a,b)
    movl %r10d, %eax
    cmpl %eax, %r11d
    cmovgl %r11d, %eax
    movslq %eax, %rax
    addq %r9, %rax
    movl %ebx, %edi
    addl $2, %edi
    imull $1005, %edi
    leal 1(%rbx), %esi
    addl %esi, %edi
    movslq %edi, %rdi
    cmpq (%r14,%rdi,8), %rax
    jge .LminCostnext_carry
    movq %rax, (%r14,%rdi,8)
.LminCostnext_carry:
    incl %ebp
    jmp .LminCostcarry_loop
.LminCostnext_pos:
    incl %ebx
    jmp .LminCostpos_loop
.LminCostpos_done:
    movl %r15d, %eax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
.LminCostzero:
    xorl %eax, %eax
    ret
    .section .note.GNU-stack,"",@progbits

