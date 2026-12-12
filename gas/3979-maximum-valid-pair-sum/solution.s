# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3979. Maximum Valid Pair Sum
    # int maxValidPairSum(int *nums, int numsSize, int k)
    # 固定右端点 j，左端点必须在 [0, j-k] 内，只需维护该前缀的最大值即可。
    #
    # System V AMD64 ABI: rdi = nums, esi = n, edx = k
    .text
    .globl maxValidPairSum
maxValidPairSum:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # nums
    movl %esi, %r13d  # n
    movl %edx, %r14d  # k
    movslq (%r12), %rbx  # 前缀最大值，先取 nums[0]
    movl %r14d, %r8d  # j = k
    movq $9223372036854775808, %r9  # 答案（负无穷）
.LmaxValidPairSumloop:
    cmpl %r13d, %r8d
    jge .LmaxValidPairSumdone
    movl %r8d, %ecx
    subl %r14d, %ecx
    movslq %ecx, %rdx
    movslq (%r12,%rdx,4), %rax
    cmpq %rbx, %rax
    jle .LmaxValidPairSumnoup
    movq %rax, %rbx
.LmaxValidPairSumnoup:
    movslq %r8d, %rdx
    movslq (%r12,%rdx,4), %rcx
    movq %rbx, %rax
    addq %rcx, %rax
    cmpq %r9, %rax
    jle .LmaxValidPairSumnext
    movq %rax, %r9
.LmaxValidPairSumnext:
    incl %r8d
    jmp .LmaxValidPairSumloop
.LmaxValidPairSumdone:
    movq %r9, %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

