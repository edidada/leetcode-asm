# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3927. Minimize Array Sum Using Divisible Replacements
    # long long minArraySum(int *nums, int numsSize)
    # 对每个元素，找数组里能整除它的最小值作为替换目标，全部累加。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize
    .text
    .globl minArraySum
minArraySum:
    pushq %r12
    pushq %r13
    xorq %r12, %r12  # 总和
    xorl %ecx, %ecx
.LminArraySumouter:
    cmpl %esi, %ecx
    jge .LminArraySumdone
    movl (%rdi,%rcx,4), %r8d  # 当前元素
    movl %r8d, %r9d  # 当前最优
    xorl %r13d, %r13d
.LminArraySuminner:
    cmpl %esi, %r13d
    jge .LminArraySumadd
    movl (%rdi,%r13,4), %r10d
    cmpl %r9d, %r10d
    jge .LminArraySumnext
    movl %r8d, %eax
    xorl %edx, %edx
    divl %r10d
    testl %edx, %edx
    jnz .LminArraySumnext
    movl %r10d, %r9d
.LminArraySumnext:
    incl %r13d
    jmp .LminArraySuminner
.LminArraySumadd:
    movslq %r9d, %r10
    addq %r10, %r12
    incl %ecx
    jmp .LminArraySumouter
.LminArraySumdone:
    movq %r12, %rax
    popq %r13
    popq %r12
    ret
    .section .note.GNU-stack,"",@progbits

