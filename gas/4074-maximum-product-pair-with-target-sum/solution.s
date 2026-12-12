# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 4074. Maximum Product Pair With Target Sum
    # int *maxProductPair(int *nums, int numsSize, int target, int *returnSize)
    # 枚举所有 i != j，要求 nums[i] + nums[j] == target 且 nums[i] > nums[j]，
    # 保留 64 位乘积最大的一对下标；无解返回 {-1, -1}。
    #
    # System V AMD64 ABI: rdi = nums, esi = n, edx = target, rcx = returnSize
    .bss
    .balign 8
mp_out:
    .zero 2 * 4
    .text
    .globl maxProductPair
maxProductPair:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # nums
    movl %esi, %r13d  # n
    movl %edx, %r14d  # target
    movq %rcx, %r15  # returnSize
    leaq mp_out(%rip), %rbx
    movl $-1, (%rbx)
    movl $-1, 4(%rbx)
    movl $-1, %r9d  # 最优 i
    movl $-1, %r10d  # 最优 j
    movq $-1, %r11  # 最优乘积
    xorl %r8d, %r8d  # 是否已有解
    xorl %ebp, %ebp  # i
.LmaxProductPairouter:
    cmpl %r13d, %ebp
    jge .LmaxProductPairdone
    movslq %ebp, %rax
    movl (%r12,%rax,4), %ecx  # a = nums[i]
    xorl %esi, %esi  # j
.LmaxProductPairinner:
    cmpl %r13d, %esi
    jge .LmaxProductPairnexti
    cmpl %ebp, %esi
    je .LmaxProductPairnextj
    movslq %esi, %rax
    movl (%r12,%rax,4), %edx  # b = nums[j]
    movl %ecx, %eax
    addl %edx, %eax
    cmpl %r14d, %eax
    jne .LmaxProductPairnextj
    cmpl %edx, %ecx  # 要求 a > b
    jle .LmaxProductPairnextj
    movslq %ecx, %rax
    movslq %edx, %rdx
    imulq %rdx, %rax  # 64 位乘积
    testl %r8d, %r8d
    jz .LmaxProductPairtake
    cmpq %r11, %rax
    jle .LmaxProductPairnextj
.LmaxProductPairtake:
    movl $1, %r8d
    movq %rax, %r11
    movl %ebp, %r9d
    movl %esi, %r10d
.LmaxProductPairnextj:
    incl %esi
    jmp .LmaxProductPairinner
.LmaxProductPairnexti:
    incl %ebp
    jmp .LmaxProductPairouter
.LmaxProductPairdone:
    movl %r9d, (%rbx)
    movl %r10d, 4(%rbx)
    movl $2, (%r15)
    movq %rbx, %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

