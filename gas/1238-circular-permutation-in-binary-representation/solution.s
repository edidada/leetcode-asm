# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1238. Circular Permutation in Binary Representation
    # int* circularPermutation(int n, int start, int* returnSize)
    #
    # 格雷码 g(i) = i ^ (i >> 1)，全部异或 start 后依然是合法循环排列。
    .text
    .globl circularPermutation
circularPermutation:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movl %edi, %r12d  # n
    movl %esi, %r13d  # start
    movq %rdx, %r14  # returnSize
    movl $1, %eax
    movl %r12d, %ecx
    shll %cl, %eax
    movl %eax, %r15d  # size = 1 << n
    movl %eax, (%r14)
    movslq %r15d, %rdi
    shlq $2, %rdi
    call malloc@PLT
    movq %rax, %rbx
    xorl %ecx, %ecx
.LcircularPermutationl:
    cmpl %r15d, %ecx
    jge .LcircularPermutationd
    movl %ecx, %eax
    movl %eax, %edx
    shrl $1, %edx
    xorl %edx, %eax
    xorl %r13d, %eax
    movslq %ecx, %rdx
    movl %eax, (%rbx,%rdx,4)
    incl %ecx
    jmp .LcircularPermutationl
.LcircularPermutationd:
    movq %rbx, %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

